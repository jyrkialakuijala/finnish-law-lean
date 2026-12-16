import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of Defence Decrees & Defence Cooperation Treaties Expansion (23 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 23 live consolidated statutes):
- Puolustusministeriön asetus varusrahasta (368/2022): `/akn/fi/act/statute-consolidated/2022/368/fin@20221050`
- Valtioneuvoston asetus puolustustarvikkeiden vienti- ja kauttakuljetuslupa-asiaa koskevan valtioneuvoston päätöksen maksullisuudesta (207/2014): `/akn/fi/act/statute-consolidated/2014/207/fin@`
- Valtioneuvoston asetus sotilasilma-aluksen merkitsemisestä (1266/2014): `/akn/fi/act/statute-consolidated/2014/1266/fin@`
- Valtioneuvoston asetus suoja-alueista annetussa valtioneuvoston asetuksessa tarkoitetun Rysäkarin suoja-alueen lakkauttamisesta (1214/2011): `/akn/fi/act/statute-consolidated/2011/1214/fin@`
- Puolustusministeriön asetus puolustusvoimista annetun lain 39 §:n mukaisissa kansainvälisissä tehtävissä toimivien rinnastamisesta ulkomaanedustuksen virkamiehiin paikalliskorotuksia ja ulkomaanedustuksen eräitä muita korvauksia maksettaessa (617/2010): `/akn/fi/act/statute-consolidated/2010/617/fin@`
- Valtioneuvoston asetus reserviläispalkasta (235/2002): `/akn/fi/act/statute-consolidated/2002/235/fin@`
- Puolustusministeriön asetus aina määräajaksi täytettävään sotilasvirkaan nimitetyn uudelleen kouluttautumisen tukemisesta (78/2002): `/akn/fi/act/statute-consolidated/2002/78/fin@`
- Valtioneuvoston asetus Tanskan, Suomen, Norjan ja Ruotsin välillä puolustusmateriaalialan yhteistyöstä tehdyn sopimuksen voimaansaattamisesta sekä sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (160/2017): `/akn/fi/act/statute-consolidated/2017/160/fin@20200422`
-/

namespace FinnishLaw.Treaties.PuolustusministerioSopimukset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (23 statutes). -/
def puolustusministerioSopimuksetStatutes : List StatuteId := [
  Statutes.varusrahasta,
  Statutes.puolustustarvikkeiden_vienti_kauttak,
  Statutes.sotilasilma_aluksen_merkitsemisesta,
  Statutes.suoja_alueista_annetussa,
  Statutes.puolustusvoimista_lain_n,
  Statutes.reservilaispalkasta,
  Statutes.aina_maaraajaksi_taytettavaan,
  Statutes.tanskan_norjan_ruotsin_2017,
  Statutes.amerikan_yhdysvaltojen_valilla_2009,
  Statutes.osallistumisesta_eurooppalaisen_puol,
  Statutes.pintataistelualusten_alumiinirakenne,
  Statutes.amerikan_yhdysvaltojen_kanssa,
  Statutes.ohjelmistoradioteknologiaa_coalwnw_o,
  Statutes.puolustusmateriaalialan_yhteistyoorg,
  Statutes.tanskan_norjan_ruotsin_2009,
  Statutes.osallistumisesta_eurooppalaisen_puol_2008,
  Statutes.puolustusvoimien_maksullisista_suori,
  Statutes.maanpuolustuskoulutusyhdistyksen_mak,
  Statutes.puolustusministerion_maksullisista_s,
  Statutes.tutkimus_kehitystiedon_vaihdosta,
  Statutes.tutkimus_kehitystiedon_vaihdosta_2024,
  Statutes.teknisten_tietojen_valittamisesta,
  Statutes.teknisten_tietojen_valittamisesta_2024
]

/-- Puolustusministeriön asetus varusrahasta (368/2022) 1 §:
    Personal equipment allowance (varusraha) for women in voluntary military service is
    1.50 € (150 cents) per full calendar day of service. -/
def womensMilitaryEquipmentAllowanceCents (fullServiceDays : Nat) : NatCents :=
  fullServiceDays * 150

/-- Valtioneuvoston asetus puolustustarvikkeiden vienti- ja kauttakuljetuslupa-asiaa koskevan
    valtioneuvoston päätöksen maksullisuudesta (207/2014) 1 §: Decision fee is 190 €. -/
def defenceExportLicenceDecisionFeeCents : NatCents := euros 190

/-- Key international defence procurement & cooperation treaties in this module. -/
inductive DefenceTreatyKind where
  | nordicMateriel2017
  | finlandUSProcurement2009
  | occarEssor2008
  deriving DecidableEq, Repr

def defenceTreatyDecree : DefenceTreatyKind → StatuteId
  | .nordicMateriel2017 => Statutes.tanskan_norjan_ruotsin_2017
  | .finlandUSProcurement2009 => Statutes.amerikan_yhdysvaltojen_valilla_2009
  | .occarEssor2008 => Statutes.osallistumisesta_eurooppalaisen_puol

theorem plm_sopimukset_rules_and_registry (days : Nat) :
    puolustusministerioSopimuksetStatutes.length = 23 ∧
    womensMilitaryEquipmentAllowanceCents days = days * 150 ∧
    womensMilitaryEquipmentAllowanceCents 30 = euros 45 ∧
    defenceExportLicenceDecisionFeeCents = euros 190 ∧
    (defenceTreatyDecree .nordicMateriel2017).sdkNumber = "160" := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Treaties.PuolustusministerioSopimukset
