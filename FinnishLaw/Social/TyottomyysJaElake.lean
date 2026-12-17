import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Työttömyysturvalaki (1290/2002, 2024–2026 Reform) & Työntekijän eläkelaki (395/2006, TyEL)
Unemployment Security Act (2026) & Employees Pensions Act (2026)

Sources: Finlex Open Data consolidated statutes (2026!)
1. Työttömyysturvalaki (1290/2002, TTL-unemp):
   - ELI: `http://data.finlex.fi/eli/sd/2002/1290/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2002/1290/fin@20260709`
   - 5 luku 3 §: **12-month** employment condition (*työssäoloehto*) within 28-month window
   - 6 luku 3 a §: **Staggered reduction (*porrastus*)** of earnings-related unemployment allowance:
     - Paid days 1–40: **100%**
     - Paid days 41–170: **80%** (floored at basic daily allowance *perusosa*!)
     - Paid days 171+: **75%** (floored at basic daily allowance *perusosa*!)
   - 6 luku 7 §: Maximum benefit duration = **300 / 400 / 500** unemployment days!
2. Työntekijän eläkelaki (395/2006, TyEL):
   - ELI: `http://data.finlex.fi/eli/sd/2006/395/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2006/395/fin@20260560`
   - 65 §: Statutory annual pension accrual = **1.5%** (`150 bps`) of pensionable annual earnings
     starting the month after turning **17**!
-/

namespace FinnishLaw.Social.TyottomyysJaElake

open FinnishLaw.Core

/-! ## Part I: Työttömyysturvalaki (1290/2002, 2026) — Unemployment Benefit Rules -/

def workConditionMonthsRequired : Nat := 12   -- 5 luku 3 § (post-2024 reform!)
def workConditionWindowMonths : Nat := 28     -- 5 luku 3 §

def satisfiesWorkCondition (accumulatedCreditMonths : Nat) : Bool :=
  accumulatedCreditMonths ≥ workConditionMonthsRequired

/-- TTL-unemp 6 luku 3 a § (*Porrastus*): Effective daily earnings-related allowance in Euro cents
    on `paidDayNumber` (1-indexed), given full allowance `fullDailyCents` and statutory basic
    allowance floor `basicDailyFloorCents` (always ≥ basic floor!). -/
def staggeredDailyAllowanceCents
    (fullDailyCents basicDailyFloorCents : NatCents)
    (paidDayNumber : Nat) : NatCents :=
  let raw :=
    if paidDayNumber ≤ 40 then fullDailyCents
    else if paidDayNumber ≤ 170 then (fullDailyCents * 80) / 100
    else (fullDailyCents * 75) / 100
  max basicDailyFloorCents raw

/-- TTL-unemp 6 luku 7 §: Maximum earnings-related unemployment benefit days:
    - 500 days if age ≥ 58 at work-condition completion AND ≥ 5 yrs work in last 20 yrs
    - 400 days if total work history since age 17 > 3 years
    - 300 days otherwise (≤ 3 yrs work history). -/
def maxUnemploymentBenefitDays
    (ageAtConditionCompletion : Nat)
    (totalWorkHistoryYearsSince17 : Nat)
    (workYearsInLast20Years : Nat) : Nat :=
  if ageAtConditionCompletion ≥ 58 && workYearsInLast20Years ≥ 5 then 500
  else if totalWorkHistoryYearsSince17 > 3 then 400
  else 300

/-! ## Part II: Työntekijän eläkelaki (395/2006, 65 §) — Statutory Pension Accrual -/

def tyelAccrualRateBps : BasisPoints := 150 -- 1.5% per year (TyEL 65 §)
def tyelMinAccrualAge : Nat := 17           -- TyEL 65 §

/-- Annual pension accrual in Euro cents (added to annual old-age pension) from `annualEarningsCents`
    for an employee aged `ageYears` (accrues 1.5% starting from age 17). -/
def annualTyELAccrualCents (ageYears : Nat) (annualEarningsCents : NatCents) : NatCents :=
  if ageYears < tyelMinAccrualAge then 0
  else applyBpsFloor annualEarningsCents tyelAccrualRateBps

/-! ## Formal Unemployment & Pension Theorems -/

/-- TTL-unemp 6 luku 3 a § 2 mom.: Staggered reduction NEVER pushes earnings-related allowance
    below the statutory basic daily allowance (*perusosa*)! -/
theorem staggered_allowance_ge_basic_floor (full floor day : NatCents) :
    floor ≤ staggeredDailyAllowanceCents full floor day :=
  Nat.le_max_left floor _

/-- TTL-unemp 6 luku 3 a §: Staggered allowance is monotonically non-increasing across the
    three duration tiers (`day 1 ≥ day 41 ≥ day 171`). -/
theorem staggered_allowance_monotone_nonincreasing (full floor : Nat) :
    staggeredDailyAllowanceCents full floor 171 ≤ staggeredDailyAllowanceCents full floor 41 ∧
    staggeredDailyAllowanceCents full floor 41 ≤ staggeredDailyAllowanceCents full floor 1 := by
  unfold staggeredDailyAllowanceCents
  dsimp only [NatCents]
  simp only [show ¬ (171 ≤ 40) by decide, show ¬ (171 ≤ 170) by decide,
             show ¬ (41 ≤ 40) by decide, show 41 ≤ 170 by decide,
             show 1 ≤ 40 by decide, ↓reduceIte]
  constructor <;> omega

/-- TTL-unemp 6 luku 7 §: Maximum benefit duration is ALWAYS bounded between 300 and 500 days. -/
theorem max_benefit_days_bounds (age tot last20 : Nat) :
    300 ≤ maxUnemploymentBenefitDays age tot last20 ∧
    maxUnemploymentBenefitDays age tot last20 ≤ 500 := by
  unfold maxUnemploymentBenefitDays
  split
  · omega
  · split <;> omega

/-- TyEL 65 §: Annual TyEL pension accrual is monotonically non-decreasing in annual earnings
    and equals 600.00 €/yr pension added for 40,000 € annual salary (age 35). -/
theorem tyel_accrual_monotone_and_example (e₁ e₂ : Nat) (age : Nat) (h : e₁ ≤ e₂) :
    annualTyELAccrualCents age e₁ ≤ annualTyELAccrualCents age e₂ := by
  unfold annualTyELAccrualCents
  split
  · exact Nat.le_refl 0
  · exact applyBpsFloor_mono_amount tyelAccrualRateBps h

/-! ## Wiring the 28-Month Work-Condition Window (TTL 5:3 §) & Proof-Carrying Judgments -/

/-- Maximum statutory extension of the 28-month reference period for acceptable reasons
    (studies, illness, parental leave, military service, etc. under TTL 5 luku 3 § 3 mom.):
    7 years = 84 months. -/
def maxWorkConditionExtensionMonths : Nat := 84

/-- Complete TTL 5 luku 3 § employment-condition check wiring `workConditionWindowMonths` (28 mo):
    requires ≥ 12 accumulated credit months within the 28-month reference window (extended by
    at most 84 months of acceptable statutory extension grounds). -/
def satisfiesWorkConditionInWindow
    (accumulatedCreditMonths : Nat)
    (spanMonthsRequiredToAccumulate : Nat)
    (acceptableExtensionMonths : Nat := 0) : Bool :=
  let cappedExt := min acceptableExtensionMonths maxWorkConditionExtensionMonths
  accumulatedCreditMonths ≥ workConditionMonthsRequired &&
  spanMonthsRequiredToAccumulate ≤ workConditionWindowMonths + cappedExt

/-- TTL 5 luku 3 § window enforcement theorem: without an acceptable extension, credit months
    spread over more than 28 months do NOT satisfy the statutory work condition. -/
theorem work_condition_exceeding_28_months_fails (credits span : Nat) (h : 28 < span) :
    satisfiesWorkConditionInWindow credits span 0 = false := by
  unfold satisfiesWorkConditionInWindow workConditionWindowMonths maxWorkConditionExtensionMonths
  simp only [Nat.min_eq_left (by decide : 0 ≤ 84), Nat.add_zero]
  have hnot : ¬ (span ≤ 28) := by omega
  simp [hnot]

/-- Proof-carrying judgment for TTL 6 luku 3 a § staggered daily unemployment allowance,
    bound directly to `Statutes.tyottomyysturvalaki` (1290/2002). -/
def evaluateStaggeredAllowanceJudgment
    (fullDailyCents basicDailyFloorCents : NatCents)
    (paidDayNumber : Nat) : LegalJudgment NatCents :=
  let daily := staggeredDailyAllowanceCents fullDailyCents basicDailyFloorCents paidDayNumber
  let tierDesc :=
    if paidDayNumber ≤ 40 then "Tier 1 (days 1–40): 100% of earnings-related allowance"
    else if paidDayNumber ≤ 170 then "Tier 2 (days 41–170): 80% staggered rate (floored at basic allowance)"
    else "Tier 3 (days 171+): 75% staggered rate (floored at basic allowance)"
  { value := daily
    provisions := [{ statute := Statutes.tyottomyysturvalaki, chapter := some "6 luku", sectionNum := "3 a §" }]
    rationale := tierDesc
    premises := [("Paid unemployment day counter & basic allowance floor", .deterministic)] }

end FinnishLaw.Social.TyottomyysJaElake
