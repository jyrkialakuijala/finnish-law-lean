import FinnishLaw.Core.ProvenanceExpandedAU
import FinnishLaw.Core.ProvenanceExpandedAV
import FinnishLaw.Core.ProvenanceExpandedAW
import FinnishLaw.Core.ProvenanceExpandedAX
import FinnishLaw.Core.ProvenanceExpandedAY
import FinnishLaw.Core.ProvenanceExpandedAZ
import FinnishLaw.Core.ProvenanceExpandedBA
import FinnishLaw.Core.ProvenanceExpandedBB
import FinnishLaw.Core.Time

/-!
# Ministry of Education & Culture Chronicle Decisions Expansion (186 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 186 live consolidated statutes):
- Päätös peruskoulun eräiden opettajien opetusvelvollisuudesta sekä erityistehtävien korvausperusteista (168/1972): `/akn/fi/act/statute-consolidated/1972/168/fin@19800576`
- Päätös kansakoulurakennusten ja peruskoulurakennusten piirustusten, työselitysten ja normaalihintojen perusteista (148/1972): `/akn/fi/act/statute-consolidated/1972/148/fin@`
- Päätös niistä perusteista, joiden mukaan kunnan on suoritettava korvausta toisella kunnalle tämän kunnan koulua käyvästä oppilaasta (341/1972): `/akn/fi/act/statute-consolidated/1972/341/fin@`
- Päätös kauppaloille kansakoululaitoksen ylläpitämiseen vuodelta 1971 oppilasmäärän perusteella maksettavasta valtionavustuksesta (270/1972): `/akn/fi/act/statute-consolidated/1972/270/fin@`
- Päätös Tampereen Yliopiston lääketieteellisen tiedekunnan väliaikaisesta hallinnosta ja virkojen ja toimien täyttämisestä (530/1972): `/akn/fi/act/statute-consolidated/1972/530/fin@`
- Päätös maalaiskuntien ja kauppaloiden kansakoulurakennusten kunnossapitoavustuksen perusteiden vahvistamisesta (340/1972): `/akn/fi/act/statute-consolidated/1972/340/fin@`
- Päätös kirjastorakennusten ja -huoneistojen piirustusten, työselitysten ja normaalihintojen perusteista (265/1972): `/akn/fi/act/statute-consolidated/1972/265/fin@`
- Päätös peruskoulun opinto-ohjaajan tutkinnon poikkeuksellisesta suorittamisesta Joensuun korkeakoulussa (198/1972): `/akn/fi/act/statute-consolidated/1972/198/fin@`
-/

namespace FinnishLaw.Chronicle.OpetusJaKulttuuriministerioAikakirja

open FinnishLaw.Core

private def opetusJaKulttuuriministerioAikakirjaStatutesPart1 : List StatuteId := [
  Statutes.paatos_peruskoulun_opettajien,
  Statutes.paatos_kansakoulurakennusten_perusko_1972,
  Statutes.paatos_niista_perusteista_1972_341,
  Statutes.paatos_kauppaloille_kansakoululaitok_1972,
  Statutes.paatos_tampereen_yliopiston,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1972,
  Statutes.paatos_kirjastorakennusten_huoneisto_1972,
  Statutes.paatos_peruskoulun_opinto,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1972,
  Statutes.paatos_kirjastorakennusten_huoneisto_1972_305,
  Statutes.paatos_kuopion_korkeakoulun,
  Statutes.paatos_peruskoulun_johtajan,
  Statutes.paatos_koulurakennuksen_arvon,
  Statutes.paatos_jyvaskylan_yliopiston_1972,
  Statutes.paatos_opintolainojen_enimmaismaarie,
  Statutes.paatos_kansakoulurakennuksen_arvon,
  Statutes.paatos_ammattiopintojen_avustuslain,
  Statutes.paatos_kansakoulurakennusten_perusko_1971,
  Statutes.paatos_niista_perusteista_1971_355,
  Statutes.paatos_kauppaloille_kansakoululaitok_1971,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1971,
  Statutes.paatos_kirjastorakennusten_huoneisto_1971,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1971,
  Statutes.paatos_kirjastorakennusten_huoneisto_1971_384,
  Statutes.ammattikurssikeskusten_korkotukiluot,
  Statutes.paatos_maatalous_kotitalous,
  Statutes.opetusministerion_paatos_yksityisopp,
  Statutes.paatos_joensuun_korkeakoulussa,
  Statutes.paatos_maatalousoppilaitosten_opetta,
  Statutes.paatos_opintolainojen_enimmaismaarie_1970,
  Statutes.paatos_taideteollisen_oppilaitoksen,
  Statutes.paatos_kauppaloille_kansakoululaitok_1970,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1970,
  Statutes.paatos_kirjastorakennusten_huoneisto_1970,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1970,
  Statutes.paatos_kirjastorakennusten_huoneisto_1970_224,
  Statutes.paatos_kansakoulurakennusten_piirust,
  Statutes.paatos_kansakoulurakennusten_piirust_1969,
  Statutes.paatos_yleisten_ammattikoulujen_1969,
  Statutes.paatos_kouluhammaslaakarin_palkkauks,
  Statutes.paatos_kauppaloille_kansakoululaitok_1969,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1969,
  Statutes.paatos_kirjastorakennusten_huoneisto_1969,
  Statutes.paatos_kirjastorakennusten_huoneisto_1969_263,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1969,
  Statutes.paatos_kauppaloille_kansakoululaitok_1968,
  Statutes.paatos_kirjastorakennusten_huoneisto_1968,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1968,
  Statutes.paatos_kansakoulurakennusten_piirust_1968,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1968,
  Statutes.paatos_kirjastorakennusten_huoneisto_1968_233,
  Statutes.kesayliopistojen_valtionavusta,
  Statutes.paatos_kansakoulurakennusten_piirust_1967,
  Statutes.paatos_kauppaloille_kansakoululaitok_1967,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1967,
  Statutes.paatos_kirjastorakennusten_huoneisto_1967,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1967,
  Statutes.paatos_kirjastorakennusten_huoneisto_1967_138,
  Statutes.paatos_sibelius_akatemian_1966,
  Statutes.paatos_kauppaloille_kansakoululaitok_1966,
  Statutes.paatos_maalaiskuntain_kauppaloiden,
  Statutes.paatos_kirjastorakennusten_huoneisto_1966,
  Statutes.paatos_yksityisoppikoulujen_valtiona,
  Statutes.paatos_kansalaiskoulua_korvaavan,
  Statutes.paatos_kansakoulurakennusten_piirust_1966,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1966,
  Statutes.paatos_kirjastorakennusten_huoneisto_1966_214,
  Statutes.paatos_kirjastorakennusten_huoneisto_1965,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1965,
  Statutes.paatos_kansakoulurakennusten_piirust_1965,
  Statutes.paatos_kirjastorakennusten_huoneisto_1965_222,
  Statutes.paatos_merenkulkukoulun_merenkulkuai,
  Statutes.paatos_kauppaloille_kansakoululaitok_1965,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1965,
  Statutes.paatos_osakehuoneistoon_sijoitetun,
  Statutes.paatos_paivana_syyskuuta,
  Statutes.paatos_kirjastorakennusten_huoneisto_1964,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1964,
  Statutes.paatos_kirjastorakennusten_huoneisto_1964_226,
  Statutes.paatos_kansakoulurakennusten_piirust_1964
]

private def opetusJaKulttuuriministerioAikakirjaStatutesPart2 : List StatuteId := [
  Statutes.paatos_kauppaloille_kansakoululaitok_1964,
  Statutes.paatos_myohempien_aikojen_1964,
  Statutes.paatos_ammattikoulujen_opettajaopist,
  Statutes.paatos_kansakoulunopettajain_leski,
  Statutes.paatos_kansakoulurakennusten_huoneis,
  Statutes.paatos_kirjastorakennusten_huoneisto_1963,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1963,
  Statutes.paatos_kirjastorakennusten_huoneisto_1963_252,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1963,
  Statutes.paatos_yksityisoppikoulujen_omien,
  Statutes.paatos_turun_yliopiston,
  Statutes.paatos_kirjastontarkastajien_toimipi,
  Statutes.paatos_kotitalousnormaalikoulusta,
  Statutes.paatos_kauppaloille_kansakoululaitok_1963,
  Statutes.paatos_kirjastorakennusten_huoneisto_1962,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1962,
  Statutes.paatos_kansakoulurakennusten_piirust_1962,
  Statutes.paatos_kauppaloille_kansakoululaitok_1962,
  Statutes.paatos_jalleenrakennettujen_kansakou,
  Statutes.paatos_kansakouluntarkastajien_toimi,
  Statutes.paatos_kansakoulurakennusten_piirust_1961,
  Statutes.paatos_kauppaloille_kansakoululaitok_1961,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1961,
  Statutes.paatos_porkkalan_alueen,
  Statutes.paatos_virkojen_perustamista,
  Statutes.paatos_jyvaskylan_kasvatusopillisen,
  Statutes.paatos_oulun_yliopiston_1960,
  Statutes.paatos_kansakoulurakennusten_piirust_1960,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1960,
  Statutes.paatos_kauppaloille_kansakoululaitok_1960,
  Statutes.paatos_porkkalan_alueen_1960,
  Statutes.paatos_kansakoulurakennusten_piirust_1959,
  Statutes.paatos_niista_perusteista_1959,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1959,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1959_133,
  Statutes.paatos_kauppaloille_kansakoululaitok_1959,
  Statutes.paatos_kaupungeille_kauppaloille,
  Statutes.paatos_valmistavista_ammattikouluist,
  Statutes.paatos_tammisaaren_metsakoulun,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1958,
  Statutes.paatos_kaupungeille_kauppaloille_1958,
  Statutes.paatos_maatalous_kotitalous_1958,
  Statutes.paatos_yliopistoissa_korkeakouluissa,
  Statutes.paatos_kansakoulurakennusten_piirust_1958,
  Statutes.paatos_porkkalan_alueen_1958,
  Statutes.paatos_ortodoksisen_kirkkokunnan,
  Statutes.paatos_joka_sisaltaa_1957,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1957,
  Statutes.paatos_kaupungeille_kauppaloille_1957,
  Statutes.paatos_kansakoululain_voimaansaattam,
  Statutes.paatos_kouluhallituksen_oppikoulujen,
  Statutes.paatos_kaupungeille_kauppaloille_1956,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1955,
  Statutes.paatos_kaupungeille_kauppaloille_1955,
  Statutes.paatos_kirkkonummen_siuntion,
  Statutes.paatos_maalaiskuntien_kauppaloiden_1954,
  Statutes.paatos_kaupungeille_kauppaloille_1954,
  Statutes.paatos_kaupungeille_kauppaloille_1953,
  Statutes.paatos_merenkulkukoulun_merenkulkuai_1953,
  Statutes.paatos_kaupungeille_kauppaloille_1952,
  Statutes.paatos_kreikkalaiskatolisen_kirkkoku,
  Statutes.paatos_kunnallisten_kodinhoitajain,
  Statutes.paatos_keskusammattikoulujen_piireis,
  Statutes.paatos_maalaiskuntien_kansakoulunope,
  Statutes.paatos_kaupungeille_kauppaloille_1951,
  Statutes.paatos_maalaiskuntien_kansakoulunope_1950,
  Statutes.paatos_kaupungeille_kauppaloille_1950,
  Statutes.paatos_kirkollisten_alkukoulujen,
  Statutes.paatos_maalaiskuntien_kansakoulunope_1949,
  Statutes.paatos_toimenpiteista_lakkautettavie,
  Statutes.paatos_kalliinpaikanlisan_maksamises,
  Statutes.paatos_eraitten_seurakuntien,
  Statutes.paatos_maalaiskuntien_kansakoulurake,
  Statutes.paatos_kansakoulunopettajan_oikeudes,
  Statutes.paatos_tullilaitoksen_koulutusohjesa,
  Statutes.paatos_maalaiskuntain_kansakoulunope,
  Statutes.paatos_kaupungeille_kauppaloille_1948,
  Statutes.paatos_vihkimisoikeuden_myontamisest_1948,
  Statutes.paatos_kalliinpaikanlisan_maksamises_1948,
  Statutes.paatos_myohempien_aikojen_1948
]

private def opetusJaKulttuuriministerioAikakirjaStatutesPart3 : List StatuteId := [
  Statutes.paatos_kaupungeille_kauppaloille_1948_723,
  Statutes.paatos_katiloopiston_lastenhoidon,
  Statutes.paatos_turun_juutalainen,
  Statutes.paatos_kalliinajanlisan_suorittamise,
  Statutes.paatos_vihkimisoikeuden_myontamisest_1947,
  Statutes.paatos_kalliinpaikanlisan_maksamises_1947,
  Statutes.paatos_helsingin_baptistiseurakunta,
  Statutes.paatos_helsingin_juutalainen_1946,
  Statutes.paatos_tampereen_juutalainen_1946,
  Statutes.paatos_vihkimisoikeuden_myontamisest_1946,
  Statutes.paatos_kansakouluun_kuuluvan,
  Statutes.paatos_kalliinpaikanlisan_maksamises_1946,
  Statutes.paatos_metallitehtaiden_tililaitokse,
  Statutes.paatos_sisaltava_poliisikoulun,
  Statutes.paatos_toisen_kalliinajanlisan,
  Statutes.paatos_kolmannen_kalliinajanlisan,
  Statutes.paatos_kalliinajanlisan_suorittamise_1945,
  Statutes.paatos_kalliinpaikanlisan_maksamises_1945,
  Statutes.paatos_kalliinpaikanlisan_maksamises_1945_657,
  Statutes.paatos_pikakoulutettavien_asemiesten,
  Statutes.paatos_pikakoulutettavien_asemiesten_1944,
  Statutes.paatos_kaupungeille_kauppaloille_1944,
  Statutes.paatos_vihkimisoikeuden_myontamisest_1944,
  Statutes.paatos_kalliinajanlisan_suorittamise_1944,
  Statutes.paatos_kalliinpaikanlisan_maksamises_1944,
  Statutes.paatos_kurssien_opistojen
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (186 statutes). -/
def opetusJaKulttuuriministerioAikakirjaStatutes : List StatuteId :=
  opetusJaKulttuuriministerioAikakirjaStatutesPart1 ++ opetusJaKulttuuriministerioAikakirjaStatutesPart2 ++ opetusJaKulttuuriministerioAikakirjaStatutesPart3

private theorem opetusJaKulttuuriministerioAikakirjaStatutes_length : opetusJaKulttuuriministerioAikakirjaStatutes.length = 186 := by
  simp only [opetusJaKulttuuriministerioAikakirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` anchors for flagship OKM education decisions:
    - 1972 Comprehensive School (Peruskoulu) Teachers' Teaching-Load Decision (168/1972): 1.1.1972
    - University of Tampere Faculty of Medicine Governance Decision (530/1972): 1.1.1972
    - Public Library Building & Normal-Price Standards Decision (265/1972): 1.1.1972 -/
inductive OKMAikakirjaInstrument where
  | peruskouluTeachers1972
  | tampereMedicineFaculty1972
  | publicLibraryStandards1972
  deriving DecidableEq, Repr

def okmAikakirjaStatute : OKMAikakirjaInstrument → StatuteId
  | .peruskouluTeachers1972 => Statutes.paatos_peruskoulun_opettajien
  | .tampereMedicineFaculty1972 => Statutes.paatos_tampereen_yliopiston
  | .publicLibraryStandards1972 => Statutes.paatos_kirjastorakennusten_huoneisto_1972

def okmAikakirjaEntryDate : OKMAikakirjaInstrument → Date
  | .peruskouluTeachers1972 => { year := 1972, month := 1, day := 1 }
  | .tampereMedicineFaculty1972 => { year := 1972, month := 1, day := 1 }
  | .publicLibraryStandards1972 => { year := 1972, month := 1, day := 1 }

def isOKMAikakirjaInForceOn (inst : OKMAikakirjaInstrument) (d : Date) : Bool :=
  decide (okmAikakirjaEntryDate inst ≤ d)

theorem okm_aikakirja_rules_and_registry :
    opetusJaKulttuuriministerioAikakirjaStatutes.length = 186 ∧
    (okmAikakirjaStatute .peruskouluTeachers1972).sdkNumber = "168" ∧
    isOKMAikakirjaInForceOn .peruskouluTeachers1972 { year := 1972, month := 1, day := 1 } = true ∧
    isOKMAikakirjaInForceOn .tampereMedicineFaculty1972 { year := 1971, month := 12, day := 31 } = false := by
  exact ⟨opetusJaKulttuuriministerioAikakirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Chronicle.OpetusJaKulttuuriministerioAikakirja
