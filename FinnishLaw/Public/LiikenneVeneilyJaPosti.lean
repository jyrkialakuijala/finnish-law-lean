import FinnishLaw.Core.Provenance

/-!
# Transport Services, Water Traffic, Rail Traffic, Postal Service & Highways (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2023–2026!)
1. Laki liikenteen palveluista (320/2017): `2017/320/fin@20260646` (151 § mandatory taxi driver licence & duties)
2. Vesiliikennelaki (782/2019): `2019/782/fin@20250709` (6 § min age **15** for registered motorboats; 108 § life jacket per person on board!)
3. Raideliikennelaki (1302/2018): `2018/1302/fin@20251002` (18 § mandatory railway safety certificate for rail operations)
4. Postilaki (415/2011): `2011/415/fin@20230178` (17 § 2023/2026 universal postal delivery = **3 weekdays/week**!)
5. Maantielaki (503/2005): `2005/503/fin@20250701` (44 § highway protection zone: **20 m** default, extendable up to **50 m** or **300 m** at air-strip!)
-/

namespace FinnishLaw.Public.LiikenneVeneilyJaPosti

open FinnishLaw.Core

/-! ## 1. Vesiliikennelaki (782/2019, 6 & 108 §) -/

/-- Vesiliikennelaki 6 § 2 mom.: Operating a registrable motor watercraft requires age ≥ 15. -/
def mayOperateRegisteredMotorboat (ageYears : Nat) : Bool :=
  ageYears ≥ 15

/-- Vesiliikennelaki 108 § 1 mom. 1 k.: Motor boat or > 5 m sailboat underway must carry an
    approved life jacket/buoyancy aid for EVERY person on board (`lifeJackets ≥ personsOnBoard`). -/
def compliesWithBoatLifeJacketRule (lifeJacketsCount personsOnBoard : Nat) : Bool :=
  lifeJacketsCount ≥ personsOnBoard

/-! ## 2. Postilaki (415/2011, 17 §), Maantielaki (503/2005, 44 §), Raideliikennelaki & Liikennepalvelulaki -/

/-- Postilaki 17 § (post-2023 reform): Universal postal letter collection & delivery requires
    at least 3 non-holiday weekdays per week. -/
def meetsUniversalPostalDeliveryFrequency (weekdaysDeliveredPerWeek : Nat) : Bool :=
  weekdaysDeliveredPerWeek ≥ 3

/-- Maantielaki 44 §: Standard highway protection zone = 20 m from centerline (extendable in road
    plan up to 50 m, or up to 300 m at highway emergency airstrips). -/
def isWithinStandardHighwayProtectionZone (distanceFromCenterlineMeters : Nat) : Bool :=
  distanceFromCenterlineMeters < 20

/-- Raideliikennelaki 18 §: Operating trains on the rail network requires a valid safety certificate
    (exempt only for track-closed maintenance/loading shunting). -/
def mayOperateOnRailNetwork (hasSafetyCertificate isClosedTrackMaintenanceShunting : Bool) : Bool :=
  hasSafetyCertificate || isClosedTrackMaintenanceShunting

/-- Liikennepalvelulaki 151 §: Taxi operation requires a valid taxi driver permit (25 §). -/
def isTaxiDriverQualified (hasTaxiDriverPermit : Bool) : Bool :=
  hasTaxiDriverPermit

/-! ## Formal Transport, Boating, Rail, Postal & Highway Theorems -/

/-- Vesiliikennelaki 6 & 108 §: Age 14 cannot operate a registered motorboat; having fewer life
    jackets than people on board ALWAYS violates 108 §! -/
theorem boating_safety_rules (jackets people : Nat) (h : jackets < people) :
    mayOperateRegisteredMotorboat 14 = false ∧
    mayOperateRegisteredMotorboat 15 = true ∧
    compliesWithBoatLifeJacketRule jackets people = false := by
  unfold mayOperateRegisteredMotorboat compliesWithBoatLifeJacketRule
  have hnot : ¬ (jackets ≥ people) := by omega
  simp [hnot]

/-- Postilaki 17 § & Maantielaki 44 §: 3-day postal delivery satisfies 17 § (2-day fails);
    19 m from highway centerline is inside the 20 m protection zone. -/
theorem postal_3day_and_highway_20m_zone :
    meetsUniversalPostalDeliveryFrequency 3 = true ∧
    meetsUniversalPostalDeliveryFrequency 2 = false ∧
    isWithinStandardHighwayProtectionZone 19 = true ∧
    isWithinStandardHighwayProtectionZone 20 = false := by
  decide

end FinnishLaw.Public.LiikenneVeneilyJaPosti
