import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Maksupalvelulaki (290/2010) & Laki yksityishenkilön velkajärjestelystä (57/1993)
Payment Services Act (2026, PSD2) & Private Individual Debt Adjustment Act

Sources: Finlex Open Data consolidated statutes
1. Maksupalvelulaki (290/2010, MPL):
   - ELI: `http://data.finlex.fi/eli/sd/2010/290/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2010/290/fin@20260044`
2. Laki yksityishenkilön velkajärjestelystä (57/1993, VJL):
   - ELI: `http://data.finlex.fi/eli/sd/1993/57/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1993/57/fin@20250422`

Formalizes:
- MPL 62 §: Consumer's maximum liability for unauthorized payment transactions (*oikeudeton
  maksutapahtuma*):
  - **0 €** if no negligence, or after blocking notice, or if bank omitted strong customer
    authentication (absent fraud)
  - **Max 50 €** (*omavastuu*) for ordinary negligence (*huolimattomuus*)
  - Full unauthorized amount ONLY for **gross negligence** (*törkeä huolimattomuus*) or
    **intent / unauthorized handover**!
- MPL 70 §: **13-month** statutory notification deadline from debit date for unauthorized payments
- VJL 9 § & 30 §: Personal debt adjustment eligibility & statutory payment program duration
  (**3 years** standard; **5 years** if retaining own home or extended under 31 a §).
-/

namespace FinnishLaw.Civil.MaksupalveluJaVelkajarjestely

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Maksupalvelulaki (290/2010) — Unauthorized Payment Liability -/

/-- Statutory consumer excess cap (*omavastuu*, MPL 62 § 2 mom.): 50 € = 5,000 cents. -/
def consumerUnauthorizedLiabilityCapCents : NatCents := euros 50

/-- Cardholder's conduct regarding an unauthorized payment transaction (MPL 62 §). -/
inductive PaymentUserConduct where
  | blameless                     -- No negligence → 0 €
  | ordinaryNegligence            -- 62 § 1 mom. 2–3 kohta → max 50 €!
  | grossNegligenceOrIntent       -- 62 § 2 mom. → full amount (no 50 € cap!)
  | voluntarilyHandedOverInstrument -- 62 § 1 mom. 1 kohta → full amount!
  deriving DecidableEq, Repr, BEq

/-- Maximum Euro cents borne by a consumer payment-service user for an unauthorized payment
    of `unauthorizedAmountCents` under MPL 62 § (if transaction occurred after the user notified
    the bank to block the instrument, liability is 0 € absent fraud!). -/
def consumerUnauthorizedLiabilityCents
    (unauthorizedAmountCents : NatCents)
    (conduct : PaymentUserConduct)
    (occurredAfterBlockingNotice : Bool := false) : NatCents :=
  if occurredAfterBlockingNotice && conduct != .grossNegligenceOrIntent then
    0
  else
    match conduct with
    | .blameless => 0
    | .ordinaryNegligence => min consumerUnauthorizedLiabilityCapCents unauthorizedAmountCents
    | .grossNegligenceOrIntent | .voluntarilyHandedOverInstrument => unauthorizedAmountCents

/-- MPL 70 §: 13-month statutory cutoff for reporting an unauthorized payment transaction
    (waived if payment service provider failed to provide mandatory Ch. 2 transaction info). -/
def unauthorizedPaymentNoticeDeadline (debitDate : Date) : Date :=
  statutoryDeadline debitDate (.months 13)

def isUnauthorizedPaymentNoticeTimely
    (debitDate noticeDate : Date)
    (providerOmittedMandatoryInfo : Bool := false) : Bool :=
  providerOmittedMandatoryInfo ||
  decide (noticeDate ≤ unauthorizedPaymentNoticeDeadline debitDate)

/-! ## Part II: Laki yksityishenkilön velkajärjestelystä (57/1993) — Debt Adjustment -/

/-- Standard payment program duration in years under VJL 30 § & 31 a §:
    3 years standard; 5 years if debtor retains owner-occupied home or 31 a § applies. -/
def debtAdjustmentProgramYears (retainsOwnerOccupiedHome : Bool) (extendedUnder31a : Bool := false) : Nat :=
  if retainsOwnerOccupiedHome || extendedUnder31a then 5 else 3

/-! ## Formal Payment Services & Debt Adjustment Theorems -/

/-- MPL 62 § 2 mom.: For ordinary negligence, a consumer's liability for an unauthorized
    payment transaction NEVER exceeds 50 € (5,000 cents), regardless of transaction size! -/
theorem ordinary_negligence_capped_at_50_euros (amt : NatCents) (afterBlock : Bool) :
    consumerUnauthorizedLiabilityCents amt .ordinaryNegligence afterBlock ≤ euros 50 := by
  unfold consumerUnauthorizedLiabilityCents consumerUnauthorizedLiabilityCapCents
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_left (euros 50) amt

/-- MPL 62 §: A consumer's liability NEVER exceeds the actual unauthorized transaction amount. -/
theorem consumer_liability_le_transaction_amount
    (amt : NatCents) (c : PaymentUserConduct) (b : Bool) :
    consumerUnauthorizedLiabilityCents amt c b ≤ amt := by
  unfold consumerUnauthorizedLiabilityCents
  split
  · exact Nat.zero_le _
  · cases c with
    | blameless => exact Nat.zero_le _
    | ordinaryNegligence => exact Nat.min_le_right _ amt
    | grossNegligenceOrIntent => exact Nat.le_refl amt
    | voluntarilyHandedOverInstrument => exact Nat.le_refl amt

/-- MPL 62 §: A blameless consumer ALWAYS bears 0 € liability for unauthorized payments. -/
theorem blameless_consumer_zero_liability (amt : NatCents) (b : Bool) :
    consumerUnauthorizedLiabilityCents amt .blameless b = 0 := by
  unfold consumerUnauthorizedLiabilityCents
  split <;> rfl

/-- VJL 30 §: Standard debt-adjustment program without retaining a home is 3 years, which is
    strictly shorter than the 5-year home-retention program. -/
theorem standard_debt_program_shorter_than_home_retention :
    debtAdjustmentProgramYears false false < debtAdjustmentProgramYears true false := by
  decide

end FinnishLaw.Civil.MaksupalveluJaVelkajarjestely
