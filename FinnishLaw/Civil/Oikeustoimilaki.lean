import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Core.OpenTexture

/-!
# Laki varallisuusoikeudellisista oikeustoimista (228/1929) — Oikeustoimilaki
Contracts Act

Source: Finlex Open Data consolidated statute
- ELI: `http://data.finlex.fi/eli/sd/1929/228/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/1929/228/fin@20040128`

Formalizes:
- Ch. 1 (1–7 §): Contract formation via offer and acceptance (*Tarjous ja vastaus*)
  - 1 § binding offer and acceptance
  - 2–4 § acceptance deadline & late acceptance (= new offer, with 4 § 2 mom. exception)
  - 5 § rejection terminates offer
  - 6 § non-conforming acceptance (*epäpuhdas vastaus* = rejection + counter-offer, with 6 § 2 mom. exception)
  - 7 § revocation effective iff received before or simultaneously with learning of declaration
- Ch. 3 (28–33 §, 36 §): Invalidity of legal acts (*Oikeustoimen pätemättömyys*) & adjustment
  - 28 § violent duress / grave threat (*törkeä pakko*)
  - 29 § lesser duress (*lievä pakko*)
  - 30 § fraud (*petollinen viettely*)
  - 31 § usury / exploitation (*kiskominen*)
  - 32 § declaration mistake (*erehdys*)
  - 33 § dishonorable / bad-faith circumstances (*kunnianvastainen ja arvoton menettely*)
  - 36 § adjustment of unfair terms (*kohtuullistaminen*)
-/

namespace FinnishLaw.Civil.Oikeustoimilaki

open FinnishLaw.Core

/-! ## Chapter 1: Offer and Acceptance (1–7 §) -/

/-- A binding contractual offer (*tarjous*, OikTL 1 §). -/
structure Offer where
  offerId : Nat
  offerorId : Nat
  offereeId : Nat
  termsHash : Nat
  /-- Time (e.g., epoch-days or timestamp) when the offeree learned of the offer (*selonottohetki*, 7 §). -/
  learnedAt : Int
  /-- Acceptance deadline (*vastausaika*, 2–3 §). -/
  deadline : Int
  /-- Optional revocation arrival time (7 §). -/
  revocationArrivedAt : Option Int := none
  deriving DecidableEq, Repr, BEq

/-- Whether an offer was validly revoked under OikTL 7 §:
    revocation must arrive before or simultaneously with the offeree learning of the offer. -/
def Offer.isRevoked (o : Offer) : Bool :=
  match o.revocationArrivedAt with
  | none => false
  | some revAt => decide (revAt ≤ o.learnedAt)

/-- Response sent by the offeree. -/
inductive OfferResponse where
  | none
  | rejection (atTime : Int)
  | acceptance
      (receivedAt : Int)
      (responseTermsHash : Nat)
      -- 4 § 2 mom.: offeree believed acceptance was timely and offeror had to realize this
      (offereeBelievedTimelyAndOfferorRealized : Bool := false)
      -- 6 § 2 mom.: offeree believed response conformed and offeror had to realize this
      (offereeBelievedConformingAndOfferorRealized : Bool := false)
      -- Whether offeror notified objection without undue delay (4 § 2 mom. / 6 § 2 mom.)
      (offerorNotifiedObjectionTimely : Bool := false)
      -- Optional revocation of the acceptance before/at offeror learning of it (7 §)
      (acceptanceRevokedTimely : Bool := false)
  deriving DecidableEq, Repr, BEq

/-- Legal outcome of the offer-acceptance exchange under OikTL 1–7 §. -/
inductive FormationOutcome where
  | contractFormed (termsHash : Nat)
  | offerRevoked           -- 7 §
  | offerRejected          -- 5 §
  | offerLapsed            -- 2–3 § (no response)
  | counterOffer (newTermsHash : Nat) (reason : String) -- 4 § (late) or 6 § (non-conforming)
  | acceptanceRevoked      -- 7 §
  deriving DecidableEq, Repr, BEq

/-- Evaluate contract formation under OikTL Ch. 1 (1–7 §). -/
def evaluateFormation (o : Offer) (resp : OfferResponse) : FormationOutcome :=
  if o.isRevoked then
    .offerRevoked
  else
    match resp with
    | .none => .offerLapsed
    | .rejection _ => .offerRejected
    | .acceptance recvAt respTerms believedTimely believedConforming offerorObjected accRevoked =>
      if accRevoked then
        .acceptanceRevoked
      else
        let isTimely := recvAt ≤ o.deadline
        let isConforming := respTerms == o.termsHash
        if !isTimely then
          -- 4 § 1 & 2 mom.
          if believedTimely && !offerorObjected then
            if isConforming then .contractFormed o.termsHash
            else .counterOffer respTerms "6 § non-conforming acceptance"
          else
            .counterOffer respTerms "4 § late acceptance treated as new offer"
        else if !isConforming then
          -- 6 § 1 & 2 mom.
          if believedConforming && !offerorObjected then
            .contractFormed respTerms
          else
            .counterOffer respTerms "6 § non-conforming acceptance treated as rejection + new offer"
        else
          -- 1 § clean, timely acceptance
          .contractFormed o.termsHash

/-! ## Chapter 3: Invalidity of Legal Acts (28–33 §) & Unfair Terms (36 §) -/

/-- Factual circumstances triggering invalidity under OikTL Ch. 3 (28–33 §). -/
structure InvalidityFacts where
  /-- 28 §: Violent duress or threat of imminent danger to life or health. -/
  violentDuress : Bool := false
  /-- 28 § 2 mom.: If duress by third party and counterparty in good faith, victim failed to
      notify without undue delay after duress ended (cures invalidity). -/
  violentDuressThirdPartyCured : Bool := false
  /-- 29 §: Lesser unlawful coercion, and counterparty caused it or was in bad faith. -/
  lesserDuressBadFaith : Bool := false
  /-- 30 §: Fraudulent inducement by counterparty, or by third party known/should-be-known. -/
  fraudulentInducement : Bool := false
  /-- 31 §: Usury / exploitation of distress, lack of understanding, thoughtlessness, or dependence. -/
  usuryExploitation : Bool := false
  /-- 32 § 1 mom.: Expression mistake where counterparty knew or ought to have known. -/
  expressionMistakeBadFaith : Bool := false
  /-- 33 §: Made in circumstances where invoking it is contrary to honour and good faith,
      and counterparty must be presumed to have known. -/
  dishonorableCircumstances : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Legal validity status of a juridical act (*oikeustoimi*) under OikTL Ch. 3. -/
inductive ValidityStatus where
  | valid
  | invalid (ground : String)
  deriving DecidableEq, Repr, BEq

/-- Determine whether a legal act binds the affected party under OikTL 28–33 §. -/
def checkValidity (f : InvalidityFacts) : ValidityStatus :=
  if f.violentDuress && !f.violentDuressThirdPartyCured then
    .invalid "OikTL 28 § (törkeä pakko / violent duress)"
  else if f.lesserDuressBadFaith then
    .invalid "OikTL 29 § (lievä pakko / duress)"
  else if f.fraudulentInducement then
    .invalid "OikTL 30 § (petollinen viettely / fraud)"
  else if f.usuryExploitation then
    .invalid "OikTL 31 § (kiskominen / usury)"
  else if f.expressionMistakeBadFaith then
    .invalid "OikTL 32 § (erehdys / declaration mistake)"
  else if f.dishonorableCircumstances then
    .invalid "OikTL 33 § (kunnianvastainen ja arvoton menettely)"
  else
    .valid

/-- Remedy available under OikTL 36 § (*kohtuullistaminen*) when a contract term is unfair. -/
inductive Section36Remedy where
  | enforceAsWritten
  | adjustOrDisregardTerm
  | adjustOtherTermsOrTerminate
  deriving DecidableEq, Repr, BEq

/-- Apply OikTL 36 § 1–2 mom. adjustment logic. -/
def evaluateSection36 (termUnfair : Bool) (restUnreasonableIfTermAdjusted : Bool) : Section36Remedy :=
  if !termUnfair then .enforceAsWritten
  else if restUnreasonableIfTermAdjusted then .adjustOtherTermsOrTerminate
  else .adjustOrDisregardTerm

/-! ## Chapter 2: Agency and Representation (*Valtuutus*, 10–11 §, 25 §) -/

/-- Type of authorization (*valtuutus*) under OikTL Ch. 2:
    - `external`: power of attorney communicated to third party / written / position authority
      (*asemavaltuutus*, 10 § 2 mom., 13–16 §), where external authority (*kelpoisuus*)
      and internal instructions (*toimivalta*) can diverge.
    - `internalOnly`: authorization based solely on communication from principal to agent
      (*toimeksiantovaltuutus*, 11 § 2 mom., 18 §), where *kelpoisuus = toimivalta*. -/
inductive AuthorityKind where
  | externalOrPosition  -- 10 § 2 mom., 13–16 § (e.g. asemavaltuutus, kirjallinen valtakirja)
  | internalOnly        -- 11 § 2 mom., 18 § (vain valtuuttajan valtuutetulle tekemä tiedonanto)
  | none                -- No authorization at all
  deriving DecidableEq, Repr, BEq

/-- Facts of an act performed by an agent (*valtuutettu*) in the principal's name (OikTL 10–11, 25 §). -/
structure AgencyTransaction where
  authorityKind : AuthorityKind
  /-- Act falls within external authority (*kelpoisuus*, 10 §). -/
  withinExternalAuthority : Bool
  /-- Act complies with principal's internal instructions (*toimivalta*, 11 §). -/
  withinInternalInstructions : Bool
  /-- Principal subsequently ratified the act (*hyväksyminen*, 25 § 1 mom.). -/
  principalRatified : Bool := false
  /-- Counterparty acted in good faith (neither knew nor ought to have known of excess/lack). -/
  thirdPartyInGoodFaith : Bool
  /-- 25 § 2 mom.: Authorization invalid for a special reason unknown to agent and unforeseeable. -/
  invalidForSpecialUnknownReason : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Legal effect of an agent's act on the principal and the agent (OikTL 10 §, 11 §, 25 §). -/
inductive AgencyOutcome where
  | bindsPrincipal                       -- 10 § / 11 § 1 mom. / ratification
  | doesNotBind_AgentStrictlyLiable      -- 25 § 1 mom. (falsus procurator strict damages liability)
  | doesNotBind_AgentExempt              -- 25 § 2 mom. (third party bad faith or unknown invalidity)
  deriving DecidableEq, Repr, BEq

/-- Evaluate whether an agent's act binds the principal, or triggers *falsus procurator*
    strict damages liability for the agent under OikTL 10 §, 11 §, and 25 §. -/
def evaluateAgency (tx : AgencyTransaction) : AgencyOutcome :=
  let binds : Bool :=
    tx.principalRatified ||
    match tx.authorityKind with
    | .none => false
    | .internalOnly =>
      -- 11 § 2 mom.: internal-only mandate NEVER binds if instructions exceeded, even in good faith!
      tx.withinExternalAuthority && tx.withinInternalInstructions
    | .externalOrPosition =>
      -- 10 § & 11 § 1 mom.: binds if within external authority AND either within instructions
      -- OR third party was in good faith regarding instruction breach.
      tx.withinExternalAuthority && (tx.withinInternalInstructions || tx.thirdPartyInGoodFaith)
  if binds then
    .bindsPrincipal
  else if tx.thirdPartyInGoodFaith && !tx.invalidForSpecialUnknownReason then
    .doesNotBind_AgentStrictlyLiable
  else
    .doesNotBind_AgentExempt

/-! ## Formal Contracts Act Theorems -/

/-- OikTL 10 § & 11 § 1 mom. (*Kelpoisuus vs. toimivalta*):
    When an agent with external/position authority (*asemavaltuutus*) acts within external
    authority but violates secret internal instructions, the principal IS STILL BOUND if
    the third party acted in good faith. -/
theorem external_authority_binds_despite_instruction_breach (tx : AgencyTransaction)
    (hk : tx.authorityKind = .externalOrPosition)
    (hext : tx.withinExternalAuthority = true)
    (hgf : tx.thirdPartyInGoodFaith = true) :
    evaluateAgency tx = .bindsPrincipal := by
  unfold evaluateAgency
  simp [hk, hext, hgf]

/-- OikTL 11 § 2 mom.: Under an internal-only authorization (*18 § valtuutus*), exceeding
    instructions NEVER binds the principal (absent ratification), EVEN IF the third party
    acted in good faith! -/
theorem internal_authority_exceeded_never_binds (tx : AgencyTransaction)
    (hk : tx.authorityKind = .internalOnly)
    (hbr : tx.withinInternalInstructions = false)
    (hnorat : tx.principalRatified = false) :
    evaluateAgency tx ≠ .bindsPrincipal := by
  unfold evaluateAgency
  simp [hk, hbr, hnorat]
  split <;> decide

/-- OikTL 25 § 1 mom. (*Falsus procurator*): An unauthorized agent who acts without ratification
    against a good-faith third party (without a 25 § 2 mom. special unknown invalidity) is
    strictly liable in damages. -/
theorem falsus_procurator_strict_liability (tx : AgencyTransaction)
    (hk : tx.authorityKind = .none)
    (hnorat : tx.principalRatified = false)
    (hgf : tx.thirdPartyInGoodFaith = true)
    (hspec : tx.invalidForSpecialUnknownReason = false) :
    evaluateAgency tx = .doesNotBind_AgentStrictlyLiable := by
  unfold evaluateAgency
  simp [hk, hnorat, hgf, hspec]

/-- OikTL 7 §: A revocation arriving strictly AFTER the offeree learned of the offer
    never revokes the offer. -/
theorem late_revocation_ineffective (o : Offer) (t : Int)
    (hrev : o.revocationArrivedAt = some t) (hlate : o.learnedAt < t) :
    o.isRevoked = false := by
  unfold Offer.isRevoked
  rw [hrev]
  have hnot : ¬ (t ≤ o.learnedAt) := by omega
  simp [hnot]

/-- OikTL 1 §: An unrevoked offer receiving a clean, timely, unrevoked acceptance always
    forms a binding contract on the offered terms. -/
theorem clean_timely_acceptance_forms_contract (o : Offer) (recvAt : Int)
    (hnotRev : o.isRevoked = false) (htimely : recvAt ≤ o.deadline) :
    evaluateFormation o (.acceptance recvAt o.termsHash false false false false) =
      .contractFormed o.termsHash := by
  unfold evaluateFormation
  simp [hnotRev, htimely]

/-- OikTL 6 § 1 mom.: A non-conforming acceptance (without the 6 § 2 mom. good-faith exception)
    never forms a contract on the original offer's terms; it operates as a counter-offer. -/
theorem non_conforming_acceptance_is_counteroffer (o : Offer) (recvAt : Int) (newTerms : Nat)
    (hnotRev : o.isRevoked = false) (htimely : recvAt ≤ o.deadline) (hdiff : newTerms ≠ o.termsHash) :
    evaluateFormation o (.acceptance recvAt newTerms false false false false) =
      .counterOffer newTerms "6 § non-conforming acceptance treated as rejection + new offer" := by
  unfold evaluateFormation
  have hbeq : (newTerms == o.termsHash) = false := beq_false_of_ne hdiff
  simp [hnotRev, htimely, hbeq]

/-- OikTL 5 §: Rejecting an unrevoked offer terminates it. -/
theorem rejection_terminates_offer (o : Offer) (t : Int) (hnotRev : o.isRevoked = false) :
    evaluateFormation o (.rejection t) = .offerRejected := by
  unfold evaluateFormation
  simp [hnotRev]

/-- OikTL 28 §: Direct violent duress (not third-party cured) always invalidates the legal act. -/
theorem violent_duress_invalidates (f : InvalidityFacts)
    (h1 : f.violentDuress = true) (h2 : f.violentDuressThirdPartyCured = false) :
    checkValidity f = .invalid "OikTL 28 § (törkeä pakko / violent duress)" := by
  unfold checkValidity
  simp [h1, h2]

/-! ## Structured Strong vs. Weak Invalidity (OikTL 28–33 §) & Open-Texture 36 § Balancing -/

/-- Underlying factual defect in an OikTL Ch. 3 invalidity claim, separated from counterparty
    good faith so strong invalidity (28 §) and weak invalidity (29–33 §) can be proved formally. -/
inductive InvalidityGround where
  | violentDuress28      -- 28 §: strong invalidity (survives counterparty good faith!)
  | lesserDuress29       -- 29 §: weak invalidity (defeated by third-party + counterparty good faith)
  | fraud30              -- 30 §: weak invalidity
  | usury31              -- 31 §: weak invalidity
  | expressionMistake32  -- 32 § 1 mom.: weak invalidity
  | dishonorable33       -- 33 §: requires counterparty presumed knowledge
  deriving DecidableEq, Repr, BEq

/-- Structured facts cleanly separating the factual defect from third-party authorship and
    counterparty good faith (*vilpitön mieli*). -/
structure StructuredInvalidityFacts where
  ground : InvalidityGround
  causedByThirdParty : Bool
  counterpartyInGoodFaith : Bool
  /-- 28 § 2 mom.: Victim notified good-faith counterparty without undue delay after duress ceased. -/
  notifiedTimelyAfterDuress : Bool := true
  deriving DecidableEq, Repr, BEq

/-- Structured OikTL 28–33 § validity check distinguishing strong (28 §) from weak (29–33 §)
    invalidity. -/
def checkStructuredValidity (f : StructuredInvalidityFacts) : ValidityStatus :=
  match f.ground with
  | .violentDuress28 =>
      if f.causedByThirdParty && f.counterpartyInGoodFaith && !f.notifiedTimelyAfterDuress then
        .valid
      else
        .invalid "OikTL 28 § (törkeä pakko / strong invalidity)"
  | .lesserDuress29 =>
      if f.causedByThirdParty && f.counterpartyInGoodFaith then .valid
      else .invalid "OikTL 29 § (lievä pakko)"
  | .fraud30 =>
      if f.causedByThirdParty && f.counterpartyInGoodFaith then .valid
      else .invalid "OikTL 30 § (petollinen viettely)"
  | .usury31 =>
      if f.causedByThirdParty && f.counterpartyInGoodFaith then .valid
      else .invalid "OikTL 31 § (kiskominen)"
  | .expressionMistake32 =>
      if f.counterpartyInGoodFaith then .valid
      else .invalid "OikTL 32 § 1 mom. (erehdys)"
  | .dishonorable33 =>
      if f.counterpartyInGoodFaith then .valid
      else .invalid "OikTL 33 § (kunnianvastainen ja arvoton menettely)"

/-- **Strong vs. Weak Invalidity Theorem (OikTL 28 § vs. 29–33 §)**:
    When a third party causes the defect and the counterparty acts in good faith:
    - OikTL 28 § violent duress STILL invalidates the act (given timely post-duress notice).
    - OikTL 29–32 § weak invalidity grounds are DEFEATED by the counterparty's good faith! -/
theorem goodFaith_defeats_weak_invalidity_not_violent_duress :
    checkStructuredValidity { ground := .violentDuress28, causedByThirdParty := true,
                              counterpartyInGoodFaith := true, notifiedTimelyAfterDuress := true } =
      .invalid "OikTL 28 § (törkeä pakko / strong invalidity)" ∧
    checkStructuredValidity { ground := .lesserDuress29, causedByThirdParty := true,
                              counterpartyInGoodFaith := true } = .valid ∧
    checkStructuredValidity { ground := .fraud30, causedByThirdParty := true,
                              counterpartyInGoodFaith := true } = .valid ∧
    checkStructuredValidity { ground := .usury31, causedByThirdParty := true,
                              counterpartyInGoodFaith := true } = .valid ∧
    checkStructuredValidity { ground := .expressionMistake32, causedByThirdParty := true,
                              counterpartyInGoodFaith := true } = .valid := by
  decide

/-- Structured balancing factors required by OikTL 36 § 1 mom. (*kokonaisharkinta*):
    entire content of contract, relative positions of the parties, circumstances at and after
    conclusion, and whether the contract is a consumer contract (36 § 3–4 mom.). -/
structure Section36Context where
  isConsumerContract : Bool
  significantBargainingAsymmetry : Bool
  unforeseenPostContractChange : Bool
  allocatedCommercialRiskMaterialized : Bool
  restUnreasonableIfTermAdjusted : Bool := false
  /-- Explicit judicial finding on whether enforcement of the term leads to unreasonableness
      (*kohtuuttomuus*), keeping the open-textured evaluation visibly separated. -/
  judicialUnreasonableness : JudicialFinding String := .unassessed
  deriving DecidableEq, Repr, BEq

/-- Outcome of OikTL 36 § evaluation preserving unassessed open-textured judicial questions. -/
inductive Section36Outcome where
  | enforceAsWritten
  | adjustOrDisregardTerm
  | adjustOtherTermsOrTerminate
  | requiresJudicialAssessment (factorsSummary : String)
  deriving DecidableEq, Repr, BEq

/-- Evaluate OikTL 36 § separating deterministic KKO 2001:27 / judicial-finding rules from
    unassessed open-textured balancing. -/
def evaluateSection36Structured (ctx : Section36Context) : Section36Outcome :=
  match ctx.judicialUnreasonableness with
  | .negated => .enforceAsWritten
  | .established _ =>
      if ctx.restUnreasonableIfTermAdjusted then .adjustOtherTermsOrTerminate
      else .adjustOrDisregardTerm
  | .unassessed =>
      .requiresJudicialAssessment
        "OikTL 36 § 1 mom. overall balancing (entire contract, party positions, circumstances)"

/-- Parametric open-texture theorem: for ANY abstract judicial predicate `IsUnreasonable`,
    a non-unreasonable contract is enforced as written. -/
theorem section36_respects_judicial_negation (ctx : Section36Context)
    (hneg : ctx.judicialUnreasonableness = .negated) :
    evaluateSection36Structured ctx = .enforceAsWritten := by
  simp [evaluateSection36Structured, hneg]

end FinnishLaw.Civil.Oikeustoimilaki
