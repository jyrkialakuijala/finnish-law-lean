import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# TUVA Preparatory Education, Student Welfare, Artist Grants & Extra Artist Pensions (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2016–2025)
1. Laki tutkintokoulutukseen valmentavasta koulutuksesta (1215/2020, TUVA): `2020/1215/fin@20250613` (11 § scope **38 weeks**, max standard completion time **1 year**)
2. Oppilas- ja opiskelijahuoltolaki (1287/2013): `2013/1287/fin@20251398` (15 § student right to meet school psychologist/curator within **7 school working days**; urgent cases same or next working day, **≤ 1 day**)
3. Laki valtion taiteilija-apurahoista (734/1969): `1969/734/fin@20160936` (3 § **545 grant-years** annually; grant term **6 months – 5 years**)
4. Laki Helsingin eurooppalaisesta koulusta (1463/2007): `2007/1463/fin@20210688`
5. Laki Saamelaisalueen koulutuskeskuksesta (252/2010): `2010/252/fin@20201227`
6. Laki esittävän taiteen edistämisestä (1082/2020): `2020/1082/fin@20230322`
7. Laki näkövammaisten kirjastosta (638/1996, Celia): `1996/638/fin@20161291`
8. Laki Jatkuvan oppimisen ja työllisyyden palvelukeskuksesta (682/2021, JOTPA): `2021/682/fin@20250607`
9. Laki yliopistolain voimaanpanosta (559/2009): `2009/559/fin@`
10. Laki ylimääräisistä taiteilijaeläkkeistä (194/2016): `2016/194/fin@` (1 & 3 § general age floor **60**; statutory base full pension **1,328.69 €/mo**, half pension = 50%)
-/

namespace FinnishLaw.Public.TUVAOpiskelijahuoltoJaTaiteilijaelake

open FinnishLaw.Core

/-- Oppilas- ja opiskelijahuoltolaki (1287/2013) 15 §: Maximum waiting time (in school
    working days) for a personal appointment with a school psychologist or social worker. -/
def studentWelfareAppointmentMaxSchoolDays (isUrgent : Bool) : Nat :=
  if isUrgent then 1 else 7

/-- TUVA-laki (1215/2020) 11 §: Statutory scope of preparatory upper-secondary training. -/
def tuvaScopeWeeks : Nat := 38

/-- Laki valtion taiteilija-apurahoista (734/1969) 3 §: Valid grant duration is 6..60 months
    (6 months to 5 years), drawn from the annual 545 grant-year budget pool. -/
def stateArtistGrantMonthsValid (months : Nat) : Bool :=
  decide (6 ≤ months ∧ months ≤ 60)

/-- Laki ylimääräisistä taiteilijaeläkkeistä (194/2016) 1 & 3 §: Standard minimum age 60;
    base statutory full monthly pension = 132,869 cents (1,328.69 €). -/
def extraArtistPensionAgeEligible (ageYears : Nat) (hasSpecialException : Bool) : Bool :=
  decide (ageYears ≥ 60) || hasSpecialException

def extraArtistBaseFullPensionCents : NatCents := 132_869

theorem student_welfare_tuva_and_artist_grants :
    studentWelfareAppointmentMaxSchoolDays true = 1 ∧
    studentWelfareAppointmentMaxSchoolDays false = 7 ∧
    tuvaScopeWeeks = 38 ∧
    stateArtistGrantMonthsValid 6 = true ∧
    stateArtistGrantMonthsValid 60 = true ∧
    stateArtistGrantMonthsValid 61 = false ∧
    extraArtistPensionAgeEligible 60 false = true ∧
    extraArtistPensionAgeEligible 59 false = false := by
  decide

end FinnishLaw.Public.TUVAOpiskelijahuoltoJaTaiteilijaelake
