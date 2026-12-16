import FinnishLaw.Core.Provenance

/-!
# E-Invoicing, Digital Services Act (DSA) Supervision, Public Language Skills & Equality Ombudsmen (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2014–2026)
1. Laki hankintayksiköiden ja elinkeinonharjoittajien sähköisestä laskutuksesta (241/2019, Verkkolaskulaki): `2019/241/fin@` (4 § right of contracting entities and traders to demand an EU-standard structured e-invoice)
2. Laki Digi- ja väestötietovirastosta (304/2019, DVV): `2019/304/fin@20251116`
3. Laki verkon välityspalvelujen valvonnasta (18/2024, Finnish DSA Act): `2024/18/fin@20260649` (1–2 § Traficom is Digital Services Coordinator; Consumer Ombudsman supervises B2C dark-pattern/ad rules)
4. Laki julkisyhteisöjen henkilöstöltä vaadittavasta kielitaidosta (424/2003, Kielitaitolaki): `2003/424/fin@20251107` (6 § state university-degree civil servants: bilingual agency requires excellent majority + satisfactory minority oral/written; monolingual requires excellent agency language + satisfactory comprehension of the other)
5. Laki Turvallisuus- ja kemikaalivirastosta (1261/2010, Tukes): `2010/1261/fin@20140763`
6. Laki Suomen ympäristökeskuksesta (1069/2009, SYKE): `2009/1069/fin@20250811`
7. Laki yhdenvertaisuusvaltuutetusta (1326/2014): `2014/1326/fin@20260514`
8. Laki tasa-arvovaltuutetusta (1328/2014): `2014/1328/fin@20261166`
9. Laki lapsiasiavaltuutetusta (1221/2004): `2004/1221/fin@20241052`
10. Laki Patentti- ja rekisterihallituksesta (578/2013, PRH): `2013/578/fin@20261191`
-/

namespace FinnishLaw.Public.VerkkolaskuDSAKielitaitoJaValtuutetut

open FinnishLaw.Core

/-- Verkkolaskulaki (241/2019) 1 § & 4 §: Contracting entity or trader has a statutory right
    to receive a structured electronic invoice upon request, unless secrecy/national security bars it. -/
def hasStatutoryRightToEInvoice (isTraderOrContractingEntity involvesStateSecuritySecrets : Bool) : Bool :=
  isTraderOrContractingEntity && !involvesStateSecuritySecrets

/-- Kielitaitolaki (424/2003) 6 §: Language qualification check for a state civil service
    post requiring a university degree. -/
inductive LanguageProficiency | none | satisfactoryComprehension | satisfactoryOralWritten | good | excellent
  deriving DecidableEq, Repr, BEq

def proficiencyRank : LanguageProficiency → Nat
  | .none => 0
  | .satisfactoryComprehension => 1
  | .satisfactoryOralWritten => 2
  | .good => 3
  | .excellent => 4

def meetsStateDegreePostLanguageRequirement (isBilingualAgency : Bool)
    (majorityLangSkill otherNationalLangSkill : LanguageProficiency) : Bool :=
  let majOk := proficiencyRank majorityLangSkill ≥ 4
  let otherOk :=
    if isBilingualAgency then proficiencyRank otherNationalLangSkill ≥ 2
    else proficiencyRank otherNationalLangSkill ≥ 1
  majOk && otherOk

/-- DSA-valvontalaki (18/2024) 1–2 §: Allocation of DSA supervision between Traficom
    (Digital Services Coordinator) and the Consumer Ombudsman (B2C commercial platforms). -/
inductive DsaSupervisoryAuthority | traficomDSC | consumerOmbudsman
  deriving DecidableEq, Repr, BEq

def dsaCompetentAuthority (isB2CConsumerArt25Or26 : Bool) : DsaSupervisoryAuthority :=
  if isB2CConsumerArt25Or26 then .consumerOmbudsman else .traficomDSC

theorem einvoice_language_skills_and_dsa_supervisor :
    hasStatutoryRightToEInvoice true false = true ∧
    hasStatutoryRightToEInvoice true true = false ∧
    meetsStateDegreePostLanguageRequirement true .excellent .satisfactoryOralWritten = true ∧
    meetsStateDegreePostLanguageRequirement true .excellent .satisfactoryComprehension = false ∧
    meetsStateDegreePostLanguageRequirement false .excellent .satisfactoryComprehension = true ∧
    dsaCompetentAuthority false = .traficomDSC ∧
    dsaCompetentAuthority true = .consumerOmbudsman := by
  decide

end FinnishLaw.Public.VerkkolaskuDSAKielitaitoJaValtuutetut
