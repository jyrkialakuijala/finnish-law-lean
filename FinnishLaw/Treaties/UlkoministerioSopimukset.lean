import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry for Foreign Affairs Bilateral & Multilateral Treaties Expansion (265 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 265 live consolidated statutes):
- Valtioneuvoston asetus rajoittavista toimenpiteistä Ukrainan tilannetta epävakauttavien Venäjän toimien johdosta tehdyn neuvoston päätöksen ja annetun neuvoston asetuksen mukaisen poikkeusmenettelyn täytäntöönpanosta (144/2022): `/akn/fi/act/statute-consolidated/2022/144/fin@`
- Valtioneuvoston asetus Valko-Venäjää koskevista rajoittavista toimenpiteistä tehdyn neuvoston päätöksen ja annetun neuvoston asetuksen mukaisen poikkeusmenettelyn täytäntöönpanosta (177/2022): `/akn/fi/act/statute-consolidated/2022/177/fin@`
- Valtioneuvoston asetus puolustustarvikkeiden vientiä koskevan lupaharkinnan yleisistä edellytyksistä (70/2020): `/akn/fi/act/statute-consolidated/2020/70/fin@`
- Ulkoministeriön asetus takaisinmaksusitoumuslomakkeista (229/2018): `/akn/fi/act/statute-consolidated/2018/229/fin@`
- Valtioneuvoston asetus Intian diplomaattipassin haltijoiden vapauttamisesta viisumivelvollisuudesta (759/2017): `/akn/fi/act/statute-consolidated/2017/759/fin@`
- Valtioneuvoston asetus Kazakstanin diplomaattipassin haltijoiden vapauttamisesta viisumivelvollisuudesta (269/2013): `/akn/fi/act/statute-consolidated/2013/269/fin@`
- Valtioneuvoston asetus Euroopan unionin sotilaallisen kriisinhallintaoperaation EUNAVFOR Atalantan yhteydessä merirosvoudesta tai aseellisesta ryöstöstä epäiltyä koskevan rikosasian käsittelystä annetun lain voimaantulosta (1065/2010): `/akn/fi/act/statute-consolidated/2010/1065/fin@`
- Valtioneuvoston asetus Bolivian diplomaattipassin tai virkapassin haltijoiden vapauttamisesta viisumivelvollisuudesta (777/2007): `/akn/fi/act/statute-consolidated/2007/777/fin@`
-/

namespace FinnishLaw.Treaties.UlkoministerioSopimukset

open FinnishLaw.Core

private def ulkoministerioSopimuksetStatutesPartA : List StatuteId := [
  Statutes.rajoittavista_toimenpiteista_ukraina_2022,
  Statutes.valko_venajaa_rajoittavista,
  Statutes.puolustustarvikkeiden_vientia_koskev,
  Statutes.takaisinmaksusitoumuslomakkeista,
  Statutes.intian_diplomaattipassin_haltijoiden,
  Statutes.kazakstanin_diplomaattipassin_haltij,
  Statutes.sotilaallisen_kriisinhallintaoperaat,
  Statutes.bolivian_diplomaattipassin_virkapass,
  Statutes.marokon_diplomaattipassin_haltijoide,
  Statutes.pakolaisten_oikeusasemaa_yleissopimu,
  Statutes.ympariston_kayttoon_vaikuttavien_2004,
  Statutes.puolustustarvikkeiden_maastavientia,
  Statutes.ulkoasiainministerion_diplomaatti_er,
  Statutes.taydellisesta_ydinkoekiellosta_tehdy,
  Statutes.ulkoasiainministerion_diplomaatti_vi,
  Statutes.ihmisoikeustuomioistuimen_kasittelyy,
  Statutes.pohjoismaiden_valilla_yhteistyosta,
  Statutes.yliopistollisen_eurooppa_instituutin,
  Statutes.yhdistyneiden_kansakuntien_merioikeu,
  Statutes.venajan_kanssa_yhteistyosta_1996,
  Statutes.venajan_federaation_kanssa,
  Statutes.venajan_federaation_kanssa_1992,
  Statutes.yksiloiden_suojelua_henkilotietojen,
  Statutes.tanskan_norjan_ruotsin,
  Statutes.paikallisen_itsehallinnon_peruskirja,
  Statutes.kansalaisoikeuksia_poliittisia_oikeu,
  Statutes.ihmisoikeustoimikunnan_ihmisoikeustu,
  Statutes.pohjoismaiden_ministerineuvoston_sih,
  Statutes.kansainvalisen_rikostuomioistuimen_k,
  Statutes.pohjois_atlantin_sopimuksen_2005,
  Statutes.tiedon_saannista_yleison_2004,
  Statutes.itameren_alueen_koealuerahastosta,
  Statutes.hajallaan_olevien_kalakantojen,
  Statutes.kansainvalisen_rikostuomioistuimen_r,
  Statutes.lapsen_oikeuksien_yleissopimuksen,
  Statutes.latinalaisen_amerikan_sijoitusyhtion,
  Statutes.sateilyvalvonnan_tietojen_vaihdosta_2002,
  Statutes.ulkomaalaisten_osallistumisesta_julk,
  Statutes.montenegron_kanssa_sijoitusten,
  Statutes.ihmisoikeuksien_ihmisarvon_suojaamis,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj,
  Statutes.panaman_kanssa_sijoitusten,
  Statutes.espanjan_kanssa_turvallisuusluokitel,
  Statutes.ydinterrorismin_torjumisesta_tehdyn,
  Statutes.genevessa_paivana_joulukuuta,
  Statutes.sierra_leonen_erityistuomioistuimen,
  Statutes.vietnamin_kanssa_sijoitusten_2009,
  Statutes.slovenian_kanssa_turvallisuusluokite,
  Statutes.tzekin_kanssa_turvallisuusluokitellu,
  Statutes.georgian_kanssa_sijoitusten,
  Statutes.terrorismin_ennaltaehkaisya_koskevan_2008,
  Statutes.latvian_kanssa_turvallisuusluokitell,
  Statutes.italian_kanssa_turvallisuusluokitell,
  Statutes.viron_kanssa_turvallisuusluokitellun,
  Statutes.puolan_kanssa_turvallisuusluokitellu,
  Statutes.valko_venajan_kanssa_2008,
  Statutes.indonesian_kanssa_sijoitusten,
  Statutes.jordanian_kanssa_sijoitusten,
  Statutes.hallituksen_kemikaaliviraston_valise,
  Statutes.mongolian_kanssa_sijoitusten,
  Statutes.kazakstanin_kanssa_sijoitusten,
  Statutes.kansainvalisen_demokratia_vaaliapuin,
  Statutes.mauritiuksen_kanssa_sijoitusten,
  Statutes.hallituksen_metsainstituutin_valisen,
  Statutes.nigerian_kanssa_tehdyn,
  Statutes.slovakian_kanssa_turvallisuusluokite,
  Statutes.kansainvalisen_merenpohjajarjeston_e,
  Statutes.ydinfysiikan_tutkimusjarjeston_erioi,
  Statutes.amerikan_yhdysvaltojen_kanssa_2007,
  Statutes.etiopian_kanssa_sijoitusten,
  Statutes.guatemalan_kanssa_tehdyn,
  Statutes.libanonin_kanssa_tehdyn,
  Statutes.kansainvalisen_merioikeustuomioistui,
  Statutes.kansainvalisen_rikostuomioistuimen_v,
  Statutes.kiinan_kanssa_tehdyn,
  Statutes.sierra_leonen_erityistuomioistuimen_2006,
  Statutes.tiettyjen_sellaisten_tavanomaisten_2006,
  Statutes.namibian_tasavallan_kanssa,
  Statutes.kansainvalisen_rikostuomioistuimen_e,
  Statutes.mosambikin_tasavallan_kanssa,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_2005,
  Statutes.ukrainan_kanssa_tehdyn,
  Statutes.metsainstituuttia_koskevan_yleissopi,
  Statutes.afrikan_karibian_tyynenmeren,
  Statutes.ihmisoikeuksien_perusvapauksien_suoj_2005_33,
  Statutes.venajan_kanssa_maantien,
  Statutes.kansainvalisen_viinijarjeston_perust,
  Statutes.kulttuuriomaisuuden_suojelemista_ase
]

private def ulkoministerioSopimuksetStatutesPartB : List StatuteId := [
  Statutes.kemiallisten_aseiden_kieltojarjeston,
  Statutes.iranin_kanssa_tehdyn,
  Statutes.biologista_monimuotoisuutta_koskevaa,
  Statutes.korkea_asteen_koulutusta,
  Statutes.kirgisian_tasavallan_kanssa,
  Statutes.tsekin_viron_kyproksen,
  Statutes.viron_valilla_kasvihuonekaasupaastoj,
  Statutes.tiettyjen_sellaisten_tavanomaisten_2004,
  Statutes.uruguayn_kanssa_tehdyn,
  Statutes.avoin_taivas_sopimuksen,
  Statutes.intian_kanssa_tehdyn,
  Statutes.marokon_kanssa_tehdyn,
  Statutes.pohjoismaiden_valilla_tehdyn,
  Statutes.tunisian_kanssa_tehdyn,
  Statutes.qatarin_kanssa_tehdyn,
  Statutes.tanskan_norjan_ruotsin_2003,
  Statutes.kroatian_kanssa_tehdyn,
  Statutes.pohjoismaiden_valilla_elatusavun_2002,
  Statutes.tansanian_kanssa_tehdyn,
  Statutes.terrorististen_pommi_iskujen_2002,
  Statutes.makedonian_kanssa_tehdyn,
  Statutes.pohjoismaiden_valilla_tehdyn_2002,
  Statutes.kansainvalisen_terrorismin_rahoituks,
  Statutes.pohjoismaiden_valilla_valtioiden,
  Statutes.jordanian_hashemiittisen_kuningaskun,
  Statutes.yhteison_sen_jasenvaltioiden,
  Statutes.muovailtavien_rajahteiden_merkitsemi,
  Statutes.romanian_kanssa_henkiloiden,
  Statutes.etela_afrikan_tasavallan,
  Statutes.lansi_puolustusmateriaaliryhman_kans,
  Statutes.yhdistyneiden_kansakuntien_sen,
  Statutes.uusien_kasvilajikkeiden_suojaamista,
  Statutes.meksikon_kanssa_tehdyn,
  Statutes.israelin_kanssa_tehdyn,
  Statutes.teollisuusonnettomuuksien_rajojen_yl,
  Statutes.marokon_kanssa_tehdyn_2000,
  Statutes.investointituki_kehitysmaille_rahoit_2018,
  Statutes.laosin_kanssa_laosin,
  Statutes.palestiinalaishallinnon_kanssa_tuest,
  Statutes.palestiinalaishallinnon_kanssa_yhtei,
  Statutes.laosin_kanssa_laosin_2010,
  Statutes.ruotsin_valilla_vuonna,
  Statutes.etelaisen_afrikan_kehitysyhteison,
  Statutes.talousyhteison_san_marinon,
  Statutes.ita_afrikan_yhteison,
  Statutes.viktoria_jarven_valuma,
  Statutes.laosin_kanssa_yhteistyosta,
  Statutes.tanskan_islannin_norjan_2009,
  Statutes.etelamannerta_koskevan_sopimuksen,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2009,
  Statutes.etelaisen_afrikan_kehitysyhteison_2009,
  Statutes.eu_afrikka_infrastruktuurirahaston,
  Statutes.liberian_kanssa_tehdyn,
  Statutes.andien_yhteison_valiseen,
  Statutes.vuoden_itameren_alueen,
  Statutes.eurooppalaisen_synkrotronisateilykes,
  Statutes.ita_afrikan_yhteison_2008,
  Statutes.neuvostossa_kokoontuneiden_jasenvalt,
  Statutes.palestiinalaishallinnon_presidentin,
  Statutes.norjan_kanssa_norjan,
  Statutes.andien_yhteison_valista,
  Statutes.georgian_valilla_avusta,
  Statutes.jalleenrakennus_kehityspankin_ebrd_2006,
  Statutes.perun_kanssa_tehdyn,
  Statutes.serbia_montenegron_kanssa,
  Statutes.perun_kanssa_yhteisometsien,
  Statutes.monenvalisesta_ydinalan_ymparistoohj,
  Statutes.palestiinalaishallinnon_kanssa_pales,
  Statutes.palestiinalaishallinnon_kanssa_helsi,
  Statutes.tasavallan_hallituksen_tansanian,
  Statutes.palestiinalaishallinnon_kanssa_pales_2005,
  Statutes.tsekin_viron_kyproksen_2005,
  Statutes.viron_kanssa_tamsalun,
  Statutes.viron_kanssa_kadrinan,
  Statutes.kiinan_kansantasavallan_kanssa,
  Statutes.koealueesta_kioton_mekanismien,
  Statutes.vuoden_itameren_alueen_2004,
  Statutes.palestiinalaishallinnon_kanssa_pales_2004,
  Statutes.afrikan_kanssa_tehdyn,
  Statutes.viron_kanssa_pakrin,
  Statutes.helposti_pilaantuvien_elintarvikkeid_2003,
  Statutes.kirgistanin_kanssa_apua,
  Statutes.puolan_kanssa_yhteistyosta,
  Statutes.viron_kanssa_paiden,
  Statutes.ita_niilin_teknisen,
  Statutes.lapsen_oikeuksia_koskevan,
  Statutes.unkarin_kanssa_yhteistyosta,
  Statutes.malawin_kanssa_yhteistyosta
]

private def ulkoministerioSopimuksetStatutesPartC : List StatuteId := [
  Statutes.norjan_valisen_valtakunnanrajan_2003,
  Statutes.qatarin_valilla_taloudellisesta,
  Statutes.kirgistanin_kanssa_avusta,
  Statutes.perun_valilla_ymparistohankkeen,
  Statutes.tasavallan_hallituksen_laosin,
  Statutes.unkarin_kanssa_diplomaattisen,
  Statutes.kidutuksen_epainhimillisen_halventav,
  Statutes.tasavallan_hallituksen_burkina,
  Statutes.tasavallan_hallituksen_etelaisen,
  Statutes.islannin_liittymisesta_pohjoismaisen,
  Statutes.viron_kanssa_valtioiden,
  Statutes.kambodzhan_kuningaskunnan_kanssa,
  Statutes.tir_tullitarkastusvihkoon_merkittyje,
  Statutes.helposti_pilaantuvien_elintarvikkeid_2002,
  Statutes.etelamannerta_koskevaan_sopimukseen_2002,
  Statutes.maailman_kauppajarjeston_lainsaadann,
  Statutes.ruotsin_valilla_lentoturvallisuuden,
  Statutes.viron_ruotsin_valilla,
  Statutes.pohjoismaiden_valilla_tehdyn_2001,
  Statutes.lepakoiden_suojelusta_tehdyn,
  Statutes.saasatelliittijarjeston_eumetsat_per,
  Statutes.tasavallan_hallituksen_mosambikin,
  Statutes.pohjoismaiden_valilla_terveyden,
  Statutes.koillis_atlantin_merellisen,
  Statutes.pohjoismaiden_valilla_tehdyn_2001_351,
  Statutes.tasavallan_hallituksen_etela,
  Statutes.hallituksen_pohjois_atlantin,
  Statutes.kaytetyn_polttoaineen_radioaktiivise,
  Statutes.itameren_alueen_merellisen,
  Statutes.mannerjalustalla_sijaitsevien_kiinte,
  Statutes.itameren_alueen_merellisen_2000,
  Statutes.tasavallan_hallituksen_venajan,
  Statutes.vaarallisten_jatteiden_rajan,
  Statutes.taydellisen_ydinkoekieltosopimuksen,
  Statutes.otsonikerrosta_heikentavia_aineita,
  Statutes.kansainvalisen_rikostuomioistuimen_t,
  Statutes.tanskan_islannin_norjan_2010,
  Statutes.yhdistyneiden_kansakuntien_valilla,
  Statutes.ydinaineiden_turvajarjestelyja_toimi,
  Statutes.kansainvalisen_demokratia_vaaliapuin_2008,
  Statutes.genevessa_paivana_joulukuuta_2008,
  Statutes.venajan_kanssa_kuusamo,
  Statutes.terrorismin_ennaltaehkaisya_koskevan_2007,
  Statutes.hallituksen_kemikaaliviraston_valise_2007,
  Statutes.hallituksen_metsainstituutin_valisen_2007,
  Statutes.puolan_kanssa_turvallisuusluokitellu_2007,
  Statutes.viron_kanssa_turvallisuusluokitellun_2007,
  Statutes.sierra_leonen_erityistuomioistuimen_2006_599,
  Statutes.yhdistyneiden_kansakuntien_valilla_2006,
  Statutes.tiettyjen_sellaisten_tavanomaisten_2005,
  Statutes.kansainvalisen_rikostuomioistuimen_v_2005,
  Statutes.sotilasesikunnan_kayttoon_mahdollise,
  Statutes.venajan_kanssa_maantien_2004,
  Statutes.yhdistyneiden_kansakuntien_valilla_2003,
  Statutes.tulevaisuutta_kasittelevan_valmistel,
  Statutes.venajan_kanssa_rajanylityspaikkojen,
  Statutes.tuomittujen_siirtamisesta_tehdyn_2001,
  Statutes.yhdistyneiden_kansakuntien_sen_2000,
  Statutes.kemiallisten_aseiden_kehittamisen,
  Statutes.tieliikennetta_koskevan_yleissopimuk_1986,
  Statutes.ihmisoikeustuomioistuimen_kasittelyy_1999,
  Statutes.ulkoasianhallinnon_suoritteiden_maks,
  Statutes.investointituki_kehitysmaille_rahoit_2024,
  Statutes.etiopian_kanssa_maanhallintasektorin,
  Statutes.ydinpuolustustietoja_yhteistyosta_po,
  Statutes.investointituki_kehitysmaille_rahoit_2024_536,
  Statutes.kumppanuutta_yhteistyota_sen,
  Statutes.tuesta_tansanian_metsien,
  Statutes.investointituki_kehitysmaille_rahoit_2024_908,
  Statutes.ulkoministerion_ilmoitus_rangaistuss,
  Statutes.sen_jasenvaltioiden_kolumbian,
  Statutes.sen_jasenvaltioiden_japanin,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2024,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2024_53,
  Statutes.diplomaattisten_konsuliedustustojen_2024,
  Statutes.etiopian_kanssa_inklusiivisen,
  Statutes.ydinpuolustustietoja_yhteistyosta_po_2024,
  Statutes.sen_jasenvaltioiden_kolumbian_2024,
  Statutes.sen_jasenvaltioiden_keski,
  Statutes.etiopian_kanssa_maanhallintasektorin_2024,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2024_484,
  Statutes.turvallisuusluokitellun_tiedon_vaiht,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2023,
  Statutes.terrorismin_ennaltaehkaisya_koskevan_2023,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2023_972,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2023_1011,
  Statutes.pohjois_atlantin_sopimuksesta_2023,
  Statutes.palestiinalaishallinnon_kanssa_tuest_2023,
  Statutes.ulkoministerion_ilmoitus_rangaistuss_2023_845
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (265 statutes). -/
def ulkoministerioSopimuksetStatutes : List StatuteId :=
  ulkoministerioSopimuksetStatutesPartA ++ ulkoministerioSopimuksetStatutesPartB ++ ulkoministerioSopimuksetStatutesPartC

/-- Diplomatic-passport visa exemptions in force under Government Decrees (759/2017, 269/2013,
    777/2007, 863/2006). -/
inductive DiplomaticVisaExemptCountry where
  | india2017
  | kazakhstan2013
  | bolivia2007
  | morocco2006
  deriving DecidableEq, Repr

def diplomaticVisaExemptionDecree : DiplomaticVisaExemptCountry → StatuteId
  | .india2017 => Statutes.intian_diplomaattipassin_haltijoiden
  | .kazakhstan2013 => Statutes.kazakstanin_diplomaattipassin_haltij
  | .bolivia2007 => Statutes.bolivian_diplomaattipassin_virkapass
  | .morocco2006 => Statutes.marokon_diplomaattipassin_haltijoide

def diplomaticPassportVisaExempt (_c : DiplomaticVisaExemptCountry) (holdsValidDiplomaticPassport : Bool) : Bool :=
  holdsValidDiplomaticPassport

theorem um_sopimukset_rules_and_registry :
    ulkoministerioSopimuksetStatutes.length = 265 ∧
    (diplomaticVisaExemptionDecree .india2017).sdkNumber = "759" ∧
    (diplomaticVisaExemptionDecree .kazakhstan2013).sdkNumber = "269" ∧
    diplomaticPassportVisaExempt .india2017 true = true ∧
    diplomaticPassportVisaExempt .india2017 false = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  simp only [ulkoministerioSopimuksetStatutes, List.length_append]
  rfl

end FinnishLaw.Treaties.UlkoministerioSopimukset
