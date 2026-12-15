import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time

/-!
# Tupakkalaki (549/2016), Ampuma-aselaki (1/1998) & Verotäytäntöönpanolaki (706/2007)
Tobacco Act, Firearms Act & Act on the Enforcement of Taxes and Public Payments

Sources: Finlex Open Data consolidated statutes (2024–2026!)
1. Tupakkalaki (549/2016): `2016/549/fin@20250791`
   - 53 §: Strict **18-year** age limit on selling/supplying tobacco, nicotine liquids, and
     smokeless nicotine products (incl. nicotine pouches!).
   - 74 §: Smoking prohibited in public/workplace indoors, playgrounds, school yards, public
     beaches during **May–September (months 5–9)**, and private cars carrying a child **< 15**!
2. Ampuma-aselaki (1/1998): `1998/1/fin@20260837`
   - 45 §: Minimum age **18** for general firearms (rifles/shotguns) and **20** for handguns
     (*pistooli / revolveri*) and 9 § 5a particularly dangerous firearms; sport handguns require
     **24 months** active club hobby (half of armed military service months count toward the 24!).
3. Laki verojen ja maksujen täytäntöönpanosta (706/2007, VerotäytL): `2007/706/fin@20241040`
   - 20 §: Absolute **5-year** final limitation of taxes & public claims measured from Jan 1 of
     the year following assessment/maturity (`Dec 31` of `assessmentYear + 5`) — CANNOT be
     interrupted by payment reminders!
   - 21 §: Expired public claim cannot be enforced unless prior seizure, bankruptcy filing, or pledge exists.
-/

namespace FinnishLaw.Public.TupakkaAseetJaVerotaytantoonpano

open FinnishLaw.Core

/-! ## Part I: Tupakkalaki (549/2016, 53 & 74 §) -/

def mayPurchaseTobaccoOrNicotine (buyerAgeYears : Nat) : Bool :=
  buyerAgeYears ≥ 18

inductive SmokingLocation where
  | publicOrWorkplaceIndoor
  | playgroundOrSchoolYard
  | publicBeach (month : Nat)          -- 74 § 1 mom. 6 k.: banned May–September (5..9)!
  | privateCarWithChild (childAge : Nat) -- 74 § 2 mom.: banned if child < 15!
  | privateOutdoorPermitted
  deriving DecidableEq, Repr, BEq

/-- Tupakkalaki 74 §: Whether smoking is statutorily prohibited at `loc`. -/
def isSmokingProhibited (loc : SmokingLocation) : Bool :=
  match loc with
  | .publicOrWorkplaceIndoor => true
  | .playgroundOrSchoolYard => true
  | .publicBeach m => 5 ≤ m && m ≤ 9
  | .privateCarWithChild age => age < 15
  | .privateOutdoorPermitted => false

/-! ## Part II: Ampuma-aselaki (1/1998, 45 §) -/

inductive FirearmPermitCategory where
  | rifleOrShotgun                -- 45 § 1 mom.: min age 18
  | sportHandgun                  -- 45 § 2–3 mom.: min age 20 + 24 mo active club hobby!
  | dangerousSportFirearm9_5b     -- 45 § 5 mom.: min age 18 + 12 mo active club hobby
  deriving DecidableEq, Repr, BEq

/-- Ampuma-aselaki 45 § 3 mom.: Effective credited hobby months (club hobby months + half of
    armed military service months). -/
def effectiveHandgunHobbyMonths (clubHobbyMonths armedMilitaryServiceMonths : Nat) : Nat :=
  clubHobbyMonths + armedMilitaryServiceMonths / 2

/-- Ampuma-aselaki 45 §: Statutory age + active hobby qualification check for natural persons
    (assuming personal suitability under 45 § 1 mom.). -/
def meetsFirearmAgeAndHobbyRules
    (cat : FirearmPermitCategory)
    (ageYears : Nat)
    (clubHobbyMonths : Nat := 0)
    (armedMilitaryServiceMonths : Nat := 0)
    (personallySuitable : Bool := true) : Bool :=
  if !personallySuitable then false
  else match cat with
  | .rifleOrShotgun => ageYears ≥ 18
  | .sportHandgun =>
      ageYears ≥ 20 && effectiveHandgunHobbyMonths clubHobbyMonths armedMilitaryServiceMonths ≥ 24
  | .dangerousSportFirearm9_5b =>
      ageYears ≥ 18 && effectiveHandgunHobbyMonths clubHobbyMonths armedMilitaryServiceMonths ≥ 12

/-! ## Part III: Laki verojen ja maksujen täytäntöönpanosta (706/2007, 20 & 21 §) -/

/-- VerotäytL 20 §: Final non-interruptible date on which a tax or public claim assessed in
    `assessmentYear` remains enforceable (5 years from Jan 1 of `assessmentYear + 1` = Dec 31 of
    `assessmentYear + 5`). -/
def taxFinalLimitationDate (assessmentYear : Nat) : Date :=
  { year := assessmentYear + 5, month := 12, day := 31 }

/-- VerotäytL 20–21 §: Whether a public tax claim assessed in `assessmentYear` is still
    enforceable on `checkDate` (or protected by prior seizure / pledge under 21 §).
    Since final limitation runs through Dec 31 of `assessmentYear + 5`, any date with
    `checkDate.year ≤ assessmentYear + 5` is timely and any date in `assessmentYear + 6` or later is barred. -/
def isPublicTaxClaimEnforceable
    (assessmentYear : Nat)
    (checkDate : Date)
    (priorSeizureOrPledge : Bool := false) : Bool :=
  priorSeizureOrPledge || checkDate.year ≤ (assessmentYear + 5 : Int)

/-! ## Formal Tobacco, Firearms & Tax Enforcement Theorems -/

/-- Tupakkalaki 53 & 74 §: Minors (< 18) cannot buy nicotine products; smoking on public beaches
    is banned in July (month 7) and allowed in November (month 11); smoking in a car with a
    14-year-old is banned. -/
theorem tobacco_rules_verified :
    mayPurchaseTobaccoOrNicotine 17 = false ∧
    mayPurchaseTobaccoOrNicotine 18 = true ∧
    isSmokingProhibited (.publicBeach 7) = true ∧
    isSmokingProhibited (.publicBeach 11) = false ∧
    isSmokingProhibited (.privateCarWithChild 14) = true := by
  decide

/-- Ampuma-aselaki 45 §: A 19-year-old can NEVER obtain a sport handgun permit (requires age ≥ 20),
    whereas a 20-year-old with 18 months club hobby + 12 months armed military service qualifies
    (`18 + 12/2 = 24` months)! -/
theorem handgun_age_20_and_military_credit (club mil : Nat) (suit : Bool) :
    meetsFirearmAgeAndHobbyRules .sportHandgun 19 club mil suit = false ∧
    meetsFirearmAgeAndHobbyRules .sportHandgun 20 18 12 true = true := by
  constructor
  · unfold meetsFirearmAgeAndHobbyRules
    cases suit <;> simp
  · decide

/-- VerotäytL 20 §: Any public tax assessed in `yr` is ALWAYS barred from enforcement on
    Jan 1 of `yr + 6` absent a prior seizure or pledge (5-year absolute ceiling!). -/
theorem tax_claim_strictly_expired_in_year_plus_6 (yr : Nat) :
    isPublicTaxClaimEnforceable yr { year := yr + 6, month := 1, day := 1 } false = false := by
  unfold isPublicTaxClaimEnforceable
  simp

end FinnishLaw.Public.TupakkaAseetJaVerotaytantoonpano
