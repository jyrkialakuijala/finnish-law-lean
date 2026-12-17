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
# Ministry of Social Affairs & Health Chronicle Decisions Expansion (230 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 230 live consolidated statutes):
- Päätös maatalousyrittäjien eläkelain 10 §:n 1 momentissa tarkoitetun perusprosentin ja yrittäjien eläkelain 9 §:n 1 momentissa tarkoitetun maksuprosentin vahvistamisesta (797/1972): `/akn/fi/act/statute-consolidated/1972/797/fin@`
- Päätös kuntien ryhmityksestä kansaneläkelain mukaisen tukiosan maksamista varten (794/1972): `/akn/fi/act/statute-consolidated/1972/794/fin@19730170`
- Päätös työntekijäin eläkeasetuksessa ja lyhytaikaisissa työsuhteissa olevien työntekijäin eläkeasetuksessa tarkoitetun palkkaindeksiluvun vahvistamisesta (748/1972): `/akn/fi/act/statute-consolidated/1972/748/fin@`
- Päätös lyhytaikaisissa työsuhteissa olevien työntekijäin eläkelain 10 §: n 1 momentissa tarkoitetun maksuprosentin vahvistamisesta (464/1972): `/akn/fi/act/statute-consolidated/1972/464/fin@`
- Päätös kunnan osuuden enimmäismäärän vahvistamisesta kansaneläkelain mukaisten tukiosien kustannuksista vuodelta 1972 (68/1972): `/akn/fi/act/statute-consolidated/1972/68/fin@`
- Päätös tapaturmavakuutuslain 58 §:ssä säädetyn maksun suuruudesta vuonna 1972 (747/1972): `/akn/fi/act/statute-consolidated/1972/747/fin@`
- Päätös maatalousyrittäjien eläkelain 10 §:n 1 momentissa tarkoitetun perusprosentin ja yrittäjien eläkelain 9 §:n 1 momentissa tarkoitetun maksuprosentin vahvistamisesta (782/1971): `/akn/fi/act/statute-consolidated/1971/782/fin@`
- Valtioneuvoston päätös lapsilisän määrien korottamisesta (1010/1971): `/akn/fi/act/statute-consolidated/1971/1010/fin@`
-/

namespace FinnishLaw.Chronicle.SosiaaliJaTerveysministerioAikakirja

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioAikakirjaStatutesPart1 : List StatuteId := [
  Statutes.paatos_maatalousyrittajien_elakelain_1972,
  Statutes.paatos_kuntien_ryhmityksesta_1972,
  Statutes.paatos_tyontekijain_elakeasetuksessa_1972,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1972,
  Statutes.paatos_kunnan_osuuden_1972,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1972,
  Statutes.paatos_maatalousyrittajien_elakelain_1971,
  Statutes.lapsilisan_maarien_korottamisesta,
  Statutes.paatos_tyontekijain_elakeasetuksessa_1971,
  Statutes.tapaturmavakuutuslain_ssa_saadetyn_1971,
  Statutes.paatos_kunnan_osuuden_1971,
  Statutes.paatos_piirielainlaakarin_virkojen_1971,
  Statutes.paatos_huoltoloiden_hoitopaivamaksun_1971,
  Statutes.paatos_elainlaakarin_laillistamistut,
  Statutes.paatos_tyoansioiden_huomioon,
  Statutes.sosiaali_terveysministerion_paatos_1970,
  Statutes.paatos_maatalousyrittajien_elakelain_1970,
  Statutes.paatos_kuntien_sosiaalihuollon,
  Statutes.paatos_sakon_menetetyksi,
  Statutes.paatos_kunnan_osuuden_1970,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1970,
  Statutes.paatos_lapsilisan_maksamispaivasta,
  Statutes.paatos_sosiaalialennusvoista,
  Statutes.sosiaali_terveysministerion_paatos_1969,
  Statutes.paatos_maatalousyrittajien_elakelain_1969,
  Statutes.paatos_tyontekijain_elakeasetuksessa_1969,
  Statutes.paatos_maankayttolain_nojalla,
  Statutes.paatos_sairausvakuutuslain_ssa,
  Statutes.paatos_sairaanhoidon_opettajan,
  Statutes.paatos_lapsilisan_maksamispaivista,
  Statutes.paatos_elakelain_ssa,
  Statutes.paatos_tyontekijain_elakelaissa_1969,
  Statutes.paatos_sosiaalialennusvoista_valtion,
  Statutes.paatos_maatalouskemian_laitoksen,
  Statutes.paatos_kunnan_osuuden_1969,
  Statutes.paatos_turo_oy,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1969,
  Statutes.paatos_huoltoloiden_hoitopaivamaksun_1969,
  Statutes.paatos_sosiaalialennusvoista_1969,
  Statutes.paatos_sosiaalialennusvoista_paivana,
  Statutes.paatos_laaketaksan_vahvistamisesta,
  Statutes.sosiaali_terveysministerion_paatos_1968,
  Statutes.paatos_veroayrien_enimmaismaarista,
  Statutes.sosiaali_terveysministerion_paatos_1968_555,
  Statutes.paatos_sukupuolitautilaissa_sukupuol,
  Statutes.paatos_tyontekijain_elakeasetuksessa_1968,
  Statutes.paatos_kunnallisen_aitiys,
  Statutes.paatos_tapaturmavakuutuslaissa_saade,
  Statutes.paatos_vahittaiskaupassa_myytavien,
  Statutes.paatos_kuntien_ryhmityksesta_1968,
  Statutes.paatos_tyontekijain_elakelaissa_1968,
  Statutes.paatos_kuntien_ryhmityksesta_1968_30,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1968,
  Statutes.paatos_tyottomyyskorvausten_korottam_1968,
  Statutes.paatos_kaupungin_kunnanlaakarin,
  Statutes.sosiaali_terveysministerion_paatos_1967,
  Statutes.paatos_tyontekijan_elakeasetuksessa,
  Statutes.paatos_sellaisista_poikkeuksista,
  Statutes.paatos_tyontekijan_elakelaissa,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1967,
  Statutes.paatos_kuntien_ryhmityksesta_1967,
  Statutes.paatos_veroayrien_enimmaismaarista_1967,
  Statutes.paatos_huoltoloiden_hoitopaivamaksun_1967,
  Statutes.paatos_lapsilisan_maarien,
  Statutes.paatos_tyottomyyskorvausten_nostamis,
  Statutes.paatos_ylimaaraisten_toimenhaltijain_1966,
  Statutes.paatos_tyontekijan_elakeasetuksessa_1966,
  Statutes.paatos_tyontekijan_elakelaissa_1966,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1966,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1966,
  Statutes.paatos_merimieselakeasetuksessa_tark,
  Statutes.paatos_lapsilisan_maarien_1966,
  Statutes.paatos_ortodoksisen_kirkon,
  Statutes.paatos_ortodoksisen_kirkon_1966,
  Statutes.paatos_tyontekijain_elakeasetuksessa_1965,
  Statutes.paatos_elainlaakarin_laillistamistut_1965,
  Statutes.paatos_vahittaiskaupassa_myytavien_1965,
  Statutes.paatos_tyontekijan_elakelaissa_1965,
  Statutes.paatos_kuntien_ryhmityksesta_1965,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1965
]

private def sosiaaliJaTerveysministerioAikakirjaStatutesPart2 : List StatuteId := [
  Statutes.paatos_tyottomyyskorvauksen_korottam,
  Statutes.paatos_huoltoloiden_hoitopaivamaksun_1965,
  Statutes.paatos_laakintohallituksen_virkojen,
  Statutes.paatos_tyontekijan_elakeasetuksen_1964,
  Statutes.paatos_valtioon_virka,
  Statutes.paatos_turun_suomalaisen,
  Statutes.paatos_wartsila_yhtyma,
  Statutes.paatos_tyontekijain_elakelaissa_1964,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1964,
  Statutes.paatos_tyopaikkakassojen_rekisteroim,
  Statutes.paatos_kuntien_ryhmityksesta_1964,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1964,
  Statutes.paatos_lapsilisan_maarien_1964,
  Statutes.paatos_huoltoloiden_hoitopaivamaksun_1964,
  Statutes.paatos_lapsilisan_maksamispaivista_1964,
  Statutes.paatos_rajavartiolaitoksen_viran,
  Statutes.paatos_tyontekijan_elakeasetuksessa_1963,
  Statutes.paatos_laakintahuollon_neuvottelukun,
  Statutes.paatos_maan_jakamisesta_1963,
  Statutes.paatos_sairausvakuutusalueista,
  Statutes.paatos_enso_gutzeit,
  Statutes.paatos_kuntien_ryhmityksesta_1963,
  Statutes.paatos_tyontekijan_elakelaissa_1963,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1963,
  Statutes.paatos_piirielainlaakarien_asuinpaik,
  Statutes.paatos_lapsilisan_maarien_1963,
  Statutes.paatos_huoltoloiden_hoitopaivamaksun_1963,
  Statutes.paatos_laaketaksan_vahvistamisesta_1963,
  Statutes.paatos_sellaisista_poikkeuksista_1962,
  Statutes.paatos_tyontekijain_elakeasetuksessa_1962,
  Statutes.paatos_perusteista_joiden,
  Statutes.paatos_kunnallis_kirkollisveron,
  Statutes.paatos_kuntien_ryhmityksesta_1962,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1962,
  Statutes.paatos_apteekkitavara_muiden,
  Statutes.paatos_huoltoloiden_tyolaitosten,
  Statutes.paatos_poikkeuksista_kansanelakelain,
  Statutes.paatos_piirielainlaakarien_asuinpaik_1962,
  Statutes.paatos_veroayrien_enimmaismaarista_1961,
  Statutes.paatos_laaketaksan_vahvistamisesta_1961,
  Statutes.paatos_valtakunnan_jakamisesta,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1961,
  Statutes.paatos_piirielainlaakarin_tutkinnost,
  Statutes.paatos_lapsilisan_maaran,
  Statutes.paatos_amer_tupakka,
  Statutes.paatos_kuntien_ryhmityksesta_1960,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1960,
  Statutes.paatos_alkon_elakesaatio,
  Statutes.paatos_kunnan_maksamien,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1959,
  Statutes.paatos_apteekkitavara_muiden_1958,
  Statutes.paatos_piirielainlaakarien_johtosaan,
  Statutes.paatos_a_ahlstrom,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1958,
  Statutes.paatos_kuntien_ryhmityksesta_1957,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1957,
  Statutes.paatos_vuoden_toisen,
  Statutes.paatos_kirkon_perhe,
  Statutes.paatos_laaketaksan_vahvistamisesta_1957,
  Statutes.paatos_vuoden_toisen_1957,
  Statutes.paatos_virkamatkojen_matkustusluokis,
  Statutes.paatos_poikkeuksista_metsa_1956,
  Statutes.paatos_kuntien_ryhmityksesta_1956,
  Statutes.paatos_paikkakuntien_ryhmityksesta,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1956,
  Statutes.paatos_poikkeuksista_metsa_1955,
  Statutes.paatos_tulo_omaisuusverotuksessa_1955,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1955,
  Statutes.paatos_toimenpiteista_tyottomyyden,
  Statutes.paatos_poikkeuksista_metsa_1954,
  Statutes.paatos_toimenpiteista_tyottomyyden_1954,
  Statutes.paatos_tulo_omaisuusverotuksessa_1954_491,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1954,
  Statutes.paatos_huoltoelakkeiden_voimassa,
  Statutes.paatos_poikkeuksista_metsa_1953,
  Statutes.paatos_elake_varma,
  Statutes.paatos_tulo_omaisuusverotuksessa_1953_469,
  Statutes.paatos_poikkeuksista_metsa_1952,
  Statutes.paatos_tulo_omaisuusverotuksessa_1952,
  Statutes.paatos_tulo_omaisuusverotuksessa_1952_8
]

private def sosiaaliJaTerveysministerioAikakirjaStatutesPart3 : List StatuteId := [
  Statutes.paatos_kuntien_ryhmityksesta_1951,
  Statutes.paatos_poikkeuksista_metsa_1951,
  Statutes.paatos_maaseudun_poliisitoimen,
  Statutes.paatos_tuberkuloosilain_mukaisesta,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1951,
  Statutes.paatos_lapsilisan_maaran_1951,
  Statutes.paatos_liikennevakuutuskorvausten_ko,
  Statutes.paatos_poikkeuksista_metsa_1950,
  Statutes.paatos_jonka_mukaan,
  Statutes.paatos_jonka_mukaan_1950,
  Statutes.paatos_jonka_mukaan_1950_208,
  Statutes.paatos_jonka_mukaan_1950_657,
  Statutes.paatos_tulo_omaisuusverotuksessa_1950_650,
  Statutes.paatos_paikkakuntien_ryhmityksesta_1950,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1950,
  Statutes.paatos_jonka_mukaan_1950_656,
  Statutes.paatos_lapsilisan_maaran_1950,
  Statutes.paatos_poikkeuksista_metsa_1949,
  Statutes.paatos_valtioneuvoston_paatosten,
  Statutes.paatos_varoista_elaketta,
  Statutes.paatos_tulo_omaisuusverotuksessa_1949_841,
  Statutes.paatos_siirtovaen_varsinaisten,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1949,
  Statutes.paatos_tyottomyysohjeet,
  Statutes.paatos_poikkeuksista_metsa_1948,
  Statutes.paatos_siirtovaen_varsinaisten_1948,
  Statutes.paatos_tyontekijain_tapaturmavakuutu,
  Statutes.paatos_siirtovaen_varsinaisten_1948_996,
  Statutes.paatos_kymen_laaniin,
  Statutes.paatos_varoista_elaketta_1948,
  Statutes.paatos_tulo_omaisuusverotuksessa_1948,
  Statutes.paatos_invaliidihuoltolain,
  Statutes.paatos_poikkeuksista_metsa_1947,
  Statutes.paatos_perusteista_kansanelakevakuut,
  Statutes.paatos_tulo_omaisuusverotuksessa_1947,
  Statutes.paatos_siirtovaen_huoltotehtavien,
  Statutes.paatos_siirtovaen_huoltotehtavien_1947,
  Statutes.paatos_siirtovaen_huoltotehtavien_1947_204,
  Statutes.paatos_tyontekijan_tapaturmavakuutus,
  Statutes.paatos_siirtovaen_edustuksesta,
  Statutes.paatos_piirilaakarien_piirien,
  Statutes.paatos_paikkakuntien_ryhmityksesta_1946,
  Statutes.paatos_alkoholin_alkoholipitoisten,
  Statutes.paatos_siirtovaen_huoltotehtavien_1946,
  Statutes.paatos_siirtovaen_huoltotehtavien_1946_862,
  Statutes.paatos_siirtovaen_huoltotehtavien_1946_688,
  Statutes.paatos_siirtovaen_huoltotehtavien_1946_618,
  Statutes.paatos_kansanhuollon_piiri,
  Statutes.paatos_siirtovaen_huoltotehtavien_1946_72,
  Statutes.paatos_huoltoasiain_neuvottelukunnan,
  Statutes.paatos_kansanelakelaissa_saadetyssa,
  Statutes.paatos_toimenpiteista_tyottomyyden_1945,
  Statutes.paatos_alkoholin_alkoholipitoisten_1945,
  Statutes.paatos_jonka_mukaan_1945,
  Statutes.paatos_puun_saannin,
  Statutes.paatos_vuonna_alkaneen,
  Statutes.paatos_liikkuvan_poliisin,
  Statutes.paatos_tyottomyysavustuksesta,
  Statutes.paatos_lisayksesta_kaivospuun,
  Statutes.paatos_haminan_iisalmen,
  Statutes.paatos_kuntien_kalleusryhmityksesta_1945_76,
  Statutes.paatos_osatyottomyysavustuksesta,
  Statutes.paatos_kansanelakelain_mukaisen,
  Statutes.paatos_vapaaehtoisen_huolto,
  Statutes.paatos_maan_jakamisesta_1944,
  Statutes.paatos_vapaaehtoisen_huolto_1944,
  Statutes.paatos_sosialististen_neuvostotasava,
  Statutes.paatos_tyontekijain_tapaturmavakuutu_1944,
  Statutes.paatos_siirtovaen_huoltotehtavien_1944,
  Statutes.paatos_siirtovaen_huoltotehtavien_1944_450
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (230 statutes). -/
def sosiaaliJaTerveysministerioAikakirjaStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioAikakirjaStatutesPart1 ++ sosiaaliJaTerveysministerioAikakirjaStatutesPart2 ++ sosiaaliJaTerveysministerioAikakirjaStatutesPart3

private theorem sosiaaliJaTerveysministerioAikakirjaStatutes_length : sosiaaliJaTerveysministerioAikakirjaStatutes.length = 230 := by
  simp only [sosiaaliJaTerveysministerioAikakirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship STM decisions:
    - MYEL & YEL 11 § Pension Decision (675/1969): consolidated eff. 1.1.2005
    - Alcohol Import Restrictions Decision (730/1968): consolidated eff. 15.6.1992
    - National Pension Cost-of-Living Municipal Grouping (794/1972): Finlex anchor 1.1.1972 -/
inductive STMAikakirjaInstrument where
  | myelYelSec11Decision1969
  | alcoholImportRestrict1968
  | pensionMunicipalGroup1972
  deriving DecidableEq, Repr

def stmAikakirjaStatute : STMAikakirjaInstrument → StatuteId
  | .myelYelSec11Decision1969 => Statutes.sosiaali_terveysministerion_paatos_1969
  | .alcoholImportRestrict1968 => Statutes.sosiaali_terveysministerion_paatos_1968
  | .pensionMunicipalGroup1972 => Statutes.paatos_kuntien_ryhmityksesta_1972

def stmAikakirjaEntryDate : STMAikakirjaInstrument → Date
  | .myelYelSec11Decision1969 => { year := 2005, month := 1, day := 1 }
  | .alcoholImportRestrict1968 => { year := 1992, month := 6, day := 15 }
  | .pensionMunicipalGroup1972 => { year := 1972, month := 1, day := 1 }

def isSTMAikakirjaInForceOn (inst : STMAikakirjaInstrument) (d : Date) : Bool :=
  decide (stmAikakirjaEntryDate inst ≤ d)

theorem stm_aikakirja_rules_and_registry :
    sosiaaliJaTerveysministerioAikakirjaStatutes.length = 230 ∧
    (stmAikakirjaStatute .myelYelSec11Decision1969).rank = .ministryDecree ∧
    isSTMAikakirjaInForceOn .alcoholImportRestrict1968 { year := 1992, month := 6, day := 15 } = true ∧
    isSTMAikakirjaInForceOn .myelYelSec11Decision1969 { year := 2004, month := 12, day := 31 } = false := by
  exact ⟨sosiaaliJaTerveysministerioAikakirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Chronicle.SosiaaliJaTerveysministerioAikakirja
