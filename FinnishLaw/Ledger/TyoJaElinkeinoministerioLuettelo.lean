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
# Ministry of Economic Affairs & Employment Ledger Expansion (263 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 263 live consolidated statutes):
- Päätös joka sisältää tarkempia määräyksiä valssilangan sekä siitä valmistettujen naulojen ja muiden tuotteiden säännöstelystä (343/1943): `/akn/fi/act/statute-consolidated/1943/343/fin@19490343`
- Päätös marjojen kaupan ja kuljetuksen säännöstelyn soveltamisalasta (565/1943): `/akn/fi/act/statute-consolidated/1943/565/fin@19450774`
- Päätös joka sisältää tarkempia määräyksiä saippuan säännöstelystä (349/1943): `/akn/fi/act/statute-consolidated/1943/349/fin@19480980`
- Päätös eräiden lehtipuutuotteiden tuotannon ja viennin säännöstelystä sekä luovutusvelvollisuudesta (380/1943): `/akn/fi/act/statute-consolidated/1943/380/fin@`
- Päätös niiden asiakirjojen laadusta, jotka patenttia haettaessa on annettava patenttivirastoon (920/1943): `/akn/fi/act/statute-consolidated/1943/920/fin@19470256`
- Päätös joka sisältää tarkempia määräyksiä keinotekoisten makeuttamisaineiden säännöstelystä (861/1943): `/akn/fi/act/statute-consolidated/1943/861/fin@19460178`
- Päätös joka sisältää tarkempia määräyksiä tupakan säännöstelystä (991/1943): `/akn/fi/act/statute-consolidated/1943/991/fin@19460179`
- Päätös joka sisältää tarkempia määräyksiä rasva-aineiden säännöstelystä (791/1943): `/akn/fi/act/statute-consolidated/1943/791/fin@`
-/

namespace FinnishLaw.Ledger.TyoJaElinkeinoministerioLuettelo

open FinnishLaw.Core

private def tyoJaElinkeinoministerioLuetteloStatutesPart1 : List StatuteId := [
  Statutes.paatos_joka_sisaltaa_1943_343,
  Statutes.paatos_marjojen_kaupan,
  Statutes.paatos_joka_sisaltaa_1943_349,
  Statutes.paatos_lehtipuutuotteiden_tuotannon,
  Statutes.paatos_niiden_asiakirjojen,
  Statutes.paatos_joka_sisaltaa_1943_861,
  Statutes.paatos_joka_sisaltaa_1943_991,
  Statutes.paatos_joka_sisaltaa_1943_791,
  Statutes.paatos_joka_sisaltaa_1943_948,
  Statutes.kauppa_teollisuusministerion_paatos_1943,
  Statutes.paatos_kuusen_kuoren,
  Statutes.paatos_tyonantajan_velvollisuudesta_1943,
  Statutes.paatos_joka_sisaltaa_1943_472,
  Statutes.paatos_joka_sisaltaa_1943_677,
  Statutes.paatos_tyonantajan_velvollisuudesta_1943_255,
  Statutes.paatos_huoneenvuokrasaannostelyn_jul_1943,
  Statutes.paatos_huoneenvuokrasaannostelyn_jul_1943_938,
  Statutes.paatos_hylkeenrasvan_traanin,
  Statutes.paatos_irtolaisen_tyolaitoksen,
  Statutes.paatos_niista_ehdoista_1943,
  Statutes.paatos_matkakustannusten_korvaamises,
  Statutes.paatos_oikeudesta_kuljettaa,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1943,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1943_830,
  Statutes.paatos_joka_sisaltaa_1943_746,
  Statutes.paatos_joka_sisaltaa_1943_542,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1943_873,
  Statutes.paatos_huoneenvuokrasaannostelyn_lak_1943,
  Statutes.paatos_huoneenvuokrasaannostelyn_voi,
  Statutes.paatos_tyontekijain_vuosilomien_1943,
  Statutes.paatos_marjojen_kaupan_1943,
  Statutes.paatos_maahantuodun_sipulin,
  Statutes.paatos_huoneenvuokrasaannostelyn_jul_1943_1030,
  Statutes.paperien_painotuotteiden_standardiko,
  Statutes.paatos_talojen_omistajien,
  Statutes.paatos_joka_sisaltaa_1942,
  Statutes.paatos_tyosta_johon,
  Statutes.paatos_luonnontuotteista_valmistettu,
  Statutes.paatos_oikeudesta_luovuttaa_1942,
  Statutes.paatos_joka_sisaltaa_1942_695,
  Statutes.paatos_joka_sisaltaa_1942_873,
  Statutes.paatos_joka_sisaltaa_1942_557,
  Statutes.paatos_myytavaksi_tarkoitetun_1942,
  Statutes.paatos_viipurin_laaniin,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1942_864,
  Statutes.paatos_niista_ehdoista_1942_371,
  Statutes.paatos_irtolaisen_tyolaitoksen_1942,
  Statutes.paatos_kauppa_teollisuusministerion_1942,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1942_687,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1942_183,
  Statutes.paatos_tyontekijain_vuosilomien_1942,
  Statutes.paatos_maahan_tuodun_1942,
  Statutes.paatos_makeisten_saannostelysta,
  Statutes.paatos_teknilliselle_tutkimuslaitoks,
  Statutes.paatos_teollisuuslaitosten_hallussa,
  Statutes.paatos_joka_sisaltaa_1942_39,
  Statutes.paatos_ahvenanmaan_tyovoimapiirin,
  Statutes.mallasjuomien_kulutuksen_saannostely,
  Statutes.lihan_saannostelysta,
  Statutes.paatos_joka_sisaltaa_1941,
  Statutes.paatos_joka_sisaltaa_1941_214,
  Statutes.paatos_joka_sisaltaa_1941_853,
  Statutes.paatos_joka_sisaltaa_1941_146,
  Statutes.paatos_joka_sisaltaa_1941_250,
  Statutes.paatos_joka_sisaltaa_1941_728,
  Statutes.paatos_marmelaadin_hillon,
  Statutes.kauppa_teollisuusministerion_paatos_1941,
  Statutes.paatos_joka_sisaltaa_1941_822,
  Statutes.paatos_niista_kunnista_1941,
  Statutes.paatos_joka_sisaltaa_1941_584,
  Statutes.paatos_vientiluotosta_lain,
  Statutes.paatos_hylkeenrasvan_traanin_1941,
  Statutes.paatos_joka_sisaltaa_1941_406,
  Statutes.paatos_kotimaan_kulutukseen,
  Statutes.paatos_joka_sisaltaa_1941_794,
  Statutes.paatos_mammin_valmistuksen,
  Statutes.paatos_itsesitovassa_elonleikkuukone,
  Statutes.paatos_helpotuksen_myontamisesta,
  Statutes.paatos_erinaisten_hintojen,
  Statutes.paatos_tyon_keskeytymisen
]

private def tyoJaElinkeinoministerioLuetteloStatutesPart2 : List StatuteId := [
  Statutes.paatos_niista_kunnista_1941_591,
  Statutes.paatos_niista_kunnista_1941_548,
  Statutes.paatos_niista_kunnista_1941_318,
  Statutes.paatos_niista_kunnista_1941_352,
  Statutes.paatos_lampaan_vasikan,
  Statutes.paatos_niista_kunnista_1941_447,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1941,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1941_941,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1941_351,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1941_353,
  Statutes.paatos_vangittujen_henkiloiden,
  Statutes.paatos_rukiin_vehnan_1941,
  Statutes.paatos_rukiin_vehnan_1941_154,
  Statutes.paatos_rukiin_vehnan_1941_242,
  Statutes.paatos_rukiin_vehnan_1941_312,
  Statutes.paatos_rukiin_vehnan_1941_93,
  Statutes.paatos_rukiin_vehnan_1941_4,
  Statutes.paatos_polttopuun_hintatakuusta,
  Statutes.paatos_siirtovaen_tyohon,
  Statutes.paatos_maidon_kulutuksen,
  Statutes.paatos_maissin_maissituotteiden,
  Statutes.paatos_villan_villa,
  Statutes.paatos_joka_sisaltaa_1940_822,
  Statutes.paatos_joka_sisaltaa_1940_474,
  Statutes.paatos_teollisuusajan_tyooloja,
  Statutes.paatos_kutomateollisuustuotteiden_va,
  Statutes.paatos_kutomoteollisuustuotteiden_va,
  Statutes.paatos_ruokaherneiden_kaupan,
  Statutes.paatos_lihan_hinnoitteluperusteista,
  Statutes.paatos_heinan_kaupan,
  Statutes.paatos_rukiin_vehnan_1940_118,
  Statutes.paatos_rukiin_vehnan_1940_277,
  Statutes.paatos_rukiin_vehnan_1940_345,
  Statutes.paatos_rukiin_vehnan_1940_452,
  Statutes.paatos_rukiin_vehnan_1940_585,
  Statutes.paatos_rukiin_vehnan_1940_181,
  Statutes.paatos_rukiin_vehnan_1940_524,
  Statutes.paatos_rukiin_vehnan_1940_408,
  Statutes.paatos_rukiin_vehnan_1940_666,
  Statutes.paatos_rukiin_vehnan_1940_70,
  Statutes.paatos_rukiin_vehnan_1940_44,
  Statutes.paatos_polttopuun_hintatakuusta_1940,
  Statutes.paatos_polttopuun_hintatakuusta_1940_568,
  Statutes.paatos_joka_sisaltaa_1939,
  Statutes.paatos_ylityosta_sunnuntaityosta,
  Statutes.paatos_saannostelyn_alaisten,
  Statutes.paatos_nestemaisten_polttoaineiden_1939,
  Statutes.paatos_liverpoolin_keskimaaraisen,
  Statutes.paatos_liverpoolin_keskimaaraisen_1939,
  Statutes.paatos_liverpoolin_keskimaaraisen_1939_131,
  Statutes.paatos_liverpoolin_keskimaaraisen_1939_239,
  Statutes.paatos_liverpoolin_keskimaaraisen_1939_228,
  Statutes.paatos_irtolaisten_tyolaitoksen,
  Statutes.paatos_liverpoolin_keskimaaraisen_1939_57,
  Statutes.paatos_liverpoolin_keskimaaraisen_1939_37,
  Statutes.paatos_liverpoolin_keskimaaraisen_1939_91,
  Statutes.paatos_polttoaineiden_kayton,
  Statutes.paatos_ruokaherneiden_kaupan_1939,
  Statutes.paatos_joka_koskee_1939,
  Statutes.paatos_tyosta_johon_1939,
  Statutes.paatos_rukiin_vehnan_1939,
  Statutes.paatos_rukiin_vehnan_1939_372,
  Statutes.paatos_tyontekijain_vuosilomaluettel,
  Statutes.paatos_keskimaaraisen_vehnanoteerauk,
  Statutes.paatos_perunasyovalle_alttiiden,
  Statutes.paatos_liverpoolin_keskimaaraisen_1938,
  Statutes.paatos_liverpoolin_keskimaaraisen_1938_335,
  Statutes.paatos_liverpoolin_keskimaaraisen_1938_364,
  Statutes.paatos_sahkolaitoksien_sahkoteholla,
  Statutes.paatos_pienviljelijain_lannanhoito,
  Statutes.paatos_rukiin_tuontihintojen,
  Statutes.paatos_rukiin_tuontihinnan,
  Statutes.paatos_rukiin_tuontihinnan_1938,
  Statutes.paatos_rukiin_tuontihinnan_1938_213,
  Statutes.paatos_rukiin_tuontihinnan_1938_310,
  Statutes.paatos_rukiin_tuontihinnan_1938_275,
  Statutes.paatos_rukiin_tuontihinnan_1938_134,
  Statutes.paatos_rukiin_tuontihinnan_1938_286,
  Statutes.paatos_rukiin_tuontihinnan_1938_69,
  Statutes.paatos_irtolaisten_tyolaitoksen_1937
]

private def tyoJaElinkeinoministerioLuetteloStatutesPart3 : List StatuteId := [
  Statutes.paatos_sahkovoimalla_toimivien,
  Statutes.paatos_rukiin_tuontihinnan_1937,
  Statutes.paatos_rukiintuontihinnan_vahvistami,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1937,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1937_144,
  Statutes.paatos_irtolaisen_pitamisesta,
  Statutes.paatos_niista_perusteista_1936_7,
  Statutes.paatos_sellaisten_vientikelpoisten,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1936,
  Statutes.paatos_sellaisten_vientikelpoisten_1935,
  Statutes.paatos_sellaisten_vientikelpoisten_1935_266,
  Statutes.paatos_sellaisen_voin,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1935,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1935_140,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1935_286,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1934,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1934_493,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1934_131,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1934_352,
  Statutes.paatos_hintatason_maaraamisen,
  Statutes.paatos_sahkovoimalla_toimivien_1933,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1933,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1933_259,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1933_352,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1933_211,
  Statutes.paatos_ulkovaltojen_edustajain,
  Statutes.paatos_teollisuuslaitoksista_pidetta,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1932,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1932_391,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1932_216,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1932_96,
  Statutes.paatos_lisaysta_kauppa,
  Statutes.paatos_lisaysta_kauppa_1931,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1931,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1931_119,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1931_226,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1931_392,
  Statutes.paatos_rukiintuontihinnan_vahvistami_1931_3,
  Statutes.paatos_jolla_maarataan_1930_409,
  Statutes.paatos_jolla_maarataan_1930_410,
  Statutes.paatos_lisays_kauppa,
  Statutes.paatos_sahkolaitosten_tarkastamisest,
  Statutes.paatos_kananmunain_sianlihan,
  Statutes.paatos_sellaisen_voin_1928,
  Statutes.paatos_joka_sisaltaa_1928_80,
  Statutes.paatos_joka_sisaltaa_1927_361,
  Statutes.paatos_pilaantuneiden_myllyteollisuu,
  Statutes.paatos_jonka_mukaan_1925_314,
  Statutes.paatos_jolla_kielletaan_1924_80,
  Statutes.paatos_venajalle_tapahtuvaa,
  Statutes.paatos_paivana_toukokuuta_1921,
  Statutes.paatos_kauppa_teollisuusministerion_1921,
  Statutes.paatos_sisaltava_tavarain,
  Statutes.paatos_kaupan_teollisuudenharjoittaj,
  Statutes.paatos_korotetuista_maksuista,
  Statutes.paatos_joka_koskee_1919,
  Statutes.paatos_siita_taksasta,
  Statutes.paatos_kauppa_teollisuuskomissionin,
  Statutes.paatos_jolla_kumotaan_1919_6_017,
  Statutes.paatos_jolla_kahdeksan,
  Statutes.valtionhoitajan_maarays_obligatsioni,
  Statutes.paatos_erinaisten_toimivaltuuksien,
  Statutes.paatos_huoneenvuokrasaannostelyn_ulo,
  Statutes.paatos_joka_sisaltaa_1919_6_013,
  Statutes.paatos_tavaroiden_tuonti,
  Statutes.paatos_jolla_kumotaan_1918_43_008,
  Statutes.paatos_kauppa_teollisuuskomisionin,
  Statutes.paatos_jolla_yrityksille,
  Statutes.paatos_toimenpiteista_sokeriteollisu,
  Statutes.paatos_kahvin_kauppavarastojen,
  Statutes.paatos_sisaltava_viipurin_1918,
  Statutes.paatos_kauppa_teollisuuskomissionin_1918,
  Statutes.paatos_jolla_hevosten,
  Statutes.senaatin_paatos_sisaltava_1917,
  Statutes.senaatin_paatos_sisaltava_1917_110_021,
  Statutes.keisarillisen_senaatin_paatos_1917,
  Statutes.senaatin_paatos_sisaltava_1917_116_004,
  Statutes.keisarillisen_senaatin_paatos_1917_3_002,
  Statutes.senaatin_paatos_joka_1917_46_005,
  Statutes.keisarillisen_senaatin_paatos_1917_5_005
]

private def tyoJaElinkeinoministerioLuetteloStatutesPart4 : List StatuteId := [
  Statutes.keisarillisen_senaatin_paatos_1917_5_001,
  Statutes.paatos_jolla_kumotaan_1916,
  Statutes.paatos_joka_koskee_1916_31_000,
  Statutes.paatos_jolla_rajoitetaan,
  Statutes.paatos_jalkineteollisuuden_keskuskom,
  Statutes.paatos_jalkineteollisuus_keskuskomit,
  Statutes.paatos_nahkateollisuus_keskuskomitea,
  Statutes.paatos_jolla_vahvistetaan_1915,
  Statutes.paatos_jolla_kielletaan_1915_68_000,
  Statutes.paatos_vientivoin_tarkastuksesta,
  Statutes.paatos_jolla_valiaikaisesti_1914,
  Statutes.paatos_vapaakirjeoikeudesta_kotiteol,
  Statutes.paatos_siita_ajasta_1910,
  Statutes.paatos_yhtiosaannot_pohjoismaiden,
  Statutes.paatos_sisaltava_leipurinammatin,
  Statutes.paatos_joka_koskee_1907,
  Statutes.paatos_johtosaantoa_teollisuushallit,
  Statutes.paatos_kauppasuhteista_keisarikunnan,
  Statutes.paatos_kauppaoppilaitoksia_koskevan,
  Statutes.paatos_hevosten_maastavientikieltoa,
  Statutes.paatos_sisaltava_tarkempia_1902,
  Statutes.tyoneuvostosta_tyosuojelun_poikkeusl,
  Statutes.yhteistoiminta_asiamiehesta_lain
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (263 statutes). -/
def tyoJaElinkeinoministerioLuetteloStatutes : List StatuteId :=
  tyoJaElinkeinoministerioLuetteloStatutesPart1 ++ tyoJaElinkeinoministerioLuetteloStatutesPart2 ++ tyoJaElinkeinoministerioLuetteloStatutesPart3 ++ tyoJaElinkeinoministerioLuetteloStatutesPart4

private theorem tyoJaElinkeinoministerioLuetteloStatutes_length : tyoJaElinkeinoministerioLuetteloStatutes.length = 263 := by
  simp only [tyoJaElinkeinoministerioLuetteloStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force dates for flagship TEM acts & decisions:
    - Labour Council Repeal Act (959/2026): 1.1.2027
    - Co-operation Ombudsman Repeal Act (952/2026): 1.1.2027
    - Paper & Printed Matter Standard Sizes Decision (1116/1942): 1.1.1944 -/
inductive TEMLuetteloInstrument where
  | labourCouncilRepeal2026
  | cooperationOmbudsmanRepeal2026
  | paperStandardSizes1942
  deriving DecidableEq, Repr

def temLuetteloStatute : TEMLuetteloInstrument → StatuteId
  | .labourCouncilRepeal2026 => Statutes.tyoneuvostosta_tyosuojelun_poikkeusl
  | .cooperationOmbudsmanRepeal2026 => Statutes.yhteistoiminta_asiamiehesta_lain
  | .paperStandardSizes1942 => Statutes.paperien_painotuotteiden_standardiko

def temLuetteloEntryDate : TEMLuetteloInstrument → Date
  | .labourCouncilRepeal2026 => { year := 2027, month := 1, day := 1 }
  | .cooperationOmbudsmanRepeal2026 => { year := 2027, month := 1, day := 1 }
  | .paperStandardSizes1942 => { year := 1944, month := 1, day := 1 }

def isTEMLuetteloInForceOn (inst : TEMLuetteloInstrument) (d : Date) : Bool :=
  decide (temLuetteloEntryDate inst ≤ d)

theorem tem_luettelo_rules_and_registry :
    tyoJaElinkeinoministerioLuetteloStatutes.length = 263 ∧
    (temLuetteloStatute .labourCouncilRepeal2026).rank = .actOfParliament ∧
    isTEMLuetteloInForceOn .labourCouncilRepeal2026 { year := 2027, month := 1, day := 1 } = true ∧
    isTEMLuetteloInForceOn .labourCouncilRepeal2026 { year := 2026, month := 12, day := 31 } = false := by
  exact ⟨tyoJaElinkeinoministerioLuetteloStatutes_length, rfl, rfl, rfl⟩

/-- Semantic repeal edge for Act 959/2026 repealing the Labour Council Act (*Laki työneuvostosta
    ja eräistä työsuojelun poikkeusluvista*, 400/2004) effective `1.1.2027`. -/
def labourCouncilRepealEdge : RepealEdge := {
  repealingStatute := "959/2026"
  repealedStatute := "400/2004"
  effectiveOn := { year := 2027, month := 1, day := 1 }
}

/-- Baseline lifecycle of the Labour Council Act (400/2004) before applying repeal edges. -/
def labourCouncilAct2004Lifecycle : StatuteLifecycle := {
  enactedOn := { year := 2004, month := 5, day := 19 }
  inForce := { validFrom := { year := 2004, month := 6, day := 1 }, validTo := none }
}

/-- Verified semantic repeal: Act 400/2004 is active on `31.12.2026` and deactivated by
    Act 959/2026's `RepealEdge` starting on `1.1.2027` (and for ALL dates `d ≥ 1.1.2027`). -/
theorem labourCouncilRepeal2026_deactivates_target :
    isStatuteActiveOn "400/2004" labourCouncilAct2004Lifecycle [labourCouncilRepealEdge]
      { year := 2026, month := 12, day := 31 } = true ∧
    isStatuteActiveOn "400/2004" labourCouncilAct2004Lifecycle [labourCouncilRepealEdge]
      { year := 2027, month := 1, day := 1 } = false := by
  decide

theorem labourCouncilRepeal2026_deactivates_all_post_2027 (d : Date)
    (hd : { year := 2027, month := 1, day := 1 : Date } ≤ d) :
    isStatuteActiveOn "400/2004" labourCouncilAct2004Lifecycle [labourCouncilRepealEdge] d = false :=
  repeal_deactivates_target "400/2004" labourCouncilAct2004Lifecycle [labourCouncilRepealEdge]
    labourCouncilRepealEdge d (by simp) rfl hd

end FinnishLaw.Ledger.TyoJaElinkeinoministerioLuettelo
