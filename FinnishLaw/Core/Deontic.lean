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

/-! ## Polarity-Aware Relational Hohfeldian Positions (Addressing Duty/Privilege Act Negation) -/

/-- A full four-place Hohfeldian legal relation between `bearer` and `counterparty` concerning
    `act` with explicit `actPolarity` (`true` = `φ`, `false` = `¬φ`).
    Modeling polarity explicitly fixes the classic Hohfeldian subtlety:
    the jural opposite of `Duty(A, B, φ)` is `Privilege(A, B, ¬φ)` (liberty NOT to do `φ`),
    whereas `Duty(A, B, φ)` is compatible with `Privilege(A, B, φ)` (`O(φ) → P(φ)`). -/
structure HohfeldRelation (Party Act : Type) where
  bearer : Party
  counterparty : Party
  position : HohfeldPosition
  act : Act
  /-- `true` denotes the positive act `φ`; `false` denotes the omission / negation `¬φ`. -/
  actPolarity : Bool := true
  deriving DecidableEq, Repr, BEq

/-- Jural correlative swaps `bearer` and `counterparty` while preserving the regulated act
    and polarity: `ClaimRight(A, B, φ) ↔ Duty(B, A, φ)`. -/
def HohfeldRelation.correlative {Party Act : Type} (r : HohfeldRelation Party Act) :
    HohfeldRelation Party Act :=
  { bearer := r.counterparty
    counterparty := r.bearer
    position := r.position.correlative
    act := r.act
    actPolarity := r.actPolarity }

/-- Polarity-aware jural opposite for the same `bearer` and `counterparty`:
    for `duty` and `privilege`, the opposite flips `actPolarity` (`Duty(φ) ↔ Privilege(¬φ)`). -/
def HohfeldRelation.opposite {Party Act : Type} (r : HohfeldRelation Party Act) :
    HohfeldRelation Party Act :=
  let flipPol := match r.position with
    | .duty | .privilege => !r.actPolarity
    | _                  => r.actPolarity
  { bearer := r.bearer
    counterparty := r.counterparty
    position := r.position.opposite
    act := r.act
    actPolarity := flipPol }

theorem HohfeldRelation.correlative_involutive {Party Act : Type} (r : HohfeldRelation Party Act) :
    r.correlative.correlative = r := by
  cases r with
  | mk b c p a pol =>
      simp [HohfeldRelation.correlative, hohfeld_correlative_involutive]

theorem HohfeldRelation.opposite_involutive {Party Act : Type} (r : HohfeldRelation Party Act) :
    r.opposite.opposite = r := by
  cases r with
  | mk b c p a pol =>
      cases p <;> simp [HohfeldRelation.opposite, HohfeldPosition.opposite]

theorem HohfeldRelation.duty_opposite_is_privilege_negated_act {Party Act : Type}
    (a b : Party) (φ : Act) :
    ({ bearer := a, counterparty := b, position := .duty, act := φ, actPolarity := true :
        HohfeldRelation Party Act }).opposite =
    { bearer := a, counterparty := b, position := .privilege, act := φ, actPolarity := false } :=
  rfl

/-- Compatibility relation for two first-order Hohfeldian positions of the same bearer toward
    the same counterparty on the same act: `Duty(φ)` and `Privilege(φ)` are compatible, whereas
    `Duty(φ)` and `Privilege(¬φ)` are mutually contradictory. -/
def HohfeldRelation.contradicts {Party Act : Type} [DecidableEq Party] [DecidableEq Act]
    (r₁ r₂ : HohfeldRelation Party Act) : Bool :=
  decide (r₁.bearer = r₂.bearer) &&
  decide (r₁.counterparty = r₂.counterparty) &&
  decide (r₁.act = r₂.act) &&
  decide (r₁.opposite = r₂)

theorem HohfeldRelation.duty_compatible_with_privilege_same_act {Party Act : Type}
    [DecidableEq Party] [DecidableEq Act] (a b : Party) (φ : Act) :
    ({ bearer := a, counterparty := b, position := .duty, act := φ, actPolarity := true :
        HohfeldRelation Party Act }).contradicts
      { bearer := a, counterparty := b, position := .privilege, act := φ, actPolarity := true } = false := by
  simp [HohfeldRelation.contradicts, HohfeldRelation.opposite, HohfeldPosition.opposite]

theorem HohfeldRelation.duty_contradicts_privilege_negated_act {Party Act : Type}
    [DecidableEq Party] [DecidableEq Act] (a b : Party) (φ : Act) :
    ({ bearer := a, counterparty := b, position := .duty, act := φ, actPolarity := true :
        HohfeldRelation Party Act }).contradicts
      { bearer := a, counterparty := b, position := .privilege, act := φ, actPolarity := false } = true := by
  simp [HohfeldRelation.contradicts, HohfeldRelation.opposite, HohfeldPosition.opposite]

/-! ## Contextual, Temporal, and Forum-Aware Norm Conflict Resolution (PL 106 § & 107 §) -/

/-- Forum adjudicating a norm conflict (essential for PL 106 § vs. PL 107 §). -/
inductive ConflictForum where
  | courtOfLaw              -- Tuomioistuin (may invoke PL 106 § and PL 107 §)
  | administrativeAuthority -- Viranomainen (may invoke PL 107 §, NOT PL 106 §)
  deriving DecidableEq, Repr, BEq

/-- Severity of a constitutional conflict under PL 106 § (*ilmeinen ristiriita*). -/
inductive ConflictSeverity where
  | ordinary  -- Resolved via constitution-conforming interpretation
  | manifest  -- Ilmeinen ristiriita (triggers PL 106 § disapplication in a court of law)
  deriving DecidableEq, Repr, BEq

/-- Exact legal conflict-resolution principle invoked. -/
inductive ConflictPrinciple where
  | pl106ConstitutionalPrimacy     -- PL 106 §: court disapplies Act in manifest conflict with PL
  | pl107SubordinateDisapplication -- PL 107 §: any court or authority disapplies subordinate norm
  | euPrimacy                      -- Directly applicable EU law prevails over domestic Act
  | lexSpecialis                   -- Semantic special norm overrides general norm of same rank
  | lexPosterior                   -- Later-enacted norm overrides earlier norm of same rank
  deriving DecidableEq, Repr, BEq

/-- Outcome of contextual, temporal, and forum-aware norm conflict resolution. -/
inductive ContextualConflictOutcome where
  | compatible
  | firstPrevails (principle : ConflictPrinciple)
  | secondPrevails (principle : ConflictPrinciple)
  | conformingInterpretationRequired -- PL 106 § threshold not met (non-court or non-manifest)
  | unresolvedConflict
  deriving DecidableEq, Repr, BEq

/-- A contextual legal norm bound to a specific regulated act `act : Act`, an applicability
    predicate `applies : Ctx → Bool`, and a half-open temporal `ValidityInterval`. -/
structure ContextualNorm (Ctx Act : Type) where
  id : String
  source : SectionRef
  validity : ValidityInterval
  enactedOn : Date
  act : Act
  applies : Ctx → Bool
  modality : DeonticModality

/-- Semantic *lex specialis* subsumption: `spec` is strictly more specific than `gen`
    if every context where `spec` applies is also a context where `gen` applies. -/
def ContextualNorm.isSubsumedBy {Ctx Act : Type} (spec gen : ContextualNorm Ctx Act) : Prop :=
  ∀ ctx : Ctx, spec.applies ctx = true → gen.applies ctx = true

/-- Whether a `NormRank` is a subordinate norm below an Act of Parliament (PL 107 §). -/
def NormRank.isSubordinate : NormRank → Bool
  | .governmentDecree    => true
  | .ministryDecree      => true
  | .authorityRegulation => true
  | _                    => false

/-- Resolve a potential conflict between two contextual norms `n₁` and `n₂` in factual context
    `ctx`, on date `asOf`, before `forum`, with assessed constitutional conflict `severity`,
    and optional semantic *lex specialis* flags (`firstMoreSpecific`, `secondMoreSpecific`).

    Faithfully encodes Finnish constitutional hierarchy:
    - Norms on distinct acts, outside their `ValidityInterval`, or inapplicable in `ctx` are `.compatible`.
    - **PL 106 §**: Constitution overrides an Act of Parliament ONLY in a `.courtOfLaw` when the
      conflict is `.manifest`; otherwise `.conformingInterpretationRequired`.
    - **PL 107 §**: Constitution or Act of Parliament overrides any subordinate decree/regulation
      in BOTH courts and administrative authorities regardless of `severity`.
    - **EU Primacy**: Directly applicable EU law prevails over domestic Acts and decrees.
    - **Lex specialis / lex posterior**: Resolves same-rank conflicts. -/
def resolveContextualConflict {Ctx Act : Type} [DecidableEq Act]
    (n₁ n₂ : ContextualNorm Ctx Act)
    (ctx : Ctx) (asOf : Date)
    (forum : ConflictForum) (severity : ConflictSeverity)
    (firstMoreSpecific secondMoreSpecific : Bool := false) : ContextualConflictOutcome :=
  if n₁.act ≠ n₂.act then
    .compatible
  else if !(n₁.validity.contains asOf && n₂.validity.contains asOf) then
    .compatible
  else if !(n₁.applies ctx && n₂.applies ctx) then
    .compatible
  else if !n₁.modality.conflicts n₂.modality then
    .compatible
  else
    let r₁ := n₁.source.statute.rank
    let r₂ := n₂.source.statute.rank
    if r₁ = .constitution ∧ r₂ = .actOfParliament then
      if forum = .courtOfLaw ∧ severity = .manifest then
        .firstPrevails .pl106ConstitutionalPrimacy
      else
        .conformingInterpretationRequired
    else if r₂ = .constitution ∧ r₁ = .actOfParliament then
      if forum = .courtOfLaw ∧ severity = .manifest then
        .secondPrevails .pl106ConstitutionalPrimacy
      else
        .conformingInterpretationRequired
    else if r₁.precedence > r₂.precedence then
      if r₂.isSubordinate then
        .firstPrevails .pl107SubordinateDisapplication
      else if r₁ = .euPrimaryOrDirect then
        .firstPrevails .euPrimacy
      else
        .firstPrevails .pl106ConstitutionalPrimacy
    else if r₂.precedence > r₁.precedence then
      if r₁.isSubordinate then
        .secondPrevails .pl107SubordinateDisapplication
      else if r₂ = .euPrimaryOrDirect then
        .secondPrevails .euPrimacy
      else
        .secondPrevails .pl106ConstitutionalPrimacy
    else if firstMoreSpecific && !secondMoreSpecific then
      .firstPrevails .lexSpecialis
    else if secondMoreSpecific && !firstMoreSpecific then
      .secondPrevails .lexSpecialis
    else if n₁.enactedOn.toEpochDays > n₂.enactedOn.toEpochDays then
      .firstPrevails .lexPosterior
    else if n₂.enactedOn.toEpochDays > n₁.enactedOn.toEpochDays then
      .secondPrevails .lexPosterior
    else
      .unresolvedConflict

/-- Two norms regulating distinct acts NEVER conflict. -/
theorem resolveContextualConflict_distinct_acts {Ctx Act : Type} [DecidableEq Act]
    (n₁ n₂ : ContextualNorm Ctx Act) (ctx : Ctx) (asOf : Date)
    (forum : ConflictForum) (severity : ConflictSeverity)
    (s₁ s₂ : Bool) (hne : n₁.act ≠ n₂.act) :
    resolveContextualConflict n₁ n₂ ctx asOf forum severity s₁ s₂ = .compatible := by
  unfold resolveContextualConflict
  simp [hne]

/-- Two norms cannot conflict in a factual context where either norm does not apply. -/
theorem resolveContextualConflict_inapplicable_left {Ctx Act : Type} [DecidableEq Act]
    (n₁ n₂ : ContextualNorm Ctx Act) (ctx : Ctx) (asOf : Date)
    (forum : ConflictForum) (severity : ConflictSeverity)
    (s₁ s₂ : Bool) (hnot : n₁.applies ctx = false) :
    resolveContextualConflict n₁ n₂ ctx asOf forum severity s₁ s₂ = .compatible := by
  unfold resolveContextualConflict
  by_cases hact : n₁.act ≠ n₂.act
  · simp [hact]
  · by_cases hval : (n₁.validity.contains asOf && n₂.validity.contains asOf) = true
    · simp [hact, hval, hnot]
    · simp [hact, hval]

/-- Two norms cannot conflict on a date outside either norm's temporal validity interval. -/
theorem resolveContextualConflict_inactive_right {Ctx Act : Type} [DecidableEq Act]
    (n₁ n₂ : ContextualNorm Ctx Act) (ctx : Ctx) (asOf : Date)
    (forum : ConflictForum) (severity : ConflictSeverity)
    (s₁ s₂ : Bool) (hnot : n₂.validity.contains asOf = false) :
    resolveContextualConflict n₁ n₂ ctx asOf forum severity s₁ s₂ = .compatible := by
  unfold resolveContextualConflict
  by_cases hact : n₁.act ≠ n₂.act
  · simp [hact]
  · simp [hact, hnot]

/-- **PL 106 § Court-and-Manifest Primacy Theorem**: When a constitutional norm and an Act of
    Parliament both apply on `asOf` to the same act with conflicting modalities, the Constitution
    prevails in a court of law when the conflict is manifest (*ilmeinen ristiriita*). -/
theorem resolveContextualConflict_pl106_court_manifest {Ctx Act : Type} [DecidableEq Act]
    (c a : ContextualNorm Ctx Act) (ctx : Ctx) (asOf : Date) (s₁ s₂ : Bool)
    (hact : c.act = a.act)
    (hvc : c.validity.contains asOf = true) (hva : a.validity.contains asOf = true)
    (hac : c.applies ctx = true) (haa : a.applies ctx = true)
    (hconf : c.modality.conflicts a.modality = true)
    (hrc : c.source.statute.rank = .constitution)
    (hra : a.source.statute.rank = .actOfParliament) :
    resolveContextualConflict c a ctx asOf .courtOfLaw .manifest s₁ s₂ =
      .firstPrevails .pl106ConstitutionalPrimacy := by
  unfold resolveContextualConflict
  simp [hact, hvc, hva, hac, haa, hconf, hrc, hra]

/-- **PL 106 § Institutional Limit Theorem**: Outside a court of law (e.g., before an administrative
    authority) OR when a conflict between the Constitution and an Act of Parliament is not manifest,
    PL 106 § disapplication cannot be invoked and constitution-conforming interpretation is required. -/
theorem resolveContextualConflict_pl106_non_court_or_ordinary {Ctx Act : Type} [DecidableEq Act]
    (c a : ContextualNorm Ctx Act) (ctx : Ctx) (asOf : Date)
    (forum : ConflictForum) (severity : ConflictSeverity) (s₁ s₂ : Bool)
    (hact : c.act = a.act)
    (hvc : c.validity.contains asOf = true) (hva : a.validity.contains asOf = true)
    (hac : c.applies ctx = true) (haa : a.applies ctx = true)
    (hconf : c.modality.conflicts a.modality = true)
    (hrc : c.source.statute.rank = .constitution)
    (hra : a.source.statute.rank = .actOfParliament)
    (hlim : forum ≠ .courtOfLaw ∨ severity ≠ .manifest) :
    resolveContextualConflict c a ctx asOf forum severity s₁ s₂ =
      .conformingInterpretationRequired := by
  unfold resolveContextualConflict
  cases forum <;> cases severity <;> simp [hact, hvc, hva, hac, haa, hconf, hrc, hra] at hlim ⊢

/-- **PL 107 § Universal Subordinate Disapplication Theorem**: Whenever a constitutional norm or
    Act of Parliament conflicts with a subordinate decree or authority regulation on the same act,
    the higher norm prevails in EVERY forum (both courts and administrative authorities) and
    regardless of whether the conflict is labeled manifest or ordinary. -/
theorem resolveContextualConflict_pl107_any_forum {Ctx Act : Type} [DecidableEq Act]
    (hi sub : ContextualNorm Ctx Act) (ctx : Ctx) (asOf : Date)
    (forum : ConflictForum) (severity : ConflictSeverity) (s₁ s₂ : Bool)
    (hact : hi.act = sub.act)
    (hvh : hi.validity.contains asOf = true) (hvs : sub.validity.contains asOf = true)
    (hah : hi.applies ctx = true) (has : sub.applies ctx = true)
    (hconf : hi.modality.conflicts sub.modality = true)
    (hhi : hi.source.statute.rank = .constitution ∨ hi.source.statute.rank = .actOfParliament)
    (hsub : sub.source.statute.rank.isSubordinate = true) :
    resolveContextualConflict hi sub ctx asOf forum severity s₁ s₂ =
      .firstPrevails .pl107SubordinateDisapplication := by
  unfold resolveContextualConflict
  cases hhi with
  | inl hc =>
      cases hrs : sub.source.statute.rank <;>
        simp [hact, hvh, hvs, hah, has, hconf, hc, hrs, NormRank.isSubordinate, NormRank.precedence] at hsub ⊢
  | inr ha =>
      cases hrs : sub.source.statute.rank <;>
        simp [hact, hvh, hvs, hah, has, hconf, ha, hrs, NormRank.isSubordinate, NormRank.precedence] at hsub ⊢

end FinnishLaw.Core
