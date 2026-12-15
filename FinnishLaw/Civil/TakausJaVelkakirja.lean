import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Takauslaki (361/1999) & Velkakirjalaki (622/1947)
Act on Guarantees and Third-Party Pledges & Promissory Notes Act

Sources: Finlex Open Data consolidated statutes
1. Laki takauksesta ja vierasvelkapanttauksesta (361/1999):
   - ELI: `http://data.finlex.fi/eli/sd/1999/361/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1999/361/fin@20191133`
2. Velkakirjalaki (622/1947):
   - ELI: `http://data.finlex.fi/eli/sd/1947/622/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1947/622/fin@20100889`

Formalizes:
- Takauslaki 3 §: Secondary (*toissijainen*, statutory default) vs. primary (*omavelkainen*)
  vs. statutory deficiency home-loan guarantee (*täytetakaus*, 3 § 2 mom.)
- Takauslaki 5 §: Mandatory monetary cap AND time limit for general guarantees (*yleistakaus*)
- Takauslaki 19 § & 21 §: When creditor may demand payment from guarantor & 3-year limitation
- Takauslaki 28 §: Guarantor's statutory right of recourse (*takautumisoikeus*)
- Velkakirjalaki 2 §: Joint and several co-debtor liability (*yhteisvastuu*) & equal recourse
- Velkakirjalaki 15 § & 27 §: Negotiable (*juokseva*) vs. ordinary (*tavallinen*) promissory
  notes — good-faith defence cutoff (*väitesuoja*) vs. *nemo dat* assignment rule
-/

namespace FinnishLaw.Civil.TakausJaVelkakirja

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Takauslaki (361/1999) — Guarantees -/

/-- Guarantee type under Takauslaki 2–3 §. -/
inductive GuaranteeKind where
  | secondary      -- Toissijainen takaus (statutory default, 3 § 1 mom.)
  | primary        -- Omavelkainen takaus (creditor may claim immediately at maturity)
  | deficiencyHome -- Täytetakaus (mandatory for private guarantor on secured home loan, 3 § 2 mom.)
  deriving DecidableEq, Repr, BEq

/-- Resolve effective guarantee type under Takauslaki 3 § 1–2 mom.:
    - Private guarantor guaranteeing a lender's home/vacation-home loan secured by that home
      is ALWAYS a *täytetakaus* (3 § 2 mom., mandatory!).
    - Otherwise, if not expressly agreed as primary (*omavelkainen*), defaults to secondary. -/
def effectiveGuaranteeKind
    (isPrivateGuarantor : Bool)
    (isSecuredHomeLoanToLender : Bool)
    (expresslyAgreedPrimary : Bool) : GuaranteeKind :=
  if isPrivateGuarantor && isSecuredHomeLoanToLender then
    .deficiencyHome
  else if expresslyAgreedPrimary then
    .primary
  else
    .secondary

/-- Takauslaki 5 §: General guarantee (*yleistakaus*) validity for future unspecified debts.
    Requires BOTH a monetary upper cap AND a validity/accrual time limit; otherwise the
    guarantor is ONLY liable for concurrent/prior known debts! -/
structure GeneralGuaranteeTerms where
  monetaryCapCents : Option NatCents
  timeLimitSpecified : Bool
  isConcurrentOrPriorKnownDebt : Bool
  deriving DecidableEq, Repr, BEq

def generalGuaranteeCoversDebt (g : GeneralGuaranteeTerms) : Bool :=
  (g.monetaryCapCents.isSome && g.timeLimitSpecified) || g.isConcurrentOrPriorKnownDebt

/-- Takauslaki 21 § & 22 §: Whether creditor may presently demand payment from guarantor. -/
structure GuaranteeDemandFacts where
  kind : GuaranteeKind
  principalDebtMatured : Bool
  /-- 21 §: Failed enforcement, bankruptcy, debt restructuring, or insolvency stay. -/
  debtorInsolvencyOrFailedExecution : Bool := false
  /-- For deficiency guarantee (22 §): primary collateral realized or manifestly insufficient. -/
  collateralRealizedOrInsufficient : Bool := false
  deriving DecidableEq, Repr, BEq

def mayDemandFromGuarantor (f : GuaranteeDemandFacts) : Bool :=
  if !f.principalDebtMatured then false
  else
    match f.kind with
    | .primary => true
    | .secondary => f.debtorInsolvencyOrFailedExecution
    | .deficiencyHome => f.collateralRealizedOrInsufficient

/-- Takauslaki 19 §: Guarantee expires 3 years after principal debt maturity (unless interrupted). -/
def guaranteeLimitationDate (principalDueDate : Date) : Date :=
  statutoryDeadline principalDueDate (.years 3)

/-! ## Part II: Velkakirjalaki (622/1947) — Promissory Notes -/

/-- Type of promissory note under Velkakirjalaki Ch. 2 & Ch. 3. -/
inductive PromissoryNoteKind where
  | ordinary    -- Tavallinen velkakirja (Ch. 3, 27 § — non-negotiable)
  | negotiable  -- Juokseva velkakirja (Ch. 2, 15 § — bearer or order instrument)
  deriving DecidableEq, Repr, BEq

/-- Category of debtor's defence against an assignee/transferee (VKL 15 §, 17 §, 27 §). -/
inductive DebtorDefence where
  | strongInvalidity   -- VKL 17 §: forgery, lack of capacity, OikTL 28 § violent duress (NEVER cut off!)
  | weakInvalidity     -- VKL 15 §: OikTL 29–33 § (fraud, usury, mistake, lesser duress)
  | failureOfConsideration -- VKL 15 §: underlying contract breach / non-delivery
  | priorPaymentOrSetOff   -- VKL 15 §: prior payment/termination/set-off not noted on instrument
  deriving DecidableEq, Repr, BEq

/-- Whether the debtor may raise `defence` against an assignee/transferee of a promissory note
    under Velkakirjalaki 15 §, 17 §, and 27 §:
    - Ordinary note (27 §): debtor can ALWAYS raise any defence valid against the assignor.
    - Negotiable note (15 § & 17 §): strong invalidity (17 §) is NEVER cut off; weak defences
      (15 §) are cut off ONLY if the transferee acquired possession in good faith (and unnoted)! -/
def debtorMayRaiseDefenceAgainstAssignee
    (noteKind : PromissoryNoteKind)
    (defence : DebtorDefence)
    (assigneeInGoodFaith : Bool)
    (notedOnInstrument : Bool := false) : Bool :=
  match noteKind with
  | .ordinary => true -- 27 §: assignee gets no better right than assignor
  | .negotiable =>
    match defence with
    | .strongInvalidity => true -- 17 §: strong defences always survive
    | _ => !assigneeInGoodFaith || notedOnInstrument -- 15 §: good-faith cutoff

/-- Velkakirjalaki 2 §: Default per-capita equal internal share among `n` co-debtors (`n > 0`). -/
def coDebtorEqualShareCents (totalPaidCents : NatCents) (numDebtors : Nat) : NatCents :=
  if numDebtors == 0 then 0 else totalPaidCents / numDebtors

/-! ## Formal Credit & Security Theorems -/

/-- Takauslaki 3 § 2 mom.: A private guarantor's guarantee for a lender's secured home loan
    is ALWAYS classified as a deficiency guarantee (*täytetakaus*), even if drafted as primary! -/
theorem private_home_loan_guarantee_always_deficiency (agreedPrimary : Bool) :
    effectiveGuaranteeKind true true agreedPrimary = .deficiencyHome := by
  rfl

/-- Takauslaki 5 §: An uncapped general guarantee (missing monetary cap) NEVER covers future
    unspecified debts. -/
theorem uncapped_general_guarantee_excludes_future_debts (timeLim : Bool) :
    generalGuaranteeCoversDebt {
      monetaryCapCents := none, timeLimitSpecified := timeLim,
      isConcurrentOrPriorKnownDebt := false
    } = false := by
  rfl

/-- Takauslaki 21 §: Under a secondary guarantee (*toissijainen takaus*), creditor CANNOT
    demand payment merely because the debt matured, absent insolvency or failed execution. -/
theorem secondary_guarantee_requires_insolvency (matured : Bool) :
    mayDemandFromGuarantor {
      kind := .secondary, principalDebtMatured := matured,
      debtorInsolvencyOrFailedExecution := false
    } = false := by
  cases matured <;> rfl

/-- Velkakirjalaki 27 § (*Nemo dat*): On an ordinary promissory note, EVERY defence remains
    available against an assignee regardless of good faith. -/
theorem ordinary_note_preserves_all_defences (d : DebtorDefence) (gf noted : Bool) :
    debtorMayRaiseDefenceAgainstAssignee .ordinary d gf noted = true := by
  rfl

/-- Velkakirjalaki 15 § (*Väitesuoja*): A good-faith transferee of a negotiable promissory note
    cuts off unnoted prior-payment and fraud/consideration defences. -/
theorem negotiable_note_good_faith_cuts_off_weak_defences :
    debtorMayRaiseDefenceAgainstAssignee .negotiable .weakInvalidity true false = false ∧
    debtorMayRaiseDefenceAgainstAssignee .negotiable .failureOfConsideration true false = false ∧
    debtorMayRaiseDefenceAgainstAssignee .negotiable .priorPaymentOrSetOff true false = false := by
  decide

/-- Velkakirjalaki 17 §: Strong invalidity (forgery, violent duress OikTL 28 §, incapacity)
    is NEVER cut off, even on a negotiable note in the hands of a good-faith holder. -/
theorem strong_invalidity_never_cut_off (k : PromissoryNoteKind) (gf noted : Bool) :
    debtorMayRaiseDefenceAgainstAssignee k .strongInvalidity gf noted = true := by
  cases k <;> rfl

end FinnishLaw.Civil.TakausJaVelkakirja
