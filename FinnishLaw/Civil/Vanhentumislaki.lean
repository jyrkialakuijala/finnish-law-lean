import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Laki velan vanhentumisesta (728/2003) — Vanhentumislaki (VanhL)
Act on the Limitation of Debts

Source: Finlex Open Data consolidated statute
- ELI: `http://data.finlex.fi/eli/sd/2003/728/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/2003/728/fin@20160324`

Formalizes the general limitation regime governing Finnish contractual claims,
damages claims, judgments, and set-off:
- 4 §: General 3-year limitation period (*yleinen vanhentumisaika*)
- 7 § 2 mom.: 10-year absolute secondary cutoff from breach/harmful event for damages
  (excluding personal injury and environmental damage)
- 8 §: 10-year period for indefinite/conditional debts until due, then 3 years from due date
- 13 §: Effect of interruption (*katkaiseminen*) — fresh period of same length;
  5 years after a final court judgment (*lainvoimainen tuomio*) or enforceable title
- 13 a §: Non-interruptible final statutory limitation (*lopullinen vanhentuminen*) for
  natural-person contractual monetary debts: 20 years (or 25 years if creditor is a
  natural person) from due date!
- 15 §: Surviving set-off right (*kuittaus*) for time-barred claims when mutual set-off
  conditions existed before limitation OR claims arise from the same legal relationship!
-/

namespace FinnishLaw.Civil.Vanhentumislaki

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-- Statutory limitation constants (VanhL §§ 4, 7, 8, 13, 13 a). -/
def generalLimitationYears : Nat := 3            -- 4 §
def judgmentLimitationYears : Nat := 5           -- 13 § 2 mom.
def secondaryMaxLimitationYears : Nat := 10      -- 7 § 2 mom. & 8 § 1 mom.
def finalLimitationOrgCreditorYears : Nat := 20  -- 13 a § (creditor = legal entity)
def finalLimitationNatCreditorYears : Nat := 25  -- 13 a § (creditor = natural person)

/-- Type of limitation period currently running on a debt. -/
inductive DebtLimitationBasis where
  | generalContractOrDamages    -- 4 §: 3 years
  | finalJudgmentOrTitle        -- 13 § 2 mom.: 5 years
  | indefiniteNotYetDue         -- 8 § 1 mom.: 10 years
  deriving DecidableEq, Repr, BEq

/-- Base interruptible limitation period length in years under VanhL §§ 4, 8, 13. -/
def baseLimitationYears : DebtLimitationBasis → Nat
  | .generalContractOrDamages => generalLimitationYears
  | .finalJudgmentOrTitle     => judgmentLimitationYears
  | .indefiniteNotYetDue      => secondaryMaxLimitationYears

/-- Next ordinary limitation expiry date after `lastStartOrInterruptionDate`
    (VanhL 4, 8, 13 § + Määräaikalaki 3 & 5 §). -/
def ordinaryLimitationDate (basis : DebtLimitationBasis) (lastStartOrInterruption : Date) : Date :=
  statutoryDeadline lastStartOrInterruption (.years (baseLimitationYears basis))

/-- Non-interruptible final limitation expiry date under VanhL 13 a § for a natural person's
    contractual monetary debt (20 years from due date; 25 years if creditor is a natural person). -/
def finalLimitationDate13a (originalDueDate : Date) (creditorIsNaturalPerson : Bool) : Date :=
  let yrs := if creditorIsNaturalPerson then finalLimitationNatCreditorYears
             else finalLimitationOrgCreditorYears
  statutoryDeadline originalDueDate (.years yrs)

/-- Full debt limitation state evaluation on `evalDate`. -/
structure DebtLimitationRecord where
  basis : DebtLimitationBasis
  /-- Original due date (for 13 a § final limitation of natural-person contractual money debts). -/
  originalDueDate : Date
  /-- Most recent start date or valid interruption date (10–11 §, 13 §). -/
  lastStartOrInterruption : Date
  /-- Whether debtor is a natural person and debt is a contractual monetary debt (13 a §). -/
  naturalPersonContractMoneyDebt : Bool := false
  /-- Whether creditor is a natural person (25 yrs instead of 20 yrs under 13 a §). -/
  creditorIsNaturalPerson : Bool := false
  /-- For damages claims (7 § 2 mom.): event date + whether exempt (personal injury / environment). -/
  damagesEventDate : Option Date := none
  damagesExemptFrom10YearCap : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Whether the debt has expired (*vanhentunut*) on `evalDate` under VanhL §§ 4, 7, 8, 13, 13 a. -/
def isDebtTimeBarred (r : DebtLimitationRecord) (evalDate : Date) : Bool :=
  let ordinaryExpired := ordinaryLimitationDate r.basis r.lastStartOrInterruption < evalDate
  let final13aExpired :=
    r.naturalPersonContractMoneyDebt &&
    (finalLimitationDate13a r.originalDueDate r.creditorIsNaturalPerson < evalDate)
  let secondary7Expired :=
    match r.damagesEventDate with
    | none => false
    | some evDate =>
      !r.damagesExemptFrom10YearCap &&
      (statutoryDeadline evDate (.years secondaryMaxLimitationYears) < evalDate)
  ordinaryExpired || final13aExpired || secondary7Expired

/-- VanhL 15 § 1 mom. (*Kuittaus*): Even when a claim is time-barred, the creditor may STILL
    use it for set-off if either:
    1. Set-off requirements were already met BEFORE the claim became time-barred, OR
    2. Both mutual claims arise from the SAME legal relationship (*sama oikeussuhde*). -/
def maySetOffTimeBarredClaim
    (setOffReadyBeforeLimitation : Bool)
    (sameLegalRelationship : Bool) : Bool :=
  setOffReadyBeforeLimitation || sameLegalRelationship

/-! ## Formal Debt Limitation Theorems -/

/-- VanhL 13 § 2 mom. vs 4 §: A final court judgment strictly extends the limitation period
    from 3 years to 5 years. -/
theorem judgment_extends_limitation_period :
    baseLimitationYears .generalContractOrDamages < baseLimitationYears .finalJudgmentOrTitle := by
  decide

/-- VanhL 13 a §: Once the non-interruptible 20/25-year final limitation date has passed for a
    natural person's contractual money debt, the debt is ALWAYS time-barred — regardless of
    how recently the creditor interrupted ordinary limitation! -/
theorem section13a_final_limitation_cannot_be_interrupted (r : DebtLimitationRecord) (evalDate : Date)
    (hnat : r.naturalPersonContractMoneyDebt = true)
    (hpast : finalLimitationDate13a r.originalDueDate r.creditorIsNaturalPerson < evalDate) :
    isDebtTimeBarred r evalDate = true := by
  unfold isDebtTimeBarred
  simp [hnat, hpast]

/-- VanhL 15 § 1 mom.: Mutual claims from the same contract/legal relationship remain eligible
    for set-off even after one claim becomes time-barred. -/
theorem section15_same_relationship_preserves_setoff (readyBefore : Bool) :
    maySetOffTimeBarredClaim readyBefore true = true := by
  simp [maySetOffTimeBarredClaim]

/-- Verified concrete VanhL 4 § & 13 § example:
    Invoice due 15.3.2023 → expires after 16.3.2026 (15.3.2026 is Sunday → Määräaikalaki 5 §
    extends to Monday 16.3.2026); if interrupted by reminder on 1.2.2026, fresh 3-year period
    runs until 1.2.2029! -/
theorem vanhl_interruption_example_2026 :
    ordinaryLimitationDate .generalContractOrDamages { year := 2023, month := 3, day := 15 } =
      { year := 2026, month := 3, day := 16 } ∧
    ordinaryLimitationDate .generalContractOrDamages { year := 2026, month := 2, day := 1 } =
      { year := 2029, month := 2, day := 1 } := by
  decide

end FinnishLaw.Civil.Vanhentumislaki
