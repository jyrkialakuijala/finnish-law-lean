import FinnishLaw.Core.Provenance

/-!
# Civilian Service, Freedom of Religion, Flag of Finland, Archives & Population Register (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2019–2026!)
1. Siviilipalveluslaki (1446/2007): `2007/1446/fin@20261180` (4 § exact duration = **347 days**)
2. Uskonnonvapauslaki (453/2003): `2003/453/fin@20191182` (3 § freedom to join/leave; age 18 independent, 15 w/ guardian consent, ≥ 12 requires child consent)
3. Laki Suomen lipusta (380/1978): `1978/380/fin@20250578` (2 § exact 11:18 Blue Cross geometry: `4+3+4 = 11`, `5+3+10 = 18`!)
4. Arkistolaki (831/1994): `1994/831/fin@20210658` (8 § mandatory records management plan)
5. Väestötietolaki (661/2009): `2009/661/fin@20260816` (11 § unique personal identity code *henkilötunnus* — never reassigned!)
-/

namespace FinnishLaw.Public.SiviilipalvelusLippuJaVaestotieto

open FinnishLaw.Core

/-! ## 1. Siviilipalveluslaki (1446/2007, 4 §) & Laki Suomen lipusta (380/1978, 2 §) -/

def civilianServiceDays : Nat := 347 -- 4 §

/-- Laki Suomen lipusta 2 §: Exact statutory dimensions of the National Flag of Finland (units). -/
def flagHeightUnits : Nat := 11
def flagLengthUnits : Nat := 18
def flagCrossArmWidthUnits : Nat := 3
def flagFieldHeightUnits : Nat := 4
def flagHoistFieldLengthUnits : Nat := 5
def flagOuterFieldLengthUnits : Nat := 10

def flagTotalAreaUnits : Nat := flagHeightUnits * flagLengthUnits
def flagCrossAreaUnits : Nat :=
  flagHeightUnits * flagCrossArmWidthUnits +
  flagLengthUnits * flagCrossArmWidthUnits -
  flagCrossArmWidthUnits * flagCrossArmWidthUnits

/-! ## 2. Uskonnonvapauslaki (453/2003, 3 §), Arkistolaki (831/1994) & Väestötietolaki (661/2009) -/

/-- Uskonnonvapauslaki 3 §: Whether changing religious community membership is lawfully consented to
    (age ≥ 18 independent; age 15–17 independent with guardian consent; age 12–14 guardian + child consent;
    age < 12 guardians jointly). -/
def isReligiousMembershipChangeLawful
    (ageYears : Nat)
    (personConsents : Bool)
    (guardiansConsent : Bool) : Bool :=
  if ageYears ≥ 18 then personConsents
  else if ageYears ≥ 12 then personConsents && guardiansConsent
  else guardiansConsent

/-- Väestötietolaki 11 §: A corrected/changed personal identity code (*henkilötunnus*) may NEVER
    be reassigned to another person! -/
def mayReassignChangedPersonalIdCode : Bool := false

/-- Arkistolaki 8 §: Public archive creator must maintain an active records management plan. -/
def compliesWithArchivesPlanDuty (hasRecordsManagementPlan : Bool) : Bool :=
  hasRecordsManagementPlan

/-! ## Formal Flag Geometry, Civilian Service & Freedom of Religion Theorems -/

/-- Laki Suomen lipusta 2 §: Exact formal verification of Finnish flag geometry — vertical fields
    and cross sum to 11, horizontal fields and cross sum to 18, and blue cross occupies 78/198 units! -/
theorem finnish_flag_exact_statutory_geometry :
    flagFieldHeightUnits + flagCrossArmWidthUnits + flagFieldHeightUnits = flagHeightUnits ∧
    flagHoistFieldLengthUnits + flagCrossArmWidthUnits + flagOuterFieldLengthUnits = flagLengthUnits ∧
    flagTotalAreaUnits = 198 ∧
    flagCrossAreaUnits = 78 ∧
    civilianServiceDays = 347 := by
  decide

/-- Uskonnonvapauslaki 3 §: From age 12 onward, a person's religious affiliation CANNOT be changed
    without their own consent! -/
theorem religious_change_requires_own_consent_from_age_12 (age : Nat) (g : Bool) (h : age ≥ 12) :
    isReligiousMembershipChangeLawful age false g = false := by
  unfold isReligiousMembershipChangeLawful
  split <;> rfl

end FinnishLaw.Public.SiviilipalvelusLippuJaVaestotieto
