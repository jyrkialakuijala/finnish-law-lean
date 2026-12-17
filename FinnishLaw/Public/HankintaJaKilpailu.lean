import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Hankintalaki (1397/2016) & Kilpailulaki (948/2011)
Public Procurement Act (2026) & Competition Act (2026)

Sources: Finlex Open Data consolidated statutes
1. Laki julkisista hankinnoista ja käyttöoikeussopimuksista (1397/2016, Hankintalaki):
   - ELI: `http://data.finlex.fi/eli/sd/2016/1397/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2016/1397/fin@20260798`
2. Kilpailulaki (948/2011, KilpL):
   - ELI: `http://data.finlex.fi/eli/sd/2011/948/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2011/948/fin@20260839`

Formalizes:
- Hankintalaki 25 §: National VAT-exclusive procurement thresholds (*kansalliset kynnysarvot*):
  goods/services 60k €, works 150k €, other Annex E services 300k €, social/health 400k €,
  concessions 500k €
- Hankintalaki 129 § & 147 §: 14-day (or 10-day framework) standstill period (*odotusaika*)
  and 14-day Market Court (*Markkinaoikeus*) appeal limit
- Kilpailulaki 4 a §: Finland's statutory ≥ 30% grocery retail market-share dominance rule
- Kilpailulaki 22 §: Merger control filing thresholds (combined Finnish turnover > 100 M€
  AND at least two parties each > 10 M€ in Finland)
-/

namespace FinnishLaw.Public.HankintaJaKilpailu

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Hankintalaki (1397/2016) — Public Procurement -/

/-- Category of public procurement contract under Hankintalaki 25 §. -/
inductive ProcurementKind where
  | goodsOrServices           -- 25 § 1 mom. 1 kohta: 60,000 €
  | constructionWorks         -- 25 § 1 mom. 2 kohta: 150,000 €
  | otherSpecialServices      -- 25 § 1 mom. 4 kohta (Annex E 5–15): 300,000 €
  | socialAndHealthServices   -- 25 § 1 mom. 3 kohta (Annex E 1–4): 400,000 €
  | concessionContract        -- 25 § 1 mom. 5 kohta (käyttöoikeussopimus): 500,000 €
  deriving DecidableEq, Repr, BEq

/-- National VAT-exclusive procurement threshold in Euro cents (Hankintalaki 25 §). -/
def nationalThresholdCents : ProcurementKind → NatCents
  | .goodsOrServices         => euros 60000
  | .constructionWorks       => euros 150000
  | .otherSpecialServices    => euros 300000
  | .socialAndHealthServices => euros 400000
  | .concessionContract      => euros 500000

/-- Whether a public procurement falls within the scope of Hankintalaki (25 § 2 mom.:
    estimated VAT-exclusive value ≥ national threshold). -/
def requiresPublicTendering (kind : ProcurementKind) (estimatedValueExclVatCents : NatCents) : Bool :=
  estimatedValueExclVatCents ≥ nationalThresholdCents kind

/-- Earliest date a public procurement contract may be signed after decision notification
    under Hankintalaki 129 § (14 days ordinary, 10 days dynamic/framework; Määräaikalaki 5 §). -/
def earliestContractSigningDate
    (decisionNotifiedDate : Date)
    (isDynamicOrFramework : Bool := false) : Date :=
  let days := if isDynamicOrFramework then 10 else 14
  statutoryDeadline decisionNotifiedDate (.days days)

/-- Market Court (*Markkinaoikeus*) appeal deadline under Hankintalaki 147 §:
    14 days ordinary, or 30 days if contracting authority lawfully skipped standstill (130 §). -/
def marketCourtAppealDeadline
    (decisionNotifiedDate : Date)
    (standstillSkippedUnder130 : Bool := false) : Date :=
  let days := if standstillSkippedUnder130 then 30 else 14
  statutoryDeadline decisionNotifiedDate (.days days)

/-! ## Part II: Kilpailulaki (948/2011) — Competition Act -/

/-- Kilpailulaki 4 a §: Statutory dominance threshold in Finnish daily consumer goods (grocery)
    retail/procurement market = **30.0%** (`3000 bps`). -/
def groceryDominanceThresholdBps : BasisPoints := 3000

def isDominantInFinnishGroceryMarket (marketShareBps : BasisPoints) : Bool :=
  marketShareBps ≥ groceryDominanceThresholdBps

/-- Kilpailulaki 22 §: Merger control notification thresholds in millions of Euros:
    - Combined turnover generated in Finland strictly > 100 M€
    - At least two parties each have Finnish turnover strictly > 10 M€
    - Does not fall under exclusive EU Merger Regulation jurisdiction (22 § 3 mom.). -/
structure MergerTurnoverMEur where
  party1FinlandMEur : Nat
  party2FinlandMEur : Nat
  otherPartiesFinlandMEur : Nat := 0
  fallsUnderEUMergerControl : Bool := false
  deriving DecidableEq, Repr, BEq

def MergerTurnoverMEur.combinedFinlandMEur (m : MergerTurnoverMEur) : Nat :=
  m.party1FinlandMEur + m.party2FinlandMEur + m.otherPartiesFinlandMEur

def requiresKKVMergerNotification (m : MergerTurnoverMEur) : Bool :=
  !m.fallsUnderEUMergerControl &&
  m.combinedFinlandMEur > 100 &&
  m.party1FinlandMEur > 10 &&
  m.party2FinlandMEur > 10

/-! ## Formal Procurement & Competition Theorems -/

/-- Hankintalaki 25 §: National thresholds follow the strict statutory ordering
    60k < 150k < 300k < 400k < 500k €. -/
theorem procurement_national_thresholds_ordered :
    nationalThresholdCents .goodsOrServices < nationalThresholdCents .constructionWorks ∧
    nationalThresholdCents .constructionWorks < nationalThresholdCents .otherSpecialServices ∧
    nationalThresholdCents .otherSpecialServices < nationalThresholdCents .socialAndHealthServices ∧
    nationalThresholdCents .socialAndHealthServices < nationalThresholdCents .concessionContract := by
  decide

/-- Hankintalaki 25 § 2 mom.: Any procurement strictly below 60,000 € (ex-VAT) is ALWAYS below
    all national thresholds (*pienhankinta*). -/
theorem below_60k_exempt_from_hankintalaki (kind : ProcurementKind) (val : Nat)
    (h : val < euros 60000) :
    requiresPublicTendering kind val = false := by
  unfold requiresPublicTendering
  cases kind <;> (unfold nationalThresholdCents euros at *; simp; omega)

/-- Kilpailulaki 22 § 3 mom.: EU one-stop-shop merger control ALWAYS preempts national KKV
    merger filing in Finland. -/
theorem eu_merger_control_preempts_kkv (m : MergerTurnoverMEur)
    (heu : m.fallsUnderEUMergerControl = true) :
    requiresKKVMergerNotification m = false := by
  unfold requiresKKVMergerNotification
  simp [heu]

/-- Kilpailulaki 4 a §: Any grocery chain with ≥ 30% market share in Finland is statutorily
    deemed to hold a dominant market position. -/
theorem grocery_30_pct_statutory_dominance (share : BasisPoints) (h : 3000 ≤ share) :
    isDominantInFinnishGroceryMarket share = true := by
  unfold isDominantInFinnishGroceryMarket groceryDominanceThresholdBps
  simp [h]

/-! ## Proof-Carrying Algebraic Decisions (Eliminating Boolean Blindness on KilpL 22 §) -/

/-- Algebraic merger-control jurisdiction outcome under Kilpailulaki (948/2011) 22 §,
    distinguishing EU one-stop-shop preemption (mandatory EU filing) from sub-threshold exemption! -/
inductive MergerJurisdiction where
  | euExclusiveOneStopShop -- KilpL 22 § 3 mom.: EU Commission exclusive jurisdiction (mandatory EU filing!)
  | kkvMandatoryFiling     -- KilpL 22 § 1 mom.: Mandatory filing to Finnish Competition & Consumer Authority
  | exemptBelowThresholds  -- Below both EU and Finnish KilpL 22 § thresholds
  deriving DecidableEq, Repr, BEq

/-- Proof-carrying merger-control jurisdiction judgment bound to `Statutes.kilpailulaki` (948/2011) 22 §. -/
def evaluateKKVMergerJurisdiction (m : MergerTurnoverMEur) : LegalJudgment MergerJurisdiction :=
  if m.fallsUnderEUMergerControl then
    { value := .euExclusiveOneStopShop
      provisions := [{ statute := Statutes.kilpailulaki, sectionNum := "22 §", subsection := some 3 }]
      rationale := "Exclusive EU Merger Regulation one-stop-shop jurisdiction preempts national KKV filing"
      premises := [("EU Merger Regulation turnover threshold status", .deterministic)] }
  else if m.combinedFinlandMEur > 100 && m.party1FinlandMEur > 10 && m.party2FinlandMEur > 10 then
    { value := .kkvMandatoryFiling
      provisions := [{ statute := Statutes.kilpailulaki, sectionNum := "22 §", subsection := some 1 }]
      rationale := "Exceeds Finnish thresholds (>100 M€ combined & ≥2 parties >10 M€): mandatory KKV filing"
      premises := [("Finnish turnover thresholds (>100 M€ and 2× >10 M€)", .deterministic)] }
  else
    { value := .exemptBelowThresholds
      provisions := [{ statute := Statutes.kilpailulaki, sectionNum := "22 §", subsection := some 1 }]
      rationale := "Below Finnish Kilpailulaki 22 § merger-control thresholds; no national filing required"
      premises := [("Finnish turnover thresholds (>100 M€ and 2× >10 M€)", .deterministic)] }

/-- **Anti-Boolean-Blindness Theorem (KilpL 22 §)**: EU-preempted mergers ALWAYS yield
    `.euExclusiveOneStopShop` and are NEVER confused with `.exemptBelowThresholds`! -/
theorem merger_jurisdiction_distinguishes_eu_from_exempt (m : MergerTurnoverMEur)
    (heu : m.fallsUnderEUMergerControl = true) :
    (evaluateKKVMergerJurisdiction m).value = .euExclusiveOneStopShop ∧
    (evaluateKKVMergerJurisdiction m).value ≠ .exemptBelowThresholds := by
  simp [evaluateKKVMergerJurisdiction, heu]

/-- Coherence between the algebraic jurisdiction judgment and `requiresKKVMergerNotification`. -/
theorem merger_jurisdiction_coherent_with_kkv_flag (m : MergerTurnoverMEur) :
    requiresKKVMergerNotification m = true ↔
      (evaluateKKVMergerJurisdiction m).value = .kkvMandatoryFiling := by
  unfold requiresKKVMergerNotification evaluateKKVMergerJurisdiction
  cases heu : m.fallsUnderEUMergerControl with
  | true => simp
  | false =>
      simp only [Bool.not_false, Bool.true_and, Bool.false_eq_true, ↓reduceIte]
      split <;> simp_all

end FinnishLaw.Public.HankintaJaKilpailu
