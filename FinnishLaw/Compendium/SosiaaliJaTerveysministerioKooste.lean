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
# Ministry of Social Affairs & Health Historical Compendium Expansion (192 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 192 live consolidated statutes):
- Laki väliaikaisista poikkeuksista kansaneläkelakiin (279/1945): `/akn/fi/act/statute-consolidated/1945/279/fin@19480953`
- Asetus yksityiselle sairaalalle ja parantolalle kuuluvan omaisuuden verovapaudesta toisessa omaisuudenluovutusverotuksessa (1192/1945): `/akn/fi/act/statute-consolidated/1945/1192/fin@`
- Asetus eläinlääkärien toimituspalkkioiden väliaikaisesta korottamisesta (914/1945): `/akn/fi/act/statute-consolidated/1945/914/fin@`
- Asetus Haminan ja Iisalmen piirien piirilääkärinvirkojen lakkauttamisesta (1154/1945): `/akn/fi/act/statute-consolidated/1945/1154/fin@`
- Asetus Turun lääninsairaalan silmätautien osastolääkärin viran lakkauttamisesta (430/1945): `/akn/fi/act/statute-consolidated/1945/430/fin@`
- Asetus Viipurin lääninsairaalan osastolääkärin viran lakkauttamisesta (1025/1945): `/akn/fi/act/statute-consolidated/1945/1025/fin@`
- Asetus eräiden uusien piirieläinlääkärinvirkojen perustamisesta (282/1945): `/akn/fi/act/statute-consolidated/1945/282/fin@`
- Asetus konttoriapulaisen toimen perustamisesta sosiaaliministeriöön (96/1945): `/akn/fi/act/statute-consolidated/1945/96/fin@`
-/

namespace FinnishLaw.Compendium.SosiaaliJaTerveysministerioKooste

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioKoosteStatutesPart1 : List StatuteId := [
  Statutes.valiaikaisista_poikkeuksista_kansane,
  Statutes.yksityiselle_sairaalalle_parantolall,
  Statutes.elainlaakarien_toimituspalkkioiden_v,
  Statutes.haminan_iisalmen_piirien,
  Statutes.turun_laaninsairaalan_silmatautien,
  Statutes.viipurin_laaninsairaalan_osastolaaka,
  Statutes.uusien_piirielainlaakarinvirkojen_pe,
  Statutes.konttoriapulaisen_toimen_perustamise,
  Statutes.maatalousministerion_elainlaakintoos,
  Statutes.sosialististen_neuvostotasavaltain_l_1944,
  Statutes.kunnallisista_aitiys_lastenneuvolois,
  Statutes.merivakuutusliikkeen_harjoittamisoik,
  Statutes.sosiaalihallinnon_virkojen_toimien_1944,
  Statutes.laaninterveyssisaren_toimien_perusta,
  Statutes.siirtovaen_edustuksesta_kansanhuolto_1944,
  Statutes.laaninlaakarienvirkojen_perustamises,
  Statutes.valtionvaroista_elaketta_nauttivien,
  Statutes.sosiaalihallinnon_virkojen_toimien_1943,
  Statutes.alkoholistin_maaraamisesta_yleiseen_1943,
  Statutes.varoista_elaketta_nauttivien,
  Statutes.asuntoasiain_toimiston_perustamisest,
  Statutes.keskussairaalalain,
  Statutes.toimenpiteista_tyottomyyden_lieventa_1943,
  Statutes.avustuskassalain_toimeenpanosta,
  Statutes.valiaikaisista_poikkeuksista_kansane_1942,
  Statutes.s_kreikkalaiskatolisen_papiston,
  Statutes.sosiaaliministerion_alaisten_hallinn_1942,
  Statutes.sisaltava_yleisen_laakarinhoidon,
  Statutes.vakuutusoikeudesta,
  Statutes.henkivakuutusyhtion_perustamisen_voi,
  Statutes.elainlaakintohallintoon_kuuluvien_te,
  Statutes.merivakuutusliikkeen_harjoittamisoik_1942,
  Statutes.apteekkilaitoksen_valtakunnan_yhteyt,
  Statutes.vahvojen_osastojen_perustamisesta,
  Statutes.bensiini_moottorialkoholista,
  Statutes.valtioneuvostolle_kuuluvien_asioiden_1941_401,
  Statutes.valtioneuvostolle_kuuluvien_asioiden_1941_259,
  Statutes.henkiloiden_vapauttamisesta_vuoteen,
  Statutes.kansanelakelaitoksen_oikeudesta_lahe,
  Statutes.alkoholistin_maaraamisesta_yleiseen_1941,
  Statutes.vakuutussopimusten_lakkaamisesta_sod,
  Statutes.kunnallisille_mielisairaaloille_tube,
  Statutes.maatalousministerion_elainlaakintaos_1940,
  Statutes.toimenpiteista_tyottomyyden_lieventa_1940,
  Statutes.uusien_virkojen_toimien_1940,
  Statutes.erinaisia_suomenlahden_ulkosaaria,
  Statutes.virkojen_pysyvaisten_toimien_1940,
  Statutes.virkojen_pysyvaisten_toimien_1940_526,
  Statutes.viipurin_laaninsairaalan_virkojen,
  Statutes.alkoholistin_maaraamisesta_yleiseen_1940,
  Statutes.viipurin_laaninsairaalan_toimien,
  Statutes.sairaanhoitolaitosten_lakkauttamises,
  Statutes.apteekkioikeuden_antamisesta_eraissa,
  Statutes.meripalveluksessa_olevien_henkiloide,
  Statutes.valtioneuvostolle_kuuluvien_asioiden_1939_355,
  Statutes.henkivakuutussumman_suorittamisesta,
  Statutes.helsingin_yleiseen_sairaalan,
  Statutes.apulaisylilaakarien_asettamisesta_vi,
  Statutes.kansanelakelain_toimeenpanosta,
  Statutes.sisaltava_helsingin_yleisen,
  Statutes.kansanelakkeiden_lisaelakerahastosta,
  Statutes.taloustarkastajan_viran_perustamises,
  Statutes.yksityisista_sairaanhoitolaitoksista,
  Statutes.autovastuulaissa_tarkoitetun_vakuutu,
  Statutes.toimenpiteista_tyottomyyden_lieventa_1938,
  Statutes.niista_kansanelakelain_toimeenpanoa,
  Statutes.tyottomyysasiain_ylitarkastajan_vira,
  Statutes.uusien_peruspalkkaisten_virkojen_1937_26,
  Statutes.joka_sisaltaa_kansanelakelaitoksen,
  Statutes.islannin_norjan_ruotsin_1937,
  Statutes.tsekkoslovakian_valisen_alkoholipito,
  Statutes.uusien_peruspalkkaisten_virkojen_1937_523,
  Statutes.nuoremman_hallitussihteerin_viran_1937,
  Statutes.apteekkitavara,
  Statutes.merimieselakelaitoksen_asettamisesta,
  Statutes.kunnallisesta_huoltolautakunnasta,
  Statutes.ruotsin_valilla_alusten,
  Statutes.toimenpiteista_tyottomyyden_lieventa_1936,
  Statutes.sosiaaliministerion_tyoasianosaston,
  Statutes.tyontekijain_tapaturmavakuutuslain_t
]

private def sosiaaliJaTerveysministerioKoosteStatutesPart2 : List StatuteId := [
  Statutes.hammaslaakarintoimen_harjoittamisest_1935,
  Statutes.voimakkaasti_vaikuttavien_laakeainei_1935,
  Statutes.viipurin_laaninsairaalan_mielisairai,
  Statutes.vakuutusneuvostosta_lain,
  Statutes.j_laakintohallituksen_johtosaanto_1934,
  Statutes.virkojen_toimien_perustamisesta_1934,
  Statutes.toukokuun_paivana_kotimaisista,
  Statutes.kesakuun_paivana_keskinaisista,
  Statutes.alkoholinvalmistuksen_piiri_paikalli,
  Statutes.tyonjohtajain_sairaanhoitajattaren_t,
  Statutes.ison_britannian_pohjois_1933,
  Statutes.unkarin_kanssa_alkoholitavarain,
  Statutes.helsingin_yleisen_sairaalan_1933,
  Statutes.alkoholipitoisten_aineiden_myymisest,
  Statutes.raittiuslautakunnista_raittiuspoliis,
  Statutes.turun_laaninsairaalan_mielisairaiden,
  Statutes.viidennen_kuudennen_vapaaehtoisen,
  Statutes.sairaaloihin_muihin_laitoksiin,
  Statutes.puolan_valisen_sosiaalista,
  Statutes.helsingin_viipurin_kaupunkien,
  Statutes.yhden_vapaaehtoisen_avustajalaakarin,
  Statutes.kolmannen_vapaaehtoisen_apulaislaaka,
  Statutes.toisen_alilaakarin_viran,
  Statutes.yhteisen_aluelaakarinviran_perustami,
  Statutes.apulaislaakarintoimen_perustamisesta,
  Statutes.tasavallan_presidentin_elakeoikeudes_1931,
  Statutes.vapaaehtoisten_apulaislaakarien_aset_1930,
  Statutes.aluelaakarinviran_perustamisesta_suo,
  Statutes.kunnallisille_mielisairaaloille_tube_1929,
  Statutes.elainlaakintoosaston_perustamisesta,
  Statutes.sodan_johdosta_vahinkoa_1929,
  Statutes.sairaanhoitajattaren_sairaanhoitajan,
  Statutes.siviilisairaaloissa_suoritettavista,
  Statutes.rontgen_avustajalaakarintoimen_perus,
  Statutes.alilaakarinviran_perustamisesta_hels,
  Statutes.kolmen_rontgen_alilaakarinviran,
  Statutes.aluelaakarinviran_perustamisesta_puo,
  Statutes.apteekkilaitoksesta_lain_toimeenpane,
  Statutes.evankelis_luterilaisten_hiippakuntai,
  Statutes.norjan_ruotsin_tanskan_1928,
  Statutes.poltto_valaistus_puhdistusaineeksi,
  Statutes.saksan_valilla_tapaturmavakuutuksest,
  Statutes.yhteisen_aluelaakarinviran_perustami_1928,
  Statutes.erinaisista_sairaanhoitolaitosten_to,
  Statutes.s_terveydenhoitosaanto,
  Statutes.hermotautiosaston_poliklinikan_nelja,
  Statutes.yhteisen_aluelaakarin_viran,
  Statutes.toisen_vapaaehtoisen_apulaislaakarin,
  Statutes.erinaisille_elakekassoille_menevasta,
  Statutes.laakarinviran_perustamisesta_oulun,
  Statutes.kahden_vapaaehtoisen_avustajalaakari,
  Statutes.vakuutusneuvoston_johtajan_sihteerin,
  Statutes.helsingin_yleisen_sairaalan_1926,
  Statutes.valtionrautateiden_elakelaitokselle,
  Statutes.moottoriajoneuvoliikenteesta_johtuva,
  Statutes.elainlaakarien_velvollisuuksista_era,
  Statutes.elainlaakarien_velvollisuuksista_era_1925,
  Statutes.halilan_keuhkotautiparantolan_toisen,
  Statutes.elaketta_varoista_nauttivien,
  Statutes.toisen_avustajalaakarinviran_perusta,
  Statutes.vapaaehtoisten_apulaislaakarien_aset_1924,
  Statutes.laakintohallituksen_apulaissihteerin,
  Statutes.kahden_vapaaehtoisen_apulaislaakarin,
  Statutes.avustajalaakarinviran_perustamisesta,
  Statutes.elaketta_varoista_nauttivien_1924,
  Statutes.apteekkiolojen_valiaikaisesta,
  Statutes.laanin_yleisten_sairaalain,
  Statutes.helsingin_yleisen_sairaalan_1924,
  Statutes.koyhainhoitosopimuksen_voimaansaatta,
  Statutes.vapaaehtoisten_apulaislaakarien_aset_1923,
  Statutes.kahden_avustajalaakarin_viran,
  Statutes.sosialihallituksen_vakuutustarkastaj,
  Statutes.toisen_avustajalaakarin_viran,
  Statutes.kolmannen_avustajalaakarin_viran,
  Statutes.vapaaehtoisten_apulaislaakarien_aset_1922,
  Statutes.vapaaehtoisten_apulaislaakarien_aset_1921,
  Statutes.erinaisten_laakarinvirkojen_jarjeste,
  Statutes.neljanmiljoonan_viidensadantuhannen,
  Statutes.merenmittaustoimiston_virkamiehelle,
  Statutes.toisen_alilaakarin_viran_1920
]

private def sosiaaliJaTerveysministerioKoosteStatutesPart3 : List StatuteId := [
  Statutes.piirielainlaakareille_tulevasta_matk,
  Statutes.sosialiministerion_raittiusosastosta,
  Statutes.alkoholipitoisten_aineiden_valmistuk,
  Statutes.valvojien_ylimaaraisten_nimismiesten,
  Statutes.niuvaniemen_keskuslaitoksen_ylilaaka,
  Statutes.laakarien_velvollisuuksista_eraissa,
  Statutes.laakarien_velvollisuuksista_eraissa_1919,
  Statutes.elakeoikeudesta_evankelis_luterilais,
  Statutes.sotilaan_juhlallisen_vakuutuksen,
  Statutes.raudun_piirielainlaakaripiirin_muodo,
  Statutes.kajaanin_yleisen_sairaalan_1918,
  Statutes.vanhemman_avustajalaakarin_viran,
  Statutes.sisaltava_paivana_elokuuta,
  Statutes.elainlaaketieteenkandidaattien_oikeu,
  Statutes.vapaaehtoisten_avustajalaakarien_ase,
  Statutes.neljannen_laakintoneuvoksenviran_per,
  Statutes.vanhuus_tyokyvyttomyysvakuutusrahast,
  Statutes.piiritarkastajain_palkka_elake,
  Statutes.laakintohallituksen_toimivallan_laaj,
  Statutes.kunnanlaakarien_oikeudesta_lukea,
  Statutes.tyovaen_tapaturmavakuutuksesta,
  Statutes.denaturoitujen_alkoholipitoisten_ain,
  Statutes.joka_koskee_valtionrautateiden_1917,
  Statutes.suomeen_tuotavien_alkoholinpitoisten,
  Statutes.valiaikaista_maksua_alkoholipitoiste,
  Statutes.turun_viipurin_mustasaaren,
  Statutes.muonionniskan_yleisen_sairaalan,
  Statutes.sodankylan_yleisen_sairaalan,
  Statutes.inarin_yleisen_sairaalan,
  Statutes.suuriruhtinaanmaan_postilaitoksen_po,
  Statutes.pitkaniemen_keskuslaitoksen_toisen,
  Statutes.toisen_alilaakarinviran_perustamises
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (192 statutes). -/
def sosiaaliJaTerveysministerioKoosteStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioKoosteStatutesPart1 ++ sosiaaliJaTerveysministerioKoosteStatutesPart2 ++ sosiaaliJaTerveysministerioKoosteStatutesPart3

private theorem sosiaaliJaTerveysministerioKoosteStatutes_length : sosiaaliJaTerveysministerioKoosteStatutes.length = 192 := by
  simp only [sosiaaliJaTerveysministerioKoosteStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship STM instruments:
    - 1917 Workers' Accident Insurance Decree (64-012/1917): eff. 1.1.1918
    - National Pensions Temporary Exceptions Act (279/1945): Finlex anchor 1.1.1945
    - Marine Insurance Business Restriction Act (1057/1944): Finlex anchor 1.1.1944 -/
inductive STMKoosteInstrument where
  | workersAccidentInsurance1917
  | nationalPensionsExceptions1945
  | marineInsuranceRestriction1944
  deriving DecidableEq, Repr

def stmKoosteStatute : STMKoosteInstrument → StatuteId
  | .workersAccidentInsurance1917 => Statutes.tyovaen_tapaturmavakuutuksesta
  | .nationalPensionsExceptions1945 => Statutes.valiaikaisista_poikkeuksista_kansane
  | .marineInsuranceRestriction1944 => Statutes.merivakuutusliikkeen_harjoittamisoik

def stmKoosteEntryDate : STMKoosteInstrument → Date
  | .workersAccidentInsurance1917 => { year := 1918, month := 1, day := 1 }
  | .nationalPensionsExceptions1945 => { year := 1945, month := 1, day := 1 }
  | .marineInsuranceRestriction1944 => { year := 1944, month := 1, day := 1 }

def isSTMKoosteInForceOn (inst : STMKoosteInstrument) (d : Date) : Bool :=
  decide (stmKoosteEntryDate inst ≤ d)

theorem stm_kooste_rules_and_registry :
    sosiaaliJaTerveysministerioKoosteStatutes.length = 192 ∧
    (stmKoosteStatute .nationalPensionsExceptions1945).rank = .actOfParliament ∧
    isSTMKoosteInForceOn .workersAccidentInsurance1917 { year := 1918, month := 1, day := 1 } = true ∧
    isSTMKoosteInForceOn .workersAccidentInsurance1917 { year := 1917, month := 12, day := 31 } = false := by
  exact ⟨sosiaaliJaTerveysministerioKoosteStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.SosiaaliJaTerveysministerioKooste
