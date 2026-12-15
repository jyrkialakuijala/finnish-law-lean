import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Yrityssaneerauslaki (47/1993) & Laki holhoustoimesta (442/1999)
Restructuring of Enterprises Act & Guardianship Services Act (2026)

Sources: Finlex Open Data consolidated statutes
1. Laki yrityksen saneerauksesta (47/1993, YSL-san):
   - ELI: `http://data.finlex.fi/eli/sd/1993/47/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1993/47/fin@20251422`
2. Laki holhoustoimesta (442/1999, HolhTL):
   - ELI: `http://data.finlex.fi/eli/sd/1999/442/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1999/442/fin@20260114`

Formalizes:
- YSL-san 52 §: Dual creditor-class approval majority for a corporate restructuring program:
  strictly **> 50% of participating creditors by headcount** AND strictly **> 50% of
  participating claims by Euro value** within each impaired creditor class!
- HolhTL 2 §, 24–26 §: Legal capacity of a minor (< 18) or incapacitated ward (*vajaavaltainen*):
  may independently execute ONLY (1) ordinary low-value transactions (24 §), OR (2) disposition
  of own work earnings / guardian-allocated allowance (25 §); all other acts require guardian
  consent/ratification (26 §)!
- HolhTL 34 §: Transactions by a guardian requiring explicit **DVV Guardianship Authority permit**
  (*holhousviranomaisen lupa*: real estate/housing-share sale or purchase, taking loans, giving
  guarantees, estate division without executor)!
-/

namespace FinnishLaw.Insolvency.SaneerausJaHolhous

open FinnishLaw.Core

/-! ## Part I: Laki yrityksen saneerauksesta (47/1993, 52 §) — Restructuring Class Voting -/

/-- Voting tally inside a single impaired creditor class (YSL-san 52 § 1 mom. 1 kohta). -/
structure CreditorClassVote where
  creditorsFor : Nat
  creditorsAgainst : Nat
  claimsForCents : NatCents
  claimsAgainstCents : NatCents
  deriving DecidableEq, Repr, BEq

/-- YSL-san 52 § 1 mom. 1 kohta: A creditor class approves the restructuring program iff
    BOTH headcount AND claim value achieve a strict > 50% majority! -/
def CreditorClassVote.approves (v : CreditorClassVote) : Bool :=
  v.creditorsFor > v.creditorsAgainst &&
  v.claimsForCents > v.claimsAgainstCents

/-- Overall approval across all impaired creditor classes (YSL-san 52 §). -/
def allCreditorClassesApprove (classes : List CreditorClassVote) : Bool :=
  classes.all CreditorClassVote.approves

/-! ## Part II: Laki holhoustoimesta (442/1999) — Legal Capacity & Guardian Permits -/

/-- Facts of a contract entered into by a minor (< 18) or legally incompetent ward (HolhTL 24–26 §). -/
structure WardContractFacts where
  isLegallyIncompetentOrMinor : Bool
  /-- 24 § 1 mom.: Ordinary and minor in significance (*tavanomainen ja merkitykseltään vähäinen*). -/
  isOrdinaryAndMinor : Bool := false
  /-- 25 § 1 mom.: Funded solely from ward's own work earnings or guardian-allocated funds. -/
  usesOwnWorkEarningsOrAllowance : Bool := false
  /-- 26 §: Guardian gave prior consent or subsequent ratification. -/
  guardianConsentedOrRatified : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Whether a contract binds the party under HolhTL 24–26 §. -/
def isWardContractBinding (f : WardContractFacts) : Bool :=
  !f.isLegallyIncompetentOrMinor ||
  f.isOrdinaryAndMinor ||
  f.usesOwnWorkEarningsOrAllowance ||
  f.guardianConsentedOrRatified

/-- Major transactions requiring DVV Guardianship Authority permit under HolhTL 34 §. -/
inductive GuardianTransactionKind where
  | everydayMaintenance
  | realEstateOrHousingShareSaleOrPurchase -- 34 § 1 mom. 1 & 10 kohta
  | takingNonStateLoan                     -- 34 § 1 mom. 4 kohta
  | grantingGuaranteeOrPledgeForOther      -- 34 § 1 mom. 5 kohta
  | contractualEstateDivision              -- 34 § 1 mom. 9 kohta
  deriving DecidableEq, Repr, BEq

def requiresDVVPermit : GuardianTransactionKind → Bool
  | .everydayMaintenance => false
  | _                    => true

/-! ## Formal Restructuring & Guardianship Theorems -/

/-- YSL-san 52 §: Winning by Euro claim value alone WITHOUT winning a headcount majority of
    creditors NEVER approves a creditor class! -/
theorem claim_value_alone_cannot_approve_class (v : CreditorClassVote)
    (hhead : v.creditorsFor ≤ v.creditorsAgainst) :
    v.approves = false := by
  unfold CreditorClassVote.approves
  have hnot : ¬ (v.creditorsFor > v.creditorsAgainst) := by omega
  simp [hnot]

/-- HolhTL 25 §: A minor disposing of their own work earnings enters a binding transaction
    without needing guardian consent! -/
theorem minor_own_earnings_transaction_binds (f : WardContractFacts)
    (hearn : f.usesOwnWorkEarningsOrAllowance = true) :
    isWardContractBinding f = true := by
  unfold isWardContractBinding
  simp [hearn]

/-- HolhTL 24–26 §: A major contract (not ordinary/minor, not own earnings) by a minor without
    guardian consent or ratification is NOT binding! -/
theorem major_unconsented_minor_contract_nonbinding :
    isWardContractBinding {
      isLegallyIncompetentOrMinor := true
      isOrdinaryAndMinor := false
      usesOwnWorkEarningsOrAllowance := false
      guardianConsentedOrRatified := false
    } = false := by
  rfl

/-- HolhTL 34 §: Real estate/housing-share transactions, non-state loans, guarantees, and
    contractual estate divisions ALWAYS require explicit Guardianship Authority (DVV) permit. -/
theorem major_guardian_acts_require_dvv_permit :
    requiresDVVPermit .realEstateOrHousingShareSaleOrPurchase = true ∧
    requiresDVVPermit .takingNonStateLoan = true ∧
    requiresDVVPermit .grantingGuaranteeOrPledgeForOther = true ∧
    requiresDVVPermit .contractualEstateDivision = true := by
  decide

end FinnishLaw.Insolvency.SaneerausJaHolhous
