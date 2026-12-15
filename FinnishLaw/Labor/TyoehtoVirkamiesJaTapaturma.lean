import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Collective Bargaining, Civil Servants, Workers' Comp, Young Workers & Workplace Privacy (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2024–2026!)
1. Työehtosopimuslaki (436/1946, TESL): `1946/436/fin@20240950`
   - 7 §: Breach compensatory fine (*hyvityssakko*) up to 23,500 € (employer) / 230 € (employee)
   - 9 § (2024/2026 industrial peace reform!): Unlawful industrial action fine = **10,000 € to 150,000 €**!
2. Valtion virkamieslaki (750/1994): `1994/750/fin@20260906`
   - 8 §: Min age 18 (or 15 if compulsory schooling completed); 30 § max agreed notice **6 months**!
3. Työtapaturma- ja ammattitautilaki (459/2015, TyTAL): `2015/459/fin@20260461`
   - 3 §: Mandatory employer insurance triggered when annual wages paid/agreed exceed **1,200 €**!
4. Laki nuorista työntekijöistä (998/1993): `1993/998/fin@20260961`
   - 2 §: Regular work min age **15** (completed basic education), light work allowed from age **14**.
5. Laki yksityisyyden suojasta työelämässä (759/2004): `2004/759/fin@20250945`
   - 3 §: Strict necessity requirement (*tarpeellisuusvaatimus*) — **CANNOT be waived by employee consent**!
-/

namespace FinnishLaw.Labor.TyoehtoVirkamiesJaTapaturma

open FinnishLaw.Core

/-! ## 1. Työehtosopimuslaki (436/1946, 7 & 9 § — 2024/2026 Industrial Peace Reform) -/

/-- TESL 9 § 2 mom.: Whether a compensatory fine (*hyvityssakko*) for breaching the industrial
    peace obligation lies within the statutory 10,000 € .. 150,000 € range. -/
def isWithinIndustrialPeaceFineBounds (fineEuros : Nat) : Bool :=
  10000 ≤ fineEuros && fineEuros ≤ 150000

/-! ## 2. Työtapaturma- ja ammattitautilaki (459/2015, 3 §) -/

/-- TyTAL 3 § 2 mom.: Private employer must purchase statutory workers' compensation insurance
    whenever total calendar-year wages paid/agreed exceed 1,200 € (the State is self-insured). -/
def requiresWorkersCompInsurance (isStateEmployer : Bool) (annualWagesCents : NatCents) : Bool :=
  !isStateEmployer && annualWagesCents > euros 1200

/-! ## 3. Laki nuorista työntekijöistä (998/1993, 2 §) & Valtion virkamieslaki (750/1994, 8 & 30 §) -/

/-- Laki nuorista työntekijöistä 2 §: Whether a young person may be employed (regular work:
    age ≥ 15 and basic education completed; light non-harmful work: age ≥ 14). -/
def mayEmployYoungWorker
    (ageYears : Nat)
    (completedBasicEducation : Bool)
    (isLightNonHarmfulWork : Bool) : Bool :=
  (ageYears ≥ 15 && completedBasicEducation) || (ageYears ≥ 14 && isLightNonHarmfulWork)

/-- Valtion virkamieslaki 30 § 1 mom.: Agreed notice period capped at 6 months. -/
def capCivilServantNoticeMonths (agreedMonths : Nat) : Nat :=
  min agreedMonths 6

/-! ## 4. Laki yksityisyyden suojasta työelämässä (759/2004, 3 §) -/

/-- Työelämän tietosuojalaki 3 §: Employer may process personal data ONLY if directly necessary
    for the employment relationship — employee consent NEVER overrides lack of necessity! -/
def isWorkplaceDataProcessingLawful
    (directlyNecessaryForEmployment : Bool)
    (_employeeConsented : Bool) : Bool :=
  directlyNecessaryForEmployment

/-! ## Formal Labor, Civil Service & Workplace Privacy Theorems -/

/-- Työelämän tietosuojalaki 3 § 2 mom.: Employee consent CANNOT make unnecessary personal data
    processing lawful in Finnish employment law! -/
theorem employee_consent_cannot_waive_necessity (consent : Bool) :
    isWorkplaceDataProcessingLawful false consent = false := by
  rfl

/-- TyTAL 3 §: Paying ≤ 1,200 €/yr exempts a private employer from mandatory workers' comp insurance;
    paying > 1,200 €/yr triggers mandatory insurance. -/
theorem workers_comp_1200_threshold :
    requiresWorkersCompInsurance false (euros 1200) = false ∧
    requiresWorkersCompInsurance false (euros 1201) = true ∧
    requiresWorkersCompInsurance true (euros 500000) = false := by
  decide

/-- Nuorten työntekijäin laki 2 §: Any child under 14 cannot be hired under general or light-work rules. -/
theorem under_14_cannot_be_employed (age : Nat) (edu light : Bool) (h : age < 14) :
    mayEmployYoungWorker age edu light = false := by
  unfold mayEmployYoungWorker
  have h1 : ¬ (age ≥ 15) := by omega
  have h2 : ¬ (age ≥ 14) := by omega
  simp [h1, h2]

/-- Valtion virkamieslaki 30 §: Agreed civil-servant notice NEVER exceeds 6 months. -/
theorem civil_servant_notice_le_6 (m : Nat) :
    capCivilServantNoticeMonths m ≤ 6 :=
  Nat.min_le_right m 6

end FinnishLaw.Labor.TyoehtoVirkamiesJaTapaturma
