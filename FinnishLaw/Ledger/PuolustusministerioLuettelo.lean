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
# Ministry of Defence Ledger Expansion (125 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 125 live consolidated statutes):
- Päätös puolustusvoimain tarpeisiin otettujen hevosten arviohintojen korottamisesta. (282/1944): `/akn/fi/act/statute-consolidated/1944/282/fin@`
- Päätös sotapalveluksesta kotiutetuille asevelvollisille maksettavasta erorahasta (748/1944): `/akn/fi/act/statute-consolidated/1944/748/fin@`
- Päätös puolustusvoimain käyttöön otettujen moottoriajoneuvojen arvioimisperusteista ja moottoriajoneuvoista suoritettavista korvauksista (935/1943): `/akn/fi/act/statute-consolidated/1943/935/fin@19440749`
- Päätös joka sisältää tarkemmat määräykset niistä vuokramaksuista ja muista korvauksista, jotka suoritetaan puolustusvoimain tarpeisiin otetuista hevosista ja ajoneuvoista (657/1943): `/akn/fi/act/statute-consolidated/1943/657/fin@`
- Päätös niistä kursseista, joita on noudatettava käytettäessä eräitä valtion obligaatioita sotalainan suorittamiseen (833/1943): `/akn/fi/act/statute-consolidated/1943/833/fin@`
- Päätös tulon ja omaisuuden perusteella annettavasta sotalainasta annetun lain täytäntöönpanosta ja soveltamisesta (702/1943): `/akn/fi/act/statute-consolidated/1943/702/fin@`
- Päätös korvauksen suorittamisesta eräistä puolustusvoimain toimenpiteistä aiheutuneista vahingoista (714/1943): `/akn/fi/act/statute-consolidated/1943/714/fin@`
- Päätös valtion virkojen ja toimien täyttämisestä sotatilan aikana (898/1943): `/akn/fi/act/statute-consolidated/1943/898/fin@`
-/

namespace FinnishLaw.Ledger.PuolustusministerioLuettelo

open FinnishLaw.Core

private def puolustusministerioLuetteloStatutesPart1 : List StatuteId := [
  Statutes.paatos_puolustusvoimain_tarpeisiin,
  Statutes.paatos_sotapalveluksesta_kotiutetuil,
  Statutes.paatos_puolustusvoimain_kayttoon_1943,
  Statutes.paatos_joka_sisaltaa_1943_657,
  Statutes.paatos_niista_kursseista_1943_833,
  Statutes.paatos_tulon_omaisuuden_1943,
  Statutes.paatos_korvauksen_suorittamisesta_1943,
  Statutes.paatos_virkojen_toimien_1943,
  Statutes.paatos_vuonna_sattuneen_1943,
  Statutes.paatos_maarianhaminan_ylemman,
  Statutes.paatos_toimien_haltijoille,
  Statutes.paatos_viran_toimen_1943_522,
  Statutes.paatos_korvauslautakuntien_asettamis,
  Statutes.paatos_niista_perusteista_1942_93,
  Statutes.paatos_sotapalveluksessa_olevien,
  Statutes.paatos_sotapalveluksessa_olevien_1942,
  Statutes.paatos_sotavahinkolain_ulottuvaisuud,
  Statutes.paatos_sotavahinkolain_ulottuvaisuud_1942,
  Statutes.paatos_niista_perusteista_1942_164,
  Statutes.paatos_sotilashallintoalueen_maaraam,
  Statutes.paatos_asevelvollisuuslain_ssa,
  Statutes.paatos_henkivakuutuksen_sotalisamaks,
  Statutes.paatos_sotatalouden_tarkastuksen_1941,
  Statutes.paatos_erinaisille_sairaaloille_1941,
  Statutes.paatos_viran_toimen_1941,
  Statutes.paatos_paivarahan_suorittamisesta,
  Statutes.paatos_sotatapaturmalain_mukaisten,
  Statutes.paatos_vaestonsuojelun_alistamisesta,
  Statutes.paatos_irtaimiston_sotavahinkoyhdist,
  Statutes.paatos_sotavahinkoyhdistyksen_vakuut,
  Statutes.paatos_sisaasiainministerion_vaeston,
  Statutes.paatos_niiden_vahinkojen,
  Statutes.paatos_ulkomaan_kansalaisen,
  Statutes.paatos_vaestonsuojelun_alistamisesta_1940,
  Statutes.paatos_joka_koskee_1940,
  Statutes.paatos_irtaimiston_sotavahinkoyhdist_1940,
  Statutes.paatos_sotavahingon_korvauksesta,
  Statutes.paatos_irtaimiston_sotavahinkolain,
  Statutes.paatos_sotavahinkoyhdistyksen_saanto,
  Statutes.paatos_asevelvollisten_kuukausipalka,
  Statutes.paatos_niiden_korvausasiain,
  Statutes.paatos_erinaisille_sairaaloille_1939,
  Statutes.paatos_sotatilasta_lain,
  Statutes.paatos_erinaisten_virkojen_1939,
  Statutes.m_sotavoiman_asettamisesta,
  Statutes.paatos_asevelvollisille_suoritettavi,
  Statutes.paatos_erinaisille_sairaaloille_1938,
  Statutes.paatos_erinaisten_rautatiehallitukse,
  Statutes.paatos_erinaisten_virkojen_1938,
  Statutes.paatos_erinaisille_sairaaloille_1937,
  Statutes.paatos_merenkulkuhallituksen_merikar,
  Statutes.paatos_erinaisten_merenkulkuhallinno,
  Statutes.paatos_erinaisille_sairaaloille_1936,
  Statutes.paatos_maarianhaminan_ylemman_1936,
  Statutes.paatos_jonka_mukaan_1935_127,
  Statutes.paatos_erinaisille_sairaaloille_1935,
  Statutes.paatos_erinaisille_sairaaloille_1934,
  Statutes.paatos_erinaisten_merenkulkulaitokse,
  Statutes.paatos_ohjesaannon_vahvistamisesta_1934,
  Statutes.paatos_erinaisille_sairaaloille_1933,
  Statutes.paatos_rajavartiolaitoksen_merivarti,
  Statutes.paatos_joka_sisaltaa_1932,
  Statutes.paatos_erinaisille_sairaaloille_1932,
  Statutes.paatos_erinaisille_sairaaloille_1932_315,
  Statutes.paatos_ohjesaannon_vahvistamisesta_1931,
  Statutes.paatos_korvauksen_suorittamisesta_1931,
  Statutes.paatos_erinaisille_sairaaloille_1931,
  Statutes.paatos_erinaisille_sairaaloille_1931_160,
  Statutes.paatos_ajasta_jolloin_1931_276,
  Statutes.paatos_puolustus_rajavartiolaitoksee,
  Statutes.paatos_nyynaisten_sotilasvirkatalon,
  Statutes.paatos_viran_toimen_1929,
  Statutes.paatos_jonka_mukaan_1927_58,
  Statutes.paatos_kaikkien_kanavalaitokseen,
  Statutes.paatos_uuden_ohjesaannon_1926,
  Statutes.paatos_jamsan_kunnan,
  Statutes.paatos_vapaakirjeoikeudesta_ilmajoen,
  Statutes.paatos_sadan_miljoonan,
  Statutes.paatos_korvauksen_suorittamisesta_1919,
  Statutes.paatos_joka_koskee_1919_15_025
]

private def puolustusministerioLuetteloStatutesPart2 : List StatuteId := [
  Statutes.paatos_sotalaitoksen_hankintasopimuk,
  Statutes.paatos_sotavakeen_kuuluvien,
  Statutes.paatos_postirahanvapaudesta_sotilasm,
  Statutes.paatos_vapaakirjeoikeudesta_sotalait,
  Statutes.paatos_jolla_kumotaan_1918,
  Statutes.paatos_siita_kutka,
  Statutes.paatos_joka_koskee_1918_97_003,
  Statutes.paatos_hevostenomistajain_velvollisu,
  Statutes.paatos_vapaakirjeoikeudesta_sotalait_1918,
  Statutes.paatos_toimenpiteita_vakinaisen,
  Statutes.paatos_erikoisista_toimenpiteista_1918,
  Statutes.paatos_heinien_pakko,
  Statutes.senaatin_paatos_maarayksia,
  Statutes.paatos_raakojen_vuotien,
  Statutes.paatos_jolla_kielletaan_1915_74_002,
  Statutes.paatos_niista_vaatimuksista,
  Statutes.paatos_jolla_kielletaan_1914,
  Statutes.paatos_jolla_kielletaan_1914_7_000,
  Statutes.paatos_aseiden_ampumatarpeiden,
  Statutes.paatos_sotajoukkojen_hallinnosta,
  Statutes.m_lahjapalkkiota_sellaisten,
  Statutes.paatos_paivana_joulukuuta_1906,
  Statutes.paatos_jolla_kumotaan_1906,
  Statutes.paatos_siita_ajasta_1904,
  Statutes.paatos_virallisten_syyttajain,
  Statutes.paatos_siita_missa_1904,
  Statutes.paatos_maaratyksi_ajaksi,
  Statutes.paatos_sisaltava_ohjesaannon_1904,
  Statutes.paatos_evankelis_luterilaiseen,
  Statutes.paatos_siita_etta_1904_27_005,
  Statutes.paatos_maan_siviiliviranomaisten,
  Statutes.paatos_keisarillisen_majesteetin_1903,
  Statutes.m_sisaltava_ohjeita,
  Statutes.paatos_keisarillisen_majesteetin_1903_5_006,
  Statutes.paatos_sisaltava_johtosaannon_1903,
  Statutes.paatos_niiden_ohjeiden,
  Statutes.paatos_sisaltava_johtosaannon_1903_16_055,
  Statutes.paatos_sotakomissariaattiin_kuuluvai,
  Statutes.paatos_maan_maistraattien,
  Statutes.paatos_siita_missa_1903,
  Statutes.paatos_johtosaantoa_asiain,
  Statutes.paatos_maan_siviiliviranomaisten_1903,
  Statutes.m_oppilaitosten_jakamisesta,
  Statutes.paatos_sotakomissariuksenvirkain_lak,
  Statutes.m_maarays_ent
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (125 statutes). -/
def puolustusministerioLuetteloStatutes : List StatuteId :=
  puolustusministerioLuetteloStatutesPart1 ++ puolustusministerioLuetteloStatutesPart2

private theorem puolustusministerioLuetteloStatutes_length : puolustusministerioLuetteloStatutes.length = 125 := by
  simp only [puolustusministerioLuetteloStatutes, List.length_append]
  rfl

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` anchors for flagship PLM decisions:
    - Demobilised Conscripts Severance Pay Decision (748/1944): Finlex anchor 1.1.1944
    - Defence Forces Requisitioned Vehicles Valuation Decision (935/1943): Finlex anchor 1.1.1943
    - Wartime State Posts Filling Decision (898/1943): Finlex anchor 1.1.1943 -/
inductive PLMLuetteloInstrument where
  | demobilisedSeverancePay1944
  | requisitionedVehicles1943
  | wartimeStatePosts1943
  deriving DecidableEq, Repr

def plmLuetteloStatute : PLMLuetteloInstrument → StatuteId
  | .demobilisedSeverancePay1944 => Statutes.paatos_sotapalveluksesta_kotiutetuil
  | .requisitionedVehicles1943 => Statutes.paatos_puolustusvoimain_kayttoon_1943
  | .wartimeStatePosts1943 => Statutes.paatos_virkojen_toimien_1943

def plmLuetteloEntryDate : PLMLuetteloInstrument → Date
  | .demobilisedSeverancePay1944 => { year := 1944, month := 1, day := 1 }
  | .requisitionedVehicles1943 => { year := 1943, month := 1, day := 1 }
  | .wartimeStatePosts1943 => { year := 1943, month := 1, day := 1 }

def isPLMLuetteloInForceOn (inst : PLMLuetteloInstrument) (d : Date) : Bool :=
  decide (plmLuetteloEntryDate inst ≤ d)

theorem plm_luettelo_rules_and_registry :
    puolustusministerioLuetteloStatutes.length = 125 ∧
    (plmLuetteloStatute .demobilisedSeverancePay1944).sdkNumber = "748" ∧
    isPLMLuetteloInForceOn .requisitionedVehicles1943 { year := 1943, month := 1, day := 1 } = true ∧
    isPLMLuetteloInForceOn .demobilisedSeverancePay1944 { year := 1943, month := 12, day := 31 } = false := by
  exact ⟨puolustusministerioLuetteloStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Ledger.PuolustusministerioLuettelo
