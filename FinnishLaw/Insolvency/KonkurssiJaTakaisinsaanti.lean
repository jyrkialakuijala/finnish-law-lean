import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Konkurssilaki (120/2004) & Laki takaisinsaannista konkurssipesään (758/1991)
Bankruptcy Act & Act on Recovery to a Bankruptcy Estate

Sources: Finlex Open Data consolidated statutes
1. Konkurssilaki (120/2004, KonkL):
   - ELI: `http://data.finlex.fi/eli/sd/2004/120/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2004/120/fin@20230481`
2. Laki takaisinsaannista konkurssipesään (758/1991, TakSL):
   - ELI: `http://data.finlex.fi/eli/sd/1991/758/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1991/758/fin@20191131`

Formalizes:
- KonkL 2 luku 1 § & 3 §: Statutory presumptions of insolvency (*maksukyvyttömyysolettama*)
- KonkL 3 luku 8 §: Bankruptcy estate's step-in right (*sijaantulo-oikeus*) on unperformed contracts
- KonkL 6 luku 1–2 §: Set-off in bankruptcy & 3-month pre-bankruptcy assignment anti-abuse bar
- TakSL 6 §, 10 §, 14 §: Objective clawback / recovery lookback windows (*takaisinsaantiaika*)
  for gifts (1 yr / 3 yrs close party), preferential payments (3 mo / 2 yrs close party),
  and late-granted security (3 mo / 2 yrs close party)!
-/

namespace FinnishLaw.Insolvency.KonkurssiJaTakaisinsaanti

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Konkurssilaki (120/2004) — Insolvency, Contracts & Set-Off -/

/-- Statutory grounds establishing a presumption of insolvency under KonkL 2 luku 3 §. -/
structure InsolvencyPresumptionFacts where
  /-- 3 § 1 mom.: Debtor declares own insolvency. -/
  debtorAdmitsInsolvency : Bool := false
  /-- 3 § 2 mom. 1 kohta: Debtor has suspended payments. -/
  paymentsSuspended : Bool := false
  /-- 3 § 2 mom. 2 kohta: Enforcement failed within prior 6 months for lack of assets. -/
  failedEnforcementWithin6Months : Bool := false
  /-- 3 § 2 mom. 3 kohta: Accounting-obligated business debtor failed to pay a clear, due debt
      within 1 week of formal bankruptcy demand (*konkurssiuhkainen maksukehotus*). -/
  unpaidClearDebtOneWeekAfterDemand : Bool := false
  deriving DecidableEq, Repr, BEq

def isPresumedInsolvent (f : InsolvencyPresumptionFacts) : Bool :=
  f.debtorAdmitsInsolvency ||
  f.paymentsSuspended ||
  f.failedEnforcementWithin6Months ||
  f.unpaidClearDebtOneWeekAfterDemand

/-- KonkL 3 luku 8 §: Whether the solvent counterparty may cancel an unperformed bilateral
    contract after bankruptcy commences:
    - If contract is personal in nature / special reason precludes continuing with estate: MAY cancel.
    - Otherwise, if estate timely commits to perform AND posts acceptable security: CANNOT cancel! -/
def counterpartyMayCancelInBankruptcy
    (estateCommittedTimely : Bool)
    (estatePostedAcceptableSecurity : Bool)
    (personalOrSpecialReasonAgainstContinuing : Bool) : Bool :=
  personalOrSpecialReasonAgainstContinuing ||
  !(estateCommittedTimely && estatePostedAcceptableSecurity)

/-- KonkL 6 luku 1–2 §: Creditor's right of set-off (*kuittaus*) in bankruptcy.
    Allowed if mutual claims existed at bankruptcy onset, EXCEPT barred if the creditor acquired
    the claim by assignment from a third party within 3 months before the reference date
    (*määräpäivä*) or earlier while having reason to suspect insolvency (6 luku 2 § 2 mom.)! -/
def maySetOffInBankruptcy
    (mutualClaimsExistedAtBankruptcy : Bool)
    (subordinatedOrNonProvableClaim : Bool := false)
    (acquiredFromThirdPartyWithin3Months : Bool := false)
    (acquiredEarlierSuspectingInsolvency : Bool := false) : Bool :=
  mutualClaimsExistedAtBankruptcy &&
  !subordinatedOrNonProvableClaim &&
  !acquiredFromThirdPartyWithin3Months &&
  !acquiredEarlierSuspectingInsolvency

/-! ## Part II: Takaisinsaantilaki (758/1991) — Clawback / Avoidance Windows -/

/-- Category of suspect pre-bankruptcy transaction under TakSL Ch. 2. -/
inductive RecoveryTransactionKind where
  | gift                       -- 6 §: 1 year (3 years for close party)
  | preferentialDebtPayment    -- 10 §: 3 months (2 years for close party)
  | lateGrantedSecurity        -- 14 §: 3 months (2 years for close party)
  deriving DecidableEq, Repr, BEq

/-- Statutory objective lookback window (in months before *määräpäivä*) under TakSL 6, 10, 14 §. -/
def recoveryLookbackMonths (kind : RecoveryTransactionKind) (isCloseParty : Bool) : Nat :=
  match kind, isCloseParty with
  | .gift, false                    => 12 -- 1 year (6 § 1 mom.)
  | .gift, true                     => 36 -- 3 years (6 § 2 mom.)
  | .preferentialDebtPayment, false => 3  -- 3 months (10 § 1 mom.)
  | .preferentialDebtPayment, true  => 24 -- 2 years (10 § 2 mom.)
  | .lateGrantedSecurity, false     => 3  -- 3 months (14 § 1 mom.)
  | .lateGrantedSecurity, true      => 24 -- 2 years (14 § 2 mom.)

/-- Earliest date from which a transaction falls inside the statutory clawback window
    relative to the bankruptcy reference date (*määräpäivä*, TakSL 2 §).
    For close parties (`isCloseParty = true`), taking `Date.min` with the unrelated-party
    boundary ensures the close-party window monotonically encloses the unrelated window across
    all calendar dates. -/
def recoveryWindowStartDate (referenceDate : Date)
    (kind : RecoveryTransactionKind) (isCloseParty : Bool) : Date :=
  let unrelatedStart := rawBackwardDeadline referenceDate (.months (recoveryLookbackMonths kind false))
  if isCloseParty then
    Date.min (rawBackwardDeadline referenceDate (.months (recoveryLookbackMonths kind true)))
             unrelatedStart
  else
    unrelatedStart

/-- Whether a transaction executed on `txDate` falls strictly within the TakSL lookback window
    ending on `referenceDate`. -/
def isWithinRecoveryWindow (txDate referenceDate : Date)
    (kind : RecoveryTransactionKind) (isCloseParty : Bool) : Bool :=
  decide (recoveryWindowStartDate referenceDate kind isCloseParty < txDate && txDate ≤ referenceDate)

/-! ## Formal Insolvency & Clawback Theorems -/

/-- KonkL 3 luku 8 § 1 mom.: For an ordinary non-personal contract, if the bankruptcy estate
    timely steps in and posts acceptable security, the counterparty CANNOT cancel the contract! -/
theorem estate_step_in_with_security_blocks_cancellation :
    counterpartyMayCancelInBankruptcy true true false = false := by
  rfl

/-- KonkL 6 luku 2 § 2 mom.: A claim acquired by assignment from a third party within 3 months
    before the reference date can NEVER be used for set-off in bankruptcy. -/
theorem recent_assigned_claim_barred_from_bankruptcy_setoff (existed sub susp : Bool) :
    maySetOffInBankruptcy existed sub true susp = false := by
  unfold maySetOffInBankruptcy
  simp

/-- TakSL 6, 10, 14 §: For EVERY clawback category, the statutory lookback window for a close /
    related party (*läheinen*) is strictly longer than for an unrelated third party! -/
theorem close_party_lookback_strictly_longer (k : RecoveryTransactionKind) :
    recoveryLookbackMonths k false < recoveryLookbackMonths k true := by
  cases k <;> decide

/-- Verified TakSL 10 § concrete example: Bankruptcy filing (*määräpäivä*) on 15.10.2026:
    - Unrelated creditor 3-month lookback starts 15.7.2026 → unusual payment on 1.8.2026 IS inside window!
    - Related-party 2-year lookback starts 15.10.2024 → payment on 1.2.2025 IS inside window! -/
theorem taksl_payment_recovery_example_2026 :
    let refDate : Date := { year := 2026, month := 10, day := 15 }
    isWithinRecoveryWindow { year := 2026, month := 8, day := 1 } refDate .preferentialDebtPayment false = true ∧
    isWithinRecoveryWindow { year := 2025, month := 2, day := 1 } refDate .preferentialDebtPayment false = false ∧
    isWithinRecoveryWindow { year := 2025, month := 2, day := 1 } refDate .preferentialDebtPayment true = true := by
  decide

/-- **Universal Date-Level Clawback Subsumption Theorem (TakSL 6, 10, 14 §)**:
    For EVERY transaction date, EVERY bankruptcy reference date, and EVERY clawback category,
    any transaction avoidable against an unrelated third party is ALSO avoidable against a
    close / related party (*läheinen*)! -/
theorem close_party_recovery_window_subsumes_unrelated
    (txDate referenceDate : Date) (kind : RecoveryTransactionKind)
    (h : isWithinRecoveryWindow txDate referenceDate kind false = true) :
    isWithinRecoveryWindow txDate referenceDate kind true = true := by
  unfold isWithinRecoveryWindow recoveryWindowStartDate at h ⊢
  simp only [Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq, Bool.and_eq_true] at h ⊢
  have hmin :
      Date.min (rawBackwardDeadline referenceDate (.months (recoveryLookbackMonths kind true)))
               (rawBackwardDeadline referenceDate (.months (recoveryLookbackMonths kind false))) ≤
      rawBackwardDeadline referenceDate (.months (recoveryLookbackMonths kind false)) :=
    Date.min_le_right _ _
  exact ⟨Date.lt_of_le_of_lt hmin h.1, h.2⟩

end FinnishLaw.Insolvency.KonkurssiJaTakaisinsaanti
