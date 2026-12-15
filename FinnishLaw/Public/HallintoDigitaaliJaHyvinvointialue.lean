import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time

/-!
# Digital Services, E-Government, Information Management, EIA & Wellbeing Services Counties (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2026!)
1. Laki digitaalisten palvelujen tarjoamisesta (306/2019): `2019/306/fin@20261198` (10 § 14-day accessibility response)
2. Laki sähköisestä asioinnista viranomaistoiminnassa (13/2003): `2003/13/fin@20260211` (19 § 3-day ordinary electronic service presumption)
3. Laki julkisen hallinnon tiedonhallinnasta (906/2019): `2019/906/fin@20260530` (22 § mandatory technical API for recurring inter-agency transfers)
4. Laki ympäristövaikutusten arviointimenettelystä (252/2017, YVA-laki): `2017/252/fin@20260786` (3 § mandatory EIA trigger)
5. Laki hyvinvointialueesta (611/2021): `2021/611/fin@20260940` (24 § regional council minimum odd sizes: 59 / 69 / 79 / 89)
-/

namespace FinnishLaw.Public.HallintoDigitaaliJaHyvinvointialue

open FinnishLaw.Core

/-! ## 1. Asiointilaki (13/2003, 19 §) & Digipalvelulaki (306/2019, 10 §) -/

/-- Asiointilaki 19 § 2 mom.: Ordinary electronic service (*tavallinen sähköinen tiedoksianto*)
    is statutorily presumed received on the **3rd day** after sending (absent proof otherwise). -/
def ordinaryElectronicServiceDate (sentDate : Date) : Date :=
  sentDate.addDays 3

/-- Digipalvelulaki 10 §: Public-sector digital service provider must respond to accessibility
    feedback within 14 days (2 weeks). -/
def accessibilityFeedbackDeadline (receivedDate : Date) : Date :=
  receivedDate.addDays 14

/-! ## 2. Tiedonhallintalaki (906/2019, 22 §) & YVA-laki (252/2017, 3 §) -/

/-- Tiedonhallintalaki 22 §: Recurring standard-content inter-agency electronic data disclosure
    must be implemented via technical API (*tekninen rajapinta*) when the receiver has a statutory right. -/
def requiresInterAgencyTechnicalAPI
    (isRecurringStandardContent : Bool)
    (receiverHasStatutoryRight : Bool) : Bool :=
  isRecurringStandardContent && receiverHasStatutoryRight

/-- YVA-laki 3 §: Environmental Impact Assessment is mandatory for Annex 1 projects OR
    case-by-case projects likely to cause significant environmental impacts. -/
def requiresEnvironmentalImpactAssessment
    (inAnnex1ProjectList : Bool)
    (likelySignificantImpact : Bool) : Bool :=
  inAnnex1ProjectList || likelySignificantImpact

/-! ## 3. Laki hyvinvointialueesta (611/2021, 24 §) — Regional Council Minimum Size -/

/-- Hyvinvointialuelaki 24 §: Statutory minimum number of regional councillors (*aluevaltuusto*),
    always odd: 59 (≤200k), 69 (200k–400k), 79 (400k–600k), 89 (>600k). -/
def minWellbeingCountyCouncilSize (population : Nat) : Nat :=
  if population ≤ 200000 then 59
  else if population ≤ 400000 then 69
  else if population ≤ 600000 then 79
  else 89

/-! ## Formal Digital Government & Wellbeing County Theorems -/

/-- Hyvinvointialuelaki 24 §: Minimum regional council size is ALWAYS odd (`size % 2 = 1`),
    bounded in `[59, 89]`, and monotonically non-decreasing in county population! -/
theorem wellbeing_council_odd_bounded_and_mono (p₁ p₂ : Nat) (h : p₁ ≤ p₂) :
    minWellbeingCountyCouncilSize p₁ % 2 = 1 ∧
    59 ≤ minWellbeingCountyCouncilSize p₁ ∧
    minWellbeingCountyCouncilSize p₁ ≤ 89 ∧
    minWellbeingCountyCouncilSize p₁ ≤ minWellbeingCountyCouncilSize p₂ := by
  unfold minWellbeingCountyCouncilSize
  refine ⟨?_, ?_, ?_, ?_⟩ <;> repeat (first | split | omega)

/-- Asiointilaki 19 § vs Hallintolaki 59 §: Ordinary electronic service takes 3 days (4 days
    faster than ordinary postal mail's 7-day presumption)! -/
theorem electronic_service_is_3_days :
    ordinaryElectronicServiceDate { year := 2026, month := 10, day := 1 } =
      { year := 2026, month := 10, day := 4 } ∧
    accessibilityFeedbackDeadline { year := 2026, month := 10, day := 1 } =
      { year := 2026, month := 10, day := 15 } := by
  decide

end FinnishLaw.Public.HallintoDigitaaliJaHyvinvointialue
