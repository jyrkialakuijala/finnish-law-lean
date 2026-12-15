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

/-- Exact 2026 state progressive income tax in Euro cents for taxable earned income `inc`
    (expressed in Euro cents), per *Laki vuoden 2026 tuloveroasteikosta* (1140/2025) 1 §.
    Bracket thresholds in cents:
    - b1 = 2,200,000 (22,000 €), base = 278,080 (2,780.80 €)
    - b2 = 3,260,000 (32,600 €), base = 479,480 (4,794.80 €)
    - b3 = 4,010,000 (40,100 €), base = 706,355 (7,063.55 €)
    - b4 = 5,210,000 (52,100 €), base = 1,105,355 (11,053.55 €). -/
def stateEarnedIncomeTax2026Cents (inc : NatCents) : NatCents :=
  if inc ≤ 2200000 then
    (inc * 1264) / 10000
  else if inc ≤ 3260000 then
    278080 + ((inc - 2200000) * 1900) / 10000
  else if inc ≤ 4010000 then
    479480 + ((inc - 3260000) * 3025) / 10000
  else if inc ≤ 5210000 then
    706355 + ((inc - 4010000) * 3325) / 10000
  else
    1105355 + ((inc - 5210000) * 3750) / 10000

/-- Marginal state tax rate (in basis points) for taxable earned income in 2026 (1140/2025 1 §). -/
def marginalStateRate2026Bps (inc : NatCents) : BasisPoints :=
  if inc ≤ 2200000 then 1264
  else if inc ≤ 3260000 then 1900
  else if inc ≤ 4010000 then 3025
  else if inc ≤ 5210000 then 3325
  else 3750

/-! ## TVL 124 §: Capital Income Tax & Corporate Income Tax -/

/-- Capital income higher-rate threshold: 30,000 € = 3,000,000 cents (TVL 124 § 2 mom.). -/
def capitalThresholdCents : NatCents := 3000000

/-- Base capital tax at 30,000 €: `30,000 * 30% = 9,000.00 €` = 900,000 cents. -/
def capitalTaxAtThresholdCents : NatCents := 900000

/-- Exact capital income tax (*pääomatulovero*) in Euro cents (TVL 124 § 2 mom.):
    30% up to 30,000 €, 34% on the portion exceeding 30,000 €. -/
def capitalIncomeTaxCents (capInc : NatCents) : NatCents :=
  if capInc ≤ capitalThresholdCents then
    (capInc * 3000) / 10000
  else
    capitalTaxAtThresholdCents + ((capInc - capitalThresholdCents) * 3400) / 10000

/-- Statutory corporate income tax rate (*yhteisön tuloveroprosentti*, TVL 124 § 2 mom.):
    20.0% (2000 bps) through 2026; 18.0% (1800 bps) from 1.1.2027 pursuant to L 1099/2026. -/
def corporateTaxRateBps (taxYear : Nat) : BasisPoints :=
  if taxYear ≥ 2027 then 1800 else 2000

def corporateIncomeTaxCents (taxYear : Nat) (profitCents : NatCents) : NatCents :=
  applyBpsFloor profitCents (corporateTaxRateBps taxYear)

/-- Municipal earned-income tax (*kunnallisvero*) at municipality rate `municipalRateBps`
    (e.g., Helsinki 2026 = 530 bps = 5.3%). -/
def municipalTaxCents (taxableMunicipalIncomeCents : NatCents)
    (municipalRateBps : BasisPoints) : NatCents :=
  applyBpsFloor taxableMunicipalIncomeCents municipalRateBps

/-- Total direct income tax (2026 state progressive + municipal + capital income tax). -/
def totalIncomeTax2026Cents
    (taxableStateEarnedCents : NatCents)
    (taxableMunicipalEarnedCents : NatCents)
    (municipalRateBps : BasisPoints)
    (taxableCapitalCents : NatCents) : NatCents :=
  stateEarnedIncomeTax2026Cents taxableStateEarnedCents +
  municipalTaxCents taxableMunicipalEarnedCents municipalRateBps +
  capitalIncomeTaxCents taxableCapitalCents

/-! ## Formal Tax Law Theorems -/

/-- Exact cent-level continuity at ALL FOUR bracket boundaries of SDK 1140/2025 (2026 tax scale):
    each lower bracket's formula evaluated at the upper endpoint equals the exact statutory
    base tax of the next bracket! -/
theorem bracket_boundaries_exact_continuity_2026 :
    (2200000 * 1264) / 10000 = 278080 ∧
    278080 + ((3260000 - 2200000) * 1900) / 10000 = 479480 ∧
    479480 + ((4010000 - 3260000) * 3025) / 10000 = 706355 ∧
    706355 + ((5210000 - 4010000) * 3325) / 10000 = 1105355 := by
  decide

/-- Helper: for any rate `r ≤ 10000` and base `b`, incrementing `n` by 1 increases
    `b + (n * r) / 10000` by either 0 or 1. -/
private theorem bracket_step (b n r : Nat) (hr : r ≤ 10000) :
    b + (n * r) / 10000 ≤ b + ((n + 1) * r) / 10000 ∧
    b + ((n + 1) * r) / 10000 ≤ b + (n * r) / 10000 + 1 := by
  have h1 : n * r ≤ (n + 1) * r := Nat.mul_le_mul_right r (Nat.le_succ n)
  have h2 : (n + 1) * r ≤ n * r + 10000 := by
    rw [Nat.add_mul, Nat.one_mul]
    exact Nat.add_le_add_left hr (n * r)
  have hd1 : (n * r) / 10000 ≤ ((n + 1) * r) / 10000 := Nat.div_le_div_right h1
  have hd2 : ((n + 1) * r) / 10000 ≤ (n * r + 10000) / 10000 := Nat.div_le_div_right h2
  have hadd : (n * r + 10000) / 10000 = (n * r) / 10000 + 1 := by
    omega
  exact ⟨by omega, by omega⟩

/-- Single-cent increment property of SDK 1140/2025:
    Increasing taxable earned income by 1 cent increases state tax by either 0 or 1 cent
    (never decreases tax, and never takes more than 1 cent of the extra cent!). -/
theorem stateEarnedIncomeTax2026_step (x : Nat) :
    stateEarnedIncomeTax2026Cents x ≤ stateEarnedIncomeTax2026Cents (x + 1) ∧
    stateEarnedIncomeTax2026Cents (x + 1) ≤ stateEarnedIncomeTax2026Cents x + 1 := by
  unfold stateEarnedIncomeTax2026Cents
  by_cases h1 : x < 2200000
  · simp only [show x ≤ 2200000 by omega, show x + 1 ≤ 2200000 by omega, ↓reduceIte]
    simpa using bracket_step 0 x 1264 (by decide)
  · by_cases e1 : x = 2200000
    · subst e1; decide
    · by_cases h2 : x < 3260000
      · simp only [show ¬ (x ≤ 2200000) by omega, show ¬ (x + 1 ≤ 2200000) by omega,
                   show x ≤ 3260000 by omega, show x + 1 ≤ 3260000 by omega, ↓reduceIte]
        have hs : x + 1 - 2200000 = (x - 2200000) + 1 := by omega
        rw [hs]; exact bracket_step 278080 (x - 2200000) 1900 (by decide)
      · by_cases e2 : x = 3260000
        · subst e2; decide
        · by_cases h3 : x < 4010000
          · simp only [show ¬ (x ≤ 2200000) by omega, show ¬ (x + 1 ≤ 2200000) by omega,
                       show ¬ (x ≤ 3260000) by omega, show ¬ (x + 1 ≤ 3260000) by omega,
                       show x ≤ 4010000 by omega, show x + 1 ≤ 4010000 by omega, ↓reduceIte]
            have hs : x + 1 - 3260000 = (x - 3260000) + 1 := by omega
            rw [hs]; exact bracket_step 479480 (x - 3260000) 3025 (by decide)
          · by_cases e3 : x = 4010000
            · subst e3; decide
            · by_cases h4 : x < 5210000
              · simp only [show ¬ (x ≤ 2200000) by omega, show ¬ (x + 1 ≤ 2200000) by omega,
                           show ¬ (x ≤ 3260000) by omega, show ¬ (x + 1 ≤ 3260000) by omega,
                           show ¬ (x ≤ 4010000) by omega, show ¬ (x + 1 ≤ 4010000) by omega,
                           show x ≤ 5210000 by omega, show x + 1 ≤ 5210000 by omega, ↓reduceIte]
                have hs : x + 1 - 4010000 = (x - 4010000) + 1 := by omega
                rw [hs]; exact bracket_step 706355 (x - 4010000) 3325 (by decide)
              · by_cases e4 : x = 5210000
                · subst e4; decide
                · simp only [show ¬ (x ≤ 2200000) by omega, show ¬ (x + 1 ≤ 2200000) by omega,
                             show ¬ (x ≤ 3260000) by omega, show ¬ (x + 1 ≤ 3260000) by omega,
                             show ¬ (x ≤ 4010000) by omega, show ¬ (x + 1 ≤ 4010000) by omega,
                             show ¬ (x ≤ 5210000) by omega, show ¬ (x + 1 ≤ 5210000) by omega, ↓reduceIte]
                  have hs : x + 1 - 5210000 = (x - 5210000) + 1 := by omega
                  rw [hs]; exact bracket_step 1105355 (x - 5210000) 3750 (by decide)

/-- General helper: any `Nat → Nat` function with `f x ≤ f (x+1) ≤ f x + 1` is globally
    monotone and grows by at most `y - x`. -/
private theorem step_bounds_global (f : Nat → Nat)
    (hstep : ∀ n, f n ≤ f (n + 1) ∧ f (n + 1) ≤ f n + 1)
    {x y : Nat} (h : x ≤ y) :
    f x ≤ f y ∧ f y ≤ f x + (y - x) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le h
  clear h
  induction k with
  | zero => simp
  | succ k ih =>
    have hs := hstep (x + k)
    have h1 := ih.1
    have h2 := ih.2
    rw [← Nat.add_assoc]
    exact ⟨by omega, by omega⟩

/-- Global monotonicity of the 2026 Finnish state progressive earned-income tax (1140/2025):
    higher taxable earned income never produces lower state tax. -/
theorem stateEarnedIncomeTax2026_monotone {x y : NatCents} (h : x ≤ y) :
    stateEarnedIncomeTax2026Cents x ≤ stateEarnedIncomeTax2026Cents y :=
  (step_bounds_global stateEarnedIncomeTax2026Cents stateEarnedIncomeTax2026_step h).1

/-- State earned-income tax in 2026 never exceeds taxable income. -/
theorem stateEarnedIncomeTax2026_le_income (x : Nat) :
    stateEarnedIncomeTax2026Cents x ≤ x := by
  have h := (step_bounds_global stateEarnedIncomeTax2026Cents stateEarnedIncomeTax2026_step (Nat.zero_le x)).2
  have h0 : stateEarnedIncomeTax2026Cents 0 = 0 := by decide
  simpa [h0] using h

/-- **No Tax Cliff Theorem (SDK 1140/2025)**:
    Higher taxable earned income NEVER reduces after-state-tax income
    (`x ≤ y → x - tax(x) ≤ y - tax(y)`). -/
theorem stateEarnedIncomeTax2026_no_tax_cliff {x y : Nat} (h : x ≤ y) :
    x - stateEarnedIncomeTax2026Cents x ≤ y - stateEarnedIncomeTax2026Cents y := by
  have hb := (step_bounds_global stateEarnedIncomeTax2026Cents stateEarnedIncomeTax2026_step h).2
  have hle := stateEarnedIncomeTax2026_le_income x
  have hley := stateEarnedIncomeTax2026_le_income y
  omega

/-- Exact continuity of TVL 124 § capital income tax at the 30,000 € boundary. -/
theorem capital_tax_boundary_exact :
    capitalIncomeTaxCents 3000000 = 900000 ∧
    (3000000 * 3000) / 10000 = capitalTaxAtThresholdCents := by
  decide

/-- Single-cent increment property of TVL 124 § capital income tax. -/
theorem capitalIncomeTax_step (x : Nat) :
    capitalIncomeTaxCents x ≤ capitalIncomeTaxCents (x + 1) ∧
    capitalIncomeTaxCents (x + 1) ≤ capitalIncomeTaxCents x + 1 := by
  unfold capitalIncomeTaxCents capitalThresholdCents capitalTaxAtThresholdCents
  by_cases h1 : x < 3000000
  · simp only [show x ≤ 3000000 by omega, show x + 1 ≤ 3000000 by omega, ↓reduceIte]
    simpa using bracket_step 0 x 3000 (by decide)
  · by_cases e1 : x = 3000000
    · subst e1; decide
    · simp only [show ¬ (x ≤ 3000000) by omega, show ¬ (x + 1 ≤ 3000000) by omega, ↓reduceIte]
      have hs : x + 1 - 3000000 = (x - 3000000) + 1 := by omega
      rw [hs]; exact bracket_step 900000 (x - 3000000) 3400 (by decide)

/-- Global monotonicity and no-cliff property of TVL 124 § capital income tax. -/
theorem capitalIncomeTax_monotone_and_no_cliff {x y : Nat} (h : x ≤ y) :
    capitalIncomeTaxCents x ≤ capitalIncomeTaxCents y ∧
    x - capitalIncomeTaxCents x ≤ y - capitalIncomeTaxCents y := by
  have hb := step_bounds_global capitalIncomeTaxCents capitalIncomeTax_step h
  have h0 : capitalIncomeTaxCents 0 = 0 := by decide
  have hlex := (step_bounds_global capitalIncomeTaxCents capitalIncomeTax_step (Nat.zero_le x)).2
  have hley := (step_bounds_global capitalIncomeTaxCents capitalIncomeTax_step (Nat.zero_le y)).2
  rw [h0] at hlex hley
  exact ⟨hb.1, by omega⟩

/-- TVL 124 § 2 mom. (L 1099/2026): The 2027 corporate tax reform strictly lowers corporate
    tax rate by 2 percentage points (from 20% in 2026 to 18% in 2027). -/
theorem corporate_tax_2027_reduction (profit : NatCents) :
    corporateIncomeTaxCents 2027 profit ≤ corporateIncomeTaxCents 2026 profit := by
  unfold corporateIncomeTaxCents corporateTaxRateBps
  exact applyBpsFloor_mono_rate profit (by decide)

end FinnishLaw.Tax.Tuloverolaki
