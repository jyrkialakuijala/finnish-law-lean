import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time

/-!
# Core Deontic Logic, Hohfeldian Legal Relations, and Norm Conflict Resolution

Formalizes fundamental concepts of legal theory and Finnish jurisprudence
(oikeuslähdeoppi & normihierarkia):
- Standard Deontic Logic (SDL) modalities: Obligatory, Permitted, Forbidden, Optional
- Hohfeldian jural correlatives (Right/Duty, Privilege/NoRight, Power/Liability, Immunity/Disability)
- Norm conflict resolution (*lex superior*, *lex posterior*, *lex specialis*)
  grounding Perustuslaki 106 § and 107 §.
-/

namespace FinnishLaw.Core

/-- Basic deontic modality of a legal norm regarding an act or state. -/
inductive DeonticModality where
  | obligatory  -- O(φ): pakollinen / velvollisuus
  | permitted   -- P(φ): sallittu / oikeus
  | forbidden   -- F(φ): kielletty
  | optional    -- I(φ): valinnainen (sallittu tehdä ja jättää tekemättä)
  deriving DecidableEq, Repr, BEq

/-- Whether two deontic modalities are directly incompatible for the same act in the same context. -/
def DeonticModality.conflicts : DeonticModality → DeonticModality → Bool
  | .obligatory, .forbidden => true
  | .forbidden, .obligatory => true
  | .permitted, .forbidden  => true
  | .forbidden, .permitted  => true
  | .optional, .obligatory  => true
  | .obligatory, .optional  => true
  | .optional, .forbidden   => true
  | .forbidden, .optional   => true
  | _, _                    => false

/-- Hohfeld's eight fundamental legal positions. -/
inductive HohfeldPosition where
  | claimRight  -- Vaadeoikeus
  | duty        -- Velvollisuus
  | privilege   -- Vapaus / lupa
  | noRight     -- Ei-oikeus
  | power       -- Kompetenssi / valta
  | liability   -- Sidonnaisuus
  | immunity    -- Immuniteetti
  | disability  -- Epäkompetenssi
  deriving DecidableEq, Repr, BEq

/-- Hohfeldian jural correlative between Party A and Party B. -/
def HohfeldPosition.correlative : HohfeldPosition → HohfeldPosition
  | .claimRight => .duty
  | .duty       => .claimRight
  | .privilege  => .noRight
  | .noRight    => .privilege
  | .power      => .liability
  | .liability  => .power
  | .immunity   => .disability
  | .disability => .immunity

/-- Hohfeldian jural opposite of a legal position for the same party. -/
def HohfeldPosition.opposite : HohfeldPosition → HohfeldPosition
  | .claimRight => .noRight
  | .noRight    => .claimRight
  | .duty       => .privilege
  | .privilege  => .duty
  | .power      => .disability
  | .disability => .power
  | .immunity   => .liability
  | .liability  => .immunity

/-- Taking the Hohfeldian correlative twice is the identity. -/
theorem hohfeld_correlative_involutive (p : HohfeldPosition) :
    p.correlative.correlative = p := by
  cases p <;> rfl

/-- Taking the Hohfeldian opposite twice is the identity. -/
theorem hohfeld_opposite_involutive (p : HohfeldPosition) :
    p.opposite.opposite = p := by
  cases p <;> rfl

/-- A structured legal norm with provenance, normative rank, enactment date,
    specificity level, and deontic modality. -/
structure LegalNorm where
  id : String
  source : SectionRef
  enactedOn : Date
  /-- Higher value means more specific (*lex specialis*). -/
  specificity : Nat := 0
  modality : DeonticModality
  deriving DecidableEq, Repr, BEq

/-- Result of resolving a potential conflict between two legal norms `n₁` and `n₂`. -/
inductive ConflictOutcome where
  | compatible
  | firstPrevails (principle : String)
  | secondPrevails (principle : String)
  | unresolvedConflict
  deriving DecidableEq, Repr, BEq

/-- Resolve a norm conflict under Finnish legal doctrine:
    1. *Lex superior derogat legi inferiori* (PL 106 §, 107 §)
    2. *Lex specialis derogat legi generali* (same rank)
    3. *Lex posterior derogat legi priori* (same rank and specificity) -/
def resolveNormConflict (n₁ n₂ : LegalNorm) : ConflictOutcome :=
  if !n₁.modality.conflicts n₂.modality then
    .compatible
  else if n₁.source.statute.rank.precedence > n₂.source.statute.rank.precedence then
    .firstPrevails "lex superior"
  else if n₂.source.statute.rank.precedence > n₁.source.statute.rank.precedence then
    .secondPrevails "lex superior"
  else if n₁.specificity > n₂.specificity then
    .firstPrevails "lex specialis"
  else if n₂.specificity > n₁.specificity then
    .secondPrevails "lex specialis"
  else if n₁.enactedOn.toEpochDays > n₂.enactedOn.toEpochDays then
    .firstPrevails "lex posterior"
  else if n₂.enactedOn.toEpochDays > n₁.enactedOn.toEpochDays then
    .secondPrevails "lex posterior"
  else
    .unresolvedConflict

/-- Theorem (*Perustuslain etusija*, PL 106 §): Whenever a constitutional norm conflicts
    with any non-constitutional norm, the constitutional norm always prevails by *lex superior*. -/
theorem constitution_prevails_on_conflict (c n : LegalNorm)
    (hc : c.source.statute.rank = .constitution)
    (hn : n.source.statute.rank ≠ .constitution)
    (hconf : c.modality.conflicts n.modality = true) :
    resolveNormConflict c n = .firstPrevails "lex superior" := by
  unfold resolveNormConflict
  rw [hconf, hc]
  simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  have hgt : NormRank.constitution.precedence > n.source.statute.rank.precedence := by
    cases hr : n.source.statute.rank with
    | constitution => exact absurd hr hn
    | euPrimaryOrDirect => decide
    | actOfParliament => decide
    | governmentDecree => decide
    | ministryDecree => decide
    | authorityRegulation => decide
  simp [hgt]

/-- Conflict symmetry: `a.conflicts b = b.conflicts a`. -/
theorem deontic_conflicts_symm (a b : DeonticModality) :
    a.conflicts b = b.conflicts a := by
  cases a <;> cases b <;> rfl

end FinnishLaw.Core
