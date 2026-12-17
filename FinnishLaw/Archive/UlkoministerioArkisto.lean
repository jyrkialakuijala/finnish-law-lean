import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry for Foreign Affairs Consolidated Treaty Index Expansion (244 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 244 live consolidated statutes):
- Valtioneuvoston asetus Athene-järjestelmälle myönnettävistä erioikeuksista ja vapauksista tehdystä neuvostossa kokoontuneiden Euroopan unionin jäsenvaltioiden hallitusten edustajien päätöksestä (1/2023): `/akn/fi/act/statute-consolidated/2023/1/fin@`
- Laki turvallisuusluokitellun tiedon vaihtamisesta ja vastavuoroisesta suojaamisesta Alankomaiden kanssa tehdystä sopimuksesta (1184/2023): `/akn/fi/act/statute-consolidated/2023/1184/fin@`
- Valtioneuvoston asetus kaikkien henkilöiden suojelemiseksi tahdonvastaiselta katoamiselta tehdystä kansainvälisestä yleissopimuksesta (672/2023): `/akn/fi/act/statute-consolidated/2023/672/fin@`
- Valtioneuvoston asetus turvallisuusluokitellun tiedon vastavuoroisesta suojaamisesta Ukrainan kanssa tehdystä sopimuksesta (839/2023): `/akn/fi/act/statute-consolidated/2023/839/fin@`
- Ulkoministeriön asetus Kenian kanssa sukupuolittuneen väkivallan ehkäisyn ja vastatoimien vahvistamisen ohjelmasta tehdyn sopimuksen muutoksesta (232/2023): `/akn/fi/act/statute-consolidated/2023/232/fin@`
- Ulkoministeriön asetus Etiopian kanssa vesisektorin yhteisöpohjaisen ohjelman neljättä vaihetta koskevan sopimuksen muutoksesta (1155/2023): `/akn/fi/act/statute-consolidated/2023/1155/fin@`
- Ulkoministeriön asetus Suomen tuesta Palestiinalaishallinnon opetussektorille Palestiinalaishallinnon kanssa tehdystä sopimuksen muutoksesta (959/2023): `/akn/fi/act/statute-consolidated/2023/959/fin@`
- Ulkoministeriön asetus Suomen tuesta Tansanian kestävän kehityksen johtajuusinstituutille Tansanian kanssa tehdystä sopimuksesta (748/2023): `/akn/fi/act/statute-consolidated/2023/748/fin@`
-/

namespace FinnishLaw.Archive.UlkoministerioArkisto

open FinnishLaw.Core

private def ulkoministerioArkistoStatutesPartA : List StatuteId := [
  Statutes.athene_jarjestelmalle_myonnettavista,
  Statutes.turvallisuusluokitellun_tiedon_vaiht_2023,
  Statutes.kaikkien_henkiloiden_suojelemiseksi_2023,
  Statutes.turvallisuusluokitellun_tiedon_vasta,
  Statutes.kenian_kanssa_sukupuolittuneen,
  Statutes.etiopian_kanssa_vesisektorin,
  Statutes.tuesta_palestiinalaishallinnon_opetu_2023,
  Statutes.tuesta_tansanian_kestavan,
  Statutes.etiopian_kanssa_maanhallintasektorin_2023,
  Statutes.nepalin_kanssa_kestavia,
  Statutes.mosambikin_kanssa_tuesta,
  Statutes.nepalin_kanssa_tekninen,
  Statutes.pohjois_atlantin_liitossa,
  Statutes.diplomaattisten_edustustojen_konsuli_2022,
  Statutes.diplomaattisten_edustustojen_konsuli_2022_362,
  Statutes.sijoitusten_edistamisesta_suojelusta,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2022,
  Statutes.yhdistyneiden_kansakuntien_lastenrah,
  Statutes.investointituki_kehitysmaille_rahoit_2022,
  Statutes.investointituki_kehitysmaille_rahoit_2022_849,
  Statutes.yhdistyneiden_kansakuntien_lastenrah_2022,
  Statutes.sijoitusten_edistamisesta_suojaamise,
  Statutes.sijoitusten_edistamisesta_suojaamise_2022,
  Statutes.sen_jasenvaltioiden_australian,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2022,
  Statutes.suhteita_yhteistyota_sen,
  Statutes.etela_afrikan_tasavallan_2022,
  Statutes.etiopian_kanssa_opetussektorin,
  Statutes.tuesta_tansanian_metsatalous,
  Statutes.sambian_kanssa_tuesta,
  Statutes.etiopian_kanssa_maanhallintasektorin_2022,
  Statutes.nepalin_kanssa_nepalin,
  Statutes.etiopian_kanssa_maanhallintasektorin_2022_769,
  Statutes.diplomaatti_virkapassin_haltijoiden,
  Statutes.kokonaisvaltaisesta_tehostetusta_kum,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2021,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2021,
  Statutes.kansainvaliseen_siviili_ilmailuun,
  Statutes.ilma_alusten_laittoman,
  Statutes.kansainvaliseen_siviili_ilmailuun_2021,
  Statutes.ilma_alusten_laittoman_2021,
  Statutes.kenian_kanssa_ohjelmatuesta,
  Statutes.investointituki_kehitysmaille_rahoit_2021,
  Statutes.yhdistetyn_patenttituomioistuimen_er,
  Statutes.investointituki_kehitysmaille_rahoit_2021_223,
  Statutes.tuesta_palestiinalaishallinnon_opetu_2021,
  Statutes.tuesta_tansanian_metsatalous_2021,
  Statutes.etiopian_maaseudun_yritystoimintahan,
  Statutes.tuesta_tansanian_kestavan_2021,
  Statutes.sijoitusten_edistamisesta_suojelusta_2021,
  Statutes.lusakassa_sijaitsevan_kiinteiston,
  Statutes.sijoitusten_edistamisesta_suojaamise_2021,
  Statutes.sijoitusten_edistamisesta_suojelusta_2021_841,
  Statutes.nepalin_kanssa_kestavia_2021,
  Statutes.etiopian_kanssa_maanhallintasektorin_2021,
  Statutes.sijoitusten_suojelusta_unkarin,
  Statutes.yhdistetyn_patenttituomioistuimen_er_2021,
  Statutes.tuesta_mosambikin_opetussektorille,
  Statutes.sijoitusten_vastavuoroisesta_edistam,
  Statutes.mannerjalustalla_sijaitsevien_kiinte_2020,
  Statutes.mannerjalustalla_sijaitsevien_kiinte_2020_359,
  Statutes.sen_jasenvaltioiden_japanin_2020,
  Statutes.merenkulun_turvallisuuteen_kohdistuv,
  Statutes.tehostetusta_kumppanuudesta_yhteisty,
  Statutes.yhdistyneiden_kansakuntien_teknologi,
  Statutes.merenkulun_turvallisuuteen_kohdistuv_2020,
  Statutes.yhdistyneiden_kansakuntien_hankepalv,
  Statutes.yhdistyneiden_kansakuntien_teknologi_2020,
  Statutes.etiopian_kanssa_opetussektorin_2020,
  Statutes.lentoliikenteesta_dominikaanisen_tas,
  Statutes.etiopian_kanssa_vesisektorin_2020,
  Statutes.kenian_kanssa_sukupuolittuneen_2020,
  Statutes.etiopian_kanssa_vesisektorin_2020_551,
  Statutes.etiopian_kanssa_vesisektorin_2020_938,
  Statutes.etiopian_kanssa_vesihuolto,
  Statutes.tuesta_mosambikin_opetussektorille_2020,
  Statutes.sijoitusten_edistamisesta_suojelusta_2020,
  Statutes.kemiallisten_aseiden_kehittamisen_2020,
  Statutes.sijoitusten_vastavuoroisesta_edistam_2020,
  Statutes.diplomaatti_virkapassin_haltijoiden_2020,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2020
]

private def ulkoministerioArkistoStatutesPartB : List StatuteId := [
  Statutes.siviilialan_lentomiehiston_maahantul,
  Statutes.diplomaattisten_edustustojen_konsuli_2019,
  Statutes.sotilasesikunnan_jasenvaltioiden_kay,
  Statutes.diplomaattisten_edustustojen_konsuli_2019_239,
  Statutes.diplomaattisten_edustustojen_konsuli_2019_8,
  Statutes.diplomaattisten_edustustojen_konsuli_2019_7,
  Statutes.kokonaisvaltaisesta_tehostetusta_kum_2019,
  Statutes.diplomaattisen_konsuli_sotilas,
  Statutes.diplomaattisen_konsuliedustuston_jas,
  Statutes.latinalaisen_amerikan_karibian,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2019,
  Statutes.tansanian_osallistavan_istutusmetsao,
  Statutes.tansanian_vero_ohjelman,
  Statutes.algerian_diplomaattipassin_haltijoid,
  Statutes.ukrainan_kanssa_ukrainan,
  Statutes.diplomaattisten_konsuliedustustojen_2018,
  Statutes.osallistumisesta_pohjois_atlantin,
  Statutes.sen_jasenvaltioiden_australian_2018,
  Statutes.kumppanuudesta_yhteistyosta_sen,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2018,
  Statutes.osallistumisesta_pohjois_atlantin_2018,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_2018,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2018,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2018_808,
  Statutes.teknisesta_tuesta_yleisopetuksen,
  Statutes.ulkoasiainministerion_tuesta_tansani,
  Statutes.tuesta_palestiinalaishallinnon_opetu_2018,
  Statutes.venajan_valisen_valtakunnanrajan,
  Statutes.tuesta_sambian_mikro,
  Statutes.sen_jasenvaltioiden_irakin,
  Statutes.tuesta_mosambikin_opetussektorille_2018,
  Statutes.kumppanuudesta_kehityksesta_sen,
  Statutes.kanadan_sen_jasenvaltioiden,
  Statutes.yhdistyneiden_kansakuntien_sen_2017,
  Statutes.atomienergiayhteison_niiden_jasenval,
  Statutes.diplomaattisten_konsuliedustustojen_2017,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2017,
  Statutes.tehostetusta_kumppanuudesta_yhteisty_2017,
  Statutes.sen_jasenvaltioiden_uuden,
  Statutes.latinalaisen_amerikan_karibian_2017,
  Statutes.diplomaattisen_konsuliedustuston_jas_2017,
  Statutes.voimavarojen_antamisesta_yhdistyneid,
  Statutes.ulkoasiainministerion_etiopian_halli,
  Statutes.ulkoasiainministerion_tansanian_mets,
  Statutes.ulkoasiainministerion_maanhallintase,
  Statutes.ulkoasiainministerion_tansanian_kest,
  Statutes.ulkoasiainministerion_investointituk,
  Statutes.ulkoasiainministerion_etiopian_maase,
  Statutes.ulkoasiainministerion_sambian_metsas,
  Statutes.kumppanuudesta_yhteistyosta_sen_2017,
  Statutes.ulkoasiainministerion_lansi_kenian,
  Statutes.ulkoasiainministerion_nepalin_opetus,
  Statutes.alankomaiden_liittymisesta_eurooppal,
  Statutes.poliittisesta_vuoropuhelusta_yhteist,
  Statutes.sen_jasenvaltioiden_kanadan,
  Statutes.diplomaattisissa_konsuliedustustoiss,
  Statutes.diplomaattisissa_edustustoissa_konsu,
  Statutes.diplomaattisissa_konsuliedustustoiss_2016,
  Statutes.diplomaattisten_konsuliedustustojen_2016,
  Statutes.kokonaisvaltaisesta_kumppanuudesta_y_2016,
  Statutes.diplomaattisissa_edustustoissa_konsu_2016,
  Statutes.vammaisten_henkiloiden_oikeuksista,
  Statutes.ulkoasiainministerion_palestiinalais,
  Statutes.diplomaattisen_konsuliedustuston_jas_2016,
  Statutes.erioikeuksista_vapauksista_tehdyn,
  Statutes.kansainvalisen_rikostuomioistuimen_r_2016,
  Statutes.diplomaattisten_konsuliedustustojen_2016_368,
  Statutes.lapsen_oikeuksia_koskevan_2016,
  Statutes.ydinaineiden_turvajarjestelyja_toimi_2016,
  Statutes.diplomaattisen_konsuli_sotilas_2016,
  Statutes.atomienergiayhteison_niiden_jasenval_2016,
  Statutes.yhdistyneiden_kansakuntien_sen_2016,
  Statutes.atomienergiayhteison_niiden_jasenval_2016_440,
  Statutes.kumppanuudesta_yhteistyosta_sen_2016,
  Statutes.diplomaattisen_konsuliedustuston_jas_2016_366,
  Statutes.erioikeuksista_vapauksista_tehdyn_2016,
  Statutes.ulkoasiainministerion_etiopian_vesis,
  Statutes.ulkoasiainministerion_mosambikin_ope,
  Statutes.ulkoasiainministerion_sambian_sosiaa,
  Statutes.ulkoasiainministerion_nepalin_opetus_2016,
  Statutes.ulkoasiainministerion_nepalin_vesiva
]

private def ulkoministerioArkistoStatutesPartC : List StatuteId := [
  Statutes.venajan_kanssa_venajan,
  Statutes.kuuban_velan_uudelleenjarjestamisest,
  Statutes.edun_vuoksi_vaihdettujen,
  Statutes.naisiin_kohdistuvan_vakivallan_2015,
  Statutes.yhteisojen_niiden_jasenvaltioiden,
  Statutes.sen_jasenvaltioiden_korean,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2015,
  Statutes.kokonaisvaltaisesta_kumppanuudesta_y_2015,
  Statutes.atomienergiayhteison_niiden_jasenval_2015,
  Statutes.kumppanuudesta_yhteistyosta_sen_2015,
  Statutes.osallistumisesta_neuvonanto_koulutus,
  Statutes.naisiin_kohdistuvan_vakivallan_2015_375,
  Statutes.atomienergiayhteison_niiden_jasenval_2015_536,
  Statutes.atomienergiayhteison_niiden_jasenval_2015_535,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_2015,
  Statutes.kansainvalisen_rikostuomioistuimen_r_2015,
  Statutes.lapsen_oikeuksia_koskevan_2015,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2015_206,
  Statutes.ulkoasiainministerion_nepalin_maaseu,
  Statutes.vammaisten_henkiloiden_oikeuksista_2015,
  Statutes.ulkoasiainministerion_ita_niilin,
  Statutes.investointipankin_valisen_investoint,
  Statutes.avun_rahoituksesta_akt,
  Statutes.investointipankin_valisen_investoint_2015,
  Statutes.tuesta_palestiinalaishallinnon_opetu_2015,
  Statutes.pohjoismaiden_ymparistorahoitusyhtio_2014,
  Statutes.pohjoismaiden_kehitysrahaston_kanssa,
  Statutes.kidutuksen_muun_julman,
  Statutes.osallistumisesta_pohjois_atlantin_2014,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2014,
  Statutes.lissabonin_sopimusta_irlannin,
  Statutes.helsingissa_toimivan_palestiinan,
  Statutes.sen_jasenvaltioiden_korean_2014,
  Statutes.sambian_tasavallan_kanssa,
  Statutes.sen_jasenvaltioiden_kolumbian_2014,
  Statutes.sijoitusten_edistamisesta_suojaamise_2014,
  Statutes.pohjoismaiden_ymparistorahoitusyhtio_2014_365,
  Statutes.pohjoismaiden_kehitysrahaston_kanssa_2014,
  Statutes.sen_jasenvaltioiden_kolumbian_2014_275,
  Statutes.sen_jasenvaltioiden_korean_2014_370,
  Statutes.asekauppasopimuksen_voimaansaattamis,
  Statutes.sen_jasenvaltioiden_keski_2014,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2014_608,
  Statutes.helsingissa_toimivan_palestiinan_2014,
  Statutes.sen_jasenvaltioiden_korean_2014_128,
  Statutes.sijoitusten_edistamisesta_suojaamise_2014_104,
  Statutes.sen_jasenvaltioiden_kolumbian_2014_341,
  Statutes.asekauppasopimuksen_artiklan_valiaik,
  Statutes.asekauppasopimuksen_lainsaadannon_al,
  Statutes.tuesta_palestiinalaishallinnolle_me,
  Statutes.sen_jasenvaltioiden_irakin_2014,
  Statutes.yhteistyosta_mekongin_alueen,
  Statutes.afganistanin_islamilaisen_tasavallan,
  Statutes.kartoitus_paikkatietojarjestelman_ke,
  Statutes.tasavallan_ruotsin_kuningaskunnan,
  Statutes.myanmarin_velan_uudelleenjarjestamis,
  Statutes.valtioiden_niiden_omaisuuden,
  Statutes.sen_jasenvaltioiden_korean_2014_129,
  Statutes.turvallisuustoimenpiteista_turvallis,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2013,
  Statutes.yhteisojen_niiden_jasenvaltioiden_2013,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2013_551,
  Statutes.turvallisuustoimenpiteista_turvallis_2013,
  Statutes.kidutuksen_muun_julman_2013,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2013_273,
  Statutes.lissabonin_sopimusta_irlannin_2013,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2013,
  Statutes.voimavarojen_antamisesta_yhdistyneid_2013,
  Statutes.kestavan_metsatalouden_kehittamishan,
  Statutes.tanskan_islannin_norjan_2013_94,
  Statutes.jalleenrakennus_kehityspankin_ebrd_2013,
  Statutes.elintarvikeapua_koskevan_yleissopimu,
  Statutes.voimavarojen_antamisesta_yhdistyneid_2012,
  Statutes.voimavarojen_antamisesta_yhdistyneid_2012_464,
  Statutes.lasten_myynnista_lapsiprostituutiost,
  Statutes.edun_vuoksi_vaihdettujen_2012,
  Statutes.kokonaisvaltaisesta_kumppanuudesta_y_2012,
  Statutes.ihmiskaupan_vastaisesta_toiminnasta,
  Statutes.lasten_myynnista_lapsiprostituutiost_2012,
  Statutes.turvallisuusluokitellun_tiedon_vasta_2012_561,
  Statutes.ihmiskaupan_vastaisesta_toiminnasta_2012,
  Statutes.jalkavakimiinojen_kayton_varastoinni
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (244 statutes). -/
def ulkoministerioArkistoStatutes : List StatuteId :=
  ulkoministerioArkistoStatutesPartA ++ ulkoministerioArkistoStatutesPartB ++ ulkoministerioArkistoStatutesPartC

/-- Authoritative Finlex entry-into-force dates for flagship UM human-rights & classified-info treaties:
    - UN Convention for the Protection of All Persons from Enforced Disappearance (672/2023): 23.4.2023
    - Finland–Ukraine Classified Information Protection Decree (839/2023): 1.6.2023
    - Finland–Netherlands Classified Information Protection Act (1184/2023): 1.2.2024 -/
inductive UMArchiveInstrument where
  | unEnforcedDisappearance2023
  | ukraineClassifiedInfo2023
  | netherlandsClassifiedInfo2023
  deriving DecidableEq, Repr

def umArchiveStatute : UMArchiveInstrument → StatuteId
  | .unEnforcedDisappearance2023 => Statutes.kaikkien_henkiloiden_suojelemiseksi_2023
  | .ukraineClassifiedInfo2023 => Statutes.turvallisuusluokitellun_tiedon_vasta
  | .netherlandsClassifiedInfo2023 => Statutes.turvallisuusluokitellun_tiedon_vaiht_2023

def umArchiveEntryDate : UMArchiveInstrument → Date
  | .unEnforcedDisappearance2023 => { year := 2023, month := 4, day := 23 }
  | .ukraineClassifiedInfo2023 => { year := 2023, month := 6, day := 1 }
  | .netherlandsClassifiedInfo2023 => { year := 2024, month := 2, day := 1 }

def isUMArchiveInForceOn (inst : UMArchiveInstrument) (d : Date) : Bool :=
  decide (umArchiveEntryDate inst ≤ d)

theorem um_arkisto_rules_and_registry :
    ulkoministerioArkistoStatutes.length = 244 ∧
    (umArchiveStatute .netherlandsClassifiedInfo2023).rank = .actOfParliament ∧
    isUMArchiveInForceOn .unEnforcedDisappearance2023 { year := 2023, month := 4, day := 23 } = true ∧
    isUMArchiveInForceOn .ukraineClassifiedInfo2023 { year := 2023, month := 5, day := 31 } = false ∧
    isUMArchiveInForceOn .netherlandsClassifiedInfo2023 { year := 2024, month := 2, day := 1 } = true := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  simp only [ulkoministerioArkistoStatutes, List.length_append]
  rfl

end FinnishLaw.Archive.UlkoministerioArkisto
