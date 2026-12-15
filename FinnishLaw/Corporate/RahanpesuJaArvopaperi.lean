import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Rahanpesulaki (444/2017) & Arvopaperimarkkinalaki (746/2012)
Anti-Money Laundering Act (2026) & Securities Markets Act (2026)

Sources: Finlex Open Data consolidated statutes
1. Laki rahanpesun ja terrorismin rahoittamisen estämisestä (444/2017, ResL):
   - ELI: `http://data.finlex.fi/eli/sd/2017/444/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2017/444/fin@20260818`
2. Arvopaperimarkkinalaki (746/2012, AML-sec):
   - ELI: `http://data.finlex.fi/eli/sd/2012/746/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2012/746/fin@20260557`

Formalizes:
- ResL 1 luku 5 §: Beneficial owner (*tosiasiallinen edunsaaja*) threshold = strictly **> 25%**
  (`> 2500 bps`) ownership OR voting rights, or other actual control!
- ResL 3 luku 3 §: **5-year** mandatory KYC data retention period after customer relationship ends
- AML-sec 9 luku 5 §: Major shareholding **flagging thresholds (*liputusrajat*)** in Finnish
  listed companies: 5%, 10%, 15%, 20%, 25%, 30%, 50%, 2/3, and 90%!
- AML-sec 11 luku 19 §: **Mandatory public takeover bid (*pakollinen ostotarjous*)** triggered
  when voting stake crosses **> 30%** or **> 50%**!
-/

namespace FinnishLaw.Corporate.RahanpesuJaArvopaperi

open FinnishLaw.Core

/-! ## Part I: Rahanpesulaki (444/2017) — Beneficial Ownership & KYC Retention -/

/-- ResL 1 luku 5 §: Beneficial ownership threshold = strictly > 25% (`2500 bps`). -/
def beneficialOwnerThresholdBps : BasisPoints := 2500
def kycRetentionYears : Nat := 5 -- ResL 3 luku 3 §

def isBeneficialOwner
    (ownershipBps : BasisPoints)
    (votingRightsBps : BasisPoints)
    (exercisesActualControlOtherwise : Bool := false) : Bool :=
  ownershipBps > beneficialOwnerThresholdBps ||
  votingRightsBps > beneficialOwnerThresholdBps ||
  exercisesActualControlOtherwise

/-! ## Part II: Arvopaperimarkkinalaki (746/2012) — Flagging & Mandatory Takeover Bid -/

/-- Exact statutory flagging threshold band (`0..9`) under AML-sec 9 luku 5 §:
    counts how many of the 9 statutory thresholds (5%, 10%, 15%, 20%, 25%, 30%, 50%, 2/3, 90%)
    the holding `held / total` has reached or crossed! -/
def flaggingBand (held total : Nat) : Nat :=
  if total == 0 then 0
  else
    (if 20 * held ≥ total then 1 else 0) +     -- 5%
    (if 10 * held ≥ total then 1 else 0) +     -- 10%
    (if 20 * held ≥ 3 * total then 1 else 0) + -- 15%
    (if 5 * held ≥ total then 1 else 0) +      -- 20%
    (if 4 * held ≥ total then 1 else 0) +      -- 25%
    (if 10 * held ≥ 3 * total then 1 else 0) + -- 30%
    (if 2 * held ≥ total then 1 else 0) +      -- 50%
    (if 3 * held ≥ 2 * total then 1 else 0) +  -- 2/3
    (if 10 * held ≥ 9 * total then 1 else 0)   -- 90%

/-- AML-sec 9 luku 5 §: A flagging notification (*liputusilmoitus*) is triggered whenever a
    shareholder's holding moves from one statutory flagging band to a different band! -/
def triggersFlaggingNotification (oldHeld newHeld total : Nat) : Bool :=
  flaggingBand oldHeld total != flaggingBand newHeld total

/-- AML-sec 11 luku 19 §: Mandatory public takeover bid (*pakollinen ostotarjous*) triggered
    when a shareholder's voting share crosses strictly above 30% (`10 * v > 3 * total`) or
    strictly above 50% (`2 * v > total`)! -/
def triggersMandatoryTakeoverBid (oldVotes newVotes totalVotes : Nat) : Bool :=
  if totalVotes == 0 then false
  else
    let crossed30 := 10 * oldVotes ≤ 3 * totalVotes && 10 * newVotes > 3 * totalVotes
    let crossed50 := 2 * oldVotes ≤ totalVotes && 2 * newVotes > totalVotes
    crossed30 || crossed50

/-! ## Formal AML & Securities Markets Theorems -/

/-- ResL 1 luku 5 §: Holding exactly 25.00% (`2500 bps`) ownership & votes (without other actual
    control) does NOT make a person a beneficial owner — the statute requires STRICTLY > 25%! -/
theorem exact_25_percent_not_beneficial_owner :
    isBeneficialOwner 2500 2500 false = false ∧
    isBeneficialOwner 2501 0 false = true := by
  decide

/-- AML-sec 9 luku 5 §: Any holding crossing from 4.9% to 5.0% triggers a flagging notification,
    while moving from 6% to 9% stays in band 1 and does NOT trigger flagging. -/
theorem flagging_band_examples :
    triggersFlaggingNotification 49 50 1000 = true ∧
    triggersFlaggingNotification 60 90 1000 = false ∧
    triggersFlaggingNotification 666 667 1000 = true := by
  decide

/-- AML-sec 11 luku 19 §: Crossing from 30.0% to 30.1% of votes ALWAYS triggers a mandatory
    public takeover bid in a Finnish listed company! -/
theorem crossing_30_percent_triggers_mandatory_bid :
    triggersMandatoryTakeoverBid 300 301 1000 = true ∧
    triggersMandatoryTakeoverBid 290 300 1000 = false := by
  decide

private theorem ind_mono {P Q : Prop} [Decidable P] [Decidable Q] (h : P → Q) :
    (if P then (1 : Nat) else 0) ≤ (if Q then 1 else 0) := by
  by_cases hp : P
  · simp [hp, h hp]
  · simp [hp]

/-- AML-sec 9 luku 5 §: `flaggingBand` is monotonically non-decreasing in shares held. -/
theorem flaggingBand_monotone {h₁ h₂ : Nat} (total : Nat) (h : h₁ ≤ h₂) :
    flaggingBand h₁ total ≤ flaggingBand h₂ total := by
  unfold flaggingBand
  cases total with
  | zero => simp
  | succ t =>
    simp only [Nat.succ_ne_zero, beq_iff_eq, ↓reduceIte]
    have i1 := ind_mono (fun (hp : 20 * h₁ ≥ t + 1) => show 20 * h₂ ≥ t + 1 by omega)
    have i2 := ind_mono (fun (hp : 10 * h₁ ≥ t + 1) => show 10 * h₂ ≥ t + 1 by omega)
    have i3 := ind_mono (fun (hp : 20 * h₁ ≥ 3 * (t + 1)) => show 20 * h₂ ≥ 3 * (t + 1) by omega)
    have i4 := ind_mono (fun (hp : 5 * h₁ ≥ t + 1) => show 5 * h₂ ≥ t + 1 by omega)
    have i5 := ind_mono (fun (hp : 4 * h₁ ≥ t + 1) => show 4 * h₂ ≥ t + 1 by omega)
    have i6 := ind_mono (fun (hp : 10 * h₁ ≥ 3 * (t + 1)) => show 10 * h₂ ≥ 3 * (t + 1) by omega)
    have i7 := ind_mono (fun (hp : 2 * h₁ ≥ t + 1) => show 2 * h₂ ≥ t + 1 by omega)
    have i8 := ind_mono (fun (hp : 3 * h₁ ≥ 2 * (t + 1)) => show 3 * h₂ ≥ 2 * (t + 1) by omega)
    have i9 := ind_mono (fun (hp : 10 * h₁ ≥ 9 * (t + 1)) => show 10 * h₂ ≥ 9 * (t + 1) by omega)
    omega

end FinnishLaw.Corporate.RahanpesuJaArvopaperi
