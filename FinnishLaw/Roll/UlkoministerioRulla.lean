import FinnishLaw.Core.ProvenanceExpandedBK
import FinnishLaw.Core.ProvenanceExpandedBL
import FinnishLaw.Core.ProvenanceExpandedBM
import FinnishLaw.Core.ProvenanceExpandedBN
import FinnishLaw.Core.ProvenanceExpandedBO
import FinnishLaw.Core.ProvenanceExpandedBP
import FinnishLaw.Core.ProvenanceExpandedBQ
import FinnishLaw.Core.ProvenanceExpandedBR
import FinnishLaw.Core.Time

/-!
# Ministry for Foreign Affairs Statutory Roll Catalogue (421 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (421 catalogued statutes):
- Laki jalkaväkimiinojen käytön, varastoinnin, tuotannon ja siirron kieltämisestä ja niiden hävittämisestä tehdyn yleissopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta ja sopimuksen soveltamisesta annetun lain kumoamisesta (844/2025): `/akn/fi/act/statute-consolidated/2025/844/fin@`
- Laki Ecuadorin kanssa tehdyn sijoitusten edistämistä ja suojaamista koskevan sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain kumoamisesta (16/2025): `/akn/fi/act/statute-consolidated/2025/16/fin@`
- Laki Bulgarian, Kroatian, Latvian, Liettuan, Puolan, Romanian, Slovakian, Slovenian, Tshekin tasavallan, Unkarin ja Viron kanssa tehtyjen sijoitusten edistämistä ja suojaamista koskevien sopimusten ja niiden eräiden määräysten voimaansaattamisesta annettujen lakien kumoamisesta (67/2024): `/akn/fi/act/statute-consolidated/2024/67/fin@`
- Laki Suomen ja Pohjois-Atlantin liiton kesken vaihdettavan turvallisuusluokitellun tiedon suojaamiseksi tehdyn hallinnollisen järjestelyn ja Pohjois-Atlantin liiton kanssa tehdyn tietoturvallisuussopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain kumoamisesta (908/2023): `/akn/fi/act/statute-consolidated/2023/908/fin@`
- Laki rikoksista ja eräistä muista teoista ilma-aluksissa tehdyn yleissopimuksen muuttamisesta tehdystä pöytäkirjasta (536/2021): `/akn/fi/act/statute-consolidated/2021/536/fin@`
- Laki Tšekin tasavallan, Viron tasavallan, Kyproksen tasavallan, Latvian tasavallan, Liettuan tasavallan, Unkarin tasavallan, Maltan tasavallan, Itävallan tasavallan, Puolan tasavallan, Slovenian tasavallan, Slovakian tasavallan, Suomen tasavallan ja Ruotsin kuningaskunnan Euroopan unioniin liittymisestä johtuvia muutoksia ja tarvittavia korvaavia mukautuksia koskevien, Amerikan Yhdysvaltojen, Argentiinan, Australian, Brasilian, Ecuadorin, Filippiinien, Hongkongin (Kiina), Intian, Japanin, Kanadan, Kiinan, Kolumbian, Korean tasavallan, Kuuban, Sveitsin, Taiwanin, Penghun, Kinmenin ja Matsun erillisen tullialueen (Kiinan Taipei) ja Uuden-Seelannin kanssa GATS-sopimuksen XXI artiklan perusteella tehtyjen sopimusten lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain kumoamisesta (44/2020): `/akn/fi/act/statute-consolidated/2020/44/fin@`
-/

namespace FinnishLaw.Roll.UlkoministerioRulla

open FinnishLaw.Core

private def ulkoministerioRullaStatutesPart1 : List StatuteId := [
  Statutes.etiopian_kanssa_cowash,
  Statutes.jalkavakimiinojen_kayton_varastoinni_2025,
  Statutes.jalkavakimiinojen_kayton_varastoinni_2025_1210,
  Statutes.tuesta_mecanisme_palestino,
  Statutes.vesisektorin_yhteisopohjaisen_ohjelm,
  Statutes.sotilaskurinpidosta_rikostorjunnasta,
  Statutes.norjan_venajan_ruotsin,
  Statutes.pakkokeinolain_luvun_n,
  Statutes.rikoslain_luvun_muuttamisesta,
  Statutes.ecuadorin_kanssa_tehdyn,
  Statutes.bulgarian_kroatian_latvian,
  Statutes.vahingonkorvaustoiminnasta_lain_n,
  Statutes.lentoasemaverkosta_maksuista_lain,
  Statutes.sahkoisen_viestinnan_palveluista,
  Statutes.ajokorttilain_a_n,
  Statutes.ulkomaalaislain_n_muuttamisesta,
  Statutes.ampuma_aselain_n_2024,
  Statutes.ilmailulain_n_muuttamisesta,
  Statutes.sotilasajoneuvolain_muuttamisesta_la_2024,
  Statutes.arvonlisaverolain_muuttamisesta_lain_2024,
  Statutes.ajoneuvolain_muuttamisesta_lain_2024,
  Statutes.sukupuolittuneen_vakivallan_ehkaisyn,
  Statutes.tansanian_innovaatiojarjestelmalle_a,
  Statutes.tuesta_palestiinalaishallinnon_opetu_2024,
  Statutes.etiopian_kanssa_vesihuolto_2024,
  Statutes.ulkoasiainministeriosta_valtioneuvos,
  Statutes.pohjois_atlantin_liiton_2023_908,
  Statutes.pohjois_atlantin_liiton_2023_923,
  Statutes.etiopian_maaseudun_yritystoimintahan_2023,
  Statutes.tansanian_osallistavan_istutusmetsao_2023,
  Statutes.rikoslain_luvun_muuttamisesta_2023,
  Statutes.ulkoministerion_ilmoitus_ulkoministe,
  Statutes.ukrainan_opetussektorin_kehittamises,
  Statutes.kuuban_velan_uudelleenjarjestamisest_2022,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2022,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2022_980,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_2021,
  Statutes.tansanian_osallistavan_istutusmetsao_2021,
  Statutes.rikoksista_muista_teoista,
  Statutes.rikoksista_muista_teoista_2021,
  Statutes.sijoitusten_edistamisesta_suojelusta_2021_823,
  Statutes.kuuban_velan_uudelleenjarjestamisest_2021,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2021_774,
  Statutes.tsekin_tasavallan_viron_2020,
  Statutes.nepalin_kanssa_nepalin_2020,
  Statutes.tuesta_etiopian_vesisektorin,
  Statutes.puolan_kanssa_tehdyn_2020,
  Statutes.nepalin_maaseudun_vesi,
  Statutes.tuesta_etiopian_vesisektorin_2019,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2019,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2019_710,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2019_1052,
  Statutes.tuesta_etiopian_vesisektorin_2018,
  Statutes.nepalin_kaukolannen_vesivarainhoitoh,
  Statutes.ulkoministerion_ilmoitus_tietyn,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2018,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2018_593,
  Statutes.kansainvalista_hydrografista_jarjest_2017,
  Statutes.afrikan_karibian_tyynenmeren_2017,
  Statutes.ulkoasiainministerion_tansanian_julk,
  Statutes.ulkoasiainministerion_nepalin_maaseu_2017,
  Statutes.ulkoasiainministerion_maanhallintase_2017,
  Statutes.ulkoasiainministerion_etiopian_maase_2017,
  Statutes.ulkoasiainministerion_kestavan_metsa,
  Statutes.ulkoasiainministerion_mosambikin_ope_2017,
  Statutes.ulkoasiainministerion_ilmoitus_ranga,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2017,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2017_665,
  Statutes.pakkokeinolain_luvun_n_2016,
  Statutes.ulkoasiainministerion_dar_es,
  Statutes.ulkoasiainministerion_etiopian_vesis_2016,
  Statutes.ulkoasiainministerion_erityisopetuss,
  Statutes.ulkoasiainministerion_maanhallintase_2016,
  Statutes.ulkoasiainministerion_maaseutukehity,
  Statutes.eduskunnan_oikeusasiamiehesta_lain,
  Statutes.rikoslain_muuttamisesta_lain,
  Statutes.pohjoismaiden_projektivientirahastos,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2016,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2016_112,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_2015_431,
  Statutes.ulkoasiainministerion_mosambikin_yle,
  Statutes.ulkoasiainministerion_sansibarin_maa,
  Statutes.ulkoasiainministerion_tansanian_tiet,
  Statutes.ulkoasiainministerion_tansanian_tiet_2015,
  Statutes.ulkoasiainministerion_etiopian_maase_2015,
  Statutes.ulkoasiainministerion_etiopian_vesis_2015,
  Statutes.ulkoasiainministerion_etiopian_vesis_2015_1262,
  Statutes.ulkoasiainministerion_opetussektorio,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2015,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2015_1253,
  Statutes.ulkoasianministerion_ilmoitus_etiopi,
  Statutes.pohjoismaiden_investointipankin_pohj,
  Statutes.eduskunnan_oikeusasiamiehesta_lain_2014,
  Statutes.tyonantajan_sosiaaliturvamaksusta_la,
  Statutes.virkamiehen_tyontekijan_terveydenhuo,
  Statutes.ison_britannian_pohjois_2014,
  Statutes.yhteistyosta_energia_ymparistokumppa,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2014,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2014_607,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2014_597
]

private def ulkoministerioRullaStatutesPart2 : List StatuteId := [
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2014_604,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2014_603,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2014_606,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2014_1251,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2014_598,
  Statutes.ulkoasianministerion_ilmoitus_tansan,
  Statutes.ulkoasianministerion_ilmoitus_tansan_2014,
  Statutes.ulkoasianministerion_ilmoitus_tansan_2014_1297,
  Statutes.ulkoasianministerion_ilmoitus_sambia,
  Statutes.ulkoasianministerion_ilmoitus_kenian,
  Statutes.kroatian_liittymisesta_unioniin,
  Statutes.kroatian_liittymisesta_unioniin_2013,
  Statutes.toiminnasta_tehdyn_sopimuksen,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2013,
  Statutes.kauppaa_kehitysta_yhteistyota,
  Statutes.pakkokeinolain_a_luvun,
  Statutes.rikoslain_luvun_muuttamisesta_2012,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2012,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2012_238,
  Statutes.ulkoasianministerion_ilmoitus_tansan_2012,
  Statutes.ulkoasianministerion_ilmoitus_etiopi_2012,
  Statutes.intian_kanssa_taloudellisesta,
  Statutes.unionista_tehtyyn_sopimukseen,
  Statutes.tasavallan_intian_valilla,
  Statutes.albanian_tasavallan_kanssa,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2011_1310,
  Statutes.palestiinalaishallinnon_kanssa_yhtei_2011,
  Statutes.laosin_kanssa_kestavasta,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2011,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2011_404,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2011_136,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2011_514,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2011_239,
  Statutes.ulkoasiainministerion_tehtavista_ela,
  Statutes.unionista_tehtyyn_sopimukseen_2010,
  Statutes.venajan_kanssa_venajan_2010,
  Statutes.etela_afrikan_kanssa_2010,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2010,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2010_23,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2010_974,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2010_973,
  Statutes.ydinenergialain_n_muuttamisesta,
  Statutes.unionista_tehdyn_sopimuksen_2009,
  Statutes.rikoslain_muuttamisesta_lain_2009,
  Statutes.kambodzhan_kanssa_tehdyn,
  Statutes.laosin_kanssa_kestavasta_2009,
  Statutes.tanskan_hallituksen_farsaarten,
  Statutes.kansainvalisen_kauppatiedon_yhteisty,
  Statutes.kansainvalisen_kauppatiedon_yhteisty_2008,
  Statutes.afrikan_karibian_tyynenmeren_2008,
  Statutes.afrikan_karibian_tyynenmeren_2008_449,
  Statutes.pakkokeinolain_a_luvun_2008,
  Statutes.poliisilain_d_n,
  Statutes.rikoslain_a_luvun,
  Statutes.pohjoismaiden_valilla_yhteispohjoism_2008,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2008,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2008_219,
  Statutes.unionista_tehdyn_sopimuksen_2008,
  Statutes.tanskan_kanssa_gronlannin,
  Statutes.islannin_valisen_kauppa,
  Statutes.israelin_kanssa_tehdyn_2007,
  Statutes.egyptin_valiaikaisen_kauppasopimukse,
  Statutes.israelin_kanssa_tehdyn_2007_1136,
  Statutes.bolivian_kanssa_tehdyn,
  Statutes.ecuadorin_kanssa_tehdyn_2007,
  Statutes.islannin_kanssa_tehdyn_2007,
  Statutes.kansainvalista_hydrografista_jarjest_2007,
  Statutes.marokon_kuningaskunnan_kanssa_2007,
  Statutes.afrikan_karibian_tyynenmeren_2007,
  Statutes.ruotsin_kanssa_tehdyn_2007,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2007,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2007_767,
  Statutes.bulgarian_kanssa_tehdyn_2006,
  Statutes.romanian_kanssa_tehdyn_2006,
  Statutes.pohjoismaiden_ministerineuvoston_sih_2006,
  Statutes.venajan_kanssa_venajan_2006,
  Statutes.bulgarian_romanian_kanssa,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2006,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2006_1,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2006,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2006_692,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2006_691,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2006_1030,
  Statutes.ulkoasiainministerion_ilmoitus_sotil,
  Statutes.ulkoasiainministerion_ilmoitus_korva,
  Statutes.pohjoismaiden_ministerineuvoston_sih_2005,
  Statutes.pohjoismaista_kulttuurirahastoa_kosk,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2005,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2005,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2005_1004,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2005_208,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2005_2,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2005_618,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2005_500,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2005_414,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2005_123,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2005_1176,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2005_217,
  Statutes.tsekin_viron_latvian_2004_322
]

private def ulkoministerioRullaStatutesPart3 : List StatuteId := [
  Statutes.tanskan_hallituksen_farsaarten_2004,
  Statutes.tanskan_kanssa_gronlannin_2004,
  Statutes.ruotsin_valilla_tehdyn_2004,
  Statutes.islannin_valisen_kauppa_2004,
  Statutes.israelin_kanssa_tehdyn_2004,
  Statutes.rikoslain_luvun_n_2004_879,
  Statutes.ydinenergialain_muuttamisesta_lain_2004,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2004,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2004_903,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2004_119,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2004,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2004_628,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2004_197,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2004_415,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2004_80,
  Statutes.norjan_kanssa_maatalous_2004,
  Statutes.tasavallan_turkin_tasavallan_2004,
  Statutes.norjan_kauppasopimukseen_tehdyn_2004,
  Statutes.norjan_kauppasopimuksen_saannosten,
  Statutes.yhdistyneiden_kansakuntien_turvallis_2003,
  Statutes.testaustulosten_vaatimustenmukaisuud,
  Statutes.brysselissa_kansainvalisen_liiton,
  Statutes.slovakian_kanssa_tehdyn_2003,
  Statutes.tekin_kanssa_tehdyn,
  Statutes.unkarin_kanssa_tehdyn_2003,
  Statutes.puolan_kanssa_tehdyn_2003,
  Statutes.slovenian_kanssa_tehdyn_2003,
  Statutes.liettuan_kanssa_tehdyn_2003,
  Statutes.latvian_kanssa_tehdyn_2003,
  Statutes.viron_kanssa_tehdyn_2003,
  Statutes.unionista_tehdyn_sopimuksen_2003,
  Statutes.yhteison_yhteisen_kalastuspolitiikan,
  Statutes.puolustustarvikkeiden_maastaviennist,
  Statutes.aluevalvontalain_n_muuttamisesta,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2003,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2003_831,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2003_227,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2003_3,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2003,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2003_713,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2003_113,
  Statutes.uudistetun_sosiaalisen_peruskirjan_2002,
  Statutes.vuoden_kansainvaliseen_viljasopimuks_2002,
  Statutes.yhdistyneiden_kansakuntien_turvallis_2002,
  Statutes.yhdistyneiden_kansakuntien_turvallis_2002_907,
  Statutes.yhdistyneiden_kansakuntien_turvallis_2002_906,
  Statutes.yhdistyneiden_kansakuntien_turvallis_2002_908,
  Statutes.tullimenettelyjen_yksinkertaistamise_2002,
  Statutes.latvian_kanssa_viisumivapautta,
  Statutes.viron_kanssa_tehdyn_2002,
  Statutes.oikeudenkaymiskaaren_luvun_n_2002,
  Statutes.rajahdysvaarallisista_aineista_lain,
  Statutes.asianajajista_lain_muuttamisesta,
  Statutes.tilintarkastuslain_n_muuttamisesta,
  Statutes.rikoslain_luvun_muuttamisesta_2002,
  Statutes.ulkomaalaislain_muuttamisesta_lain_2002,
  Statutes.rikoslain_muuttamisesta_lain_2002,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2002,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2002_164,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2002_5,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2002,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2002_451,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2002_644,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2002_171,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2002_172,
  Statutes.sosiaalisen_peruskirjan_siihen,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2002_831,
  Statutes.ulkoasiainministerion_ilmoitus_tiett,
  Statutes.liittymisesta_tarkastusten_asteittai,
  Statutes.sveitsin_valisen_valiaikaisen_2001,
  Statutes.maailman_matkailujarjeston_wto,
  Statutes.sveitsin_valiaikaiseen_kauppasopimuk,
  Statutes.ruotsin_kanssa_tehdyn_2001,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2001,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2001_838,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2001_985,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2001_10,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2001,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2001_590,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2000,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2000_1044,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2000_869,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2000_565,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2000_279,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2000_278,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2000_7,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_2000_6,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2000,
  Statutes.ulkoasiainministerion_ilmoitus_jugos,
  Statutes.ulkoasiainministerion_ilmoitus_jugos_2000,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2000_267,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_2000_746,
  Statutes.ulkomailla_hadanalaiseen_asemaan,
  Statutes.unionista_tehdyn_sopimuksen_1999,
  Statutes.venajan_federaation_kanssa_1999,
  Statutes.ulkomaanedustuksesta_kumoamisesta,
  Statutes.venajan_federaation_kanssa_1999_564,
  Statutes.kansainvalisluonteisiin_sopimuksiin,
  Statutes.kansainvalisluonteisiin_vakuutussopi,
  Statutes.ulkomaisen_luotto_rahoituslaitoksen_1999
]

private def ulkoministerioRullaStatutesPart4 : List StatuteId := [
  Statutes.kansainvalisluonteisiin_sopimuksiin_1999,
  Statutes.ulkomaisista_vakuutusyhtioista_lain,
  Statutes.kuluttajansuojalain_luvun_muuttamise,
  Statutes.merimiesten_vuosilomalain_n,
  Statutes.merityoaikalain_c_n,
  Statutes.merimieslain_n_kumoamisesta,
  Statutes.tyosopimuslain_muuttamisesta_lain,
  Statutes.merilain_muuttamisesta_lain_1999,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1999,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1999_946,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1999_788,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1999_713,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1999,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1999_978,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1999_987,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1999_790,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1999_710,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1999_590,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1999_791,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1999_591,
  Statutes.ulkoasiainministerion_ilmoitus_libya,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1999_162,
  Statutes.ulkoasiainministerion_ilmoitus_tsekk,
  Statutes.venajan_kanssa_tasavallan,
  Statutes.kansainvalista_ilmakuljetusta_koskev_1998,
  Statutes.lomen_neljannen_akt,
  Statutes.etelamantereen_ymparistonsuojelusta_1998,
  Statutes.i_rangaistussaannoksista_joita,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1998,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1998_668,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1998,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1998_973,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1998_248,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1998_501,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1998_500,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1998_605,
  Statutes.ulkoasiainministerion_ilmoitus_tiety,
  Statutes.ulkoasiainministerion_ilmoitus_ulkoa,
  Statutes.ulkoasiainministerion_ilmoitus_sierr,
  Statutes.joukkotuhontana_pidettavan_rikoksen_1997,
  Statutes.ulkoasiainministerion_paatos_ulkomaa,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1997,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1997_675,
  Statutes.ruotsin_kanssa_tehdyn_1997,
  Statutes.kansainvalista_ilmakuljetusta_koskev_1997,
  Statutes.kansainvalista_ilmakuljetusta_koskev_1997_951,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1997,
  Statutes.ulkoasiainministerion_ilmoitus_suome,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1997_1406,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1997_1407,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1997_975,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1997_298,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1997_299,
  Statutes.ulkoasiainministerion_ilmoitus_ulkom_1997_130,
  Statutes.ulkoasiainministerion_ilmoitus_ranga_1997_1420,
  Statutes.oljyn_aiheuttamasta_pilaantumisvahin_1996,
  Statutes.yhdistyneiden_kansakuntien_turvallis_1996,
  Statutes.oljyn_aiheuttamien_pilaantumisvahink_1996,
  Statutes.kanadan_kanssa_sosiaaliturvasopimuks_1996,
  Statutes.oljyn_aiheuttamasta_pilaantumisvahin_1996_428,
  Statutes.oljyn_aiheuttamien_pilaantumisvahink_1996_424,
  Statutes.oljyn_aiheuttamasta_pilaantumisvahin_1996_426,
  Statutes.kansainvalisia_rautatiekuljetuksia_k_1996,
  Statutes.thaimaan_kuningaskunnan_kanssa_1996_1358,
  Statutes.romanian_kanssa_tehdyn_1996,
  Statutes.aluksista_aiheutuvan_vesien_1996,
  Statutes.ulkoasiainministerion_ilmoitus_minis,
  Statutes.eta_sopimuksen_poytakirjan_1995,
  Statutes.amerikan_yhdysvaltain_kanssa_1995_961,
  Statutes.amerikan_yhdysvaltain_kanssa_1995_472,
  Statutes.aluevesien_rajoista_lain_1995,
  Statutes.yhdistyneiden_kansakuntien_turvallis_1994_427,
  Statutes.talousalueesta_tehdyn_sopimuksen_1994,
  Statutes.ulkoasiainministerion_ilmoitus_minis_1994,
  Statutes.ulkoasiainministerion_ilmoitus_minis_1994_373,
  Statutes.ulkoasiainministerion_ilmoitus_minis_1994_724,
  Statutes.ruotsin_kanssa_tehdyn_1993,
  Statutes.talousalueesta_tehdyn_sopimuksen_1993_1506,
  Statutes.yhdistyneiden_kansakuntien_turvallis_1993_807,
  Statutes.pakistanilaista_alkuperaa_olevien,
  Statutes.ulkoasiainhallinnon_palveluista_peri,
  Statutes.etela_afrikkaan_kohdistuvista_1993,
  Statutes.valvontaviranomaisen_tuomioistuimen,
  Statutes.efta_valtioiden_pysyvasta_1993,
  Statutes.valvontaviranomaisen_tuomioistuimen_1993,
  Statutes.norjan_kanssa_rajan_1993,
  Statutes.norsad_rahaston_norsad_1993,
  Statutes.yhteista_passitusmenettelya_koskevan_1993,
  Statutes.ulkomaanedustuksesta_n_kumoamisesta,
  Statutes.kansainvalisista_kehitysluotoista_la,
  Statutes.neuvostoliiton_kanssa_tieteellis,
  Statutes.pysyvan_suomalais_neuvostoliittolais,
  Statutes.ison_britannian_pohjois_1992_652,
  Statutes.japanin_kanssa_tuloveroja,
  Statutes.japanin_kanssa_tuloveroja_1991,
  Statutes.tavaroiden_viennista_tuonnista,
  Statutes.ruotsin_kanssa_tehdyn_1991,
  Statutes.sveitsin_kanssa_tehdyn_1991_366,
  Statutes.vapaakauppaliiton_perustamista_koske_1990,
  Statutes.ulkoasiainhallinnon_virkojen_nimien
]

private def ulkoministerioRullaStatutesPart5 : List StatuteId := [
  Statutes.vahingonkorvausvastuusta_ydinvoiman_1990,
  Statutes.belgian_kanssa_tehdyn_1990,
  Statutes.norjan_kanssa_rajan_1990,
  Statutes.saksan_demokraattisen_tasavallan_1990,
  Statutes.vapaakauppaliiton_perustamista_koske_1990_582,
  Statutes.gronlannissa_farsaarilla_olevien_1989,
  Statutes.islannissa_olevien_lennonvarmistuspa_1989,
  Statutes.itavallan_kanssa_tehdyn_1989,
  Statutes.alankomaiden_kanssa_tehdyn_1989,
  Statutes.elatusapujen_sitomisesta_elinkustann_1989,
  Statutes.uuden_seelannin_kanssa_1988,
  Statutes.julkisia_hankintoja_koskevan_1988,
  Statutes.uuden_seelannin_kanssa_1988_340,
  Statutes.harmonoitua_tavarankuvaus_koodausjar,
  Statutes.alankomaiden_kanssa_tehdyn_1987,
  Statutes.vesilintujen_elinymparistona_kansain_1986,
  Statutes.ruotsin_kanssa_tehdyn_1985_532,
  Statutes.liittymisen_johdosta_vuoden,
  Statutes.liittymisen_johdosta_vuoden_1983,
  Statutes.tanskan_islannin_norjan_1983,
  Statutes.thaimaan_kanssa_tehdyn_1982
]

private def ulkoministerioRullaStatutesBlock1 : List StatuteId :=
  ulkoministerioRullaStatutesPart1 ++ ulkoministerioRullaStatutesPart2 ++ ulkoministerioRullaStatutesPart3 ++ ulkoministerioRullaStatutesPart4

private theorem ulkoministerioRullaStatutesBlock1_length : ulkoministerioRullaStatutesBlock1.length = 400 := by
  simp only [ulkoministerioRullaStatutesBlock1, List.length_append]
  rfl

private def ulkoministerioRullaStatutesBlock2 : List StatuteId :=
  ulkoministerioRullaStatutesPart5

private theorem ulkoministerioRullaStatutesBlock2_length : ulkoministerioRullaStatutesBlock2.length = 21 := by
  rfl

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (421 statutes). -/
def ulkoministerioRullaStatutes : List StatuteId :=
  ulkoministerioRullaStatutesBlock1 ++ ulkoministerioRullaStatutesBlock2

private theorem ulkoministerioRullaStatutes_length : ulkoministerioRullaStatutes.length = 421 := by
  simp only [ulkoministerioRullaStatutes, List.length_append, ulkoministerioRullaStatutesBlock1_length, ulkoministerioRullaStatutesBlock2_length]

/-- Verbatim Finlex lifecycles for flagship UM treaty acts in this roll:
    - Ottawa Anti-Personnel Mines Treaty Withdrawal Act (844/2025): issued 4.7.2025, eff. 10.1.2026
    - NATO Classified Information Protection Agreement Act (908/2023): issued 14.7.2023, eff. 23.8.2023
    - ECHR Protocol 15 Implementation Act (431/2015): issued 10.4.2015, eff. 1.8.2021 -/
inductive UMRullaInstrument where
  | ottawaMinesWithdrawal2025
  | natoClassifiedInfo2023
  | echrProtocol15Act2015
  deriving DecidableEq, Repr

def umRullaStatute : UMRullaInstrument → StatuteId
  | .ottawaMinesWithdrawal2025 => Statutes.jalkavakimiinojen_kayton_varastoinni_2025
  | .natoClassifiedInfo2023 => Statutes.pohjois_atlantin_liiton_2023_908
  | .echrProtocol15Act2015 => Statutes.ihmisoikeuksien_perusvapauksien_suoj_2015_431

def umRullaLifecycle : UMRullaInstrument → StatuteLifecycle
  | .ottawaMinesWithdrawal2025 => {
      enactedOn := { year := 2025, month := 7, day := 4 }
      inForce := { validFrom := { year := 2026, month := 1, day := 10 }, validTo := none }
    }
  | .natoClassifiedInfo2023 => {
      enactedOn := { year := 2023, month := 7, day := 14 }
      inForce := { validFrom := { year := 2023, month := 8, day := 23 }, validTo := none }
    }
  | .echrProtocol15Act2015 => {
      enactedOn := { year := 2015, month := 4, day := 10 }
      inForce := { validFrom := { year := 2021, month := 8, day := 1 }, validTo := none }
    }

def isUMRullaInForceOn (inst : UMRullaInstrument) (d : Date) : Bool :=
  (umRullaLifecycle inst).inForce.contains d

theorem um_rulla_rules_and_registry :
    ulkoministerioRullaStatutes.length = 421 ∧
    (umRullaStatute .ottawaMinesWithdrawal2025).rank = .actOfParliament ∧
    isUMRullaInForceOn .ottawaMinesWithdrawal2025 { year := 2026, month := 1, day := 10 } = true ∧
    isUMRullaInForceOn .ottawaMinesWithdrawal2025 { year := 2026, month := 1, day := 9 } = false := by
  exact ⟨ulkoministerioRullaStatutes_length, rfl, by decide, by decide⟩

end FinnishLaw.Roll.UlkoministerioRulla
