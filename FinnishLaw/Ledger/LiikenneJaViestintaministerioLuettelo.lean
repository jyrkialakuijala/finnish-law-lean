import FinnishLaw.Core.ProvenanceExpandedBC
import FinnishLaw.Core.ProvenanceExpandedBD
import FinnishLaw.Core.ProvenanceExpandedBE
import FinnishLaw.Core.ProvenanceExpandedBF
import FinnishLaw.Core.ProvenanceExpandedBG
import FinnishLaw.Core.ProvenanceExpandedBH
import FinnishLaw.Core.ProvenanceExpandedBI
import FinnishLaw.Core.ProvenanceExpandedBJ
import FinnishLaw.Core.Time

/-!
# Ministry of Transport & Communications Ledger Expansion (328 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 328 live consolidated statutes):
- Päätös eräiden väliaikaisten tuomiokuntien osien siirtämisestä toisiin tuomiokuntiin (935/1944): `/akn/fi/act/statute-consolidated/1944/935/fin@`
- Päätös työvoiman ilmoittautumiskirjojen tai -todistusten tarkastuksesta helmikuun 1 päivästä 1944 voimaan tulevien ostokorttien jakelun yhteydessä (1073/1943): `/akn/fi/act/statute-consolidated/1943/1073/fin@`
- Päätös valtion käytössä olevien moottoriajoneuvojen käyttämisestä keskitettyyn liikenteeseen suoritettavan korvauksen perusteista (936/1943): `/akn/fi/act/statute-consolidated/1943/936/fin@`
- Päätös rautatiehallituksen puutavaratoimiston tehtävistä eräissä pakollisissa hakkuissa (712/1943): `/akn/fi/act/statute-consolidated/1943/712/fin@`
- Päätös valtion ammattientarkastajain oikeudesta eläkkeeseen (575/1943): `/akn/fi/act/statute-consolidated/1943/575/fin@`
- Päätös ostokorttien yleisestä jakamisesta (690/1942): `/akn/fi/act/statute-consolidated/1942/690/fin@`
- Päätös ostokorttien yleisestä jakamisesta (153/1942): `/akn/fi/act/statute-consolidated/1942/153/fin@`
- Päätös tupakkavalmisteiden hankkimiseen oikeuttavien ostokorttien julistamisesta mitättömiksi sekä uusien sanottujen tarvikkeiden hankkimiseen oikeuttavien ostokorttien jaosta. (926/1942): `/akn/fi/act/statute-consolidated/1942/926/fin@`
-/

namespace FinnishLaw.Ledger.LiikenneJaViestintaministerioLuettelo

open FinnishLaw.Core

private def liikenneJaViestintaministerioLuetteloStatutesPart1 : List StatuteId := [
  Statutes.paatos_valiaikaisten_tuomiokuntien,
  Statutes.paatos_tyovoiman_ilmoittautumiskirjo,
  Statutes.paatos_kaytossa_olevien,
  Statutes.paatos_rautatiehallituksen_puutavara,
  Statutes.paatos_ammattientarkastajain_oikeude,
  Statutes.paatos_ostokorttien_yleisesta,
  Statutes.paatos_ostokorttien_yleisesta_1942,
  Statutes.paatos_tupakkavalmisteiden_hankkimis,
  Statutes.paatos_polttopuun_ylimmista_1942,
  Statutes.paatos_vapaakirjeoikeudesta_postirah,
  Statutes.paatos_autohiilen_pilkkeen,
  Statutes.paatos_kenttapostipaketeista_kannett,
  Statutes.paatos_muutoksista_ammattientarkasta,
  Statutes.paatos_autohiilen_autopilkkeen,
  Statutes.paatos_vuokrantarkastuslautakuntien,
  Statutes.paatos_postisaastopankin_hallituksen,
  Statutes.paatos_liinahamarin_valtionsataman,
  Statutes.paatos_ostokorttien_yleisesta_1941,
  Statutes.paatos_kuusamon_sallan_1941,
  Statutes.paatos_joka_sisaltaa_1941_133,
  Statutes.paatos_tiedoituslaitokselle_myonnety,
  Statutes.paatos_kenttapostipaketeista_kannett_1941,
  Statutes.paatos_kuorma_autojen,
  Statutes.paatos_ostokorttien_yleisesta_1941_152,
  Statutes.paatos_sisaltava_maaraykset,
  Statutes.paatos_liinahamarin_valtionsataman_1940,
  Statutes.paatos_valtioneuvoston_tiedoituskesk,
  Statutes.paatos_takavarikkoon_julistetun_1940,
  Statutes.paatos_takavarikkoon_julistettujen,
  Statutes.paatos_postisiirtoliikkeen_kayttamis,
  Statutes.paatos_vaatetus_jalkinekorttien,
  Statutes.paatos_tuunaansalmen_yhteisen,
  Statutes.paatos_tuomiokuntien_osien,
  Statutes.paatos_suolattujen_naudan,
  Statutes.paatos_naudan_hevosen,
  Statutes.paatos_postisaastopankin_tilien,
  Statutes.paatos_rautatievaunupeitteiden_pakko,
  Statutes.paatos_posti_lennatinpiireista,
  Statutes.paatos_vuotien_ylimmista,
  Statutes.paatos_rakennusten_huoneistojen,
  Statutes.paatos_kuoreen_muikun_1939,
  Statutes.paatos_punkasalmen_yhteisen,
  Statutes.paatos_suomalaisten_alusten,
  Statutes.paatos_ilmailulta_kielletyista,
  Statutes.paatos_nilsian_nimismiespiiriin,
  Statutes.paatos_hyvinkaan_karkkilan_1939,
  Statutes.paatos_omnibusauton_auton,
  Statutes.paatos_toimenpiteista_raputautien_1938,
  Statutes.paatos_kemin_tornion,
  Statutes.paatos_liikennemerkeista,
  Statutes.paatos_tarkemmista_maarayksista_1937_104,
  Statutes.paatos_tsekkoslovakian_kauppa,
  Statutes.paatos_postisaastopankin_talletuskor,
  Statutes.paatos_kunnan_kylateiden,
  Statutes.paatos_karhulan_sunilan,
  Statutes.paatos_muikunpyynnin_rajoittamisesta_1936_236,
  Statutes.paatos_varkauden_asema,
  Statutes.paatos_taipaleen_kanavan,
  Statutes.paatos_kuivaniemen_iin,
  Statutes.paatos_ammattientarkastajain_oikeude_1935,
  Statutes.paatos_kokemaen_huittisten,
  Statutes.paatos_pohjanlahden_laivavaylan,
  Statutes.paatos_postisaastopankin_talletuskor_1934,
  Statutes.paatos_kyronsalmen_rautatie,
  Statutes.paatos_kuntien_tyolaitosten,
  Statutes.paatos_luvan_hankkimisesta,
  Statutes.paatos_postisaastopankin_talletuskor_1933,
  Statutes.paatos_postisaastopankin_talletuskor_1933_196,
  Statutes.paatos_yleisradiollisista_koevastaan,
  Statutes.paatos_piippolan_kestilan,
  Statutes.paatos_saimaan_kanavan,
  Statutes.paatos_konnunsuon_muukon,
  Statutes.paatos_suurbritannian_irlannin,
  Statutes.paatos_alioikeuksien_velvollisuudest,
  Statutes.paatos_kallaveden_yli,
  Statutes.paatos_postisaastopankin_talletuskor_1932,
  Statutes.paatos_postisaastopankin_talletuskor_1932_223,
  Statutes.paatos_aitolahden_kunnan_1932,
  Statutes.paatos_postisaastopankin_talletuskor_1931,
  Statutes.paatos_postisaastopankin_talletuskor_1931_213
]

private def liikenneJaViestintaministerioLuetteloStatutesPart2 : List StatuteId := [
  Statutes.paatos_viipurin_poliisilaitoksen,
  Statutes.paatos_heinjoen_ayrapaan,
  Statutes.paatos_kunnalliskotien_rakentamista,
  Statutes.paatos_postisaastopankin_talletuskor_1930,
  Statutes.paatos_postisaastopankin_talletuskor_1930_329,
  Statutes.paatos_kiuruveden_pielaveden,
  Statutes.paatos_seinajoen_kauppalan,
  Statutes.paatos_pieksaman_kauppalan,
  Statutes.paatos_joka_sisaltaa_1929_268,
  Statutes.paatos_eraille_postitoimistoille,
  Statutes.paatos_eraille_postitoimistoille_1929,
  Statutes.paatos_moottoriajoneuvojen_katsastus_1929,
  Statutes.paatos_kuopion_nilsian,
  Statutes.paatos_hartolan_joutsan,
  Statutes.paatos_yleisen_henkilo,
  Statutes.paatos_yleisen_henkilo_1929,
  Statutes.paatos_postisaastopankin_talletuskor_1929,
  Statutes.paatos_posti_lennatinlaitoksen_1928,
  Statutes.paatos_suurbritannian_irlannin_1928,
  Statutes.paatos_dragsfjardin_kunnan_1928,
  Statutes.paatos_varkauden_kauppalan_1928,
  Statutes.paatos_posti_lennatinlaitoksen_1928_153,
  Statutes.paatos_postisaastopankin_talletuskor_1928,
  Statutes.paatos_paivana_maaliskuuta,
  Statutes.paatos_kahdeksan_tunnin,
  Statutes.paatos_kulkuyhteyden_talviliikennett,
  Statutes.paatos_keiteleen_konneveden,
  Statutes.paatos_postisaastopankin_talletuskor_1927,
  Statutes.paatos_joka_sisaltaa_1927_148,
  Statutes.paatos_postirahanvapaudesta_laivahoy,
  Statutes.paatos_postirahanvapaudesta_maahoyry,
  Statutes.paatos_omnibusautomobiilien_konealus,
  Statutes.paatos_muikunpyynnin_rajoittamisesta_1926,
  Statutes.paatos_joka_sisaltaa_1926_159,
  Statutes.paatos_postisaastopankin_talletuskor_1926,
  Statutes.paatos_joka_sisaltaa_1926_160,
  Statutes.paatos_tiensuun_yksinaistalon,
  Statutes.paatos_merenkulkuhallituksen_merenku,
  Statutes.paatos_kaupunkikuntien_finanssitilas,
  Statutes.paatos_toiden_sunnuntai,
  Statutes.paatos_tie_vesirakennuspiireista,
  Statutes.paatos_suurbritannian_irlannin_1925,
  Statutes.paatos_sisaltava_muinaistieteellisen,
  Statutes.paatos_nase_johannisberg,
  Statutes.paatos_siita_mita,
  Statutes.paatos_radiolupien_kestamisajan,
  Statutes.paatos_muikunpyynnin_rajoittamisesta_1924,
  Statutes.paatos_suurbritannian_irlannin_1924,
  Statutes.paatos_postisaastopankintehtavista_s,
  Statutes.paatos_postirahanvapaudesta_tie,
  Statutes.paatos_ryoppaan_sataman,
  Statutes.paatos_rautatiehallituksen_neuvottel,
  Statutes.paatos_toimiluvan_antamisesta,
  Statutes.paatos_postirahanvapaudesta_tilastol,
  Statutes.paatos_laajennetusta_postirahanvapau,
  Statutes.paatos_muinaistieteellisen_toimikunn,
  Statutes.paatos_jolla_petsamon,
  Statutes.paatos_postirahanvapaudesta_kaupunki,
  Statutes.paatos_eraan_sortavalan,
  Statutes.paatos_helsingfors_pant,
  Statutes.paatos_muinaistieteellisen_toimikunn_1921,
  Statutes.paatos_postirahanvapaudesta_tie_1921,
  Statutes.paatos_rajoitetusta_postirahanvapaud,
  Statutes.paatos_lapin_kihlakuntaan,
  Statutes.paatos_postirahanvapaudesta_sosialih,
  Statutes.paatos_jolla_kumotaan_1920_30,
  Statutes.paatos_seinajoen_rautatieaseman,
  Statutes.paatos_vapaakirjeoikeudesta_tielain,
  Statutes.paatos_vapaakirjeoikeudesta_tielain_1920,
  Statutes.paatos_toiden_supistamisesta,
  Statutes.paatos_elintarvelautakuntien_elintar,
  Statutes.paatos_vapaakirjeoikeudesta_postirah_1920,
  Statutes.paatos_satamamaksun_kantamisesta,
  Statutes.paatos_jolla_kumotaan_1919_57_018,
  Statutes.paatos_muinaistieteellisen_toimikunn_1919,
  Statutes.paatos_sisaltava_abo,
  Statutes.paatos_merenkulkuhallituksen_rakennu,
  Statutes.paatos_postirahanvapaudesta_kotiteol,
  Statutes.paatos_valtakuntaan_tuotavaksi,
  Statutes.paatos_joka_koskee_1919_6_006
]

private def liikenneJaViestintaministerioLuetteloStatutesPart3 : List StatuteId := [
  Statutes.paatos_joka_koskee_1919_125_003,
  Statutes.paatos_postirahanvapaudesta_sisaasia,
  Statutes.paatos_postirahanvapauden_myontamise,
  Statutes.paatos_satamassa_hangossa,
  Statutes.paatos_joka_koskee_1918_126_002,
  Statutes.paatos_jolla_suomalaisten,
  Statutes.paatos_joka_koskee_1918_103_008,
  Statutes.paatos_joka_koskee_1918_126_001,
  Statutes.paatos_postiljooniyhdistykselle_myon,
  Statutes.paatos_postiljooniyhdistykselle_myon_1918,
  Statutes.paatos_sisaltava_landtmannabanken,
  Statutes.paatos_joka_koskee_1918_111_004,
  Statutes.paatos_joka_koskee_1918_168_007,
  Statutes.paatos_postirahanvapaudesta_sosialih_1918,
  Statutes.paatos_sisaltava_abo_1918,
  Statutes.paatos_postirahavapaudesta_hedelmavi,
  Statutes.paatos_postirahanvapaudesta_punainen,
  Statutes.paatos_joka_koskee_1918_58_012,
  Statutes.paatos_erinaisten_tarveaineiden,
  Statutes.paatos_vapaakirjeoikeudesta_merenkul,
  Statutes.paatos_maailmanpostiliiton_paaliitto,
  Statutes.paatos_vapaakirjeoikeudesta_lennatin,
  Statutes.paatos_maksuttomasta_sahkosanomaoike,
  Statutes.paatos_levearaiteisen_rautatien,
  Statutes.paatos_merenkulkuhallituksen_sen,
  Statutes.paatos_vapaakirjeoikeudesta_maassa,
  Statutes.paatos_korotettuja_postimaksuja,
  Statutes.paatos_joka_sisaltaa_1918_39_003,
  Statutes.paatos_joka_koskee_1918_27_002,
  Statutes.paatos_postilaitoksessa_suoritettavi,
  Statutes.paatos_valiaikaisesta_merenkulku,
  Statutes.paatos_senaatin_tiedoitus,
  Statutes.senaatin_paatos_jolla_1917_26_004,
  Statutes.senaatin_paatos_rajahintain,
  Statutes.senaatin_paatos_jolla_1917_39_004,
  Statutes.senaatin_paatos_vapaakirjeoikeuden,
  Statutes.senaatin_paatos_joka_1917_121_004,
  Statutes.keisarillisen_senaatin_paatos_1917_6_003,
  Statutes.senaatin_paatos_joka_1917_125_009,
  Statutes.senaatin_paatos_sisaltava_1917_49_004,
  Statutes.senaatin_paatos_lisaysta,
  Statutes.keisarillisen_senaatin_paatos_1917_9_023,
  Statutes.senaatin_paatos_lisayksesta,
  Statutes.senaatin_paatos_poste,
  Statutes.senaatin_paatos_suomesta,
  Statutes.senaatin_paatos_korotettuja,
  Statutes.paatos_laskelan_rautatien,
  Statutes.paatos_alusten_valo,
  Statutes.paatos_i_luokan,
  Statutes.paatos_nahkojen_vuotien,
  Statutes.paatos_liverpoolin_sataman,
  Statutes.m_suuriruhtinaanmaan_postilaitosta,
  Statutes.m_brandon_raitiotielle,
  Statutes.paatos_jolla_vahvistetaan_1915_84_004,
  Statutes.paatos_siita_ajasta_1915,
  Statutes.paatos_joka_koskee_1915_61_001,
  Statutes.paatos_joka_koskee_1915_69_001,
  Statutes.paatos_postirahanvapaudesta_vankeusy,
  Statutes.paatos_sisaisia_keisarikunnan,
  Statutes.paatos_uuden_johtosaannon,
  Statutes.paatos_lisayksen_vahvistamisesta,
  Statutes.paatos_lahden_kaupungin_1914,
  Statutes.paatos_postirahanvapaudesta_telefoon,
  Statutes.paatos_vapaakirjeoikeudesta_ammattie,
  Statutes.m_suuriruhtinaanmaan_postilaitosta_1914,
  Statutes.paatos_postihallituksen_parselinhoit,
  Statutes.paatos_laajennetun_postirahanvapaude,
  Statutes.paatos_uusien_yhtiosaantojen,
  Statutes.paatos_postiosotusmaarain_maksamises,
  Statutes.paatos_joka_sisaltaa_1912,
  Statutes.paatos_siita_ajasta_1912,
  Statutes.paatos_sisaltava_jarjestyssaannon,
  Statutes.paatos_joka_koskee_1912_38_001,
  Statutes.paatos_joka_koskee_1912_29_002,
  Statutes.paatos_privatbanken_i,
  Statutes.paatos_osakeyhtio_hyvinkaa,
  Statutes.paatos_joka_koskee_1912_13_001,
  Statutes.paatos_postirahanvapaudesta_vaivaish,
  Statutes.paatos_oulun_luotsauspiiria,
  Statutes.paatos_kyllialan_kasvatuslaitoksen
]

private def liikenneJaViestintaministerioLuetteloStatutesPart4 : List StatuteId := [
  Statutes.paatos_postirahanvapaudesta_tyrvanno,
  Statutes.paatos_vielakin_yhden,
  Statutes.paatos_armollisen_kaskyn_1910,
  Statutes.paatos_oulun_luotsauspiiria_1910,
  Statutes.paatos_joka_koskee_1910_22_005,
  Statutes.paatos_sisaankirjoitettujen_pakettie,
  Statutes.paatos_vaarakosken_kanavalla,
  Statutes.paatos_muokkaamattomien_vuotien,
  Statutes.paatos_korvauksesta_laivanmittarille,
  Statutes.paatos_hangon_satamahallituksen,
  Statutes.paatos_hangon_satamahallitukselle,
  Statutes.paatos_postirahanvapaudesta_maan_1910,
  Statutes.paatos_merenkuluntarkastajalle_myonn,
  Statutes.paatos_vapaakirjeoikeudesta_maan_1910,
  Statutes.paatos_sisaltava_johtosaannon_1909,
  Statutes.paatos_oulun_luotsauspiiriin,
  Statutes.paatos_ahvenanmaan_luotsauspiirissa,
  Statutes.paatos_suljettujen_vakuutettujen,
  Statutes.paatos_voimassa_olevan,
  Statutes.paatos_joka_koskee_1909,
  Statutes.paatos_joka_koskee_1909_59_001,
  Statutes.paatos_sisaltava_lahempia_1909,
  Statutes.paatos_liivinmaan_arkangelin,
  Statutes.paatos_kanavamaksuja_pienemman,
  Statutes.paatos_liivinmaan_arkangelin_1909,
  Statutes.paatos_luotsiaseman_perustamisesta,
  Statutes.paatos_luotsiaseman_perustamisesta_1909,
  Statutes.paatos_p_na,
  Statutes.paatos_joka_koskee_1908,
  Statutes.paatos_turun_luotsauspiirissa,
  Statutes.paatos_postirahanvapauden_myontamise_1908_51_001,
  Statutes.paatos_luotsiaseman_perustamisesta_1908,
  Statutes.paatos_yhden_vanhemman,
  Statutes.paatos_kahden_luotsiaseman,
  Statutes.paatos_oulun_luotsauspiirissa,
  Statutes.paatos_myonnytysta_hyvinkaan,
  Statutes.paatos_helsingin_luotsauspiiriin,
  Statutes.paatos_porvoon_mikkelin,
  Statutes.paatos_voimassa_olevan_1907,
  Statutes.paatos_loviisan_kaupungin,
  Statutes.paatos_valtionrautateille_p,
  Statutes.paatos_myonnytysta_sahko,
  Statutes.paatos_venajan_kielen_1907,
  Statutes.maarays_venajankielen_taidon_1907,
  Statutes.paatos_postihallituksen_postikonttor,
  Statutes.paatos_kruununvuotien_kruununnimismi,
  Statutes.paatos_luotsiaseman_perustamista,
  Statutes.paatos_wiipurin_luotsauspiiria,
  Statutes.paatos_maksun_kantamisesta,
  Statutes.paatos_joka_koskee_1906_59_003,
  Statutes.paatos_nilsian_pitajassa,
  Statutes.paatos_helsingin_luotsauspiirissa,
  Statutes.m_muun_ohessa,
  Statutes.paatos_kiurujoen_kanavareitin,
  Statutes.paatos_uusien_maan,
  Statutes.paatos_postiosotusten_postietuanti,
  Statutes.paatos_porvoon_luotsiaseman,
  Statutes.paatos_kermajarven_joutsenveden,
  Statutes.paatos_uutta_taksaa,
  Statutes.paatos_siita_etta_1904,
  Statutes.paatos_papin_tahi,
  Statutes.paatos_sisaltava_muutoksen,
  Statutes.paatos_merivahingonkatsastusmiesten,
  Statutes.paatos_sisaltava_jarjestyssaannon_1904,
  Statutes.paatos_neljan_luotsipaikan,
  Statutes.paatos_santarmiosastoon_kuuluvain,
  Statutes.paatos_liikenneohjesaantoa_taksaa,
  Statutes.paatos_saastopankintarkastajan_apula,
  Statutes.paatos_joka_koskee_1904,
  Statutes.paatos_johtosaantoa_rautatiehallituk,
  Statutes.paatos_muutosta_niiden,
  Statutes.paatos_sisaltava_jarjestyssaannon_1903,
  Statutes.paatos_sisaltava_jarjestyssaannon_1903_30_037,
  Statutes.paatos_hameenlinnan_maaseurakunnan,
  Statutes.paatos_kontiolahden_pitajan,
  Statutes.paatos_valtionrautateille_p_1903,
  Statutes.paatos_sisaltava_jarjestyssaannon_1903_30_015,
  Statutes.paatos_siita_ajasta_1903,
  Statutes.paatos_kruununvoutien_kruununnimismi,
  Statutes.paatos_hangon_kaupunkiin
]

private def liikenneJaViestintaministerioLuetteloStatutesPart5 : List StatuteId := [
  Statutes.paatos_luotsipaikan_perustamisesta,
  Statutes.paatos_vaivaishoitohallitukselle_myo,
  Statutes.paatos_sisaltava_jarjestyssaannon_1903_31_007,
  Statutes.paatos_lapin_raahen,
  Statutes.paatos_keisarilliseen_senaattiin_1902,
  Statutes.paatos_postiosotusten_vaihtoa,
  Statutes.paatos_kaivannon_kanavan,
  Statutes.vastuusta_vahingonkorvauksesta_vaara
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (328 statutes). -/
def liikenneJaViestintaministerioLuetteloStatutes : List StatuteId :=
  liikenneJaViestintaministerioLuetteloStatutesPart1 ++ liikenneJaViestintaministerioLuetteloStatutesPart2 ++ liikenneJaViestintaministerioLuetteloStatutesPart3 ++ liikenneJaViestintaministerioLuetteloStatutesPart4 ++ liikenneJaViestintaministerioLuetteloStatutesPart5

private theorem liikenneJaViestintaministerioLuetteloStatutes_length : liikenneJaViestintaministerioLuetteloStatutes.length = 328 := by
  simp only [liikenneJaViestintaministerioLuetteloStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship LVM instruments:
    - HNS Maritime Hazardous Substances Liability Decree (1132/2026): 29.11.2027
    - State Motor Vehicles Centralised Transport Decision (936/1943): Finlex anchor 1.1.1943
    - Railway Board Timber Office Compulsory Logging Decision (712/1943): Finlex anchor 1.1.1943 -/
inductive LVMLuetteloInstrument where
  | hnsMaritimeLiability2026
  | stateMotorTransport1943
  | railwayTimberOffice1943
  deriving DecidableEq, Repr

def lvmLuetteloStatute : LVMLuetteloInstrument → StatuteId
  | .hnsMaritimeLiability2026 => Statutes.vastuusta_vahingonkorvauksesta_vaara
  | .stateMotorTransport1943 => Statutes.paatos_kaytossa_olevien
  | .railwayTimberOffice1943 => Statutes.paatos_rautatiehallituksen_puutavara

def lvmLuetteloEntryDate : LVMLuetteloInstrument → Date
  | .hnsMaritimeLiability2026 => { year := 2027, month := 11, day := 29 }
  | .stateMotorTransport1943 => { year := 1943, month := 1, day := 1 }
  | .railwayTimberOffice1943 => { year := 1943, month := 1, day := 1 }

def isLVMLuetteloInForceOn (inst : LVMLuetteloInstrument) (d : Date) : Bool :=
  decide (lvmLuetteloEntryDate inst ≤ d)

theorem lvm_luettelo_rules_and_registry :
    liikenneJaViestintaministerioLuetteloStatutes.length = 328 ∧
    (lvmLuetteloStatute .hnsMaritimeLiability2026).sdkNumber = "1132" ∧
    isLVMLuetteloInForceOn .hnsMaritimeLiability2026 { year := 2027, month := 11, day := 29 } = true ∧
    isLVMLuetteloInForceOn .hnsMaritimeLiability2026 { year := 2027, month := 11, day := 28 } = false := by
  exact ⟨liikenneJaViestintaministerioLuetteloStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Ledger.LiikenneJaViestintaministerioLuettelo
