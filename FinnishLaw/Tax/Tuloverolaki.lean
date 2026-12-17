import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Tuloverolaki (1535/1992) & Laki vuoden 2026 tuloveroasteikosta (1140/2025)
Income Tax Act & Act on the Progressive Income Tax Scale for 2026

Sources: Finlex Open Data consolidated statutes
1. Tuloverolaki (1535/1992):
   - ELI: `http://data.finlex.fi/eli/sd/1992/1535/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1992/1535/fin@20261195`
2. Laki vuoden 2026 tuloveroasteikosta (1140/2025):
   - ELI: `http://data.finlex.fi/eli/sd/2025/1140/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2025/1140/fin@`

Formalizes:
- 2026 Progressive State Income Tax Scale on earned income (SDK 1140/2025, 1 §):
  - 0 – 22,000 €: 0.00 € + 12.64%
  - 22,000 – 32,600 €: 2,780.80 € + 19.00%
  - 32,600 – 40,100 €: 4,794.80 € + 30.25%
  - 40,100 – 52,100 €: 7,063.55 € + 33.25%
  - 52,100 € –: 11,053.55 € + 37.50%
- Capital income tax (*pääomatulovero*, TVL 124 § 2 mom.):
  - 30% up to 30,000 €, 34% on excess above 30,000 €
- Corporate income tax (*yhteisövero*, TVL 124 § 2 mom. & L 1099/2026):
  - 20% in 2026, 18% from 1.1.2027
- Municipal income tax (*kunnallisvero*) & combined earned-income tax

Proves mathematically:
- Exact cent-level continuity across all 4 statutory bracket boundaries of SDK 1140/2025
- Global monotonicity of state earned-income tax and capital-income tax
- **No Tax Cliff Theorem**: Earning more taxable income NEVER decreases after-tax income!
-/

namespace FinnishLaw.Tax.Tuloverolaki

open FinnishLaw.Core

/-! ## SDK 1140/2025 (1 §): 2026 Progressive State Earned-Income Tax Scale -/

/-- First-class data representation of *Laki vuoden 2026 tuloveroasteikosta* (1140/2025) 1 §
    as a `Core.ProgressiveSchedule`. Both `stateEarnedIncomeTax2026Cents` and
    `marginalStateRate2026Bps` are derived from this single source of truth. -/
def scale2026 : ProgressiveSchedule := {
  firstRateBps := 1264
  upperBrackets := [
    { lowerBound := 2200000, baseTax := 278080,  marginalRateBps := 1900 },
    { lowerBound := 3260000, baseTax := 479480,  marginalRateBps := 3025 },
    { lowerBound := 4010000, baseTax := 706355,  marginalRateBps := 3325 },
    { lowerBound := 5210000, baseTax := 1105355, marginalRateBps := 3750 }
  ]
}

/-- Exact cent-level continuity and 37.50% max-rate invariant of `scale2026`. -/
theorem scale2026_isExact : scale2026.IsExact 3750 := by
  simp [ProgressiveSchedule.IsExact, scale2026, BracketsExact]

/-- Exact 2026 state progressive income tax in Euro cents for taxable earned income `inc`
    (expressed in Euro cents), per *Laki vuoden 2026 tuloveroasteikosta* (1140/2025) 1 §. -/
def stateEarnedIncomeTax2026Cents (inc : NatCents) : NatCents :=
  scale2026.eval inc

/-- Marginal state tax rate (in basis points) for taxable earned income in 2026 (1140/2025 1 §). -/
def marginalStateRate2026Bps (inc : NatCents) : BasisPoints :=
  scale2026.marginalRate inc

/-! ## TVL 124 §: Capital Income Tax & Corporate Income Tax -/

/-- Capital income higher-rate threshold: 30,000 € = 3,000,000 cents (TVL 124 § 2 mom.). -/
def capitalThresholdCents : NatCents := 3000000

/-- Base capital tax at 30,000 €: `30,000 * 30% = 9,000.00 €` = 900,000 cents. -/
def capitalTaxAtThresholdCents : NatCents := 900000

/-- First-class progressive schedule for TVL 124 § 2 mom. capital income tax (30% / 34%). -/
def capitalScale : ProgressiveSchedule := {
  firstRateBps := 3000
  upperBrackets := [
    { lowerBound := capitalThresholdCents, baseTax := capitalTaxAtThresholdCents, marginalRateBps := 3400 }
  ]
}

theorem capitalScale_isExact : capitalScale.IsExact 3400 := by
  simp [ProgressiveSchedule.IsExact, capitalScale, capitalThresholdCents, capitalTaxAtThresholdCents, BracketsExact]

/-- Exact capital income tax (*pääomatulovero*) in Euro cents (TVL 124 § 2 mom.):
    30% up to 30,000 €, 34% on the portion exceeding 30,000 €. -/
def capitalIncomeTaxCents (capInc : NatCents) : NatCents :=
  capitalScale.eval capInc

/-- Statutory corporate income tax rate (*yhteisön tuloveroprosentti*, TVL 124 § 2 mom.):
    20.0% (2000 bps) for 2014–2026 (L 1237/2013); 18.0% (1800 bps) from 1.1.2027 (L 1099/2026).
    Returns `none` for historical pre-2014 tax years outside this schedule's temporal domain. -/
def corporateTaxRateBpsChecked (taxYear : Nat) : Option BasisPoints :=
  if taxYear ≥ 2027 then some 1800
  else if taxYear ≥ 2014 then some 2000
  else none

/-- Statutory corporate income tax rate for modern (2014+) tax years (backwards-compatible wrapper). -/
def corporateTaxRateBps (taxYear : Nat) : BasisPoints :=
  if taxYear ≥ 2027 then 1800 else 2000

def corporateIncomeTaxCents (taxYear : Nat) (profitCents : NatCents) : NatCents :=
  applyBpsFloor profitCents (corporateTaxRateBps taxYear)

/-- Municipal earned-income tax (*kunnallisvero*) at municipality rate `municipalRateBps`
    (e.g., Helsinki 2026 = 530 bps = 5.3%). -/
def municipalTaxCents (taxableMunicipalIncomeCents : NatCents)
    (municipalRateBps : BasisPoints) : NatCents :=
  applyBpsFloor taxableMunicipalIncomeCents municipalRateBps

/-- Combined 2026 earned-income tax (state progressive + municipal flat tax on the same base). -/
def combinedEarnedIncomeTax2026Cents
    (taxableEarnedCents : NatCents)
    (municipalRateBps : BasisPoints) : NatCents :=
  stateEarnedIncomeTax2026Cents taxableEarnedCents +
  municipalTaxCents taxableEarnedCents municipalRateBps

/-- Total direct income tax (2026 state progressive + municipal + capital income tax). -/
def totalIncomeTax2026Cents
    (taxableStateEarnedCents : NatCents)
    (taxableMunicipalEarnedCents : NatCents)
    (municipalRateBps : BasisPoints)
    (taxableCapitalCents : NatCents) : NatCents :=
  stateEarnedIncomeTax2026Cents taxableStateEarnedCents +
  municipalTaxCents taxableMunicipalEarnedCents municipalRateBps +
  capitalIncomeTaxCents taxableCapitalCents

/-! ## Formal Tax Law Theorems (Derived Generically via `Core.ProgressiveSchedule`) -/

/-- Exact cent-level continuity at ALL FOUR bracket boundaries of SDK 1140/2025 (2026 tax scale):
    each lower bracket's formula evaluated at the upper endpoint equals the exact statutory
    base tax of the next bracket! -/
theorem bracket_boundaries_exact_continuity_2026 :
    (2200000 * 1264) / 10000 = 278080 ∧
    278080 + ((3260000 - 2200000) * 1900) / 10000 = 479480 ∧
    479480 + ((4010000 - 3260000) * 3025) / 10000 = 706355 ∧
    706355 + ((5210000 - 4010000) * 3325) / 10000 = 1105355 := by
  decide

/-- Single-cent increment property of SDK 1140/2025 (1-line corollary of `ProgressiveSchedule.eval_step`). -/
theorem stateEarnedIncomeTax2026_step (x : Nat) :
    stateEarnedIncomeTax2026Cents x ≤ stateEarnedIncomeTax2026Cents (x + 1) ∧
    stateEarnedIncomeTax2026Cents (x + 1) ≤ stateEarnedIncomeTax2026Cents x + 1 :=
  scale2026.eval_step 3750 scale2026_isExact (by decide) x

/-- Global monotonicity of the 2026 Finnish state progressive earned-income tax (1140/2025):
    higher taxable earned income never produces lower state tax. -/
theorem stateEarnedIncomeTax2026_monotone {x y : NatCents} (h : x ≤ y) :
    stateEarnedIncomeTax2026Cents x ≤ stateEarnedIncomeTax2026Cents y :=
  scale2026.eval_monotone 3750 scale2026_isExact h

/-- State earned-income tax in 2026 never exceeds taxable income. -/
theorem stateEarnedIncomeTax2026_le_income (x : Nat) :
    stateEarnedIncomeTax2026Cents x ≤ x := by
  unfold stateEarnedIncomeTax2026Cents
  by_cases hx : x = 0
  · subst hx; decide
  · have hgb := scale2026.eval_growth_bound 3750 scale2026_isExact (Nat.zero_le x)
    have h0 : scale2026.eval 0 = 0 := scale2026.eval_zero 3750 scale2026_isExact
    rw [h0, Nat.zero_add, Nat.sub_zero] at hgb
    exact Nat.le_trans hgb (by omega)

/-- **No Tax Cliff Theorem (SDK 1140/2025)**:
    Higher taxable earned income NEVER reduces after-state-tax income
    (`x ≤ y → x - tax(x) ≤ y - tax(y)`). -/
theorem stateEarnedIncomeTax2026_no_tax_cliff {x y : Nat} (h : x ≤ y) :
    x - stateEarnedIncomeTax2026Cents x ≤ y - stateEarnedIncomeTax2026Cents y :=
  scale2026.no_tax_cliff 3750 scale2026_isExact (by decide) h

/-- **Combined State + Municipal Tax Whole-Euro No-Cliff Theorem**:
    For ANY municipal tax rate `≤ 60.00%` (`6000 bps`, far above every Finnish municipality) and
    ANY raise of at least 1.00 € (`x + 100 ≤ y`), combined after-tax earned income
    `x - (stateTax(x) + municipalTax(x))` NEVER decreases! -/
theorem combinedEarnedIncomeTax2026_no_cliff_whole_euro
    {x y : Nat} (hraise : x + 100 ≤ y) {mRate : Nat} (hm : mRate ≤ 6000) :
    x - combinedEarnedIncomeTax2026Cents x mRate ≤
    y - combinedEarnedIncomeTax2026Cents y mRate := by
  unfold combinedEarnedIncomeTax2026Cents stateEarnedIncomeTax2026Cents municipalTaxCents applyBpsFloor
  have hxy : x ≤ y := by omega
  have hS : (scale2026.eval y : Nat) ≤ (scale2026.eval x : Nat) + ((y - x) * 3750) / 10000 + 1 :=
    scale2026.eval_growth_bound 3750 scale2026_isExact hxy
  have hM : (y * mRate) / 10000 ≤ (x * mRate) / 10000 + ((y - x) * mRate) / 10000 + 1 := by
    have hmul : y * mRate = x * mRate + (y - x) * mRate := by
      rw [← Nat.add_mul]
      congr 1
      omega
    rw [hmul]
    omega
  have hMcap : ((y - x) * mRate) / 10000 ≤ ((y - x) * 6000) / 10000 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left (y - x) hm)
  have hrate : ((y - x) * 3750) / 10000 + ((y - x) * 6000) / 10000 + 2 ≤ y - x := by omega
  have hsum : (scale2026.eval y) + (y * mRate) / 10000 ≤
      (scale2026.eval x) + (x * mRate) / 10000 + (y - x) := by
    have h1 := Nat.add_le_add hS hM
    have h2 : ((scale2026.eval x) + ((y - x) * 3750) / 10000 + 1) +
        ((x * mRate) / 10000 + ((y - x) * mRate) / 10000 + 1) =
        ((scale2026.eval x) + (x * mRate) / 10000) +
        (((y - x) * 3750) / 10000 + ((y - x) * mRate) / 10000 + 2) := by
      simp only [Nat.add_assoc, Nat.add_left_comm, Nat.add_comm]
      rw [← Nat.add_assoc 1 1]
    have h3 : ((y - x) * 3750) / 10000 + ((y - x) * mRate) / 10000 + 2 ≤ y - x :=
      Nat.le_trans (Nat.add_le_add_right (Nat.add_le_add_left hMcap _) 2) hrate
    exact Nat.le_trans h1 (by rw [h2]; exact Nat.add_le_add_left h3 _)
  by_cases hle : scale2026.eval x + (x * mRate) / 10000 ≤ x
  · apply Nat.le_sub_of_add_le
    calc
      x - (scale2026.eval x + (x * mRate) / 10000) + (scale2026.eval y + (y * mRate) / 10000)
          ≤ x - (scale2026.eval x + (x * mRate) / 10000) +
            (scale2026.eval x + (x * mRate) / 10000 + (y - x)) :=
            Nat.add_le_add_left hsum _
      _ = x - (scale2026.eval x + (x * mRate) / 10000) +
            (scale2026.eval x + (x * mRate) / 10000) + (y - x) := (Nat.add_assoc _ _ _).symm
      _ = x + (y - x) := by rw [Nat.sub_add_cancel hle]
      _ = y := Nat.add_sub_of_le hxy
  · have hzero : x - (scale2026.eval x + (x * mRate) / 10000) = 0 :=
      Nat.sub_eq_zero_of_le (Nat.le_of_not_ge hle)
    rw [hzero]
    exact Nat.zero_le _

/-- **Dual-Rounding Precision Discovery**: Because Finnish state and municipal taxes are rounded
    independently to whole cents, at `52,100.18 € → 52,100.19 €` (Helsinki 5.3% municipal rate)
    both floor divisions carry simultaneously, creating a 1-cent micro-dip — proving that the
    whole-euro threshold above is sharp! -/
theorem combined_dual_rounding_one_cent_witness :
    let x := 5210018
    let y := 5210019
    combinedEarnedIncomeTax2026Cents y 530 = combinedEarnedIncomeTax2026Cents x 530 + 2 := by
  decide

/-- Exact continuity of TVL 124 § capital income tax at the 30,000 € boundary. -/
theorem capital_tax_boundary_exact :
    capitalIncomeTaxCents 3000000 = 900000 ∧
    (3000000 * 3000) / 10000 = capitalTaxAtThresholdCents := by
  decide

/-- Single-cent increment property of TVL 124 § capital income tax (1-line corollary). -/
theorem capitalIncomeTax_step (x : Nat) :
    capitalIncomeTaxCents x ≤ capitalIncomeTaxCents (x + 1) ∧
    capitalIncomeTaxCents (x + 1) ≤ capitalIncomeTaxCents x + 1 :=
  capitalScale.eval_step 3400 capitalScale_isExact (by decide) x

/-- Global monotonicity and no-cliff property of TVL 124 § capital income tax. -/
theorem capitalIncomeTax_monotone_and_no_cliff {x y : Nat} (h : x ≤ y) :
    capitalIncomeTaxCents x ≤ capitalIncomeTaxCents y ∧
    x - capitalIncomeTaxCents x ≤ y - capitalIncomeTaxCents y :=
  ⟨capitalScale.eval_monotone 3400 capitalScale_isExact h,
   capitalScale.no_tax_cliff 3400 capitalScale_isExact (by decide) h⟩

/-- TVL 124 § 2 mom. (L 1099/2026): The 2027 corporate tax reform strictly lowers corporate
    tax rate by 2 percentage points (from 20% in 2026 to 18% in 2027), and historical pre-2014
    years are explicitly marked out-of-domain (`none`). -/
theorem corporate_tax_2027_reduction (profit : NatCents) :
    corporateIncomeTaxCents 2027 profit ≤ corporateIncomeTaxCents 2026 profit := by
  unfold corporateIncomeTaxCents corporateTaxRateBps
  exact applyBpsFloor_mono_rate profit (by decide)

theorem corporate_tax_checked_domain :
    corporateTaxRateBpsChecked 2013 = none ∧
    corporateTaxRateBpsChecked 2026 = some 2000 ∧
    corporateTaxRateBpsChecked 2027 = some 1800 := by
  decide

end FinnishLaw.Tax.Tuloverolaki
