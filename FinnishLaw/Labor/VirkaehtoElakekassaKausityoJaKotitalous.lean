import FinnishLaw.Core.Provenance

/-!
# Public Collective Agreements, Keva, Pension Centre, Seasonal Workers & Household Workers (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2011–2026)
1. Valtion virkaehtosopimuslaki (664/1970): `1970/664/fin@20260994`
2. Laki kunnan ja hyvinvointialueen virkaehtosopimuksista (669/1970): `1970/669/fin@20260986`
3. Laki Eläketurvakeskuksesta (397/2006, ETK): `2006/397/fin@20250214`
4. Laki Kevasta (66/2016): `2016/66/fin@20240555`
5. Vakuutuskassalaki (948/2021): `2021/948/fin@`
6. Laki työneuvostosta ja eräistä työsuojelun poikkeusluvista (400/2004): `2004/400/fin@20250731`
7. Merimiesten palkkaturvalaki (1108/2000): `2000/1108/fin@20260946`
8. Kausityölaki (907/2017): `2017/907/fin@20250258` (1 § agriculture/forestry/tourism; 10 § short-term seasonal work certificate/visa ≤ **90 days**, decision within **90 days**)
9. Laki kotitaloustyöntekijän työsuhteesta (951/1977): `1977/951/fin@20110480` (5–6 § collective-agreement regular working time max **45 h/week**; standby childcare/care counts at least 50% as working time)
10. Laki työterveyslaitoksen toiminnasta ja rahoituksesta (159/1978, TTL): `1978/159/fin@20261117`
-/

namespace FinnishLaw.Labor.VirkaehtoElakekassaKausityoJaKotitalous

open FinnishLaw.Core

/-- Kausityölaki (907/2017) 10 §: Third-country seasonal work up to 90 days uses a
    seasonal work certificate (visa-free) or seasonal work visa (visa-required), with
    a 90-day statutory decision deadline. -/
def shortTermSeasonalWorkPermitEligible (plannedWorkDays : Nat) (isAgriForestryOrTourism : Bool) : Bool :=
  isAgriForestryOrTourism && decide (1 ≤ plannedWorkDays ∧ plannedWorkDays ≤ 90)

/-- Laki kotitaloustyöntekijän työsuhteesta (951/1977) 5 §: Regular working hours of a
    household worker even under a nationwide collective agreement may not average more
    than 45 hours per week. -/
def householdWorkerWeeklyHoursLawful (avgWeeklyHours : Nat) : Bool :=
  decide (avgWeeklyHours ≤ 45)

/-- Laki kotitaloustyöntekijän työsuhteesta 6 §: At least half of home standby time for
    childcare or caring for a sick family member must be counted as working time. -/
def minCreditedStandbyHours (standbyHours : Nat) : Nat :=
  (standbyHours + 1) / 2

theorem seasonal_work_and_household_worker_limits (h : Nat) :
    shortTermSeasonalWorkPermitEligible 90 true = true ∧
    shortTermSeasonalWorkPermitEligible 91 true = false ∧
    householdWorkerWeeklyHoursLawful 45 = true ∧
    householdWorkerWeeklyHoursLawful 46 = false ∧
    2 * minCreditedStandbyHours h ≥ h := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  unfold minCreditedStandbyHours
  omega

end FinnishLaw.Labor.VirkaehtoElakekassaKausityoJaKotitalous
