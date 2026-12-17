import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Core.Deontic

/-!
# Suomen perustuslaki (731/1999) — Constitution of Finland

Source: Finlex Open Data consolidated statute
- ELI: `http://data.finlex.fi/eli/sd/1999/731/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/1999/731/fin@20180817`

Formalizes key structural and procedural provisions:
- 14 §: Electoral and participatory rights (voting age 18, citizenship/residency rules)
- 24 §: Composition of Parliament (Eduskunta: 200 MPs, 4-year electoral term)
- 27 §: Eligibility and qualifications for the office of Representative (MP)
- 54 §: Election of the President of the Republic (native-born citizen, 2-term cap,
  two-round strict majority runoff)
- 72 §: Consideration of legislative proposals (two readings, ≥ 3-day interval)
- 73 §: Procedure for constitutional enactment and amendment (ordinary 2/3 post-election
  track vs urgent 5/6 + 2/3 track)
- 106 §: Primacy of the Constitution (*Perustuslain etusija*)
- 107 §: Subordination of lower-level enactments (*Lakia alemmanasteisten säädösten soveltamisrajoitus*)
-/

namespace FinnishLaw.Constitutional.Perustuslaki

open FinnishLaw.Core

/-- Statutory constants of the Constitution of Finland. -/
def parliamentSeats : Nat := 200          -- PL 24 §
def parliamentTermYears : Nat := 4        -- PL 24 §
def votingAgeYears : Nat := 18            -- PL 14 §
def presidentTermYears : Nat := 6         -- PL 54 §
def presidentMaxConsecutiveTerms : Nat := 2 -- PL 54 §
def presidentialNominationSignatures : Nat := 20000 -- PL 54 § 3 mom.
def minDaysBetweenReadings : Nat := 3     -- PL 72 § 2 mom.

/-! ## 14 § & 27 § Electoral Rights and Parliamentary Eligibility -/

/-- Citizenship status relevant to PL 14 § and 54 §. -/
inductive Citizenship where
  | finnishNative       -- Syntyperäinen Suomen kansalainen (PL 54 §)
  | finnishNaturalized  -- Suomen kansalainen (muu kuin syntyperäinen)
  | otherEUCitizen      -- Muu Euroopan unionin kansalainen
  | thirdCountryNational
  deriving DecidableEq, Repr, BEq

def Citizenship.isFinnish : Citizenship → Bool
  | .finnishNative | .finnishNaturalized => true
  | _ => false

/-- Type of election under PL 14 §. -/
inductive ElectionKind where
  | parliamentary  -- Eduskuntavaalit / valtiolliset vaalit
  | presidential   -- Presidentinvaali
  | european       -- Euroopan parlamentin vaalit
  | municipal      -- Kunnallisvaalit
  deriving DecidableEq, Repr, BEq

/-- Offices incompatible with serving as a Member of Parliament under PL 27 § 2–3 mom. -/
inductive PublicOffice where
  | none
  | militaryOfficer            -- Sotilasvirka (cannot be elected)
  | chancellorOfJustice        -- Valtioneuvoston oikeuskansleri
  | parliamentaryOmbudsman     -- Eduskunnan oikeusasiamies
  | supremeCourtJustice        -- Korkeimman oikeuden jäsen
  | supremeAdminCourtJustice   -- Korkeimman hallinto-oikeuden jäsen
  | prosecutorGeneral          -- Valtakunnansyyttäjä
  | presidentOfRepublic        -- Tasavallan presidentti
  deriving DecidableEq, Repr, BEq

/-- Person profile for constitutional electoral/eligibility assessment. -/
structure PersonProfile where
  citizenship : Citizenship
  ageYears : Nat
  residentInFinland : Bool
  permanentResidentInFinland : Bool
  legallyIncompetent : Bool := false -- Vajaavaltainen (holhoustoimilaki)
  office : PublicOffice := .none
  consecutivePresidentialTermsServed : Nat := 0
  deriving DecidableEq, Repr, BEq

/-- Right to vote under PL 14 § 1–3 mom. -/
def hasRightToVote (p : PersonProfile) (kind : ElectionKind) : Bool :=
  if p.ageYears < votingAgeYears then
    false
  else
    match kind with
    | .parliamentary | .presidential => p.citizenship.isFinnish
    | .european => p.citizenship.isFinnish || (p.citizenship == .otherEUCitizen && p.residentInFinland)
    | .municipal => p.citizenship.isFinnish || p.permanentResidentInFinland

/-- Eligibility to be elected and serve as Member of Parliament under PL 27 §. -/
def isEligibleForParliament (p : PersonProfile) : Bool :=
  hasRightToVote p .parliamentary && !p.legallyIncompetent && p.office == .none

/-- Eligibility to be elected President of the Republic under PL 54 § 1 mom. -/
def isEligibleForPresident (p : PersonProfile) : Bool :=
  p.citizenship == .finnishNative &&
  p.ageYears ≥ votingAgeYears &&
  p.consecutivePresidentialTermsServed < presidentMaxConsecutiveTerms

/-! ## 54 § Presidential Election Outcome -/

/-- Result of the first round of a Finnish presidential election (PL 54 § 2 mom.). -/
inductive PresidentialRound1Outcome where
  | electedUnopposed (candidateId : Nat)
  | electedFirstRound (candidateId : Nat)
  | runoffRequired (firstId secondId : Nat)
  | invalidNoVotes
  deriving DecidableEq, Repr, BEq

/-- Evaluate PL 54 § 2 mom.: candidate with strictly more than half of cast votes wins;
    single candidate wins without vote; otherwise top two proceed to runoff. -/
def evaluatePresidentialRound1 (votes : List (Nat × Nat)) : PresidentialRound1Outcome :=
  match votes with
  | [] => .invalidNoVotes
  | [(cid, _)] => .electedUnopposed cid
  | _ =>
    let totalVotes := votes.foldl (fun acc (_, v) => acc + v) 0
    if totalVotes == 0 then
      .invalidNoVotes
    else
      -- Find top two candidates
      let sorted := votes.mergeSort (fun a b => a.2 ≥ b.2)
      match sorted with
      | (c1, v1) :: (c2, _) :: _ =>
        if 2 * v1 > totalVotes then .electedFirstRound c1
        else .runoffRequired c1 c2
      | _ => .invalidNoVotes

/-! ## 72 § & 73 § Legislative and Constitutional Amendment Procedures -/

/-- Vote tally for a parliamentary plenary decision. -/
structure VoteTally where
  votesFor : Nat
  votesAgainst : Nat
  deriving DecidableEq, Repr, BEq

def VoteTally.totalCast (t : VoteTally) : Nat := t.votesFor + t.votesAgainst

/-- Simple majority (*äänten enemmistö*): strictly more votes for than against. -/
def VoteTally.isSimpleMajority (t : VoteTally) : Bool :=
  t.votesFor > t.votesAgainst

/-- At least two-thirds of cast votes (*vähintään kaksi kolmasosaa annetuista äänistä*, PL 73 §).
    Exact integer check: `3 * votesFor ≥ 2 * totalCast` (with `totalCast > 0`). -/
def VoteTally.isTwoThirdsMajority (t : VoteTally) : Bool :=
  t.totalCast > 0 && 3 * t.votesFor ≥ 2 * t.totalCast

/-- At least five-sixths of cast votes (*vähintään viisi kuudesosaa annetuista äänistä*, PL 73 § 2 mom.).
    Exact integer check: `6 * votesFor ≥ 5 * totalCast` (with `totalCast > 0`). -/
def VoteTally.isFiveSixthsMajority (t : VoteTally) : Bool :=
  t.totalCast > 0 && 6 * t.votesFor ≥ 5 * t.totalCast

/-- Ordinary Act passage record under PL 72 §. -/
structure OrdinaryBillProcedure where
  committeeReportIssued : Bool
  daysBetweenFirstAndSecondReading : Nat
  secondReadingVote : VoteTally
  deriving DecidableEq, Repr, BEq

/-- Valid passage of an ordinary Act under PL 72 §. -/
def isOrdinaryBillPassed (b : OrdinaryBillProcedure) : Bool :=
  b.committeeReportIssued &&
  b.daysBetweenFirstAndSecondReading ≥ minDaysBetweenReadings &&
  b.secondReadingVote.isSimpleMajority

/-- Constitutional amendment procedure tracks under PL 73 §. -/
inductive ConstitutionalAmendmentTrack where
  /-- Ordinary track (PL 73 § 1 mom.): approved to be left in abeyance by simple majority,
      then approved unchanged after general election by ≥ 2/3 of cast votes. -/
  | ordinary
      (abeyanceVote : VoteTally)
      (electionHeldBetween : Bool)
      (textUnchanged : Bool)
      (postElectionVote : VoteTally)
  /-- Urgent track (PL 73 § 2 mom.): declared urgent by ≥ 5/6 of cast votes,
      then approved in the same Parliament by ≥ 2/3 of cast votes. -/
  | urgent
      (urgencyVote : VoteTally)
      (adoptionVote : VoteTally)
  deriving DecidableEq, Repr, BEq

/-- Valid enactment of a constitutional amendment under PL 73 §. -/
def isConstitutionalAmendmentValid : ConstitutionalAmendmentTrack → Bool
  | .ordinary abeyance electionHeld unchanged postVote =>
    abeyance.isSimpleMajority && electionHeld && unchanged && postVote.isTwoThirdsMajority
  | .urgent urgency adoption =>
    urgency.isFiveSixthsMajority && adoption.isTwoThirdsMajority

/-! ## 106 § & 107 § Constitutional Primacy and Subordinate Enactment Control -/

/-- Court decision under PL 106 § (*Perustuslain etusija*):
    If, in a matter being tried by a court of law, the application of an Act would be in
    manifest conflict (*ilmeinen ristiriita*) with the Constitution, the court shall give
    primacy to the provision in the Constitution. -/
inductive Section106Outcome where
  | applyAct
  | givePrimacyToConstitution
  deriving DecidableEq, Repr, BEq

def applySection106 (manifestConflictWithConstitution : Bool) : Section106Outcome :=
  if manifestConflictWithConstitution then .givePrimacyToConstitution else .applyAct

/-- Decision by a court or any public authority under PL 107 §:
    If a provision in a Decree or another statute of lower rank than an Act conflicts
    with the Constitution or another Act, it may not be applied. -/
def mayApplySubordinateProvision (rank : NormRank) (conflictsWithConstitutionOrAct : Bool) : Bool :=
  if rank.precedence < NormRank.actOfParliament.precedence && conflictsWithConstitutionOrAct then
    false
  else
    true

/-! ## Formal Constitutional Theorems -/

/-- A 5/6 urgency supermajority (PL 73 § 2 mom.) strictly implies a 2/3 supermajority. -/
theorem five_sixths_implies_two_thirds (t : VoteTally)
    (h : t.isFiveSixthsMajority = true) : t.isTwoThirdsMajority = true := by
  unfold VoteTally.isFiveSixthsMajority VoteTally.isTwoThirdsMajority VoteTally.totalCast at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- A 2/3 supermajority (PL 73 §) always implies a strict simple majority. -/
theorem two_thirds_implies_simple_majority (t : VoteTally)
    (h : t.isTwoThirdsMajority = true) : t.isSimpleMajority = true := by
  unfold VoteTally.isTwoThirdsMajority VoteTally.isSimpleMajority VoteTally.totalCast at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- An urgent constitutional amendment passed with identical votes on both motions
    passes automatically if the single tally reaches 5/6. -/
theorem urgent_amendment_same_tally_valid (t : VoteTally)
    (h : t.isFiveSixthsMajority = true) :
    isConstitutionalAmendmentValid (.urgent t t) = true := by
  simp [isConstitutionalAmendmentValid, h, five_sixths_implies_two_thirds t h]

/-- PL 54 § 1 mom. two-term cap: anyone who has served 2 consecutive terms is ineligible. -/
theorem president_two_term_limit (p : PersonProfile)
    (h : p.consecutivePresidentialTermsServed ≥ 2) :
    isEligibleForPresident p = false := by
  unfold isEligibleForPresident presidentMaxConsecutiveTerms
  have hlt : ¬ (p.consecutivePresidentialTermsServed < 2) := by omega
  simp [hlt]

/-- PL 107 §: No Government Decree, Ministry Decree, or Authority Regulation conflicting
    with an Act or the Constitution may be applied. -/
theorem section107_bars_conflicting_decree :
    mayApplySubordinateProvision .governmentDecree true = false ∧
    mayApplySubordinateProvision .ministryDecree true = false ∧
    mayApplySubordinateProvision .authorityRegulation true = false := by
  decide

/-- PL 14 § & 27 §: Eligibility for Parliament implies the right to vote in parliamentary elections. -/
theorem parliament_eligibility_implies_voting_right (p : PersonProfile)
    (h : isEligibleForParliament p = true) :
    hasRightToVote p .parliamentary = true := by
  unfold isEligibleForParliament at h
  simp only [Bool.and_eq_true] at h
  exact h.1.1

/-! ## Wiring PL 106 § & 107 § to `Core.Deontic.ContextualNorm` and Proof-Carrying Judgments -/

/-- Statutory reference to Suomen perustuslaki (731/1999) 106 §. -/
def pl106SectionRef : SectionRef :=
  { statute := Statutes.perustuslaki, sectionNum := "106 §" }

/-- Statutory reference to Suomen perustuslaki (731/1999) 107 §. -/
def pl107SectionRef : SectionRef :=
  { statute := Statutes.perustuslaki, sectionNum := "107 §" }

/-- Proof-carrying constitutional norm-conflict judgment wiring `Perustuslaki` directly to
    `Core.Deontic.resolveContextualConflict`, recording both the forum/severity outcome and
    the exact PL 106 § / 107 § statutory citation plus open-texture premise status. -/
def evaluateConstitutionalConflict {Ctx Act : Type} [DecidableEq Act]
    (constNorm otherNorm : ContextualNorm Ctx Act)
    (ctx : Ctx) (asOf : Date)
    (forum : ConflictForum) (severity : ConflictSeverity) :
    LegalJudgment ContextualConflictOutcome :=
  let outcome := resolveContextualConflict constNorm otherNorm ctx asOf forum severity
  let ref :=
    if otherNorm.source.statute.rank.isSubordinate then pl107SectionRef else pl106SectionRef
  let rationale :=
    match outcome with
    | .compatible => "No active normative conflict in context"
    | .firstPrevails .pl106ConstitutionalPrimacy =>
        "PL 106 §: Court gives primacy to Constitution over Act in manifest conflict"
    | .firstPrevails .pl107SubordinateDisapplication =>
        "PL 107 §: Conflicting subordinate decree/regulation disapplied"
    | .conformingInterpretationRequired =>
        "PL 106 § limit: non-court forum or non-manifest conflict requires conforming interpretation"
    | _ => "Resolved under general Finnish norm-hierarchy rules"
  { value := outcome
    provisions := [ref, constNorm.source, otherNorm.source]
    rationale := rationale
    premises := [
      ("Normative rank hierarchy (PL 106-107 §)", .deterministic),
      ("Manifestness of constitutional conflict (ilmeinen ristiriita)", .judicialOpenTexture)
    ] }

/-- **Cross-Module PL 106 § Theorem**: Wired to `Core.Deontic.resolveContextualConflict`,
    the Constitution prevails over a conflicting Act of Parliament in a court of law when
    the conflict is manifest, and requires constitution-conforming interpretation otherwise. -/
theorem perustuslaki_106_wired_to_deontic {Ctx Act : Type} [DecidableEq Act]
    (c a : ContextualNorm Ctx Act) (ctx : Ctx) (asOf : Date)
    (hact : c.act = a.act)
    (hvc : c.validity.contains asOf = true) (hva : a.validity.contains asOf = true)
    (hac : c.applies ctx = true) (haa : a.applies ctx = true)
    (hconf : c.modality.conflicts a.modality = true)
    (hrc : c.source.statute.rank = .constitution)
    (hra : a.source.statute.rank = .actOfParliament) :
    (evaluateConstitutionalConflict c a ctx asOf .courtOfLaw .manifest).value =
      .firstPrevails .pl106ConstitutionalPrimacy ∧
    (evaluateConstitutionalConflict c a ctx asOf .administrativeAuthority .manifest).value =
      .conformingInterpretationRequired ∧
    (evaluateConstitutionalConflict c a ctx asOf .courtOfLaw .ordinary).value =
      .conformingInterpretationRequired := by
  refine ⟨?_, ?_, ?_⟩
  · exact resolveContextualConflict_pl106_court_manifest c a ctx asOf false false
      hact hvc hva hac haa hconf hrc hra
  · exact resolveContextualConflict_pl106_non_court_or_ordinary c a ctx asOf
      .administrativeAuthority .manifest false false hact hvc hva hac haa hconf hrc hra
      (Or.inl (by decide))
  · exact resolveContextualConflict_pl106_non_court_or_ordinary c a ctx asOf
      .courtOfLaw .ordinary false false hact hvc hva hac haa hconf hrc hra
      (Or.inr (by decide))

/-- **Cross-Module PL 107 § Theorem**: A subordinate decree conflicting with the Constitution
    is disapplied in EVERY forum (both courts and administrative authorities). -/
theorem perustuslaki_107_wired_to_deontic {Ctx Act : Type} [DecidableEq Act]
    (c sub : ContextualNorm Ctx Act) (ctx : Ctx) (asOf : Date)
    (forum : ConflictForum) (severity : ConflictSeverity)
    (hact : c.act = sub.act)
    (hvc : c.validity.contains asOf = true) (hvs : sub.validity.contains asOf = true)
    (hac : c.applies ctx = true) (has : sub.applies ctx = true)
    (hconf : c.modality.conflicts sub.modality = true)
    (hrc : c.source.statute.rank = .constitution)
    (hrsub : sub.source.statute.rank.isSubordinate = true) :
    (evaluateConstitutionalConflict c sub ctx asOf forum severity).value =
      .firstPrevails .pl107SubordinateDisapplication :=
  resolveContextualConflict_pl107_any_forum c sub ctx asOf forum severity false false
    hact hvc hvs hac has hconf (Or.inl hrc) hrsub

end FinnishLaw.Constitutional.Perustuslaki
