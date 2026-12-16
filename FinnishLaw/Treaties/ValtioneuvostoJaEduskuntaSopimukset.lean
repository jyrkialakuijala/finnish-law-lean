import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Prime Minister's Office, Bank of Finland & Parliament Decisions Expansion (22 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 22 live consolidated statutes):
- Sosiaali- ja terveysministeriön asetus palkkakertoimesta vuodelle 2022 (896/2021): `/akn/fi/act/statute-consolidated/2021/896/fin@`
- Valtioneuvoston asetus valtion osakkuusyhtiöistä (48/2008): `/akn/fi/act/statute-consolidated/2008/48/fin@20211089`
- Valtioneuvoston päätös Ruunaan retkeilyalueen perustamisesta (368/1987): `/akn/fi/act/statute-consolidated/1987/368/fin@`
- Opetusministeriön päätös valantehneiden kielenkääntäjien tutkinnoista suoritettavista korvauksista (369/1987): `/akn/fi/act/statute-consolidated/1987/369/fin@`
- Laki Länsipohjolan pohjoismaisen kehittämisrahaston perustamista koskevan sopimuksen eräiden määräysten hyväksymisestä (740/1987): `/akn/fi/act/statute-consolidated/1987/740/fin@`
- Liikenneministeriön päätös kaapelilähetystoiminnan teknisestä varustuksesta (561/1987): `/akn/fi/act/statute-consolidated/1987/561/fin@`
- Maa- ja metsätalousministeriön päätös kalajauhon myynnin rajoittamisesta (448/1987): `/akn/fi/act/statute-consolidated/1987/448/fin@`
- Tasavallan Presidentin avoin kirje valtioneuvostossa toimeenpannusta muutoksesta (136/2026): `/akn/fi/act/statute-consolidated/2026/136/fin@`
-/

namespace FinnishLaw.Treaties.ValtioneuvostoJaEduskuntaSopimukset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (22 statutes). -/
def valtioneuvostoJaEduskuntaSopimuksetStatutes : List StatuteId := [
  Statutes.palkkakertoimesta_vuodelle_2021,
  Statutes.osakkuusyhtioista,
  Statutes.ruunaan_retkeilyalueen_perustamisest,
  Statutes.opetusministerion_paatos_valantehnei,
  Statutes.lansipohjolan_pohjoismaisen_kehittam,
  Statutes.liikenneministerion_paatos_kaapelila_1987,
  Statutes.maa_metsatalousministerion_paatos_1987,
  Statutes.tasavallan_presidentin_avoin,
  Statutes.pankin_ilmoitus_viitekorosta,
  Statutes.eduskunnan_paatos_jasenosuuden,
  Statutes.tasavallan_presidentin_avoin_2026,
  Statutes.pankin_ilmoitus_viitekorosta_2025,
  Statutes.tasavallan_presidentin_avoin_2025,
  Statutes.tasavallan_presidentin_avoin_2025_317,
  Statutes.pankin_ilmoitus_viitekorosta_2025_1407,
  Statutes.tasavallan_presidentin_avoin_2025_211,
  Statutes.tasavallan_presidentin_avoin_2024,
  Statutes.pankin_ilmoitus_viitekorosta_2024,
  Statutes.pankin_ilmoitus_viitekorosta_2024_1123,
  Statutes.tasavallan_presidentin_avoin_2024_527,
  Statutes.pankin_ilmoitus_viitekorosta_2024_393,
  Statutes.tasavallan_presidentin_avoin_2024_590
]

/-- Valtioneuvoston asetus valtion osakkuusyhtiöistä (48/2008) 1 §:
    A company is normally a state associated company at ≥ 10 % (1,000 bps) voting power,
    or explicitly designated by Government decree (SSAB AB) even below 10 %. -/
def isStateAssociatedCompany (votingBps : Nat) (explicitlyDesignated : Bool) : Bool :=
  explicitlyDesignated || decide (votingBps ≥ 1000)

/-- Opetusministeriön päätös valantehneiden kielenkääntäjien tutkinnoista suoritettavista
    korvauksista (369/1987) 1 §: Exact split of the 175 mk two-way exam fee:
    91 mk (chair) + 60 mk (secretary) + 24 mk (state) = 175 mk. -/
def swornTranslatorExamChairShareMk : Nat := 91
def swornTranslatorExamSecShareMk : Nat := 60
def swornTranslatorExamStateShareMk : Nat := 24
def swornTranslatorExamTotalMk : Nat := 175

theorem vnk_sopimukset_rules_and_registry :
    valtioneuvostoJaEduskuntaSopimuksetStatutes.length = 22 ∧
    isStateAssociatedCompany 500 true = true ∧
    isStateAssociatedCompany 500 false = false ∧
    isStateAssociatedCompany 1000 false = true ∧
    swornTranslatorExamChairShareMk + swornTranslatorExamSecShareMk + swornTranslatorExamStateShareMk =
      swornTranslatorExamTotalMk := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Treaties.ValtioneuvostoJaEduskuntaSopimukset
