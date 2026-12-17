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
# Ministry of Education & Culture Historical Compendium Expansion (410 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 410 live consolidated statutes):
- Asetus Tammisaaren metsäkoulun perustamisesta (277/1946): `/akn/fi/act/statute-consolidated/1946/277/fin@`
- Asetus valtion poliisikoulusta (1273/1945): `/akn/fi/act/statute-consolidated/1945/1273/fin@19570037`
- Asetus evankelisluterilaisten seurakuntien pappien ja kanttori-urkurien palkkauksesta 29 päivänä joulukuuta 1944 annetun lain täytäntöönpanosta (98/1945): `/akn/fi/act/statute-consolidated/1945/98/fin@19590258`
- Asetus evankelisluterilaisten seurakuntien virkataloista 29 päivänä joulukuuta 1944 annetun lain täytäntöönpanosta (99/1945): `/akn/fi/act/statute-consolidated/1945/99/fin@19590257`
- Asetus eräiden Helsingin yliopiston professorinvirkojen siirtämisestä toiseen tiedekuntaan (384/1945): `/akn/fi/act/statute-consolidated/1945/384/fin@19460830`
- Asetus sihteerin viran perustamisesta Jyväskylän kasvatusopilliseen korkeakouluun (94/1945): `/akn/fi/act/statute-consolidated/1945/94/fin@`
- Asetus eräitä Helsingin yliopiston opettajan virkoja täytettäessä väliaikaisesti noudatettavasta menettelystä (1280/1945): `/akn/fi/act/statute-consolidated/1945/1280/fin@`
- Asetus Turun akatemiassa suoritettujen valtiotieteellisten tutkintojen tuottamasta kelpoisuudesta (1276/1945): `/akn/fi/act/statute-consolidated/1945/1276/fin@`
-/

namespace FinnishLaw.Compendium.OpetusJaKulttuuriministerioKooste

open FinnishLaw.Core

private def opetusJaKulttuuriministerioKoosteStatutesPart1 : List StatuteId := [
  Statutes.tammisaaren_metsakoulun_perustamises,
  Statutes.poliisikoulusta,
  Statutes.evankelisluterilaisten_seurakuntien_1945,
  Statutes.evankelisluterilaisten_seurakuntien_1945_99,
  Statutes.helsingin_yliopiston_professorinvirk,
  Statutes.sihteerin_viran_perustamisesta,
  Statutes.helsingin_yliopiston_opettajan_1945,
  Statutes.turun_akatemiassa_suoritettujen,
  Statutes.poliisikoulun_johtajan_koulutuskonst,
  Statutes.tampereen_toisen_lyseon,
  Statutes.professorinvirkojen_perustamisesta_h,
  Statutes.kansakouluntarkastajan_virkojen_peru,
  Statutes.vaasan_alakansakouluseminaarin_lakka,
  Statutes.suistamon_alakansakouluseminaarin_la,
  Statutes.kirkon_keskusrahastosta_lain,
  Statutes.ammattiopintojen_avustuslain_toimeen,
  Statutes.vuonna_pidettavan_yleisen,
  Statutes.kelpoisuusvaatimuksista_oppikoulujen,
  Statutes.helsingin_yliopiston_opettajan_1944,
  Statutes.kansakoulunopettajien_virkojen_lakka,
  Statutes.tilapaisesta_poikkeuksesta_jyvaskyla,
  Statutes.kauppa_teollisuusministerion_ammatti,
  Statutes.jyvaskylan_kuuromykkainkoulun_kasity,
  Statutes.valiaikaisten_valtuuksien_antamisest,
  Statutes.tyovaenopistojen_valtionavustuksen_m,
  Statutes.kansanopistojen_valtionavustuksen_ma,
  Statutes.oppikoulujen_siirtamisesta_uusiin,
  Statutes.kansakoulun_urheiluloman_peruuttamis,
  Statutes.oppikoulujen_opettajanvirkojen_ainey,
  Statutes.kirkollisten_alkukoulujen_opettajien_1943,
  Statutes.kannaksen_ammattikoulukodin_sen,
  Statutes.kelpoisuusvaatimuksista_oppikoulujen_1943,
  Statutes.turun_laaninsairaalan_kayttamisesta,
  Statutes.syyslukukauden_alussa_ylakansakoulus,
  Statutes.sisaltava_valiaikaisia_saannoksia,
  Statutes.asepalveluksessa_olevien_oppikoulun,
  Statutes.valiaikaisten_valtuuksien_antamisest_1943,
  Statutes.tyovaenopistojen_valtionavustusten_m,
  Statutes.kansanopistojen_valtionavun_maksatta,
  Statutes.tuberkuloosiopin_professorinviran_pe,
  Statutes.sortavalan_tyttokoulun_muodostamises,
  Statutes.oppikoulujen_perustamisesta_1943,
  Statutes.oppikoulujen_perustamisesta_1943_88,
  Statutes.toimenpiteista_yla_alakansakoulusemi,
  Statutes.helsingin_yliopiston_anatomian,
  Statutes.sisaasiainministerion_vaestonsuojelu_1942,
  Statutes.helsingin_yliopiston_voimistelulaito_1942,
  Statutes.jyvaskylan_kasvatusopillisen_korkeak_1942,
  Statutes.opetusministerion_oikeuttamisesta_my,
  Statutes.opetusministerion_oikeuttamisesta_ma,
  Statutes.lehtorinvirkojen_perustamisesta_tamp,
  Statutes.kansakoulujen_tyoajan_tyon,
  Statutes.maalaiskuntain_kansakoulunopettajill,
  Statutes.valiaikaisten_valtuuksien_antamisest_1942,
  Statutes.geologian_mineralogian_apulaisenvira,
  Statutes.tyovaenopiston_valtionavustuksen_mak,
  Statutes.kansanopistojen_valtionavustuksen_ma_1942,
  Statutes.kansakoulunopettajanvirkojen_tayttam,
  Statutes.teknillisesta_korkeakoulusta_1941,
  Statutes.sisaltava_kreikkalaiskatolisen_kirkk,
  Statutes.kreikkalaiskatolisista_siirtoseuraku,
  Statutes.oppikoulujen_lukusuunnitelmista,
  Statutes.valiaikaisista_lisapalkkioista_evank,
  Statutes.teknillisen_korkeakoulun_lukuvuoden,
  Statutes.helsingin_yliopiston_lukuvuoden,
  Statutes.helsingin_yliopiston_kanslerin_1941,
  Statutes.maalaiskuntain_kansakoulunopettajill_1941,
  Statutes.kansakoulunopettajain_valmistuslaito,
  Statutes.maalaiskuntain_kansakoulunopettajill_1941_38,
  Statutes.kansanopistojen_valtionavustuksen_ma_1941,
  Statutes.viipurin_teollisuuskoulun_lakkauttam,
  Statutes.peruspalkkaisten_virkojen_toimien,
  Statutes.kengityskouluista,
  Statutes.sosialististen_neuvostotasavaltain_l_1940,
  Statutes.ruotsinkielisen_julkisoikeuden_profe,
  Statutes.eraille_kaupunkikunnan_kansakoulunop,
  Statutes.toimenpiteista_kansakoulunopettajain,
  Statutes.kansakoulunopettajien_asettamisesta,
  Statutes.tyovaenopistojen_valtionavustuksen_m_1940,
  Statutes.kansanopistojen_valtionavustuksen_ma_1940
]

private def opetusJaKulttuuriministerioKoosteStatutesPart2 : List StatuteId := [
  Statutes.oppikoulujen_niihin_kuuluvien,
  Statutes.kannaksen_ammattikoulukodin_siihen,
  Statutes.maalaiskuntien_kansakoulunopettajill,
  Statutes.oppikoulujen_alimman_luokan,
  Statutes.talonmies_lammittajan_toimen_1940,
  Statutes.valiaikaisten_valtuuksien_antamisest_1940,
  Statutes.kuopion_kuuromykkainkoulun_yhden,
  Statutes.kansakoulunopettajien_sijoittamisest,
  Statutes.nuoremman_kirjastoapulaisen_virkojen,
  Statutes.kahden_kansakouluntarkastajan_viran,
  Statutes.tyovaenopistojen_valtionavustuksen_m_1940_151,
  Statutes.kansanopistojen_valtionavustuksen_ma_1940_149,
  Statutes.lounais_savialueen_maamieskoulun,
  Statutes.kasvitieteen_kolmannen_varsinaisen,
  Statutes.uusien_virkojen_toimien_1939,
  Statutes.luokkaisen_tyttolyseon_perustamisest,
  Statutes.maalaiskunnille_vuosina_kansakoulura,
  Statutes.muutoksista_evankelis_luterilaiselle_1939,
  Statutes.maalaiskuntien_kansakoulunopettajill_1939,
  Statutes.lappeenrannan_yhteislyseon_muodostam,
  Statutes.kolmen_apulaislehtorin_toimen,
  Statutes.helsingin_yliopiston_tutkimusassiste,
  Statutes.vapaaehtoisten_apulaislaakarien_aset,
  Statutes.helsingin_yliopiston_fysiikan_1938,
  Statutes.puhelinkeskuksen_hoitajan_toimen_1938,
  Statutes.tyovaenopistoista,
  Statutes.turun_ruotsalaisen_klassillisen,
  Statutes.geneve_issa_paivana,
  Statutes.helsingin_yliopiston_filosofisen,
  Statutes.helsingin_yliopiston_filosofisen_1938,
  Statutes.suometsatieteen_kiintean_ylimaaraise,
  Statutes.ruotsinkielisen_elaintieteen_profess,
  Statutes.helsingin_yliopiston_laaketieteellis_1938,
  Statutes.helsingin_yliopiston_teologisen_1938,
  Statutes.helsingin_yliopiston_lainopillisen_1938,
  Statutes.maalaiskuntien_kansakoulunopettajill_1938,
  Statutes.jyvaskylan_kuuromykkainkoulun_kasity_1938,
  Statutes.kotitalouden_opettajan_viran,
  Statutes.siviilioikeuden_professorinviran_per,
  Statutes.rovaniemen_keskikoulun_muodostamises,
  Statutes.nurmeksen_keskikoulun_muodostamisest,
  Statutes.maaperaopin_lehtorin_viran,
  Statutes.toimien_perustamisesta_helsingin,
  Statutes.maamies_pienviljelijakouluista,
  Statutes.kassanhoitajan_kolmen_laboratoriomes,
  Statutes.kemian_kolmannen_varsinaisen,
  Statutes.ita_hameen_tietopuolisen,
  Statutes.valtioneuvoston_oikeuttamisesta_luov_1937,
  Statutes.toisen_konerakennusopin_toisen,
  Statutes.assistentintoimen_perustamisesta_hel,
  Statutes.mikrobiologian_ylimaaraisen_professo,
  Statutes.palveluskuntaan_kuuluvien_toimien,
  Statutes.apulaisvahtimestarintoimen_perustami,
  Statutes.virkojen_perustamisesta_jyvaskylan_1937,
  Statutes.assistentintoimen_perustamisesta_hel_1937,
  Statutes.helsingin_toisen_ruotsalaisen,
  Statutes.assistentintoimen_perustamisesta_hel_1937_47,
  Statutes.hameenlinnan_alakansakouluseminaarin,
  Statutes.vuoritekniikan_professorinviran_peru,
  Statutes.uuden_preparaattorintoimen_perustami,
  Statutes.salon_yhteiskoulun_ottamisesta,
  Statutes.metsakoulun_perustamisesta_kuruun,
  Statutes.kirjastonhoitajanviran_amanuenssinvi,
  Statutes.assistentintoimien_perustamisesta_he,
  Statutes.assistentintoimen_perustamisesta_hel_1936,
  Statutes.kolmen_apulaisenviran_perustamisesta,
  Statutes.virkojen_toimien_perustamisesta_1936,
  Statutes.assistentintoimen_perustamisesta_hel_1936_70,
  Statutes.assistentintoimen_perustamisesta_hel_1936_69,
  Statutes.uuden_suomenkielisen_tyttokoulun,
  Statutes.porvoon_kuuromykkainkoulun_yhden,
  Statutes.valokuvaajantoimen_perustamisesta_he,
  Statutes.opetusministerion_yhden_notarin,
  Statutes.muuruveden_maamieskoulun_kotitalousk,
  Statutes.helsingin_yliopiston_maatalous_1935,
  Statutes.virkojen_perustamisesta_jyvaskylan_1935,
  Statutes.yksityismetsatalouden_apulaisen_vira,
  Statutes.uuden_assistentinviran_perustamisest,
  Statutes.turun_kuuromykkainkoulun_apuopettaja,
  Statutes.talonmies_lammittajantoimen_perustam
]

private def opetusJaKulttuuriministerioKoosteStatutesPart3 : List StatuteId := [
  Statutes.sisaltava_jyvaskylan_kasvatusopillis,
  Statutes.helsingin_suomalaisen_tyttolyseon,
  Statutes.jyvaskylan_seminaarin_lakkauttamises,
  Statutes.helsingin_yliopiston_lainopilliseen_1934,
  Statutes.alemman_palkkausluokan_kaytannollise,
  Statutes.helsingin_yliopiston_fysiologian,
  Statutes.ruotsalaisen_normaalislyseon_kielen,
  Statutes.yhden_apulaisopettajan_yhden,
  Statutes.naisten_kasityonohjaajanviran_perust,
  Statutes.oppikouluissa_suoritettavasta_lukuka,
  Statutes.jolla_muutetaan_annettu,
  Statutes.erinaisista_muutoksista_evankelis,
  Statutes.oulun_ruotsalaisen_keskikoulun,
  Statutes.tarvaalan_kotitalouskoulun_lakkautta,
  Statutes.lepaan_puutarhaopistosta,
  Statutes.patevyysehdoista_oppikoulujen_voimis,
  Statutes.eraille_maalaisseurakunnille_viini,
  Statutes.viipurin_ruotsalaisen_lyseon,
  Statutes.yhden_assistentinviran_perustamisest,
  Statutes.merenkulkuopistojen_korkeakoulukurss,
  Statutes.kreikkalaiskatolisen_kirkkokunnan_ja_1932,
  Statutes.opettajanviran_perustamisesta_porvoo,
  Statutes.pohjois_pohjanmaan_maamieskoulun,
  Statutes.kouluhallituksen_kansanopistojen_vap,
  Statutes.kaytannollisen_opettajavalmistuksen,
  Statutes.yhden_apulaisopettajan_kahden,
  Statutes.maalaiskunnille_vuosina_myonnettavis,
  Statutes.hangon_suomalaisen_yhteiskoulun,
  Statutes.vartsilan_yksityisen_yhteiskoulun,
  Statutes.riihimaen_yksityisen_yhteiskoulun,
  Statutes.biokemian_professorinviran_perustami,
  Statutes.oulun_tyttokoulun_muodostamisesta,
  Statutes.uusien_toimien_perustamisesta_1931,
  Statutes.jatko_opetuksen_keskeyttamisesta,
  Statutes.kadettikoulusta,
  Statutes.kiinteista_kotiteollisuuskouluista,
  Statutes.reserviupseerikoulusta,
  Statutes.jolla_kumotaan_paivana,
  Statutes.pohjois_savon_tietopuolisen,
  Statutes.kiertavista_kotiteollisuuskouluista,
  Statutes.valamon_konevitsan_petsamon,
  Statutes.erinaisista_muutoksista_evankelis_1930,
  Statutes.joka_koskee_helsingin,
  Statutes.teknillisen_korkeakoulun_opettajainv,
  Statutes.opettajattarenviran_perustamisesta_p,
  Statutes.kuopion_lyseon_venajan,
  Statutes.uuden_assistentinviran_perustamisest_1930,
  Statutes.porvoon_suomalaisen_keskikoulun,
  Statutes.metsateknologian_professorinviran_pe,
  Statutes.viipurin_suomalaisen_lyseon,
  Statutes.historian_professorinviran_perustami,
  Statutes.uudenkaupungin_yhteislyseon_ottamise,
  Statutes.uusmuotoisen_ruotsinkielisen_poikaly,
  Statutes.kakisalmen_keskikoulun_muodostamises,
  Statutes.seinajoen_yhteiskoulun_ottamisesta,
  Statutes.kanslia_apulaisen_viran,
  Statutes.helsingin_yliopiston_metsanhoitajan,
  Statutes.maitotalousopistosta,
  Statutes.kotitalousopistoista,
  Statutes.emantakouluista,
  Statutes.kotitalouskouluista_1929,
  Statutes.talouskouluista,
  Statutes.naispuolisen_tarkastajantoimen_asett,
  Statutes.kiertavista_kotitalouskouluista,
  Statutes.suomenkielisen_tyttokoulun_perustami,
  Statutes.kotkan_yhteislyseon_muodostamisesta,
  Statutes.yhden_lammittajan_yhden,
  Statutes.itamerensuomalaisten_kielten_ylimaar,
  Statutes.uusmuotoisen_suomenkielisen_yhteisly,
  Statutes.apuopettajattarenviran_perustamisest,
  Statutes.uusien_assistentinvirkojen_perustami,
  Statutes.omistaman_tontin_luovuttamisesta,
  Statutes.opettajattarenviran_perustamisesta_p_1929,
  Statutes.uuden_englannin_kielen,
  Statutes.helsingin_suomalaisen_lyseon,
  Statutes.haminan_suomalaisen_yhteiskoulun,
  Statutes.kuopiossa_sijaitsevan_karjatalousopi,
  Statutes.helsingin_ruotsalaisen_tyttolyseon,
  Statutes.kouvolan_yhteiskoulun_ottamisesta,
  Statutes.helsingin_yliopiston_puutarhurin
]

private def opetusJaKulttuuriministerioKoosteStatutesPart4 : List StatuteId := [
  Statutes.kanslia_apulaisen_viran_1929,
  Statutes.kotitalousopettajaopistosta,
  Statutes.turun_kuuromykkainkoulun_yhteyteen,
  Statutes.uusmuotoisista_oppikouluista_paivana,
  Statutes.oikeuden_myontamisesta_turun,
  Statutes.helsingin_koelyseon_jyvaskylan,
  Statutes.yhden_mekaanikon_neljan,
  Statutes.puhetekniikan_suomenkielisen_kaunolu,
  Statutes.uusien_virkojen_toimien_1928,
  Statutes.lappeenrannan_suomalaisen_yhteiskoul,
  Statutes.oppikoulujen_uskonnon_lehtorinvirkai,
  Statutes.suomenkielisen_uusmuotoisen_poikalys,
  Statutes.kuopion_tyttokoulun_muodostamisesta,
  Statutes.uusien_opettajanvirkain_perustamises,
  Statutes.tornion_keskikoulun_muodostamisesta,
  Statutes.rauman_yhteislyseon_ottamisesta,
  Statutes.maanviljelyskouluista,
  Statutes.yhden_vaihtuvan_varsinaisen,
  Statutes.karjatalousopistoista,
  Statutes.suomalaisen_lakikielen_apulaisenvira,
  Statutes.helsingin_yliopiston_voimistelulaito_1927,
  Statutes.suistamon_alakansakouluseminaarin_op,
  Statutes.normaalilyseoiden_venajankielen_nuor,
  Statutes.iisalmen_keskikoulun_muodostamisesta,
  Statutes.elakkeelle_siirtyneiden_kansakouluno,
  Statutes.elakkeelle_siirtyneiden_kansakouluno_1926,
  Statutes.yhden_vaihtuvan_varsinaisen_1926,
  Statutes.kahden_preparaattorintoimen_perustam,
  Statutes.turun_teollisuuskoulun_matemaattiste,
  Statutes.helsingin_tyttolyseoiden_yhteydessa,
  Statutes.uusien_virkojen_toimien_1926,
  Statutes.mikkelin_suomalaisen_tyttokoulun,
  Statutes.suomenkielisen_tyttokoulun_perustami_1926,
  Statutes.turun_teollisuuskoulun_ruotsinkielis,
  Statutes.suomenkielisen_tyttokoulun_perustami_1926_142,
  Statutes.loviisan_merenkulkukoulun_lakkauttam,
  Statutes.tammisaaren_metsakoulun_lakkauttamis,
  Statutes.helsingin_yliopiston_maatalous_1925,
  Statutes.oppikouluissa_suoritettavasta_lukuka_1925,
  Statutes.kreikkalais_katolisen_kirkkokunnan,
  Statutes.helsingin_yliopiston_hallinto,
  Statutes.erinaisista_muutoksista_evankelis_1925,
  Statutes.helsingin_yliopiston_hygienisen,
  Statutes.neljan_vaihtuvan_varsinaisen,
  Statutes.helsingin_yliopiston_konsistorinnota,
  Statutes.klassillisen_filologian_apulaisenvir,
  Statutes.viipurin_suomalaisen_tyttokoulun,
  Statutes.hangon_ruotsalaisen_keskikoulun,
  Statutes.turun_suomalaisen_tyttokoulun,
  Statutes.kotkan_suomalaisen_yhteiskoulun,
  Statutes.kuuden_uuden_piiritarkastajan,
  Statutes.kemin_suomalaisen_yhteiskoulun,
  Statutes.unkarinkielen_lehtorinviran_perustam,
  Statutes.opetustoimen_ahvenanmaan_maakunnassa,
  Statutes.neljan_vaihtuvan_varsinaisen_1924,
  Statutes.viiden_vaihtuvan_varsinaisen,
  Statutes.helsingin_yliopiston_venajan,
  Statutes.porvoon_kristiinankaupungin_rovaniem,
  Statutes.oppikoulujen_kansakouluseminaarien_o,
  Statutes.assistentin_vahtimestarin_viran,
  Statutes.teknillisen_korkeakoulun_rautatielii,
  Statutes.kouluhallituksen_viroista_toimista,
  Statutes.oulun_merenkulkukoulun_johtajanviran,
  Statutes.helsingin_yliopiston_jarjestysmuodon,
  Statutes.sisaltava_lisasaannoksia_ruotsin,
  Statutes.yksityisten_maanviljelyslyseoiden_mu,
  Statutes.joka_koskee_tyttolyseon,
  Statutes.bakteriologian_assistentinviran_peru,
  Statutes.lahden_kaupungin_vapauttamisesta,
  Statutes.kakisalmen_yhteiskoulun_viiden,
  Statutes.toisen_suomalaisen_tyttokoulun,
  Statutes.vironkielen_lehtorinviran_perustamis,
  Statutes.uusien_virkain_perustamisesta,
  Statutes.evankelis_luterilaisten_seurakuntain,
  Statutes.evankelis_luterilaisten_seurakuntain_1922,
  Statutes.evankelis_luterilaisten_seurakuntain_1922_226,
  Statutes.kotitalousopettajaopiston_menosaanno,
  Statutes.teknillisen_korkeakoulun_aineenkoetu,
  Statutes.kauppaoikeuden_agraaripolitiikan_pro,
  Statutes.evankelis_luterilaisten_seurakuntain_1922_227
]

private def opetusJaKulttuuriministerioKoosteStatutesPart5 : List StatuteId := [
  Statutes.jolla_teknillisen_korkeakoulun,
  Statutes.amanuenssintoimen_perustamisesta_hel,
  Statutes.uusien_opettajanvirkain_perustamises_1922,
  Statutes.metsapolitiikan_professorinviran_per,
  Statutes.maanviljelyslyseoista_muista_niihin,
  Statutes.helsingin_yliopiston_erinaisten,
  Statutes.jolla_julistuksessa_farmaseuttisesta,
  Statutes.maanviljelystekniikan_asistentinvira,
  Statutes.pohjoismaiden_arkeologian_suomalais,
  Statutes.evankelis_luterilaisten_kreikkalais,
  Statutes.meijeriopin_asistentinviran_perustam,
  Statutes.uusien_opettajainvirkain_perustamise,
  Statutes.kirkollis_opetusministerion_toisen,
  Statutes.sisaltava_muutoksen_normaalilyseoist,
  Statutes.lyseon_perustamisesta_lahden,
  Statutes.jolla_kumotaan_paivana_1920,
  Statutes.ruotsinkielisen_osaston_perustamises,
  Statutes.uusien_virkojen_perustamisesta_1920,
  Statutes.oppikoulujen_lukukausikausimaksusta,
  Statutes.erinaisista_muutoksista_evankelis_1920,
  Statutes.sisaltava_muutettuja_saannoksia,
  Statutes.sisaoppilaspaikoista_erinaisissa_kan,
  Statutes.elakeoikeudesta_kirkkoherroille_utsj,
  Statutes.oulun_yksityisen_suomalaisen,
  Statutes.taidehistorian_professorinviran_peru,
  Statutes.sisaltava_keskuskirjaston_palkkaussa,
  Statutes.tyttokouluihin_otettavien_oppilaiden,
  Statutes.maanviljelyskouluista_1919,
  Statutes.uusien_virkojen_perustamisesta_1919,
  Statutes.niita_yleisia_perusteita,
  Statutes.niita_yleisia_perusteita_1919,
  Statutes.kouluhallituksen_oikeuttamisesta_kut,
  Statutes.sisaltava_lisayksen_oppikoulujen,
  Statutes.sita_maaraa_minka,
  Statutes.elakeoikeudesta_kirkkoherroille_utsj_1919,
  Statutes.toisen_kasvatusopillisen_voimistelun,
  Statutes.uusien_opettajavirkojen_perustamises,
  Statutes.kirurgian_ylimaaraisen_professorinvi,
  Statutes.uuden_ruotsinkielisen_tyttokoulun,
  Statutes.ensimmaisen_apukamreerinviran_perust,
  Statutes.helsingin_yliopiston_professorien,
  Statutes.sisaltava_helsingin_yliopiston,
  Statutes.teknillisen_korkeakoulun_professorei,
  Statutes.helsingin_ruotsalaisen_tyttokoulun,
  Statutes.yksityiskoulujen_ottamisesta_huostaa,
  Statutes.tyttolyseoiden_tyttokoulujen_opettaj,
  Statutes.kreikkalais_katolisesta_kirkkokunnas,
  Statutes.kreikkalais_katolisesta_kirkkokunnas_1918,
  Statutes.kouluhallitukselle_myonnetysta_oikeu,
  Statutes.oppikoulujen_seminaarien_opettajien,
  Statutes.kelpoisuudesta_oppikoulujen_piirustu,
  Statutes.maalaiskansakoulujen_piiritarkastaja,
  Statutes.mooseksenuskolaisten_oikeudesta_muod,
  Statutes.joka_koskee_kirjoitusharjoitusten,
  Statutes.kokkolan_yksityisen_suomalaisen,
  Statutes.sisaltava_valiaikaisia_maarayksia_1918,
  Statutes.erinaisista_muutoksista_evankelis_1918,
  Statutes.kahden_assistentinviran_perustamises,
  Statutes.uusien_virkojen_perustamisesta_1918,
  Statutes.kansakoulunopettaja_seminaarien_opet,
  Statutes.uusien_palvelusmiehentoimien_perusta,
  Statutes.salmin_yksityisen_yhteiskoulun,
  Statutes.tampereen_yksityisen_tyttokoulun,
  Statutes.aleksanterin_yliopiston_yleisen,
  Statutes.venajan_kielen_asemasta,
  Statutes.oppikoulujen_lukukausimaksun_maarast,
  Statutes.oppikoulujen_seminaarien_opettajain,
  Statutes.aleksanterin_yliopiston_palvelusmies,
  Statutes.sisatautien_hoidon_ylimaaraisen,
  Statutes.koulutoimen_ylihallitukseen_perustet,
  Statutes.vahtimestarintoimen_perustamisesta_a,
  Statutes.uuden_intendentinviran_perustamisest,
  Statutes.valtionoppikoulujen_opettajien_viran,
  Statutes.armollinen_ylioppilastutkinnosta_vuo,
  Statutes.muutetuista_keisarillisen_aleksander,
  Statutes.vahtimestarintoimen_perustamisesta_k,
  Statutes.jolla_evankelis_luterilaisten,
  Statutes.keisarillisen_aleksanterin_yliopisto,
  Statutes.keisarillisen_aleksanterin_yliopisto_1916,
  Statutes.tyttokoulujen_uudestaanjarjestamises
]

private def opetusJaKulttuuriministerioKoosteStatutesPart6 : List StatuteId := [
  Statutes.apurahoista_opintomatkoja_varten,
  Statutes.lisayksesta_taksaan_vahvistettu,
  Statutes.lisayksesta_keisarillisen_aleksanter,
  Statutes.oikeuden_myontamisesta_lisapalkkioon,
  Statutes.kotimaisen_yleisen_kirjallisuushisto,
  Statutes.s_niille_maararahoille,
  Statutes.suomenmaan_aistivialliskoulujen_opet,
  Statutes.iisalmen_yksityisen_suomalaisen,
  Statutes.suomalaisen_filologian_apulaisenvira,
  Statutes.kuuden_uuden_piiritarkastajan_1913
]

private def opetusJaKulttuuriministerioKoosteStatutesBlock1 : List StatuteId :=
  opetusJaKulttuuriministerioKoosteStatutesPart1 ++ opetusJaKulttuuriministerioKoosteStatutesPart2 ++ opetusJaKulttuuriministerioKoosteStatutesPart3 ++ opetusJaKulttuuriministerioKoosteStatutesPart4 ++ opetusJaKulttuuriministerioKoosteStatutesPart5

private theorem opetusJaKulttuuriministerioKoosteStatutesBlock1_length : opetusJaKulttuuriministerioKoosteStatutesBlock1.length = 400 := by
  simp only [opetusJaKulttuuriministerioKoosteStatutesBlock1, List.length_append]
  rfl

private def opetusJaKulttuuriministerioKoosteStatutesBlock2 : List StatuteId :=
  opetusJaKulttuuriministerioKoosteStatutesPart6

private theorem opetusJaKulttuuriministerioKoosteStatutesBlock2_length : opetusJaKulttuuriministerioKoosteStatutesBlock2.length = 10 := by
  rfl

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (410 statutes). -/
def opetusJaKulttuuriministerioKoosteStatutes : List StatuteId :=
  opetusJaKulttuuriministerioKoosteStatutesBlock1 ++ opetusJaKulttuuriministerioKoosteStatutesBlock2

private theorem opetusJaKulttuuriministerioKoosteStatutes_length : opetusJaKulttuuriministerioKoosteStatutes.length = 410 := by
  simp only [opetusJaKulttuuriministerioKoosteStatutes, List.length_append, opetusJaKulttuuriministerioKoosteStatutesBlock1_length, opetusJaKulttuuriministerioKoosteStatutesBlock2_length]

/-- Verbatim Finlex entry-into-force & anchor dates for flagship OKM instruments:
    - Church Central Fund Enforcement Decree (982/1944): consolidated eff. 1.1.2004
    - Folk High Schools State Aid Act (1041/1944): Finlex anchor 1.1.1944
    - Workers' Institutes State Aid Act (1042/1944): Finlex anchor 1.1.1944 -/
inductive OKMKoosteInstrument where
  | churchCentralFund1944
  | folkHighSchoolsAid1944
  | workersInstitutesAid1944
  deriving DecidableEq, Repr

def okmKoosteStatute : OKMKoosteInstrument → StatuteId
  | .churchCentralFund1944 => Statutes.kirkon_keskusrahastosta_lain
  | .folkHighSchoolsAid1944 => Statutes.kansanopistojen_valtionavustuksen_ma
  | .workersInstitutesAid1944 => Statutes.tyovaenopistojen_valtionavustuksen_m

def okmKoosteEntryDate : OKMKoosteInstrument → Date
  | .churchCentralFund1944 => { year := 2004, month := 1, day := 1 }
  | .folkHighSchoolsAid1944 => { year := 1944, month := 1, day := 1 }
  | .workersInstitutesAid1944 => { year := 1944, month := 1, day := 1 }

def isOKMKoosteInForceOn (inst : OKMKoosteInstrument) (d : Date) : Bool :=
  decide (okmKoosteEntryDate inst ≤ d)

theorem okm_kooste_rules_and_registry :
    opetusJaKulttuuriministerioKoosteStatutes.length = 410 ∧
    (okmKoosteStatute .folkHighSchoolsAid1944).rank = .actOfParliament ∧
    isOKMKoosteInForceOn .churchCentralFund1944 { year := 2004, month := 1, day := 1 } = true ∧
    isOKMKoosteInForceOn .churchCentralFund1944 { year := 2003, month := 12, day := 31 } = false := by
  exact ⟨opetusJaKulttuuriministerioKoosteStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.OpetusJaKulttuuriministerioKooste
