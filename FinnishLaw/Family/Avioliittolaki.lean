import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Avioliittolaki (234/1929) — Marriage Act (AL)

Source: Finlex Open Data consolidated statute (2026)
- ELI: `http://data.finlex.fi/eli/sd/1929/234/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/1929/234/fin@20260451`

Formalizes key family-law rules pairing directly with *Perintökaari* (40/1965):
- 4 §: Absolute minimum age for marriage = **18 years** (no dispensation since L 351/2019)
- 25–26 §: Divorce (*avioero*):
  - Standard track: 6-month reconsideration period (*harkinta-aika*); final demand must be
    filed between 6 months and 12 months from start of reconsideration!
  - Immediate track (25 § 2 mom.): No waiting period after ≥ 2 years of uninterrupted separation!
- 35 § & 90–103 §: **Marital property division (*ositus*) & equalization (*tasinko*)**:
  - Net marital estates (`netA`, `netB` ≥ 0) are pooled equally (`avioOsa = (netA + netB) / 2`)
  - Wealthier spouse transfers equalization `tasinko = netWealthier - avioOsa`
  - **103 § 2 mom. Surviving spouse's privilege (*lesken tasinkoprivilegi*)**: In *ositus*
    following a spouse's death, the wealthier surviving spouse is NEVER required to transfer
    *tasinko* to the deceased spouse's heirs!
  - **103 § 2 mom. Bankruptcy privilege**: If the other spouse is in bankruptcy, the solvent
    spouse is NOT obligated to hand over *tasinko* to the bankruptcy estate!
-/

namespace FinnishLaw.Family.Avioliittolaki

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## 4 § Marriage Age & 25–26 § Divorce Procedure -/

/-- Absolute minimum age to marry in Finland (AL 4 §, as amended by L 15.3.2019/351). -/
def minMarriageAgeYears : Nat := 18

def isOldEnoughToMarry (ageYears : Nat) : Bool :=
  ageYears ≥ minMarriageAgeYears

/-- Divorce eligibility check under AL 25–26 §. -/
inductive DivorceEligibility where
  | grantImmediately2YearSeparation -- 25 § 2 mom.
  | grantAfterReconsideration       -- 26 § 2 mom. (6–12 months elapsed)
  | waitingInReconsideration        -- < 6 months elapsed
  | reconsiderationLapsed           -- > 12 months elapsed without final demand
  deriving DecidableEq, Repr, BEq

def evaluateDivorceEligibility
    (uninterruptedSeparationMonths : Nat)
    (reconsiderationStartDate : Date)
    (finalDemandDate : Date) : DivorceEligibility :=
  if uninterruptedSeparationMonths ≥ 24 then
    .grantImmediately2YearSeparation
  else
    let earliest := rawForwardDeadline reconsiderationStartDate (.months 6)
    let latest := rawForwardDeadline reconsiderationStartDate (.months 12)
    if finalDemandDate < earliest then
      .waitingInReconsideration
    else if finalDemandDate ≤ latest then
      .grantAfterReconsideration
    else
      .reconsiderationLapsed

/-! ## 35 § & 90–103 § Marital Property Division (*Ositus*) & Equalization (*Tasinko*) -/

/-- Context of marital property division (*ositus*) relevant to AL 103 § 2 mom. privileges. -/
inductive OsitusContext where
  | divorce                          -- Standard divorce *ositus*
  | deathOfSpouseB_SpouseASurvives   -- Spouse A is surviving spouse (103 § 2 mom. privilege!)
  | spouseBInBankruptcy              -- Spouse B in bankruptcy (103 § 2 mom. bankruptcy privilege!)
  deriving DecidableEq, Repr, BEq

/-- Result of marital property division (*ositus*) between Spouse A and Spouse B:
    `(tasinkoFromAToB, tasinkoFromBToA, finalNetA, finalNetB)`. -/
structure OsitusOutcome where
  tasinkoFromAToB : NatCents
  tasinkoFromBToA : NatCents
  finalNetA : NatCents
  finalNetB : NatCents
  deriving DecidableEq, Repr, BEq

/-- Compute exact *ositus* equalization (*tasinko*) in Euro cents for two spouses with
    non-negative net marital property (`netA`, `netB`) when marital right (*avio-oikeus*)
    applies (i.e. not excluded by registered prenuptial agreement *avioehtosopimus*). -/
def computeOsitus (netA netB : NatCents) (ctx : OsitusContext)
    (excludedByPrenup : Bool := false) : OsitusOutcome :=
  if excludedByPrenup then
    { tasinkoFromAToB := 0, tasinkoFromBToA := 0, finalNetA := netA, finalNetB := netB }
  else if netA > netB then
    -- Spouse A is wealthier; raw tasinko = (netA - netB) / 2
    let rawTasinko := (netA - netB) / 2
    let privileged :=
      ctx == .deathOfSpouseB_SpouseASurvives || ctx == .spouseBInBankruptcy
    let paid := if privileged then 0 else rawTasinko
    { tasinkoFromAToB := paid, tasinkoFromBToA := 0,
      finalNetA := netA - paid, finalNetB := netB + paid }
  else
    -- Spouse B is wealthier (or equal)
    let paid := (netB - netA) / 2
    { tasinkoFromAToB := 0, tasinkoFromBToA := paid,
      finalNetA := netA + paid, finalNetB := netB - paid }

/-! ## Formal Family Law Theorems -/

/-- **Conservation of Marital Property in *Ositus***:
    Under ALL contexts (divorce, death, bankruptcy, or prenuptial agreement), the sum of
    final net estates equals the sum of initial net estates (`finalNetA + finalNetB = netA + netB`)! -/
theorem ositus_conserves_total_property (netA netB : Nat) (ctx : OsitusContext) (prenup : Bool) :
    let res := computeOsitus netA netB ctx prenup
    res.finalNetA + res.finalNetB = netA + netB := by
  unfold computeOsitus
  dsimp only [NatCents]
  split
  · rfl
  · split
    · dsimp only
      split
      · simp
      · have hle : (netA - netB) / 2 ≤ netA := by omega
        omega
    · dsimp only
      have hle : (netB - netA) / 2 ≤ netB := by omega
      omega

/-- **AL 103 § 2 mom. Surviving Spouse's Privilege (*Lesken tasinkoprivilegi*)**:
    When Spouse A survives Spouse B's death, Spouse A NEVER pays *tasinko* to B's heirs,
    regardless of how much wealthier A is! -/
theorem surviving_spouse_never_pays_tasinko (netA netB : Nat) (prenup : Bool) :
    (computeOsitus netA netB .deathOfSpouseB_SpouseASurvives prenup).tasinkoFromAToB = 0 := by
  unfold computeOsitus
  have heq : (OsitusContext.deathOfSpouseB_SpouseASurvives == OsitusContext.deathOfSpouseB_SpouseASurvives) = true := by
    decide
  split
  · rfl
  · split <;> simp [heq]

/-- **Equal Estates Zero Tasinko**: When both spouses have equal net marital property,
    neither owes any *tasinko*. -/
theorem equal_estates_zero_tasinko (net : Nat) (ctx : OsitusContext) (prenup : Bool) :
    let res := computeOsitus net net ctx prenup
    res.tasinkoFromAToB = 0 ∧ res.tasinkoFromBToA = 0 := by
  unfold computeOsitus
  split
  · exact ⟨rfl, rfl⟩
  · have hnot : ¬ (net > net) := Nat.lt_irrefl net
    simp [hnot]

/-- **AL 25 § 2 mom.**: Uninterrupted separation of ≥ 24 months (2 years) ALWAYS grants
    immediate divorce without a 6-month reconsideration period. -/
theorem two_year_separation_immediate_divorce (sep : Nat) (h : 24 ≤ sep) (s d : Date) :
    evaluateDivorceEligibility sep s d = .grantImmediately2YearSeparation := by
  unfold evaluateDivorceEligibility
  simp [h]

/-! ## Symmetric *Ositus* Model (Equal AL 103 § 2 mom. Privileges for Both Spouses & Explicit Rounding) -/

/-- Symmetric per-spouse marital property profile for *ositus* (AL 35 § & 90–103 §). -/
structure SpouseEstate where
  netPropertyCents : NatCents
  isDeceased : Bool := false
  isInBankruptcy : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Whether a wealthier spouse `payer` may invoke an AL 103 § 2 mom. *tasinko* privilege
    against `recipient`:
    - Surviving spouse's privilege (*lesken tasinkoprivilegi*): `recipient.isDeceased && !payer.isDeceased`
    - Bankruptcy privilege: `recipient.isInBankruptcy && !payer.isInBankruptcy`. -/
def hasTasinkoPrivilege (payer recipient : SpouseEstate) : Bool :=
  (recipient.isDeceased && !payer.isDeceased) ||
  (recipient.isInBankruptcy && !payer.isInBankruptcy)

/-- Fully symmetric AL 90–103 § marital property division (*ositus*) with explicit `RoundingMode`:
    - Treats Spouse A and Spouse B completely symmetrically for both surviving-spouse and
      bankruptcy privileges (AL 103 § 2 mom.).
    - Uses explicit `divRound (netWealthier - netPoorer) 2 mode`, making the 1-cent odd-sum
      rounding policy transparent (`floor` matches `(netA - netB) / 2`; `ceil` matches
      `netWealthier - (netA + netB) / 2`!). -/
def computeOsitusSymmetric (a b : SpouseEstate)
    (excludedByPrenup : Bool := false)
    (mode : RoundingMode := .floor) : OsitusOutcome :=
  if excludedByPrenup then
    { tasinkoFromAToB := 0, tasinkoFromBToA := 0,
      finalNetA := a.netPropertyCents, finalNetB := b.netPropertyCents }
  else if a.netPropertyCents > b.netPropertyCents then
    let rawTasinko := divRound (a.netPropertyCents - b.netPropertyCents) 2 mode
    let paid := if hasTasinkoPrivilege a b then 0 else rawTasinko
    { tasinkoFromAToB := paid, tasinkoFromBToA := 0,
      finalNetA := a.netPropertyCents - paid, finalNetB := b.netPropertyCents + paid }
  else if b.netPropertyCents > a.netPropertyCents then
    let rawTasinko := divRound (b.netPropertyCents - a.netPropertyCents) 2 mode
    let paid := if hasTasinkoPrivilege b a then 0 else rawTasinko
    { tasinkoFromAToB := 0, tasinkoFromBToA := paid,
      finalNetA := a.netPropertyCents + paid, finalNetB := b.netPropertyCents - paid }
  else
    { tasinkoFromAToB := 0, tasinkoFromBToA := 0,
      finalNetA := a.netPropertyCents, finalNetB := b.netPropertyCents }

/-- Swap Spouse A and Spouse B in an `OsitusOutcome`. -/
def OsitusOutcome.swap (o : OsitusOutcome) : OsitusOutcome :=
  { tasinkoFromAToB := o.tasinkoFromBToA
    tasinkoFromBToA := o.tasinkoFromAToB
    finalNetA := o.finalNetB
    finalNetB := o.finalNetA }

/-- **Full Party-Swap Symmetry Theorem (AL 90–103 §)**:
    Swapping Spouse A and Spouse B produces the exact swapped `OsitusOutcome` under ALL
    prenuptial, death, bankruptcy, and rounding configurations! -/
theorem computeOsitusSymmetric_swap (a b : SpouseEstate) (prenup : Bool) (mode : RoundingMode) :
    computeOsitusSymmetric b a prenup mode = (computeOsitusSymmetric a b prenup mode).swap := by
  unfold computeOsitusSymmetric OsitusOutcome.swap
  cases prenup with
  | true => simp
  | false =>
      simp only [Bool.false_eq_true, ↓reduceIte]
      by_cases h1 : a.netPropertyCents > b.netPropertyCents
      · have h2 : ¬ (b.netPropertyCents > a.netPropertyCents) := Nat.not_lt_of_gt h1
        simp [h1, h2]
      · by_cases h2 : b.netPropertyCents > a.netPropertyCents
        · simp [h1, h2]
        · simp [h1, h2]

/-- **Symmetric Wealth Conservation Theorem**: `computeOsitusSymmetric` conserves total marital
    wealth (`finalNetA + finalNetB = netA + netB`) for ALL rounding modes (`floor`, `halfUp`, `ceil`). -/
theorem computeOsitusSymmetric_conserves (a b : SpouseEstate) (prenup : Bool) (mode : RoundingMode) :
    let res := computeOsitusSymmetric a b prenup mode
    res.finalNetA + res.finalNetB = a.netPropertyCents + b.netPropertyCents := by
  unfold computeOsitusSymmetric
  dsimp only [NatCents]
  have hdiv_le : ∀ n : Nat, divRound n 2 mode ≤ n := by
    intro n
    cases mode <;> simp [divRound] <;> omega
  split
  · rfl
  · split
    · dsimp only
      split
      · simp
      · have hle : divRound (a.netPropertyCents - b.netPropertyCents) 2 mode ≤
            a.netPropertyCents - b.netPropertyCents := hdiv_le _
        omega
    · split
      · dsimp only
        split
        · simp
        · have hle : divRound (b.netPropertyCents - a.netPropertyCents) 2 mode ≤
              b.netPropertyCents - a.netPropertyCents := hdiv_le _
          omega
      · rfl

/-- Verified parity check on odd cent sum `(101, 100)`:
    `floor` transfers 0 cents (final 101 / 100); `ceil` matches `netWealthier - (netA + netB) / 2`
    transferring 1 cent (final 100 / 101). Both equalize within 1 cent and conserve 201 cents. -/
theorem ositus_odd_cent_rounding_transparent :
    let a : SpouseEstate := { netPropertyCents := 101 }
    let b : SpouseEstate := { netPropertyCents := 100 }
    (computeOsitusSymmetric a b false .floor).tasinkoFromAToB = 0 ∧
    (computeOsitusSymmetric a b false .ceil).tasinkoFromAToB = 1 := by
  decide

end FinnishLaw.Family.Avioliittolaki
