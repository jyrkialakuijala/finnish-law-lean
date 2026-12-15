import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Työsopimuslaki (55/2001) — Employment Contracts Act

Source: Finlex Open Data consolidated statute (reflecting 2025/2026 reforms!)
- ELI: `http://data.finlex.fi/eli/sd/2001/55/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/2001/55/fin@20260412`
- Notable 2026 amendment: L 22.12.2025/1390 (effective 1.1.2026) repealed 7 luku 1 § and
  amended 7 luku 2 § (*asiallinen syy* for individual termination).

Formalizes:
- Ch. 1, 4 §: Trial period (*koeaika*): max 6 months, fixed-term cap ≤ half of contract duration,
  prohibition on discriminatory or inappropriate trial-period cancellation
- Ch. 6, 2–3 §: Statutory notice periods (*irtisanomisajat*) for employer and employee,
  6-month contractual ceiling, and employee-protective asymmetry rule
- Ch. 7, 2–3 §: Individual (*henkilöön liittyvät*, 2026 reform) and collective/financial
  (*taloudelliset ja tuotannolliset*) termination grounds
- Ch. 8, 1–2 §: Summary cancellation (*purkaminen*) and the 14-day lapse rule
-/

namespace FinnishLaw.Labor.Tyosopimuslaki

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Chapter 1, 4 §: Trial Period (*Koeaika*) -/

/-- Maximum statutory trial period in days (approximating 6 months as 180 days for exact
    proportional fixed-term comparisons; exact calendar end date uses `TimeLimitUnit.months 6`). -/
def maxTrialPeriodDays : Nat := 180

/-- Maximum permissible trial period (in days) for an employment contract under TSL 1 luku 4 §:
    - Indefinite contract: at most 6 months (180 days)
    - Fixed-term contract of `fixedDurationDays`: at most `min (fixedDurationDays / 2) 180`
    (with agency-work duration subtracted if rehired into user enterprise, 1 luku 4 § 3 mom.). -/
def maxPermissibleTrialDays (fixedDurationDays : Option Nat) (priorAgencyDays : Nat := 0) : Nat :=
  let baseMax :=
    match fixedDurationDays with
    | none => maxTrialPeriodDays
    | some dur => min (dur / 2) maxTrialPeriodDays
  baseMax - priorAgencyDays

/-- Whether an agreed trial period duration is legally valid under TSL 1 luku 4 §. -/
def isTrialPeriodValid (agreedDays : Nat) (fixedDurationDays : Option Nat)
    (priorAgencyDays : Nat := 0) : Bool :=
  agreedDays ≤ maxPermissibleTrialDays fixedDurationDays priorAgencyDays

/-- Whether cancellation during the trial period is lawful (TSL 1 luku 4 § 4 mom.):
    forbidden on discriminatory or otherwise inappropriate grounds relative to the purpose
    of the trial period. -/
def isTrialCancellationLawful (withinTrialPeriod : Bool)
    (discriminatoryOrInappropriate : Bool) : Bool :=
  withinTrialPeriod && !discriminatoryOrInappropriate

/-! ## Chapter 6, 2–3 §: Notice Periods (*Irtisanomisajat*) -/

/-- Standardized notice period representation supporting exact TSL 6 luku 2–3 § durations
    (14 days, or `m` calendar months) and an ordinal day-equivalent for monotonicity comparisons. -/
inductive NoticePeriod where
  | days (d : Nat)
  | months (m : Nat)
  deriving DecidableEq, Repr, BEq

/-- Convert a `NoticePeriod` to comparable day-units (1 month = 30 days for statutory ordering,
    where 14 days < 1 month < 2 months < 4 months < 6 months). -/
def NoticePeriod.toComparableDays : NoticePeriod → Nat
  | .days d   => d
  | .months m => 30 * m

/-- Convert a `NoticePeriod` to a `TimeLimitUnit` for exact calendar end-date calculation. -/
def NoticePeriod.toTimeLimitUnit : NoticePeriod → TimeLimitUnit
  | .days d   => .days d
  | .months m => .months m

/-- Statutory employer notice period under TSL 6 luku 3 § 1 mom., given uninterrupted
    employment duration in completed full days (using 365-day year thresholds:
    ≤ 1 yr → 14 d; ≤ 4 yrs → 1 mo; ≤ 8 yrs → 2 mo; ≤ 12 yrs → 4 mo; > 12 yrs → 6 mo). -/
def employerStatutoryNotice (tenureYearsCeil : Nat) : NoticePeriod :=
  if tenureYearsCeil ≤ 1 then .days 14
  else if tenureYearsCeil ≤ 4 then .months 1
  else if tenureYearsCeil ≤ 8 then .months 2
  else if tenureYearsCeil ≤ 12 then .months 4
  else .months 6

/-- Statutory employee notice period under TSL 6 luku 3 § 2 mom.:
    ≤ 5 years → 14 days; > 5 years → 1 month. -/
def employeeStatutoryNotice (tenureYearsCeil : Nat) : NoticePeriod :=
  if tenureYearsCeil ≤ 5 then .days 14
  else .months 1

/-- TSL 6 luku 2 § 2 mom.: Any agreed notice period longer than 6 months (180 comparable days)
    is automatically capped at 6 months. -/
def capNoticeAtSixMonths (p : NoticePeriod) : NoticePeriod :=
  if p.toComparableDays > 180 then .months 6 else p

/-- TSL 6 luku 2 § 2–3 mom.: Effective contractual notice periods for `(employer, employee)`:
    1. Both are capped at 6 months.
    2. If employer's agreed notice period is shorter than employee's, the employee is entitled
       to observe the employer's shorter notice period. -/
def effectiveAgreedNotice (agreedEmployer agreedEmployee : NoticePeriod) :
    NoticePeriod × NoticePeriod :=
  let emp := capNoticeAtSixMonths agreedEmployer
  let ee := capNoticeAtSixMonths agreedEmployee
  let effEe := if emp.toComparableDays < ee.toComparableDays then emp else ee
  (emp, effEe)

/-! ## Chapter 7 (2–3 §, 2026 Reform L 1390/2025) & Chapter 8 (1–2 §): Termination & Cancellation -/

/-- Individual termination grounds under TSL 7 luku 2 § (as amended by L 22.12.2025/1390,
    effective 1.1.2026: *työntekijän henkilöön liittyvä asiallinen syy*). -/
structure IndividualTerminationFacts where
  /-- Proper reason (*asiallinen syy*) established in overall assessment (7 luku 2 § 1–2 mom.). -/
  properReasonEstablished : Bool
  /-- Discriminatory ground (strictly prohibited by 7 luku 2 § 1 mom. & Equality/Non-Discrimination Acts). -/
  discriminatory : Bool
  /-- Prior warning given where required, unless breach is so serious warning is unnecessary. -/
  warningGivenOrUnnecessary : Bool
  deriving DecidableEq, Repr, BEq

def isIndividualTerminationLawful (f : IndividualTerminationFacts) : Bool :=
  f.properReasonEstablished && !f.discriminatory && f.warningGivenOrUnnecessary

/-- Collective / financial and production-related termination grounds under TSL 7 luku 3–4 §. -/
structure CollectiveTerminationFacts where
  workSubstantiallyAndPermanentlyReduced : Bool
  canRelocateOrRetrainEmployee : Bool
  discriminatoryOrShamHire : Bool
  deriving DecidableEq, Repr, BEq

def isCollectiveTerminationLawful (f : CollectiveTerminationFacts) : Bool :=
  f.workSubstantiallyAndPermanentlyReduced &&
  !f.canRelocateOrRetrainEmployee &&
  !f.discriminatoryOrShamHire

/-- Summary cancellation (*työsopimuksen purkaminen*, TSL 8 luku 1–2 §):
    requires an extremely weighty reason (*erittäin painava syy*) and must be exercised
    within 14 days of learning of the ground (8 luku 2 § 1 mom.). -/
def summaryCancellationDeadlineDays : Nat := 14

def isSummaryCancellationLawful (extremelyWeightyReason : Bool)
    (daysSinceGroundKnown : Nat) : Bool :=
  extremelyWeightyReason && daysSinceGroundKnown ≤ summaryCancellationDeadlineDays

/-! ## Formal Labor Law Theorems -/

/-- TSL 6 luku 3 §: Employer's statutory notice period is monotonically non-decreasing
    in length of employment. -/
theorem employer_notice_monotone {y₁ y₂ : Nat} (h : y₁ ≤ y₂) :
    (employerStatutoryNotice y₁).toComparableDays ≤
      (employerStatutoryNotice y₂).toComparableDays := by
  unfold employerStatutoryNotice
  by_cases h1 : y₁ ≤ 1 <;> by_cases h2 : y₁ ≤ 4 <;> by_cases h3 : y₁ ≤ 8 <;> by_cases h4 : y₁ ≤ 12 <;>
  by_cases k1 : y₂ ≤ 1 <;> by_cases k2 : y₂ ≤ 4 <;> by_cases k3 : y₂ ≤ 8 <;> by_cases k4 : y₂ ≤ 12 <;>
  simp [h1, h2, h3, h4, k1, k2, k3, k4, NoticePeriod.toComparableDays] <;> omega

/-- TSL 6 luku 3 §: For EVERY tenure, the employer's statutory notice period is always
    greater than or equal to the employee's statutory notice period. -/
theorem employer_notice_ge_employee_notice (y : Nat) :
    (employeeStatutoryNotice y).toComparableDays ≤
      (employerStatutoryNotice y).toComparableDays := by
  unfold employeeStatutoryNotice employerStatutoryNotice
  by_cases h1 : y ≤ 1 <;> by_cases h4 : y ≤ 4 <;> by_cases h5 : y ≤ 5 <;>
  by_cases h8 : y ≤ 8 <;> by_cases h12 : y ≤ 12 <;>
  simp [h1, h4, h5, h8, h12, NoticePeriod.toComparableDays] <;> omega

/-- TSL 6 luku 2 § 3 mom.: Under the statutory asymmetry protection, the employee's effective
    notice period NEVER exceeds the employer's effective notice period. -/
theorem effective_employee_notice_le_employer (agreedEmp agreedEe : NoticePeriod) :
    (effectiveAgreedNotice agreedEmp agreedEe).2.toComparableDays ≤
      (effectiveAgreedNotice agreedEmp agreedEe).1.toComparableDays := by
  unfold effectiveAgreedNotice
  dsimp only
  split
  · exact Nat.le_refl _
  · omega

/-- TSL 6 luku 2 § 2 mom.: Capping any notice period at 6 months guarantees ≤ 180 comparable days. -/
theorem capNoticeAtSixMonths_le_180 (p : NoticePeriod) :
    (capNoticeAtSixMonths p).toComparableDays ≤ 180 := by
  unfold capNoticeAtSixMonths
  split
  · decide
  · omega

/-- TSL 1 luku 4 § 2 mom.: For any fixed-term contract, the maximum permissible trial period
    never exceeds 6 months (180 days) AND never exceeds half of the fixed-term duration. -/
theorem fixed_term_trial_bounds (dur prior : Nat) :
    maxPermissibleTrialDays (some dur) prior ≤ 180 ∧
    maxPermissibleTrialDays (some dur) prior ≤ dur / 2 := by
  simp only [maxPermissibleTrialDays, maxTrialPeriodDays]
  omega

/-- TSL 8 luku 2 §: Summary cancellation right lapses strictly after 14 days from knowledge. -/
theorem summary_cancellation_lapses_after_14_days (ewr : Bool) (d : Nat) (h : 14 < d) :
    isSummaryCancellationLawful ewr d = false := by
  unfold isSummaryCancellationLawful summaryCancellationDeadlineDays
  have hnot : ¬ (d ≤ 14) := by omega
  simp [hnot]

end FinnishLaw.Labor.Tyosopimuslaki
