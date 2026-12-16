import FinnishLaw.Core.Provenance

/-!
# Asbestos Removal Permits, European Works Councils (EWC), Researcher Mobility & Domestic Ship Hours (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2014–2026)
1. Laki yhteistoiminnasta suomalaisissa ja yhteisönlaajuisissa yritysryhmissä (335/2007, EWC): `2007/335/fin@20260954`
2. Laki henkilöstöedustuksesta eurooppayhtiössä ja eurooppaosuuskunnassa (758/2004, SE/SCE): `2004/758/fin@20260955`
3. Laki lisäeläkesäätiöistä ja lisäeläkekassoista (947/2021): `2021/947/fin@20240990`
4. Työsuojelurahastolaki (407/1979): `1979/407/fin@20191417`
5. Laki eräistä asbestipurkutyötä koskevista vaatimuksista (684/2015): `2015/684/fin@20250985` (3–4 § mandatory asbestos removal licence from Supervisory Agency except short non-friable maintenance/encapsulation/sampling)
6. Laki laivaväen työ- ja asuinympäristöstä sekä ruokahuollosta aluksella (395/2012): `2012/395/fin@20191222`
7. Laki kolmansien maiden kansalaisten maahantulon ja oleskelun edellytyksistä tutkimuksen, opiskelun, työharjoittelun ja vapaaehtoistoiminnan perusteella (719/2018): `2018/719/fin@20261106`
8. Laki kolmansien maiden kansalaisten maahantulon ja oleskelun edellytyksistä yrityksen sisäisen siirron yhteydessä (908/2017, ICT): `2017/908/fin@20250257`
9. Laki tapaturmavakuutuslain perusteella korvattavasta kuntoutuksesta (625/1991): `1991/625/fin@20141223`
10. Laki työajasta kotimaanliikenteen aluksissa (248/1982): `1982/248/fin@20220676` (4 § regular working hours max **8 h/day** and **40 h/week**)
-/

namespace FinnishLaw.Labor.AsbestipurkuEWCJaTutkijaOleskelu

open FinnishLaw.Core

/-- Laki eräistä asbestipurkutyötä koskevista vaatimuksista (684/2015) 3 §: Asbestos
    demolition work requires a statutory licence unless it falls within the narrow
    exemptions (brief non-friable maintenance, intact encapsulation, or survey sampling). -/
def asbestosRemovalLicenceRequired (isBriefNonFriableOrEncapsulationOrSampling : Bool) : Bool :=
  !isBriefNonFriableOrEncapsulationOrSampling

/-- Laki työajasta kotimaanliikenteen aluksissa (248/1982) 4 §: Regular working time on
    vessels in domestic Finnish traffic is capped at 8 hours per day and 40 hours per week. -/
def domesticShipRegularHoursLawful (dailyHours weeklyHours : Nat) : Bool :=
  decide (dailyHours ≤ 8 ∧ weeklyHours ≤ 40)

theorem asbestos_licence_and_domestic_ship_hours (d w : Nat) :
    asbestosRemovalLicenceRequired false = true ∧
    asbestosRemovalLicenceRequired true = false ∧
    (domesticShipRegularHoursLawful d w = true → d ≤ 8 ∧ w ≤ 40) ∧
    domesticShipRegularHoursLawful 8 40 = true ∧
    domesticShipRegularHoursLawful 9 40 = false := by
  refine ⟨rfl, rfl, ?_, rfl, rfl⟩
  intro h
  unfold domesticShipRegularHoursLawful at h
  simp only [decide_eq_true_eq] at h
  exact h

end FinnishLaw.Labor.AsbestipurkuEWCJaTutkijaOleskelu
