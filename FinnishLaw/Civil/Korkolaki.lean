import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Core.Money

/-!
# Korkolaki (633/1982) — Interest Act

Sources:
1. Finlex Open Data consolidated statute:
   - ELI: `http://data.finlex.fi/eli/sd/1982/633/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1982/633/fin@20200576`
2. Bank of Finland (Suomen Pankki) semi-annual official reference rate publications
   pursuant to Korkolaki 12 § & 12 a § (verified for 2024–2026).

Formalizes:
- 3 §: Return interest (*tuottokorko*): no interest before due date unless agreed; if agreed
  without specifying rate, reference rate applies.
- 4 §: General & consumer default interest (*viivästyskorko*) = reference rate + 7 percentage
  points (+700 bps), or higher contractual pre-maturity rate (capped at 180 days or court
  judgment for consumer credit per 4 § 2 mom.).
- 4 a §: Commercial transaction default interest (Act 30/2013) = reference rate + 8 percentage
  points (+800 bps), or higher contractual pre-maturity rate.
- 5–6 §: Commencement date of default interest (fixed due date vs 30 days after invoice).
- 12 §: Reference rate (*viitekorko*) = ECB main refinancing rate rounded UP to next 0.5% (50 bps).
-/

namespace FinnishLaw.Civil.Korkolaki

open FinnishLaw.Core

/-- Korkolaki 4 § 1 mom. margin: 7 percentage points = 700 basis points. -/
def generalDefaultMarginBps : BasisPoints := 700

/-- Korkolaki 4 a § 1 mom. margin (commercial contracts): 8 percentage points = 800 basis points. -/
def commercialDefaultMarginBps : BasisPoints := 800

/-- Korkolaki 4 § 2 mom. consumer credit higher-rate cap duration: 180 days. -/
def consumerHigherRateCapDays : Nat := 180

/-- Korkolaki 12 § statutory reference rate formula:
    ECB main refinancing operation rate (in basis points) rounded UP to the nearest
    half percentage point (50 basis points). -/
def referenceRateFromECB (ecbRateBps : BasisPoints) : BasisPoints :=
  roundUpToMultiple ecbRateBps 50

/-- Official Bank of Finland (Suomen Pankki) Korkolaki 12 § reference rate schedule
    for half-year periods 2024–2026 (in basis points). -/
def officialReferenceRateBps (year : Int) (isSecondHalf : Bool) : Option BasisPoints :=
  match year, isSecondHalf with
  | 2024, false => some 450  -- 1.1.–30.6.2024: 4.5 %
  | 2024, true  => some 450  -- 1.7.–31.12.2024: 4.5 %
  | 2025, false => some 350  -- 1.1.–30.6.2025: 3.5 %
  | 2025, true  => some 250  -- 1.7.–31.12.2025: 2.5 %
  | 2026, false => some 250  -- 1.1.–30.6.2026: 2.5 %
  | 2026, true  => some 250  -- 1.7.–31.12.2026: 2.5 %
  | _, _        => none

/-- Official reference rate on a specific calendar date (2024–2026). -/
def referenceRateOnDate (d : Date) : Option BasisPoints :=
  officialReferenceRateBps d.year (d.month ≥ 7)

/-- Type of obligation for selecting Korkolaki 4 § vs 4 a § default interest rules. -/
inductive DebtCategory where
  | generalOrConsumer
  | consumerCredit
  | commercialB2B -- Kaupallisten sopimusten maksuehdoista annettu laki (30/2013) 1 §
  deriving DecidableEq, Repr, BEq

/-- Applicable annual default interest rate (in basis points) on day `daysOverdue` of delay,
    given the statutory reference rate, optional agreed pre-maturity interest rate, and
    whether a court judgment has already been issued (relevant for 4 § 2 mom. consumer credit). -/
def applicableDefaultRateBps
    (cat : DebtCategory)
    (refRateBps : BasisPoints)
    (contractRateBps : Option BasisPoints := none)
    (daysOverdue : Nat := 1)
    (judgmentIssued : Bool := false) : BasisPoints :=
  let statutoryRate :=
    match cat with
    | .commercialB2B => refRateBps + commercialDefaultMarginBps
    | .generalOrConsumer | .consumerCredit => refRateBps + generalDefaultMarginBps
  match contractRateBps with
  | none => statutoryRate
  | some cRate =>
    if cRate ≤ statutoryRate then
      statutoryRate
    else
      match cat with
      | .consumerCredit =>
        -- 4 § 2 mom.: higher contractual rate applies at most 180 days or until court judgment
        if daysOverdue ≤ consumerHigherRateCapDays && !judgmentIssued then cRate
        else statutoryRate
      | .generalOrConsumer | .commercialB2B =>
        cRate

/-- Commencement date of default interest under Korkolaki 5–6 §.
    - 5 §: If binding due date was fixed in advance, from the due date.
    - 6 §: If no fixed due date, 30 days after creditor sent invoice/demand (and never earlier
      than actual receipt; for consumer debt, never earlier than notice of default rate). -/
def defaultInterestStartDate
    (fixedDueDate : Option Date)
    (invoiceSentDate : Date)
    (invoiceReceivedDate : Date)
    (isConsumerDebt : Bool := false)
    (rateNoticeGivenDate : Option Date := none) : Date :=
  match fixedDueDate with
  | some due => due
  | none =>
    let base := invoiceSentDate.addDays 30
    let afterReceipt := if base < invoiceReceivedDate then invoiceReceivedDate else base
    if isConsumerDebt then
      match rateNoticeGivenDate with
      | some noticeDate => if afterReceipt < noticeDate then noticeDate else afterReceipt
      | none => afterReceipt
    else
      afterReceipt

/-- Exact floor-rounded daily simple default interest in Euro cents for `principalCents`
    overdue for `overdueDays` at annual `annualRateBps` (Act/365 or Act/366 basis). -/
def accruedInterestCents
    (principalCents : NatCents)
    (annualRateBps : BasisPoints)
    (overdueDays : Nat)
    (daysInYear : Nat := 365) : NatCents :=
  (principalCents * annualRateBps * overdueDays) / (10000 * daysInYear)

/-! ## Formal Interest Act Theorems -/

/-- Korkolaki 12 §: The statutory reference rate is ALWAYS ≥ the underlying ECB rate. -/
theorem referenceRateFromECB_ge_ecb (ecbBps : BasisPoints) :
    ecbBps ≤ referenceRateFromECB ecbBps :=
  roundUpToMultiple_ge ecbBps 50 (by decide)

/-- Korkolaki 12 §: The statutory reference rate is ALWAYS an exact multiple of 0.5% (50 bps). -/
theorem referenceRateFromECB_multiple_of_half_pct (ecbBps : BasisPoints) :
    50 ∣ referenceRateFromECB ecbBps :=
  roundUpToMultiple_dvd ecbBps 50 (by decide)

/-- Korkolaki 4 § vs 4 a §: Without a higher contractual rate, commercial B2B default interest
    exceeds general/consumer default interest by exactly 1 percentage point (100 bps). -/
theorem commercial_rate_exceeds_general_by_100bps (refRateBps : BasisPoints) :
    applicableDefaultRateBps .commercialB2B refRateBps none =
    applicableDefaultRateBps .generalOrConsumer refRateBps none + 100 := by
  simp [applicableDefaultRateBps, commercialDefaultMarginBps, generalDefaultMarginBps]

/-- Korkolaki 4 § 2 mom.: After 180 overdue days on a consumer credit debt, even a high
    contractual pre-maturity rate drops back to the statutory rate `refRate + 7%`. -/
theorem consumer_credit_cap_after_180_days (refRateBps cRate : BasisPoints) (d : Nat)
    (hd : 180 < d) :
    applicableDefaultRateBps .consumerCredit refRateBps (some cRate) d false =
      refRateBps + 700 := by
  have hnot : ¬ (d ≤ 180) := by omega
  simp [applicableDefaultRateBps, generalDefaultMarginBps, consumerHigherRateCapDays, hnot]

/-- Monotonicity of accrued default interest in overdue days. -/
theorem accruedInterest_mono_days (p r : Nat) {d₁ d₂ : Nat} (h : d₁ ≤ d₂) (y : Nat) :
    accruedInterestCents p r d₁ y ≤ accruedInterestCents p r d₂ y := by
  unfold accruedInterestCents
  exact Nat.div_le_div_right (Nat.mul_le_mul_left (p * r) h)

/-- Verified 2026 official rates (Suomen Pankki):
    Reference rate = 2.5% (250 bps), general default = 9.5% (950 bps),
    commercial B2B default = 10.5% (1050 bps). -/
theorem rates_2026_verified :
    officialReferenceRateBps 2026 false = some 250 ∧
    officialReferenceRateBps 2026 true = some 250 ∧
    applicableDefaultRateBps .generalOrConsumer 250 = 950 ∧
    applicableDefaultRateBps .commercialB2B 250 = 1050 := by
  decide

/-! ## Checked Korkolaki 6 § 2 mom. Consumer Notice Gate & Exact Multi-Period Rational Accrual -/

/-- Outcome of Korkolaki 5–6 § default-interest start date calculation, preventing silent
    interest accrual on a consumer debt that lacks mandatory statutory default-rate notice
    (Korkolaki 6 § 2 mom.). -/
inductive InterestStartOutcome where
  | startsOn (startDate : Date)
  | blockedMissingConsumerNotice -- Korkolaki 6 § 2 mom.: no default interest until rate notice given
  deriving DecidableEq, Repr, BEq

/-- Checked default-interest start date under Korkolaki 5–6 §:
    for a non-fixed-due-date consumer debt, if the creditor has NOT provided the mandatory
    statutory notice of default-interest liability and rate (`rateNoticeGivenDate = none`),
    returns `.blockedMissingConsumerNotice` instead of starting interest! -/
def defaultInterestStartDateChecked
    (fixedDueDate : Option Date)
    (invoiceSentDate : Date)
    (invoiceReceivedDate : Date)
    (isConsumerDebt : Bool := false)
    (rateNoticeGivenDate : Option Date := none) : InterestStartOutcome :=
  match fixedDueDate with
  | some due => .startsOn due
  | none =>
    let base := invoiceSentDate.addDays 30
    let afterReceipt := Date.max base invoiceReceivedDate
    if isConsumerDebt then
      match rateNoticeGivenDate with
      | none            => .blockedMissingConsumerNotice
      | some noticeDate => .startsOn (Date.max afterReceipt noticeDate)
    else
      .startsOn afterReceipt

/-- **Korkolaki 6 § 2 mom. Consumer Protection Theorem**: A consumer invoice without a fixed
    due date NEVER starts accruing default interest if mandatory default-rate notice was omitted. -/
theorem unnotified_consumer_debt_blocks_default_interest (sent recv : Date) :
    defaultInterestStartDateChecked none sent recv true none = .blockedMissingConsumerNotice := by
  rfl

/-- A single day-count sub-period of default interest with a positive year-basis proof
    (`daysInYearPos : 0 < daysInYear`), making division by zero unrepresentable. -/
structure InterestPeriod where
  overdueDays : Nat
  annualRateBps : BasisPoints
  daysInYear : Nat := 365
  daysInYearPos : 0 < daysInYear := by decide
  deriving Repr

/-- Exact unrounded rational default interest (in Euro cents) accrued during one `InterestPeriod`:
    `(principal * rateBps * days) / (10000 * daysInYear)`. -/
def periodInterestRat (principalCents : NatCents) (p : InterestPeriod) : NonNegRat :=
  NonNegRat.ofFraction
    (principalCents * p.annualRateBps * p.overdueDays)
    (10000 * p.daysInYear)
    (Nat.mul_pos (by decide) p.daysInYearPos)

/-- Exact unrounded rational sum of default interest across arbitrarily many semi-annual
    reference-rate periods or 180-day consumer cap transitions (zero intermediate truncation!). -/
def accrueInterestPeriodsRat (principalCents : NatCents) (periods : List InterestPeriod) : NonNegRat :=
  NonNegRat.sum (periods.map (periodInterestRat principalCents))

/-- Final default interest in integer Euro cents rounded ONCE at the end under `mode`. -/
def accrueInterestPeriodsCents (principalCents : NatCents) (periods : List InterestPeriod)
    (mode : RoundingMode := .floor) : NatCents :=
  (accrueInterestPeriodsRat principalCents periods).toNat mode

/-- Verified 2025 semi-annual transition (H1 10.5% for 90 days + H2 9.5% for 90 days on 10,000 €
    commercial B2B debt, Act/365):
    exact total = `1000000 * (1050*90 + 950*90) / 3650000 = 180000000000 / 3650000 = 49315.068...`
    cents = **493.15 €**, whereas rounding each period separately loses a cent (`25890 + 23424 = 49314`)! -/
theorem multi_period_rational_avoids_truncation_drift :
    let pH1 : InterestPeriod := { overdueDays := 90, annualRateBps := 1050, daysInYear := 365 }
    let pH2 : InterestPeriod := { overdueDays := 90, annualRateBps := 950,  daysInYear := 365 }
    accrueInterestPeriodsCents (euros 10000) [pH1, pH2] .floor = 49315 ∧
    accruedInterestCents (euros 10000) 1050 90 365 +
      accruedInterestCents (euros 10000) 950 90 365 = 49314 := by
  decide

end FinnishLaw.Civil.Korkolaki
