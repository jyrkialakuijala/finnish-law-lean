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
# Ministry of Transport & Communications Historical Compendium Expansion (345 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 345 live consolidated statutes):
- Asetus aluksenmittauksesta, kauppa-alusten katsastuksesta sekä muista katsastajain antamista todistuksista suoritettavien maksujen väliaikaisesta korottamisesta (931/1945): `/akn/fi/act/statute-consolidated/1945/931/fin@`
- Asetus Suomen, Tanskan, Islannin, Norjan ja Ruotsin välisestä postinvaihdosta tehdyn sopimuksen eräiden muutosten voimaansaattamisesta (623/1945): `/akn/fi/act/statute-consolidated/1945/623/fin@`
- Asetus rautatiehallituksen varasto-osaston johtajan ja apulaisjohtajan virkojen kelpoisuusehdoista (267/1945): `/akn/fi/act/statute-consolidated/1945/267/fin@`
- Asetus sisältävä väliaikaisia määräyksiä moottoriajoneuvojen tunnusmerkeistä (1137/1945): `/akn/fi/act/statute-consolidated/1945/1137/fin@`
- Asetus sisältävä väliaikaisia määräyksiä ajonopeudesta moottoriajoneuvoliikenteessä (622/1945): `/akn/fi/act/statute-consolidated/1945/622/fin@`
- Asetus eräiden merenkulkulaitoksen virkojen ja toimien lakkauttamisesta (268/1945): `/akn/fi/act/statute-consolidated/1945/268/fin@`
- Asetus eräiden merenkulkulaitoksen virkojen lakkauttamisesta (643/1945): `/akn/fi/act/statute-consolidated/1945/643/fin@`
- Laki eräiden kuntien talouden järjestämisestä (734/1945): `/akn/fi/act/statute-consolidated/1945/734/fin@`
-/

namespace FinnishLaw.Compendium.LiikenneJaViestintaministerioKooste

open FinnishLaw.Core

private def liikenneJaViestintaministerioKoosteStatutesPart1 : List StatuteId := [
  Statutes.aluksenmittauksesta_kauppa_alusten_1945,
  Statutes.tanskan_islannin_norjan_1945,
  Statutes.rautatiehallituksen_varasto_osaston,
  Statutes.sisaltava_valiaikaisia_maarayksia_1945,
  Statutes.sisaltava_valiaikaisia_maarayksia_1945_622,
  Statutes.merenkulkulaitoksen_virkojen_toimien_1945,
  Statutes.merenkulkulaitoksen_virkojen_lakkaut,
  Statutes.kuntien_talouden,
  Statutes.merenkulkuoppilaitoksista,
  Statutes.valiaikaisen_tiedoituskeskuksen_peru,
  Statutes.merenkulkuhallinnon_virkojen_toimien,
  Statutes.ammattientarkastukseen_kuuluvien_vir,
  Statutes.sisaltava_valiaikaisia_maarayksia_1944,
  Statutes.omistaman_postisaastopankin_kaytossa,
  Statutes.merenkulkuhallinnon_virkojen_toimien_1944,
  Statutes.kanavalaitoksen_virkojen_toimien,
  Statutes.moottorikuljetuskaluston_valmistukse,
  Statutes.posti_pikatiedoitusliittoa_koskevan,
  Statutes.maksuista_postiliikenteessa_suomesta,
  Statutes.sisaltava_valiaikaisia_maarayksia_1943,
  Statutes.valtakunnan_yhteyteen_palautetun_1943,
  Statutes.rautatiehallituksen_puutavaratoimist,
  Statutes.posti_lennatinhallinnon_alankomaiden,
  Statutes.valiaikaisista_poikkeuksista_vakuute,
  Statutes.postiliikenteesta_posti_lennatinhall,
  Statutes.posti_lennatinhallinnon_saksan,
  Statutes.tanskan_islannin_norjan_1942,
  Statutes.tanskan_islannin_norjan_1942_275,
  Statutes.unkarin_kesken_postiliikenteesta,
  Statutes.saksan_kesken_postiliikenteesta,
  Statutes.sisaltava_valiaikaisia_maarayksia_1942,
  Statutes.tie_vesirakennushallinnon_virkojen,
  Statutes.posti_lennatinlaitoksen_linjahallinn,
  Statutes.kenttapostista,
  Statutes.poikkeuksesta_postisaannosta_n,
  Statutes.toimenpiteista_rautatieliikenteen_yl,
  Statutes.ruotsin_valisista_puhelinyhteyksista,
  Statutes.siviili_ilmailutehtavissa_palvelevie,
  Statutes.italian_kauppa_merenkulkusopimukseen,
  Statutes.sisaltava_valiaikaisia_maarayksia_1941,
  Statutes.kiellosta_antaa_eraanlaisia,
  Statutes.kuntien_tyovoimalautakunnista,
  Statutes.rautatiehallituksen_puutavaratoimist_1940,
  Statutes.sisaltava_valiaikaisia_maarayksia_1940,
  Statutes.valtioneuvoston_tiedoituskeskuksen_t,
  Statutes.liinahamarin_valtionsatamassa_suorit,
  Statutes.islannin_norjan_ruotsin_1940,
  Statutes.latvian_valisesta_postiliikenteesta,
  Statutes.viron_valisesta_postiliikenteesta,
  Statutes.posti_lennatinlaitoksen_linjahallinn_1940,
  Statutes.tie_vesirakennushallinnon_kanavalait,
  Statutes.sisaltava_valiaikaisia_maarayksia_1940_685,
  Statutes.ammattientarkastukseen_kuuluvien_vir_1940,
  Statutes.merenkulkuhallinnon_virkojen_toimien_1940,
  Statutes.merenkulkuhallinnon_virkojen_toimien_1940_287,
  Statutes.kanavalaitoksen_virkojen_toimien_1940,
  Statutes.satamamaksun_kantamisesta_liinahamar,
  Statutes.liinahamarin_valtionsataman_hallinno,
  Statutes.kanavalaitoksen_taksasta_1939,
  Statutes.puolan_kesken_saannollisten,
  Statutes.puolan_kesken_saannollisten_1939,
  Statutes.tie_vesirakennushallinnon_tyomailla,
  Statutes.ruotsin_kanssa_alusten,
  Statutes.valtiolle_kuuluvan_maaomaisuuden,
  Statutes.tiedoituskeskuksen_perustamisesta_va,
  Statutes.virkojen_toimien_perustamisesta_1938,
  Statutes.toimien_perustamisesta_muinaistietee,
  Statutes.belgian_danzigin_vapaakaupungin,
  Statutes.belgian_itavallan_luxemburgin,
  Statutes.unkarin_kauppa_merenkulkusopimukseen,
  Statutes.lisamaksuttoman_postin_ilmateitse,
  Statutes.ison_britannian_pohjois_1938,
  Statutes.kreikan_kauppa_merenkulkusopimukseen,
  Statutes.erinaisten_porin_kaupungissa,
  Statutes.uusien_peruspalkkaisten_virkojen_1938_108,
  Statutes.uusien_peruspalkkaisten_virkojen_1938_4,
  Statutes.rautatierakennuksista_vuosina,
  Statutes.eraisen_viron_kauppa,
  Statutes.tavarain_viennin_kieltamisesta_1937,
  Statutes.uusien_peruspalkkaisten_virkojen_1937_506
]

private def liikenneJaViestintaministerioKoosteStatutesPart2 : List StatuteId := [
  Statutes.uusien_virkojen_perustamisesta_1937,
  Statutes.autovastuulain_toimeenpanosta,
  Statutes.islannin_norjan_ruotsin_1937_378,
  Statutes.latvian_kesken_naiden,
  Statutes.viron_kesken_postiyhteyksista,
  Statutes.uusien_vanhemman_insinoorin,
  Statutes.uusien_virkojen_perustamisesta_1937_528,
  Statutes.merenkulkuhallituksen_viroista_suori,
  Statutes.posti_lennatinlaitoksesta,
  Statutes.virkojen_toimien_perustamisesta_1937_531,
  Statutes.merenkulkuhallinnon_toimien_lakkautt,
  Statutes.tavarain_viennin_kieltamisesta_1936,
  Statutes.sosialististen_neuvostotasavaltojen_1936,
  Statutes.sosialististen_neuvostotasavaltain_l_1936,
  Statutes.toimenpiteista_yleisvaarallisten_tar,
  Statutes.suomalais_venalaisesta_rautatieyhdys,
  Statutes.sosialististen_neuvostotasavaltain_l_1936_198,
  Statutes.sveitsin_kesken_kansalaisten,
  Statutes.sveitsin_kanssa_kansalaisten,
  Statutes.uuden_apulaisammattientarkastajan_vi,
  Statutes.unkarin_kauppa_merenkulkusopimukseen_1936,
  Statutes.merenkulkuhallinnon_virkojen_tointen,
  Statutes.insinoorin_kirjurin_viran,
  Statutes.uusien_nuoremman_insinoorin,
  Statutes.merenkulkusignaaleja_koskevan_sopimu,
  Statutes.kanavalaitoksen_eraan_viran,
  Statutes.merikarttaosaston_perustamisesta_mer,
  Statutes.toimien_perustamisesta_merenkulkulai,
  Statutes.tie_vesirakennushallinnon_viroista,
  Statutes.ammattitautien_tyokalun_hankauksesta,
  Statutes.ruotsin_valiseen_ajokorttien,
  Statutes.tanskan_valiseen_ajokorttien,
  Statutes.postinvaihdosta_tanskan_islannin,
  Statutes.ison_britannian_pohjois_1935_180,
  Statutes.muutoksista_suomalais_venalaisen,
  Statutes.kahden_radistin_toimen,
  Statutes.uuden_iv_luokan,
  Statutes.merenkulkuhallituksen_yhden_rakennus,
  Statutes.toimien_perustamisesta_merenkulkuhal,
  Statutes.uuden_apulaisammattientarkastajan_vi_1934,
  Statutes.valtioneuvoston_oikeuttamisesta_luov_1934,
  Statutes.tsekkoslovakian_kauppa_merenkulkusop,
  Statutes.viron_kauppa_merenkulkusopimukseen,
  Statutes.ulkomaisen_luoton_ottamisesta,
  Statutes.viron_kauppa_merenkulkusopimukseen_1934,
  Statutes.suomalais_venalaisen_rautatieyhdysli,
  Statutes.radiosahkottajantoimen_perustamisest,
  Statutes.uuden_laivapaallikonviran_perustamis,
  Statutes.merenkulkulaitoksen_toimien_lakkautt,
  Statutes.ensimmaisen_konemestarin_viran,
  Statutes.merenkulkulaitoksen_toimien_lakkautt_1934,
  Statutes.rautatierakennuksista_vuosina_1934,
  Statutes.suomalaisten_alusten_tunnuskirjaimis,
  Statutes.ison_britannian_pohjois_1933_298,
  Statutes.ruotsin_norjan_valisesta,
  Statutes.ranskan_kanssa_muutoksista,
  Statutes.kanadan_valisen_postiosoitusten,
  Statutes.toimenpiteista_vaikeuksissa_olevien,
  Statutes.uuden_toimistoinsinoorin_viran,
  Statutes.suomalais_venalaisen_rautatieyhdysli_1933,
  Statutes.toimenpiteista_vaikeuksissa_olevien_1933,
  Statutes.merenkulkulaitoksen_virkojen_tointen_1933,
  Statutes.paikanvuokrista_muista_maksuista,
  Statutes.rautatiehallinnon_viroista_suoritett,
  Statutes.kruununvoutien_henkikirjoittajien_ni,
  Statutes.nimismiehentoimen_perustamisesta_val_1932,
  Statutes.nimismiehentoimen_perustamisesta_val_1932_35,
  Statutes.latvian_kesken_tehdyn,
  Statutes.postipakettien_vaihdosta_amerikan,
  Statutes.eestin_kauppa_merenkulkusopimuksen,
  Statutes.maksuista_postipakettiliikenteessa_a,
  Statutes.turkin_valisen_kauppa,
  Statutes.majakka_alus_helsingkallanin,
  Statutes.luotsinvirkojen_jarjestelysta_oulun,
  Statutes.rautatierakennuksista_vuonna,
  Statutes.pyyntialusten_paallystosta,
  Statutes.epamaaraiseksi_ajaksi_annettujen,
  Statutes.laivanisannan_vastuun_rajoittamisest,
  Statutes.eestin_valilla_tehdyn,
  Statutes.virastoapulaisentoimen_perustamisest
]

private def liikenneJaViestintaministerioKoosteStatutesPart3 : List StatuteId := [
  Statutes.noottienvaihdolla_tehdyn_ranskan,
  Statutes.rangaistusmaarayksia_koskevain_tieto,
  Statutes.eestin_kauppa_merenkulkusopimuksen_1931,
  Statutes.eestin_kauppa_merenkulkusopimuksen_1931_249,
  Statutes.merenkulkulaitoksen_virkojen_toimien_1931,
  Statutes.merenkulkulaitoksen_tointen_lakkautt,
  Statutes.portugalin_kauppa_merenkulkusopimuks,
  Statutes.portugalin_kauppa_merenkulkusopimuks_1930,
  Statutes.kunnalliskotien_rakentamista_varten,
  Statutes.tanskan_valisesta_postinvaihdosta,
  Statutes.ruotsin_valisesta_postinvaihdosta,
  Statutes.norjan_valisesta_postinvaihdosta,
  Statutes.tanskan_valilla_tehdyn_1930,
  Statutes.ruotsin_valilla_tehdyn_1930,
  Statutes.norjan_valilla_tehdyn_1930,
  Statutes.latvian_tanskan_valisesta,
  Statutes.suurbritannian_pohjois_irlannin,
  Statutes.eestin_kauppa_merenkulkusopimukseen,
  Statutes.eestin_kauppa_merenkulkusopimukseen_1930,
  Statutes.eestin_kauppa_merenkulkusopimukseen_1930_188,
  Statutes.liettuan_valisesta_puhelinliikentees,
  Statutes.radiosahkottajanviran_perustamisesta,
  Statutes.moottoriajoneuvoliikenteesta,
  Statutes.ruotsin_valisesta_puhelinliikenteest,
  Statutes.laivain_selvittamisessa_valtiolle,
  Statutes.postiliikenteesta_tasavallan_sosiali,
  Statutes.latvian_ruotsin_valisesta,
  Statutes.tanskan_viron_valista,
  Statutes.viron_ruotsin_valista,
  Statutes.tsekkoslovakian_valisesta_puhelinlii,
  Statutes.turkin_valisen_kauppa_1929,
  Statutes.luxemburgin_valisesta_puhelinliikent,
  Statutes.itavallan_valisesta_puhelinliikentee,
  Statutes.latvian_valisesta_puhelinliikenteest,
  Statutes.ranskan_valisesta_puhelinliikenteest,
  Statutes.belgian_valisesta_puhelinliikenteest,
  Statutes.puolan_valisesta_puhelinliikenteesta,
  Statutes.turkin_valisen_kauppa_1929_307,
  Statutes.turkin_valisen_kauppa_1929_254,
  Statutes.tanskan_valisesta_puhelinliikenteest,
  Statutes.norjan_valisesta_puhelinliikenteesta,
  Statutes.viron_valisesta_postiliikenteesta_1929,
  Statutes.uusien_toimien_perustamisesta_1929,
  Statutes.tasavallan_sosialististen_neuvostota_1928,
  Statutes.venajan_valilla_kesakuun,
  Statutes.norjan_valisen_suomalaisten,
  Statutes.saksan_valisesta_puhelinliikenteesta,
  Statutes.itavallan_valisen_kauppa,
  Statutes.turkin_valisen_kauppa_1928,
  Statutes.turkin_valisen_kauppa_1928_24,
  Statutes.paikanvuokrista_muista_sortanlahden,
  Statutes.luotsintoimien_lakkauttamisesta_uude,
  Statutes.posti_lennatinhallituksen_sihteerin,
  Statutes.kreikan_valisen_kauppa,
  Statutes.satamamaksun_kantamisesta_sortanlahd,
  Statutes.tieasetus,
  Statutes.tasavallan_sosialististen_neuvostota_1927,
  Statutes.erinaisten_venajan_sosialistisen,
  Statutes.suomelle_tulevista_maksuosuuksista,
  Statutes.viron_kautta_kayvasta,
  Statutes.tsekkoslovakian_valisen_kauppa,
  Statutes.itavallan_valisen_kauppa_1927,
  Statutes.kreikan_valisen_kauppa_1927,
  Statutes.suomelle_tulevista_aluemaksuista,
  Statutes.konservaattorinapulaisentoimen_perus,
  Statutes.uusien_tointen_perustamisesta,
  Statutes.merenkulkulaitoksen_tointen_lakkautt_1927,
  Statutes.koiviston_valtionsataman_hallinnosta,
  Statutes.posti_lennatinhallinnon_viroista,
  Statutes.moottoriajoneuvoliikenteesta_1926,
  Statutes.moottoriajoneuvojen_rekisteroimisen,
  Statutes.satamamaksun_kantamisesta_koiviston,
  Statutes.merenkulkulaitoksen_viran_toimen,
  Statutes.oulun_tornion_rataosalla,
  Statutes.suurbritannian_irlannin_yhdistyneen,
  Statutes.veneeristen_tautien_hoidon,
  Statutes.tariffipakettien_vaihtoa_saksan,
  Statutes.moottoriajoneuvoliikenteessa_kaytett,
  Statutes.moottoriajoneuvoliikenteessa_kaytett_1926,
  Statutes.unkarin_valisen_kauppa
]

private def liikenneJaViestintaministerioKoosteStatutesPart4 : List StatuteId := [
  Statutes.amerikan_yhdysvaltain_valisen_1926,
  Statutes.japanin_valisen_kauppa,
  Statutes.kanadan_valisen_postiosoitusten_1926,
  Statutes.merenkulkulaitoksen_luotsin_majakkav,
  Statutes.japanin_valisen_kauppa_1926,
  Statutes.unkarin_valisen_kauppa_1926,
  Statutes.norjan_valisen_merenkulkusopimuksen,
  Statutes.rautatieasemien_liittamisesta_suomal,
  Statutes.merenkulkulaitoksen_virkojen_tointen_1926,
  Statutes.merenkulkulaitoksen_tointen_lakkautt_1926,
  Statutes.rautatiehallituksen_sihteerinviran_l,
  Statutes.siikajoen_kanavakasoorinviran_lakkau,
  Statutes.erinaisista_rautatierakennuksista_vu,
  Statutes.postilaitoksen_sanomalehtipostikontt,
  Statutes.latvian_valisen_kauppa,
  Statutes.tasavallan_sosialististen_neuvostota_1925,
  Statutes.postiosoitusten_vaihdosta_tasavallan,
  Statutes.tasavallan_postihallinnon_suurbritan,
  Statutes.tanskan_valilla_alusten,
  Statutes.saksan_valisen_alusten,
  Statutes.paijanteen_tie_vesirakennuspiirin,
  Statutes.latvian_valisen_kauppa_1925,
  Statutes.italian_valisen_kauppa,
  Statutes.merenkulkuhallituksen_viroista_suori_1925,
  Statutes.italian_valisen_kauppa_1925,
  Statutes.merenkulkuhallinnosta_voimaanpanosta,
  Statutes.merenmittauslaiva_sextant_in,
  Statutes.tie_vesirakennushallinnosta_voimaanp,
  Statutes.joka_sisaltaa_taksan,
  Statutes.suurbritannian_irlannin_yhdistyneen_1924,
  Statutes.lennatinliikenteesta_tasavallan_sosi,
  Statutes.postiliikenteesta_tasavallan_sosiali_1924,
  Statutes.sosialististen_neuvostotasavaltain_l_1924,
  Statutes.tasavallan_hallituksen_hanen,
  Statutes.ruotsin_valilla_solmitun,
  Statutes.venajan_valisen_suomalaisten,
  Statutes.tanskan_valista_postinvaihtoa,
  Statutes.ruotsin_valista_postinvaihtoa,
  Statutes.norjan_valista_postinvaihtoa,
  Statutes.suurbritannian_irlannin_yhdistyneen_1924_170,
  Statutes.norjan_valisen_patsjoen_1924,
  Statutes.postiosoitusten_vaihdosta_tasavallan_1924,
  Statutes.ruotsin_valisen_alusten,
  Statutes.tariffipakettien_vaihtoa_saksan_1924,
  Statutes.puolan_valisen_kauppa,
  Statutes.puolan_valisen_kauppa_1924,
  Statutes.latvialaisilta_aluksilta_kannettavis,
  Statutes.niiden_liikenne_kauttakulunvapautta,
  Statutes.venajan_valisen_suomalaisten_1923,
  Statutes.maksuista_joita_on_1923,
  Statutes.ruotsin_valisen_majakoiden,
  Statutes.suomelle_tulevista_maksuista,
  Statutes.maksuista_joita_on_1923_215,
  Statutes.suurbritannian_irlannin_yhdistyneen_1923_307,
  Statutes.tanskan_valisen_paivana,
  Statutes.ruotsin_valisen_tukholmassa,
  Statutes.erinaisten_tie_vesirakennusten,
  Statutes.tanskan_valisen_kauppa,
  Statutes.postisaastopankin_talletuskoron_koro,
  Statutes.merenkulkulaitoksen_virkojen_tointen_1923,
  Statutes.uudenmaan_merenkulkupiirin_merenkulu,
  Statutes.tyomestarin_asettamisesta_muinaistie,
  Statutes.merenkulkuhallituksen_yhden_sihteeri,
  Statutes.s_valtionrautateiden_liikenneohjesaa,
  Statutes.inarin_utsjoen_pitajissa,
  Statutes.helsingissa_tammikuun_paivana,
  Statutes.eestin_valisen_kauppa,
  Statutes.rautatiehallinnon_viroista_toimista,
  Statutes.kanavalaitoksesta,
  Statutes.kasittava_merenkulkuhallitukselle_an,
  Statutes.seitseman_uuden_sumusireeninhoitajan,
  Statutes.maksuista_postipakettiliikenteessa_u,
  Statutes.maksuista_postipakettiliikenteessa_u_1921,
  Statutes.henkilollisyyskorteista_postiliikent,
  Statutes.jolla_asetukset_paivalta,
  Statutes.tie_vesirakennusten_ylihallituksen,
  Statutes.tieasetus_1920,
  Statutes.erinaisista_muutoksista_valtionrauta,
  Statutes.erinaisista_muutoksista_valtionrauta_1920,
  Statutes.merenkulkuhallitukselle_myonnettya_o
]

private def liikenneJaViestintaministerioKoosteStatutesPart5 : List StatuteId := [
  Statutes.muinaistieteellisen_toimikunnan_uude,
  Statutes.maksuista_jotka_suoritetaan,
  Statutes.satamassa_hangossa_kannettavien,
  Statutes.postimaksuista_kuljetettavista_lahet,
  Statutes.virallisten_syyttajain_velvollisuude,
  Statutes.joka_koskee_postisaastopankista,
  Statutes.neljan_sumusireeninhoitajan_ottamise,
  Statutes.varasto_osaston_perustamisesta,
  Statutes.rautatiehallituksen_toimivallan_laaj,
  Statutes.erinaisten_virkain_perustamisesta,
  Statutes.merenkulkuoppilaitoksista_1918,
  Statutes.joka_sisaltaa_palkkaussaannon,
  Statutes.joka_koskee_kieltoa,
  Statutes.joka_koskee_tarkempia,
  Statutes.apulaissihteerin_viran_perustamisest,
  Statutes.joka_koskee_uusien,
  Statutes.luotsirahan_korottamisesta,
  Statutes.senaatin_talousosaston_kanslian,
  Statutes.paatirehtoorinapulaisen_viran_asetta,
  Statutes.sisaltava_saannot_laivakululle,
  Statutes.rautatien_postivaunuissa_palvelevain,
  Statutes.naimisissa_olevan_naisen,
  Statutes.keisarillisen_senaatin_valtuuttamise,
  Statutes.maan_laaninrovastien_palkkauksen,
  Statutes.suuriruhtinaanmaan_postilaitosta
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (345 statutes). -/
def liikenneJaViestintaministerioKoosteStatutes : List StatuteId :=
  liikenneJaViestintaministerioKoosteStatutesPart1 ++ liikenneJaViestintaministerioKoosteStatutesPart2 ++ liikenneJaViestintaministerioKoosteStatutesPart3 ++ liikenneJaViestintaministerioKoosteStatutesPart4 ++ liikenneJaViestintaministerioKoosteStatutesPart5

private theorem liikenneJaViestintaministerioKoosteStatutes_length : liikenneJaViestintaministerioKoosteStatutes.length = 345 := by
  simp only [liikenneJaViestintaministerioKoosteStatutes, List.length_append]
  rfl

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` statutory anchors for flagship LVM acts:
    - Motor Transport Fleet Production & Maintenance Act (470/1943): Finlex anchor 1.1.1943
    - Finland–Poland Regular Air Routes Convention Act (161/1939): Finlex anchor 1.1.1939
    - Finland–Italy Trade & Navigation Protocol Act (170/1941): Finlex anchor 1.1.1941 -/
inductive LVMKoosteInstrument where
  | motorTransportFleet1943
  | polandAirRoutes1939
  | italyNavigationProtocol1941
  deriving DecidableEq, Repr

def lvmKoosteStatute : LVMKoosteInstrument → StatuteId
  | .motorTransportFleet1943 => Statutes.moottorikuljetuskaluston_valmistukse
  | .polandAirRoutes1939 => Statutes.puolan_kesken_saannollisten
  | .italyNavigationProtocol1941 => Statutes.italian_kauppa_merenkulkusopimukseen

def lvmKoosteEntryDate : LVMKoosteInstrument → Date
  | .motorTransportFleet1943 => { year := 1943, month := 1, day := 1 }
  | .polandAirRoutes1939 => { year := 1939, month := 1, day := 1 }
  | .italyNavigationProtocol1941 => { year := 1941, month := 1, day := 1 }

def isLVMKoosteInForceOn (inst : LVMKoosteInstrument) (d : Date) : Bool :=
  decide (lvmKoosteEntryDate inst ≤ d)

theorem lvm_kooste_rules_and_registry :
    liikenneJaViestintaministerioKoosteStatutes.length = 345 ∧
    (lvmKoosteStatute .polandAirRoutes1939).rank = .actOfParliament ∧
    isLVMKoosteInForceOn .polandAirRoutes1939 { year := 1939, month := 1, day := 1 } = true ∧
    isLVMKoosteInForceOn .motorTransportFleet1943 { year := 1942, month := 12, day := 31 } = false := by
  exact ⟨liikenneJaViestintaministerioKoosteStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.LiikenneJaViestintaministerioKooste
