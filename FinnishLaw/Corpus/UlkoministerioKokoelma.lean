import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry for Foreign Affairs Consolidated Corpus Expansion (333 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 333 live consolidated statutes):
- Valtioneuvoston asetus Hondurasin maaseudun sähköistämiseen tarkoitettua korkotukiluottohanketta varten Suomen tasavallan hallituksen, Hondurasin tasavallan hallituksen ja Keski-Amerikan alueellisen kehityspankin välillä tehdyn yhteistyösopimuksen voimaansaattamisesta (742/2012): `/akn/fi/act/statute-consolidated/2012/742/fin@`
- Valtioneuvoston asetus Afrikan Unionin kanssa Suomen tuesta AU Mediation Support Capacity 2012-2014 -hankkeelle tehdyn sopimuksen voimaansaattamisesta (685/2012): `/akn/fi/act/statute-consolidated/2012/685/fin@`
- Valtioneuvoston asetus Palestiinalaishallinnon kanssa Suomen tuesta maanhallinnan kehittämiseksi tehdyn sopimuksen voimaansaattamisesta (413/2012): `/akn/fi/act/statute-consolidated/2012/413/fin@`
- Laki Euroopan yhteisöjen ja niiden jäsenvaltioiden sekä Serbian tasavallan välisen vakautus- ja assosiaatiosopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (1061/2011): `/akn/fi/act/statute-consolidated/2011/1061/fin@20120362`
- Tasavallan presidentin asetus Palestiinalaishallinnon kanssa Suomen tuesta palestiinalaishallinnolle Mécanisme Palestino Europeen de Gestion et d´Aide Socio-economique (PEGASE)-mekanismin ohjelman `Supporting Palestinian Public Administration and Services´ kautta tehdyn sopimuksen voimaansaattamisesta (670/2011): `/akn/fi/act/statute-consolidated/2011/670/fin@`
- Tasavallan presidentin asetus Nepalin kanssa sijoitusten edistämisestä ja suojaamisesta tehdyn sopimuksen voimaansaattamisesta ja sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (54/2011): `/akn/fi/act/statute-consolidated/2011/54/fin@`
- Tasavallan presidentin asetus Palestiinalaishallinnon kanssa Suomen tuesta palestiinalaishallinnolle Mécanisme Palestino Europeen de Gestion et d´Aide Socio-economique (PEGASE)-mekanismin ohjelman `Vulnerable Palestinian Families´ kautta tehdyn sopimuksen voimaansaattamisesta (669/2011): `/akn/fi/act/statute-consolidated/2011/669/fin@`
- Tasavallan presidentin asetus Suomen tasavallan hallituksen ja Vaarallisten ja muiden jätteiden ympäristöllisesti kestävän käsittelyn Afrikka-instituutin välisen yhteistyöstä alueellisessa Basel keskuksen tukiohjelmassa tehdyn sopimuksen voimaansaattamisesta (85/2011): `/akn/fi/act/statute-consolidated/2011/85/fin@`
-/

namespace FinnishLaw.Corpus.UlkoministerioKokoelma

open FinnishLaw.Core

private def ulkoministerioKokoelmaStatutesPart1 : List StatuteId := [
  Statutes.hondurasin_maaseudun_sahkoistamiseen,
  Statutes.afrikan_kanssa_tuesta,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2012,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2011,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2011,
  Statutes.nepalin_kanssa_sijoitusten,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2011_669,
  Statutes.tasavallan_hallituksen_vaarallisten,
  Statutes.bulgarian_tasavallan_romanian,
  Statutes.viktoria_jarven_valuma_2011,
  Statutes.indonesian_kanssa_yhteistyosta,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2011_155,
  Statutes.cariforum_valtioiden_yhteison,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2010,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2010_261,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2009,
  Statutes.yhdistyneiden_kansakuntien_valilla_2009,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2009_179,
  Statutes.erityistuomioistuimen_tuomioiden_sie,
  Statutes.ranskan_kanssa_tshadissa,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2009_109,
  Statutes.espanjan_kanssa_turvallisuusluokitel_2009,
  Statutes.montenegron_kanssa_sijoitusten_2009,
  Statutes.afrikan_kanssa_tuesta_2009,
  Statutes.kenian_kanssa_sijoitusten,
  Statutes.ihmisoikeuksien_ihmisarvon_suojaamis_2009,
  Statutes.panaman_kanssa_sijoitusten_2009,
  Statutes.nepalin_kanssa_sijoitusten_2009,
  Statutes.bulgarian_kanssa_turvallisuusluokite,
  Statutes.mongolian_kanssa_sijoitusten_2008,
  Statutes.slovenian_kanssa_turvallisuusluokite_2008,
  Statutes.valko_venajan_kanssa_2008_141,
  Statutes.latvian_kanssa_turvallisuusluokitell_2008,
  Statutes.italian_kanssa_turvallisuusluokitell_2008,
  Statutes.mauritiuksen_kanssa_sijoitusten_2008,
  Statutes.bulgarian_kanssa_turvallisuusluokite_2008,
  Statutes.tsekin_kanssa_turvallisuusluokitellu,
  Statutes.dominikaanisen_tasavallan_kanssa,
  Statutes.algerian_kanssa_tehdyn,
  Statutes.indonesian_kanssa_sijoitusten_2007,
  Statutes.armenian_kanssa_tehdyn,
  Statutes.yhteistyosta_astrofysiikan_alalla,
  Statutes.slovakian_kanssa_turvallisuusluokite_2007,
  Statutes.kazakstanin_kanssa_sijoitusten_2007,
  Statutes.jordanian_kanssa_sijoitusten_2007,
  Statutes.amerikan_yhdysvaltain_kanssa_2007,
  Statutes.kansainvalisen_merenpohjajarjeston_e_2007,
  Statutes.georgian_kanssa_sijoitusten_2007,
  Statutes.etiopian_kanssa_sijoitusten_2007,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2007,
  Statutes.sambian_kanssa_sijoitusten,
  Statutes.yhdistyneiden_kansakuntien_valilla_2006_968,
  Statutes.bulgarian_romanian_liittymisesta,
  Statutes.algerian_kanssa_tehdyn_2006,
  Statutes.algerian_demokraattisen_kansantasava,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2006,
  Statutes.kiinan_kansantasavallan_kanssa_2006,
  Statutes.pohjoismaiden_valilla_paasysta_2006,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_2006,
  Statutes.nigerian_liittotasavallan_kanssa,
  Statutes.guatemalan_tasavallan_kanssa,
  Statutes.armenian_tasavallan_kanssa,
  Statutes.kansainvalisen_merioikeustuomioistui_2006,
  Statutes.bulgarian_romanian_liittymisesta_2006,
  Statutes.bosnia_hertsegovinan_kanssa,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2005,
  Statutes.chilen_kanssa_diplomaattisen,
  Statutes.yhteison_sen_jasenvaltioiden_2005,
  Statutes.pohjois_atlantin_sopimuksen_2005_490,
  Statutes.egyptin_arabitasavallan_kanssa,
  Statutes.azerbaidzhanin_tasavallan_kanssa,
  Statutes.mosambikin_kanssa_sijoitusten,
  Statutes.ukrainan_kanssa_sijoitusten,
  Statutes.korvausvaatimuksista_luopumisesta_kr,
  Statutes.athene_jarjestelmalle_myonnettavista_2004,
  Statutes.tunisian_diplomaattipassin_haltijoid,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2004,
  Statutes.yhteison_sen_jasenvaltioiden_2004,
  Statutes.egyptin_kanssa_tehdyn,
  Statutes.tiedon_saannista_yleison_2004_767
]

private def ulkoministerioKokoelmaStatutesPart2 : List StatuteId := [
  Statutes.kulttuuriomaisuuden_suojelemista_ase_2004,
  Statutes.kemiallisten_aseiden_kieltojarjeston_2004,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_2004,
  Statutes.egyptin_arabitasavallan_kanssa_2004,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_2004_961,
  Statutes.kansainvalisen_rikostuomioistuimen_e_2004,
  Statutes.yhteison_sen_jasenvaltioiden_2004_67,
  Statutes.libanonin_kanssa_tehdyn_2004,
  Statutes.algerian_kanssa_tehdyn_2004,
  Statutes.pakolaisten_oikeusasemaa_yleissopimu_2004,
  Statutes.astrofysiikan_yhteistyosopimuksen_la,
  Statutes.afrikan_sarven_alueen,
  Statutes.nicaraguan_tasavallan_kanssa,
  Statutes.yhdistyneiden_kansakuntien_valilla_2003_631,
  Statutes.el_salvadorin_kanssa,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2003,
  Statutes.iranin_islamilaisen_tasavallan,
  Statutes.azerbaidzhanin_tasavallan_kanssa_2003,
  Statutes.kirgisian_tasavallan_kanssa_2003,
  Statutes.namibian_tasavallan_kanssa_2003,
  Statutes.intian_tasavallan_kanssa,
  Statutes.egyptin_kanssa_tehdyn_2003,
  Statutes.bosnia_hertsegovinan_kanssa_2003,
  Statutes.kansainvalista_ilmakuljetusta_koskev,
  Statutes.yhteison_sen_jasenvaltioiden_2002,
  Statutes.afrikan_karibian_tyynenmeren_2002,
  Statutes.venajan_kanssa_rajanylityspaikkojen_2002,
  Statutes.korkea_asteen_koulutusta_2002,
  Statutes.vuoden_itameren_alueen_2002,
  Statutes.marokon_kanssa_tehdyn_2002,
  Statutes.ilmastonmuutosta_koskevan_yhdistynei_2002,
  Statutes.merenkulkijoiden_koulutusta_patevyys_2002,
  Statutes.ariane_kantoraketin_tuotantojulistuk,
  Statutes.lapsen_oikeuksien_yleissopimuksen_2002,
  Statutes.uudistetun_sosiaalisen_peruskirjan,
  Statutes.avoin_taivas_sopimuksen_2002,
  Statutes.jordanian_kanssa_tehdyn,
  Statutes.hajallaan_olevien_kalakantojen_2001,
  Statutes.yhdistyneiden_kansakuntien_kaikkinai,
  Statutes.bosnia_hertsegovinan_kanssa_2001,
  Statutes.bosnia_hertsegovinan_kanssa_2001_746,
  Statutes.slovakian_kanssa_yhteistyosta_2001,
  Statutes.muovailtavien_rajahteiden_merkitsemi_2001,
  Statutes.lahjontaa_koskevan_siviilioikeudelli_2001,
  Statutes.etela_afrikan_tasavallan_2001,
  Statutes.norjan_ruotsin_valilla_2001,
  Statutes.taydellisesta_ydinkoekiellosta_tehdy_2001,
  Statutes.yhteison_sen_jasenvaltioiden_2001,
  Statutes.pohjoismaiden_valilla_valtioiden_2001,
  Statutes.makedonian_kanssa_tehdyn_2001,
  Statutes.tansanian_kanssa_tehdyn_2001,
  Statutes.uusien_kasvilajikkeiden_suojaamista_2001,
  Statutes.itavallan_tasavallan_belgian,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2000,
  Statutes.meksikon_kanssa_tehdyn_2000,
  Statutes.libanonin_kanssa_tehdyn_2000,
  Statutes.libanonin_kanssa_tehdyn_2000_9,
  Statutes.kaikkinaisen_naisten_syrjinnan,
  Statutes.israelin_kanssa_tehdyn_2000,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2000_969,
  Statutes.pohjoismaiden_valilla_paasysta_2000,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2000_967,
  Statutes.bulgarian_kanssa_tehdyn,
  Statutes.lepakoiden_suojelusta_tehdyn_2000,
  Statutes.marokon_kanssa_tehdyn_2000_493,
  Statutes.afrikan_euraasian_muuttavien,
  Statutes.vuoden_itameren_alueen_2000,
  Statutes.viron_kanssa_yhteistyosta,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2021,
  Statutes.latvian_tasavallan_liettuan,
  Statutes.itavallan_ruotsin_liittymisesta_1999,
  Statutes.itavallan_ruotsin_liittymisesta_1999_395,
  Statutes.itavallan_ruotsin_liittymisesta_1999_399,
  Statutes.unionista_tehdyn_sopimuksen,
  Statutes.varastetuista_laittomasti_maasta,
  Statutes.kulttuuriomaisuuden_luvattoman_tuonn,
  Statutes.kulttuuriomaisuuden_luvattoman_tuonn_1999,
  Statutes.venajan_kanssa_neuvostoliiton,
  Statutes.alankomaiden_kanssa_poliisivirastoon,
  Statutes.tir_tullitarkastusvihkoon_merkittyje_1999
]

private def ulkoministerioKokoelmaStatutesPart3 : List StatuteId := [
  Statutes.filippiinien_kanssa_tehdyn,
  Statutes.albanian_kanssa_tehdyn,
  Statutes.omanin_kanssa_tehdyn,
  Statutes.filippiinien_kanssa_tehdyn_1999,
  Statutes.kansainvalisen_merenkulkijoiden_koul,
  Statutes.albanian_kanssa_tehdyn_1999,
  Statutes.omanin_kanssa_tehdyn_1999,
  Statutes.pohjoismaiden_ymparistorahoitusyhtio_1999,
  Statutes.kemiallisten_aseiden_kehittamisen_1999,
  Statutes.tanskan_islannin_norjan_1999,
  Statutes.pohjoismaiden_ymparistorahoitusyhtio_1999_902,
  Statutes.pohjoismaiden_kehitysrahastoa_koskev,
  Statutes.pohjoismaiden_investointipankkia_kos_1999,
  Statutes.kansainvalisissa_liikesuhteissa_tapa,
  Statutes.pohjoismaiden_kehitysrahastoa_koskev_1999,
  Statutes.yhteisojen_niiden_jasenvaltioiden_1999,
  Statutes.yhteisojen_niiden_jasenvaltioiden_1999_778,
  Statutes.yhteisojen_niiden_jasenvaltioiden_1999_776,
  Statutes.yhteisojen_niiden_jasenvaltioiden_1999_777,
  Statutes.yhteisojen_niiden_jasenvaltioiden_1999_773,
  Statutes.viron_kanssa_merella,
  Statutes.slovenian_kanssa_tehdyn,
  Statutes.hallituksen_kanadan_hallituksen,
  Statutes.yhteisojen_niiden_jasenvaltioiden_1999_775,
  Statutes.merenkulun_turvallisuuteen_kohdistuv_1999,
  Statutes.yksityisten_ajoneuvojen_valiaikaista,
  Statutes.yhteison_sen_jasenvaltioiden_1999,
  Statutes.yhteison_sen_jasenvaltioiden_1999_962,
  Statutes.liettuan_kanssa_yhteistyosta,
  Statutes.hallituksen_pohjoismaiden_investoint,
  Statutes.otsonikerrosta_heikentavia_aineita_1999,
  Statutes.entisen_jugoslavian_alueella_1999,
  Statutes.itameren_pohjanmeren_pikkuvalaiden_1999,
  Statutes.valiaikaisesta_maahantuonnista_tehdy,
  Statutes.lepakoiden_suojelusta_tehdyn_1999,
  Statutes.maailman_kauppajarjeston_palvelukaup,
  Statutes.bulgarian_kanssa_tehdyn_1999,
  Statutes.itavallan_ruotsin_liittymisesta_1999_398,
  Statutes.pohjoismaiden_investointipankkia_kos_1999_797,
  Statutes.alueellisia_kielia_vahemmistokielia,
  Statutes.tietyn_kolmannen_maan,
  Statutes.erioikeuksia_vapauksia_koskevan,
  Statutes.pohjoismaiden_valilla_pohjoismaisist,
  Statutes.pohjoismaiden_valilla_pohjoismaisist_1998,
  Statutes.vuoden_valtiosta_toiseen,
  Statutes.meksikon_kanssa_tuloveroja,
  Statutes.pohjoismaiden_valilla_yhteistyosta_1998,
  Statutes.yhteisojen_niiden_jasenvaltioiden_1998,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_1998,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_1998_768,
  Statutes.kazakstanin_kanssa_tehdyn,
  Statutes.kazakstanin_kanssa_tehdyn_1998,
  Statutes.lansi_valisen_turvallisuussopimuksen,
  Statutes.venajan_federaation_kanssa_1998,
  Statutes.sosiaalisen_peruskirjan_jarjestokant,
  Statutes.sosiaalisen_peruskirjan_jarjestokant_1998,
  Statutes.sopimuksen_energiaperuskirjasta_siih,
  Statutes.lansi_valisen_turvallisuussopimuksen_1998,
  Statutes.sopimuksen_energiaperuskirjasta_siih_1998,
  Statutes.kansainvaliseen_siviili_ilmailuun_1998,
  Statutes.tunisian_kanssa_tehdyn_1998,
  Statutes.neljannen_akt_ey,
  Statutes.kansallisten_vahemmistojen_suojelua,
  Statutes.tunisian_kanssa_tehdyn_1998_154,
  Statutes.bulgarian_kanssa_laittomasti,
  Statutes.miinojen_ansojen_muiden,
  Statutes.liettuan_kanssa_tehdyn,
  Statutes.latvian_kanssa_tehdyn,
  Statutes.viron_kanssa_tehdyn_1998,
  Statutes.etelamannerta_koskevaan_sopimukseen_1998,
  Statutes.ilmastonmuutosta_koskevan_yhdistynei_1998,
  Statutes.koillis_atlantin_merellisen_1998,
  Statutes.romanian_kanssa_tehdyn,
  Statutes.maailman_kauppajarjeston_palvelukaup_1998,
  Statutes.kansallisten_vahemmistojen_suojelua_1998,
  Statutes.kansainvalista_valuuttarahastoa_kosk_1998,
  Statutes.japanin_kanssa_tieteellis,
  Statutes.kansainvalisia_nayttelyita_koskevan,
  Statutes.sokeuttavista_laseraseista_tehdyn,
  Statutes.maarattyjen_luoteis_itameren
]

private def ulkoministerioKokoelmaStatutesPart4 : List StatuteId := [
  Statutes.ison_britannian_pohjois_1997,
  Statutes.belgian_kanssa_tulo,
  Statutes.pohjois_atlantin_sopimuksen_1997,
  Statutes.vuoden_valtiosta_toiseen_1997,
  Statutes.alusten_aiheuttaman_meren_1997_553,
  Statutes.arabiemiraattien_liiton_kanssa,
  Statutes.hallituksen_entisen_jugoslavian,
  Statutes.pohjoismaiden_valilla_tulo_1997_411,
  Statutes.valiintulosta_aavalla_merella,
  Statutes.yhteisojen_niiden_jasenvaltioiden_1997,
  Statutes.arabiemiraattien_liiton_kanssa_1997,
  Statutes.ison_britannian_pohjois_1997_107,
  Statutes.moottoriajoneuvojen_varusteiden_osie,
  Statutes.ukrainan_kanssa_ydinonnettomuuksia,
  Statutes.pohjois_atlantin_sopimuksen_1997_744,
  Statutes.villielaimiston_kasviston_uhanalaist_1997,
  Statutes.venalaisten_yhteisojen_osallistumise,
  Statutes.ihmishengen_turvallisuudesta_merella_1997,
  Statutes.indonesian_kanssa_tehdyn,
  Statutes.kuwaitin_kanssa_tehdyn,
  Statutes.moldovan_kanssa_tehdyn,
  Statutes.yhdistyneiden_kansakuntien_kanssa,
  Statutes.yliopistollisen_eurooppa_instituutin_1997,
  Statutes.indonesian_kanssa_tehdyn_1997,
  Statutes.moldovan_kanssa_tehdyn_1997,
  Statutes.yhteisojen_jasenvaltioon_jatetyn,
  Statutes.kansainvalisen_meriliikenteen_helpot_1997,
  Statutes.aavikoitumisen_estamiseksi_vakavasta_1997,
  Statutes.merenkulun_tietoliikenteen_kansainva_1997,
  Statutes.latvian_kanssa_laittomasti,
  Statutes.jalleenrakennus_kehityspankin_perusp,
  Statutes.liettuan_kanssa_laittomasti,
  Statutes.lasten_suojelua_yhteistyota,
  Statutes.eurooppapatenttien_myontamista_koske,
  Statutes.viron_kanssa_yhteistyosta_1997,
  Statutes.valtioiden_rajat_ylittavien_1997,
  Statutes.kuwaitin_kanssa_tehdyn_1997,
  Statutes.ruotsin_kanssa_tehdyn,
  Statutes.pohjoismaiden_valilla_paasysta_1997,
  Statutes.liettuan_kanssa_yhteistyosta_1997,
  Statutes.turvallisuutta_terveytta_rakentamise,
  Statutes.latvian_kanssa_yhteistyosta,
  Statutes.vuoden_kansainvalisen_luonnonkumisop,
  Statutes.vuoden_kansainvalisen_kahvisopimukse,
  Statutes.liettuan_kanssa_tehdyn_1997,
  Statutes.latvian_kanssa_tehdyn_1997,
  Statutes.viron_kanssa_tehdyn_1997,
  Statutes.valiaikaisista_poikkeuksista_yhdisty,
  Statutes.norjan_valilla_norjalaisten,
  Statutes.kansainvalisen_televiestintaliiton_p_1996,
  Statutes.venajan_kanssa_yhteistyosta_1996_551,
  Statutes.viron_kanssa_yhteistyosta_1996,
  Statutes.kreikan_kanssa_lahjana_1996,
  Statutes.argentiinan_kanssa_tulo_1996,
  Statutes.tasavallan_alankomaiden_kuningaskunn,
  Statutes.argentiinan_kanssa_tehdyn,
  Statutes.yhdistyneiden_kansakuntien_merioikeu_1996,
  Statutes.chilen_kanssa_tehdyn,
  Statutes.thaimaan_kuningaskunnan_kanssa,
  Statutes.korean_tasavallan_kanssa,
  Statutes.argentiinan_kanssa_tehdyn_1996,
  Statutes.vietnamin_kanssa_tehdyn,
  Statutes.kansainvalisista_paaliikennevaylista_1996,
  Statutes.thaimaan_kuningaskunnan_kanssa_1996,
  Statutes.chilen_kanssa_tehdyn_1996,
  Statutes.korean_tasavallan_kanssa_1996,
  Statutes.perun_kanssa_tehdyn_1996,
  Statutes.merella_kaytettaviin_aluksiin,
  Statutes.ihmishengen_turvallisuudesta_merella_1996,
  Statutes.perun_kanssa_tehdyn_1996_340,
  Statutes.pakistanin_kanssa_tuloveroja_1996,
  Statutes.venajan_kanssa_ydinonnettomuutta,
  Statutes.kansainvalista_tietoliikennetekokuuj_1996,
  Statutes.viron_kanssa_laittomasti,
  Statutes.maasta_toiseen_ulottuvien_1996,
  Statutes.eurooppalaisen_radioviestintatoimist,
  Statutes.viron_kanssa_merivyohykerajasta,
  Statutes.latinalaisen_amerikan_kehityspankin,
  Statutes.luoteis_venajan_alueellisen,
  Statutes.latvian_kanssa_yhteistyosta_1996
]

private def ulkoministerioKokoelmaStatutesPart5 : List StatuteId := [
  Statutes.viron_ruotsin_valilla_1996,
  Statutes.ruotsin_valilla_yhteistyosta,
  Statutes.maailman_kauppajarjeston_palvelukaup_1996,
  Statutes.maailman_kauppajarjeston_palvelukaup_1996_644,
  Statutes.venajan_federaation_kanssa_1996,
  Statutes.ukrainan_kanssa_tehdyn_1996,
  Statutes.intian_kanssa_tehdyn_1996,
  Statutes.ydinturvallisuutta_koskevan_yleissop,
  Statutes.macaon_kanssa_tehdyn,
  Statutes.vuoden_kansainvaliseen_viljasopimuks,
  Statutes.ihmishengen_turvallisuudesta_merella_1996_351,
  Statutes.tavaramerkkien_kansainvalista_rekist,
  Statutes.eurooppapatenttien_myontamisesta_teh_1996
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (333 statutes). -/
def ulkoministerioKokoelmaStatutes : List StatuteId :=
  ulkoministerioKokoelmaStatutesPart1 ++ ulkoministerioKokoelmaStatutesPart2 ++ ulkoministerioKokoelmaStatutesPart3 ++ ulkoministerioKokoelmaStatutesPart4 ++ ulkoministerioKokoelmaStatutesPart5

/-- Verbatim Finlex entry-into-force dates for flagship UM treaties & cooperation agreements:
    - EU–Serbia Stabilisation and Association Agreement Act (1061/2011): 1.9.2013
    - Finland–Nepal Investment Protection Agreement Decree (54/2011): 28.1.2011
    - African Union Mediation Support Decree (685/2012): 5.12.2012 -/
inductive UMKokoelmaInstrument where
  | euSerbiaSAA2011
  | nepalInvestmentProtection2011
  | auMediationSupport2012
  deriving DecidableEq, Repr

def umKokoelmaStatute : UMKokoelmaInstrument → StatuteId
  | .euSerbiaSAA2011 => Statutes.yhteisojen_niiden_jasenvaltioiden_2011
  | .nepalInvestmentProtection2011 => Statutes.nepalin_kanssa_sijoitusten
  | .auMediationSupport2012 => Statutes.afrikan_kanssa_tuesta

def umKokoelmaEntryDate : UMKokoelmaInstrument → Date
  | .euSerbiaSAA2011 => { year := 2013, month := 9, day := 1 }
  | .nepalInvestmentProtection2011 => { year := 2011, month := 1, day := 28 }
  | .auMediationSupport2012 => { year := 2012, month := 12, day := 5 }

def isUMKokoelmaInForceOn (inst : UMKokoelmaInstrument) (d : Date) : Bool :=
  decide (umKokoelmaEntryDate inst ≤ d)

theorem um_kokoelma_rules_and_registry :
    ulkoministerioKokoelmaStatutes.length = 333 ∧
    (umKokoelmaStatute .euSerbiaSAA2011).rank = .actOfParliament ∧
    isUMKokoelmaInForceOn .euSerbiaSAA2011 { year := 2013, month := 9, day := 1 } = true ∧
    isUMKokoelmaInForceOn .nepalInvestmentProtection2011 { year := 2011, month := 1, day := 27 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [ulkoministerioKokoelmaStatutes, List.length_append]
  rfl

end FinnishLaw.Corpus.UlkoministerioKokoelma
