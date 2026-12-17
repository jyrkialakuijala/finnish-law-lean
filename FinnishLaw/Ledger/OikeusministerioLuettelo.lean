import FinnishLaw.Core.ProvenanceExpandedBC
import FinnishLaw.Core.ProvenanceExpandedBD
import FinnishLaw.Core.ProvenanceExpandedBE
import FinnishLaw.Core.ProvenanceExpandedBF
import FinnishLaw.Core.ProvenanceExpandedBG
import FinnishLaw.Core.ProvenanceExpandedBH
import FinnishLaw.Core.ProvenanceExpandedBI
import FinnishLaw.Core.ProvenanceExpandedBJ
import FinnishLaw.Core.Time

/-!
# Ministry of Justice Historical Ledger Expansion (183 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 183 live consolidated statutes):
- Päätös Lahden kaupungin raastuvanoikeuden ja maistraatin kokoonpanosta ja toiminnasta (572/1944): `/akn/fi/act/statute-consolidated/1944/572/fin@`
- Oikeusministeriön päätös koirien ottamisesta puolustusvoimain käyttöön. (320/1943): `/akn/fi/act/statute-consolidated/1943/320/fin@`
- Päätös Uudenkaupungin raastuvanoikeuden ja maistraatin kokoonpanosta ja toiminnasta (362/1943): `/akn/fi/act/statute-consolidated/1943/362/fin@`
- Päätös eräiden vankien armahtamisesta (124/1943): `/akn/fi/act/statute-consolidated/1943/124/fin@`
- Päätös palkkauksen vahvistamisesta Joensuun kaupungin pormestarille ja oikeusneuvosmiehelle (728/1943): `/akn/fi/act/statute-consolidated/1943/728/fin@`
- Päätös palkkauksen vahvistamisesta Kokkolan kaupungin oikeusneuvosmiehelle (1081/1943): `/akn/fi/act/statute-consolidated/1943/1081/fin@`
- Päätös palkkauksen vahvistamisesta Kotkan kaupungin oikeusneuvosmiehelle (658/1943): `/akn/fi/act/statute-consolidated/1943/658/fin@`
- Päätös Rovaniemen kihlakunnan muodostamisesta (56/1943): `/akn/fi/act/statute-consolidated/1943/56/fin@`
-/

namespace FinnishLaw.Ledger.OikeusministerioLuettelo

open FinnishLaw.Core

private def oikeusministerioLuetteloStatutesPart1 : List StatuteId := [
  Statutes.paatos_lahden_kaupungin_1944,
  Statutes.oikeusministerion_paatos_koirien,
  Statutes.paatos_uudenkaupungin_raastuvanoikeu_1943,
  Statutes.paatos_vankien_armahtamisesta,
  Statutes.paatos_palkkauksen_vahvistamisesta_1943_728,
  Statutes.paatos_palkkauksen_vahvistamisesta_1943_1081,
  Statutes.paatos_palkkauksen_vahvistamisesta_1943_658,
  Statutes.paatos_rovaniemen_kihlakunnan,
  Statutes.paatos_kalastuksesta_oulujoen,
  Statutes.paatos_tasavallan_presidentin_1942,
  Statutes.paatos_jyvaskylan_kaupungin_1942,
  Statutes.paatos_pyhajoen_vihannin,
  Statutes.paatos_kalastuksesta_oulujoen_1941,
  Statutes.paatos_vankien_armahtamisesta_1941,
  Statutes.paatos_tottijarven_kunnan_1940,
  Statutes.paatos_tilojen_alueiden_1940,
  Statutes.paatos_tilojen_alueiden_1940_467,
  Statutes.paatos_porvoon_kaupungin,
  Statutes.paatos_tasavallan_uuden,
  Statutes.paatos_vankien_armahtamisesta_1940,
  Statutes.paatos_vankien_armahtamisesta_1939,
  Statutes.paatos_uuden_palkkauksen_1939,
  Statutes.paatos_kotkan_kaupungin,
  Statutes.paatos_kansanedustajain_luvun_1938,
  Statutes.paatos_kansanedustajain_luvun_1938_437,
  Statutes.paatos_ulosottoasioita_koskevien,
  Statutes.paatos_tampereen_kaupungin_1937,
  Statutes.paatos_pielisjarven_tuomiokuntaan,
  Statutes.paatos_kemin_tuomiokuntaan,
  Statutes.paatos_piippolan_tuomiokuntaan,
  Statutes.paatos_palkkaussaannon_vahvistamises_1937,
  Statutes.paatos_palkkauksen_vahvistamisesta_1937,
  Statutes.paatos_hameenlinnan_kaupungin_1937,
  Statutes.paatos_palkkauksen_vahvistamisesta_1937_300,
  Statutes.paatos_muikunpyynnin_kieltamisesta,
  Statutes.paatos_niiden_valitsijamiesten_1936,
  Statutes.paatos_suojarven_tuomiokuntaan,
  Statutes.paatos_salmin_tuomiokuntaan,
  Statutes.paatos_leppavirran_tuomiokuntaan,
  Statutes.paatos_ilomantsin_tuomiokuntaan,
  Statutes.paatos_joka_sisaltaa_1933_110,
  Statutes.paatos_uuden_palkkaussaannon_1933,
  Statutes.paatos_uuden_palkkaussaannon_1933_323,
  Statutes.paatos_palkkauksen_vahvistamisesta_1933,
  Statutes.paatos_pyhtaan_kunnan,
  Statutes.paatos_palkkauksen_vahvistamisesta_1932,
  Statutes.paatos_ayrapaan_kunnan,
  Statutes.paatos_siiankalastuksesta_petsamon,
  Statutes.paatos_joka_sisaltaa_1931,
  Statutes.paatos_joka_sisaltaa_1931_115,
  Statutes.paatos_joka_sisaltaa_1931_93,
  Statutes.paatos_palkkauksen_vahvistamisesta_1931,
  Statutes.paatos_niiden_valitsijamiesten_1930,
  Statutes.paatos_joka_sisaltaa_1930_382,
  Statutes.paatos_palkkauksen_vahvistamisesta_1930,
  Statutes.paatos_sisaltava_maarayksia,
  Statutes.paatos_dragsfjardin_kunnan,
  Statutes.paatos_vuolijoen_kunnan_1929,
  Statutes.paatos_varkauden_kauppalan_1929,
  Statutes.paatos_palkkauksen_vahvistamisesta_1929,
  Statutes.paatos_pertunmaan_kunnan_1928,
  Statutes.paatos_johanneksen_kunnan,
  Statutes.paatos_nummen_pusulan,
  Statutes.paatos_metsapirtin_kunnan_1928,
  Statutes.paatos_kuusankosken_kuntaan,
  Statutes.paatos_palkkauksen_vahvistamisesta_1928,
  Statutes.paatos_uuden_palkkaussaannon_1928,
  Statutes.paatos_raastuvanoikeuden_maistraatin,
  Statutes.paatos_kuopion_kaupungin,
  Statutes.paatos_tornion_loviisan,
  Statutes.paatos_uuden_palkkaussaannon_1927_317,
  Statutes.paatos_kokkolan_kaupungin,
  Statutes.paatos_poliisiviranomaisten_oikeusti,
  Statutes.paatos_valtiopaivaedustajain_luvun,
  Statutes.paatos_ranuan_pitajan,
  Statutes.paatos_suodenniemen_lavian,
  Statutes.paatos_rajajoen_tuomiokuntaan,
  Statutes.paatos_kauvatsan_pitajan,
  Statutes.paatos_kihlakunnantuomarien_velvolli,
  Statutes.paatos_nivalan_pitajan
]

private def oikeusministerioLuetteloStatutesPart2 : List StatuteId := [
  Statutes.paatos_kuhmalahden_luopioisten,
  Statutes.paatos_nuijamaan_pitajan,
  Statutes.paatos_apulaisoikeuskanslerille_tule,
  Statutes.paatos_niiden_valitsijamiesten_1924,
  Statutes.paatos_epasiveellisia_julkaisuja,
  Statutes.paatos_tuupovaaran_pitajan,
  Statutes.paatos_talojen_siirtamisesta_1923,
  Statutes.paatos_varpaisjarven_muuruveden,
  Statutes.paatos_virtasalmen_pitajan,
  Statutes.paatos_sonkajarven_pitajan,
  Statutes.paatos_kangaslammin_pitajan,
  Statutes.paatos_kuoreveden_pitajan,
  Statutes.paatos_vuonna_kaytettavista,
  Statutes.paatos_valitusajan_pidentamisesta,
  Statutes.paatos_siita_kaavasta,
  Statutes.paatos_jolla_laakareille,
  Statutes.paatos_uuden_palkkaussaannon_1921,
  Statutes.paatos_vapaakirjeoikeudesta_vankilan,
  Statutes.paatos_joka_koskee_1920_146,
  Statutes.paatos_valtiorikosoikeuksien_lakkaut,
  Statutes.paatos_niiden_henkiloluettelojen,
  Statutes.paatos_ajasta_jolloin_1919,
  Statutes.paatos_uuden_palkkaussaannon_1919_147_007,
  Statutes.paatos_uuden_palkkaussaannon_1919_151_016,
  Statutes.paatos_valtiorikosoikeuden_tuomitsem,
  Statutes.paatos_ahvenanmaan_tuomiokunnan_1919,
  Statutes.paatos_iisalmen_kaupungin,
  Statutes.paatos_joka_sisaltaa_1918,
  Statutes.paatos_rikosrekisteriotteen_antamise,
  Statutes.paatos_korvauksen_suorittamisesta_1918,
  Statutes.paatos_siita_ajasta_1918,
  Statutes.paatos_siita_missa,
  Statutes.paatos_rauman_kaupungin,
  Statutes.paatos_kansalaisluottamusta_menettan,
  Statutes.paatos_uudenkaupungin_maistraatin,
  Statutes.paatos_valtiorikosoikeuksien_tuomits,
  Statutes.paatos_vapaakirjeoikeudesta_valtiori,
  Statutes.paatos_erinaisten_kunnallisten,
  Statutes.senaatin_paatos_niiden,
  Statutes.senaatin_paatos_niiden_1917,
  Statutes.senaatin_paatos_vapaakirjeoikeudesta,
  Statutes.keisarillisen_senaatin_paatos_1917_16_001,
  Statutes.manifesti_eduskunnan_hajoittamisesta,
  Statutes.paatos_oikeuslaakeopillisen_ruumiint,
  Statutes.paatos_siita_ettei_1916,
  Statutes.paatos_jolla_annetaan,
  Statutes.paatos_valtiopaivaedustajain_luvun_1916,
  Statutes.paatos_jolla_kielletaan_1915_65_002,
  Statutes.paatos_niiden_varojen,
  Statutes.paatos_joka_koskee_1915_69_007,
  Statutes.paatos_turun_kaupungin_1915,
  Statutes.paatos_turun_kaupungin_1915_38_001,
  Statutes.paatos_uudenkaupungin_raastuvanoikeu_1914,
  Statutes.paatos_kuhmalahden_pitajassa,
  Statutes.paatos_vapaakirjeoikeudesta_vankilai,
  Statutes.paatos_joka_koskee_1914_34_003,
  Statutes.paatos_uudesta_palkkaussaannosta_1914,
  Statutes.paatos_siita_etta_1913,
  Statutes.paatos_mikkelin_kaupungin_1912,
  Statutes.paatos_nikolainkaupungin_raastuvanoi,
  Statutes.paatos_joka_koskee_1912,
  Statutes.paatos_kaksien_varsinaisten,
  Statutes.paatos_kajaanin_kaupungin_1912,
  Statutes.paatos_uudesta_palkkaussaannosta_1912,
  Statutes.paatos_lahden_kaupungin_1912,
  Statutes.paatos_vuokrasuhteista_johtuvien,
  Statutes.paatos_joka_koskee_1910,
  Statutes.paatos_uudesta_palkkasaannosta,
  Statutes.paatos_keisarilliseen_senaattiin_1909,
  Statutes.paatos_vangittujen_henkiloiden_1909,
  Statutes.paatos_virtelan_vankiaseman,
  Statutes.m_veksalan_kylassa,
  Statutes.m_maarays_jomalan,
  Statutes.paatos_hangon_kaupungin,
  Statutes.paatos_uutta_palkkasaantoa,
  Statutes.paatos_hangon_kaupungin_1908,
  Statutes.paatos_hangon_kaupungin_1908_13_002,
  Statutes.paatos_erityisten_oulun,
  Statutes.paatos_uuden_palkkaussaannon_1907,
  Statutes.paatos_helsingin_kaupungin_1907
]

private def oikeusministerioLuetteloStatutesPart3 : List StatuteId := [
  Statutes.m_oulunsuun_kylassa,
  Statutes.paatos_lahden_kaupungin_1907,
  Statutes.paatos_jyvaskylan_tuomiokunnan,
  Statutes.paatos_raastuvanoikeuden_maistraatin_1907,
  Statutes.m_wiipurin_hovioikeudessa,
  Statutes.paatos_mikkelin_tuomiokunnan,
  Statutes.paatos_helsingin_kaupungin_1906,
  Statutes.paatos_viipurin_kaupungin_1906,
  Statutes.paatos_muutoksia_osiin,
  Statutes.paatos_erityisten_tampereen,
  Statutes.paatos_hameenlinnan_kaupungin_1906,
  Statutes.paatos_valtiopaivaedustajain_luvun_1906,
  Statutes.paatos_pietarsaaren_ulosottoviranoma,
  Statutes.paatos_tampereen_kaupungin_1904,
  Statutes.paatos_keisarillisen_majesteetin_1904,
  Statutes.paatos_kaikkien_lapinmaan,
  Statutes.paatos_ulosottoviranomaisten_jarjest,
  Statutes.paatos_porvoon_tuomiokunnan,
  Statutes.paatos_maskun_tuomiokunnan,
  Statutes.paatos_viipurin_kaupungin_1903,
  Statutes.paatos_lopullista_tilintekoa,
  Statutes.paatos_keisarilliseen_senaattiin_1900,
  Statutes.paatos_keisarillisen_majesteetin_1900
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (183 statutes). -/
def oikeusministerioLuetteloStatutes : List StatuteId :=
  oikeusministerioLuetteloStatutesPart1 ++ oikeusministerioLuetteloStatutesPart2 ++ oikeusministerioLuetteloStatutesPart3

private theorem oikeusministerioLuetteloStatutes_length : oikeusministerioLuetteloStatutes.length = 183 := by
  simp only [oikeusministerioLuetteloStatutes, List.length_append]
  rfl

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` anchors for flagship Ministry of Justice decisions:
    - Lahti Town Court & Magistrate Composition Decision (572/1944): Finlex anchor 1.1.1944
    - Rovaniemi Judicial District Formation Decision (56/1943): Finlex anchor 1.1.1943
    - Prisoner Pardon Decision (124/1943): Finlex anchor 1.1.1943 -/
inductive JusticeLuetteloInstrument where
  | lahtiTownCourt1944
  | rovaniemiDistrict1943
  | prisonerPardon1943
  deriving DecidableEq, Repr

def justiceLuetteloStatute : JusticeLuetteloInstrument → StatuteId
  | .lahtiTownCourt1944 => Statutes.paatos_lahden_kaupungin_1944
  | .rovaniemiDistrict1943 => Statutes.paatos_rovaniemen_kihlakunnan
  | .prisonerPardon1943 => Statutes.paatos_vankien_armahtamisesta

def justiceLuetteloEntryDate : JusticeLuetteloInstrument → Date
  | .lahtiTownCourt1944 => { year := 1944, month := 1, day := 1 }
  | .rovaniemiDistrict1943 => { year := 1943, month := 1, day := 1 }
  | .prisonerPardon1943 => { year := 1943, month := 1, day := 1 }

def isJusticeLuetteloInForceOn (inst : JusticeLuetteloInstrument) (d : Date) : Bool :=
  decide (justiceLuetteloEntryDate inst ≤ d)

theorem oikeusministerio_luettelo_rules_and_registry :
    oikeusministerioLuetteloStatutes.length = 183 ∧
    (justiceLuetteloStatute .lahtiTownCourt1944).sdkNumber = "572" ∧
    isJusticeLuetteloInForceOn .rovaniemiDistrict1943 { year := 1943, month := 1, day := 1 } = true ∧
    isJusticeLuetteloInForceOn .lahtiTownCourt1944 { year := 1943, month := 12, day := 31 } = false := by
  exact ⟨oikeusministerioLuetteloStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Ledger.OikeusministerioLuettelo
