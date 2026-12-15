/-!
# Core Calendar Dates, Day-of-Week, and Finnish Public Holidays

Provides exact, decidable Gregorian calendar arithmetic and the statutory
Finnish holiday calendar used by `Laki säädettyjen määräaikain laskemisesta`
(150/1930, 5 §) and across Finnish administrative, civil, and labor law.
-/

namespace FinnishLaw.Core

/-- Gregorian leap year rule. -/
def isLeapYear (year : Int) : Bool :=
  (year % 4 == 0 && year % 100 != 0) || (year % 400 == 0)

/-- Number of days in a Gregorian month (`month` in 1..12). -/
def daysInMonth (year : Int) (month : Nat) : Nat :=
  match month with
  | 1 | 3 | 5 | 7 | 8 | 10 | 12 => 31
  | 4 | 6 | 9 | 11 => 30
  | 2 => if isLeapYear year then 29 else 28
  | _ => 0

/-- A calendar date in the proleptic Gregorian calendar. -/
structure Date where
  year  : Int
  month : Nat
  day   : Nat
  deriving DecidableEq, Repr, BEq

/-- Calendar validity predicate. -/
def Date.isValid (d : Date) : Bool :=
  1 ≤ d.month && d.month ≤ 12 && 1 ≤ d.day && d.day ≤ daysInMonth d.year d.month

/-- Format a date in ISO-8601 (`YYYY-MM-DD`) and Finnish (`D.M.YYYY`) styles. -/
def Date.formatFI (d : Date) : String :=
  s!"{d.day}.{d.month}.{d.year}"

/-- Convert a Gregorian date to civil days since 1970-01-01 (Howard Hinnant's exact algorithm). -/
def Date.toEpochDays (d : Date) : Int :=
  let y : Int := if d.month ≤ 2 then d.year - 1 else d.year
  let era : Int := (if y ≥ 0 then y else y - 399) / 400
  let yoe : Int := y - era * 400
  let m : Int := Int.ofNat d.month
  let doy : Int := (153 * (m + (if d.month > 2 then -3 else 9)) + 2) / 5 + Int.ofNat d.day - 1
  let doe : Int := yoe * 365 + yoe / 4 - yoe / 100 + doy
  era * 146097 + doe - 719468

/-- Convert civil days since 1970-01-01 back to a Gregorian `Date` (Howard Hinnant's algorithm). -/
def Date.ofEpochDays (z : Int) : Date :=
  let z' := z + 719468
  let era : Int := (if z' ≥ 0 then z' else z' - 146096) / 146097
  let doe : Int := z' - era * 146097
  let yoe : Int := (doe - doe / 1460 + doe / 36524 - doe / 146096) / 365
  let y : Int := yoe + era * 400
  let doy : Int := doe - (365 * yoe + yoe / 4 - yoe / 100)
  let mp : Int := (5 * doy + 2) / 153
  let d : Int := doy - (153 * mp + 2) / 5 + 1
  let m : Int := mp + (if mp < 10 then 3 else -9)
  let year : Int := y + (if m ≤ 2 then 1 else 0)
  { year := year, month := m.toNat, day := d.toNat }

/-- Add `n` days (positive or negative) to a date. -/
def Date.addDays (d : Date) (n : Int) : Date :=
  Date.ofEpochDays (d.toEpochDays + n)

/-- Difference in days `d₂ - d₁`. -/
def Date.daysBetween (d₁ d₂ : Date) : Int :=
  d₂.toEpochDays - d₁.toEpochDays

/-- Chronological comparison on dates (via exact epoch days). -/
instance : Ord Date where
  compare a b := compare a.toEpochDays b.toEpochDays

def Date.le (a b : Date) : Prop := a.toEpochDays ≤ b.toEpochDays
def Date.lt (a b : Date) : Prop := a.toEpochDays < b.toEpochDays

instance : LE Date where le := Date.le
instance : LT Date where lt := Date.lt

instance (a b : Date) : Decidable (a ≤ b) :=
  inferInstanceAs (Decidable (a.toEpochDays ≤ b.toEpochDays))

instance (a b : Date) : Decidable (a < b) :=
  inferInstanceAs (Decidable (a.toEpochDays < b.toEpochDays))

/-- Day of the week. -/
inductive DayOfWeek where
  | monday | tuesday | wednesday | thursday | friday | saturday | sunday
  deriving DecidableEq, Repr, BEq

/-- Day of week for a Gregorian date (`1970-01-01` was Thursday). -/
def Date.dayOfWeek (d : Date) : DayOfWeek :=
  -- (toEpochDays + 3) mod 7 in Euclidean modulo gives 0=Mon .. 6=Sun
  let idx := ((d.toEpochDays + 3) % 7 + 7) % 7
  match idx.toNat with
  | 0 => .monday
  | 1 => .tuesday
  | 2 => .wednesday
  | 3 => .thursday
  | 4 => .friday
  | 5 => .saturday
  | _ => .sunday

/-- Anonymous Gregorian Easter Sunday computus (Meeus/Jones/Butcher algorithm). -/
def easterSunday (year : Int) : Date :=
  let a := year % 19
  let b := year / 100
  let c := year % 100
  let d := b / 4
  let e := b % 4
  let f := (b + 8) / 25
  let g := (b - f + 1) / 3
  let h := (19 * a + b - d - g + 15) % 30
  let i := c / 4
  let k := c % 4
  let l := (32 + 2 * e + 2 * i - h - k) % 7
  let m := (a + 11 * h + 22 * l) / 451
  let month := (h + l - 7 * m + 114) / 31
  let day := ((h + l - 7 * m + 114) % 31) + 1
  { year := year, month := month.toNat, day := day.toNat }

/-- Midsummer Eve (*juhannusaatto*): Friday between June 19 and June 25. -/
def isMidsummerEve (d : Date) : Bool :=
  d.month == 6 && 19 ≤ d.day && d.day ≤ 25 && d.dayOfWeek == .friday

/-- Midsummer Day (*juhannuspäivä*): Saturday between June 20 and June 26. -/
def isMidsummerDay (d : Date) : Bool :=
  d.month == 6 && 20 ≤ d.day && d.day ≤ 26 && d.dayOfWeek == .saturday

/-- All Saints' Day (*pyhäinpäivä*): Saturday between Oct 31 and Nov 6. -/
def isAllSaintsDay (d : Date) : Bool :=
  d.dayOfWeek == .saturday &&
    ((d.month == 10 && d.day == 31) || (d.month == 11 && 1 ≤ d.day && d.day ≤ 6))

/-- Official Finnish statutory non-working / deadline-extending days under
    *Laki säädettyjen määräaikain laskemisesta* (150/1930) 5 §:
    - Sundays (*sunnuntai*) and Church holidays (*pyhäpäivä*): New Year's Day (1.1),
      Epiphany (6.1), Good Friday, Easter Sunday, Easter Monday, Ascension Day,
      Pentecost, Midsummer Day, All Saints' Day, Christmas Day (25.12), Boxing Day (26.12)
    - Independence Day (*itsenäisyyspäivä*, 6.12)
    - May Day (*vapunpäivä*, 1.5)
    - Christmas Eve (*jouluaatto*, 24.12) and Midsummer Eve (*juhannusaatto*)
    - Ordinary Saturdays (*arkilauantai*). -/
def Date.isNonBusinessDayFI (d : Date) : Bool :=
  let dow := d.dayOfWeek
  if dow == .saturday || dow == .sunday then
    true
  else if (d.month == 1 && d.day == 1)      -- Uudenvuodenpäivä
       || (d.month == 1 && d.day == 6)      -- Loppiainen
       || (d.month == 5 && d.day == 1)      -- Vapunpäivä
       || (d.month == 12 && d.day == 6)     -- Itsenäisyyspäivä
       || (d.month == 12 && d.day == 24)    -- Jouluaatto
       || (d.month == 12 && d.day == 25)    -- Joulupäivä
       || (d.month == 12 && d.day == 26)    -- Tapaninpäivä
       || isMidsummerEve d then
    true
  else
    let easter := (easterSunday d.year).toEpochDays
    let t := d.toEpochDays
    t == easter - 2       -- Pitkäperjantai (Good Friday)
      || t == easter + 1  -- Toinen pääsiäispäivä (Easter Monday)
      || t == easter + 39 -- Helatorstai (Ascension Day)

/-- Whether `d` is an official Finnish business day (*arkipäivä*) for statutory deadlines. -/
def Date.isBusinessDayFI (d : Date) : Bool :=
  !d.isNonBusinessDayFI

/-- Completed age in full years on `asOf` for someone born on `birthDate`. -/
def completedAgeYears (birthDate asOf : Date) : Int :=
  let raw := asOf.year - birthDate.year
  if asOf.month < birthDate.month || (asOf.month == birthDate.month && asOf.day < birthDate.day) then
    raw - 1
  else
    raw

/-! ## Sanity & Calendar Theorems -/

theorem epoch_1970_is_zero : ({ year := 1970, month := 1, day := 1 : Date }).toEpochDays = 0 := by
  decide

theorem epoch_1970_is_thursday : ({ year := 1970, month := 1, day := 1 : Date }).dayOfWeek = .thursday := by
  decide

theorem independence_day_2026_is_non_business :
    ({ year := 2026, month := 12, day := 6 : Date }).isNonBusinessDayFI = true := by
  decide

theorem easter_2026_exact :
    easterSunday 2026 = { year := 2026, month := 4, day := 5 } := by
  decide

theorem good_friday_2026_is_non_business :
    ({ year := 2026, month := 4, day := 3 : Date }).isNonBusinessDayFI = true := by
  decide

theorem leap_year_2024_feb29 :
    daysInMonth 2024 2 = 29 ∧ daysInMonth 2026 2 = 28 := by
  decide

end FinnishLaw.Core
