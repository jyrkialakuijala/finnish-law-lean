import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Osakeyhtiölaki (624/2006) — Limited Liability Companies Act (OYL)

Source: Finlex Open Data consolidated statute (2026)
- ELI: `http://data.finlex.fi/eli/sd/2006/624/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/2006/624/fin@20260558`

Formalizes key corporate governance, capital maintenance, and minority protection rules:
- 5 luku 26–27 §: Ordinary majority (> 1/2 of votes) vs. qualified supermajority
  (*määräenemmistöpäätös*: ≥ 2/3 of BOTH votes cast AND shares represented at meeting!)
- 13 luku 2 § & 5 §: Dual protection for dividend / equity distributions:
  1. Balance-sheet distributable equity test (*tasetesti*, 13:5 §: unrestricted equity minus
     bylaw reserves and capitalized development expenses)
  2. Solvency test (*maksukykyisyystesti*, 13:2 §: distribution must not cause insolvency)
- 18 luku 1 §: Squeeze-out & sell-out threshold (*lunastusoikeus ja -velvollisuus*):
  strictly more than 9/10 (> 90%) of BOTH all shares AND all votes!
- 20 luku 23 §: Duty to register loss of share capital (*oman pääoman menettäminen*) when
  equity turns negative, and > 50% share-capital restoration test for removal of registration.
-/

namespace FinnishLaw.Corporate.Osakeyhtiolaki

open FinnishLaw.Core

/-! ## Chapter 5, 26–27 §: General Meeting Voting Thresholds -/

/-- Voting tally at a General Meeting (*yhtiökokous*) distinguishing votes and shares
    (critical in Finnish companies with multi-vote share classes!). -/
structure GeneralMeetingVote where
  votesFor : Nat
  votesAgainst : Nat
  sharesFor : Nat
  sharesRepresented : Nat
  deriving DecidableEq, Repr, BEq

def GeneralMeetingVote.totalVotesCast (v : GeneralMeetingVote) : Nat :=
  v.votesFor + v.votesAgainst

/-- OYL 5 luku 26 §: Ordinary resolution requires strictly more than half of votes cast. -/
def GeneralMeetingVote.passesOrdinary (v : GeneralMeetingVote) : Bool :=
  v.votesFor > v.votesAgainst

/-- OYL 5 luku 27 § (*Määräenemmistöpäätös*): Qualified majority requires AT LEAST 2/3 of
    votes cast AND AT LEAST 2/3 of shares represented at the meeting! -/
def GeneralMeetingVote.passesQualifiedTwoThirds (v : GeneralMeetingVote) : Bool :=
  v.totalVotesCast > 0 &&
  v.sharesRepresented > 0 &&
  3 * v.votesFor ≥ 2 * v.totalVotesCast &&
  3 * v.sharesFor ≥ 2 * v.sharesRepresented

/-! ## Chapter 13, 2 § & 5 §: Dividend / Equity Distribution Tests (*Varojen jakaminen*) -/

/-- Corporate balance-sheet & solvency snapshot for evaluating a proposed distribution (OYL Ch. 13). -/
structure DistributionCheck where
  unrestrictedEquityCents : EuroCents        -- Vapaa oma pääoma (13:5 §)
  bylawRestrictedCents : NatCents := 0       -- Yhtiöjärjestyksen mukaan jakamatta jätettävät
  capitalizedDevCostsCents : NatCents := 0   -- Taseeseen aktivoidut kehitysmenot (KPL)
  proposedDistributionCents : NatCents
  /-- 13:2 §: True if company is insolvent or distribution would cause insolvency. -/
  wouldBeInsolvent : Bool
  deriving DecidableEq, Repr, BEq

/-- Maximum distributable amount under the balance-sheet test (OYL 13 luku 5 §). -/
def maxDistributableEquityCents (c : DistributionCheck) : EuroCents :=
  c.unrestrictedEquityCents - Int.ofNat c.bylawRestrictedCents - Int.ofNat c.capitalizedDevCostsCents

/-- Whether a dividend / asset distribution is lawful under OYL 13 luku 2 § & 5 §:
    BOTH the solvency test (13:2 §) AND the balance-sheet test (13:5 §) must pass! -/
def isDistributionLawful (c : DistributionCheck) : Bool :=
  !c.wouldBeInsolvent &&
  decide (Int.ofNat c.proposedDistributionCents ≤ maxDistributableEquityCents c)

/-! ## Chapter 18, 1 §: Squeeze-Out & Sell-Out Threshold (> 90% of Shares AND Votes) -/

/-- Ownership stake for evaluating OYL 18 luku 1 § squeeze-out / sell-out rights. -/
structure MajorityStake where
  heldShares : Nat
  totalShares : Nat
  heldVotes : Nat
  totalVotes : Nat
  deriving DecidableEq, Repr, BEq

/-- OYL 18 luku 1 § 1 mom.: Strictly more than 9/10 of ALL shares AND strictly more than 9/10
    of ALL votes triggers mutual squeeze-out right and minority sell-out right. -/
def triggersSqueezeOut (s : MajorityStake) : Bool :=
  s.totalShares > 0 &&
  s.totalVotes > 0 &&
  10 * s.heldShares > 9 * s.totalShares &&
  10 * s.heldVotes > 9 * s.totalVotes

/-! ## Chapter 20, 23 §: Loss of Share Capital (*Oman pääoman menettäminen*) -/

/-- OYL 20 luku 23 § 1 mom.: Board must notify Trade Register without delay when adjusted
    equity (including Ch. 12 capital loans *pääomalaina*) is strictly negative (`< 0`). -/
def mustRegisterLossOfEquity (adjustedEquityCents : EuroCents) : Bool :=
  decide (adjustedEquityCents < 0)

/-- OYL 20 luku 23 § 1 mom.: Registration may be removed when adjusted equity strictly exceeds
    half of the registered share capital (`2 * equity > shareCapital`). -/
def mayRemoveLossOfEquityRegistration
    (adjustedEquityCents : EuroCents)
    (shareCapitalCents : NatCents) : Bool :=
  decide (2 * adjustedEquityCents > Int.ofNat shareCapitalCents)

/-! ## Formal Corporate Law Theorems -/

/-- OYL 5 luku 27 § → 26 §: Every qualified 2/3 supermajority resolution automatically
    satisfies the ordinary majority threshold! -/
theorem qualified_majority_implies_ordinary (v : GeneralMeetingVote)
    (h : v.passesQualifiedTwoThirds = true) :
    v.passesOrdinary = true := by
  unfold GeneralMeetingVote.passesQualifiedTwoThirds GeneralMeetingVote.passesOrdinary
    GeneralMeetingVote.totalVotesCast at *
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- OYL 13 luku 2 § (*Maksukykyisyystesti*): If a distribution would cause insolvency, it is
    ALWAYS unlawful — even with massive positive unrestricted equity on the balance sheet! -/
theorem solvency_test_overrides_balance_sheet (c : DistributionCheck)
    (hins : c.wouldBeInsolvent = true) :
    isDistributionLawful c = false := by
  unfold isDistributionLawful
  simp [hins]

/-- OYL 18 luku 1 §: Holding exactly 90% of shares/votes does NOT trigger squeeze-out;
    the statute requires STRICTLY more than 9/10 (`> 90%`)! -/
theorem exact_90_percent_does_not_trigger_squeezeout (k : Nat) :
    triggersSqueezeOut {
      heldShares := 9 * k, totalShares := 10 * k,
      heldVotes := 9 * k, totalVotes := 10 * k
    } = false := by
  unfold triggersSqueezeOut
  have hnot : ¬ (10 * (9 * k) > 9 * (10 * k)) := by omega
  simp [hnot]

/-- OYL 20 luku 23 §: A company with negative equity triggers loss-of-equity registration AND
    cannot simultaneously qualify for removing the registration. -/
theorem negative_equity_cannot_remove_registration
    (eq : Int) (cap : Nat) (hneg : eq < 0) :
    mustRegisterLossOfEquity eq = true ∧
    mayRemoveLossOfEquityRegistration eq cap = false := by
  unfold mustRegisterLossOfEquity mayRemoveLossOfEquityRegistration
  dsimp only [EuroCents, NatCents]
  have h1 : decide (eq < 0) = true := decide_eq_true hneg
  have h2 : ¬ (2 * eq > Int.ofNat cap) := by
    have h0 : (0 : Int) ≤ (cap : Int) := Int.natCast_nonneg cap
    change ¬ (2 * eq > (cap : Int))
    omega
  exact ⟨h1, decide_eq_false h2⟩

/-! ## Proof-Carrying Algebraic Corporate Distribution Decision (OYL 13 luku 2 § & 5 §) -/

/-- Algebraic corporate distribution decision separating OYL 13:2 § solvency failure from
    OYL 13:5 § balance-sheet distributable-equity shortfall. -/
inductive DistributionDecision where
  | lawful (headroomCents : EuroCents)
  | unlawfulInsolvencyOnly
  | unlawfulExceedsBalanceSheetOnly (shortfallCents : EuroCents)
  | unlawfulBothSolvencyAndBalanceSheet (shortfallCents : EuroCents)
  deriving DecidableEq, Repr, BEq

/-- Proof-carrying distribution judgment bound directly to `Statutes.osakeyhtiolaki` (624/2006). -/
def evaluateDistributionDecision (c : DistributionCheck) : LegalJudgment DistributionDecision :=
  let maxDist := maxDistributableEquityCents c
  let proposed := Int.ofNat c.proposedDistributionCents
  let balancePasses := decide (proposed ≤ maxDist)
  if !c.wouldBeInsolvent && balancePasses then
    { value := .lawful (maxDist - proposed)
      provisions := [
        { statute := Statutes.osakeyhtiolaki, chapter := some "13 luku", sectionNum := "2 §" },
        { statute := Statutes.osakeyhtiolaki, chapter := some "13 luku", sectionNum := "5 §" }
      ]
      rationale := "Distribution satisfies both OYL 13:2 § solvency test and 13:5 § balance-sheet test"
      premises := [
        ("Balance-sheet unrestricted equity cap (OYL 13:5 §)", .deterministic),
        ("Solvency assessment (OYL 13:2 § maksukykyisyystesti)", .judicialOpenTexture)
      ] }
  else if c.wouldBeInsolvent && balancePasses then
    { value := .unlawfulInsolvencyOnly
      provisions := [{ statute := Statutes.osakeyhtiolaki, chapter := some "13 luku", sectionNum := "2 §" }]
      rationale := "Blocked by OYL 13:2 § solvency test despite sufficient balance-sheet equity"
      premises := [("Solvency assessment (OYL 13:2 § maksukykyisyystesti)", .judicialOpenTexture)] }
  else if !c.wouldBeInsolvent && !balancePasses then
    { value := .unlawfulExceedsBalanceSheetOnly (proposed - maxDist)
      provisions := [{ statute := Statutes.osakeyhtiolaki, chapter := some "13 luku", sectionNum := "5 §" }]
      rationale := "Blocked by OYL 13:5 §: proposed distribution exceeds distributable unrestricted equity"
      premises := [("Balance-sheet unrestricted equity cap (OYL 13:5 §)", .deterministic)] }
  else
    { value := .unlawfulBothSolvencyAndBalanceSheet (proposed - maxDist)
      provisions := [
        { statute := Statutes.osakeyhtiolaki, chapter := some "13 luku", sectionNum := "2 §" },
        { statute := Statutes.osakeyhtiolaki, chapter := some "13 luku", sectionNum := "5 §" }
      ]
      rationale := "Blocked by BOTH OYL 13:2 § solvency test and OYL 13:5 § balance-sheet test"
      premises := [
        ("Balance-sheet unrestricted equity cap (OYL 13:5 §)", .deterministic),
        ("Solvency assessment (OYL 13:2 § maksukykyisyystesti)", .judicialOpenTexture)
      ] }

/-- Coherence between `evaluateDistributionDecision` and `isDistributionLawful`. -/
theorem distribution_decision_lawful_iff (c : DistributionCheck) :
    isDistributionLawful c = true ↔
      ∃ headroom, (evaluateDistributionDecision c).value = .lawful headroom := by
  unfold isDistributionLawful evaluateDistributionDecision
  dsimp only
  cases h1 : c.wouldBeInsolvent <;>
  cases h2 : decide (Int.ofNat c.proposedDistributionCents ≤ maxDistributableEquityCents c) <;>
  simp

end FinnishLaw.Corporate.Osakeyhtiolaki
