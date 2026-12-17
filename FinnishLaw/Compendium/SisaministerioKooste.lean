import FinnishLaw.Core.ProvenanceExpandedAE
import FinnishLaw.Core.ProvenanceExpandedAF
import FinnishLaw.Core.ProvenanceExpandedAG
import FinnishLaw.Core.ProvenanceExpandedAH
import FinnishLaw.Core.ProvenanceExpandedAI
import FinnishLaw.Core.ProvenanceExpandedAJ
import FinnishLaw.Core.ProvenanceExpandedAK
import FinnishLaw.Core.ProvenanceExpandedAL
import FinnishLaw.Core.Time

/-!
# Ministry of the Interior Historical Compendium Expansion (176 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 176 live consolidated statutes):
- Asetus Keravan kauppalan vaakunasta (770/1946): `/akn/fi/act/statute-consolidated/1946/770/fin@`
- Asetus erorahan suorittamisesta rajavartiolaitoksen värvätylle miehistölle (374/1945): `/akn/fi/act/statute-consolidated/1945/374/fin@19540403`
- Asetus eräiden säännöstelyrikoksista tuomittujen henkilöiden pitämistä pakkotyössä koskevien asiain uskomisesta sisäasiainministeriön ratkaistaviksi (1198/1945): `/akn/fi/act/statute-consolidated/1945/1198/fin@`
- Laki alueluovutuksen ja väestönsiirron aiheuttamista poikkeuksista vuodelta 1944 toimitettavassa kunnallistaksoituksessa (247/1945): `/akn/fi/act/statute-consolidated/1945/247/fin@`
- J Henkikirjoituksen johtosääntö kauppaloita ja niitä kaupunkeja varten, joissa ei ole henkikirjoitustoimistoa (33/1945): `/akn/fi/act/statute-consolidated/1945/33/fin@`
- Asetus eräiden virkojen ja toimien perustamisesta Helsingin, Turun ja Tampereen kaupunkien poliisilaitoksiin (21/1945): `/akn/fi/act/statute-consolidated/1945/21/fin@`
- Asetus eräiden väestönsuojeluvirkojen ja -toimien lakkauttamisesta (266/1945): `/akn/fi/act/statute-consolidated/1945/266/fin@`
- Laki kunnallisten luottamusmiesten poikkeuksellisesta valitsemisesta (1066/1945): `/akn/fi/act/statute-consolidated/1945/1066/fin@`
-/

namespace FinnishLaw.Compendium.SisaministerioKooste

open FinnishLaw.Core

private def sisaministerioKoosteStatutesPart1 : List StatuteId := [
  Statutes.keravan_kauppalan_vaakunasta,
  Statutes.erorahan_suorittamisesta_rajavartiol,
  Statutes.saannostelyrikoksista_tuomittujen_he,
  Statutes.alueluovutuksen_vaestonsiirron_aiheu_1945,
  Statutes.j_henkikirjoituksen_johtosaanto,
  Statutes.virkojen_toimien_perustamisesta_1945,
  Statutes.vaestonsuojeluvirkojen_toimien_lakka,
  Statutes.kunnallisten_luottamusmiesten_poikke,
  Statutes.mikkelin_laaninhallituksen_vahtimest,
  Statutes.poliisitoimien_perustamisesta_1945,
  Statutes.toijalan_kauppalan_perustamisesta,
  Statutes.hallituksen_oikeuttamisesta_ottamaan,
  Statutes.maaraaikojen_pitentamisesta_haettaes,
  Statutes.ylimaaraisen_paloylitarkastajan_toim,
  Statutes.sellaisen_kunnan_asioiden,
  Statutes.virkojen_perustamisesta_sisaasiainmi_1944,
  Statutes.poliisitoimien_perustamisesta_1944,
  Statutes.haagan_kauppalan_lakkauttamisesta,
  Statutes.kunnallisten_yksityisten_kasvatuslai,
  Statutes.sisaasiainministerion_alaisten_halli,
  Statutes.kolmen_katekeetan_toimen,
  Statutes.poliisintoimien_perustamisesta,
  Statutes.poliisitoimien_perustamisesta_1943,
  Statutes.kunnallisista_yksityisluontoisista_a,
  Statutes.poikkeuksellisesta_kunnallishallinno,
  Statutes.olevan_ulkomaalaisen_omaisuuden,
  Statutes.hallituksen_oikeuttamisesta_ottamaan_1942,
  Statutes.palontorjunnan_ansiomerkista,
  Statutes.takaisinvalloitetun_alueen_valtakunn,
  Statutes.palosuojelumaksusta_lain_toimeenpano,
  Statutes.nuoremman_laaninsihteerinviran_perus,
  Statutes.suojeluskuntajarjestosta,
  Statutes.palosuojelumaksusta,
  Statutes.vaeston_omaisuuden_siirroista,
  Statutes.valtioneuvostolle_kuuluvien_asioiden_1941,
  Statutes.valtakunnan_yhteyteen_palautetun_1941_842,
  Statutes.valtakunnan_yhteyteen_palautetun_1941_838,
  Statutes.uusien_virkojen_toimien_1941_28,
  Statutes.rakennustoiminnan_valiaikaisesta_jar,
  Statutes.vaestonsuojelutyosta_annettavasta_an,
  Statutes.laanin_vaestonsuojelutarkastajan_vir,
  Statutes.uudenmaan_hameen_laanien,
  Statutes.uusien_virkojen_toimien_1940_340,
  Statutes.uusien_virkojen_toimien_1940_17,
  Statutes.poliisitoimien_lakkauttamisesta,
  Statutes.vaestonsuojelulain,
  Statutes.vaestonsuojelussa_tarvittavien_suoje,
  Statutes.valtioneuvostolle_kuuluvien_asioiden_1939,
  Statutes.tasavallan_amerikan_yhdysvaltain_1939,
  Statutes.siita_missa_tapauksessa,
  Statutes.kuopion_hiippakunnan_perustamisesta,
  Statutes.osastosihteerin_viran_perustamisesta,
  Statutes.viipurin_kaupungin_yhteiskunnallisen,
  Statutes.ulkomaalaisten_yhteisojen_oikeudesta,
  Statutes.uusien_virkojen_toimien_1938,
  Statutes.uusien_virkojen_toimien_1938_218,
  Statutes.virkojen_toimien_perustamisesta_1938_480,
  Statutes.erinaisten_virkojen_toimien,
  Statutes.yhteiskunnallisen_huollon_piiritarka,
  Statutes.uusien_toimien_perustamisesta_1937,
  Statutes.yhden_uuden_i,
  Statutes.kahden_nuoremman_hallitussihteerin,
  Statutes.lapin_laaninhallituksen_virkojen,
  Statutes.erinaisten_uusien_poliisitoimien,
  Statutes.amanuenssinviran_perustamisesta_turu,
  Statutes.uusien_poliisitoimien_perustamisesta,
  Statutes.helsingin_kaupungin_yhteiskunnallise,
  Statutes.virkain_toimien_perustamisesta,
  Statutes.tampereen_kaupungin_yhteiskunnallise,
  Statutes.lahden_kaupungin_yhteiskunnallisen,
  Statutes.kotkan_kaupungin_yhteiskunnallisen,
  Statutes.vaasan_kaupungin_yhteiskunnallisen,
  Statutes.turun_kaupungin_yhteiskunnallisen,
  Statutes.porin_kaupungin_yhteiskunnallisen,
  Statutes.vakijuomalainsaadantoa_vastaan_rikko,
  Statutes.uusien_virkojen_toimien_1936,
  Statutes.erinaisten_virkojen_tointen_1936,
  Statutes.uusien_virkojen_toimien_1936_40,
  Statutes.laaninhallituksen_viroista_toimista,
  Statutes.vaasan_maakunta_arkiston
]

private def sisaministerioKoosteStatutesPart2 : List StatuteId := [
  Statutes.maakunta_arkistojen_viroista,
  Statutes.erinaisten_virkojen_perustamisesta,
  Statutes.apukamreerin_viran_perustamisesta_1935,
  Statutes.arkistonhoitajan_apulaisen_toimen,
  Statutes.uusien_virkojen_uuden,
  Statutes.lieksan_kauppalan_perustamisesta,
  Statutes.tilitoimiston_perustamisesta_sisaasi,
  Statutes.nimismiehentoimen_perustamisesta_val,
  Statutes.sisaasiainministerion_yhden_nuoremma,
  Statutes.uusien_virkojen_perustamisesta_1934,
  Statutes.ampuma_aseista_ampumatarpeista,
  Statutes.ulkomaalaisten_suomeen_tulosta,
  Statutes.sisaasiainministerion_yhden_esitteli,
  Statutes.kaupungeilta_kauppaloilta_palkkaa,
  Statutes.poliisiviranomaisten_osallisuudesta,
  Statutes.erinaisten_virkojen_perustamisesta_1933,
  Statutes.kaupungeilta_kauppaloilta_palkkaa_1932,
  Statutes.uusien_poliisitoimien_perustamisesta_1932,
  Statutes.kaupunkien_osanotosta_poliisilaitost,
  Statutes.kaupunkien_osanotosta_poliisilaitost_1931,
  Statutes.poliisitarkastajan_toimien_perustami,
  Statutes.nimismiehentoimen_perustamisesta_val_1931,
  Statutes.kanslistintoimen_perustamisesta_lovi,
  Statutes.nimismiehentoimen_perustamisesta_val_1931_69,
  Statutes.uusien_varalaaninsihteerinvirkojen_p,
  Statutes.uusien_poliisitoimien_perustamisesta_1931,
  Statutes.uuraan_kaupunginvoudin_viran,
  Statutes.uusien_aluepaallikonvirkojen_perusta,
  Statutes.lauritsalan_kauppalan_perustamisesta,
  Statutes.karkkilan_kauppalan_perustamisesta,
  Statutes.ulkomaalaisten_suomeen_tulosta_1930,
  Statutes.sen_johdosta_etta,
  Statutes.varapoliisien_asettamisesta_maalaisk,
  Statutes.nimismiehentoimen_perustamisesta_val_1930,
  Statutes.poliisimestarin_sihteerin_toimien,
  Statutes.poliisikomisarioiden_osallisuudesta,
  Statutes.vaakunan_vahvistamisesta_rovaniemen,
  Statutes.aanekosken_kauppalan_perustamisesta,
  Statutes.suolahden_kauppalan_perustamisesta,
  Statutes.nimismiehen_toimen_perustamisesta,
  Statutes.poliisimestarin_sihteerin_toimen,
  Statutes.poliisimestarin_sihteerin_toimen_1929,
  Statutes.pieksaman_kauppalan_perustamisesta,
  Statutes.seinajoen_kauppalan_perustamisesta,
  Statutes.suojeluskuntajarjestosta_1928,
  Statutes.rovaniemen_kauppalan_perustamisesta,
  Statutes.varkauden_kauppalan_perustamisesta,
  Statutes.hameenlinnan_maakunta_arkistosta,
  Statutes.eraanlaisen_hallintovallan_antamises,
  Statutes.jolla_kumotaan_paivana_1926,
  Statutes.osanottoa_kaupunkien_palotoimen,
  Statutes.koiviston_kauppalan_perustamisesta,
  Statutes.hyvinkaan_kauppalan_perustamisesta,
  Statutes.lohjan_kauppalan_perustamisesta,
  Statutes.ulkomaalaisen_olevasta_hoidotta,
  Statutes.maksusta_mika_suoritetaan,
  Statutes.maan_jakamisesta_viiteen,
  Statutes.kaupunginvoudin_viran_perustamisesta_1923,
  Statutes.vahinkoavustuksen_suorittamisesta_vu,
  Statutes.jolla_keskushallintoon_kuuluvat,
  Statutes.keravan_kauppalan_perustamisesta,
  Statutes.lahdenpohjan_kauppalan_perustamisest,
  Statutes.ulkomaalaisen_olevasta_hoidotta_1922,
  Statutes.sisaasiainministeriolle_annetusta_va,
  Statutes.valkeakosken_kauppalan_perustamisest,
  Statutes.hagan_kauppalan_perustamisesta,
  Statutes.jolla_kuvernooreille_laaninhallitust,
  Statutes.ulkomaalaisen_kauppa_aluksen,
  Statutes.kaupunginvoudin_viran_perustamisesta_1921,
  Statutes.riihimaen_kauppalan_perustamisesta,
  Statutes.kouvolan_kauppalan_perustamisesta,
  Statutes.forssan_kauppalan_perustamisesta,
  Statutes.loimaan_kauppalan_perustamisesta,
  Statutes.ulkomaalaisten_maahantulosta_oleskel,
  Statutes.yhden_esittelijasihteerin_yhden,
  Statutes.kaupunginpoliisin_virkamiesten_miehi,
  Statutes.ahvenanmaan_laanin_laaninhallituksen,
  Statutes.esittelijasihteerinviran_perustamise,
  Statutes.esittelijasihteerinviran_perustamise_1918,
  Statutes.valtiosihteerinviraston_passivirasto
]

private def sisaministerioKoosteStatutesPart3 : List StatuteId := [
  Statutes.siviilirekisterin_pitamisesta_niista,
  Statutes.esittelijasihteerinviran_asettamises,
  Statutes.neljannen_esittelijasihteerinviran_p,
  Statutes.kaupunginpoliisin_virkamiesten_palve,
  Statutes.turun_porin_laanin,
  Statutes.uudenmaan_laanin_kaupunkien,
  Statutes.mikkelin_laanin_kaupunkien,
  Statutes.viipurin_laanin_kaupunkien,
  Statutes.kuopion_laanin_kaupunkien,
  Statutes.hameen_laanin_kaupunkien,
  Statutes.waasan_laanin_kaupunkien,
  Statutes.oulun_laanin_kaupunkien,
  Statutes.kaupunginvoudin_viran_perustamisesta_1916,
  Statutes.helsingin_kaupungin_poliisilaitoksen,
  Statutes.jolla_ilmajoen_laukaan,
  Statutes.ulkomaan_passien_tarkastusmaksusta
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (176 statutes). -/
def sisaministerioKoosteStatutes : List StatuteId :=
  sisaministerioKoosteStatutesPart1 ++ sisaministerioKoosteStatutesPart2 ++ sisaministerioKoosteStatutesPart3

private theorem sisaministerioKoosteStatutes_length : sisaministerioKoosteStatutes.length = 176 := by
  simp only [sisaministerioKoosteStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship SM instruments:
    - 1917 Civil Register Decree (115-010/1917): eff. 1.1.1918
    - Fire Protection Fee Act (864/1941): Finlex anchor 1.1.1941
    - Evacuated Municipalities Administration Act (745/1944): Finlex anchor 1.1.1944 -/
inductive SMKoosteInstrument where
  | civilRegisterDecree1917
  | fireProtectionFee1941
  | evacuatedMunicipalities1944
  deriving DecidableEq, Repr

def smKoosteStatute : SMKoosteInstrument → StatuteId
  | .civilRegisterDecree1917 => Statutes.siviilirekisterin_pitamisesta_niista
  | .fireProtectionFee1941 => Statutes.palosuojelumaksusta
  | .evacuatedMunicipalities1944 => Statutes.sellaisen_kunnan_asioiden

def smKoosteEntryDate : SMKoosteInstrument → Date
  | .civilRegisterDecree1917 => { year := 1918, month := 1, day := 1 }
  | .fireProtectionFee1941 => { year := 1941, month := 1, day := 1 }
  | .evacuatedMunicipalities1944 => { year := 1944, month := 1, day := 1 }

def isSMKoosteInForceOn (inst : SMKoosteInstrument) (d : Date) : Bool :=
  decide (smKoosteEntryDate inst ≤ d)

theorem sm_kooste_rules_and_registry :
    sisaministerioKoosteStatutes.length = 176 ∧
    (smKoosteStatute .fireProtectionFee1941).rank = .actOfParliament ∧
    isSMKoosteInForceOn .civilRegisterDecree1917 { year := 1918, month := 1, day := 1 } = true ∧
    isSMKoosteInForceOn .civilRegisterDecree1917 { year := 1917, month := 12, day := 31 } = false := by
  exact ⟨sisaministerioKoosteStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.SisaministerioKooste
