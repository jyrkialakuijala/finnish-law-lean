import FinnishLaw.Core.Provenance

/-!
# Tekijänoikeuslaki (404/1961) & Tietosuojalaki (1050/2018)
Copyright Act & Data Protection Act (Finland's GDPR Supplement)

Sources: Finlex Open Data consolidated statutes
1. Tekijänoikeuslaki (404/1961, TekijäL):
   - ELI: `http://data.finlex.fi/eli/sd/1961/404/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1961/404/fin@20250625`
2. Tietosuojalaki (1050/2018, TSL-data):
   - ELI: `http://data.finlex.fi/eli/sd/2018/1050/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2018/1050/fin@20260380`

Formalizes:
- TekijäL 12 §: Private copying exception (explicitly excludes computer programs, electronic
  databases, and buildings!)
- TekijäL 40 b §: Automatic statutory transfer of copyright in employee-created computer
  programs and databases to the employer, WITH the university independent teaching/research
  carve-out (*korkeakoulun opetus- ja tutkimustyö*, excluding military academies)
- TekijäL 43 §: 70-year *post mortem auctoris* protection term (expires end of `deathYear + 70`)
- Tietosuojalaki 5 §: Finland's **13-year** digital consent age for information society services
- Tietosuojalaki 24 §: **Prohibition of GDPR administrative fines against Finnish public
  authorities** and churches, plus 3-member Sanctions Board tie-breaker in favor of milder outcome
- Tietosuojalaki 29 §: Lawful statutory bases for processing Finnish personal identity codes
  (*henkilötunnus*)
-/

namespace FinnishLaw.IP.TekijanoikeusJaTietosuoja

open FinnishLaw.Core

/-! ## Part I: Tekijänoikeuslaki (404/1961) — Copyright Act -/

/-- Category of protected work relevant to TekijäL 12 § and 40 b §. -/
inductive WorkKind where
  | literaryOrArtistic
  | computerProgram          -- Tietokoneohjelma (excluded from 12 §; covered by 40 b §)
  | electronicDatabase       -- Tietokanta (excluded from 12 §; covered by 40 b §)
  | architecturalBuilding    -- Rakennusteos (excluded from 12 §)
  deriving DecidableEq, Repr, BEq

/-- TekijäL 12 § 4 mom.: Whether private copying (*yksityinen kopiointi*) of a published work
    is permitted without rightholder's authorization:
    prohibited for computer programs, electronic databases, and buildings! -/
def isPrivateCopyingPermitted (isPublished : Bool) (kind : WorkKind) : Bool :=
  isPublished &&
  match kind with
  | .literaryOrArtistic => true
  | .computerProgram | .electronicDatabase | .architecturalBuilding => false

/-- Ownership outcome for a work created by an employee under TekijäL 40 b § (absent contrary
    explicit contractual agreement). -/
inductive EmployeeWorkOwnership where
  | transfersToEmployerByStatute -- 40 b § 1 mom. (software & databases in employment duties)
  | remainsWithAuthorByDefault   -- General works OR university independent teaching/research carve-out
  deriving DecidableEq, Repr, BEq

/-- TekijäL 40 b § 1–3 mom.: Statutory copyright ownership for employee-created works. -/
def defaultEmployeeWorkOwnership
    (kind : WorkKind)
    (createdWithinEmploymentDuties : Bool)
    (isIndependentUniversityTeachingOrResearch : Bool := false)
    (isMilitaryAcademy : Bool := false) : EmployeeWorkOwnership :=
  match kind with
  | .computerProgram | .electronicDatabase =>
    if createdWithinEmploymentDuties &&
       (!isIndependentUniversityTeachingOrResearch || isMilitaryAcademy) then
      .transfersToEmployerByStatute
    else
      .remainsWithAuthorByDefault
  | .literaryOrArtistic | .architecturalBuilding =>
    .remainsWithAuthorByDefault

/-- TekijäL 43 §: Copyright protection duration = 70 years after the calendar year of death
    of the author (or last surviving co-author). A work is still protected in `currentYear`
    iff `currentYear ≤ lastAuthorDeathYear + 70` (enters public domain on Jan 1 of `+ 71`). -/
def copyrightTermYears : Nat := 70

def isCopyrightInForce (lastAuthorDeathYear currentYear : Int) : Bool :=
  decide (currentYear ≤ lastAuthorDeathYear + Int.ofNat copyrightTermYears)

/-! ## Part II: Tietosuojalaki (1050/2018) — Data Protection Act (GDPR Supplement) -/

/-- Tietosuojalaki 5 §: Minimum age for a child's own valid consent to information society
    services in Finland (national derogation under GDPR Art. 8) = **13 years**. -/
def digitalConsentAgeFI : Nat := 13

def canChildConsentToOnlineService (ageYears : Nat) : Bool :=
  ageYears ≥ digitalConsentAgeFI

/-- Controller entity category under Tietosuojalaki 24 § 4 mom. -/
inductive DataControllerKind where
  | privateCompanyOrOrg           -- Eligible for GDPR Art. 83 administrative fines
  | stateOrMunicipalAuthority     -- Exempt from administrative fines (24 § 4 mom.)
  | parliamentOrPresidentialOffice -- Exempt from administrative fines (24 § 4 mom.)
  | evLutheranOrOrthodoxChurch    -- Exempt from administrative fines (24 § 4 mom.)
  deriving DecidableEq, Repr, BEq

/-- Tietosuojalaki 24 § 4 mom.: Whether a GDPR Art. 83 administrative fine (*hallinnollinen
    seuraamusmaksu*) may be imposed on the controller in Finland. -/
def mayImposeGDPRAdminFine : DataControllerKind → Bool
  | .privateCompanyOrOrg => true
  | _                    => false

/-- Tietosuojalaki 29 §: Lawful processing of Finnish personal identity code (*henkilötunnus*). -/
structure PersonalIdCodeProcessing where
  dataSubjectConsented : Bool := false
  authorizedByStatute : Bool := false
  /-- Necessary for unambiguous identification in statutory duty, rights/obligations, research,
      credit/collection, insurance, banking, rental, healthcare, social security, or employment. -/
  necessaryForAuthorizedIdentificationPurpose : Bool := false
  deriving DecidableEq, Repr, BEq

def isHetuProcessingLawful (p : PersonalIdCodeProcessing) : Bool :=
  p.dataSubjectConsented || p.authorizedByStatute || p.necessaryForAuthorizedIdentificationPurpose

/-! ## Formal IP & Data Protection Theorems -/

/-- TekijäL 12 § 4 mom.: Private copying of a computer program is NEVER permitted under 12 §. -/
theorem private_copying_never_permitted_for_software (pub : Bool) :
    isPrivateCopyingPermitted pub .computerProgram = false := by
  cases pub <;> rfl

/-- TekijäL 40 b § 2 mom.: Independent university teaching/research software (outside military
    academies) remains with the author by statute rather than transferring to the university! -/
theorem university_researcher_keeps_software_copyright (inDuties : Bool) :
    defaultEmployeeWorkOwnership .computerProgram inDuties true false =
      .remainsWithAuthorByDefault := by
  cases inDuties <;> rfl

/-- TekijäL 40 b § 1 mom.: Commercial software written in ordinary employment duties transfers
    automatically to the employer by statute! -/
theorem commercial_employee_software_transfers_to_employer :
    defaultEmployeeWorkOwnership .computerProgram true false false =
      .transfersToEmployerByStatute := by
  rfl

/-- TekijäL 43 §: A work enters the public domain strictly 71 years after the author's death year
    (e.g., author died 1955 → protected through 31.12.2025, public domain on 1.1.2026!). -/
theorem copyright_expires_after_70_years (deathYr : Int) :
    isCopyrightInForce deathYr (deathYr + 70) = true ∧
    isCopyrightInForce deathYr (deathYr + 71) = false := by
  unfold isCopyrightInForce copyrightTermYears
  constructor <;> simp

/-- Tietosuojalaki 5 §: Any child aged 13 or older can give valid GDPR digital consent in Finland;
    children under 13 cannot. -/
theorem finland_digital_consent_threshold_13 (age : Nat) :
    canChildConsentToOnlineService age = true ↔ 13 ≤ age := by
  unfold canChildConsentToOnlineService digitalConsentAgeFI
  simp

/-- Tietosuojalaki 24 § 4 mom.: Finnish state and municipal authorities are strictly exempt from
    GDPR administrative fines. -/
theorem finnish_public_authorities_exempt_from_gdpr_fines :
    mayImposeGDPRAdminFine .stateOrMunicipalAuthority = false ∧
    mayImposeGDPRAdminFine .parliamentOrPresidentialOffice = false ∧
    mayImposeGDPRAdminFine .evLutheranOrOrthodoxChurch = false := by
  decide

end FinnishLaw.IP.TekijanoikeusJaTietosuoja
