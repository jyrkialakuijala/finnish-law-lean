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
# Ministry for Foreign Affairs Historical Compendium Expansion (404 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 404 live consolidated statutes):
- Laki välirauhansopimuksen mukaan Sosialististen Neuvostotasavaltain Liitolle palautetun omaisuuden korvaamisesta (1021/1945): `/akn/fi/act/statute-consolidated/1945/1021/fin@`
- Asetus Sveitsin kanssa tehdyn kauppavaihto- ja maksusopimuksen voimassaolon pitentämisestä (1303/1945): `/akn/fi/act/statute-consolidated/1945/1303/fin@`
- Asetus Bulgarian kanssa tehdyn maksusopimuksen voimassaolon pitentämisestä (1298/1945): `/akn/fi/act/statute-consolidated/1945/1298/fin@`
- Asetus Espanjan kanssa tehdyn maksusopimuksen voimassaolon pitentämisestä (1299/1945): `/akn/fi/act/statute-consolidated/1945/1299/fin@`
- Asetus Tanskan kanssa tehdyn maksusopimuksen voimassaolon pitentämisestä (1304/1945): `/akn/fi/act/statute-consolidated/1945/1304/fin@`
- Asetus Norjan kanssa tehdyn maksusopimuksen voimassaolon pitentämisestä. (1300/1945): `/akn/fi/act/statute-consolidated/1945/1300/fin@`
- Asetus Yhdistyneen kuningaskunnan kanssa tehdyn molempien maiden välisten maksujen suoritusta koskevan sopimusmemorandumin voimassaolon pitentämisestä (1306/1945): `/akn/fi/act/statute-consolidated/1945/1306/fin@`
- Asetus Yhdistyneen Kuningaskunnan kanssa tehdyn molempien maiden välisten maksujen suoritusta koskevan sopimusmemorandumin voimaansaattamisesta (826/1945): `/akn/fi/act/statute-consolidated/1945/826/fin@`
-/

namespace FinnishLaw.Compendium.UlkoministerioKooste

open FinnishLaw.Core

private def ulkoministerioKoosteStatutesPart1 : List StatuteId := [
  Statutes.valirauhansopimuksen_mukaan_sosialis_1945,
  Statutes.sveitsin_kanssa_tehdyn_1945,
  Statutes.bulgarian_kanssa_tehdyn_1945,
  Statutes.espanjan_kanssa_tehdyn_1945,
  Statutes.tanskan_kanssa_tehdyn_1945,
  Statutes.norjan_kanssa_tehdyn_1945,
  Statutes.yhdistyneen_kuningaskunnan_kanssa_1945,
  Statutes.yhdistyneen_kuningaskunnan_kanssa_1945_826,
  Statutes.turkin_kanssa_tehdyn_1945,
  Statutes.turkin_kanssa_tehdyn_1945_521,
  Statutes.rumanian_kanssa_tehdyn,
  Statutes.belgian_kanssa_tehdyn_1945,
  Statutes.belgian_kanssa_tehdyn_1945_1148,
  Statutes.norjan_kanssa_tehdyn_1945_1193,
  Statutes.s_valirauhansopimus_toiselta,
  Statutes.valirauhansopimuksen_kauppa_aluksia,
  Statutes.helsingin_yliopiston_kansainvalisen,
  Statutes.turkin_kanssa_tehdyn_1944,
  Statutes.turkin_kanssa_tehdyn_1943,
  Statutes.bulgarian_kanssa_tehdyn_1943,
  Statutes.saksan_kanssa_tehdyn,
  Statutes.kansainvalisten_huumausainesopimuste,
  Statutes.rumanian_kanssa_tehdyn_1942,
  Statutes.italialais_albanialaisen_tulliliiton,
  Statutes.sveitsin_kanssa_tehdyn_1942,
  Statutes.portugalin_kanssa_tehdyn_1942,
  Statutes.slovakian_kanssa_tehdyn,
  Statutes.bulgarian_kanssa_tehdyn_1942,
  Statutes.tanskan_kanssa_tehdyn_1942,
  Statutes.rumanian_kanssa_tehdyn_1942_1078,
  Statutes.espanjan_kanssa_tehdyn_1942,
  Statutes.unkarin_kanssa_tehdyn_1942,
  Statutes.turkin_kanssa_tehdyn_1942,
  Statutes.saksan_kanssa_tehdyn_1942,
  Statutes.ranskan_kanssa_tehdyn_1942,
  Statutes.vastavuoroisuuden_kansainvaliseen_te,
  Statutes.saksan_kanssa_tehdyn_1942_1080,
  Statutes.saksan_valisen_kauppasopimuksen,
  Statutes.saksan_valisen_kauppasopimuksen_1942,
  Statutes.kroatian_kanssa_tehdyn_1942,
  Statutes.saksan_kanssa_tehdyn_1942_1096,
  Statutes.slovakian_kanssa_tehdyn_1942,
  Statutes.kroatian_kanssa_tehdyn_1942_978,
  Statutes.uusien_virkojen_pysyvaisten,
  Statutes.rumanian_kanssa_tehdyn_1942_593,
  Statutes.kroatian_kanssa_tehdyn_1941,
  Statutes.italialais_albanialaisen_tulliliiton_1941_172,
  Statutes.portugalin_kanssa_tehdyn_1941,
  Statutes.espanjan_kanssa_tehdyn_1941,
  Statutes.kansainvalisten_postisopimusten_voim,
  Statutes.portugalin_kanssa_tehdyn_1941_307,
  Statutes.espanjan_kanssa_tehdyn_1941_412,
  Statutes.unkarin_kanssa_tehdyn_1941,
  Statutes.ranskan_kanssa_tehdyn_1941,
  Statutes.saksan_kanssa_tehdyn_1941,
  Statutes.jugoslavian_kanssa_tehdyn_1941,
  Statutes.slovakian_kanssa_tehdyn_1941,
  Statutes.ulkoasiainministerion_viroista_toimi,
  Statutes.saksan_kanssa_tehdyn_1940,
  Statutes.saksan_kanssa_tehdyn_1940_506,
  Statutes.tasavallan_sosialististen_neuvostota_1940,
  Statutes.sosialististen_neuvostotasavaltain_l_1940_425,
  Statutes.saksan_kauppasopimukseen_tehtya,
  Statutes.sosialististen_neuvostotasavaltain_l_1940_426,
  Statutes.sosialististen_neuvostotasavaltain_l_1940_354,
  Statutes.italialais_albanialaisen_tulliliiton_1940,
  Statutes.sveitsin_kanssa_tehdyn_1940,
  Statutes.rumanian_kanssa_tehdyn_1940,
  Statutes.turkin_kanssa_tehdyn_1940,
  Statutes.kreikan_kanssa_tehdyn_1940,
  Statutes.latvian_kanssa_tehdyn_1940,
  Statutes.saksan_kanssa_tehdyn_1940_10,
  Statutes.saksan_kanssa_tehdyn_1940_374,
  Statutes.turkin_kanssa_tehdyn_1940_660,
  Statutes.viron_kanssa_tehdyn_1940,
  Statutes.saksan_kanssa_tehdyn_1940_9,
  Statutes.bulgarian_kanssa_tehdyn_1939,
  Statutes.turkin_kanssa_tehdyn_1939,
  Statutes.kreikan_kanssa_tehdyn_1939,
  Statutes.liettuan_kanssa_tehdyn_1939
]

private def ulkoministerioKoosteStatutesPart2 : List StatuteId := [
  Statutes.latvian_kanssa_tehdyn_1939,
  Statutes.toimenpiteista_porojen_estamiseksi,
  Statutes.ulkoasiainministerion_ulkomaanedustu,
  Statutes.yhteisten_konossementtimaaraysten_va_1939,
  Statutes.postipakettien_vaihdosta_sosialistis,
  Statutes.puolan_kanssa_tehdyn_1939,
  Statutes.puolan_kanssa_tehdyn_1939_280,
  Statutes.unkarin_kanssa_tehdyn_1939,
  Statutes.radiolahetysten_kaytosta_rauhan,
  Statutes.lisamuutosta_saksan_kanssa,
  Statutes.ranskan_kanssa_tehdyn_1939,
  Statutes.ranskan_kanssa_tehdyn_1939_435,
  Statutes.ranskan_kanssa_tehdyn_1939_434,
  Statutes.lisamuutosta_saksan_kanssa_1939,
  Statutes.uruguayn_kanssa_tehdyn_1939,
  Statutes.uruguayn_kanssa_tehdyn_1939_52,
  Statutes.saksan_kanssa_tehdyn_1938,
  Statutes.liettuan_kanssa_tehdyn_1938,
  Statutes.ulkoasiainministerion_pysyvaisista_t,
  Statutes.uuden_kalastussaannon_aikaansaamisek,
  Statutes.pysyvan_kansainvalisen_tuomioistuime,
  Statutes.matkustajain_matkatavarain_kuljetust,
  Statutes.matkustajain_matkatavarain_kuljetust_1938,
  Statutes.muutoksista_kansainvalisen_jaahdytys,
  Statutes.tanskan_valisen_kaksinkertaisen,
  Statutes.tanskan_kanssa_kaksinkertaisen,
  Statutes.uuden_kalastussaannon_aikaansaamisek_1938,
  Statutes.naisten_pitamista_maanpinnanalaisiss,
  Statutes.saksan_kauppasopimuksen_ulottamisest,
  Statutes.kreikan_kanssa_tehdyn_1938,
  Statutes.pietarissa_olevan_paakonsulinvirasto,
  Statutes.saksan_kauppasopimuksen_ulottamisest_1938,
  Statutes.kansainvaliseen_lastiviivasopimuksee_1938,
  Statutes.norjan_kauppasopimukseen_tehdyn,
  Statutes.taloustilastoja_koskevan_kansainvali,
  Statutes.alankomaiden_kanssa_tehdyn_1938,
  Statutes.saksan_kanssa_tehdyn_1938_435,
  Statutes.kreikan_kanssa_tehdyn_1937,
  Statutes.turkin_kanssa_tehdyn_1937,
  Statutes.saksan_kanssa_tehdyn_1937,
  Statutes.bulgarian_kanssa_tehdyn_1937,
  Statutes.kreikan_kanssa_tehdyn_1937_469,
  Statutes.bulgarian_kanssa_tehdyn_1937_134,
  Statutes.yhdistyneen_kuningaskunnan_kanssa_1937,
  Statutes.viron_kanssa_tehdyssa,
  Statutes.latvian_kanssa_tehdyn_1937,
  Statutes.bulgarian_kanssa_tehdyn_1937_133,
  Statutes.viron_kanssa_tehdyn_1937,
  Statutes.argentiinan_kanssa_tehdyn_1937,
  Statutes.pysyvan_kansainvalisen_tuomioistuime_1937,
  Statutes.huumausaineiden_valmistuksen_rajoitt,
  Statutes.kansainvalista_ilmakuljetusta_koskev_1937,
  Statutes.yhdistyneen_kuningaskunnan_kanssa_1937_185,
  Statutes.sukellusveneiden_toimintaa_sodan,
  Statutes.rautatieliikenteen_kansainvalisesta,
  Statutes.kansainvalisen_terveydenhoitosopimuk,
  Statutes.norjan_kauppasopimukseen_tehdyn_1937,
  Statutes.rumanian_valisen_kauppasopimuksen,
  Statutes.taysi_ikaisten_naisten,
  Statutes.kansainvalisia_nayttelyja_koskevan_1937,
  Statutes.saksan_kanssa_tehdyn_1937_117,
  Statutes.luiden_maastavientia_koskevan,
  Statutes.kansainvalisia_nayttelyja_koskevan_1937_360,
  Statutes.saksan_kanssa_tehdyn_1937_464,
  Statutes.rumanian_kanssa_tehdyn_1937,
  Statutes.italian_kanssa_tehdyn_1937,
  Statutes.bulgarian_kanssa_tehdyn_1936,
  Statutes.turkin_kanssa_tehdyn_1936,
  Statutes.viron_kanssa_tehdyssa_1936,
  Statutes.amerikan_yhdysvaltain_kanssa_1936,
  Statutes.amerikan_yhdysvaltain_kanssa_1936_303,
  Statutes.saksan_kanssa_tehdyn_1936,
  Statutes.latvian_kanssa_tehdyn_1936,
  Statutes.turkin_kanssa_tehdyn_1936_247,
  Statutes.sodassa_haavoittuneiden_sairastuneid,
  Statutes.vaaran_rahan_valmistamisen,
  Statutes.saksan_kanssa_kaksinkertaisen,
  Statutes.huumausaineiden_valmistuksen_rajoitt_1936,
  Statutes.saksan_kanssa_kaksinkertaisen_1936,
  Statutes.ilmailun_jarjestelya_koskevaan
]

private def ulkoministerioKoosteStatutesPart3 : List StatuteId := [
  Statutes.pysyvan_kansainvalisen_tuomioistuime_1936,
  Statutes.turkin_kanssa_tehtyyn,
  Statutes.turkin_kanssa_tehtyyn_1936,
  Statutes.unkarin_kanssa_tehdyn_1936,
  Statutes.valaanpyynnin_saannostelysta_tehdyn,
  Statutes.valaanpyynnin_saannostelysta_tehdyn_1936,
  Statutes.alankomaiden_kanssa_tehdyn_1936,
  Statutes.viron_lisakauppasopimuksen_muutospoy,
  Statutes.puolan_kanssa_tehdyn_1936,
  Statutes.saksan_kanssa_tehdyn_1936_442,
  Statutes.kansainvalisen_terveydenhoitosopimuk_1936,
  Statutes.rumanian_kanssa_tehdyn_1935,
  Statutes.kaupallisen_avustajan_viran,
  Statutes.chilen_kanssa_tehdyn_1935,
  Statutes.bulgarian_kanssa_tehdyn_1935,
  Statutes.saksan_kanssa_tehdyn_1935,
  Statutes.chilen_kanssa_tehdyn_1935_174,
  Statutes.saksan_kanssa_tehdyn_1935_437,
  Statutes.saksan_kanssa_tehdyn_1935_208,
  Statutes.turkin_kanssa_tehdyn_1935,
  Statutes.turkin_kanssa_tehdyn_1935_6,
  Statutes.kansainvalisen_tyokonferenssin_vuonn_1935,
  Statutes.kansainvalisen_tyokonferenssin_vuonn_1935_371,
  Statutes.juustonaytteiden_ottomenetelmien_juu,
  Statutes.kansainvalisen_tyokonferenssin_vuonn_1935_373,
  Statutes.espanjan_kauppasopimukseen_noottienv,
  Statutes.espanjan_kauppasopimukseen_tehdyn,
  Statutes.puolan_kanssa_tehdyn_1935,
  Statutes.persian_kanssa_tehdyn,
  Statutes.vapautusten_myontamisesta_baselin,
  Statutes.puolan_kanssa_tehdyn_1935_345,
  Statutes.kansainvalisten_postisopimusten_voim_1935,
  Statutes.persian_kanssa_tehdyn_1935,
  Statutes.saksan_kauppasopimuksen_lopullisesta,
  Statutes.varakonsulin_viran_perustamisesta,
  Statutes.viron_kanssa_tehdyssa_1934,
  Statutes.ulkovaltojen_lahettilaiden_esittelij,
  Statutes.kreikan_kanssa_tehdyn_1934,
  Statutes.saksan_kanssa_tehdyn_1934,
  Statutes.kreikan_kanssa_tehdyn_1934_315,
  Statutes.saksan_kauppasopimuksen_saannosten,
  Statutes.saksan_kanssa_tehdyn_1934_365,
  Statutes.kansainliiton_kansainvalisen_tyojarj,
  Statutes.avoimella_merella_kaytettavien_1934,
  Statutes.meripanttioikeutta_alushypoteekkia_k,
  Statutes.saksan_kanssa_paivana,
  Statutes.sosialististen_neuvostotasavaltain_l_1934_412,
  Statutes.liettuan_kanssa_tehdyn_1934,
  Statutes.ulkomaalaisten_moottoriajoneuvojen_v,
  Statutes.amerikan_yhdysvaltain_valisen_1934,
  Statutes.asemapaikoiltaan_poissaolevista_mieh,
  Statutes.amerikan_yhdysvaltain_valisen_1934_313,
  Statutes.ranskan_kanssa_tehdyn_1934,
  Statutes.noottien_vaihdolla_saksan,
  Statutes.noottien_vaihdolla_saksan_1934,
  Statutes.madridin_kansainvalisessa_pikatiedoi,
  Statutes.puolan_kanssa_tehdyn_1934,
  Statutes.rotterdamissa_olevan_paakonsulinvira,
  Statutes.saksan_kauppasopimuksen_valiaikaises,
  Statutes.kansainvalisen_pikatiedotussopimukse_1934,
  Statutes.varakonsulin_viran_perustamisesta_1933,
  Statutes.paakonsulin_viran_perustamisesta,
  Statutes.saksan_kanssa_tehdyn_1933,
  Statutes.apulaisosastopaallikon_viran_perusta_1933,
  Statutes.yhtalaisesta_vekselilaista_vekseleit,
  Statutes.yhtalaisesta_shekkilaista_shekkeja,
  Statutes.alankomaiden_kanssa_tehdyn_1933,
  Statutes.ison_britannian_pohjois_1933_287,
  Statutes.shekkileimaveroa_lainsaadannosta_teh,
  Statutes.ison_britannian_pohjois_1933_288,
  Statutes.saksan_valiaikaiseen_kauppasopimukse,
  Statutes.ranskan_kauppasopimukseen_tehdyn_1933,
  Statutes.ranskan_kauppasopimukseen_tehdyn_1933_69,
  Statutes.montrealissa_olevan_paakonsulinviras,
  Statutes.konsulinviran_perustamisesta_hampuri,
  Statutes.bernissa_paivana_lokakuuta,
  Statutes.kansainvalisen_tyokonferenssin_hyvak_1932,
  Statutes.kansainvalisen_avustusliiton_perusta,
  Statutes.saksan_kauppasopimukseen_tehdyn,
  Statutes.ihmishengen_turvaamista_merella_1932
]

private def ulkoministerioKoosteStatutesPart4 : List StatuteId := [
  Statutes.kansainvalisen_meriturvallisuussopim,
  Statutes.ulkoasiainministerion_apulaisarkisto,
  Statutes.kansainvalisen_lastiviivasopimuksen,
  Statutes.seattlen_konsulinviraston_konsulinvi,
  Statutes.norjan_kauppasopimuksen_voimaansaatt,
  Statutes.islannin_norjan_ruotsin_1931,
  Statutes.aluksen_paallikon_velvollisuudesta,
  Statutes.lontoon_paakonsulinviraston_yhdistam,
  Statutes.islannin_norjan_ruotsin_1931_414,
  Statutes.genevessa_p_na,
  Statutes.tanskan_valilla_tammikuun,
  Statutes.ruotsin_valisen_kaksinkertaisen,
  Statutes.genevessa_paivana_syyskuuta,
  Statutes.genevessa_paivana_syyskuuta_1931,
  Statutes.ruotsin_valisen_kaksinkertaisen_1931,
  Statutes.paakonsulinviran_varakonsulinviran_l,
  Statutes.ilmailun_jarjestelysta_tehdyn,
  Statutes.kansainvalisen_kasvinsuojelusopimuks,
  Statutes.rumanian_kauppasopimuksen_saannosten,
  Statutes.rumanian_kauppasopimuksen_voimaansaa,
  Statutes.juustonvalmistuskonsulentin_viran_la,
  Statutes.osastopaallikon_viran_perustamisesta_1930,
  Statutes.genevessa_paivana_helmikuuta,
  Statutes.sen_johdosta_etta_1930_244,
  Statutes.sen_johdosta_etta_1930_90,
  Statutes.sen_johdosta_etta_1930_317,
  Statutes.sen_johdosta_etta_1930_339,
  Statutes.sen_johdosta_etta_1930_316,
  Statutes.sovittelua_riitojen_oikeudellista,
  Statutes.sen_johdosta_etta_1930_318,
  Statutes.parisissa_paivana_huhtikuuta,
  Statutes.lontoossa_paivana_kesakuuta,
  Statutes.saksan_kauppasopimukseen_tehdyn_1930,
  Statutes.neuvottelevan_virkamiehen_viran_1930,
  Statutes.tuonti_vientikieltojen_rajoitusten,
  Statutes.vuotien_nahkojen_maastavientia,
  Statutes.luiden_maastavientia_koskevan_1929,
  Statutes.sen_johdosta_etta_1929_143,
  Statutes.sen_johdosta_etta_1929_280,
  Statutes.sen_johdosta_etta_1929_303,
  Statutes.sen_johdosta_etta_1929_264,
  Statutes.sen_johdosta_etta_1929_376,
  Statutes.parisissa_paivana_elokuuta,
  Statutes.sen_johdosta_etta_1929_310,
  Statutes.sen_johdosta_etta_1929_322,
  Statutes.pietarin_kansainvaliseen_lennatinsop,
  Statutes.saksan_valisen_valiaikaisen,
  Statutes.tasavallan_serbien_kroatien,
  Statutes.sen_johdosta_etta_1929_281,
  Statutes.tasavallan_serbien_kroatien_1929,
  Statutes.sen_johdosta_etta_1929_189,
  Statutes.sen_johdosta_etta_1929_323,
  Statutes.lyijyvalkoisen_kayttamista_maalausto,
  Statutes.ulkoasiainministerion_yhden_jaostosi,
  Statutes.pragin_lahetyston_varakonsulinviran,
  Statutes.sen_johdosta_etta_1928,
  Statutes.sen_johdosta_etta_1928_324,
  Statutes.italian_valisen_diplomaattipassien,
  Statutes.apulaisosastopaallikon_viran_perusta_1928,
  Statutes.sen_johdosta_etta_1928_241,
  Statutes.haagin_postikonferenssissa_paivana,
  Statutes.erinaisia_muutoksia_espanjan,
  Statutes.erinaisia_muutoksia_espanjan_1928,
  Statutes.erinaisia_muutoksia_espanjan_1928_281,
  Statutes.tavarain_kuljetusta_rautateilla,
  Statutes.tavarain_kuljetusta_rautateilla_1928,
  Statutes.washingtonissa_paivana_marraskuuta,
  Statutes.tullimuodollisuuksien_yksinkertaistu,
  Statutes.genevessa_paivana_helmikuuta_1928,
  Statutes.tullimuodollisuuksien_yksinkertaistu_1928,
  Statutes.liettuan_kesken_tehdyn,
  Statutes.yotyota_leipomoissa_koskevan,
  Statutes.ruotsin_valisen_kauppasopimuksen,
  Statutes.ruotsin_valisen_kauppasopimuksen_1928,
  Statutes.varakonsulinviran_perustamisesta_pie,
  Statutes.genevessa_paivana_syyskuuta_1927,
  Statutes.kansainvalisen_sopimuksen_voimaansaa,
  Statutes.sveitsin_valisen_diplomaattipassien,
  Statutes.sen_johdosta_etta_1927,
  Statutes.genevessa_paivana_syyskuuta_1927_171
]

private def ulkoministerioKoosteStatutesPart5 : List StatuteId := [
  Statutes.sen_johdosta_etta_1927_255,
  Statutes.sen_johdosta_etta_1927_223,
  Statutes.genevessa_paivana_syyskuuta_1927_306,
  Statutes.pysyvaisen_kansainvalisen_tuomioistu,
  Statutes.ammattitautien_johdosta_annettavia,
  Statutes.sveitsin_valisen_valiaikaisen,
  Statutes.turkin_valisen_valiaikaisen,
  Statutes.turkin_valisen_valiaikaisen_1927,
  Statutes.latvian_valilla_tehdyn,
  Statutes.yhteisten_maaraysten_vahvistamisesta,
  Statutes.viron_sosialististen_neuvostotasaval,
  Statutes.sen_johdosta_etta_1926,
  Statutes.sen_johdosta_etta_1926_223,
  Statutes.alankomaiden_valisen_konsulien,
  Statutes.sen_johdosta_etta_1926_221,
  Statutes.sen_johdosta_etta_1926_162,
  Statutes.sen_johdosta_etta_1926_216,
  Statutes.alusten_merikelpoisuutta_varustusta,
  Statutes.saksan_valisen_valiaikaisen_1926,
  Statutes.saksan_valisen_valiaikaisen_1926_247,
  Statutes.kreikan_valisen_valiaikaisen,
  Statutes.saksan_valisen_valiaikaisen_1926_304,
  Statutes.turkin_valisen_valiaikaisen_1926,
  Statutes.kahden_toimen_perustamisesta,
  Statutes.amerikan_yhdysvaltain_valisen_1925,
  Statutes.tshekkoslovakian_valilla_tehdyn,
  Statutes.latvian_valilla_tehdyn_1925,
  Statutes.sen_johdosta_etta_1925,
  Statutes.alinta_ikarajaa_hiilenkantajina,
  Statutes.sen_johdosta_etta_1925_277,
  Statutes.sen_johdosta_etta_1925_265,
  Statutes.sen_johdosta_etta_1925_134,
  Statutes.sen_johdosta_etta_1925_191,
  Statutes.kansainvalisen_tarttuvien_kotielaint,
  Statutes.tukholmassa_paivana_elokuuta,
  Statutes.amerikan_yhdysvaltain_valisen_1925_361,
  Statutes.amerikan_yhdysvaltain_valisen_1925_362,
  Statutes.espanjan_valisen_kauppasopimuksen_1925,
  Statutes.huippuvuoria_koskevan_kansainvalisen,
  Statutes.espanjan_valisen_kauppasopimuksen_1925_321,
  Statutes.viron_valilla_tehdyn,
  Statutes.jolla_saatetaan_voimaan_1924,
  Statutes.sen_johdosta_etta_1924,
  Statutes.eraitten_haagin_toisessa,
  Statutes.sodassa_haavoittuneiden_sairastuneid_1924,
  Statutes.sen_johdosta_etta_1924_254,
  Statutes.sen_johdosta_etta_1924_236,
  Statutes.sen_johdosta_etta_1924_269,
  Statutes.sen_johdosta_etta_1924_341,
  Statutes.genevessa_paivana_syyskuuta_1924,
  Statutes.belgialais_luxemburgilaisen_taloudel,
  Statutes.belgialais_luxemburgilaisen_taloudel_1924,
  Statutes.belgialais_luxemburgilaisen_taloudel_1924_175,
  Statutes.alankomaiden_valisen_valiaikaisen,
  Statutes.alankomaiden_valisen_valiaikaisen_1924,
  Statutes.ranskan_valisen_kauppasopimuksen,
  Statutes.ranskan_valisen_pariisissa,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1923,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1923_167,
  Statutes.alusten_yhteentormaysta_koskevain,
  Statutes.epasiveellisten_julkaisujen_leviamis_1923,
  Statutes.alankomaiden_valisen_valiaikaisen_1923,
  Statutes.ranskan_valisen_kauppasopimuksen_1922,
  Statutes.haagissa_tammikuun_paivana,
  Statutes.moottoriajoneuvoliikennetta_koskevan,
  Statutes.pysyvaisen_kansainvalisen_tuomioistu_1922,
  Statutes.kolmen_uuden_vakinaisen,
  Statutes.venajan_valisen_rauhansopimuksen,
  Statutes.bernissa_tehdyn_kansainvalisen,
  Statutes.ranskan_valisen_pariisissa_1921,
  Statutes.s_rauhansopimus_tasavallan,
  Statutes.kansainvalisen_sopimuksen_kansainval,
  Statutes.madridissa_paivana_marraskuuta,
  Statutes.venajan_valisessa_rauhansopimuksessa,
  Statutes.kahden_uuden_vakinaisen,
  Statutes.tyottomyytta_koskevan_kansainvalisen,
  Statutes.meijerikonsulentinvirkojen_lakkautta,
  Statutes.liitepoytakirja_saksan_valiseen,
  Statutes.s_lisasopimus_itavalta,
  Statutes.s_lisasopimus_itavalta_1918
]

private def ulkoministerioKoosteStatutesPart6 : List StatuteId := [
  Statutes.s_rauhansopimus_itavalta,
  Statutes.s_rauhansopimus_bulgarian,
  Statutes.s_rauhansopimus_saksan,
  Statutes.juustonvalmistuskonsulentin_viran_as
]

private def ulkoministerioKoosteStatutesBlock1 : List StatuteId :=
  ulkoministerioKoosteStatutesPart1 ++ ulkoministerioKoosteStatutesPart2 ++ ulkoministerioKoosteStatutesPart3 ++ ulkoministerioKoosteStatutesPart4 ++ ulkoministerioKoosteStatutesPart5

private theorem ulkoministerioKoosteStatutesBlock1_length : ulkoministerioKoosteStatutesBlock1.length = 400 := by
  simp only [ulkoministerioKoosteStatutesBlock1, List.length_append]
  rfl

private def ulkoministerioKoosteStatutesBlock2 : List StatuteId :=
  ulkoministerioKoosteStatutesPart6

private theorem ulkoministerioKoosteStatutesBlock2_length : ulkoministerioKoosteStatutesBlock2.length = 4 := by
  rfl

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (404 statutes). -/
def ulkoministerioKoosteStatutes : List StatuteId :=
  ulkoministerioKoosteStatutesBlock1 ++ ulkoministerioKoosteStatutesBlock2

private theorem ulkoministerioKoosteStatutes_length : ulkoministerioKoosteStatutes.length = 404 := by
  simp only [ulkoministerioKoosteStatutes, List.length_append, ulkoministerioKoosteStatutesBlock1_length, ulkoministerioKoosteStatutesBlock2_length]

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` statutory anchors for flagship UM acts:
    - Ministry for Foreign Affairs Posts Act (142/1940): Finlex anchor 1.1.1940
    - Finland–France Trade Agreement Act (434/1939): Finlex anchor 1.1.1939
    - Finland–Uruguay Trade & Navigation Treaty Act (51/1939): Finlex anchor 1.1.1939 -/
inductive UMKoosteInstrument where
  | foreignMinistryPosts1940
  | franceTradeAgreement1939
  | uruguayTradeTreaty1939
  deriving DecidableEq, Repr

def umKoosteStatute : UMKoosteInstrument → StatuteId
  | .foreignMinistryPosts1940 => Statutes.ulkoasiainministerion_viroista_toimi
  | .franceTradeAgreement1939 => Statutes.ranskan_kanssa_tehdyn_1939_434
  | .uruguayTradeTreaty1939 => Statutes.uruguayn_kanssa_tehdyn_1939

def umKoosteEntryDate : UMKoosteInstrument → Date
  | .foreignMinistryPosts1940 => { year := 1940, month := 1, day := 1 }
  | .franceTradeAgreement1939 => { year := 1939, month := 1, day := 1 }
  | .uruguayTradeTreaty1939 => { year := 1939, month := 1, day := 1 }

def isUMKoosteInForceOn (inst : UMKoosteInstrument) (d : Date) : Bool :=
  decide (umKoosteEntryDate inst ≤ d)

theorem um_kooste_rules_and_registry :
    ulkoministerioKoosteStatutes.length = 404 ∧
    (umKoosteStatute .foreignMinistryPosts1940).rank = .actOfParliament ∧
    isUMKoosteInForceOn .uruguayTradeTreaty1939 { year := 1939, month := 1, day := 1 } = true ∧
    isUMKoosteInForceOn .foreignMinistryPosts1940 { year := 1939, month := 12, day := 31 } = false := by
  exact ⟨ulkoministerioKoosteStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.UlkoministerioKooste
