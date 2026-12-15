import FinnishLaw.Core.Provenance

/-!
# Rakentamislaki (751/2023) & Ympäristönsuojelulaki (527/2014)
Building Act (2025/2026 Reform) & Environmental Protection Act (2026)

Sources: Finlex Open Data consolidated statutes
1. Rakentamislaki (751/2023, RakL):
   - ELI: `http://data.finlex.fi/eli/sd/2023/751/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2023/751/fin@20260787`
2. Ympäristönsuojelulaki (527/2014, YSL):
   - ELI: `http://data.finlex.fi/eli/sd/2014/527/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2014/527/fin@20261027`

Formalizes:
- RakL 42 §: Finland's landmark 2025/2026 **Building Permit Threshold (*rakentamislupakynnys*)**:
  Permit REQUIRED for: (1) residential building (*asuinrakennus*), (2) building ≥ 30 m² or
  ≥ 120 m³, (3) canopy (*katos*) ≥ 50 m², (4) public structure ≥ 5 persons (> 3 months),
  (5) mast/chimney ≥ 30 m, (6) lit advertisement ≥ 2 m², (7) geothermal energy well
  (*energiakaivo*), or significant environmental/landscape impact!
  Otherwise (e.g., 25 m² courtyard sauna or storage shed with < 120 m³ volume and no
  significant impact): **permit-free**!
- YSL 27 §: Environmental permit obligation (*ympäristölupa*) for Annex 1 polluting activities,
  water/groundwater pollution risk, or unreasonable neighborhood nuisance.
-/

namespace FinnishLaw.Property.RakentaminenJaYmparisto

open FinnishLaw.Core

/-! ## Part I: Rakentamislaki (751/2023, 42 §) — Building Permit Thresholds -/

/-- Category of new construction object under Rakentamislaki 42 § 1 mom. -/
inductive BuildingObject where
  | residentialBuilding                                     -- 1 kohta: ALWAYS requires permit
  | nonResidentialBuilding (floorAreaM2 volumeM3 : Nat)     -- 2 kohta: ≥ 30 m² OR ≥ 120 m³
  | canopy (areaM2 : Nat)                                   -- 3 kohta: ≥ 50 m²
  | publicStructure (maxPersons : Nat) (durationMonths : Nat) -- 4 kohta: ≥ 5 persons & > 3 months
  | mastOrChimney (heightM : Nat)                           -- 5 kohta: ≥ 30 m
  | illuminatedSign (areaM2 : Nat)                          -- 6 kohta: ≥ 2 m²
  | geothermalEnergyWell                                    -- 7 kohta: ALWAYS requires permit
  deriving DecidableEq, Repr, BEq

/-- Whether constructing `obj` requires a building permit (*rakentamislupa*) under RakL 42 §. -/
def requiresBuildingPermit
    (obj : BuildingObject)
    (moreThanMinorImpactOnAreaOrEnvironment : Bool := false) : Bool :=
  if moreThanMinorImpactOnAreaOrEnvironment then
    true
  else
    match obj with
    | .residentialBuilding => true
    | .nonResidentialBuilding area vol => area ≥ 30 || vol ≥ 120
    | .canopy area => area ≥ 50
    | .publicStructure persons months => persons ≥ 5 && months > 3
    | .mastOrChimney h => h ≥ 30
    | .illuminatedSign area => area ≥ 2
    | .geothermalEnergyWell => true

/-! ## Part II: Ympäristönsuojelulaki (527/2014, 27 §) — Environmental Permit -/

structure EnvironmentalActivityFacts where
  listedInAnnex1 : Bool := false
  risksWaterOrGroundwaterPollution : Bool := false
  causesUnreasonableNeighborhoodNuisance : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Whether an activity requires an environmental permit (*ympäristölupa*) under YSL 27 §. -/
def requiresEnvironmentalPermit (f : EnvironmentalActivityFacts) : Bool :=
  f.listedInAnnex1 ||
  f.risksWaterOrGroundwaterPollution ||
  f.causesUnreasonableNeighborhoodNuisance

/-! ## Formal Building & Environmental Law Theorems -/

/-- RakL 42 § 1 mom. 1 kohta: Any new residential building (*asuinrakennus*), regardless of how
    small, ALWAYS requires a building permit (*rakentamislupa*)! -/
theorem residential_building_always_needs_permit (impact : Bool) :
    requiresBuildingPermit .residentialBuilding impact = true := by
  cases impact <;> rfl

/-- RakL 42 § 1 mom. 2 kohta: Any non-residential outbuilding (e.g., courtyard sauna or shed)
    strictly under 30 m² AND under 120 m³ (with no more-than-minor environmental/area impact)
    is **permit-free** under Finland's 2025/2026 Building Act! -/
theorem small_outbuilding_under_30m2_permit_free (area vol : Nat)
    (ha : area < 30) (hv : vol < 120) :
    requiresBuildingPermit (.nonResidentialBuilding area vol) false = false := by
  unfold requiresBuildingPermit
  have h1 : ¬ (area ≥ 30) := by omega
  have h2 : ¬ (vol ≥ 120) := by omega
  simp [h1, h2]

/-- RakL 42 § 1 mom. 3 kohta: A canopy (*katos*) strictly under 50 m² (without significant
    environmental impact) is permit-free, whereas ≥ 50 m² requires a building permit. -/
theorem canopy_50m2_threshold (area : Nat) :
    requiresBuildingPermit (.canopy area) false = decide (50 ≤ area) := by
  unfold requiresBuildingPermit
  simp

/-- YSL 27 §: Any Annex 1 activity ALWAYS requires an environmental permit. -/
theorem annex1_activity_requires_env_permit (f : EnvironmentalActivityFacts)
    (h : f.listedInAnnex1 = true) :
    requiresEnvironmentalPermit f = true := by
  unfold requiresEnvironmentalPermit
  simp [h]

end FinnishLaw.Property.RakentaminenJaYmparisto
