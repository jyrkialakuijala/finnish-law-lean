import FinnishLaw.Core.Provenance

/-!
# Women's Voluntary Military Service, Military Assistance, Toy Safety, ATEX & Energy Guarantees of Origin (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2020–2026)
1. Laki naisten vapaaehtoisesta asepalveluksesta (285/2022): `2022/285/fin@20260465` (1–2 §: Finnish citizen women aged **18–29**, fit for service, annual application deadline **15 January**)
2. Laki räjähdysvaarallisissa tiloissa käytettäväksi tarkoitettujen laitteiden vaatimustenmukaisuudesta (1139/2016, ATEX): `2016/1139/fin@20220249`
3. Laki pyroteknisten tuotteiden vaatimustenmukaisuudesta (180/2015): `2015/180/fin@20230551`
4. Laki Energiavirastosta (870/2013): `2013/870/fin@20251381`
5. Laki energian alkuperätakuista (1050/2021): `2021/1050/fin@` (6 § annual residual mix published by end of June; 8 § mandatory origin guarantee for renewable gas sales)
6. Sotilasavustuslaki (781/1993): `1993/781/fin@20261182` (1 §, 4 §, 9 § housing assistance & student loan interest for conscripts, civilian service & women in voluntary military service)
7. Laki sotilastapaturman ja palvelussairauden korvaamisesta (1521/2016): `2016/1521/fin@20200237`
8. Laki lelujen turvallisuudesta (1154/2011): `2011/1154/fin@20230224` (2–3 § toys defined for children **< 14 years**; bikes with max saddle height > **435 mm** or skates for > **20 kg** excluded as sports equipment)
9. Laki Maanpuolustuskorkeakoulusta (1121/2008, MPKK): `2008/1121/fin@20240745`
10. Laki räjähteiden vaatimustenmukaisuudesta (1140/2016): `2016/1140/fin@20220253`
-/

namespace FinnishLaw.Public.NaistenAsepalvelusSotilasavustusJaLeluturva

open FinnishLaw.Core

/-- Laki naisten vapaaehtoisesta asepalveluksesta (285/2022) 1 §: Woman may be admitted to
    voluntary military service if she is a Finnish citizen, fit for service, at least 18
    when starting service, and starts no later than the year she turns 29. -/
def womensVoluntaryMilitaryServiceEligible (isFinnishCitizen isFitForService : Bool) (ageAtServiceStart : Nat) : Bool :=
  isFinnishCitizen && isFitForService && decide (18 ≤ ageAtServiceStart ∧ ageAtServiceStart ≤ 29)

/-- Laki lelujen turvallisuudesta (1154/2011) 2–3 §: Product falls under the Toy Safety Act
    only if intended for play by children under 14; bicycles with saddle height > 435 mm are
    excluded as sports equipment. -/
def isRegulatedToyByAge (intendedMaxChildAgeYears : Nat) : Bool :=
  decide (intendedMaxChildAgeYears < 14)

def bicycleExcludedFromToyAct (maxSaddleHeightMm : Nat) : Bool :=
  decide (maxSaddleHeightMm > 435)

/-- Sotilasavustuslaki (781/1993) 1 §: Conscripts, civilian-service personnel, and women
    performing voluntary military service all qualify equally for military housing & interest aid. -/
inductive NationalServiceTrack | conscription | civilianService | womensVoluntaryService
  deriving DecidableEq, Repr, BEq

def eligibleForMilitaryAssistance (_track : NationalServiceTrack) : Bool := true

theorem womens_service_toy_safety_and_military_aid :
    womensVoluntaryMilitaryServiceEligible true true 18 = true ∧
    womensVoluntaryMilitaryServiceEligible true true 29 = true ∧
    womensVoluntaryMilitaryServiceEligible true true 30 = false ∧
    isRegulatedToyByAge 13 = true ∧
    isRegulatedToyByAge 14 = false ∧
    bicycleExcludedFromToyAct 436 = true ∧
    eligibleForMilitaryAssistance .womensVoluntaryService = true := by
  decide

end FinnishLaw.Public.NaistenAsepalvelusSotilasavustusJaLeluturva
