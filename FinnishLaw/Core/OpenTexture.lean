/-!
# Core Open-Texture Legal Standards, Judicial Findings, and Fault Hierarchy

Cleanly separates deterministic statutory computation from open-textured legal standards
(*joustavat oikeusnormit*, such as *hyvä tapa*, *kohtuuttomuus*, *törkeä huolimattomuus*,
*kunniaton ja arvoton menettely*, and *vilpitön mieli*) that require human judicial
evaluation by a court or tribunal.

Provides:
- `JudicialFinding Tag`: three-valued factual/evaluative finding distinguishing established,
  negated, and unassessed open-textured predicates (eliminating silent `Bool` default bias).
- `FaultDegree`: canonical totally-ordered five-level Finnish civil/commercial fault scale
  (`none < slight < ordinary < gross < intentional`) shared across `Kauppalaki`,
  `Vahingonkorvauslaki`, `Oikeustoimilaki`, and KKO precedents.
- `OpenPredicate Ctx`: abstract propositional predicate `Ctx → Prop` for parametric
  theorems over open-textured standards.
-/

namespace FinnishLaw.Core

/-- Three-valued judicial evaluation of an open-textured legal standard, preventing silent
    default coercion of unassessed facts into `true` or `false`. -/
inductive JudicialFinding (Tag : Type) where
  | established (basis : Tag)
  | negated
  | unassessed
  deriving DecidableEq, Repr, BEq

/-- Whether a judicial finding was affirmatively established. -/
def JudicialFinding.isEstablished {Tag : Type} : JudicialFinding Tag → Bool
  | .established _ => true
  | .negated       => false
  | .unassessed    => false

/-- Whether a judicial finding has been explicitly adjudicated (not left unassessed). -/
def JudicialFinding.isAdjudicated {Tag : Type} : JudicialFinding Tag → Bool
  | .unassessed => false
  | _           => true

/-- Canonical five-tier Finnish fault / culpability scale (*tuottamusasteikko*):
    - `none`: strict / faultless (*ei tuottamusta*)
    - `slight`: slight negligence (*lievä huolimattomuus*, VahL 4:1 § 1 mom.)
    - `ordinary`: ordinary negligence (*tavallinen huolimattomuus*)
    - `gross`: gross negligence (*törkeä huolimattomuus*, KL 33 §, KKO 2025:3, KKO 2016:69)
    - `intentional`: intent (*tahallisuus*, VahL 4:1 § 2 mom.) -/
inductive FaultDegree where
  | none
  | slight
  | ordinary
  | gross
  | intentional
  deriving DecidableEq, Repr, BEq

/-- Numeric severity rank of a `FaultDegree`. -/
def FaultDegree.rank : FaultDegree → Nat
  | .none        => 0
  | .slight      => 1
  | .ordinary    => 2
  | .gross       => 3
  | .intentional => 4

instance : LE FaultDegree where
  le a b := a.rank ≤ b.rank

instance : LT FaultDegree where
  lt a b := a.rank < b.rank

instance (a b : FaultDegree) : Decidable (a ≤ b) :=
  inferInstanceAs (Decidable (a.rank ≤ b.rank))

instance (a b : FaultDegree) : Decidable (a < b) :=
  inferInstanceAs (Decidable (a.rank < b.rank))

/-- Whether a fault degree reaches at least gross negligence (*törkeä huolimattomuus* or intent). -/
def FaultDegree.isAtLeastGross (f : FaultDegree) : Bool :=
  decide (FaultDegree.gross ≤ f)

/-- Whether conduct is at least ordinarily negligent (exceeds slight negligence). -/
def FaultDegree.exceedsSlight (f : FaultDegree) : Bool :=
  decide (FaultDegree.ordinary ≤ f)

theorem FaultDegree.le_refl (f : FaultDegree) : f ≤ f := Nat.le_refl f.rank

theorem FaultDegree.le_trans {a b c : FaultDegree} (h₁ : a ≤ b) (h₂ : b ≤ c) : a ≤ c :=
  Nat.le_trans h₁ h₂

theorem FaultDegree.strict_chain :
    FaultDegree.none < FaultDegree.slight ∧
    FaultDegree.slight < FaultDegree.ordinary ∧
    FaultDegree.ordinary < FaultDegree.gross ∧
    FaultDegree.gross < FaultDegree.intentional := by
  decide

theorem FaultDegree.isAtLeastGross_mono {a b : FaultDegree} (hle : a ≤ b)
    (ha : a.isAtLeastGross = true) : b.isAtLeastGross = true := by
  cases a <;> cases b <;> revert hle ha <;> decide

/-- Open-textured statutory standard for dishonorable/unworthy conduct or bad faith
    (OikTL 33 §, KL 33 § *kunniaton ja arvoton menettely*). -/
inductive DishonorableConduct where
  | none
  | badFaithKnowledge          -- Counterparty knew or ought to have known (OikTL 29-32 §)
  | contraryToHonorAndGoodFaith -- Kunniaton ja arvoton menettely (OikTL 33 § / KL 33 §)
  | fraudulentDeception        -- Petollinen viettely (OikTL 30 §)
  deriving DecidableEq, Repr, BEq

/-- Abstract open-textured legal predicate (`Ctx → Prop`) parameterized over a factual context,
    allowing theorems to prove structural legal properties independent of how a court resolves
    the vague standard. -/
abbrev OpenPredicate (Ctx : Type) := Ctx → Prop

end FinnishLaw.Core
