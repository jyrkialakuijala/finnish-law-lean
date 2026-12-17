import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Core.Money

/-!
# Perintökaari (40/1965) — Code of Inheritance

Source: Finlex Open Data consolidated statute
- ELI: `http://data.finlex.fi/eli/sd/1965/40/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/1965/40/fin@20250983`

Formalizes:
- Ch. 2 (1–3 §): Parentelic intestate succession order (*lakimääräinen perimysjärjestys*)
  with exact per stirpes representation (*sijaantulo-oikeus*)
- Ch. 3 (1 § & 1 a §): Surviving spouse's inheritance right (when no direct descendants)
  and statutory minimum possession right to the common home (*lesken hallintaoikeus*)
- Ch. 5 (1 §): State (*valtio*) as ultimate heir when no statutory heirs exist
- Ch. 7 (1–2 §): Forced share / statutory portion (*lakiosa*) = 1/2 of intestate share
  for direct descendants
- Ch. 10 (1 § & 4 §): Formal validity of a will (*testamentin muotovaatimukset*) and
  witness qualifications (age ≥ 15, capacity, non-disqualification)
-/

namespace FinnishLaw.Civil.Perintokaari

open FinnishLaw.Core

/-! ## Exact Non-Negative Rational Fractions (for Exact Estate Conservation Proofs) -/

/-- Positive-denominator rational fraction representing a share of an estate. -/
structure Share where
  num : Nat
  den : Nat
  denPos : 0 < den
  deriving Repr

/-- Fractional equality `a/b = c/d` iff `a * d = c * b`. -/
def Share.equiv (x y : Share) : Prop := x.num * y.den = y.num * x.den

def Share.zero : Share := ⟨0, 1, by decide⟩
def Share.one : Share := ⟨1, 1, by decide⟩
def Share.half : Share := ⟨1, 2, by decide⟩

def Share.add (x y : Share) : Share :=
  ⟨x.num * y.den + y.num * x.den, x.den * y.den, Nat.mul_pos x.denPos y.denPos⟩

def Share.mul (x y : Share) : Share :=
  ⟨x.num * y.num, x.den * y.den, Nat.mul_pos x.denPos y.denPos⟩

/-- Divide a share equally among `k` branches (for `k > 0`). -/
def Share.divNat (x : Share) (k : Nat) (hk : 0 < k) : Share :=
  ⟨x.num, x.den * k, Nat.mul_pos x.denPos hk⟩

/-- Evaluate a fractional share on an estate value in Euro cents (floor-rounded). -/
def Share.ofEstate (s : Share) (estateCents : NatCents) : NatCents :=
  (estateCents * s.num) / s.den

/-! ## Chapter 2, 1 §: Direct Descendants (*Rintaperilliset*) & Per Stirpes Tree -/

/-- A branch in the 1st parentela (*rintaperilliset*, PK 2 luku 1 §):
    - `living id`: a living direct descendant who takes the branch's share directly.
    - `predeceased children`: a predeceased child whose surviving descendants step into
      their place (*sijaantulo-oikeus*) and split the branch equally. -/
inductive DescendantBranch where
  | living (heirId : Nat)
  | predeceased (subBranches : List DescendantBranch)
  deriving Repr

mutual
/-- Whether a descendant branch contains at least one living heir (and thus represents
    an active inheriting stirps). -/
def DescendantBranch.hasLivingHeir : DescendantBranch → Bool
  | .living _ => true
  | .predeceased subs => hasLivingHeirList subs

def hasLivingHeirList : List DescendantBranch → Bool
  | [] => false
  | b :: rest => b.hasLivingHeir || hasLivingHeirList rest
end

/-- Count active branches in a list (those with at least one living heir). -/
def countActiveBranches : List DescendantBranch → Nat
  | [] => 0
  | b :: rest => (if b.hasLivingHeir then 1 else 0) + countActiveBranches rest

/-- Sum of a list of shares. -/
def sumShares : List Share → Share
  | [] => Share.zero
  | s :: rest => Share.add s (sumShares rest)

mutual
/-- Distribute a given `portion` per stirpes across a branch (PK 2 luku 1 §),
    returning `(heirId, share)` pairs. -/
def distributeBranch (portion : Share) : DescendantBranch → List (Nat × Share)
  | .living id => [(id, portion)]
  | .predeceased subs =>
    match countActiveBranches subs with
    | 0 => []
    | k + 1 =>
      let subPortion := portion.divNat (k + 1) (Nat.succ_pos k)
      distributeBranchList subPortion subs

def distributeBranchList (portion : Share) : List DescendantBranch → List (Nat × Share)
  | [] => []
  | b :: rest =>
    (if b.hasLivingHeir then distributeBranch portion b else []) ++
      distributeBranchList portion rest
end

/-- Distribute the entire estate (`Share.one`) among top-level child branches (PK 2 luku 1 §). -/
def distributeFirstParentela (children : List DescendantBranch) : List (Nat × Share) :=
  match countActiveBranches children with
  | 0 => []
  | k + 1 =>
    let childPortion := Share.one.divNat (k + 1) (Nat.succ_pos k)
    distributeBranchList childPortion children

/-! ## Chapters 2, 3, 5: Overall Intestate Succession Class -/

/-- Summary of surviving relatives for determining the inheriting class under PK Ch. 2, 3, 5. -/
structure FamilyStructure where
  hasDirectDescendants : Bool  -- 1st parentela (PK 2 luku 1 §)
  hasSurvivingSpouse : Bool    -- Surviving spouse (PK 3 luku 1 §)
  spouseHasSuitableOwnHome : Bool := false -- Relevant to PK 3 luku 1 a § 2 mom.
  hasParentsOrSiblings : Bool  -- 2nd parentela (PK 2 luku 2 §)
  hasGrandparentsOrAuntsUncles : Bool -- 3rd parentela (PK 2 luku 3 §)
  deriving DecidableEq, Repr, BEq

/-- Who takes ownership of the intestate estate under PK Ch. 2, 3, and 5. -/
inductive IntestateHeirClass where
  | firstParentelaDirectDescendants  -- PK 2 luku 1 §
  | survivingSpouse                  -- PK 3 luku 1 §
  | secondParentelaParentsSiblings   -- PK 2 luku 2 §
  | thirdParentelaGrandparentsAuntsUncles -- PK 2 luku 3 §
  | stateOfFinland                   -- PK 5 luku 1 § (valtio)
  deriving DecidableEq, Repr, BEq

/-- Determine the intestate succession class under Finnish law (PK 2, 3, 5 luku).
    Note: Cousins (*serkut*) do NOT inherit under Finnish law (PK 2 luku 3 §). -/
def determineIntestateClass (f : FamilyStructure) : IntestateHeirClass :=
  if f.hasDirectDescendants then
    .firstParentelaDirectDescendants
  else if f.hasSurvivingSpouse then
    .survivingSpouse
  else if f.hasParentsOrSiblings then
    .secondParentelaParentsSiblings
  else if f.hasGrandparentsOrAuntsUncles then
    .thirdParentelaGrandparentsAuntsUncles
  else
    .stateOfFinland

/-- Surviving spouse's statutory right to retain undivided possession of the common home
    and ordinary household effects (*lesken hallintaoikeus*, PK 3 luku 1 a § 2 mom.),
    which holds even against direct descendants' division demand and testamentary beneficiaries,
    provided the surviving spouse does not already own another suitable residence. -/
def spouseHasProtectedHomePossession (f : FamilyStructure) : Bool :=
  f.hasSurvivingSpouse && !f.spouseHasSuitableOwnHome

/-! ## Chapter 7, 1–2 §: Forced Share (*Lakiosa*) -/

/-- Direct descendant's forced share (*lakiosa*, PK 7 luku 1 § 2 mom.):
    exactly one-half of the direct descendant's intestate share. -/
def lakiosaOf (intestateShare : Share) : Share :=
  Share.mul Share.half intestateShare

/-- Compute each direct descendant's *lakiosa* in Euro cents (PK 7 luku 1 §). -/
def lakiosaCents (estateCents : NatCents) (intestateShare : Share) : NatCents :=
  (lakiosaOf intestateShare).ofEstate estateCents

/-- Whether a testamentary gift infringes a direct descendant's forced share (*lakiosa*):
    an infringement occurs if the descendant receives strictly less than their `lakiosaCents`. -/
def infringesLakiosa (estateCents : NatCents) (intestateShare : Share)
    (receivedUnderWillCents : NatCents) : Bool :=
  receivedUnderWillCents < lakiosaCents estateCents intestateShare

/-! ## Chapter 10, 1 § & 4 §: Formal Validity of a Will (*Testamentti*) -/

/-- Witness qualifications under PK 10 luku 4 §. -/
structure WillWitness where
  ageYears : Nat
  mentallyCompetent : Bool
  /-- Disqualified relation to testator (spouse, ascendant, descendant, sibling, in-law, etc.). -/
  isDisqualifiedRelationToTestator : Bool
  /-- Disqualified because disposition benefits witness or witness's close relative (10 luku 4 § 2 mom.). -/
  benefitsSelfOrCloseRelative : Bool
  deriving DecidableEq, Repr, BEq

/-- Statutory minimum age for a will witness (PK 10 luku 4 § 1 mom.: 15 years). -/
def minWitnessAge : Nat := 15

/-- Whether a single witness is qualified under PK 10 luku 4 §. -/
def WillWitness.isQualified (w : WillWitness) : Bool :=
  w.ageYears ≥ minWitnessAge &&
  w.mentallyCompetent &&
  !w.isDisqualifiedRelationToTestator &&
  !w.benefitsSelfOrCloseRelative

/-- Formal execution record of an ordinary will (*kirjallinen testamentti*, PK 10 luku 1 §). -/
structure WillExecution where
  inWriting : Bool
  testatorSignedOrAcknowledged : Bool
  witness1 : WillWitness
  witness2 : WillWitness
  witnessesSimultaneouslyPresent : Bool
  witnessesSigned : Bool
  witnessesKnewDocumentIsWill : Bool
  deriving DecidableEq, Repr, BEq

/-- Formal validity of a will under PK 10 luku 1 § & 4 §. -/
def isFormallyValidWill (w : WillExecution) : Bool :=
  w.inWriting &&
  w.testatorSignedOrAcknowledged &&
  w.witness1.isQualified &&
  w.witness2.isQualified &&
  w.witnessesSimultaneouslyPresent &&
  w.witnessesSigned &&
  w.witnessesKnewDocumentIsWill

/-! ## Formal Inheritance Law Theorems -/

/-- PK 2 luku 1 § & 3 luku 1 §: Whenever direct descendants exist, they exclude the surviving
    spouse from ownership inheritance and exclude the State. -/
theorem descendants_exclude_spouse_and_state (f : FamilyStructure)
    (h : f.hasDirectDescendants = true) :
    determineIntestateClass f = .firstParentelaDirectDescendants := by
  unfold determineIntestateClass
  simp [h]

/-- PK 5 luku 1 §: The State of Finland inherits if and only if there are no direct descendants,
    no surviving spouse, no 2nd-parentela heirs, and no 3rd-parentela heirs. -/
theorem state_inherits_iff_no_heirs (f : FamilyStructure) :
    determineIntestateClass f = .stateOfFinland ↔
    (f.hasDirectDescendants = false ∧
     f.hasSurvivingSpouse = false ∧
     f.hasParentsOrSiblings = false ∧
     f.hasGrandparentsOrAuntsUncles = false) := by
  unfold determineIntestateClass
  cases h1 : f.hasDirectDescendants <;>
  cases h2 : f.hasSurvivingSpouse <;>
  cases h3 : f.hasParentsOrSiblings <;>
  cases h4 : f.hasGrandparentsOrAuntsUncles <;>
  simp

/-- PK 7 luku 1 §: The forced share (*lakiosa*) is always ≤ half of the estate whenever
    the intestate share is ≤ 1 (`s.num ≤ s.den`). -/
theorem lakiosa_le_half_estate (estateCents : NatCents) (s : Share) (h : s.num ≤ s.den) :
    lakiosaCents estateCents s ≤ estateCents / 2 := by
  unfold lakiosaCents lakiosaOf Share.ofEstate Share.mul Share.half
  simp only [Nat.one_mul]
  have hmul : estateCents * s.num ≤ estateCents * s.den := Nat.mul_le_mul_left estateCents h
  have hdenPos : 0 < s.den := s.denPos
  calc
    (estateCents * s.num) / (2 * s.den)
        ≤ (estateCents * s.den) / (2 * s.den) := Nat.div_le_div_right hmul
    _ = (estateCents * s.den) / (s.den * 2) := by rw [Nat.mul_comm 2 s.den]
    _ = estateCents / 2 := by
        rw [Nat.mul_comm estateCents s.den]
        exact Nat.mul_div_mul_left estateCents 2 hdenPos

/-- Exact algebraic estate conservation for `n` equal direct descendants (no predeceased branches):
    each child receives `1/n`, and `n * (1/n) = 1`. -/
theorem equal_children_share_exact (n : Nat) (hn : 0 < n) :
    let childShare := Share.one.divNat n hn
    n * childShare.num = childShare.den := by
  simp [Share.one, Share.divNat]

/-- PK 10 luku 4 §: Any witness younger than 15 years renders the will formally invalid. -/
theorem underage_witness1_invalidates_will (w : WillExecution) (h : w.witness1.ageYears < 15) :
    isFormallyValidWill w = false := by
  unfold isFormallyValidWill WillWitness.isQualified minWitnessAge
  have hnot : ¬ (w.witness1.ageYears ≥ 15) := by omega
  simp [hnot]

/-- Verified multi-generational per stirpes example (PK 2 luku 1 §):
    3 children — Child 1 living, Child 2 living, Child 3 predeceased with 2 living grandchildren (31, 32).
    Child 1 gets 1/3, Child 2 gets 1/3, Grandchildren 31 & 32 each get 1/6.
    Total = 1/3 + 1/3 + 1/6 + 1/6 = 1 (exact!). -/
theorem per_stirpes_three_branches_exact :
    let tree : List DescendantBranch :=
      [.living 1, .living 2, .predeceased [.living 31, .living 32]]
    let shares := distributeFirstParentela tree
    let total := sumShares (shares.map Prod.snd)
    total.num = total.den := by
  decide

/-! ## Unified Estate Distribution, Bounded Shares, and General Per-Stirpes Conservation Theorem -/

/-- A refined estate share carrying a proof that `share.num ≤ share.den` (share ≤ 100%). -/
structure ValidShare where
  share : Share
  leOne : share.num ≤ share.den
  deriving Repr

/-- Unconditional forced-share ceiling for any `ValidShare`: `lakiosa ≤ estate / 2`. -/
theorem ValidShare.lakiosa_le_half (estateCents : NatCents) (vs : ValidShare) :
    lakiosaCents estateCents vs.share ≤ estateCents / 2 :=
  lakiosa_le_half_estate estateCents vs.share vs.leOne

/-- Unified outcome of intestate estate distribution (PK Ch. 2, 3, 5):
    either non-empty per-stirpes shares in the 1st parentela OR fallback to the next statutory
    heir class (surviving spouse, 2nd/3rd parentela, or State of Finland). Eliminates the
    possibility of silently dropping an estate to `[]` or desynchronizing `hasDirectDescendants`. -/
inductive EstateDistribution where
  | directDescendants (shares : List (Nat × Share))
  | fallbackClass (heirClass : IntestateHeirClass)
  deriving Repr

/-- Unified intestate estate distribution deriving `hasDirectDescendants` directly from
    `countActiveBranches descendants > 0`. -/
def distributeEstate
    (descendants : List DescendantBranch)
    (hasSurvivingSpouse : Bool)
    (spouseHasSuitableOwnHome : Bool := false)
    (hasParentsOrSiblings : Bool := false)
    (hasGrandparentsOrAuntsUncles : Bool := false) : EstateDistribution :=
  if countActiveBranches descendants > 0 then
    .directDescendants (distributeFirstParentela descendants)
  else
    let fam : FamilyStructure := {
      hasDirectDescendants := false
      hasSurvivingSpouse := hasSurvivingSpouse
      spouseHasSuitableOwnHome := spouseHasSuitableOwnHome
      hasParentsOrSiblings := hasParentsOrSiblings
      hasGrandparentsOrAuntsUncles := hasGrandparentsOrAuntsUncles
    }
    .fallbackClass (determineIntestateClass fam)

/-- Multiply a fractional share by a natural number `n`. -/
def Share.mulNat (s : Share) (n : Nat) : Share :=
  ⟨n * s.num, s.den, s.denPos⟩

theorem Share.equiv_refl (x : Share) : x.equiv x := rfl

theorem Share.equiv_symm {x y : Share} (h : x.equiv y) : y.equiv x := h.symm

theorem Share.equiv_trans {x y z : Share} (hxy : x.equiv y) (hyz : y.equiv z) : x.equiv z := by
  unfold Share.equiv at *
  have h1 : x.num * z.den * y.den = x.num * y.den * z.den := by
    rw [Nat.mul_assoc, Nat.mul_comm z.den y.den, ← Nat.mul_assoc]
  have h2 : z.num * x.den * y.den = z.num * y.den * x.den := by
    rw [Nat.mul_assoc, Nat.mul_comm x.den y.den, ← Nat.mul_assoc]
  have h3 : x.num * y.den * z.den = y.num * x.den * z.den := by rw [hxy]
  have h4 : y.num * x.den * z.den = y.num * z.den * x.den := by
    rw [Nat.mul_assoc, Nat.mul_comm x.den z.den, ← Nat.mul_assoc]
  have h5 : y.num * z.den * x.den = z.num * y.den * x.den := by rw [hyz]
  have heq : x.num * z.den * y.den = z.num * x.den * y.den := by
    calc
      x.num * z.den * y.den = x.num * y.den * z.den := h1
      _ = y.num * x.den * z.den := h3
      _ = y.num * z.den * x.den := h4
      _ = z.num * y.den * x.den := h5
      _ = z.num * x.den * y.den := h2.symm
  exact Nat.eq_of_mul_eq_mul_right y.denPos heq

theorem Share.add_compat {x₁ x₂ y₁ y₂ : Share} (hx : x₁.equiv x₂) (hy : y₁.equiv y₂) :
    (x₁.add y₁).equiv (x₂.add y₂) := by
  unfold Share.equiv Share.add at *
  dsimp only
  rw [Nat.add_mul, Nat.add_mul]
  have h1 : x₁.num * y₁.den * (x₂.den * y₂.den) = x₂.num * y₂.den * (x₁.den * y₁.den) := by
    calc
      x₁.num * y₁.den * (x₂.den * y₂.den)
          = (x₁.num * x₂.den) * (y₁.den * y₂.den) := by
              rw [Nat.mul_assoc, ← Nat.mul_assoc y₁.den, Nat.mul_comm y₁.den x₂.den,
                  Nat.mul_assoc x₂.den, ← Nat.mul_assoc]
      _ = (x₂.num * x₁.den) * (y₁.den * y₂.den) := by rw [hx]
      _ = x₂.num * y₂.den * (x₁.den * y₁.den) := by
              rw [Nat.mul_assoc, Nat.mul_comm y₁.den y₂.den, ← Nat.mul_assoc x₁.den,
                  Nat.mul_comm x₁.den y₂.den, Nat.mul_assoc y₂.den, ← Nat.mul_assoc]
  have h2 : y₁.num * x₁.den * (x₂.den * y₂.den) = y₂.num * x₂.den * (x₁.den * y₁.den) := by
    calc
      y₁.num * x₁.den * (x₂.den * y₂.den)
          = (y₁.num * y₂.den) * (x₁.den * x₂.den) := by
              rw [Nat.mul_assoc, Nat.mul_comm x₂.den y₂.den, ← Nat.mul_assoc x₁.den,
                  Nat.mul_comm x₁.den y₂.den, Nat.mul_assoc y₂.den, ← Nat.mul_assoc]
      _ = (y₂.num * y₁.den) * (x₁.den * x₂.den) := by rw [hy]
      _ = y₂.num * x₂.den * (x₁.den * y₁.den) := by
              rw [Nat.mul_assoc, Nat.mul_comm x₁.den x₂.den, ← Nat.mul_assoc y₁.den,
                  Nat.mul_comm y₁.den x₂.den, Nat.mul_assoc x₂.den, ← Nat.mul_assoc,
                  Nat.mul_comm y₁.den x₁.den]
  rw [h1, h2]

theorem Share.add_zero_right_equiv (x : Share) : (x.add Share.zero).equiv x := by
  simp [Share.equiv, Share.add, Share.zero]

theorem Share.add_assoc_equiv (a b c : Share) :
    ((a.add b).add c).equiv (a.add (b.add c)) := by
  unfold Share.equiv Share.add
  dsimp only
  have hden : a.den * b.den * c.den = a.den * (b.den * c.den) := Nat.mul_assoc _ _ _
  rw [hden]
  congr 1
  rw [Nat.add_mul, Nat.add_mul, Nat.add_assoc]
  congr 1
  · rw [Nat.mul_assoc]
  · congr 1
    · rw [Nat.mul_assoc, Nat.mul_assoc, Nat.mul_comm a.den c.den]
    · rw [Nat.mul_comm a.den b.den, ← Nat.mul_assoc]

theorem sumShares_append_equiv (xs ys : List Share) :
    (sumShares (xs ++ ys)).equiv ((sumShares xs).add (sumShares ys)) := by
  induction xs with
  | nil =>
      simp [sumShares, Share.equiv, Share.add, Share.zero]
  | cons x rest ih =>
      simp only [List.cons_append, sumShares]
      have h1 : (x.add (sumShares (rest ++ ys))).equiv (x.add ((sumShares rest).add (sumShares ys))) :=
        Share.add_compat (Share.equiv_refl x) ih
      exact Share.equiv_trans h1 (Share.equiv_symm (Share.add_assoc_equiv x (sumShares rest) (sumShares ys)))

theorem Share.add_mulNat_equiv (p : Share) (n : Nat) :
    (p.add (p.mulNat n)).equiv (p.mulNat (1 + n)) := by
  unfold Share.equiv Share.add Share.mulNat
  dsimp only
  rw [Nat.add_mul, Nat.add_mul, Nat.one_mul, Nat.add_mul, Nat.mul_assoc, Nat.mul_assoc, Nat.mul_assoc]

theorem Share.divNat_mulNat_equiv (p : Share) (k : Nat) (hk : 0 < k) :
    ((p.divNat k hk).mulNat k).equiv p := by
  unfold Share.equiv Share.divNat Share.mulNat
  dsimp only
  rw [Nat.mul_comm k p.num, Nat.mul_assoc, Nat.mul_comm k p.den, ← Nat.mul_assoc]

theorem hasLivingHeirList_iff_countActive_pos (bs : List DescendantBranch) :
    hasLivingHeirList bs = true ↔ 0 < countActiveBranches bs := by
  induction bs with
  | nil => simp [hasLivingHeirList, countActiveBranches]
  | cons b rest ih =>
      simp only [hasLivingHeirList, countActiveBranches]
      cases h : b.hasLivingHeir with
      | true =>
          simp only [Bool.true_or, ↓reduceIte, true_iff]
          omega
      | false => simp [ih]

mutual
theorem distributeBranch_conserves (p : Share) (b : DescendantBranch)
    (hb : b.hasLivingHeir = true) :
    (sumShares ((distributeBranch p b).map Prod.snd)).equiv p := by
  match b with
  | .living id =>
      simp only [distributeBranch, List.map, sumShares]
      exact Share.add_zero_right_equiv p
  | .predeceased subs =>
      have hpos : 0 < countActiveBranches subs :=
        (hasLivingHeirList_iff_countActive_pos subs).mp hb
      unfold distributeBranch
      cases hcnt : countActiveBranches subs with
      | zero => exact absurd hcnt (Nat.ne_of_gt hpos)
      | succ k =>
          dsimp only
          have hsub := distributeBranchList_conserves (p.divNat (k + 1) (Nat.succ_pos k)) subs
          rw [hcnt] at hsub
          exact Share.equiv_trans hsub (Share.divNat_mulNat_equiv p (k + 1) (Nat.succ_pos k))

theorem distributeBranchList_conserves (p : Share) (bs : List DescendantBranch) :
    (sumShares ((distributeBranchList p bs).map Prod.snd)).equiv
      (p.mulNat (countActiveBranches bs)) := by
  match bs with
  | [] =>
      simp [distributeBranchList, countActiveBranches, sumShares, Share.equiv, Share.zero, Share.mulNat]
  | b :: rest =>
      simp only [distributeBranchList, countActiveBranches, List.map_append]
      have hrest := distributeBranchList_conserves p rest
      cases hb : b.hasLivingHeir with
      | false =>
          simp only [Bool.false_eq_true, ↓reduceIte, List.map_nil, List.nil_append, Nat.zero_add]
          exact hrest
      | true =>
          simp only [↓reduceIte]
          have hhead := distributeBranch_conserves p b hb
          have happ := sumShares_append_equiv ((distributeBranch p b).map Prod.snd)
            ((distributeBranchList p rest).map Prod.snd)
          have hcomb := Share.add_compat hhead hrest
          exact Share.equiv_trans (Share.equiv_trans happ hcomb)
            (Share.add_mulNat_equiv p (countActiveBranches rest))
end

/-- **Universal Per-Stirpes Estate Conservation Theorem (PK 2 luku 1 §)**:
    For EVERY arbitrary multi-generational `DescendantBranch` tree containing at least one living
    heir, the exact fractional shares produced by `distributeFirstParentela` sum to EXACTLY 1
    (`total.num = total.den`) — zero wealth is ever lost or double-counted! -/
theorem distributeFirstParentela_conserves_estate (children : List DescendantBranch)
    (hactive : 0 < countActiveBranches children) :
    let total := sumShares ((distributeFirstParentela children).map Prod.snd)
    total.num = total.den := by
  unfold distributeFirstParentela
  cases hcnt : countActiveBranches children with
  | zero => exact absurd hcnt (Nat.ne_of_gt hactive)
  | succ k =>
      dsimp only
      have hlist := distributeBranchList_conserves (Share.one.divNat (k + 1) (Nat.succ_pos k)) children
      rw [hcnt] at hlist
      have heq := Share.equiv_trans hlist (Share.divNat_mulNat_equiv Share.one (k + 1) (Nat.succ_pos k))
      simpa [Share.equiv, Share.one] using heq

end FinnishLaw.Civil.Perintokaari
