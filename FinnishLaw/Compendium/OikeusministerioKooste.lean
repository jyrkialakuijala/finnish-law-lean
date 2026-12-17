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
# Ministry of Justice Historical Compendium Expansion (160 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 160 live consolidated statutes):
- Asetus eräiden toimien perustamisesta vankiloihin (151/1946): `/akn/fi/act/statute-consolidated/1946/151/fin@`
- Laki tasavallan presidentin vaalista vuonna 1946 (189/1946): `/akn/fi/act/statute-consolidated/1946/189/fin@`
- Asetus lainhuudatus- ja kiinnitysasiain käsittelystä tuomiokunnan arkistossa annetun lain soveltamisesta (1053/1945): `/akn/fi/act/statute-consolidated/1945/1053/fin@19810459`
- Asetus Naarajärven varavankila nimisen itsenäisen, väliaikaisen varavankilan perustamisesta. (1092/1945): `/akn/fi/act/statute-consolidated/1945/1092/fin@`
- Laki poikkeuksellisesta vaalioikeudesta ja vaalikelpoisuudesta vuonna 1945 toimitettavissa kunnallisvaaleissa. (733/1945): `/akn/fi/act/statute-consolidated/1945/733/fin@`
- Asetus Miehikkälän varavankila nimisen itsenäisen, väliaikaisen varavankilan perustamisesta. (686/1945): `/akn/fi/act/statute-consolidated/1945/686/fin@`
- Asetus eräiden alioikeuden arkistoon kuuluvien asiakirjain luovuttamisesta hovioikeudelle (38/1945): `/akn/fi/act/statute-consolidated/1945/38/fin@`
- Laki valtakunnanoikeuden jäsenten vaalista vuonna 1945 (673/1945): `/akn/fi/act/statute-consolidated/1945/673/fin@`
-/

namespace FinnishLaw.Compendium.OikeusministerioKooste

open FinnishLaw.Core

private def oikeusministerioKoosteStatutesPart1 : List StatuteId := [
  Statutes.toimien_perustamisesta_vankiloihin,
  Statutes.tasavallan_presidentin_vaalista,
  Statutes.lainhuudatus_kiinnitysasiain_kasitte_1945,
  Statutes.naarajarven_varavankila_nimisen,
  Statutes.poikkeuksellisesta_vaalioikeudesta_v_1945,
  Statutes.miehikkalan_varavankila_nimisen,
  Statutes.alioikeuden_arkistoon_kuuluvien,
  Statutes.valtakunnanoikeuden_jasenten_vaalist,
  Statutes.viipurin_laaninvankilan_lakkauttamis,
  Statutes.edustajanvaalien_vaalipiireista,
  Statutes.sakkovarojen_kayttamisesta_saannoste,
  Statutes.niiden_henkiloluettelojen_maksusta_1944,
  Statutes.tasavallan_presidentin_maaraamisesta,
  Statutes.edustajanvaalien_toimittamisesta,
  Statutes.vuoden_varsinaisten_kunnanvaltuutett,
  Statutes.oikeushallinnon_alaisten_virkojen,
  Statutes.kanslistin_toimen_perustamisesta_1944,
  Statutes.oikeusneuvosmiehen_kaupunginviskaali,
  Statutes.valiaikaisten_tuomiokuntain_tuomarin,
  Statutes.kakisalmen_kaupungin_ulosottoviranom,
  Statutes.yksityisten_rautateiden_laillistukse,
  Statutes.kihlakunnantuomarien_tuomiokuntien_n,
  Statutes.ulkopuolella_tehtyjen_rikosten,
  Statutes.asiamiehesta_oikeudenkayntiavustajas,
  Statutes.poikkeuksista_rikosasiain_oikeudenka,
  Statutes.maistraatin_oikeusneuvosmiehen_viran,
  Statutes.kaupunkien_ulosottoviranomaisten_jar,
  Statutes.tasavallan_presidentin_vaalista_1942,
  Statutes.vuoden_varsinaisten_kunnanvaltuutett_1942,
  Statutes.kannaksen_varavankila_nimisen,
  Statutes.valiaikaisen_laaninvankilan_perustam,
  Statutes.rikosilmoitusten_poistamisesta_rikos_1942,
  Statutes.vaeston_toimeentuloa_vaarantavien,
  Statutes.valkealan_kerimaen_tuomiokuntain,
  Statutes.ulosottotoimenpiteitten_keskeyttamis,
  Statutes.konkurssimenettelyn_keskeyttamisesta,
  Statutes.edustajanvaalien_siirtamisesta,
  Statutes.iisalmen_pielaveden_rautalammin,
  Statutes.lakanneiden_alioikeuksien_arkistoiss,
  Statutes.vuoden_varsinaisten_kunnanvaltuutett_1940,
  Statutes.kihlakunnantuomarinvirkojen_tuomioku,
  Statutes.kaupunkien_oikeushallinnon_alaisten,
  Statutes.oikeushallinnon_alaisten_hangon,
  Statutes.viipurin_hovioikeuden_ovenvartijan,
  Statutes.ulosotto_veronkantoviranomaisista_er,
  Statutes.viipurin_laaninvankilan_lakkauttamis_1940,
  Statutes.rikosasiain_kasittelysta_sodan,
  Statutes.tasavallan_uuden_presidentin,
  Statutes.lisayksesta_asetukseen_velkojain,
  Statutes.vuoden_varsinaisten_kunnanvaltuutett_1939,
  Statutes.suvannon_tuomiokunnan_tuomarinviran,
  Statutes.kajaanin_varavankilan_lakkauttamises,
  Statutes.tasavallan_luxemburgin_suurherttuaku,
  Statutes.riihimaen_sukevan_keskusvankilain,
  Statutes.rovaniemen_tuomiokunnan_tuomarinvira,
  Statutes.lapuan_tuomiokunnan_tuomarinviran,
  Statutes.lappeenrannan_keskusvankilan_lakkaut,
  Statutes.rikostutkimuskeskuksesta,
  Statutes.apulaistoimistopaallikon_viran_nuore,
  Statutes.alemman_palkkausluokan_nuoremman,
  Statutes.turun_keskusvankilan_apulaisopettaja,
  Statutes.virkojen_toimien_perustamisesta_1937_495,
  Statutes.ayrapaan_tuomiokunnan_tuomarinviran,
  Statutes.tuusulan_tuomiokunnan_tuomarinviran,
  Statutes.oikeusministerion_virkojen_jarjestel,
  Statutes.petsamon_kihlakunnan_kruununvoudin,
  Statutes.ruotsin_valilla_tehdyn_1936,
  Statutes.saksan_kanssa_veroasioissa,
  Statutes.saksan_kanssa_veroasioissa_1936,
  Statutes.viipurin_kihlakunnan_kruununvoudinvi,
  Statutes.suojarven_tuomiokunnan_tuomarinviran,
  Statutes.tanskan_valilla_tehdyn_1935,
  Statutes.karvian_varavankila_nimisen,
  Statutes.pelson_varavankila_nimisen,
  Statutes.oikeusministerion_tilastotoimiston_t,
  Statutes.konnunsuon_keskusvankilan_perustamis,
  Statutes.vankilapsykiatrin_viran_perustamises,
  Statutes.tanskan_islannin_norjan_1934,
  Statutes.tyottomyyskassoista_joilla_on,
  Statutes.kiireellisten_vesioikeusasiain_kasit
]

private def oikeusministerioKoosteStatutesPart2 : List StatuteId := [
  Statutes.tanskan_islannin_norjan_1934_334,
  Statutes.petsamon_varavankila_nimisen,
  Statutes.riihimaen_vankiaseman_lakkauttamises,
  Statutes.alankomaiden_kanssa_rikoksentekijain,
  Statutes.akordilaki,
  Statutes.belgian_valisen_rikoksentekijain,
  Statutes.oikeusministerion_vankeinhoitoasiain,
  Statutes.oikeudesta_paasta_vaaliehdolle,
  Statutes.oikeusministerion_painovapausasiaint,
  Statutes.naispuolisen_apulaisjohtajan_viran,
  Statutes.italian_kesken_rikoksentekijain,
  Statutes.niiden_henkiloluettelojen_maksusta_1930,
  Statutes.lyperton_varavankila_nimisen,
  Statutes.virtain_varavankila_nimisen,
  Statutes.nuoremman_puhtaaksikirjoittajan_toim,
  Statutes.kansainvalisluontoisista_perheoikeud,
  Statutes.itavallan_valisen_rikoksentekijain,
  Statutes.riihimaen_varavankila_nimisen,
  Statutes.menettelysta_tyolaitokseen_otetun,
  Statutes.sisaltava_paivana_tammikuuta,
  Statutes.belgian_valisen_rikoksentekijain_1928,
  Statutes.apulaiskirjaajan_kolmen_tilastoapula,
  Statutes.lahden_varavankila_nimisen,
  Statutes.apukamreerinviran_perustamisesta_oik,
  Statutes.yhden_asessorinviran_lakkauttamisest,
  Statutes.keravan_valiaikaisen_nuorisovankilan,
  Statutes.keravan_nuorisovankilasta,
  Statutes.karajakuntien_vankihuoneista,
  Statutes.norjan_valisen_patsjoen,
  Statutes.tuusulan_vankisiirtolan_muodostamise,
  Statutes.kuntain_asukkaiden_kihlakunnantuomar,
  Statutes.eraanlaisten_rikosilmoitusten_poista,
  Statutes.asessorinviran_lakkauttamisesta_wiip,
  Statutes.asessorinviran_lakkauttamisesta_viip,
  Statutes.hameenlinnan_keskus_laaninvankilasta,
  Statutes.kihlakunnanoikeuksien_karajahuoneist,
  Statutes.vankien_kuljetuksesta,
  Statutes.latvian_valisen_rikoksentekijain,
  Statutes.iisalmen_pielaveden_rautalammin_1925,
  Statutes.erinaisten_virkojen_lakkauttamisesta,
  Statutes.norjan_valilla_kristianiassa,
  Statutes.norjan_valilla_paivana_1924,
  Statutes.turun_akatemian_oikeuttamisesta,
  Statutes.yhden_hovioikeudenneuvoksenviran_lak,
  Statutes.erinaisten_virkojen_lakkauttamisesta_1924,
  Statutes.erinaisten_virkojen_lakkauttamisesta_1924_9,
  Statutes.karajajyvain_lakkauttamisesta,
  Statutes.vankeinhoitohallituksen_lakkauttamis,
  Statutes.lisattyjen_oikeuden_istuntojen,
  Statutes.ita_siperiassa_olevain,
  Statutes.valtiorikosoikeuksien_tuomitsemien_h,
  Statutes.sisaltava_taydentavia_saannoksia,
  Statutes.paivana_marraskuuta_annettujen,
  Statutes.yleisista_varoista_rikosasioissa,
  Statutes.niiden_henkiloluettelojen_maksusta_1920,
  Statutes.oikeuskemistin_viran_perustamisesta,
  Statutes.valtiorikosoikeuksien_tuomitsemien_h_1920,
  Statutes.valtiorikosten_kasittelemista_varten,
  Statutes.kansalaisoikeutta_koskevain_asiain,
  Statutes.aleksanterin_yliopiston_venajan,
  Statutes.sukevan_ilmajoen_konnunsuon,
  Statutes.assistentinviran_perustamisesta_hels,
  Statutes.venajankielen_tulkinviran_lakkauttam,
  Statutes.valtiotalouden_oikeusperusteista,
  Statutes.rikosrekisterista,
  Statutes.valtiorikosoikeuksien_tuomitsemain_r,
  Statutes.lisapoytakirja_itavalta_unkarin,
  Statutes.joka_sisaltaa_valittavat,
  Statutes.sisaltava_valittavat_saannokset,
  Statutes.valtiorikosten_kasittelemista_varten_1918,
  Statutes.toisen_protokollasihteerinviran_peru,
  Statutes.oikeus_mielitautiopin_alilaakarinvir,
  Statutes.eraan_papintodistusta_koskevan,
  Statutes.ahvenanmaan_kihlakunnan_erottamisest,
  Statutes.hovioikeuksien_presidenttien_virkami,
  Statutes.kuusjarven_kunnan_erottamisesta,
  Statutes.seitsemannen_jaoston_asettamisesta,
  Statutes.viidennen_kuudennen_jaoston,
  Statutes.viidennen_kuudennen_jaoston_1917,
  Statutes.laanin_kihlakunnanvankilain_menosaan
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (160 statutes). -/
def oikeusministerioKoosteStatutes : List StatuteId :=
  oikeusministerioKoosteStatutesPart1 ++ oikeusministerioKoosteStatutesPart2

private theorem oikeusministerioKoosteStatutes_length : oikeusministerioKoosteStatutes.length = 160 := by
  simp only [oikeusministerioKoosteStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship Ministry of Justice instruments:
    - Nordic Bankruptcy Convention Act (333/1934): consolidated eff. 1.5.1983
    - Composition Act (Akordilaki, 148/1932): consolidated eff. 1.1.1991
    - International Family Law Relations Decree (419/1929): consolidated eff. 1.11.1993
    - 1946 Presidential Election Act (189/1946): Finlex anchor 1.1.1946 -/
inductive JusticeKoosteInstrument where
  | nordicBankruptcy1934
  | compositionAct1932
  | intlFamilyLaw1929
  | presidentialElection1946
  deriving DecidableEq, Repr

def justiceKoosteStatute : JusticeKoosteInstrument → StatuteId
  | .nordicBankruptcy1934 => Statutes.tanskan_islannin_norjan_1934
  | .compositionAct1932 => Statutes.akordilaki
  | .intlFamilyLaw1929 => Statutes.kansainvalisluontoisista_perheoikeud
  | .presidentialElection1946 => Statutes.tasavallan_presidentin_vaalista

def justiceKoosteEntryDate : JusticeKoosteInstrument → Date
  | .nordicBankruptcy1934 => { year := 1983, month := 5, day := 1 }
  | .compositionAct1932 => { year := 1991, month := 1, day := 1 }
  | .intlFamilyLaw1929 => { year := 1993, month := 11, day := 1 }
  | .presidentialElection1946 => { year := 1946, month := 1, day := 1 }

def isJusticeKoosteInForceOn (inst : JusticeKoosteInstrument) (d : Date) : Bool :=
  decide (justiceKoosteEntryDate inst ≤ d)

theorem oikeusministerio_kooste_rules_and_registry :
    oikeusministerioKoosteStatutes.length = 160 ∧
    (justiceKoosteStatute .compositionAct1932).rank = .actOfParliament ∧
    isJusticeKoosteInForceOn .nordicBankruptcy1934 { year := 1983, month := 5, day := 1 } = true ∧
    isJusticeKoosteInForceOn .compositionAct1932 { year := 1990, month := 12, day := 31 } = false := by
  exact ⟨oikeusministerioKoosteStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.OikeusministerioKooste
