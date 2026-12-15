import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Laki välimiesmenettelystä (967/1992) — Arbitration Act

Source: Finlex Open Data consolidated statute
- ELI: `http://data.finlex.fi/eli/sd/1992/967/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/1992/967/fin@20150754`

Commercial contracts in Finland very frequently include arbitration clauses (e.g. FAI /
Finland Arbitration Institute). This module formalizes the core statutory framework:
- 2–3 §: Arbitrability (civil/commercial disputes amenable to settlement) & written form
  requirement for arbitration agreements (*välityssopimus*)
- 5 §: Court jurisdiction bar upon timely objection (before answering on the merits),
  while preserving judicial power to issue interim protective measures (*turvaamistoimi*)
- 40 §: Automatic nullity (*mitättömyys*) of an arbitral award (4 statutory grounds)
- 41 §: Setting aside (*kumoaminen*) of an arbitral award (4 statutory grounds, waiver rule,
  and strict **3-month** statutory time limit from receipt of award!)
-/

namespace FinnishLaw.Procedural.Valimiesmenettelylaki

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## 2–3 § Written Arbitration Agreement & Arbitrability -/

/-- Form of an arbitration agreement under Arbitration Act 3 §. -/
inductive ArbitrationAgreementForm where
  | oralOnly
  | signedDocument
  | writtenCorrespondenceOrElectronic
  | writtenReferenceToTermsContainingClause -- 3 § 3 mom.
  deriving DecidableEq, Repr, BEq

/-- Whether an arbitration agreement satisfies the written form requirement of 3 §. -/
def isWrittenArbitrationAgreement : ArbitrationAgreementForm → Bool
  | .oralOnly => false
  | _         => true

/-- Whether a dispute is validly covered by an enforceable arbitration agreement (2–3 §). -/
def isValidArbitrationAgreement
    (disputeAmenableToSettlement : Bool)
    (form : ArbitrationAgreementForm) : Bool :=
  disputeAmenableToSettlement && isWrittenArbitrationAgreement form

/-! ## 5 § Court Dismissal Upon Timely Objection -/

/-- General court's procedural action when sued despite a valid arbitration agreement (5 §). -/
inductive CourtJurisdictionAction where
  | dismissToArbitration        -- 5 § 1 mom.: objection raised before answering on merits
  | proceedInCourt              -- No valid agreement OR respondent waived objection
  | mayGrantInterimMeasuresOnly -- 5 § 2 mom.: courts retain interim-measures power
  deriving DecidableEq, Repr, BEq

def evaluateCourtAction
    (validAgreement : Bool)
    (isInterimMeasureRequest : Bool)
    (respondentObjectedBeforeMerits : Bool) : CourtJurisdictionAction :=
  if isInterimMeasureRequest then
    .mayGrantInterimMeasuresOnly
  else if validAgreement && respondentObjectedBeforeMerits then
    .dismissToArbitration
  else
    .proceedInCourt

/-! ## 40 § Nullity (*Mitätömyys*) & 41 § Setting Aside (*Kumoaminen*) of Arbitral Awards -/

/-- Grounds for automatic nullity (*mitättömyys*) of an arbitral award under 40 §. -/
structure AwardNullityFacts where
  /-- 1 kohta: Decided a non-arbitrable matter under Finnish law. -/
  decidedNonArbitrableMatter : Bool := false
  /-- 2 kohta: Contrary to Finnish public policy (*ordre public* / oikeusjärjestyksen perusteet). -/
  contraryToPublicPolicy : Bool := false
  /-- 3 kohta: So obscure or incomplete that it cannot be ascertained what was decided. -/
  obscureOrIncomplete : Bool := false
  /-- 4 kohta: Not in writing or lacking required signatures (without majority signed + reason). -/
  notWrittenOrImproperlySigned : Bool := false
  deriving DecidableEq, Repr, BEq

def isAwardNull (f : AwardNullityFacts) : Bool :=
  f.decidedNonArbitrableMatter ||
  f.contraryToPublicPolicy ||
  f.obscureOrIncomplete ||
  f.notWrittenOrImproperlySigned

/-- Grounds for setting aside (*kumoaminen*) an arbitral award under 41 § 1–3 mom. -/
structure AwardSetAsideFacts where
  /-- 1 kohta: Arbitrators exceeded their jurisdiction. -/
  exceededJurisdiction : Bool := false
  /-- 2 kohta: Arbitrator not properly appointed. -/
  improperAppointment : Bool := false
  /-- 3 kohta: Arbitrator disqualified (10 §) and timely challenge rejected or discovered late. -/
  disqualifiedArbitrator : Bool := false
  /-- 4 kohta: Party denied sufficient opportunity to present their case (due process!). -/
  deniedOpportunityToPresentCase : Bool := false
  /-- 41 § 2 mom.: Party waived grounds 1–3 by answering on merits without objection. -/
  waivedGrounds1To3 : Bool := false
  /-- Date party received the award & date action to set aside was filed (3-month limit!). -/
  awardReceivedDate : Date
  setAsideFiledDate : Date
  deriving DecidableEq, Repr, BEq

/-- Strict 3-month statutory deadline to file a set-aside action (41 § 3 mom. + Määräaikalaki). -/
def setAsideDeadline (awardReceivedDate : Date) : Date :=
  statutoryDeadline awardReceivedDate (.months 3)

/-- Whether a court may set aside an arbitral award under 41 §. -/
def canSetAsideAward (f : AwardSetAsideFacts) : Bool :=
  let timely := decide (f.setAsideFiledDate ≤ setAsideDeadline f.awardReceivedDate)
  let waivableGround :=
    (f.exceededJurisdiction || f.improperAppointment || f.disqualifiedArbitrator) &&
    !f.waivedGrounds1To3
  timely && (waivableGround || f.deniedOpportunityToPresentCase)

/-! ## Formal Arbitration Act Theorems -/

/-- 3 §: An oral-only arbitration agreement is NEVER valid under Finnish law. -/
theorem oral_arbitration_agreement_invalid (settleable : Bool) :
    isValidArbitrationAgreement settleable .oralOnly = false := by
  simp [isValidArbitrationAgreement, isWrittenArbitrationAgreement]

/-- 5 § 2 mom.: Even with a valid arbitration clause, Finnish courts ALWAYS retain power to
    grant interim protective measures (*turvaamistoimi*). -/
theorem interim_measures_always_available (valid obj : Bool) :
    evaluateCourtAction valid true obj = .mayGrantInterimMeasuresOnly := by
  rfl

/-- 40 § 1 mom. 2 kohta: An arbitral award violating Finnish public policy (*ordre public*)
    is automatically null and void (*mitätön*), requiring no 3-month set-aside action! -/
theorem public_policy_violation_renders_award_null (f : AwardNullityFacts)
    (h : f.contraryToPublicPolicy = true) :
    isAwardNull f = true := by
  unfold isAwardNull
  simp [h]

/-- 41 § 2 mom.: Denial of a party's opportunity to present their case (41 § 1 mom. 4 kohta)
    is NOT extinguished by the 41 § 2 mom. waiver rule (unlike grounds 1–3)! -/
theorem due_process_denial_not_waived (f : AwardSetAsideFacts)
    (hdue : f.deniedOpportunityToPresentCase = true)
    (htimely : f.setAsideFiledDate ≤ setAsideDeadline f.awardReceivedDate) :
    canSetAsideAward f = true := by
  unfold canSetAsideAward
  simp [hdue, htimely]

/-- 41 § 3 mom.: Any set-aside action filed strictly after the 3-month statutory deadline fails. -/
theorem late_set_aside_action_barred (f : AwardSetAsideFacts)
    (hlate : setAsideDeadline f.awardReceivedDate < f.setAsideFiledDate) :
    canSetAsideAward f = false := by
  unfold canSetAsideAward
  have hnot : ¬ (f.setAsideFiledDate ≤ setAsideDeadline f.awardReceivedDate) := by
    intro hle
    exact (Int.not_le.mpr hlate) hle
  simp [hnot]

end FinnishLaw.Procedural.Valimiesmenettelylaki
