import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time

/-!
# Laki säädettyjen määräaikain laskemisesta (150/1930) — Määräaikalaki
Act on the Calculation of Statutory Time Limits

Source: Finlex Open Data consolidated statute
- ELI: `http://data.finlex.fi/eli/sd/1930/150/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/1930/150/fin@20050128`

Formalizes §§ 1–6:
- 2 §: Deadlines expressed in days exclude the starting day
- 3 §: Deadlines expressed in weeks, months, or years end on the corresponding
  weekday or ordinal day of month, clamped to the last day of that month if no
  corresponding day exists
- 4 §: Backward deadlines computed analogously
- 5 §: Extension of deadlines ending on a Saturday, Sunday, public holiday,
  Independence Day, May Day, Christmas Eve, or Midsummer Eve to the next
  business day (*arkipäivä*)
-/

namespace FinnishLaw.Procedural.Maaraaikalaki

open FinnishLaw.Core

/-- Statutory duration unit per Määräaikalaki 2–4 §. -/
inductive TimeLimitUnit where
  | days   (n : Nat)
  | weeks  (n : Nat)
  | months (n : Nat)
  | years  (n : Nat)
  deriving DecidableEq, Repr, BEq

/-- Shift a date by `deltaMonths` (positive or negative) with 3 § end-of-month clamping:
    "Jos vastaavaa päivää ei ole siinä kuussa, jona määräaika päättyisi, pidetään sen
     kuukauden viimeinen päivä määräajan loppupäivänä." -/
def shiftMonthsClamped (d : Date) (deltaMonths : Int) : Date :=
  let totalMonths : Int := d.year * 12 + Int.ofNat (d.month - 1) + deltaMonths
  let newYear : Int := totalMonths.fdiv 12
  let newMonth0 : Int := totalMonths.fmod 12
  let newMonth : Nat := newMonth0.toNat + 1
  let maxDay := daysInMonth newYear newMonth
  let newDay := min d.day maxDay
  { year := newYear, month := newMonth, day := newDay }

/-- Raw (unadjusted) end date of a forward statutory time limit starting from `namedDay`
    (Määräaikalaki 2 § & 3 §). -/
def rawForwardDeadline (namedDay : Date) : TimeLimitUnit → Date
  | .days n   => namedDay.addDays (Int.ofNat n)
  | .weeks n  => namedDay.addDays (Int.ofNat (7 * n))
  | .months n => shiftMonthsClamped namedDay (Int.ofNat n)
  | .years n  => shiftMonthsClamped namedDay (Int.ofNat (12 * n))

/-- Raw (unadjusted) date of a backward statutory time limit before `namedDay`
    (Määräaikalaki 4 §). -/
def rawBackwardDeadline (namedDay : Date) : TimeLimitUnit → Date
  | .days n   => namedDay.addDays (- Int.ofNat n)
  | .weeks n  => namedDay.addDays (- Int.ofNat (7 * n))
  | .months n => shiftMonthsClamped namedDay (- Int.ofNat n)
  | .years n  => shiftMonthsClamped namedDay (- Int.ofNat (12 * n))

/-- Helper for 5 § business-day roll-forward with bounded fuel.
    In Finland, the longest consecutive run of non-business days is at most 5 days
    (e.g., Dec 24–26 + Sat/Sun), so fuel 14 always terminates on a business day. -/
def rollForwardBusinessDay (d : Date) : Nat → Date
  | 0 => d
  | fuel + 1 =>
    if d.isBusinessDayFI then d
    else rollForwardBusinessDay (d.addDays 1) fuel

/-- Määräaikalaki 5 § adjustment: if the due date / last day of a time limit falls on a
    public holiday, Independence Day, May Day, Christmas Eve, Midsummer Eve, or Saturday,
    the act may be performed on the first business day (*arkipäivä*) thereafter. -/
def adjustSection5 (d : Date) : Date :=
  rollForwardBusinessDay d 14

/-- Complete forward statutory deadline under Määräaikalaki 2, 3, and 5 §. -/
def statutoryDeadline (namedDay : Date) (limit : TimeLimitUnit) : Date :=
  adjustSection5 (rawForwardDeadline namedDay limit)

/-- Whether an action performed on `actionDate` is timely for a deadline ending on `dueDate`
    (Määräaikalaki 6 §: on or before the last day of the time limit). -/
def isTimely (actionDate dueDate : Date) : Bool :=
  decide (actionDate ≤ dueDate)

/-! ## Formal Properties of Määräaikalaki -/

/-- If `d` is already a Finnish business day, 5 § leaves it unchanged. -/
theorem adjustSection5_of_business_day (d : Date) (h : d.isBusinessDayFI = true) :
    adjustSection5 d = d := by
  unfold adjustSection5 rollForwardBusinessDay
  simp [h]

/-- Rolling forward preserves the business-day property once a business day is reached:
    idempotence of `adjustSection5` whenever its output is a business day. -/
theorem adjustSection5_idempotent (d : Date) (h : (adjustSection5 d).isBusinessDayFI = true) :
    adjustSection5 (adjustSection5 d) = adjustSection5 d :=
  adjustSection5_of_business_day (adjustSection5 d) h

/-- 3 § End-of-month clamping verified: Jan 31, 2026 + 1 month raw = Feb 28, 2026 (Sat),
    and 5 § extends it to Monday, March 2, 2026. -/
theorem jan31_2026_plus_one_month :
    rawForwardDeadline { year := 2026, month := 1, day := 31 } (.months 1) =
      { year := 2026, month := 2, day := 28 } ∧
    statutoryDeadline { year := 2026, month := 1, day := 31 } (.months 1) =
      { year := 2026, month := 3, day := 2 } := by
  decide

/-- 3 § Leap year check: Jan 31, 2024 + 1 month = Feb 29, 2024 (Thursday, business day). -/
theorem jan31_2024_leap_plus_one_month :
    statutoryDeadline { year := 2024, month := 1, day := 31 } (.months 1) =
      { year := 2024, month := 2, day := 29 } := by
  decide

/-- 5 § Christmas 2026 run: Dec 24 (Thu, Christmas Eve), Dec 25 (Fri), Dec 26 (Sat),
    Dec 27 (Sun) are all non-business days, so a deadline falling on Dec 24, 2026
    extends all the way to Monday, Dec 28, 2026. -/
theorem christmas_2026_extension :
    adjustSection5 { year := 2026, month := 12, day := 24 } =
      { year := 2026, month := 12, day := 28 } := by
  decide

/-- 5 § Independence Day 2026 (Dec 6, Sunday) extends to Monday, Dec 7, 2026. -/
theorem independence_day_2026_extension :
    adjustSection5 { year := 2026, month := 12, day := 6 } =
      { year := 2026, month := 12, day := 7 } := by
  decide

/-! ## Epoch-Exact 5 § Monotonicity & Least-Business-Day Theorems -/

/-- Epoch-day version of Määräaikalaki 5 § business-day roll-forward, enabling universal
    order-theoretic proofs without symbolic Gregorian inversion. -/
def rollForwardEpoch (z : Int) : Nat → Int
  | 0 => z
  | fuel + 1 =>
    if (Date.ofEpochDays z).isBusinessDayFI then z
    else rollForwardEpoch (z + 1) fuel

/-- Epoch-level Määräaikalaki 5 § adjustment. -/
def adjustSection5Epoch (z : Int) : Int :=
  rollForwardEpoch z 14

/-- Määräaikalaki 5 § NEVER moves a deadline earlier (`z ≤ rollForwardEpoch z fuel`). -/
theorem rollForwardEpoch_ge (z : Int) (fuel : Nat) :
    z ≤ rollForwardEpoch z fuel := by
  induction fuel generalizing z with
  | zero => exact Int.le_refl z
  | succ f ih =>
      unfold rollForwardEpoch
      split
      · exact Int.le_refl z
      · exact Int.le_trans (by omega) (ih (z + 1))

/-- Least-business-day upper bound: for ANY business day `b ≥ z`, rolling forward from `z`
    never overshoots `b`. -/
theorem rollForwardEpoch_le_of_business (z b : Int) (fuel : Nat)
    (hle : z ≤ b) (hb : (Date.ofEpochDays b).isBusinessDayFI = true) :
    rollForwardEpoch z fuel ≤ b := by
  induction fuel generalizing z with
  | zero => exact hle
  | succ f ih =>
      unfold rollForwardEpoch
      split
      · exact hle
      · next hnot =>
          have hne : z ≠ b := by
            intro heq
            subst heq
            exact hnot hb
          exact ih (z + 1) (by omega)

/-- Universal monotonicity of Määräaikalaki 5 § roll-forward whenever the later deadline
    lands on a business day. -/
theorem adjustSection5Epoch_mono {z₁ z₂ : Int} (hle : z₁ ≤ z₂)
    (hb : (Date.ofEpochDays (adjustSection5Epoch z₂)).isBusinessDayFI = true) :
    adjustSection5Epoch z₁ ≤ adjustSection5Epoch z₂ := by
  unfold adjustSection5Epoch at hb ⊢
  exact rollForwardEpoch_le_of_business z₁ (rollForwardEpoch z₂ 14) 14
    (Int.le_trans hle (rollForwardEpoch_ge z₂ 14)) hb

/-- Määräaikalaki 5 § never shortens a deadline (`z ≤ adjustSection5Epoch z`). -/
theorem adjustSection5Epoch_ge (z : Int) : z ≤ adjustSection5Epoch z :=
  rollForwardEpoch_ge z 14

/-- If an epoch date is already a business day, `adjustSection5Epoch` leaves it unchanged. -/
theorem adjustSection5Epoch_of_business (z : Int) (hb : (Date.ofEpochDays z).isBusinessDayFI = true) :
    adjustSection5Epoch z = z := by
  unfold adjustSection5Epoch rollForwardEpoch
  simp [hb]

end FinnishLaw.Procedural.Maaraaikalaki
