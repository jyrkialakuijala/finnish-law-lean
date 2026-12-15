import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Vakuutussopimuslaki (543/1994) & Laki saatavien perinnästä (513/1999)
Insurance Contracts Act (2026) & Debt Collection Act

Sources: Finlex Open Data consolidated statutes
1. Vakuutussopimuslaki (543/1994, VakSL):
   - ELI: `http://data.finlex.fi/eli/sd/1994/543/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1994/543/fin@20260037`
2. Laki saatavien perinnästä (513/1999, Perintälaki):
   - ELI: `http://data.finlex.fi/eli/sd/1999/513/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1999/513/fin@20220299`

Formalizes:
- VakSL 3 §: Mandatory protection for consumers and consumer-comparable small enterprises
- VakSL 23 § & 30 §: Disclosure breach & causing the insured event (intent → 0 payout;
  slight negligence → full payout protected!)
- VakSL 70 §, 73 §, 74 §: 1-month insurer payout deadline, 1-year/10-year claim deadlines,
  and 3-year court action deadline
- Perintälaki 10 a § & 10 d §: Consumer collection fee caps (5 € reminder; 14/24/50 € demand;
  60/120/210 € total ceiling, 51 € directly enforceable)
- Perintälaki 10 e §, 10 h §, 10 i §: B2B collection caps (12 € reminder; 50/70/90/110 € demand;
  250/470/550/620 € total ceiling) & **40 € statutory commercial recovery fee** (*vakiokorvaus*)!
-/

namespace FinnishLaw.Civil.VakuutusJaPerinta

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Vakuutussopimuslaki (543/1994) — Insurance Contracts -/

/-- Policyholder's fault level when causing an insured event (VakSL 30 §) or breaching
    pre-contractual disclosure duty (VakSL 23 §). -/
inductive InsuredFault where
  | none
  | slightNegligence   -- Vähäinen huolimattomuus (protected!)
  | ordinaryNegligence -- Tavallinen huolimattomuus
  | grossNegligence    -- Törkeä huolimattomuus
  | intentionalOrFraud -- Tahallisuus / vilpillinen menettely
  deriving DecidableEq, Repr, BEq

/-- Payout entitlement outcome under VakSL 30 § (non-life insurance, *vahinkovakuutus*). -/
inductive InsurancePayoutRule where
  | fullPayout                 -- Slight or ordinary negligence (absent special intoxicant clause)
  | mayReduceOrDeny            -- Gross negligence (30 § 2 mom.)
  | insurerExemptZeroPayout    -- Intentional causation (30 § 1 mom.)
  deriving DecidableEq, Repr, BEq

/-- VakSL 30 § 1–2 mom.: Non-life insurance payout rule for causing the insured event. -/
def evaluateCausationRule : InsuredFault → InsurancePayoutRule
  | .intentionalOrFraud => .insurerExemptZeroPayout
  | .grossNegligence    => .mayReduceOrDeny
  | _                   => .fullPayout

/-- VakSL 23 § 1–2 mom.: Effect of pre-contractual disclosure breach in non-life insurance:
    - Fraud (*vilpillinen menettely*): contract non-binding!
    - Intent or non-slight negligence: payout may be reduced or denied.
    - Slight negligence or blameless: full payout unaffected! -/
def disclosureBreachAllowsReduction : InsuredFault → Bool
  | .none | .slightNegligence => false
  | _                         => true

/-- VakSL 70 §: Insurer's 1-month statutory payout deadline from receipt of documentation. -/
def insurerPayoutDeadline (docsReceivedDate : Date) : Date :=
  statutoryDeadline docsReceivedDate (.months 1)

/-- VakSL 73 §: Insurance claim filing timeliness (within 1 year of knowledge AND within
    10 years of the insured event). -/
def isInsuranceClaimTimely (eventDate knowledgeDate claimFiledDate : Date) : Bool :=
  decide (claimFiledDate ≤ statutoryDeadline knowledgeDate (.years 1)) &&
  decide (claimFiledDate ≤ statutoryDeadline eventDate (.years 10))

/-- VakSL 74 §: 3-year court action deadline after receiving insurer's written decision. -/
def insuranceLawsuitDeadline (writtenDecisionReceiptDate : Date) : Date :=
  statutoryDeadline writtenDecisionReceiptDate (.years 3)

/-! ## Part II: Perintälaki (513/1999) — Statutory Debt Collection Cost Caps -/

/-- Consumer payment demand maximum fee in Euro cents (Perintälaki 10 a § 1 mom. 2 kohta):
    - ≤ 100 € → 14 €
    - 100–1,000 € → 24 €
    - > 1,000 € → 50 €. -/
def consumerDemandCapCents (principalCents : NatCents) : NatCents :=
  if principalCents ≤ euros 100 then euros 14
  else if principalCents ≤ euros 1000 then euros 24
  else euros 50

/-- Consumer total collection cost ceiling in Euro cents (Perintälaki 10 d § 1 & 3 mom.):
    - Directly enforceable debt → 51 €
    - Otherwise: ≤ 100 € → 60 €; 100–1,000 € → 120 €; > 1,000 € → 210 €. -/
def consumerTotalCollectionCapCents
    (principalCents : NatCents) (directlyEnforceable : Bool := false) : NatCents :=
  if directlyEnforceable then euros 51
  else if principalCents ≤ euros 100 then euros 60
  else if principalCents ≤ euros 1000 then euros 120
  else euros 210

/-- B2B / non-consumer payment demand maximum fee in Euro cents (Perintälaki 10 e § 1 mom. 2 kohta):
    - ≤ 500 € → 50 €; 500–2,500 € → 70 €; 2,500–10,000 € → 90 €; > 10,000 € → 110 €. -/
def b2bDemandCapCents (principalCents : NatCents) : NatCents :=
  if principalCents ≤ euros 500 then euros 50
  else if principalCents ≤ euros 2500 then euros 70
  else if principalCents ≤ euros 10000 then euros 90
  else euros 110

/-- B2B / non-consumer total collection cost ceiling in Euro cents (Perintälaki 10 h § 1 mom.):
    - ≤ 500 € → 250 €; 500–2,500 € → 470 €; 2,500–10,000 € → 550 €; > 10,000 € → 620 €. -/
def b2bTotalCollectionCapCents (principalCents : NatCents) : NatCents :=
  if principalCents ≤ euros 500 then euros 250
  else if principalCents ≤ euros 2500 then euros 470
  else if principalCents ≤ euros 10000 then euros 550
  else euros 620

/-- Perintälaki 10 i §: Statutory **40 € commercial recovery fee** (*vakiokorvaus*) for delayed
    commercial contract payments (Act 30/2013). Actual collection costs are recoverable only to
    the extent they EXCEED 40 €, so total recovery = `max 4000 actualRecoverableCostsCents`! -/
def commercialStandardRecoveryFeeCents : NatCents := euros 40

def commercialTotalRecoveryCents (actualRecoverableCostsCents : NatCents) : NatCents :=
  max commercialStandardRecoveryFeeCents actualRecoverableCostsCents

/-! ## Formal Insurance & Debt Collection Theorems -/

/-- VakSL 30 § 1 mom.: Intentional causation ALWAYS exempts the insurer (zero payout). -/
theorem intentional_insurance_event_zero_payout :
    evaluateCausationRule .intentionalOrFraud = .insurerExemptZeroPayout := by
  rfl

/-- VakSL 23 § 2 mom.: Mere slight negligence in pre-contractual disclosure NEVER allows
    reducing or denying insurance compensation. -/
theorem slight_negligence_disclosure_protected :
    disclosureBreachAllowsReduction .slightNegligence = false := by
  rfl

/-- Perintälaki 10 d §: Consumer total collection cost ceiling is monotonically non-decreasing
    in principal amount (for ordinary non-directly-enforceable consumer debts). -/
theorem consumer_total_cap_monotone {p₁ p₂ : Nat} (h : p₁ ≤ p₂) :
    consumerTotalCollectionCapCents p₁ false ≤ consumerTotalCollectionCapCents p₂ false := by
  unfold consumerTotalCollectionCapCents euros
  by_cases h1 : p₁ ≤ 100 * 100 <;> by_cases h2 : p₁ ≤ 1000 * 100 <;>
  by_cases k1 : p₂ ≤ 100 * 100 <;> by_cases k2 : p₂ ≤ 1000 * 100 <;>
  simp [h1, h2, k1, k2] <;> omega

/-- Perintälaki 10 d § vs 10 h §: For EVERY principal amount, the consumer total collection
    cost cap is strictly lower than the B2B total collection cost cap! -/
theorem consumer_cap_strictly_below_b2b_cap (p : Nat) :
    consumerTotalCollectionCapCents p false < b2bTotalCollectionCapCents p := by
  unfold consumerTotalCollectionCapCents b2bTotalCollectionCapCents euros
  by_cases c1 : p ≤ 100 * 100 <;> by_cases c2 : p ≤ 500 * 100 <;>
  by_cases c3 : p ≤ 1000 * 100 <;> by_cases c4 : p ≤ 2500 * 100 <;>
  by_cases c5 : p ≤ 10000 * 100 <;>
  simp [c1, c2, c3, c4, c5] <;> omega

/-- Perintälaki 10 i §: Commercial delayed payment recovery is ALWAYS at least 40 € (4,000 cents). -/
theorem commercial_recovery_at_least_40_euros (actual : NatCents) :
    euros 40 ≤ commercialTotalRecoveryCents actual :=
  Nat.le_max_left (euros 40) actual

end FinnishLaw.Civil.VakuutusJaPerinta
