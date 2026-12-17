import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of Transport & Communications Historical Registry Expansion (115 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 115 live consolidated statutes):
- Asetus eräiden merenkulkulaitoksen virkojen ja toimien perustamisesta ja lakkauttamisesta (172/1974): `/akn/fi/act/statute-consolidated/1974/172/fin@`
- Laki aluevaihdosta valtion ja Postipankin välillä (489/1974): `/akn/fi/act/statute-consolidated/1974/489/fin@`
- Laki Hangon valtionsataman luovuttamisesta Hangon kaupungille (23/1974): `/akn/fi/act/statute-consolidated/1974/23/fin@`
- Asetus lunastusten ja toimituspalkkioiden perimisen lakkauttamisesta eräissä tuomiokunnissa ja eräiden tuomiokuntien hoidon järjestämisestä (874/1973): `/akn/fi/act/statute-consolidated/1973/874/fin@19740367`
- Asetus lunastusten ja toimituspalkkioiden perimisen lakkauttamisesta eräissä tuomiokunnissa ja eräiden tuomiokuntien hoidon järjestämisestä (302/1973): `/akn/fi/act/statute-consolidated/1973/302/fin@19740367`
- Laki toiselta puolen Suomen tasavallan sekä toiselta puolen Euroopan hiili- ja teräsyhteisön jäsenvaltioiden ja Euroopan hiili- ja teräsyhteisön välillä tehdyn sopimuksen eräiden määräysten hyväksymisestä sekä hintojen, myyntiehtojen ja kuljetushintojen julkistamisesta ja noudattamisesta eräiden sopimuksessa tarkoitettujen tuotteiden kaupassa (881/1973): `/akn/fi/act/statute-consolidated/1973/881/fin@`
- Asetus ennakkoäänestyspaikkoina Uudenkaupungin kunnallisvaaleissa vuonna 1973 olevista posti- ja lennätinlaitoksen toimipaikoista (653/1973): `/akn/fi/act/statute-consolidated/1973/653/fin@`
- Asetus yhdyskuntien vesiensuojelutoimenpiteiden avustamisesta (833/1973): `/akn/fi/act/statute-consolidated/1973/833/fin@`
-/

namespace FinnishLaw.Registry.LiikenneJaViestintaministerioRekisteri

open FinnishLaw.Core

private def liikenneJaViestintaministerioRekisteriStatutesPart1 : List StatuteId := [
  Statutes.merenkulkulaitoksen_virkojen_toimien_1974,
  Statutes.aluevaihdosta_postipankin_valilla,
  Statutes.hangon_valtionsataman_luovuttamisest,
  Statutes.lunastusten_toimituspalkkioiden_peri_1973,
  Statutes.lunastusten_toimituspalkkioiden_peri_1973_302,
  Statutes.toiselta_puolen_tasavallan_1973,
  Statutes.ennakkoaanestyspaikkoina_uudenkaupun,
  Statutes.yhdyskuntien_vesiensuojelutoimenpite,
  Statutes.virkojen_perustamisesta_merenkulkula,
  Statutes.ruotsin_kanssa_mannermaajalustan_1973,
  Statutes.saksan_demokraattisen_tasavallan_1973,
  Statutes.islannin_norjan_ruotsin_1973_235,
  Statutes.eurooppalaisen_tietoliikenneprojekti,
  Statutes.liikenneministerion_peruspalkkaisten,
  Statutes.posti_lennatinlaitoksen_virkojen_1973,
  Statutes.yhdistyneiden_kansakuntien_peruskirj,
  Statutes.posti_lennatinlaitoksen_virkojen_1973_757,
  Statutes.tie_vesirakennuslaitoksen_toimien,
  Statutes.lunastusten_toimituspalkkioiden_peri_1972,
  Statutes.lunastusten_toimituspalkkioiden_peri_1972_42,
  Statutes.ennakkoaanestyspaikkoina_olevista_po_1972,
  Statutes.posti_lennatinhallituksen_hallinnass,
  Statutes.maailmanpostiliiton_perussopimuksen_1972,
  Statutes.liikenneministerion_hallinnonalaan_k_1972,
  Statutes.liikenneministerion_hallinnonalaan_k_1972_691,
  Statutes.posti_lennatinlaitoksen_virkojen_1972,
  Statutes.romanian_valisen_lentoliikennetta,
  Statutes.merenkulkulaitoksen_virkojen_toimien_1972,
  Statutes.merenkulkulaitoksen_virkojen_perusta_1972,
  Statutes.sanoma_aikakauslehdista_postiliikent,
  Statutes.liikennevahingonkorvausten_sitomises,
  Statutes.ennakkoaanestyspaikkoina_olevista_po_1971,
  Statutes.tonttien_vaihdosta_joensuun,
  Statutes.norjan_ruotsin_tanskan_1971_910,
  Statutes.jokioisten_rautatien_liittamisesta,
  Statutes.liikenneministerion_hallinnonalaan_k_1971,
  Statutes.belgian_kanssa_ajokorttien,
  Statutes.posti_lennatinlaitoksen_virkojen_1971,
  Statutes.posti_lennatinlaitoksen_virkojen_1971_541,
  Statutes.portugalin_valisen_lentoliikennetta,
  Statutes.liikenneministerion_hallinnonalaan_k_1971_989,
  Statutes.liikenneministerioon_siihen_kohdistu,
  Statutes.saimaan_kanavan_valiaikaisesta,
  Statutes.evankelis_luterilaisten_seurakuntien_1970,
  Statutes.liikenneministerion_hallinnonalaan_k_1970,
  Statutes.liikenneministerion_hallinnonalaan_k_1970_400,
  Statutes.posti_lennatinlaitoksen_virkojen_1970,
  Statutes.posti_lennatinlaitoksen_virkojen_1970_592,
  Statutes.bulgarian_valilla_tehdyn,
  Statutes.tie_vesirakennuslaitoksen_virkojen,
  Statutes.valtioneuvoston_autotoimiston_autonk,
  Statutes.maltan_valisen_lentoliikennesopimuks,
  Statutes.posti_lennatinlaitoksen_eraan,
  Statutes.ennakkoaanestyspaikkoina_olevista_po_1969,
  Statutes.kolttien_maanjarjestelyasetus,
  Statutes.norjan_ruotsin_tanskan_1969,
  Statutes.norjan_ruotsin_tanskan_1969_396,
  Statutes.helpotuksen_myontamisesta_saimaan,
  Statutes.merenkulkulaitoksen_virkojen_toimien_1969,
  Statutes.itavallan_valisen_lentoliikennetta,
  Statutes.merenkulkulaitoksen_virkojen_toimien_1969_847,
  Statutes.posti_lennatinlaitoksen_virkojen_1969,
  Statutes.merenkulkulaitoksen_virkojen_toimien_1969_16,
  Statutes.ilmailuasetus,
  Statutes.saimaan_kanavan_valiaikaisista,
  Statutes.kuntien_kantokykyluokituksesta_1968,
  Statutes.merenkulkulaitoksen_virkojen_toimien_1968,
  Statutes.ilmailulain_voimaanpanosta,
  Statutes.matkustajaliikennetta_saimaan_kanava,
  Statutes.saimaan_kanavan_valiaikaisesta_1968,
  Statutes.norjan_ruotsin_tanskan_1968_558,
  Statutes.yhdistyneiden_kansakuntien_kehitysoh,
  Statutes.yhdistyneiden_kansakuntien_peruskirj_1968,
  Statutes.jugoslavian_valisen_lentoliikennetta,
  Statutes.posti_lennatinlaitoksen_virkojen_1968,
  Statutes.laivanisannan_kieltamisesta_luovutta,
  Statutes.yhdistyneiden_kansakuntien_turvallis_1967,
  Statutes.pakistanin_valisen_kauppa,
  Statutes.maailmanpostiliiton_perussopimuksen_1967,
  Statutes.kahden_rautatiehallituksen_johtajan
]

private def liikenneJaViestintaministerioRekisteriStatutesPart2 : List StatuteId := [
  Statutes.kieli_instituuttien_valtionavustukse,
  Statutes.hangon_vapaasataman_kayttamisesta,
  Statutes.ilmatieteelliselle_keskuslaitokselle,
  Statutes.sosialististen_neuvostotasavaltain_l_1966_333,
  Statutes.posti_lennatinlaitoksen_hallinnassa,
  Statutes.yhdistyneiden_kansakuntien_valilla_1966,
  Statutes.merenkulkulaitoksen_virkojen_toimien_1966,
  Statutes.eraan_posti_lennatinlaitoksen,
  Statutes.posti_lennatinlaitoksen_tointen_1966,
  Statutes.erikoisjaaluokan_alusten_majakkamaks,
  Statutes.kanavamaksuista,
  Statutes.saksan_demokraattisen_tasavallan_1965,
  Statutes.tasavallan_sosialististen_neuvostota_1965,
  Statutes.irlannin_valisen_kauppa,
  Statutes.ruotsin_kanssa_toimenpiteista,
  Statutes.yhdistyneiden_kansakuntien_peruskirj_1965,
  Statutes.liikennemerkkeja_koskevan_poytakirja,
  Statutes.satamaluotsauksesta_hangon_valtionsa,
  Statutes.postisaastopankin_oikeudesta_pitaa,
  Statutes.saimaan_kanavan_rakentamista,
  Statutes.posti_lennatinlaitoksen_toimien,
  Statutes.valtioneuvoston_autoja_koskevain,
  Statutes.satamamaksun_kantamisesta_hangon,
  Statutes.laiturinosturien_tavarahissien_kaytt,
  Statutes.merenkulkulaitoksen_virkojen_toimien_1963,
  Statutes.ruotsin_valilla_paivana_1963,
  Statutes.intian_valisen_kauppa,
  Statutes.norjan_valilla_paivana,
  Statutes.australian_valilla_tehdyn,
  Statutes.kanadan_valilla_tehdyn,
  Statutes.valtioneuvoston_oikeuttamisesta_luov_1963,
  Statutes.amanuenssin_viran_perustamisesta_1963_21,
  Statutes.aavalla_merella_tapahtuvan,
  Statutes.rakennusmestari_taloudenhoitajan_vir,
  Statutes.muutoksista_evankelisluterilaisten_s
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (115 statutes). -/
def liikenneJaViestintaministerioRekisteriStatutes : List StatuteId :=
  liikenneJaViestintaministerioRekisteriStatutesPart1 ++ liikenneJaViestintaministerioRekisteriStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship LVM aviation & broadcasting statutes:
    - Aviation Decree (Ilmailuasetus, 525/1968): consolidated eff. 15.6.1994
    - Offshore Pirate Radio Punishment Act (400/1962): 1.8.1962 -/
inductive LVMRekisteriInstrument where
  | aviationDecree1968
  | offshorePirateRadioAct1962
  deriving DecidableEq, Repr

def lvmRekisteriStatute : LVMRekisteriInstrument → StatuteId
  | .aviationDecree1968 => Statutes.ilmailuasetus
  | .offshorePirateRadioAct1962 => Statutes.aavalla_merella_tapahtuvan

def lvmRekisteriEntryDate : LVMRekisteriInstrument → Date
  | .aviationDecree1968 => { year := 1994, month := 6, day := 15 }
  | .offshorePirateRadioAct1962 => { year := 1962, month := 8, day := 1 }

def isLVMRekisteriInForceOn (inst : LVMRekisteriInstrument) (d : Date) : Bool :=
  decide (lvmRekisteriEntryDate inst ≤ d)

theorem lvm_rekisteri_rules_and_registry :
    liikenneJaViestintaministerioRekisteriStatutes.length = 115 ∧
    (lvmRekisteriStatute .offshorePirateRadioAct1962).rank = .actOfParliament ∧
    isLVMRekisteriInForceOn .offshorePirateRadioAct1962 { year := 1962, month := 8, day := 1 } = true ∧
    isLVMRekisteriInForceOn .offshorePirateRadioAct1962 { year := 1962, month := 7, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [liikenneJaViestintaministerioRekisteriStatutes, List.length_append]
  rfl

end FinnishLaw.Registry.LiikenneJaViestintaministerioRekisteri
