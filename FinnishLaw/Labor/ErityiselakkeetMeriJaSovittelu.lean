import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Special Pension Schemes (MYEL, MEL, JuEL), Maritime Labor, Strike Mediation & Posted Workers (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2024–2026!)
1. Maatalousyrittäjän eläkelaki (1280/2006, MYEL): `2006/1280/fin@20260892`
2. Merimieseläkelaki (1290/2006, MEL): `2006/1290/fin@20260889`
3. Julkisten alojen eläkelaki (81/2016, JuEL): `2016/81/fin@20260063`
4. Merityösopimuslaki (756/2011): `2011/756/fin@20260413`
5. Merityöaikalaki (296/1976): `1976/296/fin@20240945` (max 14h work / 24h & min 10h daily rest for seafarers!)
6. Laki työriitojen sovittelusta (420/1962): `1962/420/fin@20250307` (7 § **14-day** advance written strike notice to National Conciliator!)
7. Laki työsuojeluhallinnosta (16/1993): `1993/16/fin@20250775`
8. Laki työntekijöiden lähettämisestä (447/2016): `2016/447/fin@20260947` (posted workers get Finnish mandatory minimum pay/terms!)
9. Henkilöstörahastolaki (934/2010): `2010/934/fin@20260956` (personnel fund min **5** employees!)
10. Laki työttömyysetuuksien rahoituksesta (555/1998): `1998/555/fin@20260051`
-/

namespace FinnishLaw.Labor.ErityiselakkeetMeriJaSovittelu

open FinnishLaw.Core

/-- Laki työriitojen sovittelusta 7 § (2024/2025 reform): Work stoppage (*työnseisaus* / strike
    or lockout) is lawful ONLY if written notice is delivered to the National Conciliator and
    counterparty at least **14 days** (2 weeks) in advance! -/
def isStrikeNoticeTimely (daysAdvanceNotice : Nat) : Bool :=
  daysAdvanceNotice ≥ 14

/-- Merityöaikalaki (296/1976): Seafarer daily rest/work compliance (at least 10 hours rest in
    any 24-hour period, i.e., work ≤ 14 hours). -/
def compliesWithSeafarerDailyRest (restHoursIn24h : Nat) : Bool :=
  restHoursIn24h ≥ 10

/-- Laki työntekijöiden lähettämisestä (447/2016): Effective hourly wage of a worker posted to
    Finland must be at least the applicable Finnish universally binding collective-agreement floor. -/
def effectivePostedWorkerHourlyCents (homeCountryHourlyCents finnishMinimumHourlyCents : NatCents) : NatCents :=
  max homeCountryHourlyCents finnishMinimumHourlyCents

/-- Henkilöstörahastolaki (934/2010): Establishing a personnel fund requires ≥ 5 employees
    (lowered in recent reforms from 10 to 5!). -/
def meetsPersonnelFundMinEmployees (employeeCount : Nat) : Bool :=
  employeeCount ≥ 5

theorem strike_notice_and_posted_worker_floor (home finMin days : Nat) :
    finMin ≤ effectivePostedWorkerHourlyCents home finMin ∧
    (days < 14 → isStrikeNoticeTimely days = false) ∧
    compliesWithSeafarerDailyRest 10 = true := by
  refine ⟨Nat.le_max_right home finMin, ?_, rfl⟩
  intro h
  unfold isStrikeNoticeTimely
  have hnot : ¬ (days ≥ 14) := by omega
  simp [hnot]

end FinnishLaw.Labor.ErityiselakkeetMeriJaSovittelu
