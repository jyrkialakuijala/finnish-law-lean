import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of Finance Decree Expansion (195 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 195 live consolidated decrees):
- Valtioneuvoston asetus rahanpesun ja terrorismin rahoittamisen estämisestä annetussa laissa tarkoitetuista merkittävistä julkisista tehtävistä (610/2019): `/akn/fi/act/statute-consolidated/2019/610/fin@20240538`
- Valtioneuvoston asetus valtion kiinteistövarallisuuden hankinnasta, vuokraamisesta, hallinnasta ja hoitamisesta (242/2015): `/akn/fi/act/statute-consolidated/2015/242/fin@20251298`
- Valtiovarainministeriön asetus maakuntien juhlarahoista (107/2011): `/akn/fi/act/statute-consolidated/2011/107/fin@20110958`
- Valtiovarainministeriön asetus vuoden 2026 taidekilpailupalkintojen verovapaudesta (1251/2025): `/akn/fi/act/statute-consolidated/2025/1251/fin@`
- Valtiovarainministeriön asetus vuoden 2025 taidekilpailupalkintojen verovapaudesta (1026/2024): `/akn/fi/act/statute-consolidated/2024/1026/fin@`
- Valtiovarainministeriön asetus vuoden 2024 taidekilpailupalkintojen verovapaudesta (1153/2023): `/akn/fi/act/statute-consolidated/2023/1153/fin@`
- Valtiovarainministeriön asetus hallinto- ja valvontajärjestelmän kuvauksen laatimisesta (969/2022): `/akn/fi/act/statute-consolidated/2022/969/fin@`
- Valtiovarainministeriön asetus vuoden 2023 taidekilpailupalkintojen verovapaudesta (1137/2022): `/akn/fi/act/statute-consolidated/2022/1137/fin@`
-/

namespace FinnishLaw.Decrees.ValtiovarainministerioAsetukset

open FinnishLaw.Core

private def valtiovarainministerioAsetuksetStatutesPartA : List StatuteId := [
  Statutes.rahanpesun_terrorismin_rahoittamisen,
  Statutes.kiinteistovarallisuuden_hankinnasta,
  Statutes.maakuntien_juhlarahoista,
  Statutes.vuoden_taidekilpailupalkintojen_vero,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2024,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2023,
  Statutes.hallinto_valvontajarjestelman_kuvauk,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2022,
  Statutes.julkisen_hallinnon_turvallisuusverkk,
  Statutes.rahastoyhtion_sijoitusrahaston_vaiht,
  Statutes.vaihtoehtorahastojen_hoitajien_palki,
  Statutes.maakuntien_juhlarahoista_2013,
  Statutes.tullin_hallinnosta,
  Statutes.verohallinnosta,
  Statutes.ahvenanmaan_valtionviraston_maksuist,
  Statutes.luottolaitostoimintaa_koskeviin_lupa,
  Statutes.arvopaperimarkkinalain_luvun_ssa,
  Statutes.finanssimarkkinoita_koskevien_saanno,
  Statutes.arvopaperin_liikkeeseenlaskijan_saan,
  Statutes.luottolaitosten_sijoituspalveluyrity,
  Statutes.maakuntien_elaimet_vuoden,
  Statutes.luottolaitoksen_sijoituspalveluyrity,
  Statutes.liikelaitosten_muun_toiminnan,
  Statutes.vesivoimalaitoksen_sen_rakenteiden,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2025,
  Statutes.lupa_valvontavirastosta,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2024,
  Statutes.valtiokonttorista,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2023,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2022,
  Statutes.valtionavustustoiminnan_tietovaranto,
  Statutes.kuntien_toiminnan_tehostamisen,
  Statutes.kuntien_digitalisaation_kannustinjar,
  Statutes.maakuntien_vuoden_juhlarahoista,
  Statutes.pohjolan_luonto_juhlarahoista,
  Statutes.huomattavien_omistus_aaniosuuksien,
  Statutes.sosiaali_terveydenhuoltoa_pelastusto,
  Statutes.kunnan_peruspalvelujen_valtionosuude,
  Statutes.kunnan_hyvinvointialueen_valisen,
  Statutes.hyvinvointialueen_helsingin_kaupungi,
  Statutes.verohallinnon_yksikoista,
  Statutes.suomalaiset_kansallismaisemat_koli,
  Statutes.vaihtoehtorahaston_sailytysyhteison,
  Statutes.talouspolitiikan_arviointineuvostost,
  Statutes.talletuspankeille_kiinnitysluottopan,
  Statutes.tullilaitoksen_ansioristista_ansiomi,
  Statutes.tullin_suoritteiden_maksullisuudesta,
  Statutes.aluehallintovirastojen_maksuista_vuo,
  Statutes.digi_vaestotietovirastosta,
  Statutes.tuottavuuslautakunnasta,
  Statutes.itsenainen_suomi_vuotta,
  Statutes.luottolaitoksen_sijoituspalveluyrity_2014,
  Statutes.pehr_kalm_juhlarahasta,
  Statutes.henrik_wigstrom_juhlarahasta,
  Statutes.kaj_franck_taideteollisuus,
  Statutes.juhani_aho_suomalainen,
  Statutes.itameren_suojelu_juhlarahasta,
  Statutes.hella_wuolijoki_tasa,
  Statutes.eero_saarinen_arkkitehtuuri,
  Statutes.konsta_jylha_kansanmusiikki,
  Statutes.talletuspankkien_kiinnitysluottopank,
  Statutes.lapset_luovuus_juhlarahasta,
  Statutes.fredrik_pacius_juhlarahasta,
  Statutes.rauha_turvallisuus_juhlarahasta,
  Statutes.valtioneuvosto_vuotta_juhlarahasta,
  Statutes.mika_waltari_juhlarahasta,
  Statutes.suomalainen_tiede_tutkimus,
  Statutes.a_e_nordenskiold,
  Statutes.itsenaisyyden_vuotisjuhlarahoista,
  Statutes.j_v_snellmanin,
  Statutes.eduskuntauudistuksen_juhlarahasta,
  Statutes.tyokyvyttomyys_kuntoutusasioiden_neu,
  Statutes.j_l_runebergin,
  Statutes.mannerheim_pietari_juhlarahasta,
  Statutes.anders_chydeniuksen_juhlarahasta,
  Statutes.elias_lonnrotin_kansanrunouden,
  Statutes.rahoitus_vakuutusryhmittyman_konsern,
  Statutes.helsingin_olympialaiset_vuotta,
  Statutes.euron_juhlarahasta,
  Statutes.lahden_mm_hiihtojen,
  Statutes.markka_juhlarahoista,
  Statutes.aleksis_kiven_kirjallisuuden,
  Statutes.helsingin_kaupungin_juhlarahasta,
  Statutes.kirkon_juhlarahasta,
  Statutes.julkisen_talouden_suunnitelmasta,
  Statutes.yleisradio_vuotta_juhlarahasta,
  Statutes.raili_reima_pietila,
  Statutes.naisten_oikeudet_juhlarahasta,
  Statutes.suomiruotsi_maaottelu_vuotta,
  Statutes.hyvinvointialueneuvottelukunnasta,
  Statutes.erik_allardt_vuotta,
  Statutes.valtiontakauksesta_valtiontakuusta_p,
  Statutes.lupa_valvontaviraston_maksuista,
  Statutes.gesellius_lindgren_saarinen,
  Statutes.elpymis_palautumistukivalineesta_ann,
  Statutes.tullin_suoritteiden_maksullisuudesta_2024,
  Statutes.verovuodelta_ennen_verotuksen
]

private def valtiovarainministerioAsetuksetStatutesPartB : List StatuteId := [
  Statutes.sosiaali_terveyspalvelut_kansalaiste,
  Statutes.toimitilavuokrauksesta,
  Statutes.museot_museoliitto_vuotta,
  Statutes.vaalit_demokratian_perustana,
  Statutes.ensimmainen_luonnonsuojelulaki_helmi,
  Statutes.jaakiekon_mm_kisat,
  Statutes.ilmastotutkimus_juhlarahasta,
  Statutes.hyvinvointialueiden_rahoituksesta,
  Statutes.kansallisbaletti_vuotta_juhlarahasta,
  Statutes.ahvenanmaan_itsehallinto_vuotta,
  Statutes.oppivelvollisuuslaki_vuotta_juhlarah,
  Statutes.vaino_linna_vuotta,
  Statutes.lasten_oikeudet_lastensuojelutyo,
  Statutes.journalismi_avoin_tiedonvalitys,
  Statutes.lausuntomenettelysta_tiedonhallinnan,
  Statutes.hallitusmuoto_juhlarahasta,
  Statutes.presidentit_mauno_henrik,
  Statutes.suomalainen_saunakulttuuri_juhlaraha,
  Statutes.barokki_rokokoo_juhlarahasta,
  Statutes.topelius_vuotta_juhlarahasta,
  Statutes.saamelaiskulttuurijuhlarahasta,
  Statutes.suomalainen_luonto_juhlarahasta,
  Statutes.aidit_juhlarahasta,
  Statutes.kultakausi_juhlarahasta,
  Statutes.suomalainen_tango_juhlarahasta,
  Statutes.itsenaisyys_juhlarahasta,
  Statutes.alvar_aalto_juhlarahasta,
  Statutes.eino_leino_juhlarahasta,
  Statutes.suomalainen_tyo_juhlarahasta,
  Statutes.uno_cygnaeus_kansanopetus,
  Statutes.tapio_wirkkala_juhlarahasta,
  Statutes.karl_fazer_suomalaisuus,
  Statutes.akseli_gallen_kallela,
  Statutes.jean_sibelius_juhlarahasta,
  Statutes.suomalainen_sisu_juhlarahasta,
  Statutes.rauhan_vuotta_euroopassa,
  Statutes.tove_jansson_juhlarahasta,
  Statutes.emil_wikstrom_juhlarahasta,
  Statutes.lukutaito_juhlarahasta,
  Statutes.omistusosuuden_hankkimista_luovuttam,
  Statutes.ilmari_tapiovaara_sisustustaide,
  Statutes.f_e_sillanpaa,
  Statutes.sophie_mannerheim_juhlarahasta,
  Statutes.eero_jarnefelt_juhlarahasta,
  Statutes.arvo_ylppo_laaketiede,
  Statutes.armi_ratia_taideteollisuus,
  Statutes.jaakiekon_mm_kilpailut,
  Statutes.pankki_vuotta_juhlarahasta,
  Statutes.suomalainen_raha_vuotta,
  Statutes.porvoon_valtiopaivat_juhlarahasta,
  Statutes.sota_autonomian_synty,
  Statutes.ahvenanmaan_demilitarisoinnin_vuotis,
  Statutes.rajoitetusti_verovelvollisen_tulon,
  Statutes.albert_edelfeltin_maalaustaiteen,
  Statutes.rahataiteen_juhlarahasta,
  Statutes.lentoyhtioiden_valiaikaisista_valtio,
  Statutes.kunnan_taloustietojen_toimittamiseen,
  Statutes.hyvinvointialueen_taloustietojen_toi,
  Statutes.kunnan_taloustietojen_toimittamiseen_2025,
  Statutes.hyvinvointialueen_taloustietojen_toi_2025,
  Statutes.valtiovierailut_diplomatiaa_ulkopoli,
  Statutes.veteraanit_juhlarahasta,
  Statutes.luottolaitoksen_valmiussuunnittelun,
  Statutes.tilastokeskuksen_suoritteiden_maksul,
  Statutes.hyvinvointialueen_taloustietojen_toi_2024,
  Statutes.kirsi_kunnas_vuotta,
  Statutes.presidentit_martti_oiva,
  Statutes.verovuodelta_ennen_verotuksen_2024,
  Statutes.kunnan_taloustietojen_toimittamiseen_2024,
  Statutes.verovuodelta_ennen_verotuksen_2023,
  Statutes.verovuodelta_ennen_verotuksen_2022,
  Statutes.arvonlisaverosta,
  Statutes.numismatiikka_juhlarahasta,
  Statutes.valtiopaivat_juhlarahasta,
  Statutes.sidottuun_pitkaaikaissaastamiseen_li,
  Statutes.toimivaltaisen_elakelaitoksen_maaray,
  Statutes.tilastokeskuksesta,
  Statutes.omistamien_osakkeiden_osuustodistust,
  Statutes.vaihtoehtorahastojen_hoitajista_lain,
  Statutes.verotusmenettelysta,
  Statutes.verovuodelta_ennen_verotuksen_2026,
  Statutes.hallinnon_yhteisten_sahkoisen,
  Statutes.hyvinvointialueen_taloustietojen_toi_2023,
  Statutes.kunnan_taloustietojen_toimittamiseen_2023,
  Statutes.hyvinvointialueen_taloustietojen_toi_2022,
  Statutes.kunnan_taloustietojen_toimittamiseen_2022,
  Statutes.luottolaitoksen_sijoituspalveluyrity_2021,
  Statutes.nestemaisten_polttoaineiden_valmiste,
  Statutes.kunnan_taloustietojen_toimittamiseen_2020,
  Statutes.evankelis_luterilaisen_kirkon_2020,
  Statutes.julkisen_hallinnon_tiedonhallintalau,
  Statutes.kansainvalisten_veroriitojen_ratkais,
  Statutes.keskitettya_tulliselvitysta_yleissop,
  Statutes.maksulaitoksen_omien_varojen,
  Statutes.kuntatalouden_hallinnon_neuvotteluku,
  Statutes.liikelaitoksen_lainanoton_rajoista,
  Statutes.kunnallistalouden_hallinnon_neuvotte,
  Statutes.valtionhallinnon_yhteishankinnoista
]

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (195 decrees). -/
def valtiovarainministerioAsetuksetStatutes : List StatuteId :=
  valtiovarainministerioAsetuksetStatutesPartA ++ valtiovarainministerioAsetuksetStatutesPartB

/-- Valtioneuvoston asetus valtion kiinteistövarallisuuden hankinnasta, vuokraamisesta,
    hallinnasta ja hoitamisesta (242/2015) 2 §: Acquisition of real estate with value ≥ 10,000,000 €
    is decided by the competent Ministry (below 10 M€ by the state agency). -/
def stateRealEstateAcquisitionRequiresMinistry (valueCents : NatCents) : Bool :=
  decide (valueCents ≥ euros 10_000_000)

/-- Valtiovarainministeriön asetus maakuntien juhlarahoista (107/2011) 1–2 §:
    5 € Finnish regional commemorative coin alloy specifications: core 75 % Cu / 25 % Ni
    (750‰ / 250‰), outer ring 92 % Cu / 6 % Al / 2 % Ni (920‰ / 60‰ / 20‰), with ±10‰ tolerance. -/
def commemorativeCoin5EuroCoreCompliant (cuPermille niPermille : Nat) : Bool :=
  decide (cuPermille + niPermille = 1000 ∧ 740 ≤ cuPermille ∧ cuPermille ≤ 760)

def commemorativeCoin5EuroRingCompliant (cuPermille alPermille niPermille : Nat) : Bool :=
  decide (cuPermille + alPermille + niPermille = 1000 ∧
          910 ≤ cuPermille ∧ cuPermille ≤ 930 ∧
          50 ≤ alPermille ∧ alPermille ≤ 70 ∧
          10 ≤ niPermille ∧ niPermille ≤ 30)

/-- Valtioneuvoston asetus rahanpesun ja terrorismin rahoittamisen estämisestä annetussa laissa
    tarkoitetuista merkittävistä julkisista tehtävistä (610/2019) 5 & 9 §:
    Finnish AML Politically Exposed Person (PEP) role classification. -/
inductive FinnishAMLPublicOffice where
  | supremeCourtJustice
  | generalRankOfficer
  | municipalClerk
  deriving DecidableEq, Repr

def isFinnishAMLPEP : FinnishAMLPublicOffice → Bool
  | .supremeCourtJustice => true
  | .generalRankOfficer => true
  | .municipalClerk => false

theorem vm_asetukset_rules_and_registry :
    valtiovarainministerioAsetuksetStatutes.length = 195 ∧
    stateRealEstateAcquisitionRequiresMinistry (euros 10_000_000) = true ∧
    stateRealEstateAcquisitionRequiresMinistry (euros 9_999_999) = false ∧
    commemorativeCoin5EuroCoreCompliant 750 250 = true ∧
    commemorativeCoin5EuroRingCompliant 920 60 20 = true ∧
    isFinnishAMLPEP .supremeCourtJustice = true ∧
    isFinnishAMLPEP .generalRankOfficer = true ∧
    isFinnishAMLPEP .municipalClerk = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  simp only [valtiovarainministerioAsetuksetStatutes, List.length_append]
  rfl

end FinnishLaw.Decrees.ValtiovarainministerioAsetukset
