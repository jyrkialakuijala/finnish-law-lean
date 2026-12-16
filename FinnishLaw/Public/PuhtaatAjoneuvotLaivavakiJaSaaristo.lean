import FinnishLaw.Core.Provenance

/-!
# Clean Vehicle Procurement, Seafarer Medicals, Oil Spill Response, Aviation ETS & Archipelago (10 Statutes)

Sources: Finlex Open Data consolidated statutes (1999–2026)
1. Laki laivaväen lääkärintarkastuksista (1171/2010): `2010/1171/fin@20220613` (10 § validity: **2 years** adults, **1 year** under-18, **6 years** colour-vision certificate)
2. Laki saariston kehityksen edistämisestä (494/1981, Saaristolaki): `1981/494/fin@20260691`
3. Laki ajoneuvojen yksittäishyväksynnän järjestämisestä (958/2013): `2013/958/fin@20250174`
4. Laki ajoneuvo- ja liikennepalveluhankintojen ympäristö- ja energiatehokkuusvaatimuksista (740/2021): `2021/740/fin@20240477` (6 § clean passenger car / LCV CO₂ cap **≤ 50 g/km** in period 1)
5. Laki liikenteessä käytettävien vaihtoehtoisten polttoaineiden jakelusta (478/2017): `2017/478/fin@20191533`
6. Laki Liikenneviraston liikenteenohjaus- ja hallintapalveluiden muuttamisesta osakeyhtiöksi (574/2018, Fintraffic): `2018/574/fin@`
7. Öljyvahinkojen torjuntalaki (1673/2009): `2009/1673/fin@20180359`
8. Laivavarustelaki (1503/2011): `2011/1503/fin@20220259`
9. Laki lentoliikenteen päästökaupasta (34/2010): `2010/34/fin@20191530`
10. Merimieskatselmuslaki (1005/1986): `1986/1005/fin@19990644`
-/

namespace FinnishLaw.Public.PuhtaatAjoneuvotLaivavakiJaSaaristo

open FinnishLaw.Core

/-- Laki laivaväen lääkärintarkastuksista (1171/2010) 10 §: Validity (in years) of a
    seafarer medical certificate: 1 year if under 18, 2 years if ≥18; colour-vision
    certificate is valid for 6 years. -/
def seafarerMedicalCertValidityYears (ageYears : Nat) (isColourVisionOnly : Bool) : Nat :=
  if isColourVisionOnly then 6
  else if ageYears < 18 then 1
  else 2

/-- Laki ajoneuvo- ja liikennepalveluhankintojen ympäristö- ja energiatehokkuusvaatimuksista
    (740/2021) 6 §: Clean passenger car / LCV in public procurement has CO₂ ≤ 50 g/km
    during period 1 (and 0 g/km zero-emission in period 2). -/
def meetsCleanPassengerCarThreshold (co2GramsPerKm : Nat) (isSecondPeriodZeroEmission : Bool) : Bool :=
  if isSecondPeriodZeroEmission then decide (co2GramsPerKm == 0)
  else decide (co2GramsPerKm ≤ 50)

theorem seafarer_medical_and_clean_vehicle_rules :
    seafarerMedicalCertValidityYears 17 false = 1 ∧
    seafarerMedicalCertValidityYears 25 false = 2 ∧
    seafarerMedicalCertValidityYears 25 true = 6 ∧
    meetsCleanPassengerCarThreshold 50 false = true ∧
    meetsCleanPassengerCarThreshold 51 false = false ∧
    meetsCleanPassengerCarThreshold 0 true = true := by
  decide

end FinnishLaw.Public.PuhtaatAjoneuvotLaivavakiJaSaaristo
