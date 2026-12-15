import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Perintö- ja lahjaverolaki (378/1940) & Varainsiirtoverolaki (931/1996)
Inheritance & Gift Tax Act (2026 Reform Scales) & Transfer Tax Act (2026)

Sources: Finlex Open Data consolidated statutes (2026!)
1. Perintö- ja lahjaverolaki (378/1940, PerVL):
   - ELI: `http://data.finlex.fi/eli/sd/1940/378/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1940/378/fin@20261003`
   - Incorporates Finland's 2026 reform raising tax-free thresholds to **30,000 €**
     (inheritance, 14 §) and **7,500 €** (gift, 19 a §)!
2. Varainsiirtoverolaki (931/1996, VSVL):
   - ELI: `http://data.finlex.fi/eli/sd/1996/931/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1996/931/fin@20261010`
   - Exact rates: **3.0%** real estate (6 §), **1.5%** housing-company shares & securities (20 §).
-/

namespace FinnishLaw.Tax.PerintoJaVarainsiirtovero

open FinnishLaw.Core

/-! ## Part I: Perintö- ja lahjaverolaki (378/1940, 2026 Scales) -/

/-- Tax class under PerVL 11 §:
    - `classI`: spouse, direct descendants/ascendants (parents, children, grandchildren)
    - `classII`: siblings, other relatives, unrelated persons. -/
inductive InheritanceTaxClass where
  | classI
  | classII
  deriving DecidableEq, Repr, BEq

/-- Exact 2026 Finnish Inheritance Tax in whole Euros for taxable share `shareEuros`
    (PerVL 14 §, 2026 consolidated: tax-free < 30,000 €). -/
def inheritanceTax2026Euros (cls : InheritanceTaxClass) (shareEuros : Nat) : Nat :=
  if shareEuros < 30000 then
    0
  else
    match cls with
    | .classI =>
      if shareEuros < 40000 then 100 + ((shareEuros - 30000) * 7) / 100
      else if shareEuros < 60000 then 800 + ((shareEuros - 40000) * 10) / 100
      else if shareEuros < 200000 then 2800 + ((shareEuros - 60000) * 13) / 100
      else if shareEuros < 1000000 then 21000 + ((shareEuros - 200000) * 16) / 100
      else 149000 + ((shareEuros - 1000000) * 19) / 100
    | .classII =>
      if shareEuros < 40000 then 100 + ((shareEuros - 30000) * 19) / 100
      else if shareEuros < 60000 then 2000 + ((shareEuros - 40000) * 25) / 100
      else if shareEuros < 200000 then 7000 + ((shareEuros - 60000) * 29) / 100
      else if shareEuros < 1000000 then 47600 + ((shareEuros - 200000) * 31) / 100
      else 295600 + ((shareEuros - 1000000) * 33) / 100

/-- Exact 2026 Finnish Gift Tax in whole Euros for taxable gift `giftEuros`
    (PerVL 19 a §, 2026 consolidated: tax-free < 7,500 € within 3 years). -/
def giftTax2026Euros (cls : InheritanceTaxClass) (giftEuros : Nat) : Nat :=
  if giftEuros < 7500 then
    0
  else
    match cls with
    | .classI =>
      if giftEuros < 25000 then 100 + ((giftEuros - 7500) * 8) / 100
      else if giftEuros < 55000 then 1500 + ((giftEuros - 25000) * 10) / 100
      else if giftEuros < 200000 then 4500 + ((giftEuros - 55000) * 12) / 100
      else if giftEuros < 1000000 then 21900 + ((giftEuros - 200000) * 15) / 100
      else 141900 + ((giftEuros - 1000000) * 17) / 100
    | .classII =>
      if giftEuros < 25000 then 100 + ((giftEuros - 7500) * 19) / 100
      else if giftEuros < 55000 then 3425 + ((giftEuros - 25000) * 25) / 100
      else if giftEuros < 200000 then 10925 + ((giftEuros - 55000) * 29) / 100
      else if giftEuros < 1000000 then 52975 + ((giftEuros - 200000) * 31) / 100
      else 300975 + ((giftEuros - 1000000) * 33) / 100

/-! ## Part II: Varainsiirtoverolaki (931/1996) — Transfer Tax -/

/-- Category of taxable asset transfer under VSVL 6 § & 20 §. -/
inductive TransferAssetKind where
  | realEstate           -- Kiinteistö (6 §): 3.0% (300 bps)
  | housingCompanyShares -- Asunto-osakeyhtiön osakkeet (20 §): 1.5% (150 bps) on debt-free price!
  | otherSecurities      -- Muut arvopaperit (20 §): 1.5% (150 bps)
  deriving DecidableEq, Repr, BEq

def transferTaxRateBps : TransferAssetKind → BasisPoints
  | .realEstate           => 300 -- 3.0%
  | .housingCompanyShares => 150 -- 1.5%
  | .otherSecurities      => 150 -- 1.5%

/-- Compute Transfer Tax in Euro cents (VSVL 6 §, 20 §, & 27 § 10 € de minimis exemption):
    note that for housing-company shares, the tax base includes the share of company loan
    (*yhtiölainaosuus*, 20 § 3 mom.), i.e. the debt-free purchase price (*velaton hinta*)! -/
def transferTaxCents
    (kind : TransferAssetKind)
    (purchasePriceCents : NatCents)
    (companyLoanShareCents : NatCents := 0)
    (exemptStockExchangeTrade : Bool := false) : NatCents :=
  if exemptStockExchangeTrade then
    0
  else
    let taxBase :=
      match kind with
      | .housingCompanyShares => purchasePriceCents + companyLoanShareCents
      | _                     => purchasePriceCents
    let raw := applyBpsFloor taxBase (transferTaxRateBps kind)
    if raw < euros 10 then 0 else raw

/-! ## Formal Inheritance, Gift & Transfer Tax Theorems -/

/-- PerVL 14 § (2026): Exact boundary continuity across ALL FOUR upper brackets of both
    Class I and Class II inheritance tax! -/
theorem inheritance_tax_2026_exact_boundaries :
    (100 + ((40000 - 30000) * 7) / 100 = 800 ∧
     800 + ((60000 - 40000) * 10) / 100 = 2800 ∧
     2800 + ((200000 - 60000) * 13) / 100 = 21000 ∧
     21000 + ((1000000 - 200000) * 16) / 100 = 149000) ∧
    (100 + ((40000 - 30000) * 19) / 100 = 2000 ∧
     2000 + ((60000 - 40000) * 25) / 100 = 7000 ∧
     7000 + ((200000 - 60000) * 29) / 100 = 47600 ∧
     47600 + ((1000000 - 200000) * 31) / 100 = 295600) := by
  decide

/-- PerVL 19 a § (2026): Exact boundary continuity across ALL FOUR upper brackets of both
    Class I and Class II gift tax! -/
theorem gift_tax_2026_exact_boundaries :
    (100 + ((25000 - 7500) * 8) / 100 = 1500 ∧
     1500 + ((55000 - 25000) * 10) / 100 = 4500 ∧
     4500 + ((200000 - 55000) * 12) / 100 = 21900 ∧
     21900 + ((1000000 - 200000) * 15) / 100 = 141900) ∧
    (100 + ((25000 - 7500) * 19) / 100 = 3425 ∧
     3425 + ((55000 - 25000) * 25) / 100 = 10925 ∧
     10925 + ((200000 - 55000) * 29) / 100 = 52975 ∧
     52975 + ((1000000 - 200000) * 31) / 100 = 300975) := by
  decide

/-- PerVL 14 §: For EVERY taxable inheritance amount, Class I (close family) NEVER pays more
    inheritance tax than Class II (others)! -/
theorem inheritance_class1_le_class2 (s : Nat) :
    inheritanceTax2026Euros .classI s ≤ inheritanceTax2026Euros .classII s := by
  unfold inheritanceTax2026Euros
  by_cases h0 : s < 30000
  · simp [h0]
  · simp only [h0, ↓reduceIte]
    by_cases h1 : s < 40000
    · simp only [h1, ↓reduceIte]; omega
    · by_cases h2 : s < 60000
      · simp only [h1, h2, ↓reduceIte]; omega
      · by_cases h3 : s < 200000
        · simp only [h1, h2, h3, ↓reduceIte]; omega
        · by_cases h4 : s < 1000000
          · simp only [h1, h2, h3, h4, ↓reduceIte]; omega
          · simp only [h1, h2, h3, h4, ↓reduceIte]; omega

/-- PerVL 14 § & 19 a § (2026): Inheritances strictly below 30,000 € and gifts strictly below
    7,500 € are completely tax-free! -/
theorem tax_free_thresholds_2026 (cls : InheritanceTaxClass) (inh gift : Nat)
    (hi : inh < 30000) (hg : gift < 7500) :
    inheritanceTax2026Euros cls inh = 0 ∧ giftTax2026Euros cls gift = 0 := by
  unfold inheritanceTax2026Euros giftTax2026Euros
  simp [hi, hg]

/-- VSVL 6 § vs 20 §: Real estate transfer tax rate (3.0%) is exactly double the housing-share
    and securities transfer tax rate (1.5%). -/
theorem real_estate_transfer_rate_double_shares :
    transferTaxRateBps .realEstate = 2 * transferTaxRateBps .housingCompanyShares := by
  decide

end FinnishLaw.Tax.PerintoJaVarainsiirtovero
