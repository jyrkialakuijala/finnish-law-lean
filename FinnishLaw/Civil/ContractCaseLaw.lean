import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.OpenTexture
import FinnishLaw.Civil.Oikeustoimilaki
import FinnishLaw.Civil.Kauppalaki

/-!
# Finnish Supreme Court (*Korkein oikeus*, KKO) Contract Law Precedents & Doctrines

In Finland's civil-law system, general contract law (*yleinen sopimusoikeus*) is built on
statutes (Oikeustoimilaki 228/1929, Kauppalaki 355/1987, Kuluttajansuojalaki 38/1978)
heavily developed and refined by Supreme Court (*Korkein oikeus*, KKO) precedents
(*ennakkopäätökset*, published in Finlex under ECLI identifiers `ECLI:FI:KKO:YYYY:N`).

This module registers and formalizes the *ratio decidendi* (doctrinal decision rules) of
**10 landmark verified KKO contract-law precedents**:

1. **KKO 2009:45** — Pre-contractual negotiation liability (*culpa in contrahendo* / *neuvotteluvastuu*)
2. **KKO 1991:75** & **KKO 1996:104** — Surprising & onerous standard terms (*yllättävät ja ankarat vakioehdot*)
3. **KKO 2022:62** — Contract interpretation hierarchy & *contra proferentem* (*epäselvyyssääntö*)
4. **KKO 1993:130** — Contractual duty of loyalty & disclosure (*lojaliteetti- ja tiedonantovelvollisuus*)
5. **KKO 2016:69** — Specificity requirement for notice of defect (*reklamaatio ja vaatimusten yksilöinti*)
6. **KKO 2001:27** — High bar for OikTL 36 § adjustment when allocated contractual risk materializes
7. **KKO 2018:37** — Reasonable notice period (*kohtuullinen irtisanomisaika*) for indefinite cooperation contracts
8. **KKO 2019:13** — Terminability of long-term / ostensibly "perpetual" continuing contracts (*kestosopimus*)
9. **KKO 2025:3** — Gross negligence (*törkeä huolimattomuus*) overrides contractual liability & warranty cutoffs
-/

namespace FinnishLaw.Civil.ContractCaseLaw

open FinnishLaw.Core

/-- Metadata record for a Finnish Supreme Court (*Korkein oikeus*) precedent (*ennakkopäätös*). -/
structure KKOPrecedent where
  year : Nat
  number : Nat
  ecli : String
  finlexUrl : String
  topicFI : String
  topicEN : String
  ratioDecidendi : String
  deriving DecidableEq, Repr, BEq

def KKOPrecedent.citation (p : KKOPrecedent) : String :=
  s!"KKO {p.year}:{p.number}"

/-! ## Registry of Landmark Finnish Supreme Court Contract Precedents -/

namespace Precedents

def kko_2009_45 : KKOPrecedent := {
  year := 2009, number := 45
  ecli := "ECLI:FI:KKO:2009:45"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/2009/45"
  topicFI := "Sopimusneuvottelut ja ennakkosopimusvastuu (culpa in contrahendo)"
  topicEN := "Pre-contractual negotiation reliance liability (culpa in contrahendo)"
  ratioDecidendi := "Withdrawing from advanced contract negotiations after creating justified reliance on contract conclusion triggers liability for reliance damages (negative contract interest)."
}

def kko_1991_75 : KKOPrecedent := {
  year := 1991, number := 75
  ecli := "ECLI:FI:KKO:1991:75"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/1991/75"
  topicFI := "Yllättävät ja ankarat vakioehdot (yleispanttaus)"
  topicEN := "Surprising and onerous standard terms (all-monies pledge)"
  ratioDecidendi := "A surprising and onerous clause embedded in standard form terms does not bind the counterparty unless expressly highlighted before contracting."
}

def kko_1996_104 : KKOPrecedent := {
  year := 1996, number := 104
  ecli := "ECLI:FI:KKO:1996:104"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/1996/104"
  topicFI := "Yllättävä ja ankara vakioehto panttaussitoumuksessa"
  topicEN := "Surprising and onerous standard renewal clause"
  ratioDecidendi := "An onerous automatic-extension standard term fails to become part of the contract without explicit pre-contractual warning."
}

def kko_2022_62 : KKOPrecedent := {
  year := 2022, number := 62
  ecli := "ECLI:FI:KKO:2022:62"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/2022/62"
  topicFI := "Vakioehdon tulkinta ja epäselvyyssääntö (in dubio contra stipulatorem)"
  topicEN := "Ambiguous standard term construed against its drafter (contra proferentem)"
  ratioDecidendi := "Where a unilaterally drafted standard clause remains ambiguous after ordinary textual and contextual interpretation, it is construed against the drafter."
}

def kko_1993_130 : KKOPrecedent := {
  year := 1993, number := 130
  ecli := "ECLI:FI:KKO:1993:130"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/1993/130"
  topicFI := "Lojaliteettivelvollisuus ja urakoitsijan tiedonantovelvollisuus"
  topicEN := "Duty of loyalty and contractor's duty to warn of errors in client instructions"
  ratioDecidendi := "A contracting party must promptly notify the counterparty upon discovering defects or contradictions in instructions that threaten the contractual purpose."
}

def kko_2016_69 : KKOPrecedent := {
  year := 2016, number := 69
  ecli := "ECLI:FI:KKO:2016:69"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/2016/69"
  topicFI := "Reklamaatio ja vaatimusten yksilöinti"
  topicEN := "Notice of defect and timely specification of remedies"
  ratioDecidendi := "A vague initial complaint without specifying the defect and claimed remedies within reasonable time forfeits the buyer's right to invoke the defect."
}

def kko_2001_27 : KKOPrecedent := {
  year := 2001, number := 27
  ecli := "ECLI:FI:KKO:2001:27"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/2001/27"
  topicFI := "OikTL 36 §:n mukainen kohtuullistamiskynnys (viivästyskorvaus)"
  topicEN := "High threshold for OikTL 36 § adjustment of contractual delay penalties"
  ratioDecidendi := "Allocated contractual risks and agreed delay penalties are not adjusted under OikTL 36 § merely because a foreseeable delay becomes prolonged."
}

def kko_2018_37 : KKOPrecedent := {
  year := 2018, number := 37
  ecli := "ECLI:FI:KKO:2018:37"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/2018/37"
  topicFI := "Toistaiseksi voimassa olevan yhteistyösopimuksen kohtuullinen irtisanomisaika"
  topicEN := "Reasonable notice period for terminating an indefinite cooperation contract"
  ratioDecidendi := "An indefinite commercial cooperation agreement may be terminated upon giving a reasonable notice period; lawful notice creates no breach or liability for unsold inventory."
}

def kko_2019_13 : KKOPrecedent := {
  year := 2019, number := 13
  ecli := "ECLI:FI:KKO:2019:13"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/2019/13"
  topicFI := "Ikuiseksi tarkoitetun kestosopimuksen irtisanomisoikeus"
  topicEN := "Terminability of ostensibly perpetual continuing contracts"
  ratioDecidendi := "Even a continuing contract drafted as permanent may generally be terminated with reasonable notice after a very long period unless its nature imperatively precludes termination."
}

def kko_2025_3 : KKOPrecedent := {
  year := 2025, number := 3
  ecli := "ECLI:FI:KKO:2025:3"
  finlexUrl := "https://finlex.fi/fi/oikeuskaytanto/korkein-oikeus/ennakkopaatokset/2025/3"
  topicFI := "Törkeä huolimattomuus ja vastuunrajoitus- / takuuaikaehdon syrjäytyminen"
  topicEN := "Gross negligence overrides contractual liability and post-warranty exclusions"
  ratioDecidendi := "Contractual liability caps and post-warranty cutoffs do not shield intentional breach or gross negligence (conscious disregard or manifest, substantial departure from professional standard of care)."
}

def allContractPrecedents : List KKOPrecedent := [
  kko_2009_45, kko_1991_75, kko_1996_104, kko_2022_62, kko_1993_130,
  kko_2016_69, kko_2001_27, kko_2018_37, kko_2019_13, kko_2025_3
]

end Precedents

/-! ## 1. Doctrine of *Culpa in Contrahendo* (KKO 2009:45) -/

/-- Facts for pre-contractual negotiation liability under KKO 2009:45. -/
structure NegotiationWithdrawalFacts where
  /-- Negotiations reached an advanced stage creating justified reliance (*perusteltu luottamus*)
      that the contract would be concluded. -/
  justifiedRelianceInduced : Bool
  /-- Party broke off negotiations without an objectively acceptable business reason. -/
  withdrewWithoutAcceptableReason : Bool
  /-- Reasonable reliance expenses / lost alternative opportunities incurred (*negatiivinen sopimusetu*). -/
  relianceLossCents : NatCents
  /-- Expected profit had the contract been completed (*positiivinen sopimusetu*, NOT recoverable
      under culpa in contrahendo since no contract was formed!). -/
  expectationProfitCents : NatCents
  deriving DecidableEq, Repr, BEq

/-- Recoverable pre-contractual damages under KKO 2009:45:
    only reliance damages (*negatiivinen sopimusetu*), never full expectation profit! -/
def culpaInContrahendoDamagesCents (f : NegotiationWithdrawalFacts) : NatCents :=
  if f.justifiedRelianceInduced && f.withdrewWithoutAcceptableReason then
    f.relianceLossCents
  else
    0

/-! ## 2. Incorporation of Standard Terms — Surprising & Onerous Clauses (KKO 1991:75, 1996:104) -/

/-- Facts governing whether a standard form clause (*vakioehto*) becomes part of the contract. -/
structure StandardTermIncorporation where
  /-- Standard terms were referenced or made available before contract conclusion. -/
  termsMadeAvailableBeforeContract : Bool
  /-- Whether the specific clause is surprising and onerous (*yllättävä ja ankara*). -/
  isSurprisingAndOnerous : Bool
  /-- Whether the drafter expressly highlighted or negotiated the surprising clause. -/
  expresslyHighlightedOrNegotiated : Bool
  deriving DecidableEq, Repr, BEq

/-- Incorporation test under KKO 1991:75 & KKO 1996:104:
    A surprising and onerous standard clause NEVER binds unless expressly highlighted/negotiated. -/
def isStandardTermIncorporated (s : StandardTermIncorporation) : Bool :=
  s.termsMadeAvailableBeforeContract &&
  (!s.isSurprisingAndOnerous || s.expresslyHighlightedOrNegotiated)

/-! ## 3. Finnish Contract Interpretation Hierarchy & *Contra Proferentem* (KKO 2022:62) -/

/-- Result of Finnish multi-step contract interpretation doctrine. -/
inductive InterpretationResult where
  | commonSubjectiveIntent      -- Step 1: Osapuolten yhteinen tarkoitus (prevails even over text!)
  | clearTextualMeaning         -- Step 2: Sanamuoto ja sopimuksen kokonaisuus
  | againstDrafter              -- Step 3: Epäselvyyssääntö (KKO 2022:62, KSL 4:3)
  | overallObjectiveBalancing   -- Step 4: Kokonaisharkinta / kohtuullinen merkitys (mutual draft)
  deriving DecidableEq, Repr, BEq

/-- Formal Finnish contract interpretation waterfall (consolidating KKO 2022:62 & doctrine). -/
def interpretContractClause
    (commonIntentProven : Bool)
    (wordingClearInContext : Bool)
    (unilaterallyDraftedStandardTerm : Bool) : InterpretationResult :=
  if commonIntentProven then
    .commonSubjectiveIntent
  else if wordingClearInContext then
    .clearTextualMeaning
  else if unilaterallyDraftedStandardTerm then
    .againstDrafter
  else
    .overallObjectiveBalancing

/-! ## 4. Contractual Duty of Loyalty & Warning (KKO 1993:130) -/

/-- Under KKO 1993:130, a party who discovers a defect/contradiction in the counterparty's
    instructions that jeopardizes the contractual result breaches the duty of loyalty if
    they proceed silently without notifying the counterparty. -/
def breachedLoyaltyDutyToWarn
    (discoveredErrorInClientInstructions : Bool)
    (threatensContractualResult : Bool)
    (promptlyNotifiedClient : Bool) : Bool :=
  discoveredErrorInClientInstructions && threatensContractualResult && !promptlyNotifiedClient

/-! ## 5. Notice of Defect Specificity (*Reklamaatio*, KKO 2016:69) -/

/-- Under KKO 2016:69, a valid *reklamaatio* requires BOTH timely notice of the factual defect
    AND timely specification of the legal claim/remedy (unless seller acted in bad faith /
    gross negligence). -/
structure ReklamaatioRecord where
  reportedFactualDefectTimely : Bool
  specifiedRemedyClaimTimely : Bool
  sellerBadFaithOrGrossNegligence : Bool := false
  deriving DecidableEq, Repr, BEq

def isReklamaatioEffective (r : ReklamaatioRecord) : Bool :=
  (r.reportedFactualDefectTimely && r.specifiedRemedyClaimTimely) ||
  r.sellerBadFaithOrGrossNegligence

/-! ## 6. Termination of Continuing Contracts (KKO 2018:37 & KKO 2019:13) -/

/-- Evaluation of unilateral termination of a continuing contract (*kestosopimus*) without
    an agreed termination clause (KKO 2018:37 & KKO 2019:13). -/
inductive ContinuingTerminationOutcome where
  | lawfulNoDamages             -- Reasonable notice given (KKO 2018:37)
  | unlawfulNoticeTooShort      -- Breach: liability for loss during shortfall of notice period
  | nonTerminableByNature       -- Narrow exception: imperatively permanent right (KKO 2019:13)
  deriving DecidableEq, Repr, BEq

def evaluateContinuingTermination
    (imperativelyPermanentByNature : Bool)
    (givenNoticeMonths : Nat)
    (reasonableNoticeMonths : Nat) : ContinuingTerminationOutcome :=
  if imperativelyPermanentByNature then
    .nonTerminableByNature
  else if givenNoticeMonths ≥ reasonableNoticeMonths then
    .lawfulNoDamages
  else
    .unlawfulNoticeTooShort

/-! ## 7. Limitation of Liability Clauses vs. Gross Negligence (KKO 2025:3) -/

/-- Assessment of whether a breach crosses the Finnish KKO 2025:3 threshold of gross negligence
    (*törkeä huolimattomuus*) or intent (*tahallisuus*). -/
structure GrossNegligenceAssessment where
  intentionalBreach : Bool := false
  /-- Conscious disregard of care requirements essential to avoid harm (KKO 2025:3). -/
  consciousDisregardOfCare : Bool := false
  /-- Manifest and substantial departure from professional standard / good industry practice
      with obvious risk of harm (KKO 2025:3). -/
  manifestSubstantialDepartureFromProStandard : Bool := false
  deriving DecidableEq, Repr, BEq

def isIntentionalOrGrosslyNegligent (a : GrossNegligenceAssessment) : Bool :=
  a.intentionalBreach ||
  a.consciousDisregardOfCare ||
  a.manifestSubstantialDepartureFromProStandard

/-- Effective recoverable damages when a contract contains a monetary liability cap
    (or post-warranty exclusion), applying the KKO 2025:3 rule:
    - Under ordinary/no fault: cap applies (`min actualLoss cap`).
    - Under intent or gross negligence: cap is **disregarded** and full `actualLoss` applies! -/
def damagesWithLiabilityCapCents
    (actualLossCents : NatCents)
    (contractualCapCents : NatCents)
    (fault : GrossNegligenceAssessment) : NatCents :=
  if isIntentionalOrGrosslyNegligent fault then
    actualLossCents
  else
    min actualLossCents contractualCapCents

/-! ## Formal Theorems Encoding KKO Contract Precedent Doctrines -/

/-- **KKO 2009:45 Theorem**: *Culpa in contrahendo* damages are always bounded by reliance loss
    (*negatiivinen sopimusetu*), never awarding expectation profit. -/
theorem kko_2009_45_bounded_by_reliance (f : NegotiationWithdrawalFacts) :
    culpaInContrahendoDamagesCents f ≤ f.relianceLossCents := by
  unfold culpaInContrahendoDamagesCents
  split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

/-- **KKO 1991:75 & 1996:104 Theorem**: An unhighlighted surprising and onerous standard clause
    NEVER becomes part of the contract, even if the general terms document was handed over. -/
theorem kko_1991_75_unhighlighted_surprising_term_excluded (s : StandardTermIncorporation)
    (hsurp : s.isSurprisingAndOnerous = true)
    (hnohi : s.expresslyHighlightedOrNegotiated = false) :
    isStandardTermIncorporated s = false := by
  unfold isStandardTermIncorporated
  simp [hsurp, hnohi]

/-- **KKO 2022:62 Theorem**: When common subjective intent is unproven and a unilaterally
    drafted standard clause is ambiguous, Finnish law construes it against the drafter. -/
theorem kko_2022_62_ambiguous_standard_against_drafter :
    interpretContractClause false false true = .againstDrafter := by
  rfl

/-- **Common Intent Priority Theorem**: Proven common subjective intent of the parties ALWAYS
    prevails over literal wording and over *contra proferentem*. -/
theorem common_intent_overrides_text_and_contra_proferentem (clear std : Bool) :
    interpretContractClause true clear std = .commonSubjectiveIntent := by
  rfl

/-- **KKO 2016:69 Theorem**: Reporting a defect generally without specifying the claimed remedy
    within reasonable time forfeits the defect claim (absent seller bad faith/gross negligence). -/
theorem kko_2016_69_unspecific_complaint_forfeits_claim (r : ReklamaatioRecord)
    (hnospec : r.specifiedRemedyClaimTimely = false)
    (hnobad : r.sellerBadFaithOrGrossNegligence = false) :
    isReklamaatioEffective r = false := by
  unfold isReklamaatioEffective
  simp [hnospec, hnobad]

/-- **KKO 2025:3 Theorem**: A contractual liability cap (even a 0 € post-warranty exclusion!)
    NEVER reduces damages when the breach involves intent or gross negligence. -/
theorem kko_2025_3_gross_negligence_pierces_cap
    (loss cap : NatCents) (fault : GrossNegligenceAssessment)
    (hgross : isIntentionalOrGrosslyNegligent fault = true) :
    damagesWithLiabilityCapCents loss cap fault = loss := by
  unfold damagesWithLiabilityCapCents
  simp [hgross]

/-- **KKO 2025:3 Complement Theorem**: Absent intent or gross negligence, a valid contractual
    liability cap effectively bounds liability to `≤ cap`. -/
theorem liability_cap_bounds_ordinary_breach
    (loss cap : NatCents) (fault : GrossNegligenceAssessment)
    (hnogross : isIntentionalOrGrosslyNegligent fault = false) :
    damagesWithLiabilityCapCents loss cap fault ≤ cap := by
  unfold damagesWithLiabilityCapCents
  simp only [hnogross, Bool.false_eq_true, ↓reduceIte]
  exact Nat.min_le_right loss cap

/-- **KKO 2018:37 Theorem**: Terminating a non-permanent continuing cooperation contract with
    at least the reasonable notice period is lawful and triggers no breach damages. -/
theorem kko_2018_37_reasonable_notice_lawful (given req : Nat) (h : req ≤ given) :
    evaluateContinuingTermination false given req = .lawfulNoDamages := by
  unfold evaluateContinuingTermination
  simp [h]

/-! ## 8. High Threshold for OikTL 36 § Adjustment on Allocated Risks (KKO 2001:27) & Cross-Doctrine Coherence -/

/-- Structured factual criteria for **KKO 2001:27** (*OikTL 36 § kohtuullistamiskynnys*):
    commercial parties who explicitly allocate a foreseeable risk (such as construction/delivery
    delay penalties) cannot obtain OikTL 36 § adjustment merely because that risk materializes,
    absent extraordinary unforeseeable imbalance or bad-faith exploitation. -/
structure KKO2001_27_Facts where
  commercialB2BContract : Bool
  riskExpresslyAllocatedByContract : Bool
  riskMaterializationWasForeseeable : Bool
  extraordinaryUnforeseeableImbalance : Bool := false
  counterpartyBadFaithExploitation : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Evaluate whether KKO 2001:27 permits OikTL 36 § adjustment of an allocated commercial penalty/risk. -/
def kko_2001_27_permitsAdjustment (f : KKO2001_27_Facts) : Bool :=
  if f.commercialB2BContract && f.riskExpresslyAllocatedByContract && f.riskMaterializationWasForeseeable then
    f.extraordinaryUnforeseeableImbalance || f.counterpartyBadFaithExploitation
  else
    true

/-- **KKO 2001:27 Theorem**: In a commercial B2B contract, materialization of an expressly
    allocated foreseeable risk does NOT justify OikTL 36 § adjustment absent extraordinary
    unforeseeable imbalance or bad-faith exploitation. -/
theorem kko_2001_27_allocated_risk_blocks_adjustment (f : KKO2001_27_Facts)
    (hb2b : f.commercialB2BContract = true)
    (halloc : f.riskExpresslyAllocatedByContract = true)
    (hfore : f.riskMaterializationWasForeseeable = true)
    (hnoext : f.extraordinaryUnforeseeableImbalance = false)
    (hnobad : f.counterpartyBadFaithExploitation = false) :
    kko_2001_27_permitsAdjustment f = false := by
  simp [kko_2001_27_permitsAdjustment, hb2b, halloc, hfore, hnoext, hnobad]

/-- Map a KKO 2025:3 `GrossNegligenceAssessment` onto the canonical `Core.FaultDegree` scale. -/
def GrossNegligenceAssessment.toFaultDegree (a : GrossNegligenceAssessment) : FaultDegree :=
  if a.intentionalBreach then .intentional
  else if a.consciousDisregardOfCare || a.manifestSubstantialDepartureFromProStandard then .gross
  else .ordinary

/-- **Cross-Doctrine Gross Negligence Coherence Theorem (KKO 2025:3 ↔ KL 33 §)**:
    Any breach meeting KKO 2025:3's intent/gross-negligence threshold simultaneously:
    1. Maps to `FaultDegree.gross` or `.intentional` (`isAtLeastGross = true`),
    2. Pierces contractual liability caps (`damagesWithLiabilityCapCents = actualLoss`), AND
    3. Overrides late notice of defect under `Kauppalaki` 33 § (`mayInvokeDefect = true`)! -/
theorem cross_doctrine_gross_negligence_coherence
    (a : GrossNegligenceAssessment) (loss cap : NatCents) (timely : Bool)
    (hgross : isIntentionalOrGrosslyNegligent a = true) :
    a.toFaultDegree.isAtLeastGross = true ∧
    damagesWithLiabilityCapCents loss cap a = loss ∧
    Kauppalaki.mayInvokeDefect timely (Kauppalaki.SellerConduct.ofFaultDegree a.toFaultDegree) = true := by
  have hdeg : a.toFaultDegree.isAtLeastGross = true := by
    cases a with
    | mk i c m =>
        cases i <;> cases c <;> cases m <;> revert hgross <;> decide
  refine ⟨hdeg, kko_2025_3_gross_negligence_pierces_cap loss cap a hgross, ?_⟩
  simp only [Kauppalaki.SellerConduct.ofFaultDegree, hdeg, Bool.true_or, ↓reduceIte]
  exact Kauppalaki.section33_gross_negligence_overrides_late_notice timely

end FinnishLaw.Civil.ContractCaseLaw
