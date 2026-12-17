import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry for Foreign Affairs Historical Registry Expansion (335 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 335 live consolidated statutes):
- Asetus erään ulkoasiainhallinnon viran ja eräiden ulkoasiainhallinnon toimien perustamisesta (673/1974): `/akn/fi/act/statute-consolidated/1974/673/fin@`
- Asetus Mongolian kanssa tehdyn pitkäaikaisen kauppasopimuksen voimaansaattamisesta (1077/1974): `/akn/fi/act/statute-consolidated/1974/1077/fin@`
- Asetus Tsekkoslovakian kanssa tehdyn pitkäaikaisen kauppasopimuksen voimaansaattamisesta (932/1974): `/akn/fi/act/statute-consolidated/1974/932/fin@`
- Asetus lääkintähuoltoa ja päivärahaa koskevan yleissopimuksen voimaansaattamisesta (864/1974): `/akn/fi/act/statute-consolidated/1974/864/fin@`
- Asetus maatalouden ammattientarkastusta koskevan yleissopimuksen voimaansaattamisesta (863/1974): `/akn/fi/act/statute-consolidated/1974/863/fin@`
- Asetus vuoden 1968 pidennetyn kansainvälisen kahvisopimuksen voimaansaattamisesta (680/1974): `/akn/fi/act/statute-consolidated/1974/680/fin@`
- Asetus kansainvälistä tekstiilikauppaa koskevan sopimuksen voimaansaattamisesta (681/1974): `/akn/fi/act/statute-consolidated/1974/681/fin@`
- Asetus Bangladeshin kansalaisten viisumivapaudesta (663/1974): `/akn/fi/act/statute-consolidated/1974/663/fin@`
-/

namespace FinnishLaw.Registry.UlkoministerioRekisteri

open FinnishLaw.Core

private def ulkoministerioRekisteriStatutesPart1 : List StatuteId := [
  Statutes.eraan_ulkoasiainhallinnon_viran,
  Statutes.mongolian_kanssa_tehdyn_1974,
  Statutes.tsekkoslovakian_kanssa_tehdyn_1974,
  Statutes.laakintahuoltoa_paivarahaa_koskevan,
  Statutes.maatalouden_ammattientarkastusta_kos,
  Statutes.vuoden_pidennetyn_kansainvalisen_1974,
  Statutes.kansainvalista_tekstiilikauppaa_kosk_1974,
  Statutes.bangladeshin_kansalaisten_viisumivap,
  Statutes.kansainvalisia_konferensseja_erityis,
  Statutes.kansainvalisia_konferensseja_erityis_1973,
  Statutes.tavaran_kansainvalisessa_tiekuljetuk_1973,
  Statutes.bulgarian_kansantasavallan_kanssa_1973,
  Statutes.bulgarian_kansantasavallan_kanssa_1973_344,
  Statutes.talousyhteison_kanssa_tehdyn_1973,
  Statutes.tavaran_kansainvalisessa_tiekuljetuk_1973_668,
  Statutes.tasavallan_norjan_kuningaskunnan,
  Statutes.tasavallan_kanadan_valilla,
  Statutes.norjan_kanssa_kaksinkertaisen,
  Statutes.italian_kanssa_tehdyn_1973,
  Statutes.kanadan_kanssa_tulon,
  Statutes.kansainvalista_tietoliikennetekokuuj_1973,
  Statutes.tavaran_kansainvalisessa_tiekuljetuk_1973_669,
  Statutes.islannin_kanssa_tulon,
  Statutes.islannin_kanssa_tulon_1973,
  Statutes.kansainvalista_tietoliikennetekokuuj_1973_119,
  Statutes.aanitteiden_valmistajien_suojaamisek,
  Statutes.tavaroiden_palvelujen_kansainvalista,
  Statutes.siviili_ilmailun_turvallisuuteen,
  Statutes.yhteistyosta_keskinaisesta_avunannos,
  Statutes.kansainvalisen_siviili_ilmailun_1973,
  Statutes.patenttihakemuksiin_liittyvia_muodol,
  Statutes.saksan_demokraattisen_tasavallan_1973_284,
  Statutes.saksan_demokraattisen_tasavallan_1973_813,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1973,
  Statutes.teknisesta_yhteistyosta_tansanian,
  Statutes.espanjan_kanssa_tehdyn_1973,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1973_1050,
  Statutes.talousyhteison_kanssa_tehdyn_1973_880,
  Statutes.romanian_kanssa_tehdyn_1973,
  Statutes.romanian_kanssa_tehdyn_1973_222,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1973_62,
  Statutes.uuden_seelannin_kansalaisten,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1972,
  Statutes.neuvostoliiton_kanssa_tehdyn_1972,
  Statutes.neuvostoliiton_kanssa_tehdyn_1972_727,
  Statutes.tanskan_kanssa_tulon,
  Statutes.tanskan_kanssa_tulon_1972,
  Statutes.itavallan_kanssa_tulon,
  Statutes.itavallan_kanssa_tulon_1972,
  Statutes.ranskan_kanssa_tulon,
  Statutes.ranskan_kanssa_tulon_1972,
  Statutes.japanin_kanssa_tulon_1972,
  Statutes.saksan_demokraattisen_tasavallan_1972,
  Statutes.ihmisten_kaupan_toisten,
  Statutes.teollismallien_kansainvalisen_luokit_1972,
  Statutes.vahingonkorvausvastuusta_ydinvoiman_1972,
  Statutes.kansainvalisen_atomienergiajarjeston,
  Statutes.kansainvalisen_atomienergiajarjeston_1972,
  Statutes.tavaroiden_tullausarvoa_koskevan,
  Statutes.neuvostoliiton_kanssa_tehdyn_1972_728,
  Statutes.unkarin_kanssa_tehdyn_1972,
  Statutes.puolan_kanssa_tehdyn_1972,
  Statutes.vuoden_kansainvalisen_vehnasopimukse,
  Statutes.unkarin_kanssa_tehdyn_1972_818,
  Statutes.puolan_kanssa_tehdyn_1972_947,
  Statutes.botswanan_kansalaisten_viisumivapaud,
  Statutes.rikoksen_johdosta_tapahtuvaa_1971,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1971,
  Statutes.virkojen_toimien_perustamisesta_1971_309,
  Statutes.matkustajien_matkatavaran_kuljetusta_1971,
  Statutes.belgian_kanssa_kaksinkertaisen,
  Statutes.belgian_kanssa_kaksinkertaisen_1971,
  Statutes.matkustajien_matkatavaran_kuljetusta_1971_815,
  Statutes.sveitsin_valaliiton_kanssa,
  Statutes.tanskan_kanssa_tulon_1971,
  Statutes.israelin_kanssa_tulon,
  Statutes.sveitsin_valaliiton_kanssa_1971,
  Statutes.matkustajien_matkatavaran_kuljetusta_1971_817,
  Statutes.tanskan_kanssa_tulon_1971_341,
  Statutes.alankomaiden_kuningaskunnan_kanssa_1971
]

private def ulkoministerioRekisteriStatutesPart2 : List StatuteId := [
  Statutes.israelin_kanssa_tulon_1971,
  Statutes.alankomaiden_kuningaskunnan_kanssa_1971_411,
  Statutes.taloudellisesta_teollisesta_teknises,
  Statutes.taloudellisesta_teollisesta_teknises_1971,
  Statutes.farmaseuttisten_valmisteiden_tuotann,
  Statutes.taloudellisesta_teollisesta_teknises_1971_274,
  Statutes.sosialististen_neuvostotasavaltojen_1971,
  Statutes.kansainvalisen_meriliikenteen_helpot_1971,
  Statutes.portugalin_kanssa_tulon,
  Statutes.alankomaiden_kanssa_tehdyn_1971,
  Statutes.ilma_alusten_laittoman_1971,
  Statutes.meriyhteyksia_vailla_olevien,
  Statutes.alankomaiden_kanssa_tehdyn_1971_814,
  Statutes.amerikan_yhdysvaltojen_kanssa_1971,
  Statutes.amerikan_yhdysvaltojen_kanssa_1971_42,
  Statutes.kansainvalista_hydrografista_jarjest,
  Statutes.syrjinnan_vastustamista_opetuksen,
  Statutes.fidzin_kansalaisten_viisumivapaudest,
  Statutes.el_salvadorin_kansalaisten,
  Statutes.costa_rican_kansalaisten,
  Statutes.kaikkinaisen_rotusyrjinnan_poistamis,
  Statutes.ulkoasiainhallinnon_viran_toimen,
  Statutes.romanian_sosialistisen_tasavallan,
  Statutes.ison_britannian_pohjois_1970,
  Statutes.ison_britannian_pohjois_1970_52,
  Statutes.irlannin_kanssa_tulon,
  Statutes.puolan_kanssa_tehdyn_1970,
  Statutes.kirjallisten_taiteellisten_teosten,
  Statutes.irlannin_kanssa_tulon_1970,
  Statutes.kansainvalisen_sokerisopimuksen_maar,
  Statutes.tyomarkkinoilla_ammatin_harjoittamis,
  Statutes.teollisoikeuden_suojelemista_koskeva_1970,
  Statutes.diplomaattisia_suhteita_koskevan,
  Statutes.taloudellisesta_teollisesta_teknises_1970,
  Statutes.taloudellisesta_teollisesta_teknises_1970_162,
  Statutes.tsekkoslovakian_kanssa_tehdyn_1970,
  Statutes.taloudellisesta_teollisesta_teknises_1970_274,
  Statutes.puolan_valisen_kansainvalisia,
  Statutes.tavarankuljetusta_rautateitse_cim,
  Statutes.sivistyksellisesta_tieteellisesta_yh,
  Statutes.tsekkoslovakian_kanssa_tehdyn_1970_819,
  Statutes.bulgarian_kanssa_tehdyn_1970,
  Statutes.tavaroiden_sijoittelua_tullitariffin,
  Statutes.puolan_valisen_kansainvalisia_1970,
  Statutes.bulgarian_kanssa_tehdyn_1970_817,
  Statutes.merenkulkijain_kansallisia_henkiloll,
  Statutes.maailman_henkisen_omaisuuden,
  Statutes.diplomaattisia_suhteita_koskevan_1970,
  Statutes.vuoden_kansainvalisen_sokerisopimuks_1970,
  Statutes.kulttuuriyleissopimuksen_voimaansaat,
  Statutes.tansanian_kansalaisten_viisumivapaud,
  Statutes.lesothon_kansalaisten_viisumivapaude,
  Statutes.kansainvalista_valuuttarahastoa_kosk_1969,
  Statutes.kansainvalista_valuuttarahastoa_kosk_1969_658,
  Statutes.suosituimmuuden_korean_demokraattise,
  Statutes.islannin_norjan_ruotsin_1969,
  Statutes.norjan_kanssa_tehdyn_1969,
  Statutes.norjan_kanssa_tehdyn_1969_574,
  Statutes.vuonna_tehdyn_kansainvalisen_1969,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1969,
  Statutes.islannin_norjan_ruotsin_1969_902,
  Statutes.islannin_norjan_ruotsin_1969_903,
  Statutes.tasavallan_hallituksen_sosialististe,
  Statutes.tansanian_yhdistyneen_tasavallan_1969,
  Statutes.ison_britannian_pohjois_1969,
  Statutes.oikeudenkaynti_muiden_asiakirjojen,
  Statutes.yhdistyneiden_kansakuntien_erityisja,
  Statutes.valtioiden_toisten_valtioiden,
  Statutes.tasavallan_sosialististen_neuvostota_1969_180,
  Statutes.valtioiden_toisten_valtioiden_1969,
  Statutes.samanlaisen_sosiaaliturvan_myontamis,
  Statutes.yksityisoikeuden_yhdenmukaistamiseks_1969,
  Statutes.neuvostoliiton_kanssa_tehdyn_1969,
  Statutes.tavarankuljetusta_rautateitse_cim_1969,
  Statutes.aavan_meren_kalastusta,
  Statutes.belgian_valisen_kansainvalista,
  Statutes.belgian_valisen_kansainvalista_1969,
  Statutes.koneiden_suojalaitteilla_varustamist,
  Statutes.teknisesta_yhteistyosta_etiopian,
  Statutes.kahvin_tuonnin_saannostelysta
]

private def ulkoministerioRekisteriStatutesPart3 : List StatuteId := [
  Statutes.norjan_kanssa_tehdyn_1969_575,
  Statutes.unkarin_kanssa_tehdyn_1969,
  Statutes.brasilian_kansalaisten_viisumivapaud,
  Statutes.svasimaan_kansalaisten_viisumivapaud,
  Statutes.jamaikan_kansalaisten_viisumivapaude,
  Statutes.iranin_kansalaisten_viisumivapaudest,
  Statutes.intian_kansalaisten_viisumivapaudest,
  Statutes.pakolaisten_oikeusasemaa_koskevan,
  Statutes.pakolaisten_oikeusasemaa_koskevan_1968,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1968,
  Statutes.unkarin_kansantasavallan_kanssa_1968,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1968_62,
  Statutes.muutoksista_lisayksista_tullitariffe,
  Statutes.ruotsin_valilla_tulon,
  Statutes.sosialististen_neuvostotasavaltain_l_1968,
  Statutes.irlannin_valisen_meri,
  Statutes.vuoden_kansainvaliseen_viljasopimuks_1968,
  Statutes.vuoden_kansainvaliseen_viljasopimuks_1968_511,
  Statutes.yksityisoikeuden_yhdenmukaistamiseks_1968,
  Statutes.tullitariffeja_kauppaa_koskevan_1968,
  Statutes.tullitariffeja_kauppaa_koskevan_1968_449,
  Statutes.espanjan_kanssa_tulon_1968,
  Statutes.saannollisen_lentoliikenteen_tariffi,
  Statutes.nuorten_henkiloiden_laakarintarkastu,
  Statutes.kansainvalisia_nayttelyja_koskevan,
  Statutes.espanjan_kanssa_tulon_1968_599,
  Statutes.romanian_valisen_kansainvalista,
  Statutes.unkarin_valisen_kansainvalista,
  Statutes.ranskan_valisen_kansainvalista,
  Statutes.avoimella_merella_kaytettavien,
  Statutes.romanian_valisen_kansainvalista_1968,
  Statutes.unkarin_valisen_kansainvalista_1968,
  Statutes.ranskan_valisen_kansainvalista_1968,
  Statutes.markkamaaraisten_sopimustullien_koro,
  Statutes.matkailuliikenteen_tullihelpotuksia,
  Statutes.luonnon_luonnonvarojen_suojelua,
  Statutes.tyovammatapauksissa_myonnettavia_etu_1968,
  Statutes.avioliitossa_olevan_naisen,
  Statutes.merimiesten_viihdytysaineistoa_koske,
  Statutes.kansainvalista_merentutkimusneuvosto,
  Statutes.kauppa_toimistotyon_terveysoloja,
  Statutes.merimiesten_viihdytysaineistoa_koske_1968,
  Statutes.matkailuliikenteen_tullihelpotuksia_1968,
  Statutes.tyollisyyspolitiikkaa_koskevan_yleis,
  Statutes.kansainvalisen_lastiviivayleissopimu,
  Statutes.trinidadin_tobagon_kansalaisten,
  Statutes.mauritiuksen_kansalaisten_viisumivap,
  Statutes.filippiinien_kansalaisten_viisumivap,
  Statutes.barbadoksen_kansalaisten_viisumivapa,
  Statutes.pakistanin_kansalaisten_viisumivapau,
  Statutes.romanian_kansalaisten_viisumivapaude,
  Statutes.ugandan_kansalaisten_viisumivapaudes,
  Statutes.lahetystojen_konsulinvirastojen_toim,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1967,
  Statutes.alankomaiden_kuningaskunnan_kanssa_1967,
  Statutes.alankomaiden_kuningaskunnan_kanssa_1967_364,
  Statutes.valtioiden_toimintaa_johtavia,
  Statutes.valtioiden_toimintaa_johtavia_1967,
  Statutes.sosialististen_neuvostotasavaltojen_1967,
  Statutes.lapsen_elatusapua_koskevien,
  Statutes.kansainvalisessa_matkustajakuljetuks,
  Statutes.kansainvalisessa_tavarankuljetuksess,
  Statutes.kansainvalisessa_matkustajakuljetuks_1967,
  Statutes.lapsen_elatusapua_koskevien_1967,
  Statutes.kansainvalisessa_tavarankuljetuksess_1967,
  Statutes.valtioiden_valista_neuvoa_1967,
  Statutes.valtioiden_valista_neuvoa_1967_366,
  Statutes.yksityisoikeuden_yhdenmukaistamiseks_1967,
  Statutes.sosialististen_neuvostotasavaltain_l_1967_331,
  Statutes.kaupallisten_ajoneuvojen_valiaikaist_1967,
  Statutes.kansainvalisen_meriliikenteen_helpot_1967,
  Statutes.kaupallisten_ajoneuvojen_valiaikaist_1967_300,
  Statutes.virallisjulkaisujen_valtioidenvalist,
  Statutes.virallisjulkaisujen_valtioidenvalist_1967,
  Statutes.vuonna_tehdyn_kansainvalisen_1967,
  Statutes.julkaisujen_kansainvalista_vaihtoa,
  Statutes.julkaisujen_kansainvalista_vaihtoa_1967,
  Statutes.vuonna_tehdyn_kansainvalisen_1967_42,
  Statutes.vuoden_huumausaineyleissopimuksen_mu_1967,
  Statutes.norsunluurannikon_kanssa_tehdyn
]

private def ulkoministerioRekisteriStatutesPart4 : List StatuteId := [
  Statutes.singaporen_kanssa_tehdyn_1967,
  Statutes.vuonna_tehdyn_kansainvalisen_1967_41,
  Statutes.bulgarian_kanssa_tehdyn_1967,
  Statutes.kansainvalisen_pikatiedotusyleissopi_1967,
  Statutes.malavin_kansalaisten_viisumivapaudes,
  Statutes.vuoden_huumausaineyleissopimuksen_ma,
  Statutes.kanadan_valisen_naiden,
  Statutes.yhdistyneen_arabitasavallan_valilla,
  Statutes.yhdistyneen_arabitasavallan_valilla_1966,
  Statutes.tasavallan_israelin_valilla,
  Statutes.kansainvalisessa_kuljetuksessa_kayte,
  Statutes.tasavallan_sosialististen_neuvostota_1966,
  Statutes.tasavallan_israelin_valilla_1966,
  Statutes.tir_tullitarkastusvihkoon_merkittyje_1966,
  Statutes.kansainvalisessa_kuljetuksessa_kayte_1966,
  Statutes.oljyn_aiheuttaman_meren_1966,
  Statutes.muutoksista_lisayksista_tullitariffe_1966,
  Statutes.tasavallan_sosialististen_neuvostota_1966_481,
  Statutes.tullitariffeja_kauppaa_koskevaan_1966,
  Statutes.ruotsin_kanssa_tehdyn_1966,
  Statutes.kansainvalisen_terveydenhoitosaannos,
  Statutes.vuoden_kansainvalisen_vehnasopimukse_1966,
  Statutes.tavaroiden_tullausarvoa_koskevan_1966,
  Statutes.israelin_kanssa_tehdyn_1966,
  Statutes.nigerian_kanssa_tehdyn_1966,
  Statutes.gambian_kanssa_tehdyn,
  Statutes.vuoden_kansainvalisen_vehnasopimukse_1966_158,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1965,
  Statutes.ihmishengen_turvallisuudesta_merella_1965,
  Statutes.tshekkoslovakian_sosialistisen_tasav_1965,
  Statutes.bulgarian_kansantasavallan_kanssa_1965,
  Statutes.kanadan_kanssa_tulon_1965,
  Statutes.kanadan_kanssa_tulon_1965_384,
  Statutes.ilma_alusten_huvialusten,
  Statutes.tanskan_kanssa_tulon_1965,
  Statutes.tanskan_kanssa_tulon_1965_12,
  Statutes.ison_britannian_pohjois_1965,
  Statutes.sosialististen_neuvostotasavaltojen_1965_226,
  Statutes.kansainvalista_jalleenrakennuspankki_1965,
  Statutes.paallysten_valiaikaista_maahantuonti,
  Statutes.kansainvalisten_paaliikennevaylien_r,
  Statutes.kansainvalista_rahoitusyhtiota_koske_1965,
  Statutes.paallysten_valiaikaista_maahantuonti_1965,
  Statutes.vuonna_tehtyjen_merialueita,
  Statutes.vuonna_tehtyjen_merialueita_1965,
  Statutes.maltan_kanssa_tehdyn_1965,
  Statutes.vuoden_huumausaineyleissopimuksen_vo,
  Statutes.nayttelyissa_messuilla_kokouksissa,
  Statutes.nayttelyissa_messuilla_kokouksissa_1964,
  Statutes.puolan_kanssa_tehtyjen,
  Statutes.matkustajien_matkatavaran_kuljetusta_1964,
  Statutes.matkustajien_matkatavaran_kuljetusta_1964_246,
  Statutes.kansainvalisen_tyojarjeston_yleisen,
  Statutes.norjan_kanssa_tehdyn_1964,
  Statutes.tir_tullitarkastusvihkoon_merkittyje_1964,
  Statutes.etela_afrikan_tasavallan_1964,
  Statutes.suostumusta_avioliittoon_vahimmaisav,
  Statutes.tavaroiden_valiaikaisen_maahantuonni,
  Statutes.kansainvalisluontoiseen_irtainten_es,
  Statutes.ammatinharjoittamisvalineiden_valiai,
  Statutes.tavaroiden_valiaikaisen_maahantuonni_1964,
  Statutes.itavallan_kanssa_tulon_1964,
  Statutes.ammatinharjoittamisvalineiden_valiai_1964,
  Statutes.kansainvalisluontoiseen_irtainten_es_1964,
  Statutes.itavallan_kanssa_tulon_1964_41,
  Statutes.sosialististen_neuvostotasavaltain_l_1964,
  Statutes.ceylonin_kanssa_tehdyn,
  Statutes.kansainvalisen_terveydenhoitosaannos_1964,
  Statutes.ruotsin_kanssa_tehdyn_1964,
  Statutes.kahvin_tuonnin_saannostelysta_1964,
  Statutes.vuonna_tehdyn_kansainvalisen_1964,
  Statutes.jugoslavian_kanssa_tehdyn_1964,
  Statutes.meksikon_kanssa_tehdyn_1964,
  Statutes.algerian_kansalaisten_viisumivapaude,
  Statutes.perun_kansalaisten_viisumivapaudesta,
  Statutes.ruotsin_kanssa_tehdyn_1963,
  Statutes.pakistanin_kanssa_tehdyn_1963,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1963,
  Statutes.kirjallisten_taiteellisten_teosten_1963,
  Statutes.kansainvalisen_atomienergiajarjeston_1963
]

private def ulkoministerioRekisteriStatutesPart5 : List StatuteId := [
  Statutes.kansainvalisen_tyojarjeston_perussaa_1963,
  Statutes.puolan_kanssa_tehdyn_1963,
  Statutes.vuonna_tehdyn_kansainvalisen_1963,
  Statutes.unkarin_kanssa_tehdyn_1963,
  Statutes.ranskan_kanssa_tehdyn_1963,
  Statutes.kansainvalisen_pikatiedotusyleissopi_1963,
  Statutes.ruotsin_kanssa_tehdyn_1963_23,
  Statutes.portugalin_kansalaisten_viisumivapau,
  Statutes.elatusavun_perimista_ulkomailla,
  Statutes.ulkomaisten_valitystuomioiden_tunnus_1962,
  Statutes.ruotsin_kanssa_tehdyn_1962,
  Statutes.yhdistyneiden_kansakuntien_erityisja_1962,
  Statutes.tasavallan_intian_tasavallan,
  Statutes.matkailuliikenteen_tullihelpotuksia_1962,
  Statutes.kaupallisten_tavaranaytteiden_ecs
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (335 statutes). -/
def ulkoministerioRekisteriStatutes : List StatuteId :=
  ulkoministerioRekisteriStatutesPart1 ++ ulkoministerioRekisteriStatutesPart2 ++ ulkoministerioRekisteriStatutesPart3 ++ ulkoministerioRekisteriStatutesPart4 ++ ulkoministerioRekisteriStatutesPart5

/-- Verbatim Finlex entry-into-force dates for flagship UM human-rights & extradition conventions:
    - UN Refugee Convention Decree (812/1968): consolidated eff. 17.11.2004
    - ICERD Racial Discrimination Convention Decree (544/1970): 16.11.1994
    - European Convention on Extradition Decree (640/1971): 24.4.2002
    - International Conferences Privileges Act (572/1973): 1.1.1992 -/
inductive UMRekisteriInstrument where
  | unRefugeeConvention1968
  | icerdConvention1970
  | euroExtradition1971
  | intlConferencePrivilegesAct1973
  deriving DecidableEq, Repr

def umRekisteriStatute : UMRekisteriInstrument → StatuteId
  | .unRefugeeConvention1968 => Statutes.pakolaisten_oikeusasemaa_koskevan
  | .icerdConvention1970 => Statutes.kaikkinaisen_rotusyrjinnan_poistamis
  | .euroExtradition1971 => Statutes.rikoksen_johdosta_tapahtuvaa_1971
  | .intlConferencePrivilegesAct1973 => Statutes.kansainvalisia_konferensseja_erityis_1973

def umRekisteriEntryDate : UMRekisteriInstrument → Date
  | .unRefugeeConvention1968 => { year := 2004, month := 11, day := 17 }
  | .icerdConvention1970 => { year := 1994, month := 11, day := 16 }
  | .euroExtradition1971 => { year := 2002, month := 4, day := 24 }
  | .intlConferencePrivilegesAct1973 => { year := 1992, month := 1, day := 1 }

def isUMRekisteriInForceOn (inst : UMRekisteriInstrument) (d : Date) : Bool :=
  decide (umRekisteriEntryDate inst ≤ d)

theorem um_rekisteri_rules_and_registry :
    ulkoministerioRekisteriStatutes.length = 335 ∧
    (umRekisteriStatute .intlConferencePrivilegesAct1973).rank = .actOfParliament ∧
    isUMRekisteriInForceOn .icerdConvention1970 { year := 1994, month := 11, day := 16 } = true ∧
    isUMRekisteriInForceOn .unRefugeeConvention1968 { year := 2004, month := 11, day := 16 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [ulkoministerioRekisteriStatutes, List.length_append]
  rfl

end FinnishLaw.Registry.UlkoministerioRekisteri
