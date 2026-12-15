import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time

/-!
# Passports, Driving Licences, Borders, Private Security & Maritime SAR (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2022–2026!)
1. Passilaki (671/2006): `2006/671/fin@20260826` (14 § standard 5-year validity)
2. Ajokorttilaki (386/2011): `2011/386/fin@20260405` (5 § exact min ages: AM 15, A1 16, B/A2 18, A 24/20, C 21, D 24)
3. Rajavartiolaki (578/2005): `2005/578/fin@20260421` (36–37 § ID check & immediate police handover of apprehended wanted person)
4. Laki yksityisistä turvallisuuspalveluista (1085/2015): `2015/1085/fin@20260492` (10 § guard age 18–67, 16 § citizen/guard arrest)
5. Meripelastuslaki (1145/2001): `2001/1145/fin@20220618` (10 § universal duty to assist persons in distress at sea)
-/

namespace FinnishLaw.Public.TurvallisuusRajaJaLiikenneluvat

open FinnishLaw.Core

/-! ## 1. Passilaki (671/2006, 14 §) -/

def standardPassportValidityYears : Nat := 5

def passportExpiryDate (issueDate : Date) : Date :=
  { issueDate with year := issueDate.year + standardPassportValidityYears }

/-! ## 2. Ajokorttilaki (386/2011, 5 §) -/

inductive DrivingLicenceClass where
  | AM   -- Moped / light quadricycle: 15 yrs
  | A1   -- Light motorcycle: 16 yrs
  | A2   -- Medium motorcycle: 18 yrs
  | A    -- Heavy motorcycle: 24 yrs (or 20 yrs with ≥ 2 yrs A2!)
  | B    -- Passenger car: 18 yrs
  | C    -- Heavy truck: 21 yrs
  | D    -- Bus: 24 yrs
  deriving DecidableEq, Repr, BEq

def minDrivingLicenceAge (cls : DrivingLicenceClass) (hasTwoYearsA2 : Bool := false) : Nat :=
  match cls with
  | .AM => 15
  | .A1 => 16
  | .A2 => 18
  | .A => if hasTwoYearsA2 then 20 else 24
  | .B => 18
  | .C => 21
  | .D => 24

/-! ## 3. Private Security Services Act (1085/2015, 10 & 16 §), Border Guard (578/2005) & Maritime SAR (1145/2001) -/

/-- Laki yksityisistä turvallisuuspalveluista 10 §: Security guard approval requires age ≥ 18 and < 68. -/
def meetsSecurityGuardAgeRange (ageYears : Nat) : Bool :=
  18 ≤ ageYears && ageYears < 68

/-- Meripelastuslaki 10 §: Mandatory duty to assist a person known to be in distress at sea
    unless doing so causes unreasonable danger to self or others. -/
def hasMaritimeRescueDuty (knowsPersonInDistressAtSea unreasonableDangerToSelfOrOthers : Bool) : Bool :=
  knowsPersonInDistressAtSea && !unreasonableDangerToSelfOrOthers

/-- Rajavartiolaki 37 §: Apprehended wanted person must be handed over to police immediately
    unless released immediately. -/
def mustHandOverApprehendedToPolice (apprehendedOnWarrant releasedImmediately : Bool) : Bool :=
  apprehendedOnWarrant && !releasedImmediately

/-! ## Formal Passport, Driving Licence & Security Theorems -/

/-- Ajokorttilaki 5 §: Every driving licence class requires age ≥ 15, and holding A2 for 2 years
    reduces Class A minimum age from 24 to 20. -/
theorem driving_licence_min_ages_ge_15 (cls : DrivingLicenceClass) (a2 : Bool) :
    15 ≤ minDrivingLicenceAge cls a2 ∧
    minDrivingLicenceAge .A true = 20 ∧
    minDrivingLicenceAge .A false = 24 := by
  cases cls <;> cases a2 <;> decide

/-- Turvallisuuspalvelulaki 10 §: Age 17 and age 68 are both outside the statutory guard age range (18..67). -/
theorem security_guard_age_bounds (age : Nat) (h : age < 18 ∨ age ≥ 68) :
    meetsSecurityGuardAgeRange age = false := by
  unfold meetsSecurityGuardAgeRange
  rcases h with hlt | hge
  · have hnot : ¬ (18 ≤ age) := by omega
    simp [hnot]
  · have hnot : ¬ (age < 68) := by omega
    simp [hnot]

/-- Meripelastuslaki 10 §: Knowledge of distress at sea without unreasonable danger ALWAYS triggers rescue duty. -/
theorem maritime_rescue_duty_active :
    hasMaritimeRescueDuty true false = true ∧
    hasMaritimeRescueDuty true true = false := by
  decide

end FinnishLaw.Public.TurvallisuusRajaJaLiikenneluvat
