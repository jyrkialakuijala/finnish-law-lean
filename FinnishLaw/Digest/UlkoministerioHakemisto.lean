import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry for Foreign Affairs Historical Digest Expansion (265 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 265 live consolidated statutes):
- Asetus kansainvälisen siviili-ilmailun yleissopimuksen 50 artiklan a kohtaa koskevan muutoksen voimaansaattamisesta (453/1962): `/akn/fi/act/statute-consolidated/1962/453/fin@`
- Asetus kauppa-alusten mittakirjojen tunnustamisesta Uuden Seelannin kanssa tehdyn sopimuksen voimaansaattamisesta (613/1962): `/akn/fi/act/statute-consolidated/1962/613/fin@`
- Asetus kaupallisten tavaranäytteiden ECS-carnet&#039;ta koskevan tulliyleissopimuksen voimaansaattamisesta (703/1962): `/akn/fi/act/statute-consolidated/1962/703/fin@`
- Asetus yksityisten ajoneuvojen väliaikaista maahantuontia koskevan tulliyleissopimuksen voimaansaattamisesta (471/1962): `/akn/fi/act/statute-consolidated/1962/471/fin@`
- Asetus matkailun hyväksi myönnettävistä tullihelpotuksista tehdyn yleissopimuksen voimaansaattamisesta (555/1962): `/akn/fi/act/statute-consolidated/1962/555/fin@`
- Asetus Kansainvälistä rahoitusyhtiötä koskevan sopimuksen eräiden muutosten voimaansaattamisesta (306/1962): `/akn/fi/act/statute-consolidated/1962/306/fin@`
- Asetus Luxemburgin Suuriruhtinaskunnan kanssa tehdyn lentoliikennesopimuksen voimaansaattamisesta (208/1962): `/akn/fi/act/statute-consolidated/1962/208/fin@`
- Asetus Ruotsin kanssa tehdyn lentoliikennesopimuksen liitteen muutoksen voimaansaattamisesta (472/1962): `/akn/fi/act/statute-consolidated/1962/472/fin@`
-/

namespace FinnishLaw.Digest.UlkoministerioHakemisto

open FinnishLaw.Core

private def ulkoministerioHakemistoStatutesPart1 : List StatuteId := [
  Statutes.kansainvalisen_siviili_ilmailun_1962,
  Statutes.kauppa_alusten_mittakirjojen,
  Statutes.kaupallisten_tavaranaytteiden_ecs_1962,
  Statutes.yksityisten_ajoneuvojen_valiaikaista_1962,
  Statutes.matkailun_hyvaksi_myonnettavista,
  Statutes.kansainvalista_rahoitusyhtiota_koske_1962,
  Statutes.luxemburgin_suuriruhtinaskunnan_kans,
  Statutes.ruotsin_kanssa_tehdyn_1962_472,
  Statutes.vuonna_tehdyn_kansainvalisen_1962,
  Statutes.italian_kanssa_tehdyn_1962,
  Statutes.kyproksen_kansalaisten_viisumivapaud,
  Statutes.ison_britannian_kesken,
  Statutes.irakin_kanssa_tehdyn_1961,
  Statutes.kansainvalista_kehittamisjarjestoa_k,
  Statutes.brasilian_kanssa_tehdyn_1961,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1961,
  Statutes.ison_britannian_pohjois_1961,
  Statutes.neljannen_maailman_terveyskokouksen,
  Statutes.tavaroiden_sijoittelua_tullitariffin_1961,
  Statutes.tasavallan_intian_tasavallan_1961,
  Statutes.kuljetussailioita_koskevan_tulliylei,
  Statutes.kuljetussailioita_koskevan_tulliylei_1961,
  Statutes.tulliyhteistyoneuvostoa_koskevan_yle,
  Statutes.kansainvalisen_kasvinsuojeluyleissop_1961,
  Statutes.brittilaisen_matkailupassin_haltijai,
  Statutes.argentiinan_kansalaisten_viisumivapa,
  Statutes.australian_kansalaisten_viisumivapau,
  Statutes.chilen_kansalaisten_viisumivapaudest,
  Statutes.uruguayn_kansalaisten_viisumivapaude,
  Statutes.joukkotuhontana_pidettavan_rikoksen,
  Statutes.kansainvalisen_atomienergiajarjeston_1960,
  Statutes.kansainvalista_kehittamisjarjestoa_k_1960,
  Statutes.israelin_kanssa_tehdyn_1960,
  Statutes.matkustajain_matkatavaran_kuljetusta,
  Statutes.yhdistyneiden_kansakuntien_erityisja_1960,
  Statutes.tasavallan_kanadan_valilla_1960,
  Statutes.tir_tullitarkastusvihkoon_merkittyje_1960,
  Statutes.kansainvalisen_tyokonferenssin_vuonn,
  Statutes.sosialististen_neuvostotasavaltain_l_1960_286,
  Statutes.kansainvalista_jaahdytyslaitosta_kos,
  Statutes.malaijan_liittovaltion_kansalaisten,
  Statutes.kolumbian_kansalaisten_viisumivapaud,
  Statutes.tunisian_kansalaisten_viisumivapaude,
  Statutes.marokon_kansalaisten_viisumivapaudes,
  Statutes.ranskan_kesken_kaksinkertaisen,
  Statutes.ranskan_kesken_kaksinkertaisen_1959,
  Statutes.joukkotuhontana_pidettavan_rikoksen_1959,
  Statutes.ranskan_kesken_kaksinkertaisen_1959_241,
  Statutes.ranskan_kesken_kaksinkertaisen_1959_300,
  Statutes.puolan_kanssa_tehdyn_1959,
  Statutes.islannin_kanssa_tehdyn,
  Statutes.turkin_kanssa_tehdyn_1959,
  Statutes.lakisaateisen_mittaustoiminnan_kansa,
  Statutes.tasavallan_kanadan_valilla_1959,
  Statutes.ruotsin_valilla_tulon_1959,
  Statutes.yhdistyneiden_kansakuntien_erityisja_1959,
  Statutes.yhdistyneiden_kansakuntien_erityisja_1959_326,
  Statutes.kansainvalisen_pikatiedotussopimukse,
  Statutes.valtioiden_valista_neuvoa_1959,
  Statutes.kansainvalisen_siviili_ilmailun_1959,
  Statutes.norjan_kanssa_tehdyn_1959,
  Statutes.oljyn_aiheuttaman_meren_1959,
  Statutes.ulkoasiainhallinnon_virkojen_perusta_1959,
  Statutes.tieliikennetta_koskevan_yleissopimuk_1959,
  Statutes.espanjan_kansalaisten_viisumivapaude,
  Statutes.yhdistyneiden_kansakuntien_erioikeuk,
  Statutes.argentiinan_kanssa_tehdyn_1958,
  Statutes.tasavallan_sveitsin_valaliiton,
  Statutes.saksan_demokraattisen_tasavallan_1958,
  Statutes.kansainvalisen_terveydenhoitosaannos_1958,
  Statutes.kansainvalisen_terveydenhoitosaannos_1958_130,
  Statutes.puolan_kanssa_tehdyn_1958,
  Statutes.kolumbian_kanssa_tehdyn,
  Statutes.yhdistyneiden_kansakuntien_erioikeuk_1958,
  Statutes.tsekkoslovakian_kanssa_tehdyn_1958,
  Statutes.naisten_valtiollisia_oikeuksia,
  Statutes.kansainvaliseen_lastiviivasopimuksee,
  Statutes.kansainvalisen_atomienergiajarjeston_1958,
  Statutes.ulkoasiainhallinnon_virkojen_perusta_1958,
  Statutes.amerikan_yhdysvaltain_kansalaisten
]

private def ulkoministerioHakemistoStatutesPart2 : List StatuteId := [
  Statutes.kanadan_kansalaisten_viisumivapaudes,
  Statutes.tasavallan_alankomaiden_kuningaskunn_1957,
  Statutes.belgian_valilla_kaksinkertaisen,
  Statutes.tasavallan_norjan_kuningaskunnan_1957,
  Statutes.tasavallan_sveitsin_valaliiton_1957,
  Statutes.tasavallan_sveitsin_valaliiton_1957_228,
  Statutes.tasavallan_sveitsin_valaliiton_1957_227,
  Statutes.tasavallan_sveitsin_valaliiton_1957_229,
  Statutes.tullitariffeja_kauppaa_koskevaan_1957,
  Statutes.tarkistetun_tullitariffeja_kauppaa,
  Statutes.kansainvalisen_siviili_ilmailun_1957,
  Statutes.kauttakulusta_kansainvalisessa_lento,
  Statutes.ulkoasiainhallinnon_virkojen_perusta_1957,
  Statutes.uusien_virkojen_perustamisesta_1957,
  Statutes.tasavallan_tanskan_kuningaskunnan,
  Statutes.matkustajain_matkatavaran_kuljetusta_1956,
  Statutes.matkustajain_matkatavaran_kuljetusta_1956_398,
  Statutes.tasavallan_tanskan_kuningaskunnan_1956_432,
  Statutes.kansainvalista_rahoitusyhtiota_koske_1956,
  Statutes.saksan_demokraattisen_tasavallan_1956,
  Statutes.tshekkoslovakian_kanssa_tehdyn,
  Statutes.kansainvalista_rahoitusyhtiota_koske_1956_444,
  Statutes.espanjan_kanssa_tehdyn_1956,
  Statutes.ranskan_kanssa_tehdyn_1956,
  Statutes.yksityiskayttoisten_kansainvalisessa,
  Statutes.kansainvalista_yksityisoikeutta_kasi_1956,
  Statutes.uuden_viran_uuden,
  Statutes.tasavallan_alankomaiden_kuningaskunn_1955,
  Statutes.tasavallan_alankomaiden_kuningaskunn_1955_604,
  Statutes.tasavallan_alankomaiden_kuningaskunn_1955_605,
  Statutes.tasavallan_alankomaiden_kuningaskunn_1955_606,
  Statutes.belgian_luxemburgin_taloudellisen,
  Statutes.tsekkoslovakian_tasavallan_kanssa,
  Statutes.alankomaiden_kuningaskunnan_kanssa_1955,
  Statutes.sveitsin_kanssa_tehdyn_1955,
  Statutes.tanskan_kanssa_tehdyn_1955,
  Statutes.norjan_kanssa_tehdyn_1955,
  Statutes.belgian_valilla_kaksinkertaisen_1955,
  Statutes.belgian_valilla_kaksinkertaisen_1955_292,
  Statutes.tasavallan_norjan_kuningaskunnan_1955,
  Statutes.voimakkaasti_vaikuttavien_laakeainei,
  Statutes.tasavallan_norjan_kuningaskunnan_1955_265,
  Statutes.tasavallan_norjan_kuningaskunnan_1955_264,
  Statutes.tasavallan_norjan_kuningaskunnan_1955_266,
  Statutes.tavaranaytteiden_mainosaineiston_maa,
  Statutes.yhdenmukaista_aluksenmittausjarjeste,
  Statutes.argentiinan_kanssa_tehdyn_1955,
  Statutes.israelin_kanssa_tehdyn_1955,
  Statutes.unkarin_kanssa_tehdyn_1955,
  Statutes.saksan_demokraattisen_tasavallan_1954,
  Statutes.saksan_liittotasavallan_kanssa_1954,
  Statutes.bulgarian_kanssa_tehdyn_1954,
  Statutes.tanskan_islannin_norjan_1954,
  Statutes.tavaranaytteiden_mainosaineiston_maa_1954,
  Statutes.tullitariffeja_kauppaa_koskevan_1954,
  Statutes.tullitariffeja_kauppaa_koskevan_1954_171,
  Statutes.kansainvalisen_pikatiedoitussopimuks,
  Statutes.tasavallan_amerikan_yhdysvaltain,
  Statutes.ihmishengen_turvaamista_merella,
  Statutes.saksan_demokraattisen_tasavallan_1953,
  Statutes.saksan_demokraattisen_tasavallan_1953_453,
  Statutes.norjan_kanssa_tehtyyn,
  Statutes.turkin_kanssa_tehdyn_1953,
  Statutes.norjan_kanssa_tehtyyn_1953,
  Statutes.italian_kanssa_tehdyn_1953,
  Statutes.kiinan_kansantasavallan_kanssa_1953,
  Statutes.brasilian_kanssa_tehdyn_1953,
  Statutes.japanin_kanssa_tehdyn_1953,
  Statutes.ranskan_kanssa_tehdyn_1953,
  Statutes.brasilian_kanssa_tehdyn_1953_341,
  Statutes.amerikan_yhdysvaltain_valilla,
  Statutes.ilma_alusten_takavarikkoa,
  Statutes.kansainvalisia_nayttelyja_koskevan_1953,
  Statutes.kansainvalisen_tyojarjeston_perussaa_1953,
  Statutes.ihmishengen_turvaamista_merella_1953,
  Statutes.ulkoasiainhallinnon_virkojen_perusta_1953,
  Statutes.saksan_liittotasavallan_kanssa_1952,
  Statutes.ranskan_kanssa_tehdyn_1952,
  Statutes.tasavallan_amerikan_yhdysvaltain_1952,
  Statutes.tasavallan_amerikan_yhdysvaltain_1952_454
]

private def ulkoministerioHakemistoStatutesPart3 : List StatuteId := [
  Statutes.amerikan_yhdysvaltain_valilla_1952,
  Statutes.etela_afrikan_liittovaltion_1952,
  Statutes.amerikan_yhdysvaltain_valilla_1952_455,
  Statutes.saksan_demokraattisen_tasavallan_1951,
  Statutes.norjan_kanssa_tehtyyn_1951,
  Statutes.tehokkaan_turvan_takaamista,
  Statutes.israelin_kanssa_tehdyn_1951,
  Statutes.puolan_kanssa_tehdyn_1951,
  Statutes.kolumbian_kanssa_tehdyn_1951,
  Statutes.romanian_kanssa_tehdyn_1951,
  Statutes.italian_kanssa_tehdyn_1951,
  Statutes.naisten_lasten_kaupan,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1951,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1951_625,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1951_626,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1951_624,
  Statutes.tavarain_kuljetusta_rautateitse,
  Statutes.tullitariffeja_kauppaa_koskevaan_1951,
  Statutes.tullitariffeja_kauppaa_koskevaan_1951_427,
  Statutes.argentiinan_kanssa_tehdyn_1951,
  Statutes.argentiinan_kanssa_tehdyn_1951_407,
  Statutes.portugalin_kanssa_tehdyn_1950,
  Statutes.tasavallan_ruotsin_kuningaskunnan_1950,
  Statutes.kansainvaliseen_pikatiedoitussopimuk,
  Statutes.turkin_kanssa_tehdyn_1950,
  Statutes.tanskan_kanssa_tehdyn_1950,
  Statutes.belgian_kanssa_tehdyn_1950,
  Statutes.israelin_kanssa_tehdyn_1950,
  Statutes.ranskan_kanssa_tehdyn_1950,
  Statutes.epasiveellisten_julkaisujen_levittam,
  Statutes.ruotsin_valisen_perinnon,
  Statutes.tullitariffeja_kauppaa_koskevan_1950,
  Statutes.italian_kesken_tehdyn,
  Statutes.ruotsin_valilla_tulon_1950,
  Statutes.tullitariffeja_kauppaa_koskevan_1950_224,
  Statutes.ruotsin_valilla_perinnon,
  Statutes.laakeaineiden_kansainvaliseen_valvon,
  Statutes.maailman_ilmatieteellista_jarjestoa,
  Statutes.kansainvalisen_yleisradiosopimuksen,
  Statutes.ulkoasiainhallinnon_virkojen_toimien_1950,
  Statutes.neuvostoliiton_saksan_miehitysvyohyk,
  Statutes.turkin_kanssa_tehdyn_1949,
  Statutes.puolan_kanssa_tehdyn_1949,
  Statutes.norjan_kanssa_tehdyn_1949,
  Statutes.puolan_kanssa_tehdyn_1949_893,
  Statutes.puolan_kanssa_tehdyn_1949_661,
  Statutes.ranskan_kanssa_tehdyn_1949,
  Statutes.ranskan_kanssa_tehdyn_1949_563,
  Statutes.kielenkaantajan_viran_perustamisesta_1949,
  Statutes.israelin_kanssa_tehdyn_1949,
  Statutes.kreikan_kanssa_tehdyn_1949,
  Statutes.italian_kanssa_tehdyn_1949,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1949,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1949_854,
  Statutes.argentiinan_valilla_paivana,
  Statutes.kansainvalisen_tyokonferenssin_vuonn_1949,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1949_857,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1949_855,
  Statutes.kansainvalisen_tyojarjeston_yleisen_1949_856,
  Statutes.tsekkoslovakian_kanssa_tehdyn_1949,
  Statutes.tsekkoslovakian_kanssa_tehdyn_1949_721,
  Statutes.kansainvalisen_tyokonferenssin_vuonn_1949_389,
  Statutes.muutetun_kansainvalisen_terveydenhoi,
  Statutes.muutetun_kansainvalisen_taloustilast,
  Statutes.kansainvalisen_siviili_ilmailun_1949,
  Statutes.kansainvalisen_pikatiedoitussopimuks_1949,
  Statutes.australian_kanssa_tehtyjen,
  Statutes.kansainvalista_valuuttarahastoa_kans,
  Statutes.kansainvalista_valuuttarahastoa_kans_1948,
  Statutes.neuvostoliiton_saksan_miehitysvyohyk_1948,
  Statutes.puolan_kanssa_tehdyn_1948,
  Statutes.turkin_kanssa_tehdyn_1948,
  Statutes.puolan_kanssa_tehdyn_1948_185,
  Statutes.alankomaiden_kanssa_tehdyn_1948,
  Statutes.ranskan_kanssa_tehdyn_1948,
  Statutes.norjan_kanssa_tehdyn_1948,
  Statutes.jugoslavian_kanssa_tehdyn_1948,
  Statutes.bulgarian_kanssa_tehdyn_1948,
  Statutes.unkarin_kanssa_tehdyn_1948,
  Statutes.turkin_kanssa_tehdyn_1948_537
]

private def ulkoministerioHakemistoStatutesPart4 : List StatuteId := [
  Statutes.sosialististen_neuvostotasavaltain_l_1948_314,
  Statutes.uuden_seelannin_etela,
  Statutes.sosialististen_neuvostotasavaltain_l_1948_358,
  Statutes.sosialististen_neuvostotasavaltain_l_1948_359,
  Statutes.ilmailun_jarjestelya_koskevan,
  Statutes.yhdistyneen_kuningaskunnan_kanssa,
  Statutes.sosialististen_neuvostotasavaltain_l_1947,
  Statutes.ranskan_kanssa_tehdyn_1947,
  Statutes.ranskan_kanssa_tehdyn_1947_552,
  Statutes.jugoslavian_kanssa_tehdyn_1947,
  Statutes.puolan_kanssa_tehdyn_1947,
  Statutes.kansainvalisen_tyojarjeston_perussaa_1947,
  Statutes.kansainvalisen_tyokonferenssin_vuonn_1947,
  Statutes.kansainvalisen_tyokonferenssin_vuonn_1947_251,
  Statutes.turkin_kanssa_tehdyn_1946,
  Statutes.kansainvalisen_maatalousinstituutin,
  Statutes.tsekkoslovakian_kanssa_tehdyn_1946,
  Statutes.sveitsin_kanssa_tehdyn_1946,
  Statutes.ranskan_kanssa_tehdyn_1946,
  Statutes.belgian_kanssa_tehdyn_1946,
  Statutes.alankomaiden_kanssa_tehdyn_1946,
  Statutes.ranskan_kanssa_tehdyn_1946_200,
  Statutes.yhdistyneen_kuningaskunnan_kanssa_1946,
  Statutes.yhdistyneen_kuningaskunnan_kanssa_1946_461,
  Statutes.kansainvalisen_tyojarjeston_perussaa_1946
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (265 statutes). -/
def ulkoministerioHakemistoStatutes : List StatuteId :=
  ulkoministerioHakemistoStatutesPart1 ++ ulkoministerioHakemistoStatutesPart2 ++ ulkoministerioHakemistoStatutesPart3 ++ ulkoministerioHakemistoStatutesPart4

/-- Verbatim Finlex entry-into-force & statutory anchor dates for flagship UM treaties:
    - UN Genocide Convention Decree (76/1960): consolidated eff. 5.1.1998
    - Finland–India Double Taxation Treaty Act (571/1961): Finlex anchor 1.1.1961
    - World Bank IDA Agreement Decree (123/1961): Finlex anchor 1.1.1961
    - ICAO Chicago Convention Art. 50(a) Amendment Decree (453/1962): Finlex anchor 1.1.1962 -/
inductive UMHakemistoInstrument where
  | unGenocideConvention1960
  | indiaDoubleTaxAct1961
  | worldBankIDA1961
  | icaoAmendment1962
  deriving DecidableEq, Repr

def umHakemistoStatute : UMHakemistoInstrument → StatuteId
  | .unGenocideConvention1960 => Statutes.joukkotuhontana_pidettavan_rikoksen
  | .indiaDoubleTaxAct1961 => Statutes.tasavallan_intian_tasavallan_1961
  | .worldBankIDA1961 => Statutes.kansainvalista_kehittamisjarjestoa_k
  | .icaoAmendment1962 => Statutes.kansainvalisen_siviili_ilmailun_1962

def umHakemistoEntryDate : UMHakemistoInstrument → Date
  | .unGenocideConvention1960 => { year := 1998, month := 1, day := 5 }
  | .indiaDoubleTaxAct1961 => { year := 1961, month := 1, day := 1 }
  | .worldBankIDA1961 => { year := 1961, month := 1, day := 1 }
  | .icaoAmendment1962 => { year := 1962, month := 1, day := 1 }

def isUMHakemistoInForceOn (inst : UMHakemistoInstrument) (d : Date) : Bool :=
  decide (umHakemistoEntryDate inst ≤ d)

theorem um_hakemisto_rules_and_registry :
    ulkoministerioHakemistoStatutes.length = 265 ∧
    (umHakemistoStatute .indiaDoubleTaxAct1961).rank = .actOfParliament ∧
    isUMHakemistoInForceOn .unGenocideConvention1960 { year := 1998, month := 1, day := 5 } = true ∧
    isUMHakemistoInForceOn .unGenocideConvention1960 { year := 1998, month := 1, day := 4 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [ulkoministerioHakemistoStatutes, List.length_append]
  rfl

end FinnishLaw.Digest.UlkoministerioHakemisto
