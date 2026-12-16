import FinnishLaw.Core.Provenance

/-!
# Off-Road Traffic, Forest Damage Prevention, Invasive Species, Flood Risk & State Forestry (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2019–2026)
1. Maastoliikennelaki (1710/1995): `1995/1710/fin@20250804` (4 § landowner consent required for motor vehicles off-road; 6 § minimum driver age **15** outside isolated work/competition sites)
2. Kolttalaki (253/1995): `1995/253/fin@20250635` (Skolt Sámi livelihood, housing & cultural support)
3. Laki metsätuhojen torjunnasta (1087/2013): `2013/1087/fin@20240912` (5–6 § mandatory removal of damaged spruce timber / logging residue with butt diameter > **10 cm** exceeding **10 m³/ha** to prevent bark-beetle outbreaks)
4. Laki metsänhoitoyhdistyksistä (534/1998): `1998/534/fin@20190090`
5. Yhteismetsälaki (109/2003): `2003/109/fin@20250696`
6. Laki Suomen metsäkeskuksesta (418/2011): `2011/418/fin@20250673`
7. Laki Metsähallituksesta (234/2016): `2016/234/fin@20261187`
8. Riistahallintolaki (158/2011): `2011/158/fin@20250690`
9. Laki vieraslajeista aiheutuvien riskien hallinnasta (1709/2015): `2015/1709/fin@20250680` (3 § prohibition on releasing alien species into the environment; 4 § landowner duty to eradicate/contain EU-listed or nationally significant invasive alien species)
10. Laki tulvariskien hallinnasta (620/2010): `2010/620/fin@20250676` (7–10 § preliminary flood risk assessment, significant flood risk areas & management plans)
-/

namespace FinnishLaw.Property.MaastoliikenneMetsatuhoTulvaJaVieraslajit

open FinnishLaw.Core

/-- Maastoliikennelaki (1710/1995) 4 § & 6 §: Driving a motorized vehicle off-road on land
    requires landowner consent (unless statutory official/rescue exception) and driver age ≥ 15
    (outside isolated work/competition areas). -/
def offRoadMotorDrivingLawful (driverAgeYears : Nat) (hasLandownerConsent isOfficialRescueOrIsolatedSite : Bool) : Bool :=
  (hasLandownerConsent || isOfficialRescueOrIsolatedSite) &&
  (decide (driverAgeYears ≥ 15) || isOfficialRescueOrIsolatedSite)

/-- Laki metsätuhojen torjunnasta (1087/2013) 5–6 §: Excess damaged spruce timber (> 10 cm
    butt diameter) beyond 10 solid cubic metres per hectare must be removed from the stand
    to prevent European spruce bark beetle (*Ips typographus*) damage. -/
def mandatorySpruceRemovalCubicMetersPerHa (damagedSpruceOver10cmM3PerHa : Nat) : Nat :=
  if damagedSpruceOver10cmM3PerHa > 10 then damagedSpruceOver10cmM3PerHa - 10 else 0

/-- Vieraslajilaki (1709/2015) 4 §: Landowner/occupier has a statutory duty to take
    reasonable eradication/containment measures for EU-listed or nationally significant
    invasive alien species posing significant biodiversity or health risk. -/
def landownerInvasiveSpeciesDutyApplies (isEuOrNationalInvasiveList significantRisk : Bool) : Bool :=
  isEuOrNationalInvasiveList && significantRisk

theorem offroad_bark_beetle_and_invasive_rules (v : Nat) :
    offRoadMotorDrivingLawful 15 true false = true ∧
    offRoadMotorDrivingLawful 14 true false = false ∧
    mandatorySpruceRemovalCubicMetersPerHa 10 = 0 ∧
    mandatorySpruceRemovalCubicMetersPerHa 25 = 15 ∧
    mandatorySpruceRemovalCubicMetersPerHa v ≤ v ∧
    landownerInvasiveSpeciesDutyApplies true true = true := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, rfl⟩
  unfold mandatorySpruceRemovalCubicMetersPerHa
  split <;> omega

end FinnishLaw.Property.MaastoliikenneMetsatuhoTulvaJaVieraslajit
