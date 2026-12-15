import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Guarantee Pension, Child Benefit, Social Welfare, Disability Services & Elderly Care (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2024–2026!)
1. Laki takuueläkkeestä (703/2010): `2010/703/fin@20260628` (8–9 § 100% pension-income offset guaranteeing pension floor)
2. Lapsilisälaki (796/1992): `1992/796/fin@20260625` (1 § under-17 scope; 7 § exact progressive monthly cents + 73.30 € single-parent supplement!)
3. Sosiaalihuoltolaki (1301/2014): `2014/1301/fin@20250785` (36 § immediate urgent assessment + service needs assessment right)
4. Vammaispalvelulaki (675/2023): `2023/675/fin@20251399` (9 & 11 § personal assistance & employer model reimbursement)
5. Vanhuspalvelulaki (980/2012): `2012/980/fin@20240742` (20 § statutory ≥ 0.6 care staff per resident in 24h care!)
-/

namespace FinnishLaw.Social.TakuuelakeLapsilisaJaSote

open FinnishLaw.Core

/-! ## 1. Laki takuueläkkeestä (703/2010, 8 & 9 §) -/

/-- Takuueläkelaki 8–9 §: Monthly guarantee pension tops up other monthly pensions (`otherPensionsCents`)
    euro-for-euro up to the full indexed guarantee-pension floor `fullGuaranteeFloorCents`. -/
def monthlyGuaranteePensionCents (fullGuaranteeFloorCents otherPensionsCents : NatCents) : NatCents :=
  fullGuaranteeFloorCents - otherPensionsCents

/-! ## 2. Lapsilisälaki (796/1992, 1 & 7 § — 2026 Consolidated) -/

/-- Lapsilisälaki 7 §: Base monthly child benefit in Euro cents for the `nthChild` (1-indexed):
    1st = 94.88 €, 2nd = 104.84 €, 3rd = 133.79 €, 4th = 173.24 €, 5th+ = 192.69 €. -/
def childBenefitBaseCentsForNthChild (nthChild : Nat) : NatCents :=
  match nthChild with
  | 0 => 0
  | 1 => 9488
  | 2 => 10484
  | 3 => 13379
  | 4 => 17324
  | _ => 19269

def singleParentSupplementCents : NatCents := 7330 -- 73.30 €/mo per child (7 § 2 mom.)

/-- Total monthly child benefit in Euro cents for `eligibleChildrenCount` children under 17. -/
def totalMonthlyChildBenefitCents (eligibleChildrenCount : Nat) (isSingleParent : Bool) : NatCents :=
  let rec sumBase : Nat → Nat
    | 0 => 0
    | k + 1 => childBenefitBaseCentsForNthChild (k + 1) + sumBase k
  sumBase eligibleChildrenCount + (if isSingleParent then eligibleChildrenCount * singleParentSupplementCents else 0)

/-! ## 3. Vanhuspalvelulaki (980/2012, 20 §), Vammaispalvelulaki (675/2023) & Sosiaalihuoltolaki (1301/2014) -/

/-- Vanhuspalvelulaki 20 § 2 mom. (2024/2026 reform!): 24h elderly care unit meets statutory
    minimum care-staff ratio iff `staffFTEs / residents ≥ 0.6` (`10 * staffTenths ≥ 6 * 10 * residents`,
    or with exact integer counts `10 * careStaffCount ≥ 6 * residentCount`). -/
def meetsElderlyCareStaffingRatio (careStaffCount residentCount : Nat) : Bool :=
  10 * careStaffCount ≥ 6 * residentCount

/-- Vammaispalvelulaki 9 & 11 §: Personal assistance employer model is lawful when disabled
    person needs daily/work/civic help, is able to act as employer, and consents to employer model. -/
def mayUsePersonalAssistanceEmployerModel
    (needsAssistance : Bool)
    (ableToActAsEmployer : Bool)
    (consentsToEmployerModel : Bool) : Bool :=
  needsAssistance && ableToActAsEmployer && consentsToEmployerModel

/-! ## Formal Guarantee Pension, Child Benefit & Elderly Care Theorems -/

/-- Takuueläkelaki 8–9 §: Combined `otherPensions + guaranteePension` ALWAYS guarantees at least
    the statutory minimum floor `fullGuaranteeFloorCents`! -/
theorem guarantee_pension_secures_minimum_floor (floor other : Nat) :
    floor ≤ other + monthlyGuaranteePensionCents floor other := by
  unfold monthlyGuaranteePensionCents
  dsimp only [NatCents]
  omega

/-- Lapsilisälaki 7 §: Per-child benefit is strictly progressive across children 1..5, and
    a 2-child single-parent household receives `94.88 + 104.84 + 2 × 73.30 = 346.32 €/mo`! -/
theorem child_benefit_progressive_and_single_parent_example :
    childBenefitBaseCentsForNthChild 1 < childBenefitBaseCentsForNthChild 2 ∧
    childBenefitBaseCentsForNthChild 2 < childBenefitBaseCentsForNthChild 3 ∧
    childBenefitBaseCentsForNthChild 3 < childBenefitBaseCentsForNthChild 4 ∧
    childBenefitBaseCentsForNthChild 4 < childBenefitBaseCentsForNthChild 5 ∧
    totalMonthlyChildBenefitCents 2 true = 34632 := by
  decide

/-- Vanhuspalvelulaki 20 §: A 20-resident care home requires at least 12 care staff (12/20 = 0.60);
    11 care staff violates the 0.60 statutory floor! -/
theorem elderly_care_20_residents_needs_12_staff :
    meetsElderlyCareStaffingRatio 11 20 = false ∧
    meetsElderlyCareStaffingRatio 12 20 = true := by
  decide

end FinnishLaw.Social.TakuuelakeLapsilisaJaSote
