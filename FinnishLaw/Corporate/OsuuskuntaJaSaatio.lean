import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Osuuskuntalaki (421/2013) & Säätiölaki (487/2015)
Cooperatives Act (2026) & Foundations Act (2026)

Sources: Finlex Open Data consolidated statutes
1. Osuuskuntalaki (421/2013, OKL):
   - ELI: `http://data.finlex.fi/eli/sd/2013/421/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2013/421/fin@20260559`
2. Säätiölaki (487/2015, SL):
   - ELI: `http://data.finlex.fi/eli/sd/2015/487/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2015/487/fin@20260388`

Completes all four Finnish private legal entity statutes (alongside *Osakeyhtiölaki* & *Yhdistyslaki*):
- OKL 5 luku 13 § & 29 §: One-member-one-vote democratic default & ≥ 2/3 qualified majority
- SL 1 luku 2–3 §: Minimum foundational capital (**50,000 €**), useful non-business purpose,
  strict prohibition on producing financial benefit for insiders (*lähipiiri*), and 10-year
  cap on corporate founder's retained property rights!
-/

namespace FinnishLaw.Corporate.OsuuskuntaJaSaatio

open FinnishLaw.Core

/-! ## Part I: Osuuskuntalaki (421/2013) — Cooperatives -/

/-- OKL 5 luku 29 §: Qualified 2/3 supermajority of votes cast at Cooperative General Meeting. -/
def passesCooperativeTwoThirds (votesFor votesAgainst : Nat) : Bool :=
  let total := votesFor + votesAgainst
  total > 0 && 3 * votesFor ≥ 2 * total

/-! ## Part II: Säätiölaki (487/2015) — Foundations (*Säätiö*, sr) -/

/-- SL 1 luku 3 § 1 mom.: Minimum statutory foundational capital (*peruspääoma*) = 50,000 €. -/
def minFoundationCapitalCents : NatCents := euros 50000

/-- Founding requirements under Säätiölaki 1 luku 2–3 §. -/
structure FoundationFoundingFacts where
  hasUsefulPurpose : Bool                 -- 1:2 § 1 mom. (hyödyllinen tarkoitus)
  purposeIsBusinessOperation : Bool := false -- 1:2 § 1 mom. (prohibited as purpose!)
  purposeBenefitsInsiders : Bool := false -- 1:2 § 1 mom. (lähipiirin taloudellinen etu prohibited!)
  foundationalCapitalCents : NatCents     -- 1:3 § 1 mom. (≥ 50,000 €)
  deriving DecidableEq, Repr, BEq

/-- Whether a proposed Finnish foundation satisfies Säätiölaki 1 luku 2–3 § core validity rules. -/
def isFoundationFoundingLawful (f : FoundationFoundingFacts) : Bool :=
  f.hasUsefulPurpose &&
  !f.purposeIsBusinessOperation &&
  !f.purposeBenefitsInsiders &&
  f.foundationalCapitalCents ≥ minFoundationCapitalCents

/-! ## Formal Cooperative & Foundation Theorems -/

/-- SL 1 luku 3 §: Any proposed foundation with strictly less than 50,000 € capital CANNOT be formed. -/
theorem foundation_under_50k_invalid (f : FoundationFoundingFacts)
    (hlow : f.foundationalCapitalCents < euros 50000) :
    isFoundationFoundingLawful f = false := by
  unfold isFoundationFoundingLawful minFoundationCapitalCents
  have hnot : ¬ (f.foundationalCapitalCents ≥ euros 50000) := Nat.not_le.mpr hlow
  simp [hnot]

/-- SL 1 luku 2 §: A foundation whose purpose is producing financial benefit for insiders
    (*lähipiiri*) is ALWAYS unlawful regardless of its capital endowment! -/
theorem foundation_benefiting_insiders_prohibited (f : FoundationFoundingFacts)
    (hins : f.purposeBenefitsInsiders = true) :
    isFoundationFoundingLawful f = false := by
  unfold isFoundationFoundingLawful
  simp [hins]

/-- OKL 5 luku 29 §: A cooperative's 2/3 qualified majority strictly implies a simple > 1/2 majority. -/
theorem cooperative_two_thirds_implies_simple (f a : Nat)
    (h : passesCooperativeTwoThirds f a = true) :
    f > a := by
  unfold passesCooperativeTwoThirds at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

end FinnishLaw.Corporate.OsuuskuntaJaSaatio
