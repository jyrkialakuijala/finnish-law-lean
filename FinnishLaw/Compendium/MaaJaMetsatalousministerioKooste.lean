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
# Ministry of Agriculture & Forestry Historical Compendium Expansion (231 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 231 live consolidated statutes):
- Asetus maanhankintalaissa Maatalousseurojen Keskusliitolle sekä maanviljelys- ja talousseuroille annetun toimivallan käyttämisestä. (507/1945): `/akn/fi/act/statute-consolidated/1945/507/fin@19510064`
- Laki leipäviljan tuotannon tukemisesta satovuosina 1946-1947 ja 1947- 1948 (1076/1945): `/akn/fi/act/statute-consolidated/1945/1076/fin@19480362`
- Asetus maatalousministeriön asutusasiainosastosta (145/1945): `/akn/fi/act/statute-consolidated/1945/145/fin@19470310`
- Asetus väliaikaisesta kalastusoikeudesta annetun lain soveltamisesta (67/1945): `/akn/fi/act/statute-consolidated/1945/67/fin@`
- Asetus maanomistajan ennakkoraivauksista annetun lain mukaan suorittamien raivaustöiden huomioon ottamisesta maanhankintalain mukaisen maatalousmaan luovutusvelvollisuuden vähennyksenä. (775/1945): `/akn/fi/act/statute-consolidated/1945/775/fin@`
- Asetus Maatalousseurojen Keskusliiton sekä maanviljelys- ja talousseurojen tehtävistä Pohjois-Suomen hävitetyn alueen maaseudun jälleenrakentamistyössä. (508/1945): `/akn/fi/act/statute-consolidated/1945/508/fin@`
- Laki väliaikaisesta kalastusoikeudesta (50/1945): `/akn/fi/act/statute-consolidated/1945/50/fin@`
- Asetus eräiden maatalousministeriön asutusasiainosaston virkojen ja toimien uudelleen järjestämisestä (146/1945): `/akn/fi/act/statute-consolidated/1945/146/fin@`
-/

namespace FinnishLaw.Compendium.MaaJaMetsatalousministerioKooste

open FinnishLaw.Core

private def maaJaMetsatalousministerioKoosteStatutesPart1 : List StatuteId := [
  Statutes.maanhankintalaissa_maatalousseurojen,
  Statutes.leipaviljan_tuotannon_tukemisesta_1945,
  Statutes.maatalousministerion_asutusasiainosa_1945,
  Statutes.valiaikaisesta_kalastusoikeudesta_la_1945,
  Statutes.maanomistajan_ennakkoraivauksista_la,
  Statutes.maatalousseurojen_keskusliiton_maanv,
  Statutes.valiaikaisesta_kalastusoikeudesta_1945,
  Statutes.maatalousministerion_asutusasiainosa_1945_146,
  Statutes.maataloustuotteiden_viennin_saannost,
  Statutes.sosialististen_neuvostotasavaltain_l_1945_309,
  Statutes.maatalousministerion_toimialaan_kuul,
  Statutes.yliassistentin_viran_perustamisesta,
  Statutes.maataloustarkastajan_viran_perustami,
  Statutes.leipaviljan_tuotannon_tukemisesta_1944,
  Statutes.asutuslautakunnista_lain_toimeenpano,
  Statutes.sisaltava_saannoksia_menettelysta,
  Statutes.siementarkastuslaitoksen_tekemista_t,
  Statutes.paakirjanpitajan_toimen_perustamises_1944,
  Statutes.yksityisen_tutkinnon_suorittamisesta,
  Statutes.rappiotilojen_pakkolunastamisesta_as,
  Statutes.virkojen_toimien_perustamisesta_1944,
  Statutes.maanmittauspalkkion_valiaikaisesta_k,
  Statutes.valiaikaisesta_kalastusoikeudesta_la_1943,
  Statutes.valtakunnan_yhteyteen_palautetulla_1943,
  Statutes.valtakunnan_yhteyteen_palautetulla_1943_390,
  Statutes.valtakunnan_yhteyteen_palautetun,
  Statutes.metsanparannuslain_toimeenpanemisest_1943,
  Statutes.valiaikaisesta_kalastusoikeudesta_1943,
  Statutes.virkojen_toimien_perustamisesta_1943,
  Statutes.asutustoiminnasta_johtuvien_saamiste,
  Statutes.karjaan_kauppalan_vaakunasta,
  Statutes.metsanparannuslaki_1943,
  Statutes.valtakunnan_yhteyteen_palautetun_1942,
  Statutes.siirtovaen_pika_asutuslain,
  Statutes.siirtovaen_pika_asutuslain_1942,
  Statutes.vuosina_tuotettujen_kotimaisten,
  Statutes.hallinnon_hoitamisesta_valtakunnan,
  Statutes.maatalousseurojen_keskusliiton_maanv_1942,
  Statutes.maatalousseurojen_keskusliiton_maanv_1942_626,
  Statutes.lisamaan_hankinnan_edistamisesta,
  Statutes.maataloustuotteiden_viennin_saannost_1942,
  Statutes.tanskalais_saksalais_suomalais,
  Statutes.yksityismetsan_kayttooikeuden_valiai,
  Statutes.maatalouskoelaitoksen_maatutkimusosa,
  Statutes.puhelinkeskuksenhoitajan_toimen_peru,
  Statutes.maanmittauspalkkion_valiaikaisesta_k_1942,
  Statutes.maanmittauspalkkion_valiaikaisesta_k_1942_223,
  Statutes.kalan_riistan_pyydystamista,
  Statutes.valiaikaisesta_kalastusoikeudesta_1941,
  Statutes.maataloushallituksesta,
  Statutes.vuonna_tuotetun_kotimaisen,
  Statutes.kotielainten_hankkimisesta_siirtovae,
  Statutes.pienviljelijain_sonninpitoyhdistyksi,
  Statutes.maaraajasta_jonka_kuluessa_1941_385,
  Statutes.metsanhakkuusopimusten_voimassaoloaj,
  Statutes.valiaikaisesta_kalastusoikeudesta_la_1941,
  Statutes.maanmittaushallinnon_virkojen_toimie,
  Statutes.aluemetsanhoitajan_viran_perustamise,
  Statutes.virkojen_perustamisesta_maanmittaush,
  Statutes.maaraajasta_jonka_kuluessa_1940,
  Statutes.siirtovaen_pika_asutuslaissa,
  Statutes.maatalousministerion_toimialaan_kuul_1940,
  Statutes.vanhemman_vahtimestarin_toimen,
  Statutes.kartanpiirtajan_toimien_perustamises,
  Statutes.siirtovaen_nautakarjan_sijoittamis,
  Statutes.siirtovaen_nautakarjan_sijoittamis_1940,
  Statutes.vuonna_tuotetun_kotimaisen_1940,
  Statutes.viljan_viljatuotteiden_varastoimisve,
  Statutes.luonnonsuojeluvalvojan_kamreerin_vir,
  Statutes.toimenpiteista_elaintautien_levenemi,
  Statutes.metsanhoidon_tarkastajan_viran,
  Statutes.viljan_viljatuotteiden_varastoimisve_1939,
  Statutes.maataloustuotteiden_viennin_saannost_1939,
  Statutes.kotimaisen_viljan_menekin_1938,
  Statutes.kotimaisen_viljan_menekin_1938_303,
  Statutes.virkojen_toimien_perustamisesta_1938_7,
  Statutes.virkojen_toimien_perustamisesta_1938_25,
  Statutes.metsanparannuslain_toimeenpanemisest_1938,
  Statutes.sisaltava_paatsjoen_kalastuspiirin,
  Statutes.lentokentilla_toimivien_tie
]

private def maaJaMetsatalousministerioKoosteStatutesPart2 : List StatuteId := [
  Statutes.lentokentilla_toimivien_posti,
  Statutes.maatalouden_koe_tutkimustoiminnan,
  Statutes.uuden_toisen_assistentin,
  Statutes.assistentin_virkojen_perustamisesta,
  Statutes.virkojen_toimien_perustamisesta_1938_8,
  Statutes.viljatuotteista_vuonna_kannettavista,
  Statutes.teurastetun_siipikarjan_syotavan,
  Statutes.elaintautilain,
  Statutes.siementavarain_maahan_tuonnista,
  Statutes.virkojen_toimien_perustamisesta_1937,
  Statutes.metsanparannuslaki_1937,
  Statutes.virkojen_toimien_perustamisesta_1937_483,
  Statutes.virkojen_toimien_perustamisesta_1937_474,
  Statutes.vanhemman_assistentin_viran,
  Statutes.suonkuivatustyonjohtajan_toimien_per,
  Statutes.uusien_virkojen_perustamisesta_1937_72,
  Statutes.maataloustuotteiden_viennin_saannost_1936,
  Statutes.asutustilallisten_vuotuismaksujen_al,
  Statutes.pienviljelijain_sonninpitoyhdistyksi_1936,
  Statutes.asutushallituksen_lakkauttamisesta,
  Statutes.norjan_kanssa_toimenpiteista,
  Statutes.norjan_kanssa_toimenpiteista_1936,
  Statutes.toisen_apulaislaaninmaanmittausinsin,
  Statutes.metsanparannuslain_toimeenpanemisest_1935,
  Statutes.laatokalla_sosialististen_neuvostota,
  Statutes.pienviljelijain_sonninpitoyhdistyksi_1935,
  Statutes.metsastyksenvalvojan_toimesta,
  Statutes.virkojen_toimien_perustamisesta_1935,
  Statutes.kolmen_suonkuivausmetsanhoitajanvira,
  Statutes.toimistoinsinoorin_viran_perustamise,
  Statutes.elainsuojelulain,
  Statutes.erikoisasutustoiminnasta,
  Statutes.osakeyhtio_maakiinteistopankin_oikeu_1934,
  Statutes.saannosten_hyvaksymisesta_sosialisti,
  Statutes.metsastyksenvalvojalle_suoritettavis,
  Statutes.maataloustuotteiden_viennin_saannost_1934,
  Statutes.eraanlaisten_vehnarehujauhojen_tuonn,
  Statutes.sosialististen_neuvostotasavaltain_l_1934_72,
  Statutes.sosialististen_neuvostotasavaltain_l_1934_73,
  Statutes.uusien_metsatyonjohtajatoimien_perus,
  Statutes.maanmittauspalkkion_vahentamisesta_v,
  Statutes.eraanlaisten_vehnarehujauhojen_tuonn_1934,
  Statutes.maatalouden_velkain_vakauttamisesta,
  Statutes.sisaltava_saannoksia_maatalouden,
  Statutes.maatalouden_velkain_vakauttamisesta_1933,
  Statutes.ruotsin_valilla_toukokuun_1933,
  Statutes.tornionjoen_kalastusalueen_kalastuss_1933,
  Statutes.metsahallituksen_tilikonttorin_metsa,
  Statutes.maanmittauspalkkion_vahentamisesta_v_1933,
  Statutes.poronhoitolain_1932,
  Statutes.oravan_metsastamisesta,
  Statutes.metsanparannuslaki_1932,
  Statutes.maataloudenharjoittajain_velkojen_ma,
  Statutes.maitotaloustuotteiden_hintojen_vakii,
  Statutes.maataloudenharjoittajain_velkojen_ma_1932,
  Statutes.ahvenanmaan_maakunnassa_olevan,
  Statutes.metsanparannuslain_toimeenpanemisest_1932,
  Statutes.maatalousministeriolle_annetusta_val,
  Statutes.maatalouden_koe_tutkimustoiminnasta,
  Statutes.maanmittauspalkkion_vahentamisesta_v_1932,
  Statutes.metsahallituksen_toimien_lakkauttami,
  Statutes.kotimaisen_viljan_menekin_1931,
  Statutes.varojen_kayttamisesta_maan,
  Statutes.tehtavien_yhden_kamreerin,
  Statutes.tarkastajanviran_perustamisesta_oulu,
  Statutes.toimien_lakkauttamisesta_asutushalli,
  Statutes.toimien_perustamisesta_maatalousmini,
  Statutes.asutustarkastajanviran_perustamisest,
  Statutes.maitotalouskoelaitoksesta,
  Statutes.pienviljelijain_sonninpitoyhdistyksi_1930,
  Statutes.metsanhoitolautakuntain_metsakiinnit,
  Statutes.pienviljelijain_sonninpitoyhdistyksi_1930_403,
  Statutes.varojen_myontamisesta_lainoiksi,
  Statutes.suonkuivatusosaston_perustamisesta_m,
  Statutes.uuden_kotitalouden_apulaistarkastaja,
  Statutes.kirkollisiin_tarkoituksiin_viljassa,
  Statutes.varojen_varaamisesta_soiden,
  Statutes.varojen_kayttamisesta_maan_1929,
  Statutes.elainten_kuljetukseen_kaytettyjen,
  Statutes.tilain_maanluontoa_koskevain
]

private def maaJaMetsatalousministerioKoosteStatutesPart3 : List StatuteId := [
  Statutes.pohjois_karjalan_rajaseutujen,
  Statutes.maatalousministerion_yhden_esittelij,
  Statutes.maanmittausinsinooreille_asutustoist,
  Statutes.vuokra_alueiden_kalastustorppain,
  Statutes.karjalan_kannaksen_raja,
  Statutes.maatalousoppilaitoksista_paivana_hei,
  Statutes.maanmittaushallinnosta_paivana_heina,
  Statutes.maatalousministerion_yhden_vanhemman_1928,
  Statutes.metsa_lauttaustyovaen_asumuksista,
  Statutes.karjaan_kauppalan_perustamisesta,
  Statutes.tasavallan_ruotsin_kuningaskunnan_1927,
  Statutes.ruotsin_valisen_yhteisen,
  Statutes.maksuista_joita_on,
  Statutes.virkain_jarjestelysta_metsahallituks,
  Statutes.elainten_niista_saatujen,
  Statutes.lisayksesta_paivana_toukokuuta,
  Statutes.ruotsin_valilla_helsingissa,
  Statutes.maatalousministerion_yhden_nuoremman,
  Statutes.isojaosta_verollepanosta_mailla_1925,
  Statutes.petsamon_kihlakunnassa_olevain,
  Statutes.petsamon_kihlakunnassa_olevain_1925,
  Statutes.valiaikaisista_toimenpiteista_metsam,
  Statutes.ruotsin_valisen_poroja,
  Statutes.s_kalastussaanto_vuoremajoen,
  Statutes.laatokalla_venajan_vesialueella,
  Statutes.kalastustorppain_lunastamisesta_paiv,
  Statutes.kalastustorppain_lunastamisesta,
  Statutes.venajan_valilla_helsingissa,
  Statutes.helsingissa_lokakuun_paivana,
  Statutes.saannoksien_hyvaksymisesta_venajan,
  Statutes.saannoksien_hyvaksymisesta_venajan_1924,
  Statutes.ranskalaisten_tavarain_alkuperatodis,
  Statutes.maataloushallituksen_kalataloudellis,
  Statutes.kalastajavaeston_hallussa_olevien,
  Statutes.maataloushallituksesta_1923,
  Statutes.saannosten_hyvaksymisesta_venajan,
  Statutes.maataloushallituksesta_paivana_marra,
  Statutes.venajan_valisen_helsingissa,
  Statutes.kreikkalais_katolisen_kirkollishalli,
  Statutes.luotsi_majakkalaitoksen_majakka,
  Statutes.lopen_hoitoalueen_metsanhoitajanvira,
  Statutes.metsamaiden_asuttamisesta_niilla,
  Statutes.metsamaiden_asuttamisesta_niilla_1922,
  Statutes.paivana_syyskuuta_kotielaintautien,
  Statutes.konginkankaan_sumiaisten_kalastushoi,
  Statutes.viitasaaren_kalastushoitoalueesta,
  Statutes.yhdenmukaisista_toimenpiteista_poroj,
  Statutes.saannoksien_hyvaksymisesta_norjan,
  Statutes.asutustiloista_toukokuun_paivana,
  Statutes.venajan_valilla_kalastuksen,
  Statutes.paivana_tammikuuta_annetulla,
  Statutes.metsahallinnosta_paivana_kesakuuta,
  Statutes.metsankayton_rajoittamisesta_tiloill,
  Statutes.karjalan_kannaksen_rajakomendantin,
  Statutes.takuun_myontamisesta_maalaiskunnille,
  Statutes.siita_taksasta_jonka_1920_291,
  Statutes.kalastajatorppia_koskevien_vuokrasop,
  Statutes.virkatalojen_niista_muodostettujen,
  Statutes.asutusneuvoksen_asutustoimintaa_vart,
  Statutes.maanmittauslaitoksesta_1918,
  Statutes.kalastushallituksesta,
  Statutes.kolmannen_protokollasihteerinviran_n,
  Statutes.kalastushallituksesta_paivana_heinak,
  Statutes.maanmittauslaitoksesta_paivana_kesak,
  Statutes.maataloushallituksesta_1917,
  Statutes.joka_sisaltaa_laaninmetsalautakuntie,
  Statutes.suoranaista_valtioapua_nauttivien,
  Statutes.yksityismetsien_ylitarkastajanviran,
  Statutes.metsatieteellisen_koelaitoksen_johto,
  Statutes.menettelysta_maanmittaustoimituksiss,
  Statutes.jolla_paivana_toukokuuta
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (231 statutes). -/
def maaJaMetsatalousministerioKoosteStatutes : List StatuteId :=
  maaJaMetsatalousministerioKoosteStatutesPart1 ++ maaJaMetsatalousministerioKoosteStatutesPart2 ++ maaJaMetsatalousministerioKoosteStatutesPart3

private theorem maaJaMetsatalousministerioKoosteStatutes_length : maaJaMetsatalousministerioKoosteStatutes.length = 231 := by
  simp only [maaJaMetsatalousministerioKoosteStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship MMM instruments:
    - 1917 National Board of Agriculture Decree (110-013/1917): eff. 1.1.1918
    - Bread-Grain Production Support Act (1076/1945): Finlex anchor 1.1.1945
    - Temporary Fishing Rights Act (50/1945): Finlex anchor 1.1.1945 -/
inductive MMMKoosteInstrument where
  | boardOfAgriculture1917
  | breadGrainSupport1945
  | tempFishingRights1945
  deriving DecidableEq, Repr

def mmmKoosteStatute : MMMKoosteInstrument → StatuteId
  | .boardOfAgriculture1917 => Statutes.maataloushallituksesta_1917
  | .breadGrainSupport1945 => Statutes.leipaviljan_tuotannon_tukemisesta_1945
  | .tempFishingRights1945 => Statutes.valiaikaisesta_kalastusoikeudesta_1945

def mmmKoosteEntryDate : MMMKoosteInstrument → Date
  | .boardOfAgriculture1917 => { year := 1918, month := 1, day := 1 }
  | .breadGrainSupport1945 => { year := 1945, month := 1, day := 1 }
  | .tempFishingRights1945 => { year := 1945, month := 1, day := 1 }

def isMMMKoosteInForceOn (inst : MMMKoosteInstrument) (d : Date) : Bool :=
  decide (mmmKoosteEntryDate inst ≤ d)

theorem mmm_kooste_rules_and_registry :
    maaJaMetsatalousministerioKoosteStatutes.length = 231 ∧
    (mmmKoosteStatute .breadGrainSupport1945).rank = .actOfParliament ∧
    isMMMKoosteInForceOn .boardOfAgriculture1917 { year := 1918, month := 1, day := 1 } = true ∧
    isMMMKoosteInForceOn .boardOfAgriculture1917 { year := 1917, month := 12, day := 31 } = false := by
  exact ⟨maaJaMetsatalousministerioKoosteStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.MaaJaMetsatalousministerioKooste
