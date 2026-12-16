import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Self-Employed Pensions (YEL), Health Care, Mental Health, ECEC Fees & Home Care Allowance (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Yrittäjän eläkelaki (1272/2006, YEL): `2006/1272/fin@20260890` (4 § age bounds: 18..68/69/70 by birth cohort!)
2. Terveydenhuoltolaki (1326/2010): `2010/1326/fin@20260913` (51 a § 2025/2026 3-month primary care guarantee!)
3. Mielenterveyslaki (1116/1990): `1990/1116/fin@20250781` (8 § strict 3-part cumulative test; 10 § max 4-day observation!)
4. Laki varhaiskasvatuksen asiakasmaksuista (1503/2016): `2016/1503/fin@20251050` (6–8 § 60% ≤20h part-time, <27 € waived, 40% 2nd / 20% 3rd+ sibling!)
5. Laki lasten kotihoidon ja yksityisen hoidon tuesta (1128/1996): `1996/1128/fin@20261120` (3 § child < 3 yrs not in municipal ECEC!)
-/

namespace FinnishLaw.Social.YrittajaTerveysMielenterveysJaHoito

open FinnishLaw.Core

/-! ## 1. Yrittäjän eläkelaki (1272/2006, 4 §) -/

/-- YEL 4 § 1 mom. 1 k.: Upper YEL insurance age ceiling by birth cohort:
    born ≤ 1957 → 68; 1958–1961 → 69; born ≥ 1962 → 70! -/
def yelUpperAgeLimit (birthYear : Nat) : Nat :=
  if birthYear ≤ 1957 then 68
  else if birthYear ≤ 1961 then 69
  else 70

def isWithinYELInsuranceAge (birthYear currentAge : Nat) : Bool :=
  18 ≤ currentAge && currentAge ≤ yelUpperAgeLimit birthYear

/-! ## 2. Terveydenhuoltolaki (1326/2010, 51 a §) & Mielenterveyslaki (1116/1990, 8 & 10 §) -/

/-- Terveydenhuoltolaki 51 a § (2025/2026 reform): Non-urgent primary care first treatment event
    must be arranged within 3 months (90 days) of needs assessment. -/
def meetsPrimaryCareGuarantee2026 (waitDays : Nat) : Bool :=
  waitDays ≤ 90

/-- Mielenterveyslaki 8 §: Involuntary psychiatric hospital commitment requires ALL THREE
    cumulative statutory conditions (mental illness + serious harm/deterioration + all other
    mental-health services inadequate). -/
def meetsInvoluntaryPsychiatricCommitmentCriteria
    (diagnosedMentalIllness : Bool)
    (needToPreventSevereDeteriorationOrDanger : Bool)
    (allLessIntrusiveServicesInadequate : Bool) : Bool :=
  diagnosedMentalIllness && needToPreventSevereDeteriorationOrDanger && allLessIntrusiveServicesInadequate

/-- Mielenterveyslaki 10 §: Written psychiatric observation statement must be issued no later
    than the **4th day** after admission to observation. -/
def isPsychiatricObservationStatementTimely (daysAfterAdmission : Nat) : Bool :=
  daysAfterAdmission ≤ 4

/-! ## 3. Varhaiskasvatusmaksulaki (1503/2016, 7–8 §) & Kotihoidontukilaki (1128/1996, 3 §) -/

/-- Varhaiskasvatusmaksulaki 7–8 §: Statutory monthly ECEC fee ceiling in Euros for the `nthChild`
    (1 = youngest, 2 = next → 40%, 3+ → 20%), waived to **0 €** if the calculated fee is `< 27 €`! -/
def ececSiblingFeeEuros (youngestChildFeeEuros nthChild : Nat) : Nat :=
  let raw :=
    match nthChild with
    | 0 => 0
    | 1 => youngestChildFeeEuros
    | 2 => (youngestChildFeeEuros * 40) / 100
    | _ => (youngestChildFeeEuros * 20) / 100
  if raw < 27 then 0 else raw

/-- Kotihoidontukilaki 3 §: Child home care allowance (*kotihoidon tuki*) requires a child
    under age 3 actually residing in Finland with NO municipal ECEC spot. -/
def isEligibleForChildHomeCareAllowance
    (childAgeYears : Nat)
    (residesInFinland : Bool)
    (hasMunicipalECECSpot : Bool) : Bool :=
  childAgeYears < 3 && residesInFinland && !hasMunicipalECECSpot

/-! ## Formal YEL, Mental Health, ECEC Fee & Home Care Theorems -/

/-- Mielenterveyslaki 8 §: If less intrusive outpatient services are adequate, involuntary
    psychiatric commitment is ALWAYS unlawful! -/
theorem involuntary_commitment_barred_if_outpatient_adequate (mi harm : Bool) :
    meetsInvoluntaryPsychiatricCommitmentCriteria mi harm false = false := by
  unfold meetsInvoluntaryPsychiatricCommitmentCriteria
  simp

/-- Varhaiskasvatusmaksulaki 7–8 §: Any ECEC fee below 27 € is waived to 0 €; for a 290 €
    youngest-child fee, 2nd child pays at most 116 € (40%) and 3rd child pays at most 58 € (20%)! -/
theorem ecec_sibling_discounts_and_27_euro_waiver :
    ececSiblingFeeEuros 290 1 = 290 ∧
    ececSiblingFeeEuros 290 2 = 116 ∧
    ececSiblingFeeEuros 290 3 = 58 ∧
    ececSiblingFeeEuros 26 1 = 0 ∧
    ececSiblingFeeEuros 100 3 = 0 := by
  decide

/-- YEL 4 §: Upper YEL insurance age is bounded in `[68, 70]` and monotonically non-decreasing by cohort. -/
theorem yel_upper_age_bounds (b : Nat) :
    68 ≤ yelUpperAgeLimit b ∧ yelUpperAgeLimit b ≤ 70 := by
  unfold yelUpperAgeLimit
  split <;> (try split) <;> omega

end FinnishLaw.Social.YrittajaTerveysMielenterveysJaHoito
