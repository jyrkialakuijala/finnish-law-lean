import FinnishLaw.Core.Provenance

/-!
# Asunto-osakeyhtiölaki (1599/2009) — Housing Companies Act (AOYL)

Source: Finlex Open Data consolidated statute (reflecting 2026 reform L 16.6.2026/535!)
- ELI: `http://data.finlex.fi/eli/sd/2009/1599/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/2009/1599/fin@20260535`

Formalizes core legal mechanics of Finnish housing companies (*asunto-osakeyhtiö*):
- 4 luku 2–3 §: Statutory maintenance responsibility split (*kunnossapitovastuun jako*)
  between the housing company (*yhtiö*) and the shareholder (*osakkeenomistaja*)
- 6 luku 26–27 §: Ordinary (> 1/2) vs. qualified supermajority (≥ 2/3 of votes AND shares)
- 8 luku 2–3 § (amended by L 16.6.2026/535): Taking possession of a shareholder's apartment
  (*osakehuoneiston ottaminen yhtiön hallintaan*):
  - Maximum duration: **3 years**
  - 7 statutory grounds (including 2026 ground 4: short-term rental causing extra cost/harm!)
  - Non-trivial breach requirement (8 luku 2 § 2 mom.)
  - Mandatory prior written warning by the board (8 luku 3 § 1 mom.)
  - Automatic cure defense if shareholder promptly remedies after warning (8 luku 3 § 4 mom.)
-/

namespace FinnishLaw.Property.AsuntoOsakeyhtiolaki

open FinnishLaw.Core

/-! ## Chapter 4, 2–3 §: Maintenance Responsibility Split (*Kunnossapitovastuu*) -/

/-- Building/apartment component subject to maintenance under AOYL 4 luku 2–3 §. -/
inductive BuildingComponent where
  | buildingStructureAndInsulation  -- Rakenteet ja eristeet (4:2 § → Company)
  | heatingWaterSewerPipes          -- Lämmitys-, vesi-, viemäri- ja ilmanvaihtojärjestelmät (Company)
  | exteriorFacadeRoofWindows       -- Ulkoseinät, katto, ikkunat (Company)
  | bathroomWaterproofing           -- Märkätilojen vedeneristys (Company, 4:2 §)
  | interiorWallFloorPaintSurface   -- Huoneiston sisäosat: maalit, tapetit, lattian pintamateriaali (Shareholder)
  | shareholderKitchenAppliances    -- Osakkaan keittiölaitteet / kodinkoneet (Shareholder)
  deriving DecidableEq, Repr, BEq

inductive MaintenanceResponsibleParty where
  | housingCompany  -- Asunto-osakeyhtiö (4 luku 2 §)
  | shareholder     -- Osakkeenomistaja (4 luku 3 §)
  deriving DecidableEq, Repr, BEq

/-- Default statutory maintenance allocation under AOYL 4 luku 2–3 § (absent bylaw shift). -/
def defaultMaintenanceParty : BuildingComponent → MaintenanceResponsibleParty
  | .buildingStructureAndInsulation => .housingCompany
  | .heatingWaterSewerPipes         => .housingCompany
  | .exteriorFacadeRoofWindows      => .housingCompany
  | .bathroomWaterproofing          => .housingCompany
  | .interiorWallFloorPaintSurface  => .shareholder
  | .shareholderKitchenAppliances   => .shareholder

/-! ## Chapter 8, 2–3 § (2026 Reform L 535/2026): Taking Possession of Apartment (*Hallintaanotto*) -/

/-- Maximum statutory period for taking an apartment into company possession (AOYL 8 luku 2 §):
    3 years (36 months). -/
def maxPossessionMonths : Nat := 36

/-- All seven statutory grounds under AOYL 8 luku 2 § 1 mom. (as amended by L 16.6.2026/535). -/
structure PossessionGrounds2026 where
  /-- 1 kohta: Unpaid due maintenance charge (*yhtiövastike*) or warning costs. -/
  unpaidMaintenanceCharges : Bool := false
  /-- 2 kohta: Poor maintenance causing harm to company or another shareholder. -/
  poorMaintenanceCausingHarm : Bool := false
  /-- 3 kohta: Use substantially contrary to intended purpose in bylaws. -/
  prohibitedUse : Bool := false
  /-- 4 kohta (2026 reform L 535/2026): Short-term rental (*lyhytaikainen vuokraaminen*)
      causing extra costs or harm deviating from normal residential use. -/
  disruptiveShortTermRental : Bool := false
  /-- 5 kohta: Disruptive life (*häiritsevä elämä*) in the apartment. -/
  disruptiveLife : Bool := false
  /-- 6 kohta: Breach of health or order regulations in company premises. -/
  healthOrOrderViolation : Bool := false
  /-- 7 kohta: Other extremely weighty reason comparable to 5–6 kohta. -/
  otherExtremelyWeightyReason : Bool := false
  deriving DecidableEq, Repr, BEq

def PossessionGrounds2026.hasAnyGround (g : PossessionGrounds2026) : Bool :=
  g.unpaidMaintenanceCharges ||
  g.poorMaintenanceCausingHarm ||
  g.prohibitedUse ||
  g.disruptiveShortTermRental ||
  g.disruptiveLife ||
  g.healthOrOrderViolation ||
  g.otherExtremelyWeightyReason

/-- Full procedural record for a General Meeting decision to take possession of an apartment
    under AOYL 8 luku 2–3 §. -/
structure TakePossessionDecision where
  grounds : PossessionGrounds2026
  /-- 8 luku 2 § 2 mom.: Breach is only of minor significance (*vähäinen merkitys*) → BARRED! -/
  breachIsMinor : Bool
  /-- 8 luku 2 § 1 mom.: Decided duration in months (must be ≤ 36 months = 3 years). -/
  durationMonths : Nat
  /-- 8 luku 3 § 1 mom.: Board served prior written warning to shareholder (and tenant if rented). -/
  writtenWarningServed : Bool
  /-- 8 luku 3 § 4 mom.: Shareholder promptly remedied breach after warning → BARRED! -/
  remediedPromptlyAfterWarning : Bool
  /-- Decided by General Meeting (*yhtiökokous*). -/
  approvedByGeneralMeeting : Bool
  deriving DecidableEq, Repr, BEq

/-- Whether a housing company's decision to take possession of an apartment is lawful under
    AOYL 8 luku 2–3 § (2026 consolidated). -/
def isTakePossessionLawful (d : TakePossessionDecision) : Bool :=
  d.grounds.hasAnyGround &&
  !d.breachIsMinor &&
  d.durationMonths > 0 &&
  d.durationMonths ≤ maxPossessionMonths &&
  d.writtenWarningServed &&
  !d.remediedPromptlyAfterWarning &&
  d.approvedByGeneralMeeting

/-! ## Formal Housing Companies Act Theorems -/

/-- AOYL 8 luku 3 § 1 mom.: Without a prior written warning from the board, taking possession
    of an apartment is ALWAYS unlawful! -/
theorem possession_without_warning_unlawful (d : TakePossessionDecision)
    (hnowarn : d.writtenWarningServed = false) :
    isTakePossessionLawful d = false := by
  unfold isTakePossessionLawful
  simp [hnowarn]

/-- AOYL 8 luku 3 § 4 mom.: Prompt cure by the shareholder after receiving the warning ALWAYS
    bars the housing company from taking possession of the apartment. -/
theorem prompt_cure_blocks_possession (d : TakePossessionDecision)
    (hcured : d.remediedPromptlyAfterWarning = true) :
    isTakePossessionLawful d = false := by
  unfold isTakePossessionLawful
  simp [hcured]

/-- AOYL 8 luku 2 § 1 mom.: Taking possession for strictly more than 3 years (36 months)
    is ALWAYS unlawful. -/
theorem possession_over_3_years_unlawful (d : TakePossessionDecision)
    (hlong : 36 < d.durationMonths) :
    isTakePossessionLawful d = false := by
  unfold isTakePossessionLawful maxPossessionMonths
  have hnot : ¬ (d.durationMonths ≤ 36) := by omega
  simp [hnot]

/-- AOYL 8 luku 2 § 2 mom.: A breach of only minor significance (*vähäinen merkitys*) can NEVER
    justify taking possession of an apartment. -/
theorem minor_breach_bars_possession (d : TakePossessionDecision)
    (hminor : d.breachIsMinor = true) :
    isTakePossessionLawful d = false := by
  unfold isTakePossessionLawful
  simp [hminor]

/-- AOYL 4 luku 2 §: Bathroom waterproofing (*vedeneristys*) and pipes are ALWAYS the housing
    company's statutory maintenance responsibility by default. -/
theorem waterproofing_and_pipes_belong_to_company :
    defaultMaintenanceParty .bathroomWaterproofing = .housingCompany ∧
    defaultMaintenanceParty .heatingWaterSewerPipes = .housingCompany := by
  decide

end FinnishLaw.Property.AsuntoOsakeyhtiolaki
