import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Witness Protection, Representative Actions, EU Payment/Small Claims, Notary Public & Travel Insolvency (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2015–2026)
1. Laki todistajansuojeluohjelmasta (88/2015): `2015/88/fin@20260405`
2. Laki Kilpailu- ja kuluttajavirastosta (661/2012, KKV/FCCA): `2012/661/fin@20250687`
3. Laki kieltotoimenpiteitä koskevista edustajakanteista (1101/2022, Representative Actions): `2022/1101/fin@20250691`
4. Laki yksityisoikeudellista vaatimusta koskevien pohjoismaisten tuomioiden tunnustamisesta ja täytäntöönpanosta (588/1977): `1977/588/fin@20090969`
5. Laki eurooppalaisesta maksamismääräysmenettelystä (754/2008): `2008/754/fin@20190449`
6. Laki eurooppalaisesta vähäisiin vaatimuksiin sovellettavasta menettelystä (753/2008): `2008/753/fin@20190448` (EU Small Claims Regulation ceiling **5,000 €**)
7. Laki julkisesta notaarista (420/2014): `2014/420/fin@20251073` (DVV / State Department of Åland notary public competence)
8. Laki Oikeusrekisterikeskuksesta (625/2012, ORK): `2012/625/fin@20250410`
9. Laki holhoustoimen edunvalvontapalveluiden järjestämisestä (443/1999): `1999/443/fin@20240566`
10. Laki matkapalveluyhdistelmien tarjoajista (921/2017): `2017/921/fin@20250725` (mandatory FCCA registration & insolvency security before selling package travel)
-/

namespace FinnishLaw.Civil.TodistajansuojaEdustajakanneJaNotaari

open FinnishLaw.Core

/-- Laki eurooppalaisesta vähäisiin vaatimuksiin sovellettavasta menettelystä (753/2008) &
    Regulation (EC) 861/2007 as amended by (EU) 2015/2421: Cross-border civil/commercial
    claim up to 5,000 € (500,000 cents, excluding interest/costs) qualifies for Helsinki
    District Court's EU Small Claims procedure. -/
def euSmallClaimsEligible (isCrossBorderEuCivilClaim : Bool) (principalCents : NatCents) : Bool :=
  isCrossBorderEuCivilClaim && decide (principalCents ≤ 500_000)

/-- Laki matkapalveluyhdistelmien tarjoajista (921/2017) 3–4 §: Selling package travel or
    linked travel arrangements lawfully in Finland requires FCCA registration and sufficient
    insolvency security (unless exempt low-risk/non-prepaid). -/
def travelOrganiserLawfullyOperating (registeredWithFcca hasSufficientInsolvencySecurity : Bool) : Bool :=
  registeredWithFcca && hasSufficientInsolvencySecurity

/-- Laki kieltotoimenpiteitä koskevista edustajakanteista (1101/2022): Qualified entity
    (Consumer Ombudsman / designated body) may bring injunction representative actions for
    collective consumer interest breaches. -/
def representativeInjunctionActionAdmissible (isQualifiedEntity affectsCollectiveConsumerInterest : Bool) : Bool :=
  isQualifiedEntity && affectsCollectiveConsumerInterest

theorem eu_small_claims_and_travel_security :
    euSmallClaimsEligible true 500_000 = true ∧
    euSmallClaimsEligible true 500_001 = false ∧
    euSmallClaimsEligible false 100_000 = false ∧
    travelOrganiserLawfullyOperating true true = true ∧
    travelOrganiserLawfullyOperating true false = false ∧
    representativeInjunctionActionAdmissible true true = true := by
  decide

end FinnishLaw.Civil.TodistajansuojaEdustajakanneJaNotaari
