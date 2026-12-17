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

/-! ## Multi-Version Temporal Formalization (Pre-2026 vs. Post-2026 L 1390/2025) & Calendar-Exact Rules -/

/-- Effective date of the TSL 7 luku 2 § individual termination reform (*L 22.12.2025/1390*):
    `1.1.2026` (shifting from *asiallinen ja painava syy* to *asiallinen syy*). -/
def tsl2026ReformDate : Date := { year := 2026, month := 1, day := 1 }

/-- Factual elements for individual termination supporting BOTH pre-2026 (*asiallinen ja painava syy*)
    and post-2026 (*asiallinen syy*) temporal regimes. -/
structure IndividualTerminationFactsV2 where
  properReasonEstablished : Bool
  /-- Required before 1.1.2026 (original TSL 55/2001 7:1–2 §); removed by L 1390/2025. -/
  weightyReasonEstablished : Bool
  discriminatory : Bool
  warningGivenOrUnnecessary : Bool
  deriving DecidableEq, Repr, BEq

/-- Pre-2026 TSL 7:1–2 § rule: requires BOTH proper AND weighty reason (*asiallinen ja painava syy*). -/
def pre2026IndividualRule (f : IndividualTerminationFactsV2) : Bool :=
  f.properReasonEstablished && f.weightyReasonEstablished &&
  !f.discriminatory && f.warningGivenOrUnnecessary

/-- Post-2026 TSL 7:2 § rule (L 1390/2025): requires proper reason (*asiallinen syy*). -/
def post2026IndividualRule (f : IndividualTerminationFactsV2) : Bool :=
  f.properReasonEstablished && !f.discriminatory && f.warningGivenOrUnnecessary

/-- Multi-version statutory rule for TSL 7 luku 2 § using `Core.Versioned`. -/
def tslIndividualTerminationVersioned : Versioned (IndividualTerminationFactsV2 → Bool) := {
  baseline := {
    effectiveFrom := { year := 2001, month := 6, day := 1 }
    amendingStatute := "55/2001"
    rule := pre2026IndividualRule
  }
  amendments := [
    { effectiveFrom := tsl2026ReformDate
      amendingStatute := "1390/2025"
      rule := post2026IndividualRule }
  ]
}

/-- Evaluate TSL 7 luku 2 § individual termination lawfulness as in force on `noticeDate`. -/
def isIndividualTerminationLawfulOn (noticeDate : Date) (f : IndividualTerminationFactsV2) : Bool :=
  (tslIndividualTerminationVersioned.evalOn noticeDate).rule f

/-- **Amendment-Impact Theorem 1 (Monotonic Preservation)**: Every individual termination
    lawful before the 2026 reform (`d₁ < 1.1.2026`) remains lawful under the post-2026
    regime (`1.1.2026 ≤ d₂`) — L 1390/2025 never invalidates previously lawful terminations. -/
theorem reform2026_preserves_lawful_terminations
    (d₁ d₂ : Date) (f : IndividualTerminationFactsV2)
    (hpre : d₁ < tsl2026ReformDate)
    (hpost : tsl2026ReformDate ≤ d₂)
    (hlawful : isIndividualTerminationLawfulOn d₁ f = true) :
    isIndividualTerminationLawfulOn d₂ f = true := by
  have h1 : decide (tsl2026ReformDate ≤ d₁) = false := by
    rw [decide_eq_false_iff_not]
    intro hle
    have ha : d₁.toEpochDays < tsl2026ReformDate.toEpochDays := hpre
    have hb : tsl2026ReformDate.toEpochDays ≤ d₁.toEpochDays := hle
    omega
  have h2 : decide (tsl2026ReformDate ≤ d₂) = true := by
    rw [decide_eq_true_eq]
    exact hpost
  unfold isIndividualTerminationLawfulOn tslIndividualTerminationVersioned Versioned.evalOn at hlawful ⊢
  dsimp only [List.foldl] at hlawful ⊢
  rw [h1] at hlawful
  rw [h2]
  cases f with
  | mk p w disc warn =>
      simp [pre2026IndividualRule, post2026IndividualRule] at hlawful ⊢
      exact ⟨⟨hlawful.1.1.1, hlawful.1.2⟩, hlawful.2⟩

/-- **Amendment-Impact Theorem 2 (Discrimination Invariant Preservation)**: Discriminatory
    individual termination remains strictly unlawful on EVERY date (both before and after
    L 1390/2025). -/
theorem reform2026_preserves_discrimination_ban (noticeDate : Date)
    (f : IndividualTerminationFactsV2) (hdisc : f.discriminatory = true) :
    isIndividualTerminationLawfulOn noticeDate f = false := by
  unfold isIndividualTerminationLawfulOn tslIndividualTerminationVersioned Versioned.evalOn
  dsimp only [List.foldl]
  cases h : decide (tsl2026ReformDate ≤ noticeDate) with
  | false => simp [pre2026IndividualRule, hdisc]
  | true  => simp [post2026IndividualRule, hdisc]

/-- Concrete transition witness on `31.12.2025` vs `1.1.2026`: a proper but non-weighty ground
    transitions from unlawful to lawful exactly on the effective date of L 1390/2025. -/
theorem reform2026_transition_witness :
    let f : IndividualTerminationFactsV2 := {
      properReasonEstablished := true
      weightyReasonEstablished := false
      discriminatory := false
      warningGivenOrUnnecessary := true
    }
    isIndividualTerminationLawfulOn { year := 2025, month := 12, day := 31 } f = false ∧
    isIndividualTerminationLawfulOn { year := 2026, month := 1, day := 1 } f = true := by
  decide

/-- Calendar-exact TSL 1 luku 4 § maximum trial period end date:
    - Indefinite contract: exact 6 Gregorian months from `startDate` (`shiftMonthsClamped startDate 6`)
      minus any `priorAgencyDays` (1:4 § 3 mom.).
    - Fixed-term contract ending on `fixedEnd`: earlier of exact 6 Gregorian months and half the
      contract's calendar duration, minus `priorAgencyDays`. -/
def maxTrialEndDate (startDate : Date) (fixedEndDate : Option Date)
    (priorAgencyDays : Nat := 0) : Date :=
  let sixMonthsEnd := shiftMonthsClamped startDate 6
  let baseEnd :=
    match fixedEndDate with
    | none => sixMonthsEnd
    | some fixedEnd =>
        let dur := (Date.daysBetween startDate fixedEnd).toNat
        let halfEnd := startDate.addDays (Int.ofNat (dur / 2))
        Date.min sixMonthsEnd halfEnd
  baseEnd.addDays (- Int.ofNat priorAgencyDays)

/-- Calendar-exact TSL 1 luku 4 § trial period validity check (properly accepting 181–184 day
    6-month Gregorian spans such as Jan 1 to Jul 1). -/
def isTrialPeriodValidOn (startDate trialEndDate : Date)
    (fixedEndDate : Option Date := none) (priorAgencyDays : Nat := 0) : Bool :=
  decide (startDate ≤ trialEndDate && trialEndDate ≤ maxTrialEndDate startDate fixedEndDate priorAgencyDays)

/-- Verified calendar-exact 6-month trial period: Jan 1, 2026 → Jul 1, 2026 is 181 days,
    which IS lawful under TSL 1:4 § 1 mom. (resolving the 180-day approximation limitation). -/
theorem jan1_to_jul1_2026_valid_calendar_trial :
    isTrialPeriodValidOn
      { year := 2026, month := 1, day := 1 }
      { year := 2026, month := 7, day := 1 } none 0 = true ∧
    Date.daysBetween { year := 2026, month := 1, day := 1 } { year := 2026, month := 7, day := 1 } = 181 := by
  decide

/-- Calendar-exact TSL 8 luku 2 § 1 mom. summary cancellation deadline incorporating
    Määräaikalaki (150/1930) 5 § weekend/holiday roll-forward. -/
def summaryCancellationDeadlineOn (groundKnownDate : Date) : Date :=
  statutoryDeadline groundKnownDate (.days summaryCancellationDeadlineDays)

/-- Calendar-exact TSL 8 luku 1–2 § summary cancellation check with Määräaikalaki 5 § support. -/
def isSummaryCancellationLawfulOn (extremelyWeightyReason : Bool)
    (groundKnownDate cancellationDate : Date) : Bool :=
  extremelyWeightyReason &&
    decide (groundKnownDate ≤ cancellationDate) &&
    isTimely cancellationDate (summaryCancellationDeadlineOn groundKnownDate)

/-- Verified Määräaikalaki 5 § extension for TSL 8:2 §: ground learned on 10.12.2026 has raw
    day 14 on Christmas Eve (24.12.2026), extending lawfully to Monday 28.12.2026 (day 18)! -/
theorem summary_cancellation_dec10_2026_extends_past_christmas :
    summaryCancellationDeadlineOn { year := 2026, month := 12, day := 10 } =
      { year := 2026, month := 12, day := 28 } ∧
    isSummaryCancellationLawfulOn true
      { year := 2026, month := 12, day := 10 }
      { year := 2026, month := 12, day := 28 } = true ∧
    isSummaryCancellationLawfulOn true
      { year := 2026, month := 12, day := 10 }
      { year := 2026, month := 12, day := 29 } = false := by
  decide

end FinnishLaw.Labor.Tyosopimuslaki
