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
# Ministry for Foreign Affairs Ledger Expansion (86 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 86 live consolidated statutes):
- Päätös niistä kursseista, joita on noudatettava ulkomaan rahan määräisiä arvoja muutettaessa Suomen rahaksi vuonna 1943 tapahtuvaa tulo- ja omaisuusverotusta varten (11/1943): `/akn/fi/act/statute-consolidated/1943/11/fin@`
- Päätös ulkomailta tuotujen kuorittujen halkaistujen herneiden ylimmistä myyntihinnoista (993/1943): `/akn/fi/act/statute-consolidated/1943/993/fin@`
- Päätös vastavuoroisuuden soveltamisesta Suomen ja eräiden kansainväliseen teollisoikeuden suojelemisliittoon kuuluvien maiden välisiin suhteisiin 13 päivänä marraskuuta 1942 annetun asetuksen soveltamisesta. (957/1942): `/akn/fi/act/statute-consolidated/1942/957/fin@`
- Päätös niistä kursseista, joita on noudatettava ulkomaan rahan määräisiä arvoja muutettaessa Suomen rahaksi vuonna 1942 tapahtuvaa tulo- ja omaisuusverotusta varten (5/1942): `/akn/fi/act/statute-consolidated/1942/5/fin@`
- Päätös niistä kursseista, joita on noudatettava ulkomaan rahan määräisiä arvoja muutettaessa Suomen rahaksi vuonna 1941 tapahtuvaa tulo- ja omaisuusverotusta varten (2/1941): `/akn/fi/act/statute-consolidated/1941/2/fin@`
- Päätös eräistä ulkomaisten margariinivalmisteiden maahan tuontia ja kauppaa helpottavista toimenpiteistä (21/1941): `/akn/fi/act/statute-consolidated/1941/21/fin@`
- Päätös ulkomailta tuotujen hedelmien ylimääräisestä jakelusta (360/1941): `/akn/fi/act/statute-consolidated/1941/360/fin@`
- Päätös omaisuudenluovutusverotuksessa käytettävistä ulkomaan rahan kursseista sekä kotimaisten obligatioiden ja osakkeiden arvoista (509/1940): `/akn/fi/act/statute-consolidated/1940/509/fin@19400688`
-/

namespace FinnishLaw.Ledger.UlkoministerioLuettelo

open FinnishLaw.Core

private def ulkoministerioLuetteloStatutesPart1 : List StatuteId := [
  Statutes.paatos_niista_kursseista_1943,
  Statutes.paatos_ulkomailta_tuotujen,
  Statutes.paatos_vastavuoroisuuden_kansainvali,
  Statutes.paatos_niista_kursseista_1942,
  Statutes.paatos_niista_kursseista_1941,
  Statutes.paatos_ulkomaisten_margariinivalmist,
  Statutes.paatos_ulkomailta_tuotujen_1941,
  Statutes.paatos_omaisuudenluovutusverotuksess,
  Statutes.paatos_niista_kursseista_1940,
  Statutes.paatos_ulkomailta_tuotujen_1940,
  Statutes.paatos_ulkomaista_alkuperaa,
  Statutes.paatos_niista_kursseista_1939,
  Statutes.paatos_joka_sisaltaa_1939_269,
  Statutes.paatos_ulkomaanrahan_maaraisten,
  Statutes.paatos_ulkomaiseen_edustukseen,
  Statutes.paatos_niista_kursseista_1938,
  Statutes.paatos_niista_kursseista_1937,
  Statutes.paatos_ulkomaisessa_edustuksessa,
  Statutes.paatos_niista_kursseista_1936,
  Statutes.paatos_niista_kursseista_1935,
  Statutes.paatos_ulkomaisten_margariinivalmist_1935,
  Statutes.paatos_ulkomaisten_kananmunain,
  Statutes.paatos_moottoriajoneuvojen_kansainva,
  Statutes.m_niista_kursseista,
  Statutes.m_niista_kursseista_1933,
  Statutes.paatos_leimaverolain_ulkoasiainhalli,
  Statutes.maarays_niista_kursseista,
  Statutes.maarays_niista_kursseista_1931,
  Statutes.paatos_suurbritannian_irlannin_1931,
  Statutes.paatos_kansainvalisilla_vesilla,
  Statutes.maarays_niista_kursseista_1930,
  Statutes.maarays_niista_kursseista_1929,
  Statutes.paatos_niista_viranomaisista,
  Statutes.m_niista_kursseista_1928,
  Statutes.maarays_niista_kursseista_1927,
  Statutes.paatos_erinaisten_ulkomaiseen,
  Statutes.paatos_vapaakirjeoikeudesta_haaparan,
  Statutes.m_niista_kursseista_1926,
  Statutes.paatos_kantakirjakonsulentinviran_ha,
  Statutes.maarays_niista_kursseista_1925,
  Statutes.maarays_niista_kursseista_1924,
  Statutes.maarays_niista_kursseista_1923,
  Statutes.m_niista_kursseista_1922,
  Statutes.maarays_niista_kursseista_1921,
  Statutes.paatos_sisaltava_ulkomaille,
  Statutes.paatos_vapaakirjeoikeudesta_verotusk,
  Statutes.paatos_sisaltava_aktiebanken,
  Statutes.paatos_ulkoasiainministeriolle_ulkom,
  Statutes.paatos_vapaakirjeoikeudesta_hinnonma,
  Statutes.paatos_senaatin_elokuun,
  Statutes.paatos_ulkovaltojen_lahetystojen,
  Statutes.paatos_joka_sisaltaa_1918_71_010,
  Statutes.paatos_postimerkkien_kayttamisesta,
  Statutes.senaatin_paatos_ulkomaille,
  Statutes.senaatin_paatos_jolla_1917_36_001,
  Statutes.senaatin_paatos_jolla_1917_90_014,
  Statutes.senaatin_paatos_suomesta_1917,
  Statutes.paatos_suomenmaan_kenraalikuvernoori,
  Statutes.paatos_jolla_vahvistetaan_1915_40_001,
  Statutes.paatos_jolla_valiaikaisesti,
  Statutes.paatos_jolla_kielletaan_1915,
  Statutes.paatos_maaraajasta_jonka_1915,
  Statutes.paatos_valiaikaista_kieltoa,
  Statutes.paatos_jolla_annetaan_1915_9_002,
  Statutes.paatos_liimatun_puuviilun,
  Statutes.paatos_voin_myyntia,
  Statutes.paatos_jolla_kielletaan_1914_51_001,
  Statutes.paatos_voin_myyntia_1914,
  Statutes.paatos_jolla_laakintohallitukseen,
  Statutes.paatos_juustonvalmistuskonsulentille,
  Statutes.paatos_kirkollis_siviiliviranomaiste,
  Statutes.paatos_postirahanvapaudesta_maanvilj,
  Statutes.paatos_sita_missa,
  Statutes.paatos_eraan_keisarilliseen,
  Statutes.paatos_konsulentin_apulaiskonsulenti,
  Statutes.paatos_siita_mita_1909_34_004,
  Statutes.paatos_sisaltava_maarayksia_1908,
  Statutes.paatos_eraan_keisarilliseen_1907,
  Statutes.paatos_maatalouskonekonsulentille_my,
  Statutes.paatos_ulkomailla_kuolleiden
]

private def ulkoministerioLuetteloStatutesPart2 : List StatuteId := [
  Statutes.paatos_johtosaantoa_maatalouskonekon,
  Statutes.paatos_pankin_ulkomaan,
  Statutes.paatos_pankin_ulkomaisen,
  Statutes.paatos_konsulentin_viran,
  Statutes.m_valtiontakauksen_myontamista,
  Statutes.paatos_meijerikonsulenttien_virkapii
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (86 statutes). -/
def ulkoministerioLuetteloStatutes : List StatuteId :=
  ulkoministerioLuetteloStatutesPart1 ++ ulkoministerioLuetteloStatutesPart2

private theorem ulkoministerioLuetteloStatutes_length : ulkoministerioLuetteloStatutes.length = 86 := by
  simp only [ulkoministerioLuetteloStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship UM decisions:
    - 1917 Senate Export-Restricted Goods Transport Decision (87-004/1917): 26.10.1917
    - International Industrial Property Union Reciprocity Decision (957/1942): Finlex anchor 1.1.1942
    - 1943 Foreign Currency Conversion Rates Decision (11/1943): Finlex anchor 1.1.1943 -/
inductive UMLuetteloInstrument where
  | senateExportControl1917
  | industrialPropertyUnion1942
  | foreignCurrencyRates1943
  deriving DecidableEq, Repr

def umLuetteloStatute : UMLuetteloInstrument → StatuteId
  | .senateExportControl1917 => Statutes.senaatin_paatos_ulkomaille
  | .industrialPropertyUnion1942 => Statutes.paatos_vastavuoroisuuden_kansainvali
  | .foreignCurrencyRates1943 => Statutes.paatos_niista_kursseista_1943

def umLuetteloEntryDate : UMLuetteloInstrument → Date
  | .senateExportControl1917 => { year := 1917, month := 10, day := 26 }
  | .industrialPropertyUnion1942 => { year := 1942, month := 1, day := 1 }
  | .foreignCurrencyRates1943 => { year := 1943, month := 1, day := 1 }

def isUMLuetteloInForceOn (inst : UMLuetteloInstrument) (d : Date) : Bool :=
  decide (umLuetteloEntryDate inst ≤ d)

theorem um_luettelo_rules_and_registry :
    ulkoministerioLuetteloStatutes.length = 86 ∧
    (umLuetteloStatute .senateExportControl1917).sdkNumber = "87-004" ∧
    isUMLuetteloInForceOn .senateExportControl1917 { year := 1917, month := 10, day := 26 } = true ∧
    isUMLuetteloInForceOn .senateExportControl1917 { year := 1917, month := 10, day := 25 } = false := by
  exact ⟨ulkoministerioLuetteloStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Ledger.UlkoministerioLuettelo
