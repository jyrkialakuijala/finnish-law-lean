import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Municipal Employment Services (TE2024), Board Representation, Public Co-Operation & Seafarers' Leave (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2018–2026)
1. Laki työeläkeasioiden muutoksenhakulautakunnasta (677/2005): `2005/677/fin@20230508`
2. Laki sosiaaliturva-asioiden muutoksenhakulautakunnasta (1299/2006): `2006/1299/fin@20251152`
3. Laki tapaturma-asioiden muutoksenhakulautakunnasta (1316/2010): `2010/1316/fin@20230510`
4. Laki työvoimapalveluiden järjestämisestä (380/2023): `2023/380/fin@20260887` (12 §: municipality may organize public employment services solo iff labor force ≥ **20,000**; otherwise must form an employment area)
5. Laki henkilöstön edustuksesta yritysten hallinnossa (725/1990): `1990/725/fin@20180614` (2 §: applies to Finnish enterprises regularly employing ≥ **150** employees in Finland)
6. Laki yhteistoiminnasta valtion virastoissa ja laitoksissa (1233/2013): `2013/1233/fin@20230409`
7. Laki työnantajan ja henkilöstön välisestä yhteistoiminnasta kunnassa ja hyvinvointialueella (449/2007): `2007/449/fin@20230408`
8. Maatalousyrittäjän työtapaturma- ja ammattitautilaki (873/2015, MATA): `2015/873/fin@20260893`
9. Laki urheilijan tapaturma- ja eläketurvasta (276/2009): `2009/276/fin@20260594` (1 § mandatory athlete accident & pension insurance if taxable sports pay ≥ 9,600 € base index; 2 § & 6 § age < 65 & ≥ 3/5 earning-capacity reduction)
10. Merimiesten vuosilomalaki (433/1984): `1984/433/fin@20240947` (2 §: 2.5 weekdays per full leave-earning month rounded up; 4 § leave earned every 6 full leave-earning months)
-/

namespace FinnishLaw.Labor.TyovoimapalveluHallintoedustusJaMerimiesloma

open FinnishLaw.Core

/-- Laki työvoimapalveluiden järjestämisestä (380/2023) 12 § (TE2024 reform):
    A municipality may organize public employment services independently only if its labor
    force is at least 20,000 persons; otherwise it must form a joint employment area (työllisyysalue). -/
def municipalityMayOrganizeEmploymentServicesSolo (municipalLaborForce : Nat) : Bool :=
  decide (municipalLaborForce ≥ 20_000)

/-- Hallintoedustuslaki (725/1990) 2 §: Statutory employee board/management representation
    applies to Finnish corporations/cooperatives/banks/insurers regularly employing ≥ 150 staff. -/
def boardRepresentationActApplies (regularFinnishEmployees : Nat) : Bool :=
  decide (regularFinnishEmployees ≥ 150)

/-- Urheilijan tapaturma- ja eläketurvalaki (276/2009) 1 §: Club must arrange statutory
    accident and pension cover if agreed taxable annual/season sports pay is at least 9,600 €
    (statutory base threshold in 1 §, 960,000 cents). -/
def athleteMandatoryInsuranceApplies (agreedAnnualPayCents : NatCents) : Bool :=
  decide (agreedAnnualPayCents ≥ 960_000)

/-- Merimiesten vuosilomalaki (433/1984) 2 §: 2.5 weekdays of annual leave per full
    leave-earning month, rounding any half-day up to a full leave day (`(5 * m + 1) / 2`). -/
def seafarerAnnualLeaveWeekdays (fullLeaveEarningMonths : Nat) : Nat :=
  (5 * fullLeaveEarningMonths + 1) / 2

theorem employment_area_board_rep_and_seafarer_leave (m : Nat) :
    municipalityMayOrganizeEmploymentServicesSolo 20_000 = true ∧
    municipalityMayOrganizeEmploymentServicesSolo 19_999 = false ∧
    boardRepresentationActApplies 150 = true ∧
    athleteMandatoryInsuranceApplies 960_000 = true ∧
    seafarerAnnualLeaveWeekdays 6 = 15 ∧
    seafarerAnnualLeaveWeekdays m ≥ 2 * m := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, ?_⟩
  unfold seafarerAnnualLeaveWeekdays
  omega

end FinnishLaw.Labor.TyovoimapalveluHallintoedustusJaMerimiesloma
