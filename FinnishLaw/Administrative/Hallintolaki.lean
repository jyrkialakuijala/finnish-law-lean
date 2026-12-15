import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Hallintolaki (434/2003) — Administrative Procedure Act

Source: Finlex Open Data consolidated statute
- ELI: `http://data.finlex.fi/eli/sd/2003/434/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/2003/434/fin@20250541`

Formalizes core procedural safeguards of Finnish public administration:
- 6 §: Principles of good administration (*Hallinnon oikeusperiaatteet*)
- 27–28 §: Disqualification / recusal of public officials (*Esteellisyys* — all 7 grounds)
- 34 §: Right of a party to be heard (*Asianosaisen kuuleminen* + 5 statutory exceptions)
- 45 §: Duty to state reasons (*Päätöksen perusteleminen*)
- 49 c §: 30-day time limit for requesting administrative review (*Oikaisuvaatimusaika*)
- 59 §: Ordinary service by mail (*Tavallinen tiedoksianto* — 7-day presumption)
-/

namespace FinnishLaw.Administrative.Hallintolaki

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## 27–28 § Disqualification of a Public Official (*Esteellisyys*) -/

/-- All seven statutory grounds of disqualification under Hallintolaki 28 § 1 mom. -/
structure DisqualificationFacts where
  /-- 1 kohta: Official or close person (*läheinen*) is a party (*asianosainen*). -/
  selfOrCloseIsParty : Bool := false
  /-- 2 kohta: Official or close person assists or represents a party or specially affected person. -/
  selfOrCloseRepresentsParty : Bool := false
  /-- 3 kohta: Special benefit or harm (*erityinen hyöty tai vahinko*) expected for official
      or close family (28 § 2 mom. 1 kohta). -/
  specialBenefitOrHarmExpected : Bool := false
  /-- 4 kohta: Official is in employment or case-related assignment with party / affected person. -/
  employmentOrAssignmentWithParty : Bool := false
  /-- 5 kohta: Official or close family is board/management/CEO of party or affected entity. -/
  boardOrManagementInPartyEntity : Bool := false
  /-- 6 kohta: Official or close family is on agency board in a steering/supervision matter. -/
  agencyBoardSupervisionMatter : Bool := false
  /-- 7 kohta: General clause — confidence in impartiality endangered for another special reason. -/
  impartialityOtherwiseEndangered : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Whether the official is disqualified (*esteellinen*) under Hallintolaki 28 § 1 mom. -/
def isDisqualified (f : DisqualificationFacts) : Bool :=
  f.selfOrCloseIsParty ||
  f.selfOrCloseRepresentsParty ||
  f.specialBenefitOrHarmExpected ||
  f.employmentOrAssignmentWithParty ||
  f.boardOrManagementInPartyEntity ||
  f.agencyBoardSupervisionMatter ||
  f.impartialityOtherwiseEndangered

/-- Hallintolaki 27 § 1 mom.: A disqualified official may not participate in handling the matter
    nor be present when it is decided. -/
def mayHandleMatter (f : DisqualificationFacts) : Bool :=
  !isDisqualified f

/-! ## 34 § Right to be Heard (*Asianosaisen kuuleminen*) -/

/-- Explicit statutory exceptions to the hearing obligation under Hallintolaki 34 § 2 mom. -/
inductive HearingException where
  | dismissedOrManifestlyUnfounded     -- 1 kohta: tutkimatta jättäminen / heti perusteeton
  | employmentOrVoluntaryTraining      -- 2 kohta: palvelussuhteeseen / vapaaehtoiseen koulutukseen ottaminen
  | applicantTraitAssessmentBenefit    -- 3 kohta: hakijan ominaisuuksien arviointiin perustuva etu
  | dangerToPurposeOrHealthSafetyEnv   -- 4 kohta: tarkoituksen vaarantuminen / huomattava haitta
  | grantedWithoutOtherPartyOrManifestlyUnnecessary -- 5 kohta: hyväksytään / ilmeisen tarpeetonta
  deriving DecidableEq, Repr, BEq

/-- Procedural compliance check for 34 §: either the party was given an opportunity to be heard,
    or a valid 34 § 2 mom. statutory exception applies. -/
def hearingRequirementSatisfied (partyHeard : Bool) (exception : Option HearingException) : Bool :=
  partyHeard || exception.isSome

/-! ## 59 § Ordinary Service & 49 c § Administrative Review Deadline -/

/-- Statutory presumption for ordinary postal service (Hallintolaki 59 § 2 mom.):
    The recipient is deemed to have received notice on the 7th day after dispatch,
    unless proven otherwise. For a public authority, notice occurs on actual arrival date. -/
def serviceDateOrdinary (dispatchDate : Date) (isAuthorityRecipient : Bool)
    (provenActualReceipt : Option Date := none) : Date :=
  match provenActualReceipt with
  | some actual => actual
  | none =>
    if isAuthorityRecipient then dispatchDate
    else dispatchDate.addDays 7

/-- Administrative review time limit under Hallintolaki 49 c § (30 days from receipt),
    adjusted under Määräaikalaki 2 § & 5 §. -/
def reviewRequestDeadline (receiptDate : Date) : Date :=
  statutoryDeadline receiptDate (.days 30)

/-- Full pipeline: from ordinary mail dispatch date (59 §) to final permissible filing date
    for an administrative review request (*oikaisuvaatimus*, 49 c §). -/
def reviewDeadlineFromMailDispatch (dispatchDate : Date)
    (provenActualReceipt : Option Date := none) : Date :=
  reviewRequestDeadline (serviceDateOrdinary dispatchDate false provenActualReceipt)

/-- Admissibility of an administrative review request under Hallintolaki 49 c § 2 mom.:
    If filed after the 30-day statutory deadline, it is dismissed without consideration
    (*jätetään tutkimatta*). -/
inductive ReviewAdmissibility where
  | admissible
  | inadmissibleLate -- Jätetään tutkimatta (49 c § 2 mom.)
  deriving DecidableEq, Repr, BEq

def checkReviewAdmissibility (receiptDate filingDate : Date) : ReviewAdmissibility :=
  if filingDate ≤ reviewRequestDeadline receiptDate then
    .admissible
  else
    .inadmissibleLate

/-! ## Overall Administrative Decision Procedural Validity -/

structure DecisionProcedureRecord where
  officialDisqualification : DisqualificationFacts
  partyHeard : Bool
  hearingException : Option HearingException
  reasonsStated : Bool
  reasoningExceptionApplies : Bool := false -- 45 § 2 mom.
  appealInstructionsAttached : Bool         -- 46–47 §
  deriving DecidableEq, Repr, BEq

/-- Whether an administrative decision satisfies core Hallintolaki procedural safeguards
    (27–28 § impartiality, 34 § hearing, 45 § reasoning). -/
def isProcedurallyValid (rec : DecisionProcedureRecord) : Bool :=
  mayHandleMatter rec.officialDisqualification &&
  hearingRequirementSatisfied rec.partyHeard rec.hearingException &&
  (rec.reasonsStated || rec.reasoningExceptionApplies)

/-! ## Formal Administrative Law Theorems -/

/-- Hallintolaki 27 § & 28 §: If an official (or close person) is a party, they cannot
    participate in handling the matter, rendering the decision procedurally invalid. -/
theorem party_official_invalidates_decision (rec : DecisionProcedureRecord)
    (h : rec.officialDisqualification.selfOrCloseIsParty = true) :
    isProcedurallyValid rec = false := by
  unfold isProcedurallyValid mayHandleMatter isDisqualified
  simp [h]

/-- Hallintolaki 34 §: Without hearing the party and without a statutory 34 § 2 mom. exception,
    an administrative decision is procedurally invalid. -/
theorem unheard_without_exception_invalid (rec : DecisionProcedureRecord)
    (h1 : rec.partyHeard = false) (h2 : rec.hearingException = none) :
    isProcedurallyValid rec = false := by
  unfold isProcedurallyValid hearingRequirementSatisfied
  simp [h1, h2]

/-- Hallintolaki 59 § + 49 c § + Määräaikalaki 5 § verified example:
    Decision mailed 1.11.2026 → presumed received 8.11.2026 (+7 days) →
    +30 days = 8.12.2026 (Tuesday, business day) → filing on 8.12.2026 is admissible,
    filing on 9.12.2026 is inadmissible (*jätetään tutkimatta*). -/
theorem mail_review_deadline_example :
    let dispatch : Date := { year := 2026, month := 11, day := 1 }
    let receipt := serviceDateOrdinary dispatch false none
    receipt = { year := 2026, month := 11, day := 8 } ∧
    reviewRequestDeadline receipt = { year := 2026, month := 12, day := 8 } ∧
    checkReviewAdmissibility receipt { year := 2026, month := 12, day := 8 } = .admissible ∧
    checkReviewAdmissibility receipt { year := 2026, month := 12, day := 9 } = .inadmissibleLate := by
  decide

end FinnishLaw.Administrative.Hallintolaki
