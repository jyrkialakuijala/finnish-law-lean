import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry of the Interior Consolidated Corpus Expansion (112 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 112 live consolidated statutes):
- Tasavallan presidentin asetus kansainvälisen järjestäytyneen rikollisuuden vastaisen Yhdistyneiden Kansakuntien yleissopimuksen ampuma-aseiden, niiden osien ja komponenttien sekä ampumatarvikkeiden laittoman valmistuksen ja kaupan torjumista koskevan lisäpöytäkirjan lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (580/2011): `/akn/fi/act/statute-consolidated/2011/580/fin@`
- Laki kansainvälisen järjestäytyneen rikollisuuden vastaisen Yhdistyneiden Kansakuntien yleissopimuksen ampuma-aseiden, niiden osien ja komponenttien sekä ampumatarvikkeiden laittoman valmistuksen ja kaupan torjumista koskevan lisäpöytäkirjan lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (128/2011): `/akn/fi/act/statute-consolidated/2011/128/fin@`
- Laki Sveitsin kanssa laittomasti maassa oleskelevien henkilöiden takaisinottamisesta tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (439/2010): `/akn/fi/act/statute-consolidated/2010/439/fin@`
- Laki etsintä- ja pelastuspalvelua merellä koskevan vuoden 1979 kansainvälisen yleissopimuksen muutosten lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (1657/2009): `/akn/fi/act/statute-consolidated/2009/1657/fin@`
- Sisäasiainministeriön asetus eräistä liikkumis- ja oleskelukielloista (445/2008): `/akn/fi/act/statute-consolidated/2008/445/fin@`
- Laki Belgian kuningaskunnan, Saksan liittotasavallan, Espanjan kuningaskunnan, Ranskan tasavallan, Luxemburgin suurherttuakunnan, Alankomaiden kuningaskunnan ja Itävallan tasavallan välillä rajat ylittävän yhteistyön tehostamisesta erityisesti terrorismin, rajat ylittävän rikollisuuden ja laittoman muuttoliikkeen torjumiseksi tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta sekä sopimuksen soveltamisesta (277/2007): `/akn/fi/act/statute-consolidated/2007/277/fin@20111208`
- Sisäasiainministeriön asetus eräistä liikkumis- ja oleskelukielloista (290/2007): `/akn/fi/act/statute-consolidated/2007/290/fin@`
- Sisäasiainministeriön asetus eräistä liikkumis- ja oleskelukielloista (291/2007): `/akn/fi/act/statute-consolidated/2007/291/fin@`
-/

namespace FinnishLaw.Corpus.SisaministerioKokoelma

open FinnishLaw.Core

private def sisaministerioKokoelmaStatutesPart1 : List StatuteId := [
  Statutes.kansainvalisen_jarjestaytyneen_rikol_2011,
  Statutes.kansainvalisen_jarjestaytyneen_rikol_2011_128,
  Statutes.sveitsin_kanssa_laittomasti_2010,
  Statutes.etsinta_pelastuspalvelua_merella_2009,
  Statutes.liikkumis_oleskelukielloista,
  Statutes.belgian_kuningaskunnan_saksan_2007_277,
  Statutes.liikkumis_oleskelukielloista_2007,
  Statutes.liikkumis_oleskelukielloista_2007_291,
  Statutes.muuttoilmoituksen_johdosta_tehtavist,
  Statutes.makedonian_kanssa_yhteistyosta_2007,
  Statutes.henkiloiden_virkojen_siirtamisesta,
  Statutes.henkiloiden_virkojen_siirtamisesta_2007,
  Statutes.paloilmoittimien_hankinnasta_asennuk,
  Statutes.julkisen_notaarin_suoritteiden_2005,
  Statutes.liikkumis_oleskelukielloista_2005,
  Statutes.liikkumis_oleskelukielloista_2004,
  Statutes.liikkumis_oleskelukielloista_2003,
  Statutes.liikkumis_oleskelukielloista_2003_1251,
  Statutes.eraasta_liikkumis_oleskelurajoitukse,
  Statutes.liikkumis_oleskelukielloista_2003_709,
  Statutes.liikkumis_oleskelukielloista_2002,
  Statutes.liikkumis_oleskelukiellosta,
  Statutes.etsinta_pelastuspalvelua_merella_2002,
  Statutes.poliisin_virkapuvusta,
  Statutes.pelastusopiston_suoritteiden_maksull,
  Statutes.s1_s3_s6,
  Statutes.s1_k_luokan,
  Statutes.etsinta_pelastuspalvelua_merella_2001,
  Statutes.tilapaisen_suojelun_antamisesta,
  Statutes.tilapaisen_suojelun_antamisesta_2022,
  Statutes.kabulin_suurlahetyston_asemamaasta,
  Statutes.kabulin_edustuston_asemamaasta,
  Statutes.kabulin_edustuston_asemamaasta_2021,
  Statutes.turvapaikanhakijoiden_ottamisesta_su,
  Statutes.liljendalin_kunnan_loviisan,
  Statutes.noormarkun_kunnan_liittamisesta,
  Statutes.piikkion_kunnan_liittamisesta,
  Statutes.lapin_kunnan_liittamisesta,
  Statutes.sisaasiainministerion_tyojarjestys,
  Statutes.hauhon_kunnan_kalvolan,
  Statutes.anjalankosken_kaupungin_elimaen,
  Statutes.houtskarin_kunnan_inion,
  Statutes.savonrannan_kunnan_liittamisesta,
  Statutes.alaharman_kunnan_kauhavan,
  Statutes.jyvaskylan_kaupungin_jyvaskylan,
  Statutes.kestilan_kunnan_piippolan,
  Statutes.dragsfjardin_kunnan_kemion,
  Statutes.vammalan_kaupungin_mouhijarven,
  Statutes.jamsan_kaupungin_jamsankosken,
  Statutes.poytyan_kunnan_ylaneen,
  Statutes.kalvian_kunnan_lohtajan,
  Statutes.merimaskun_rymattylan_velkuan,
  Statutes.alastaron_kunnan_mellilan,
  Statutes.enon_kunnan_pyhaselan,
  Statutes.askaisten_kunnan_lemun,
  Statutes.joutsenon_kaupungin_liittamisesta,
  Statutes.lehtimaen_kunnan_liittamisesta,
  Statutes.vampulan_kunnan_liittamisesta,
  Statutes.mantan_kaupungin_liittamisesta,
  Statutes.sammatin_kunnan_liittamisesta,
  Statutes.jurvan_kunnan_liittamisesta,
  Statutes.kiukaisten_kunnan_liittamisesta,
  Statutes.vahdon_kunnan_liittamisesta,
  Statutes.salon_kaupungin_halikon,
  Statutes.tammisaaren_kaupungin_karjaan,
  Statutes.seinajoen_kaupungin_nurmon,
  Statutes.pylkonmaen_kunnan_liittamisesta,
  Statutes.kurun_kunnan_liittamisesta,
  Statutes.ylikiimingin_kunnan_liittamisesta,
  Statutes.leivonmaen_kunnan_liittamisesta,
  Statutes.suodenniemen_kunnan_liittamisesta,
  Statutes.pieksamaen_kaupungin_pieksanmaan,
  Statutes.sumiaisten_kunnan_suolahden,
  Statutes.vuolijoen_kunnan_liittamisesta,
  Statutes.langelmaen_kunnan_lakkauttamisesta,
  Statutes.luopioisten_kunnan_palkaneen,
  Statutes.voyrin_kunnan_maksamaan,
  Statutes.mietoisten_kunnan_mynamaen,
  Statutes.ruukin_kunnan_siikajoen,
  Statutes.toijalan_kaupungin_viialan
]

private def sisaministerioKokoelmaStatutesPart2 : List StatuteId := [
  Statutes.kuivaniemen_kunnan_iin,
  Statutes.viljakkalan_kunnan_liittamisesta,
  Statutes.haukivuoren_kunnan_liittamisesta,
  Statutes.kodisjoen_kunnan_liittamisesta,
  Statutes.vuodelta_toimitettavassa_verotuksess_2006,
  Statutes.rovaniemen_kaupungin_rovaniemen,
  Statutes.parikkalan_saaren_uukuniemen,
  Statutes.tohmajarven_vartsilan_kuntien,
  Statutes.kangasalan_sahalahden_kuntien,
  Statutes.karinaisten_poytyan_kuntien,
  Statutes.loimaan_kaupungin_loimaan,
  Statutes.kiihtelysvaaran_tuupovaaran_kuntien,
  Statutes.kangaslammin_kunnan_liittamisesta,
  Statutes.vehmersalmen_kunnan_liittamisesta,
  Statutes.kullaan_kunnan_liittamisesta,
  Statutes.kuntajaon_eheyttamisesta_oulunsalon,
  Statutes.jappilan_pieksamaen_maalaiskunnan,
  Statutes.kuntajaon_eheyttamisesta_lohtajan,
  Statutes.kuntajaon_eheyttamisesta_mietoisten,
  Statutes.seinajoen_kaupungin_peraseinajoen,
  Statutes.pelastustoimen_alueista,
  Statutes.sisaasiainministerion_poliisimaarays,
  Statutes.sisaasiainministerion_poliisimaarays_2000,
  Statutes.sisaasiainministerion_poliisimaarays_2000_481,
  Statutes.sisaasiainministerion_poliisimaarays_2000_58,
  Statutes.kuntajaon_eheyttamisesta_temmeksen,
  Statutes.kuoreveden_kunnan_jamsan,
  Statutes.rajavartiolaitoksesta,
  Statutes.vuodelta_suoritettavista_sairausvaku_1998,
  Statutes.poliisiviraston_perustamisesta_tehty,
  Statutes.poliisiviraston_perustamisesta_tehdy,
  Statutes.nimittamisesta_kihlakunnanvirastojen
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (112 statutes). -/
def sisaministerioKokoelmaStatutes : List StatuteId :=
  sisaministerioKokoelmaStatutesPart1 ++ sisaministerioKokoelmaStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship SM treaties & security Acts:
    - UN Palermo Convention Firearms Protocol Act (128/2011): 16.6.2011
    - Prüm Cross-Border Policing Treaty Act (277/2007): 17.6.2007
    - Maritime SAR 1979 Convention Amendments Act (1657/2009): 1.1.2010 -/
inductive SMKokoelmaInstrument where
  | unFirearmsProtocolAct2011
  | prumTreatyAct2007
  | maritimeSARAmendmentsAct2009
  deriving DecidableEq, Repr

def smKokoelmaStatute : SMKokoelmaInstrument → StatuteId
  | .unFirearmsProtocolAct2011 => Statutes.kansainvalisen_jarjestaytyneen_rikol_2011_128
  | .prumTreatyAct2007 => Statutes.belgian_kuningaskunnan_saksan_2007_277
  | .maritimeSARAmendmentsAct2009 => Statutes.etsinta_pelastuspalvelua_merella_2009

def smKokoelmaEntryDate : SMKokoelmaInstrument → Date
  | .unFirearmsProtocolAct2011 => { year := 2011, month := 6, day := 16 }
  | .prumTreatyAct2007 => { year := 2007, month := 6, day := 17 }
  | .maritimeSARAmendmentsAct2009 => { year := 2010, month := 1, day := 1 }

def isSMKokoelmaInForceOn (inst : SMKokoelmaInstrument) (d : Date) : Bool :=
  decide (smKokoelmaEntryDate inst ≤ d)

theorem sm_kokoelma_rules_and_registry :
    sisaministerioKokoelmaStatutes.length = 112 ∧
    (smKokoelmaStatute .unFirearmsProtocolAct2011).rank = .actOfParliament ∧
    isSMKokoelmaInForceOn .unFirearmsProtocolAct2011 { year := 2011, month := 6, day := 16 } = true ∧
    isSMKokoelmaInForceOn .prumTreatyAct2007 { year := 2007, month := 6, day := 16 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [sisaministerioKokoelmaStatutes, List.length_append]
  rfl

end FinnishLaw.Corpus.SisaministerioKokoelma
