import FinnishLaw.Core.Provenance

/-!
# Metsälaki (1093/1996) & Luonnonsuojelulaki (9/2023)
Forest Act & Nature Conservation Act (2023)

Sources: Finlex Open Data consolidated statutes (2026!)
1. Metsälaki (1093/1996): `1996/1093/fin@20260448`
   - 8 §: Regeneration obligation (*uudistamisvelvoite*) is fulfilled once a uniform sapling stand
     reaches ≥ **50 cm** (0.5 m) average height within the regional 10–25 year statutory window.
   - 14 §: Forest use declaration (*metsänkäyttöilmoitus*) must be submitted to the Finnish Forest
     Centre **≥ 10 days** and **≤ 3 years (1,095 days)** before logging (exempt for household use
     *kotitarvehakkuu* unless affecting a 10 § habitat of special importance!).
2. Luonnonsuojelulaki (9/2023, LSL-luonto): `2023/9/fin@20260737`
   - 35 §: Mandatory Natura 2000 impact assessment whenever a project/plan (alone or cumulatively)
     is likely to significantly deteriorate site conservation values.
   - 64 §: 13 statutory protected habitat types (*suojellut luontotyypit*).
   - 70 §: Strict prohibition on intentional killing, capture, egg/nest taking, or disturbance of
     protected animal species (subject to narrow yard/safety exceptions).
-/

namespace FinnishLaw.Property.MetsaJaLuonnonsuojelu

open FinnishLaw.Core

/-! ## Part I: Metsälaki (1093/1996, 8 & 14 §) -/

/-- Metsälaki 14 § 2 & 4 mom.: Whether a planned timber harvest requires a prior
    forest use declaration (*metsänkäyttöilmoitus*). Always required inside 10 § habitats! -/
def requiresForestUseDeclaration
    (isHouseholdUseOnly : Bool)
    (affectsSection10SpecialHabitat : Bool) : Bool :=
  affectsSection10SpecialHabitat || !isHouseholdUseOnly

/-- Metsälaki 14 § 4 mom.: Whether a forest use declaration filed `daysBeforeLogging`
    in advance falls within the statutory 10-day to 3-year (1,095-day) validity window. -/
def isForestDeclarationTimely (daysBeforeLogging : Nat) (hasExemption : Bool := false) : Bool :=
  hasExemption || (10 ≤ daysBeforeLogging && daysBeforeLogging ≤ 1095)

/-- Metsälaki 8 §: Whether a post-harvest sapling stand fulfills the regeneration obligation
    (average height ≥ 50 cm, evenly distributed, not immediately threatened by competing vegetation). -/
def isRegenerationFulfilled
    (avgSaplingHeightCm : Nat)
    (uniformlyDistributed : Bool)
    (freeFromCompetingThreat : Bool) : Bool :=
  avgSaplingHeightCm ≥ 50 && uniformlyDistributed && freeFromCompetingThreat

/-! ## Part II: Luonnonsuojelulaki (9/2023, 35, 64 & 70 §) -/

/-- Luonnonsuojelulaki 35 §: Natura 2000 assessment is mandatory whenever a project or plan,
    either alone OR combined with other projects, is likely to significantly weaken site values. -/
def requiresNatura2000Assessment
    (likelySignificantAlone : Bool)
    (likelySignificantCumulatively : Bool) : Bool :=
  likelySignificantAlone || likelySignificantCumulatively

/-- Luonnonsuojelulaki 70 §: Intentional harming or nest destruction of a protected animal species
    is strictly prohibited absent a statutory derogation / yard-safety exception. -/
def isProtectedSpeciesActionLawful
    (isProtectedSpecies : Bool)
    (isIntentionalHarmOrNestRemoval : Bool)
    (hasDerogationOrYardException : Bool := false) : Bool :=
  !isProtectedSpecies || !isIntentionalHarmOrNestRemoval || hasDerogationOrYardException

/-! ## Formal Forestry & Nature Conservation Theorems -/

/-- Metsälaki 14 § 2 mom.: Logging affecting a 10 § habitat of special importance ALWAYS
    requires a forest use declaration, even for household firewood (*kotitarvehakkuu*)! -/
theorem section10_habitat_always_requires_declaration (household : Bool) :
    requiresForestUseDeclaration household true = true := by
  unfold requiresForestUseDeclaration
  simp

/-- Metsälaki 14 § 4 mom.: Without an exemption, a declaration submitted < 10 days before
    logging or > 3 years (1,095 days) before logging is untimely. -/
theorem forest_declaration_window_bounds (d : Nat) (h : d < 10 ∨ d > 1095) :
    isForestDeclarationTimely d false = false := by
  unfold isForestDeclarationTimely
  rcases h with hlt | hgt
  · have hnot : ¬ (10 ≤ d) := by omega
    simp [hnot]
  · have hnot : ¬ (d ≤ 1095) := by omega
    simp [hnot]

/-- Luonnonsuojelulaki 35 §: Cumulative significance ALONE triggers mandatory Natura 2000 assessment. -/
theorem cumulative_impact_triggers_natura2000 (alone : Bool) :
    requiresNatura2000Assessment alone true = true := by
  unfold requiresNatura2000Assessment
  simp

/-- Luonnonsuojelulaki 70 §: Intentional harm to a protected species without derogation is ALWAYS unlawful. -/
theorem protected_species_harm_unlawful_without_derogation :
    isProtectedSpeciesActionLawful true true false = false := by
  rfl

end FinnishLaw.Property.MetsaJaLuonnonsuojelu
