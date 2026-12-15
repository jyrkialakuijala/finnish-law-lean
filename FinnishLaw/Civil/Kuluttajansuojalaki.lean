import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki
import FinnishLaw.Civil.Korkolaki

/-!
# Kuluttajansuojalaki (38/1978) & Laki kaupallisten sopimusten maksuehdoista (30/2013)
Consumer Protection Act (Contract Chapters 4–6) & Commercial Payment Terms Act

Sources: Finlex Open Data consolidated statutes
1. Kuluttajansuojalaki (38/1978):
   - ELI: `http://data.finlex.fi/eli/sd/1978/38/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1978/38/fin@20261108`
2. Laki kaupallisten sopimusten maksuehdoista (30/2013):
   - ELI: `http://data.finlex.fi/eli/sd/2013/30/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2013/30/fin@20220302`

Formalizes:
- KSL 4 luku 1 § & 3 §: Unfair consumer terms & statutory *contra proferentem* (*epäselvyyssääntö*)
- KSL 5 luku 2 §: Mandatory nature of consumer sales protections (detrimental derogation is void)
- KSL 5 luku 15 § 4 mom.: 1-year (12-month) statutory defect presumption (*virheolettama*)
- KSL 5 luku 16 a §: 2-month consumer notice safe harbor (*virheilmoitus*) & safety/bad-faith overrides
- KSL 6 luku 14 §: 14-day distance/off-premises withdrawal right (*peruuttamisoikeus*),
  extending by 12 months when trader omits statutory withdrawal information
- Maksuehtolaki (30/2013) 4 §, 5 §, 8 §: Statutory 30/60-day payment term caps for public
  authorities and B2B debtors, and voidness of clauses waiving default interest or recovery fees
-/

namespace FinnishLaw.Civil.Kuluttajansuojalaki

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki
open FinnishLaw.Civil.Korkolaki

/-! ## KSL 4 luku 3 §: Statutory *Contra Proferentem* (*Epäselvyyssääntö*) -/

/-- Outcome of interpreting a consumer contract term under KSL 4 luku 3 §. -/
inductive ConsumerTermInterpretation where
  | clearTextApplies
  | construedInFavorOfConsumer -- 4 luku 3 §: pre-drafted ambiguous term construed for consumer
  | generalInterpretation      -- Individually negotiated ambiguous term
  deriving DecidableEq, Repr, BEq

/-- KSL 4 luku 3 §: If a term was drafted in advance without the consumer being able to influence
    its content and its meaning is uncertain, it MUST be interpreted in the consumer's favor. -/
def interpretConsumerTerm (draftedWithoutConsumerInfluence : Bool) (isAmbiguous : Bool) :
    ConsumerTermInterpretation :=
  if !isAmbiguous then .clearTextApplies
  else if draftedWithoutConsumerInfluence then .construedInFavorOfConsumer
  else .generalInterpretation

/-! ## KSL 5 luku 2 §, 15 §, 16 a §: Mandatory Consumer Sale Protections -/

/-- KSL 5 luku 2 § (*Pakottavuus*): Any contractual term derogating from Chapter 5 to the
    consumer buyer's detriment is void (*mitätön*). -/
def isConsumerSaleTermValid (derogatesToConsumersDetriment : Bool) : Bool :=
  !derogatesToConsumersDetriment

/-- KSL 5 luku 15 § 4 mom. (*Virheolettama*): A defect appearing within 1 year (≤ 365 days)
    from delivery is presumed to have existed at delivery, shifting the burden of proof to
    the seller (unless seller proves otherwise or incompatible with the nature of the goods). -/
def defectPresumptionDays : Nat := 365

def defectPresumedExistingAtDelivery
    (daysFromDeliveryToAppearance : Nat)
    (incompatibleWithGoodsOrDefectNature : Bool := false)
    (sellerProvedAbsentAtDelivery : Bool := false) : Bool :=
  daysFromDeliveryToAppearance ≤ defectPresumptionDays &&
  !incompatibleWithGoodsOrDefectNature &&
  !sellerProvedAbsentAtDelivery

/-- KSL 5 luku 16 a § (*Virheilmoitus*):
    - Consumer notice within 2 months (≤ 60 days) of discovery is ALWAYS timely!
    - Even later notice is allowed if seller acted with gross negligence/bad faith OR the
      defect violates health/property safety rules OR renders the goods dangerous. -/
def consumerNoticeSafeHarborDays : Nat := 60

structure ConsumerNoticeFacts where
  daysFromDiscoveryToNotice : Nat
  reasonableTimeUnderCircumstances : Bool := false
  sellerGrossNegligenceOrBadFaith : Bool := false
  violatesHealthOrPropertySafetyRules : Bool := false
  goodsDangerousToHealthOrProperty : Bool := false
  deriving DecidableEq, Repr, BEq

def isConsumerDefectNoticeValid (f : ConsumerNoticeFacts) : Bool :=
  f.daysFromDiscoveryToNotice ≤ consumerNoticeSafeHarborDays ||
  f.reasonableTimeUnderCircumstances ||
  f.sellerGrossNegligenceOrBadFaith ||
  f.violatesHealthOrPropertySafetyRules ||
  f.goodsDangerousToHealthOrProperty

/-! ## KSL 6 luku 14 §: Distance & Off-Premises 14-Day Right of Withdrawal (*Peruuttamisoikeus*) -/

/-- Compute final withdrawal deadline under KSL 6 luku 14 § 1–2 mom. (with Määräaikalaki 5 §):
    - Standard: 14 days from receipt of goods (or contract conclusion for services).
    - If trader omitted mandatory withdrawal info (6 luku 9 § 1 mom. 10 kohta):
      - If trader never cured it: 12 months AFTER the end of the initial 14-day period!
      - If trader cured it on `infoLaterGivenDate` within that 12-month window:
        14 days from `infoLaterGivenDate`! -/
def withdrawalDeadline
    (startDate : Date)
    (traderProvidedWithdrawalInfo : Bool)
    (infoLaterGivenDate : Option Date := none) : Date :=
  let standardRaw := rawForwardDeadline startDate (.days 14)
  if traderProvidedWithdrawalInfo then
    adjustSection5 standardRaw
  else
    let extendedRaw := rawForwardDeadline standardRaw (.months 12)
    match infoLaterGivenDate with
    | none => adjustSection5 extendedRaw
    | some curedDate =>
      if curedDate ≤ extendedRaw then
        statutoryDeadline curedDate (.days 14)
      else
        adjustSection5 extendedRaw

/-! ## Laki kaupallisten sopimusten maksuehdoista (30/2013) §§ 4, 5, 8 -/

/-- Debtor type under Maksuehtolaki (30/2013). -/
inductive CommercialDebtorKind where
  | publicContractingAuthority -- Hankintayksikkö (4 §)
  | businessEnterprise         -- Elinkeinonharjoittaja (5 §)
  deriving DecidableEq, Repr, BEq

/-- Whether an agreed payment term in days is lawful under Maksuehtolaki 4 § & 5 §:
    - Public authority (4 §): ≤ 30 days, OR ≤ 60 days if expressly agreed AND objectively
      justified by the special nature of the contract. NEVER > 60 days!
    - Business enterprise (5 §): ≤ 30 days, OR > 30 days ONLY if expressly agreed. -/
def isCommercialPaymentTermLawful
    (debtor : CommercialDebtorKind)
    (paymentDays : Nat)
    (expresslyAgreed : Bool)
    (justifiedBySpecialNature : Bool := false) : Bool :=
  match debtor with
  | .publicContractingAuthority =>
    paymentDays ≤ 30 || (paymentDays ≤ 60 && expresslyAgreed && justifiedBySpecialNature)
  | .businessEnterprise =>
    paymentDays ≤ 30 || expresslyAgreed

/-- Maksuehtolaki 8 §: Voidness (*tehottomuus*) of abusive default-interest or recovery-fee terms:
    - Waiving default interest is ALWAYS void (8 § 1 mom.)
    - Public authority agreeing to lower rate than Korkolaki 4 a § 1 mom. is void (8 § 2 mom.)
    - Waiving statutory recovery cost compensation without justified reason is void (8 § 3 mom.). -/
structure CommercialInterestTerm where
  debtor : CommercialDebtorKind
  waivesDefaultInterest : Bool := false
  agreedDefaultRateBps : Option BasisPoints := none
  statutoryRefRateBps : BasisPoints := 250
  waivesRecoveryCosts : Bool := false
  recoveryWaiverHasJustifiedReason : Bool := false
  deriving DecidableEq, Repr, BEq

def isCommercialInterestTermEffective (t : CommercialInterestTerm) : Bool :=
  if t.waivesDefaultInterest then
    false
  else if t.waivesRecoveryCosts && !t.recoveryWaiverHasJustifiedReason then
    false
  else
    match t.debtor, t.agreedDefaultRateBps with
    | .publicContractingAuthority, some rate =>
      -- 8 § 2 mom.: cannot be lower than Korkolaki 4 a § 1 mom. (ref + 800 bps)
      rate ≥ t.statutoryRefRateBps + commercialDefaultMarginBps
    | _, _ => true

/-! ## Formal Consumer & Commercial Payment Law Theorems -/

/-- KSL 4 luku 3 §: Any ambiguous pre-drafted consumer standard term MUST be construed in the
    consumer's favor. -/
theorem ksl_contra_proferentem_mandatory :
    interpretConsumerTerm true true = .construedInFavorOfConsumer := by
  rfl

/-- KSL 5 luku 16 a § 1 mom.: A consumer who notifies the seller within 2 months (60 days)
    of discovering a defect ALWAYS gives valid notice, regardless of other circumstances. -/
theorem consumer_notice_within_60_days_always_valid (f : ConsumerNoticeFacts)
    (h : f.daysFromDiscoveryToNotice ≤ 60) :
    isConsumerDefectNoticeValid f = true := by
  unfold isConsumerDefectNoticeValid consumerNoticeSafeHarborDays
  simp [h]

/-- KSL 5 luku 15 § 4 mom.: Any defect appearing within 1 year (365 days) of delivery is
    presumed to have existed at delivery unless rebutted or incompatible with the goods. -/
theorem consumer_defect_presumed_within_one_year (d : Nat) (hd : d ≤ 365) :
    defectPresumedExistingAtDelivery d false false = true := by
  unfold defectPresumedExistingAtDelivery defectPresumptionDays
  simp [hd]

/-- Maksuehtolaki 4 §: A public contracting authority can NEVER lawfully agree to a payment
    term exceeding 60 days, even with express agreement and special justification. -/
theorem public_authority_payment_term_strict_60_day_cap
    (days : Nat) (exp just : Bool) (h : 60 < days) :
    isCommercialPaymentTermLawful .publicContractingAuthority days exp just = false := by
  unfold isCommercialPaymentTermLawful
  have h1 : ¬ (days ≤ 30) := by omega
  have h2 : ¬ (days ≤ 60) := by omega
  simp [h1, h2]

/-- Maksuehtolaki 8 § 1 mom.: Any commercial contract term waiving default interest is void. -/
theorem commercial_default_interest_waiver_always_void (t : CommercialInterestTerm)
    (h : t.waivesDefaultInterest = true) :
    isCommercialInterestTermEffective t = false := by
  unfold isCommercialInterestTermEffective
  simp [h]

/-- KSL 6 luku 14 § verified example: online order received 10.6.2026:
    - With statutory withdrawal info: 10.6 + 14 days = 24.6.2026 (Wed, business day).
    - Without withdrawal info (never cured): 24.6.2026 + 12 months = 24.6.2027 (Thu, business day). -/
theorem ksl_withdrawal_example_2026 :
    let recv : Date := { year := 2026, month := 6, day := 10 }
    withdrawalDeadline recv true none = { year := 2026, month := 6, day := 24 } ∧
    withdrawalDeadline recv false none = { year := 2027, month := 6, day := 24 } := by
  decide

end FinnishLaw.Civil.Kuluttajansuojalaki
