import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Business Tax (EVL), Farm Tax (MVL), Nonresident Source Tax (2026 18%), Customs & Fuel Excise (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2026!)
1. Laki elinkeinotulon verottamisesta (360/1968, EVL): `1968/360/fin@20261005`
   - 30 §: Machinery/equipment max **25%** declining-balance depreciation
   - 34 §: Factory/shop/warehouse building max **7%**, office/residential max **4%**
2. Maatilatalouden tuloverolaki (543/1967, MVL): `1967/543/fin@20261004`
   - 8 §: Short-lived (≤ 3 yr) farm machinery 100% immediate write-off; 9 § farm production building max **10%**, residential/office **6%**
3. Lähdeverolaki (627/1978): `1978/627/fin@20261173`
   - 7 § (2026 consolidated!): Nonresident wage withholding = **35%**; foreign corporate dividend/interest/royalty = **18%**!
4. Tullilaki (304/2016): `2016/304/fin@20260640` (96 § customs error fee *virhemaksu* **50 € to 3,500 €**)
5. Polttoaineverolaki (1472/1994): `1994/1472/fin@20260185` (4 § reduced excise for combined heat & power CHP)
-/

namespace FinnishLaw.Tax.ElinkeinoMaatilaLahdeJaTulli

open FinnishLaw.Core

/-! ## 1. EVL (360/1968, 30 & 34 §) & MVL (543/1967, 9 §) — Statutory Depreciation Caps -/

inductive BusinessAssetDepreciationClass where
  | evlMachineryAndEquipment    -- EVL 30 §: max 25%
  | evlFactoryShopWarehouse     -- EVL 34 § 1 k.: max 7%
  | evlOfficeOrResidential      -- EVL 34 § 2 k.: max 4%
  | mvlFarmProductionBuilding   -- MVL 9 § 1 k.: max 10%
  | mvlFarmOfficeOrResidential  -- MVL 9 § 2 k.: max 6%
  deriving DecidableEq, Repr, BEq

def maxAnnualDepreciationPct (cls : BusinessAssetDepreciationClass) : Nat :=
  match cls with
  | .evlMachineryAndEquipment => 25
  | .evlFactoryShopWarehouse => 7
  | .evlOfficeOrResidential => 4
  | .mvlFarmProductionBuilding => 10
  | .mvlFarmOfficeOrResidential => 6

def maxAnnualDepreciationCents (cls : BusinessAssetDepreciationClass) (undepreciatedCostCents : NatCents) : NatCents :=
  (undepreciatedCostCents * maxAnnualDepreciationPct cls) / 100

/-! ## 2. Lähdeverolaki (627/1978, 7 § — 2026 Consolidated) -/

inductive NonresidentIncomeKind where
  | wageOrWorkCompensation     -- 7 § 1 k.: 35%
  | foreignCorporateDividend   -- 7 § 2 k. (2026!): 18%
  deriving DecidableEq, Repr, BEq

def nonresidentSourceTaxPct2026 (k : NonresidentIncomeKind) : Nat :=
  match k with
  | .wageOrWorkCompensation => 35
  | .foreignCorporateDividend => 18

/-! ## 3. Tullilaki (304/2016, 96 §) & Polttoaineverolaki (1472/1994, 4 §) -/

/-- Tullilaki 96 §: Statutory customs error fee (*virhemaksu*) must fall within 50 € .. 3,500 €. -/
def isLawfulCustomsErrorFeeEuros (feeEuros : Nat) : Bool :=
  50 ≤ feeEuros && feeEuros ≤ 3500

/-- Polttoaineverolaki 4 §: Fuel used in combined heat and power (CHP) qualifies for reduced excise table 2. -/
def qualifiesForReducedCHPFuelExcise (usedInCombinedHeatAndPower : Bool) : Bool :=
  usedInCombinedHeatAndPower

/-! ## Formal Business Tax, Source Tax & Customs Theorems -/

/-- EVL 30 & 34 § / MVL 9 §: Annual statutory depreciation NEVER exceeds 25% of remaining book
    value, and farm buildings depreciate faster than corresponding EVL business buildings! -/
theorem depreciation_caps_and_farm_advantage (cls : BusinessAssetDepreciationClass) (cost : Nat) :
    maxAnnualDepreciationCents cls cost ≤ cost / 4 ∧
    maxAnnualDepreciationPct .mvlFarmProductionBuilding > maxAnnualDepreciationPct .evlFactoryShopWarehouse ∧
    maxAnnualDepreciationPct .mvlFarmOfficeOrResidential > maxAnnualDepreciationPct .evlOfficeOrResidential := by
  refine ⟨?_, by decide, by decide⟩
  unfold maxAnnualDepreciationCents
  dsimp only [NatCents]
  cases cls <;> simp [maxAnnualDepreciationPct] <;> omega

/-- Lähdeverolaki 7 § (2026) & Tullilaki 96 §: Nonresident wages carry 35% source tax, foreign
    corporate dividends carry 18%, and customs error fees lie within 50..3,500 €. -/
theorem source_tax_2026_and_customs_fee_verified :
    nonresidentSourceTaxPct2026 .wageOrWorkCompensation = 35 ∧
    nonresidentSourceTaxPct2026 .foreignCorporateDividend = 18 ∧
    isLawfulCustomsErrorFeeEuros 49 = false ∧
    isLawfulCustomsErrorFeeEuros 50 = true ∧
    isLawfulCustomsErrorFeeEuros 3500 = true ∧
    isLawfulCustomsErrorFeeEuros 3501 = false := by
  decide

end FinnishLaw.Tax.ElinkeinoMaatilaLahdeJaTulli
