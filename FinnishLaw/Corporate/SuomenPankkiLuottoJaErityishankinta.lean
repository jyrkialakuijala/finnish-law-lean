import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Bank of Finland, Covered Bonds, Credit Information, Positive Credit Register & Utilities Procurement (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2022–2026!)
1. Laki Suomen Pankista (214/1998): `1998/214/fin@20220435` (2 § price stability primacy)
2. Kiinnitysluottopankkilaki (151/2022): `2022/151/fin@20240995` (24 § continuous **2%** or **5%** cover-pool overcollateralization!)
3. Luottotietolaki (527/2007): `2007/527/fin@20260041` (18 § 1-month removal after payment / bankruptcy deletion, max 5 yrs)
4. Positiivinen luottotietorekisteri (739/2022): `2022/739/fin@20260290` (21 § creditworthiness query authorized for statutory lenders)
5. Erityisalojen hankintalaki (1398/2016): `2016/1398/fin@20260799` (13 § exact EU utilities thresholds: 414k € goods/services, 1M € sote, 5.186M € works!)
-/

namespace FinnishLaw.Corporate.SuomenPankkiLuottoJaErityishankinta

open FinnishLaw.Core

/-! ## 1. Kiinnitysluottopankkilaki (151/2022, 24 §) — Covered Bond Overcollateralization -/

/-- Kiinnitysluottopankkilaki 24 §: Minimum statutory overcollateralization of covered bond
    cover pool: **2%** when CRR Art. 129(3a) criteria are met, otherwise **5%**! -/
def meetsCoveredBondOvercollateralization
    (coverPoolValueCents coveredBondLiabilitiesCents : NatCents)
    (meetsCRR129_3aCriteria : Bool) : Bool :=
  let minPct := if meetsCRR129_3aCriteria then 102 else 105
  100 * coverPoolValueCents ≥ minPct * coveredBondLiabilitiesCents

/-! ## 2. Erityisalojen hankintalaki (1398/2016, 13 §) — Utilities Procurement Thresholds -/

inductive UtilitiesProcurementKind where
  | goodsAndServices    -- 13 § 1 k.: 414,000 €
  | socialAndHealth     -- 13 § 2 k.: 1,000,000 €
  | worksOrConcessions  -- 13 § 3–4 k.: 5,186,000 €
  deriving DecidableEq, Repr, BEq

def utilitiesProcurementThresholdEuros (k : UtilitiesProcurementKind) : Nat :=
  match k with
  | .goodsAndServices => 414000
  | .socialAndHealth => 1000000
  | .worksOrConcessions => 5186000

def requiresUtilitiesPublicTendering (k : UtilitiesProcurementKind) (estimatedExVatEuros : Nat) : Bool :=
  estimatedExVatEuros ≥ utilitiesProcurementThresholdEuros k

/-! ## 3. Bank of Finland (214/1998), Credit Info (527/2007) & Positive Credit Register (739/2022) -/

/-- Laki Suomen Pankista 2 §: Supporting general economic policy is lawful ONLY without
    prejudicing the primary mandate of price stability. -/
def isBankOfFinlandSupportActionLawful (prejudicesPriceStability : Bool) : Bool :=
  !prejudicesPriceStability

/-- Luottotietolaki 18 § (2022/2026): Bankruptcy credit entry is deleted 1 month (30d) after
    register removal, and NEVER kept longer than 5 years (60 months) from bankruptcy commencement. -/
def mustDeleteBankruptcyCreditEntry (monthsSinceRegisterRemoval monthsSinceBankruptcyStart : Nat) : Bool :=
  monthsSinceRegisterRemoval ≥ 1 || monthsSinceBankruptcyStart ≥ 60

/-- Positiivinen luottotietorekisteri 21 §: Register may disclose consumer credit data to a
    creditor with a statutory duty to assess consumer creditworthiness. -/
def mayAccessPositiveCreditRegister (hasStatutoryCreditworthinessDuty : Bool) : Bool :=
  hasStatutoryCreditworthinessDuty

/-! ## Formal Central Bank, Covered Bond & Utilities Procurement Theorems -/

/-- Kiinnitysluottopankkilaki 24 §: Equal pool and liabilities (0% overcollateralization) ALWAYS
    violates the statutory overcollateralization rule for positive liabilities! -/
theorem zero_overcollateralization_violates_covered_bond_act (v : Nat) (hv : v > 0) (crr : Bool) :
    meetsCoveredBondOvercollateralization v v crr = false := by
  unfold meetsCoveredBondOvercollateralization
  dsimp only [NatCents]
  cases crr <;> (simp only [↓reduceIte, Bool.false_eq_true, decide_eq_false_iff_not]; omega)

/-- Erityisalojen hankintalaki 13 §: Utilities thresholds strictly rise: goods/services < sote < works. -/
theorem utilities_procurement_threshold_order :
    utilitiesProcurementThresholdEuros .goodsAndServices <
      utilitiesProcurementThresholdEuros .socialAndHealth ∧
    utilitiesProcurementThresholdEuros .socialAndHealth <
      utilitiesProcurementThresholdEuros .worksOrConcessions := by
  decide

end FinnishLaw.Corporate.SuomenPankkiLuottoJaErityishankinta
