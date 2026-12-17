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
# Ministry of Education & Culture Ledger Expansion (177 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 177 live consolidated statutes):
- Päätös maalaiskansakoulunopettajien luontoisetujen korvausperusteista (550/1943): `/akn/fi/act/statute-consolidated/1943/550/fin@19460381`
- Opetusministeriön päätös Suomen Adventtikirkko nimisen uskonnollisen yhdyskunnan merkitsemisestä uskonnollisten yhdyskuntain rekisteriin (523/1943): `/akn/fi/act/statute-consolidated/1943/523/fin@19860658`
- Päätös kalliinpaikanlisän maksamisesta evankelisluterilaisten seurakuntien papistolle ja kanttori-urkureille vuonna 1944 (1091/1943): `/akn/fi/act/statute-consolidated/1943/1091/fin@`
- Päätös kalliinpalkanlisän maksamisesta evankelisluterilaisten seurakuntien papistolle ja kanttori-urkureille vuonna 1943. (147/1943): `/akn/fi/act/statute-consolidated/1943/147/fin@`
- Päätös huoneenvuokrasäännöstelyn ja julkisen asunnonvälityksen toimeenpanemisesta Kirkkonummen kunnassa (738/1943): `/akn/fi/act/statute-consolidated/1943/738/fin@`
- Päätös lomanviettoasuntojen määräämisestä asunnonvälityksen alaisiksi Kirkkonummen kunnassa (831/1943): `/akn/fi/act/statute-consolidated/1943/831/fin@`
- Päätös kalliinpalkanlisän maksamisesta kreikkalaiskatolisten seurakuntien papistolle vuonna 1943. (212/1943): `/akn/fi/act/statute-consolidated/1943/212/fin@`
- Päätös voimistelu- ja urheilujalkineiden valmistuksen ja myynnin rajoittamisesta (604/1943): `/akn/fi/act/statute-consolidated/1943/604/fin@`
-/

namespace FinnishLaw.Ledger.OpetusJaKulttuuriministerioLuettelo

open FinnishLaw.Core

private def opetusJaKulttuuriministerioLuetteloStatutesPart1 : List StatuteId := [
  Statutes.paatos_maalaiskansakoulunopettajien,
  Statutes.opetusministerion_paatos_adventtikir_1943,
  Statutes.paatos_kalliinpaikanlisan_maksamises_1943,
  Statutes.paatos_kalliinpalkanlisan_maksamises,
  Statutes.paatos_huoneenvuokrasaannostelyn_jul_1943_738,
  Statutes.paatos_lomanviettoasuntojen_maaraami_1943_831,
  Statutes.paatos_kalliinpalkanlisan_maksamises_1943,
  Statutes.paatos_voimistelu_urheilujalkineiden,
  Statutes.paatos_tampereen_islamilainen,
  Statutes.paatos_sisaltava_kirjastotoimiston,
  Statutes.paatos_kertakaikkisen_valiaikaisen,
  Statutes.paatos_kertakaikkisen_valiaikaisen_1942,
  Statutes.paatos_valiaikaisista_lisapalkkioist,
  Statutes.paatos_valiaikaisesta_lisapalkkioist,
  Statutes.paatos_viipurissa_olevan,
  Statutes.paatos_kaupungeille_kauppaloille_1941,
  Statutes.paatos_palokuntien_jarjestelyn,
  Statutes.paatos_normaalimetsakoulusta,
  Statutes.paatos_opetusministerion_retkeilylau,
  Statutes.paatos_joka_sisaltaa_1938,
  Statutes.paatos_kaupungeille_kauppaloille_1938,
  Statutes.paatos_jonka_mukaan_1936_233,
  Statutes.paatos_englantilainen_kirkkokunta,
  Statutes.paatos_viipurin_juutalainen,
  Statutes.paatos_kreikkalaiskatolisen_kirkkoku_1935,
  Statutes.paatos_kreikkalaiskatolisen_kirkkoku_1935_414,
  Statutes.paatos_oppikoulujen_opettajiksi,
  Statutes.paatos_kaupungeille_kauppaloille_1934,
  Statutes.paatos_helsingin_ruotsalaisen,
  Statutes.paatos_vapaakirjeoikeuden_myontamise,
  Statutes.paatos_sisaltava_tammisaaren,
  Statutes.paatos_teknillisen_korkeakoulun,
  Statutes.paatos_erinaisten_kansakouluntarkast,
  Statutes.paatos_yleisista_perusteista,
  Statutes.paatos_kaupungeille_kauppaloille_1932,
  Statutes.paatos_sisaltava_kreikkalaiskatolise,
  Statutes.paatos_joka_koskee_1932,
  Statutes.paatos_venalainen_evankeelinen,
  Statutes.paatos_erinaisten_tilojen_1931,
  Statutes.paatos_kreikkalaiskatolisen_kirkkoku_1930,
  Statutes.paatos_maatalousministerion_toimiala,
  Statutes.paatos_vapaakirjeoikeudesta_jarvenpa,
  Statutes.paatos_kreikkalaiskatolisten_seuraku,
  Statutes.paatos_joka_sisaltaa_1929_277,
  Statutes.paatos_joka_sisaltaa_1929_10,
  Statutes.paatos_vapaa_evankelis,
  Statutes.paatos_ahvenanmaan_maakuntahallinnon,
  Statutes.paatos_ajasta_jolloin_1929_364,
  Statutes.paatos_vapaa_katolinen,
  Statutes.paatos_helsingin_toinen,
  Statutes.paatos_katolinen_kirkko,
  Statutes.paatos_vapaakirjeoikeudesta_kannakse,
  Statutes.paatos_joka_sisaltaa_1928_318,
  Statutes.paatos_baptistiyhdyskunta_nimisen,
  Statutes.paatos_vapaa_evankelisluterilainen,
  Statutes.paatos_maakonemestarien_kaytannollis,
  Statutes.paatos_erinaisten_yla,
  Statutes.paatos_savonrannan_kunnan,
  Statutes.paatos_joroisten_kunnan_1927,
  Statutes.paatos_joka_sisaltaa_1927_82,
  Statutes.paatos_joka_koskee_1926,
  Statutes.paatos_jolla_vahvistetaan_1926,
  Statutes.paatos_jonka_mukaan_1926_219,
  Statutes.paatos_jonka_mukaan_1926_288,
  Statutes.paatos_tilan_r,
  Statutes.paatos_kristuksen_pyha,
  Statutes.paatos_ahvenanmaan_maakunnan_1925,
  Statutes.paatos_yleisista_perusteista_1924,
  Statutes.paatos_soanlahden_seurakuntaan,
  Statutes.paatos_rikkihappo_superfosfaattiteht,
  Statutes.paatos_erinaisten_kouluhallituksen,
  Statutes.paatos_vapaakirkko_nimiseen,
  Statutes.paatos_vapaakirkko_nimisen_1923,
  Statutes.paatos_sisaltava_metsakoulujen,
  Statutes.paatos_erinaisten_tilojen_1922,
  Statutes.paatos_joka_sisaltaa_1922_186,
  Statutes.paatos_kansakoulunopettajain_leski_1922,
  Statutes.paatos_postirahanvapaudesta_kirjasto,
  Statutes.paatos_laajennetusta_postirahanvapau_1922,
  Statutes.paatos_evankelis_luterilaisten
]

private def opetusJaKulttuuriministerioLuetteloStatutesPart2 : List StatuteId := [
  Statutes.paatos_uuden_ohjesaannon_1921,
  Statutes.paatos_tammisaaren_koulu,
  Statutes.paatos_postirahanvapaudesta_maatalou,
  Statutes.paatos_kuusankosken_seurakuntaan,
  Statutes.paatos_postirahanvapaudesta_kaupunki_1920,
  Statutes.paatos_vapaakirjeoikeudesta_pikkukou,
  Statutes.paatos_vapaakirjeoikeudesta_kuopion,
  Statutes.paatos_sisaltava_taksan,
  Statutes.paatos_jolla_kumotaan_1919,
  Statutes.paatos_porin_kaupungin_1919,
  Statutes.paatos_postirahanvapaudesta_kreikkal,
  Statutes.paatos_joka_sisaltaa_1919_74_003,
  Statutes.paatos_venajan_kielen,
  Statutes.paatos_vapaakirjeoikeudesta_aleksant,
  Statutes.armollinen_maarays_oikeuden,
  Statutes.senaatin_paatos_yksityiskoulujen,
  Statutes.senaatin_paatos_vapaakirjeoikeudesta_1917_72_002,
  Statutes.paatos_johtosaannon_vahvistamisesta_1916,
  Statutes.paatos_keskikoulun_oppimaaran,
  Statutes.paatos_muutoksen_vahvistamisesta,
  Statutes.paatos_jolla_vahvistetaan_1915_52_009,
  Statutes.paatos_virallisten_julkaisujen,
  Statutes.paatos_postirahanvapaudesta_maan,
  Statutes.paatos_eraan_pakkolunastuksella,
  Statutes.paatos_olevien_venalaisten,
  Statutes.paatos_joka_koskee_1911,
  Statutes.paatos_vapaakirjeoikeuden_myontamise_1911,
  Statutes.paatos_sita_perustetta,
  Statutes.paatos_joka_koskee_1911_20_002,
  Statutes.paatos_sisaltava_ohjesaannon,
  Statutes.paatos_kahden_pakkolunastuksella,
  Statutes.paatos_joka_koskee_1910_84_003,
  Statutes.paatos_joka_koskee_1910_71_002,
  Statutes.paatos_vapaakirjeoikeuden_myontamise_1910,
  Statutes.paatos_postirahanvapaudesta_kurkijoe,
  Statutes.paatos_joka_koskee_1910_20_003,
  Statutes.paatos_uusia_maarayksia,
  Statutes.paatos_lappeenrannan_lappeen,
  Statutes.paatos_haapasaaren_ulkosaaren,
  Statutes.paatos_hameenkyron_kunnassa,
  Statutes.paatos_myonnettya_vapaakirjeoikeutta,
  Statutes.paatos_postirahanvapauden_myontamise_1908,
  Statutes.paatos_koulutoimen_ylihallituksen,
  Statutes.paatos_sisaltava_johtosaannon_1908,
  Statutes.m_maararahoja_kanslistin,
  Statutes.paatos_matkastipendeiksi_farmaseutti,
  Statutes.paatos_keisarillisen_aleksanderin,
  Statutes.paatos_erinaisista_lisayksista,
  Statutes.paatos_lisayksesta_keisarillisen,
  Statutes.m_kasvatusopillisten_matka,
  Statutes.paatos_polyteknillisen_opiston,
  Statutes.paatos_ylimaaraisen_mielentautiopin,
  Statutes.m_venajankielen_oppituntien,
  Statutes.paatos_taytantoonpanotoimenpiteita_v,
  Statutes.paatos_kuudentuhannen_markan,
  Statutes.m_maararahoja_suostuntavaroista,
  Statutes.m_keisarillisen_aleksanderin,
  Statutes.m_merikoulujen_johtajain,
  Statutes.m_palkkionlisayksesta_nikolainkaupun,
  Statutes.m_palkkionlisayksesta_kuopion,
  Statutes.paatos_nikkarilan_rovaniemen,
  Statutes.paatos_helsingin_tyttokoulujen,
  Statutes.paatos_tammisaaren_neliluokkaisen,
  Statutes.m_kustannusten_suorittamista,
  Statutes.paatos_tuomarniemen_metsanvartijakou,
  Statutes.paatos_opetuksen_kreikkalais,
  Statutes.paatos_mikkelin_suomalaisen,
  Statutes.paatos_senaatille_armollisesti,
  Statutes.paatos_senaatille_suodun,
  Statutes.paatos_keisarillisen_majesteetin_1904_2_002,
  Statutes.paatos_molempain_helsingissa,
  Statutes.paatos_nikolainkaupungin_suomalaisen,
  Statutes.paatos_sisaltava_taksan_1904,
  Statutes.paatos_sisaltava_ohjesaannon_1904_19_019,
  Statutes.paatos_armollisen_kaskyn_1904,
  Statutes.paatos_sisaltava_ohjesaannon_1904_58_025,
  Statutes.paatos_toisen_kotimaisen,
  Statutes.paatos_polyteknillisen_opiston_1904,
  Statutes.paatos_keisarillisen_majesteetin_1903_40_005,
  Statutes.paatos_sisaltava_erinaisia_1903
]

private def opetusJaKulttuuriministerioLuetteloStatutesPart3 : List StatuteId := [
  Statutes.paatos_keisarillisen_majesteetin_1903_41_009,
  Statutes.paatos_erinaisista_maarayksista_1903,
  Statutes.paatos_opetuksen_kreikkalais_1903,
  Statutes.paatos_vuosirahansaantoon_otettavia,
  Statutes.paatos_joka_koskee_1903,
  Statutes.paatos_keisarillisen_majesteetin_1903_5_015,
  Statutes.paatos_oulun_suomalaiseen,
  Statutes.paatos_kadettikouluun_vapaaehtoisten,
  Statutes.paatos_tornion_loviisan_1903,
  Statutes.paatos_kadettikoulun_virkamiehiston,
  Statutes.paatos_siita_etta_1902,
  Statutes.paatos_palkansaastoa_avoimesta,
  Statutes.m_maarays_erinaisia,
  Statutes.paatos_keisarilliseen_senaattiin_1901,
  Statutes.paatos_ehdotuksesta_ohjesaannoksi,
  Statutes.hakemuksesta_myonnetty_lupa,
  Statutes.hakemuksesta_myonnetty_lupa_1901
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (177 statutes). -/
def opetusJaKulttuuriministerioLuetteloStatutes : List StatuteId :=
  opetusJaKulttuuriministerioLuetteloStatutesPart1 ++ opetusJaKulttuuriministerioLuetteloStatutesPart2 ++ opetusJaKulttuuriministerioLuetteloStatutesPart3

private theorem opetusJaKulttuuriministerioLuetteloStatutes_length : opetusJaKulttuuriministerioLuetteloStatutes.length = 177 := by
  simp only [opetusJaKulttuuriministerioLuetteloStatutes, List.length_append]
  rfl

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` anchors for flagship OKM decisions:
    - Rural Elementary School Teachers Benefits Decision (550/1943): Finlex anchor 1.1.1943
    - Seventh-day Adventist Church Religious Community Registration (523/1943): Finlex anchor 1.1.1943
    - Parish Clergy & Cantors Cost-of-Living Allowance Decision (1091/1943): Finlex anchor 1.1.1943 -/
inductive OKMLuetteloInstrument where
  | ruralSchoolTeachers1943
  | adventistChurchReg1943
  | parishClergyAllowance1943
  deriving DecidableEq, Repr

def okmLuetteloStatute : OKMLuetteloInstrument → StatuteId
  | .ruralSchoolTeachers1943 => Statutes.paatos_maalaiskansakoulunopettajien
  | .adventistChurchReg1943 => Statutes.opetusministerion_paatos_adventtikir_1943
  | .parishClergyAllowance1943 => Statutes.paatos_kalliinpaikanlisan_maksamises_1943

def okmLuetteloEntryDate : OKMLuetteloInstrument → Date
  | .ruralSchoolTeachers1943 => { year := 1943, month := 1, day := 1 }
  | .adventistChurchReg1943 => { year := 1943, month := 1, day := 1 }
  | .parishClergyAllowance1943 => { year := 1943, month := 1, day := 1 }

def isOKMLuetteloInForceOn (inst : OKMLuetteloInstrument) (d : Date) : Bool :=
  decide (okmLuetteloEntryDate inst ≤ d)

theorem okm_luettelo_rules_and_registry :
    opetusJaKulttuuriministerioLuetteloStatutes.length = 177 ∧
    (okmLuetteloStatute .adventistChurchReg1943).rank = .ministryDecree ∧
    isOKMLuetteloInForceOn .ruralSchoolTeachers1943 { year := 1943, month := 1, day := 1 } = true ∧
    isOKMLuetteloInForceOn .adventistChurchReg1943 { year := 1942, month := 12, day := 31 } = false := by
  exact ⟨opetusJaKulttuuriministerioLuetteloStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Ledger.OpetusJaKulttuuriministerioLuettelo
