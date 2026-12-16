import FinnishLaw.Core.Provenance

/-!
# Vehicles, Parking Enforcement, Railways, Maritime Safety, Space Activities & Territorial Surveillance (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2024–2026!)
1. Ajoneuvolaki (82/2021): `2021/82/fin@20261078` (periodic roadworthiness inspection *määräaikaiskatsastus*)
2. Laki pysäköinninvalvonnasta (727/2011): `2011/727/fin@20250555` (3 § base 20 € parking fee, municipal decree up to 80 €)
3. Ratalaki (110/2007): `2007/110/fin@20250707` (37 § railway protection zone **30 m** from track centerline!)
4. Merenkulun ympäristönsuojelulaki (1672/2009): `2009/1672/fin@20250706` (MARPOL oil/sewage discharge bans)
5. Alusturvallisuuslaki (370/1995): `1995/370/fin@20241119` (Port State Control detention of unsafe vessel)
6. Luotsauslaki (561/2023): `2023/561/fin@20250478` (compulsory pilotage in Finnish fairways)
7. Laki avaruustoiminnasta (63/2018): `2018/63/fin@20250475` (5 § prior Ministry licence; 7 § state third-party liability + operator recourse!)
8. Satamaturvatoimilaki (485/2004): `2004/485/fin@20250314` (ISPS Code maritime security)
9. Traficom-laki (935/2018): `2018/935/fin@20251003`
10. Aluevalvontalaki (755/2000): `2000/755/fin@20250085` (prior permission for foreign state aircraft/warships entering Finnish territory!)
-/

namespace FinnishLaw.Public.AjoneuvoPysakointiAvaruusJaAluevalvonta

open FinnishLaw.Core

/-- Laki pysäköinninvalvonnasta 3 §: Statutory parking fine in Euros is at least 20 € (and up to
    80 € in congested municipalities by Ministry decree). -/
def isLawfulParkingFineEuros (fineEuros : Nat) : Bool :=
  20 ≤ fineEuros && fineEuros ≤ 80

/-- Ratalaki 37 §: Standard railway protection zone extends **30 meters** from track centerline
    (wider than the 20 m standard highway protection zone!). -/
def isWithinStandardRailwayProtectionZone (distanceFromTrackCenterlineMeters : Nat) : Bool :=
  distanceFromTrackCenterlineMeters < 30

/-- Laki avaruustoiminnasta 5 & 7 §: Conducting Finnish space activities (satellite launch/operation)
    requires prior Ministry of Economic Affairs and Employment authorization. -/
def isSpaceActivityAuthorized (hasPriorMinistryLicence : Bool) : Bool :=
  hasPriorMinistryLicence

/-- Aluevalvontalaki (755/2000): Foreign military aircraft or warship entry into Finnish
    airspace or territorial waters requires prior territorial surveillance permit. -/
def isForeignStateVesselEntryLawful (hasPriorTerritorialPermit isDistressEmergency : Bool) : Bool :=
  hasPriorTerritorialPermit || isDistressEmergency

theorem space_railway_parking_and_territory_verified :
    isLawfulParkingFineEuros 20 = true ∧
    isLawfulParkingFineEuros 19 = false ∧
    isWithinStandardRailwayProtectionZone 25 = true ∧
    isWithinStandardRailwayProtectionZone 30 = false ∧
    isSpaceActivityAuthorized false = false ∧
    isForeignStateVesselEntryLawful false false = false := by
  decide

end FinnishLaw.Public.AjoneuvoPysakointiAvaruusJaAluevalvonta
