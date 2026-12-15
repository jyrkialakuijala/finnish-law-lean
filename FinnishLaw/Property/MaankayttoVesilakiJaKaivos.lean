import FinnishLaw.Core.Provenance

/-!
# Land Use, Water, Mining, Hunting & Waste Acts (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Alueidenkäyttölaki (132/1999, renamed 2025): `1999/132/fin@20250524` (72 § shoreline plan requirement)
2. Vesilaki (587/2011): `2011/587/fin@20261171` (3:2 § mandatory water permit for adverse hydrological impact)
3. Kaivoslaki (621/2011): `2011/621/fin@20260780` (7 § 50m cemetery / 100m military / 150m residential prospecting buffer; 60 § 4-yr permit)
4. Metsästyslaki (615/1993): `1993/615/fin@20260693` (25 § 150 m shooting buffer around inhabited buildings)
5. Jätelaki (646/2011): `2011/646/fin@20260648` (8 § 5-tier EU/Finnish waste hierarchy)
-/

namespace FinnishLaw.Property.MaankayttoVesilakiJaKaivos

open FinnishLaw.Core

/-! ## 1. Kaivoslaki (621/2011, 7 & 60 §) & Metsästyslaki (615/1993, 25 §) -/

inductive ProspectingZoneKind where
  | cemetery            -- 7 § 2 mom. 1 k.: min 50 m
  | militaryOrBorder    -- 7 § 2 mom. 2 k.: min 100 m
  | residentialOrWork   -- 7 § 2 mom. 5 k.: min 150 m
  deriving DecidableEq, Repr, BEq

def minProspectingDistanceMeters (z : ProspectingZoneKind) : Nat :=
  match z with
  | .cemetery => 50
  | .militaryOrBorder => 100
  | .residentialOrWork => 150

def isSurfaceProspectingPermitted (z : ProspectingZoneKind) (distanceMeters : Nat) : Bool :=
  distanceMeters ≥ minProspectingDistanceMeters z

/-- Metsästyslaki 25 §: Shooting an animal within 150 m of an inhabited building is unlawful
    without the owner's or occupant's express consent. -/
def isHuntingShotLawfulNearBuilding (distanceMeters : Nat) (hasOccupantExpressConsent : Bool) : Bool :=
  hasOccupantExpressConsent || distanceMeters ≥ 150

/-! ## 2. Alueidenkäyttölaki (132/1999, 72 §) & Vesilaki (587/2011, 3 luku 2 §) -/

/-- Alueidenkäyttölaki 72 §: Building in a shoreline zone requires a local detailed plan
    (*asemakaava*), a building-enabling master plan, or a statutory exemption/deviation. -/
def mayBuildInShorelineZone
    (hasDetailedOrShoreMasterPlan : Bool)
    (hasDeviationOrExemption : Bool) : Bool :=
  hasDetailedOrShoreMasterPlan || hasDeviationOrExemption

/-- Vesilaki 3 luku 2 §: Water project requires a permit whenever it may alter waterbody/groundwater
    AND causes flood/drought/ecological/health/fishery harm. -/
def requiresWaterActPermit (altersWaterbodyOrGroundwater causesListedHarm : Bool) : Bool :=
  altersWaterbodyOrGroundwater && causesListedHarm

/-! ## 3. Jätelaki (646/2011, 8 §) — 5-Step Waste Hierarchy -/

inductive WasteTreatmentTier where
  | prevention       -- 1. Vähentäminen (highest priority)
  | reusePrep        -- 2. Uudelleenkäytön valmistelu
  | recycling        -- 3. Kierrätys
  | energyRecovery   -- 4. Muu hyödyntäminen (energia)
  | disposal         -- 5. Loppukäsittely (lowest priority)
  deriving DecidableEq, Repr, BEq

def WasteTreatmentTier.priorityRank : WasteTreatmentTier → Nat
  | .prevention => 1
  | .reusePrep => 2
  | .recycling => 3
  | .energyRecovery => 4
  | .disposal => 5

def WasteTreatmentTier.preferredOver (a b : WasteTreatmentTier) : Bool :=
  a.priorityRank < b.priorityRank

/-! ## Formal Land Use, Mining, Hunting & Waste Theorems -/

/-- Kaivoslaki 7 § & Metsästyslaki 25 §: Without consent, neither prospecting nor hunting shots
    are lawful within 149 m of an inhabited residential building. -/
theorem residential_150m_buffer_mining_and_hunting (d : Nat) (h : d < 150) :
    isSurfaceProspectingPermitted .residentialOrWork d = false ∧
    isHuntingShotLawfulNearBuilding d false = false := by
  unfold isSurfaceProspectingPermitted minProspectingDistanceMeters isHuntingShotLawfulNearBuilding
  have hnot : ¬ (d ≥ 150) := by omega
  simp [hnot]

/-- Jätelaki 8 §: Waste hierarchy is a strict total priority order:
    prevention > reuse > recycling > energy recovery > disposal. -/
theorem waste_hierarchy_strict_chain :
    WasteTreatmentTier.preferredOver .prevention .reusePrep = true ∧
    WasteTreatmentTier.preferredOver .reusePrep .recycling = true ∧
    WasteTreatmentTier.preferredOver .recycling .energyRecovery = true ∧
    WasteTreatmentTier.preferredOver .energyRecovery .disposal = true := by
  decide

/-- Alueidenkäyttölaki 72 §: Unplanned shoreline construction without deviation is barred. -/
theorem unplanned_shoreline_building_barred :
    mayBuildInShorelineZone false false = false := by
  rfl

end FinnishLaw.Property.MaankayttoVesilakiJaKaivos
