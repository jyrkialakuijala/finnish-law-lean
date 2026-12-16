import FinnishLaw.Core.Provenance

/-!
# Chambers of Commerce, Credit Servicers (2025), Bank Account Monitoring & Insurance Centres (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2022–2026)
1. Kauppakamarilaki (878/2002): `2002/878/fin@20240653` (2 § foreign-trade document certification & Finland Chamber of Commerce statutory OYL squeeze-out arbitrator appointments)
2. Laki Liikennevakuutuskeskuksesta (461/2016): `2016/461/fin@20240956`
3. Laki Potilasvakuutuskeskuksesta (949/2019): `2019/949/fin@20260604`
4. Laki liikenne- ja potilasvahinkolautakunnasta (959/2019): `2019/959/fin@20250756`
5. Laki hypoteekkiyhdistyksistä (936/1978): `1978/936/fin@20220665` (3 § founders remain members 5 years; borrowers have no personal liability for society debts)
6. Laki luotonostajista ja luotonhallinnoijista (161/2025): `2025/161/fin@` (1 & 5 § NPL credit buyers & servicers: good faith, fair conduct, no harassment/misleading info)
7. Laki yrityspalvelujen asiakastietojärjestelmästä (293/2017): `2017/293/fin@20251463`
8. Laki asunto-omaisuuteen liittyvien kuluttajaluottojen välittäjistä (852/2016): `2016/852/fin@20260034`
9. Laki pankki- ja maksutilien valvontajärjestelmästä (571/2019): `2019/571/fin@20261068` (4 & 6 § automated bank/payment/crypto-asset account lookup & Customs register)
10. Laki Suomen Teollisuussijoitus Oy -nimisestä valtionyhtiöstä (1352/1999, Tesi): `1999/1352/fin@20250012`
-/

namespace FinnishLaw.Corporate.KauppakamariLuotonhallinnoijatJaPankkitilit

open FinnishLaw.Core

/-- Laki luotonostajista ja luotonhallinnoijista (161/2025) 5 §: NPL credit servicers and
    buyers must act in good faith, provide accurate non-misleading information, protect
    borrower privacy, and refrain from harassment or undue coercion. -/
def creditServicerConductCompliant (goodFaithAndAccurate privacyProtected noHarassmentOrCoercion : Bool) : Bool :=
  goodFaithAndAccurate && privacyProtected && noHarassmentOrCoercion

/-- Laki pankki- ja maksutilien valvontajärjestelmästä (571/2019) 4 & 6 §: Credit institutions,
    payment institutions, e-money institutions, and crypto-asset service providers are all
    subject to automated account-information reporting to competent authorities / Customs. -/
inductive AccountObligedEntity
  | creditInstitution | paymentInstitution | eMoneyInstitution | cryptoAssetServiceProvider
  deriving DecidableEq, Repr, BEq

def mustReportToAccountMonitoringSystem (_e : AccountObligedEntity) : Bool := true

/-- Laki hypoteekkiyhdistyksistä (936/1978) 3 §: A borrower-member of a Finnish mortgage
    society is never personally liable for the mortgage society's obligations. -/
def mortgageSocietyMemberPersonallyLiableForSocietyDebts : Bool := false

theorem npl_conduct_bank_monitoring_and_mortgage_society :
    creditServicerConductCompliant true true true = true ∧
    creditServicerConductCompliant true true false = false ∧
    mustReportToAccountMonitoringSystem .cryptoAssetServiceProvider = true ∧
    mortgageSocietyMemberPersonallyLiableForSocietyDebts = false := by
  decide

end FinnishLaw.Corporate.KauppakamariLuotonhallinnoijatJaPankkitilit
