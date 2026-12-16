import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Declaration of Death, Cash Receipts, Unclaimed Goods, Custody Enforcement & Judicial Auxiliaries (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2004–2026)
1. Laki lapsen huoltoa ja tapaamisoikeutta koskevan päätöksen täytäntöönpanosta (619/1996): `1996/619/fin@20250423` (2 §: enforcement barred against the will of a child aged ≥12, or younger if sufficiently mature)
2. Laki kuolleeksi julistamisesta (127/2005): `2005/127/fin@20191138` (3–4 §: 0-year immediate mortal peril accident; 1-year life-threatening disappearance; 5-year standard waiting period)
3. Laki rahan, arvo-osuuksien, arvopaperien tai asiakirjain tallettamisesta velan maksuna (281/1931): `1931/281/fin@20250556`
4. Laki elinkeinonharjoittajan oikeudesta myydä noutamatta jätetty esine (688/1988): `1988/688/fin@20040131` (3 §: ≥3-month notice period after completion before trader may sell uncollected item)
5. Laki kuitintarjoamisvelvollisuudesta käteiskaupassa (658/2013): `2013/658/fin@20250722` (4 § mandatory receipt in cash/card-equivalent trade; 6 § negligence fee **300 € – 1,000 €**)
6. Laki eräiden luotonantajien ja luotonvälittäjien rekisteröinnistä (186/2023): `2023/186/fin@20260353`
7. Laki konkurssipesien hallinnon valvonnasta (109/1995): `1995/109/fin@20240551`
8. Haastemieslaki (505/1986): `1986/505/fin@20260382`
9. Laki valtion oikeusapu- ja edunvalvontapiireistä (477/2016): `2016/477/fin@20200850`
10. Laki oikeustulkkirekisteristä (1590/2015): `2015/1590/fin@20170544`
-/

namespace FinnishLaw.Civil.KuolleeksijulistaminenKuittiJaTallettaminen

open FinnishLaw.Core

/-- Kuolleeksijulistamislaki (127/2005) 3–4 §: Waiting period (in years) before filing
    a petition for declaration of death in the District Court. -/
inductive DisappearanceCircumstance
  | immediateMortalAccident   -- 3 §: 0 years (immediate)
  | lifeThreateningOrLikely   -- 4 § 2 mom: 1 year
  | standardDisappearance     -- 4 § 3 mom: 5 years
  deriving DecidableEq, Repr, BEq

def declarationOfDeathWaitYears (c : DisappearanceCircumstance) : Nat :=
  match c with
  | .immediateMortalAccident => 0
  | .lifeThreateningOrLikely => 1
  | .standardDisappearance => 5

/-- Huoltotäytäntöönpanolaki (619/1996) 2 §: Custody/visitation order cannot be enforced
    against the child's will if the child is ≥12 years old (or younger and sufficiently mature). -/
def childWillBarsEnforcement (childAgeYears : Nat) (childObjects sufficientlyMature : Bool) : Bool :=
  childObjects && (decide (childAgeYears ≥ 12) || sufficientlyMature)

/-- Noutamattajättölaki (688/1988) 3 §: Trader may sell an uncollected item only after
    task completion/contract end AND notice granting at least 3 months to collect. -/
def traderMaySellUncollectedItem (workCompleted noticeSent : Bool) (monthsSinceNotice : Nat) : Bool :=
  workCompleted && noticeSent && decide (monthsSinceNotice ≥ 3)

/-- Kuittilaki (658/2013) 6 §: Statutory administrative negligence fee range for failing
    to offer a receipt in cash/card-equivalent trade: 300 € – 1,000 € (30,000 – 100,000 cents). -/
def receiptNegligenceFeeWithinStatutoryRange (feeCents : NatCents) : Bool :=
  decide (30_000 ≤ feeCents ∧ feeCents ≤ 100_000)

theorem death_wait_child_veto_and_receipt_fee :
    declarationOfDeathWaitYears .immediateMortalAccident = 0 ∧
    declarationOfDeathWaitYears .lifeThreateningOrLikely = 1 ∧
    declarationOfDeathWaitYears .standardDisappearance = 5 ∧
    childWillBarsEnforcement 12 true false = true ∧
    traderMaySellUncollectedItem true true 3 = true ∧
    receiptNegligenceFeeWithinStatutoryRange 50_000 = true ∧
    receiptNegligenceFeeWithinStatutoryRange 150_000 = false := by
  decide

end FinnishLaw.Civil.KuolleeksijulistaminenKuittiJaTallettaminen
