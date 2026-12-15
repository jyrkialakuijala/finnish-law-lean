import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Commercial Agents, Partnerships, Unfair Business Practices, Consumer Board & Financial Collateral (5 Statutes)

Sources: Finlex Open Data consolidated statutes
1. Laki kauppaedustajista ja myyntimiehistä (417/1992): `1992/417/fin@20180646` (23 § 1..6 mo notice)
2. Laki avoimesta yhtiöstä ja kommandiittiyhtiöstä (389/1988, AKYL): `1988/389/fin@20250545` (1:1 § unlimited general vs capped silent partner)
3. Laki sopimattomasta menettelystä elinkeinotoiminnassa (1061/1978, SopMenL): `1978/1061/fin@20180596` (2 § false/misleading business claims ban)
4. Laki kuluttajariitalautakunnasta (8/2007): `2007/8/fin@20251495` (19–20 § free non-binding recommendation, non-appealable, does not bar court suit)
5. Rahoitusvakuuslaki (11/2004): `2004/11/fin@20210245` (6–7 § insolvency-proof close-out netting & realization)
-/

namespace FinnishLaw.Civil.KauppaedustusYhtioJaVakuus

open FinnishLaw.Core

/-! ## 1. Laki kauppaedustajista ja myyntimiehistä (417/1992, 23 §) -/

/-- Kauppaedustajalaki 23 §: Statutory minimum termination notice (in months) for an indefinite
    commercial agency agreement in its `contractYear` (1-indexed: 1 mo in yr 1 .. capped at 6 mo). -/
def commercialAgentNoticeMonths (startedContractYear : Nat) : Nat :=
  min (max 1 startedContractYear) 6

/-! ## 2. Partnerships Act (389/1988, 1 luku 1 §) -/

inductive PartnerKind where
  | generalPartner   -- Vastuunalainen yhtiömies: unlimited personal joint & several liability
  | silentPartner    -- Äänetön yhtiömies (Ky): liability capped at agreed capital contribution
  deriving DecidableEq, Repr, BEq

def partnerMaxDebtLiabilityCents
    (kind : PartnerKind)
    (partnershipDebtCents agreedCapitalContributionCents : NatCents) : NatCents :=
  match kind with
  | .generalPartner => partnershipDebtCents
  | .silentPartner => min partnershipDebtCents agreedCapitalContributionCents

/-! ## 3. Unfair Business (1061/1978), Consumer Board (8/2007) & Financial Collateral (11/2004) -/

/-- SopMenL 2 §: Commercial expression is unlawful if false/misleading AND apt to affect demand/supply
    or harm another trader's business. -/
def violatesUnfairBusinessPracticesAct
    (isFalseOrMisleading : Bool)
    (aptToAffectDemandOrHarmCompetitor : Bool) : Bool :=
  isFalseOrMisleading && aptToAffectDemandOrHarmCompetitor

/-- Kuluttajariitalautakuntalaki 19–20 §: Board rulings are free, non-enforceable recommendations,
    cannot be appealed, and never bar bringing the dispute to District Court. -/
structure ConsumerBoardDecisionProperties where
  isFreeOfBoardFees : Bool := true
  isEnforceableJudgment : Bool := false
  isAppealable : Bool := false
  barsDistrictCourtAction : Bool := false
  deriving DecidableEq, Repr, BEq

def statutoryConsumerBoardProperties : ConsumerBoardDecisionProperties := {}

/-- Rahoitusvakuuslaki 7 §: Pre-insolvency financial collateral obligations may be netted even
    despite bankruptcy or restructuring proceedings (safe harbour from TakSL clawback!). -/
def isCloseOutNettingProtectedInInsolvency (aroseBeforeInsolvencyCommencement : Bool) : Bool :=
  aroseBeforeInsolvencyCommencement

/-! ## Formal Commercial Agency, Partnership & Collateral Theorems -/

/-- Kauppaedustajalaki 23 §: Commercial agent notice is ALWAYS between 1 and 6 months, and
    monotonically non-decreasing with contract duration. -/
theorem commercial_agent_notice_bounds_and_mono (y₁ y₂ : Nat) (h : y₁ ≤ y₂) :
    1 ≤ commercialAgentNoticeMonths y₁ ∧
    commercialAgentNoticeMonths y₁ ≤ 6 ∧
    commercialAgentNoticeMonths y₁ ≤ commercialAgentNoticeMonths y₂ := by
  unfold commercialAgentNoticeMonths
  omega

/-- AKYL 1:1 §: A silent partner (*äänetön yhtiömies*) in a Kommandiittiyhtiö NEVER owes more
    than the agreed capital contribution, while a general partner is liable for the full debt. -/
theorem silent_partner_capped_vs_general_unlimited (debt cap : Nat) :
    partnerMaxDebtLiabilityCents .silentPartner debt cap ≤ cap ∧
    partnerMaxDebtLiabilityCents .generalPartner debt cap = debt := by
  unfold partnerMaxDebtLiabilityCents
  dsimp only [NatCents]
  exact ⟨Nat.min_le_right debt cap, rfl⟩

/-- Consumer Disputes Board (8/2007) 20 §: Decisions are non-enforceable recommendations that
    do not block District Court litigation. -/
theorem consumer_board_is_free_nonbinding_recommendation :
    statutoryConsumerBoardProperties.isFreeOfBoardFees = true ∧
    statutoryConsumerBoardProperties.isEnforceableJudgment = false ∧
    statutoryConsumerBoardProperties.barsDistrictCourtAction = false := by
  decide

end FinnishLaw.Civil.KauppaedustusYhtioJaVakuus
