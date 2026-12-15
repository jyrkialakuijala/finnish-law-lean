import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Tartuntatautilaki (1227/2016), Pelastuslaki (379/2011, 2026 Reform) & Lääkelaki (395/1987)
Communicable Diseases Act, Rescue Act (2026 Smoke-Alarm Owner Duty) & Medicines Act

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Tartuntatautilaki (1227/2016): `2016/1227/fin@20250788`
   - 60 §: Quarantine (*karanteeni*) max **1 month (30 days)** for generally hazardous disease exposure.
   - 63 §: Isolation (*eristäminen*) max **2 months (60 days)** for generally hazardous disease patient.
2. Pelastuslaki (379/2011): `2011/379/fin@20260784`
   - 6 §: Open fire (*avotuli*) strictly prohibited during FMI wildfire warning (*maastopalovaroitus*)
     OR without landowner's permission!
   - 17 § (2026 reform!): Statutory duty to equip AND maintain working smoke alarms (*palovaroittimet*)
     in residential apartments rests on the **building owner** (*rakennuksen omistaja*), not the resident!
3. Lääkelaki (395/1987): `1987/395/fin@20251426`
   - 57 b §: Mandatory generic pharmacy substitution (*lääkevaihto*) whenever the prescribed medicine
     exceeds the quarterly cheapest interchangeable price by **> 0.50 € (50 cents)**!
-/

namespace FinnishLaw.Public.TerveysElintarvikeJaPelastus

open FinnishLaw.Core

/-! ## Part I: Tartuntatautilaki (1227/2016, 60 & 63 §) -/

inductive DiseaseRestrictionKind where
  | quarantine   -- 60 §: max 1 month (30 days)
  | isolation    -- 63 §: max 2 months (60 days)
  deriving DecidableEq, Repr, BEq

def maxInitialDiseaseOrderMonths (kind : DiseaseRestrictionKind) : Nat :=
  match kind with
  | .quarantine => 1
  | .isolation => 2

/-! ## Part II: Pelastuslaki (379/2011, 6 & 17 § — 2026 Smoke-Alarm Reform) -/

/-- Pelastuslaki 6 §: Open fire (*avotuli*) is lawful ONLY if no wildfire warning is active,
    no obvious fire hazard exists, AND landowner permission is obtained (or own land). -/
def isOpenFireLawful
    (wildfireWarningActive : Bool)
    (obviousFireHazard : Bool)
    (hasLandownerPermission : Bool) : Bool :=
  !wildfireWarningActive && !obviousFireHazard && hasLandownerPermission

inductive SmokeAlarmDutyParty where
  | buildingOwner          -- Rakennuksen omistaja (asunto-osakeyhtiö / vuokranantaja, 17 § 1–2 mom., 2026!)
  | businessOperator       -- Toiminnanharjoittaja (majoitus- / hoitolaitos, 17 § 3 mom.)
  deriving DecidableEq, Repr, BEq

/-- Pelastuslaki 17 § (2026 consolidated): Statutory party responsible for installing & maintaining
    apartment smoke alarms. -/
def smokeAlarmMaintenanceParty (isHotelOrCareFacility : Bool) : SmokeAlarmDutyParty :=
  if isHotelOrCareFacility then .businessOperator else .buildingOwner

/-! ## Part III: Lääkelaki (395/1987, 57 b §) — Generic Pharmacy Substitution -/

def genericPriceCorridorCents : NatCents := 50 -- 0.50 € corridor (Lääkelaki 57 b §)

/-- Lääkelaki 57 b § 1 mom.: Whether a pharmacy is statutorily required to substitute a
    prescribed interchangeable medicine (unless doctor or patient forbids substitution), i.e.,
    when the prescribed medicine price exceeds `cheapestPriceCents + 50 cents`. -/
def requiresPharmacyGenericSubstitution
    (prescribedPriceCents cheapestInterchangeableCents : NatCents)
    (doctorOrPatientForbade : Bool := false) : Bool :=
  !doctorOrPatientForbade && prescribedPriceCents > cheapestInterchangeableCents + genericPriceCorridorCents

/-! ## Formal Public Health, Rescue & Medicines Theorems -/

/-- Tartuntatautilaki 60 & 63 §: Initial isolation ceiling (2 mo) strictly exceeds quarantine ceiling (1 mo). -/
theorem isolation_ceiling_exceeds_quarantine :
    maxInitialDiseaseOrderMonths .quarantine = 1 ∧
    maxInitialDiseaseOrderMonths .isolation = 2 := by
  decide

/-- Pelastuslaki 6 §: During an FMI wildfire warning, lighting an open fire is ALWAYS unlawful
    even on one's own land! -/
theorem wildfire_warning_always_bars_open_fire (haz perm : Bool) :
    isOpenFireLawful true haz perm = false := by
  unfold isOpenFireLawful
  simp

/-- Lääkelaki 57 b §: Any interchangeable medicine priced within 0.50 € of the quarterly cheapest
    is within the statutory price corridor and does NOT require pharmacy substitution. -/
theorem within_50cent_corridor_no_substitution (p cheap : Nat) (forb : Bool) (h : p ≤ cheap + 50) :
    requiresPharmacyGenericSubstitution p cheap forb = false := by
  unfold requiresPharmacyGenericSubstitution genericPriceCorridorCents
  dsimp only [NatCents]
  have hnot : ¬ (p > cheap + 50) := by omega
  simp [hnot]

end FinnishLaw.Public.TerveysElintarvikeJaPelastus
