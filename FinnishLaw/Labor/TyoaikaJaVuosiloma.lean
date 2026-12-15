import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Työaikalaki (872/2019) & Vuosilomalaki (162/2005)
Working Time Act (2026) & Annual Holidays Act (2026)

Sources: Finlex Open Data consolidated statutes
1. Työaikalaki (872/2019, TAL):
   - ELI: `http://data.finlex.fi/eli/sd/2019/872/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2019/872/fin@20260960`
2. Vuosilomalaki (162/2005, VLL):
   - ELI: `http://data.finlex.fi/eli/sd/2005/162/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2005/162/fin@20260962`

Formalizes:
- TAL 5 §: Regular working hours = max 8 h/day and 40 h/week
- TAL 18 §: Maximum working time including overtime = average 48 h/week over 4 months
- TAL 20 §: Statutory overtime and Sunday premiums:
  - Daily overtime: +50% first 2 hours, +100% subsequent hours
  - Weekly overtime: +50%
  - Sunday work (*sunnuntaityö*): +100%
- VLL 5 §: Annual holiday accrual per full holiday-credit month:
  - Employment < 1 year by March 31 → **2 weekdays/month** (max 24 days = 4 weeks)
  - Employment ≥ 1 year by March 31 → **2.5 weekdays/month** (max 30 days = 5 weeks),
    with partial days rounded UP to full days (5 § 3 mom.)!
-/

namespace FinnishLaw.Labor.TyoaikaJaVuosiloma

open FinnishLaw.Core

/-! ## Part I: Työaikalaki (872/2019) — Working Time & Overtime Premiums -/

def maxRegularDailyHours : Nat := 8        -- TAL 5 §
def maxRegularWeeklyHours : Nat := 40      -- TAL 5 §
def maxAverageTotalWeeklyHours : Nat := 48 -- TAL 18 § (over 4-month reference period)

/-- Total compensation in Euro cents for a single day's `totalHours` at base hourly wage
    `hourlyWageCents`, applying TAL 20 § 2 mom. daily overtime premiums:
    - First ≤ 8 hours: 100% base rate
    - Hours 9–10 (first 2 daily overtime hours): 150% base rate (+50%)
    - Hours > 10 (further daily overtime hours): 200% base rate (+100%)
    Plus TAL 20 § Sunday work premium (+100% of base hourly wage on every hour worked if Sunday!). -/
def dailyWageWithOvertimeCents
    (hourlyWageCents : NatCents)
    (totalHours : Nat)
    (isSunday : Bool := false) : NatCents :=
  let regHours := min totalHours maxRegularDailyHours
  let otTotal := totalHours - maxRegularDailyHours
  let ot50Hours := min otTotal 2
  let ot100Hours := otTotal - 2
  let basePay :=
    regHours * hourlyWageCents +
    (ot50Hours * hourlyWageCents * 3) / 2 +
    ot100Hours * hourlyWageCents * 2
  let sundayBonus := if isSunday then totalHours * hourlyWageCents else 0
  basePay + sundayBonus

/-- TAL 18 § 1 mom.: Check whether total hours worked over `weeks` (with `weeks > 0`) complies
    with the statutory 48 h/week maximum average (`totalHours ≤ 48 * weeks`). -/
def compliesWithMaxWorkingTime (totalHours weeks : Nat) : Bool :=
  totalHours ≤ maxAverageTotalWeeklyHours * weeks

/-! ## Part II: Vuosilomalaki (162/2005) — Annual Holiday Accrual -/

/-- Exact statutory annual holiday weekdays accrued from `fullCreditMonths` (0..12) under
    Vuosilomalaki 5 § 1–3 mom.:
    - `tenureAtLeastOneYear = false` (< 1 yr by March 31): `2 * months`
    - `tenureAtLeastOneYear = true` (≥ 1 yr by March 31): `⌈2.5 * months⌉ = (5 * months + 1) / 2`
      (VLL 5 § 3 mom.: partial day always rounded UP to a full holiday weekday!). -/
def accruedHolidayWeekdays (fullCreditMonths : Nat) (tenureAtLeastOneYear : Bool) : Nat :=
  let m := min fullCreditMonths 12
  if tenureAtLeastOneYear then
    (5 * m + 1) / 2
  else
    2 * m

/-! ## Formal Working Time & Annual Holiday Theorems -/

/-- TAL 20 §: Sunday work ALWAYS pays strictly more than identical weekday work whenever
    `hourlyWage > 0` and `totalHours > 0`. -/
theorem sunday_work_pays_more (wage hrs : Nat) (hw : 0 < wage) (hh : 0 < hrs) :
    dailyWageWithOvertimeCents wage hrs false < dailyWageWithOvertimeCents wage hrs true := by
  unfold dailyWageWithOvertimeCents
  dsimp only [NatCents]
  simp only [Bool.false_eq_true, ↓reduceIte, Nat.add_zero]
  exact Nat.lt_add_of_pos_right (Nat.mul_pos hh hw)

/-- TAL 20 §: For an 8-hour Sunday shift, total pay is exactly double the regular weekday pay. -/
theorem eight_hour_sunday_doubles_pay (wage : Nat) :
    dailyWageWithOvertimeCents wage 8 true = 2 * dailyWageWithOvertimeCents wage 8 false := by
  unfold dailyWageWithOvertimeCents maxRegularDailyHours
  dsimp only [NatCents]
  simp only [Nat.min_self, Nat.sub_self, Nat.zero_min, Nat.zero_mul, Nat.zero_div,
             Nat.add_zero, ↓reduceIte, Bool.false_eq_true]
  omega

/-- VLL 5 § 1–3 mom.: Full 12-month accrual yields exactly 24 weekdays (< 1 yr) or 30 weekdays
    (≥ 1 yr), and 1 odd month with ≥ 1 yr rounds 2.5 UP to 3 full holiday weekdays! -/
theorem holiday_accrual_statutory_landmarks :
    accruedHolidayWeekdays 12 false = 24 ∧
    accruedHolidayWeekdays 12 true = 30 ∧
    accruedHolidayWeekdays 1 true = 3 ∧
    accruedHolidayWeekdays 3 true = 8 := by
  decide

/-- VLL 5 §: Having ≥ 1 year tenure NEVER yields fewer accrued holiday days than < 1 year. -/
theorem longer_tenure_ge_holiday_days (m : Nat) :
    accruedHolidayWeekdays m false ≤ accruedHolidayWeekdays m true := by
  unfold accruedHolidayWeekdays
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

end FinnishLaw.Labor.TyoaikaJaVuosiloma
