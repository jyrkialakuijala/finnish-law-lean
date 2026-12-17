import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of Defence Consolidated Index & Security Treaties Expansion (12 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 12 live consolidated statutes):
- Puolustusministeriön asetus asevelvollisten varusmiespalveluksen aloittamispäivistä vuosina 2024–2026 (910/2020): `/akn/fi/act/statute-consolidated/2020/910/fin@20230255`
- Valtioneuvoston asetus Tanskan, Suomen, Norjan ja Ruotsin hallitusten väliseen puolustusmateriaalialaa koskevaan yhteistyösopimukseen liitetystä sopimuksesta Suomen, Norjan ja Ruotsin hallitusten välisestä huoltovarmuudesta (422/2020): `/akn/fi/act/statute-consolidated/2020/422/fin@`
- Laki Tanskan, Suomen, Norjan ja Ruotsin hallitusten väliseen puolustusmateriaalialaa koskevaan yhteistyösopimukseen liitetystä sopimuksesta Suomen, Norjan ja Ruotsin hallitusten välisestä huoltovarmuudesta (275/2020): `/akn/fi/act/statute-consolidated/2020/275/fin@`
- Puolustusministeriön asetus sotilastiedustelun valvonnasta puolustushallinnossa ja valvonnasta annettavista kertomuksista (1000/2019): `/akn/fi/act/statute-consolidated/2019/1000/fin@`
- Laki vastavuoroisista puolustushankinnoista Amerikan Yhdysvaltojen kanssa tehdystä sopimuksesta (458/2019): `/akn/fi/act/statute-consolidated/2019/458/fin@`
- Valtioneuvoston asetus vastavuoroisista puolustushankinnoista Amerikan Yhdysvaltojen kanssa tehdystä sopimuksesta (993/2019): `/akn/fi/act/statute-consolidated/2019/993/fin@`
- Laki Tanskan, Suomen, Norjan ja Ruotsin välillä puolustusmateriaalialan yhteistyöstä tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (140/2017): `/akn/fi/act/statute-consolidated/2017/140/fin@`
- Valtioneuvoston asetus ohjelmistoradioteknologiaa koskevasta COALWNW- ohjelmasta Suomen, Amerikan yhdysvaltojen, Australian, Espanjan, Ison- Britannian ja Pohjois-Irlannin, Italian, Ranskan, Ruotsin ja Saksan välillä tehtyyn pöytäkirjaan tehdyn muutoksen voimaansaattamisesta (167/2015): `/akn/fi/act/statute-consolidated/2015/167/fin@`
-/

namespace FinnishLaw.Archive.PuolustusministerioArkisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (12 statutes). -/
def puolustusministerioArkistoStatutes : List StatuteId := [
  Statutes.asevelvollisten_varusmiespalveluksen_2020,
  Statutes.tanskan_norjan_ruotsin_2020,
  Statutes.tanskan_norjan_ruotsin_2020_275,
  Statutes.sotilastiedustelun_valvonnasta_puolu,
  Statutes.vastavuoroisista_puolustushankinnois,
  Statutes.vastavuoroisista_puolustushankinnois_2019,
  Statutes.tanskan_norjan_ruotsin_2017_140,
  Statutes.ohjelmistoradioteknologiaa_coalwnw_o_2015,
  Statutes.tutkimus_kehitys_testaus,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2012,
  Statutes.tutkimus_kehitys_testaus_2012,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2012_197
]

/-- Authoritative Finlex entry-into-force dates for flagship PLM defence decrees:
    - Conscript Induction Dates 2024–2026 Decree (910/2020): 1.1.2021
    - Finland–Norway–Sweden Security of Supply Agreement Decree (422/2020): 11.6.2020
    - Military Intelligence Oversight in Defence Admin Decree (1000/2019): 15.10.2019
    - Finland–US Reciprocal Defence Procurement Act (458/2019): 3.10.2019 -/
inductive PLMArchiveInstrument where
  | conscriptInduction2024To2026
  | nordicSecurityOfSupply2020
  | militaryIntelOversight2019
  | finlandUSDefenceProcurement2019
  deriving DecidableEq, Repr

def plmArchiveStatute : PLMArchiveInstrument → StatuteId
  | .conscriptInduction2024To2026 => Statutes.asevelvollisten_varusmiespalveluksen_2020
  | .nordicSecurityOfSupply2020 => Statutes.tanskan_norjan_ruotsin_2020
  | .militaryIntelOversight2019 => Statutes.sotilastiedustelun_valvonnasta_puolu
  | .finlandUSDefenceProcurement2019 => Statutes.vastavuoroisista_puolustushankinnois

def plmArchiveEntryDate : PLMArchiveInstrument → Date
  | .conscriptInduction2024To2026 => { year := 2021, month := 1, day := 1 }
  | .nordicSecurityOfSupply2020 => { year := 2020, month := 6, day := 11 }
  | .militaryIntelOversight2019 => { year := 2019, month := 10, day := 15 }
  | .finlandUSDefenceProcurement2019 => { year := 2019, month := 10, day := 3 }

def isPLMArchiveInForceOn (inst : PLMArchiveInstrument) (d : Date) : Bool :=
  decide (plmArchiveEntryDate inst ≤ d)

theorem plm_arkisto_rules_and_registry :
    puolustusministerioArkistoStatutes.length = 12 ∧
    (plmArchiveStatute .finlandUSDefenceProcurement2019).rank = .actOfParliament ∧
    isPLMArchiveInForceOn .nordicSecurityOfSupply2020 { year := 2020, month := 6, day := 11 } = true ∧
    isPLMArchiveInForceOn .nordicSecurityOfSupply2020 { year := 2020, month := 6, day := 10 } = false ∧
    isPLMArchiveInForceOn .militaryIntelOversight2019 { year := 2019, month := 10, day := 15 } = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Archive.PuolustusministerioArkisto
