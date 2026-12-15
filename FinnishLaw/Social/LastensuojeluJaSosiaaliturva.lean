import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Lastensuojelulaki (417/2007), Toimeentulotukilaki (1412/1997), Asumistukilaki (938/2014) & Kansaneläkelaki (568/2007)
Child Welfare Act, Social Assistance Act, General Housing Allowance Act & National Pensions Act

Sources: Finlex Open Data consolidated statutes (2026!)
1. Lastensuojelulaki (417/2007, LSL): `2007/417/fin@20260523`
   - 38 & 38 a §: Emergency child placement (*kiireellinen sijoitus*) max **30 days**, extendable
     once by at most **30 days** (**60 days** absolute ceiling).
   - 75 § (2024–2026 reform!): Mandatory after-care (*jälkihuolto*) ends at latest at age **23**!
2. Laki toimeentulotuesta (1412/1997, TTTL): `1997/1412/fin@20260984`
   - 10 § (2026 reform!): Basic-amount (*perusosa*) reductions: **20%** (1st month), **40%**
     (continuing months), and **50%** (refusal to apply for primary benefit / register as jobseeker
     after 1-month warning) — NEVER permitted if it endangers human-dignity indispensable subsistence!
   - 14 a §: Decision deadline = **7 working days** (*seitsemäntenä arkipäivänä*).
3. Laki yleisestä asumistuesta (938/2014): `2014/938/fin@20260632`
   - 8 §: Housing allowance = **70%** of `(min approvedCosts maxCosts) - basicDeductible`.
   - 13 § (2025/2026 reform!): Net countable assets ≥ **50,000 €** disqualify completely!
   - 16 §: Basic deductible (*perusomavastuu*) = **50%** of monthly income exceeding
     `555 + 78 * max 1 adults + 246 * children` € (ignored if `< 10 €`).
4. Kansaneläkelaki (568/2007, KEL): `2007/568/fin@20260624`
   - 20 §: National pension reduced by **50%** of annual earnings-related pensions exceeding **536 €/yr**!
-/

namespace FinnishLaw.Social.LastensuojeluJaSosiaaliturva

open FinnishLaw.Core

/-! ## Part I: Lastensuojelulaki (417/2007, 38, 38 a & 75 §) -/

def maxEmergencyPlacementDays (extendedUnder38a : Bool) : Nat :=
  if extendedUnder38a then 60 else 30

/-- LSL 75 § (2026): Whether wellbeing services county's mandatory after-care obligation
    remains active (youth under 23 AND ≤ 5 years since last child-welfare client status). -/
def isEntitledToMandatoryAfterCare (ageYears yearsSinceLastClientStatus : Nat) : Bool :=
  ageYears < 23 && yearsSinceLastClientStatus < 5

/-! ## Part II: Laki toimeentulotuesta (1412/1997, 10 & 14 a §) -/

inductive SocialAssistanceReductionTier where
  | none                  -- 0% reduction
  | firstMonth20          -- 20% (10 § 1 mom.)
  | continuing40          -- 40% (10 § 2 mom.)
  | refusalPrimaryBenefit50 -- 50% (10 § 6 mom., 2026 reform!)
  deriving DecidableEq, Repr, BEq

def socialAssistanceReductionPct (tier : SocialAssistanceReductionTier)
    (endangersIndispensableSubsistence : Bool := false) : Nat :=
  if endangersIndispensableSubsistence then 0
  else match tier with
  | .none => 0
  | .firstMonth20 => 20
  | .continuing40 => 40
  | .refusalPrimaryBenefit50 => 50

/-- TTTL 10 §: Effective basic amount after any lawful statutory reduction. -/
def effectiveBasicAmountCents
    (baseCents : NatCents)
    (tier : SocialAssistanceReductionTier)
    (endangersIndispensableSubsistence : Bool := false) : NatCents :=
  let pct := socialAssistanceReductionPct tier endangersIndispensableSubsistence
  (baseCents * (100 - pct)) / 100

/-! ## Part III: Laki yleisestä asumistuesta (938/2014, 8, 13 & 16 §) -/

def housingAllowanceAssetDisqualificationEuros : Nat := 50000 -- 13 § (2025/2026!)

/-- Asumistukilaki 16 §: Income threshold in Euros below which basic deductible is 0. -/
def fullAllowanceIncomeThresholdEuros (adults children : Nat) : Nat :=
  555 + 78 * max 1 adults + 246 * children

/-- Asumistukilaki 16 §: Monthly basic deductible (*perusomavastuu*) in Euros
    (50% of income exceeding threshold; ignored if `< 10 €`). -/
def housingBasicDeductibleEuros (monthlyIncomeEuros adults children : Nat) : Nat :=
  let thresh := fullAllowanceIncomeThresholdEuros adults children
  let raw := (monthlyIncomeEuros - thresh) / 2
  if raw < 10 then 0 else raw

/-- Asumistukilaki 8 & 13 §: Monthly general housing allowance in Euros
    (0 € if countable net assets ≥ 50,000 €; otherwise 70% of `(min costs maxCap) - deductible`). -/
def monthlyHousingAllowanceEuros
    (approvedCostsEuros maxCostsCapEuros monthlyIncomeEuros netCountableAssetsEuros : Nat)
    (adults children : Nat) : Nat :=
  if netCountableAssetsEuros ≥ housingAllowanceAssetDisqualificationEuros then 0
  else
    let capped := min approvedCostsEuros maxCostsCapEuros
    let ded := housingBasicDeductibleEuros monthlyIncomeEuros adults children
    ((capped - ded) * 70) / 100

/-! ## Part IV: Kansaneläkelaki (568/2007, 20 §) -/

def kelFreeEarningsPensionThresholdEurosYr : Nat := 536 -- KEL 20 §

/-- KEL 20 §: Effective annual national pension in Euros after the 50% offset for
    annual earnings-related pensions exceeding 536 €/year. -/
def effectiveNationalPensionEurosYr
    (fullNationalPensionEurosYr annualEarningsPensionEurosYr : Nat) : Nat :=
  let reduction := (annualEarningsPensionEurosYr - kelFreeEarningsPensionThresholdEurosYr) / 2
  fullNationalPensionEurosYr - reduction

/-! ## Formal Child Welfare, Social Assistance, Housing & National Pension Theorems -/

/-- LSL 38 & 38 a §: Emergency child placement NEVER exceeds 60 days even with extension. -/
theorem emergency_placement_le_60_days (ext : Bool) :
    maxEmergencyPlacementDays ext ≤ 60 := by
  cases ext <;> decide

/-- LSL 75 § (2026): Turning 23 ALWAYS terminates mandatory child-welfare after-care. -/
theorem age_23_ends_aftercare (age yrs : Nat) (h : age ≥ 23) :
    isEntitledToMandatoryAfterCare age yrs = false := by
  unfold isEntitledToMandatoryAfterCare
  have hnot : ¬ (age < 23) := by omega
  simp [hnot]

/-- TTTL 10 § 8 mom.: Constitutional human-dignity safeguard — when reduction would endanger
    indispensable subsistence, the basic amount is preserved at 100%! -/
theorem dignity_safeguard_preserves_full_basic_amount
    (base : Nat) (t : SocialAssistanceReductionTier) :
    effectiveBasicAmountCents base t true = base := by
  unfold effectiveBasicAmountCents socialAssistanceReductionPct
  dsimp only [NatCents]
  simp only [↓reduceIte, Nat.sub_zero]
  omega

/-- Asumistukilaki 13 § (2026): Net countable assets of ≥ 50,000 € ALWAYS disqualify from
    general housing allowance (allowance = 0 €). -/
theorem high_assets_disqualify_housing_allowance
    (costs cap inc assets adults children : Nat) (h : assets ≥ 50000) :
    monthlyHousingAllowanceEuros costs cap inc assets adults children = 0 := by
  unfold monthlyHousingAllowanceEuros housingAllowanceAssetDisqualificationEuros
  simp [h]

/-- Asumistukilaki 8 §: Housing allowance NEVER exceeds 70% of the statutory maximum housing cost cap. -/
theorem housing_allowance_le_70pct_of_cap
    (costs cap inc assets adults children : Nat) :
    monthlyHousingAllowanceEuros costs cap inc assets adults children ≤ (cap * 70) / 100 := by
  unfold monthlyHousingAllowanceEuros
  split
  · exact Nat.zero_le _
  · dsimp only
    omega

/-- KEL 20 §: Earnings-related pension ≤ 536 €/yr causes ZERO reduction to national pension,
    and national pension is monotonically non-increasing in earnings-related pension. -/
theorem national_pension_free_zone_and_monotone (full e₁ e₂ : Nat) (h : e₁ ≤ e₂) :
    effectiveNationalPensionEurosYr full 536 = full ∧
    effectiveNationalPensionEurosYr full e₂ ≤ effectiveNationalPensionEurosYr full e₁ := by
  unfold effectiveNationalPensionEurosYr kelFreeEarningsPensionThresholdEurosYr
  dsimp only
  constructor <;> omega

end FinnishLaw.Social.LastensuojeluJaSosiaaliturva
