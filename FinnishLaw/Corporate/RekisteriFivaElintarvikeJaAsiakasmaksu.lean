import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Trade Register, Business Names, Financial Supervision, Food Act & Healthcare Client Fees (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2019–2026!)
1. Kaupparekisterilaki (564/2023): `2023/564/fin@20261112`
   - 25 §: Late filing of financial statements (> 8 months from FY end) incurs a statutory PRH fee:
     - ≤ 2 mo late: **150 €** | 2–4 mo late: **300 €** | > 4 mo late: **600 €**
     - **Doubled** (`× 2`) for public limited companies (Oyj) and European companies (SE)!
2. Toiminimilaki (128/1979): `1979/128/fin@20190546`
   - 19 §: Business name registration may be revoked after **5 years** continuous non-use without valid reason!
3. Laki Finanssivalvonnasta (878/2008): `2008/878/fin@20260935`
   - 41 a §: FIN-FSA penalty payment (*seuraamusmaksu*) may be up to **2× the profit gained** when determinable!
4. Elintarvikelaki (297/2021): `2021/297/fin@20250628`
   - 10 §: Food business registration must be filed at least **4 weeks (28 days)** before starting operations!
5. Asiakasmaksulaki (734/1992): `1992/734/fin@20260704`
   - 5 §: Outpatient primary healthcare & dental care are **FREE** for minors (< 18)!
   - 6 a §: Statutory annual payment ceiling (*maksukatto*): covered services become free once annual cap is reached!
-/

namespace FinnishLaw.Corporate.RekisteriFivaElintarvikeJaAsiakasmaksu

open FinnishLaw.Core

/-! ## 1. Kaupparekisterilaki (564/2023, 25 §) — Late Financial Statements Fee -/

/-- Kaupparekisterilaki 25 §: Statutory late-filing fee in Euros when financial statements are
    filed `monthsAfter8MonthDeadline` months late (0 = on time; doubled for Oyj/SE!). -/
def tradeRegisterLateFilingFeeEuros
    (monthsLate : Nat)
    (isPublicCompanyOyjOrSE : Bool := false) : Nat :=
  let base :=
    if monthsLate == 0 then 0
    else if monthsLate ≤ 2 then 150
    else if monthsLate ≤ 4 then 300
    else 600
  if isPublicCompanyOyjOrSE then 2 * base else base

/-! ## 2. Toiminimilaki (128/1979, 19 §) & Finanssivalvontalaki (878/2008, 41 a §) -/

/-- Toiminimilaki 19 § 2 mom. 3 k.: Business name vulnerable to revocation after ≥ 5 yrs non-use
    absent an acceptable excuse. -/
def isBusinessNameRevocableForNonUse (continuousNonUseYears : Nat) (hasAcceptableReason : Bool) : Bool :=
  continuousNonUseYears ≥ 5 && !hasAcceptableReason

/-- Finanssivalvontalaki 41 a § 1 mom.: Maximum profit-based administrative penalty = `2 × gainedProfit`. -/
def maxFivaProfitBasedPenaltyCents (determinableProfitCents : NatCents) : NatCents :=
  2 * determinableProfitCents

/-! ## 3. Elintarvikelaki (297/2021, 10 §) & Asiakasmaksulaki (734/1992, 5 & 6 a §) -/

/-- Elintarvikelaki 10 §: Food business registration is timely iff submitted ≥ 28 days (4 weeks) before launch. -/
def isFoodBusinessRegistrationTimely (daysBeforeLaunch : Nat) : Bool :=
  daysBeforeLaunch ≥ 28

/-- Asiakasmaksulaki 5 & 6 a §: Effective outpatient client fee payable (in Euro cents), given
    patient age, accrued annual covered fees, statutory annual ceiling `annualCapCents`, and base fee.
    Minors (< 18) pay 0; once `accruedCents ≥ annualCapCents`, covered visits are 0; otherwise capped at remaining headroom! -/
def effectiveHealthcareClientFeeCents
    (patientAge : Nat)
    (accruedYearCents annualCapCents visitFeeCents : NatCents) : NatCents :=
  if patientAge < 18 then 0
  else min visitFeeCents (annualCapCents - accruedYearCents)

/-! ## Formal Trade Register, Business Names, FIN-FSA, Food & Client-Fee Theorems -/

/-- Kaupparekisterilaki 25 §: Public companies (Oyj/SE) ALWAYS pay exactly double the private Oy fee,
    and on-time filing incurs 0 €! -/
theorem trade_register_oyj_double_fee (m : Nat) :
    tradeRegisterLateFilingFeeEuros m true = 2 * tradeRegisterLateFilingFeeEuros m false ∧
    tradeRegisterLateFilingFeeEuros 0 true = 0 := by
  unfold tradeRegisterLateFilingFeeEuros
  simp

/-- Asiakasmaksulaki 5 & 6 a §: Minors (< 18) ALWAYS pay 0 € for covered outpatient care, and
    adults' total annual covered payments NEVER exceed the statutory payment ceiling (*maksukatto*)! -/
theorem healthcare_fees_minor_free_and_capped
    (age accrued cap fee : Nat) :
    (age < 18 → effectiveHealthcareClientFeeCents age accrued cap fee = 0) ∧
    (accrued ≤ cap → accrued + effectiveHealthcareClientFeeCents age accrued cap fee ≤ cap) := by
  constructor
  · intro h
    unfold effectiveHealthcareClientFeeCents
    dsimp only [NatCents]
    simp [h]
  · intro hle
    unfold effectiveHealthcareClientFeeCents
    dsimp only [NatCents]
    split <;> omega

/-- Elintarvikelaki 10 § & Toiminimilaki 19 §: Food registration 28+ days ahead is timely;
    business name unused for 5+ years without valid reason is revocable. -/
theorem food_registration_and_business_name_verified :
    isFoodBusinessRegistrationTimely 27 = false ∧
    isFoodBusinessRegistrationTimely 28 = true ∧
    isBusinessNameRevocableForNonUse 5 false = true ∧
    isBusinessNameRevocableForNonUse 5 true = false := by
  decide

end FinnishLaw.Corporate.RekisteriFivaElintarvikeJaAsiakasmaksu
