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
# Ministry of Defence Chronicle Decisions Expansion (89 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 89 live consolidated statutes):
- Päätös paikkakuntien kalleusluokituksesta sotilasvammalain mukaisen huoltoeläkkeen ja täydennyskoron maksamista varten (964/1972): `/akn/fi/act/statute-consolidated/1972/964/fin@`
- Päätös asevelvollisten vakinaiseen palvelukseen astumisesta vuonna 1973 (602/1972): `/akn/fi/act/statute-consolidated/1972/602/fin@`
- Päätös asevelvollisten vakinaiseen palvelukseen astumisesta vuonna 1972 (533/1971): `/akn/fi/act/statute-consolidated/1971/533/fin@`
- Päätös ylimääräisten lisäperhe-eläkkeiden myöntämisestä eräiden puolustusvoimain entisten viran tai toimen haltijain jälkeen (566/1971): `/akn/fi/act/statute-consolidated/1971/566/fin@`
- Päätös tasoitusrahan suorittamisesta eräille sotilasvammalain mukaista korvausta saaville (135/1971): `/akn/fi/act/statute-consolidated/1971/135/fin@`
- Päätös asevelvollisten vakinaiseen palvelukseen astumisesta vuonna 1971 (381/1970): `/akn/fi/act/statute-consolidated/1970/381/fin@`
- Päätös ylimääräisten lisäeläkkeiden myöntämisestä eräille puolustusvoimain entisille viran tai toimen haltijoille (266/1970): `/akn/fi/act/statute-consolidated/1970/266/fin@`
- Päätös asevelvollisten vakinaiseen palvelukseen astumisesta vuonna 1970 (371/1969): `/akn/fi/act/statute-consolidated/1969/371/fin@`
-/

namespace FinnishLaw.Chronicle.PuolustusministerioAikakirja

open FinnishLaw.Core

private def puolustusministerioAikakirjaStatutesPart1 : List StatuteId := [
  Statutes.paatos_paikkakuntien_kalleusluokituk_1972,
  Statutes.paatos_asevelvollisten_vakinaiseen_1972,
  Statutes.paatos_asevelvollisten_vakinaiseen_1971,
  Statutes.paatos_ylimaaraisten_lisaperhe,
  Statutes.paatos_tasoitusrahan_suorittamisesta,
  Statutes.paatos_asevelvollisten_vakinaiseen_1970,
  Statutes.paatos_ylimaaraisten_lisaelakkeiden_1970,
  Statutes.paatos_asevelvollisten_vakinaiseen_1969,
  Statutes.paatos_paikkakuntien_kalleusluokituk_1968,
  Statutes.paatos_tasoitusrahan_suorittamisesta_1968,
  Statutes.paatos_eraille_sairaaloille_1968,
  Statutes.paatos_asevelvollisten_vakinaiseen_1968,
  Statutes.paatos_eraille_sairaaloille_1967,
  Statutes.paatos_asevelvollisten_vakinaiseen_1967,
  Statutes.paatos_sotilaslaanien_virka,
  Statutes.paatos_asevelvollisten_vakinaiseen_1966,
  Statutes.paatos_eraille_sairaaloille_1965,
  Statutes.paatos_eraille_sairaaloille_1965_164,
  Statutes.paatos_asevelvollisten_vakinaiseen_1965,
  Statutes.paatos_asevelvollisten_vakinaiseen_1964,
  Statutes.paatos_puolustusministerion_puolustu,
  Statutes.paatos_eraille_sairaaloille_1963,
  Statutes.paatos_asevelvollisten_palvelukseen,
  Statutes.paatos_puolustuslaitoksessa_palvelev,
  Statutes.paatos_eraille_sairaaloille_1962,
  Statutes.paatos_asevelvollisten_vakinaiseen_1962,
  Statutes.paatos_eraille_sairaaloille_1961,
  Statutes.paatos_asevelvollisten_vakinaiseen_1961,
  Statutes.paatos_eraille_sairaaloille_1960,
  Statutes.paatos_asevelvollisten_vakinaiseen_1960,
  Statutes.paatos_eraille_sairaaloille_1959,
  Statutes.paatos_asevelvollisten_vakinaiseen_1959,
  Statutes.paatos_ylimaaraisten_lisaelakkeiden_1959,
  Statutes.paatos_lisakorvauksen_hakemisesta,
  Statutes.paatos_asevelvollisten_vakinaiseen_1958,
  Statutes.paatos_lisakorvauksen_hakemisesta_1957,
  Statutes.paatos_eraille_sairaaloille_1957,
  Statutes.paatos_asevelvollisten_vakinaiseen_1957,
  Statutes.paatos_eraille_sairaaloille_1956,
  Statutes.paatos_asevelvollisten_vakinaiseen_1956,
  Statutes.paatos_korvauksenluontoisen_avustuks,
  Statutes.paatos_eraille_sairaaloille_1955,
  Statutes.paatos_asevelvollisten_vakinaiseen_1955,
  Statutes.paatos_eraille_sairaaloille_1954,
  Statutes.paatos_asevelvollisten_vakinaiseen_1954,
  Statutes.paatos_eraille_sairaaloille_1953,
  Statutes.paatos_eraille_sairaaloille_1953_407,
  Statutes.paatos_asevelvollisten_vakinaiseen_1953,
  Statutes.paatos_perheellisille_sotaleskille,
  Statutes.paatos_eraille_sairaaloille_1952,
  Statutes.paatos_eraille_sairaaloille_1952_356,
  Statutes.paatos_eraille_sairaaloille_1952_276,
  Statutes.paatos_asevelvollisten_vakinaiseen_1952,
  Statutes.paatos_erinaisille_sairaaloille,
  Statutes.paatos_asevelvollisten_vakinaiseen_1951,
  Statutes.paatos_erinaisille_sairaaloille_1949,
  Statutes.paatos_sotakorvausteollisuuden_valtu,
  Statutes.paatos_tie_vesirakennushallituksen,
  Statutes.paatos_erinaisten_virkojen,
  Statutes.paatos_maan_valiaikaisesta,
  Statutes.paatos_sotakorvausteollisuuden_valtu_1948,
  Statutes.paatos_merenkulkulaitoksen_luotsiopp,
  Statutes.paatos_joka_sisaltaa_1947_790,
  Statutes.paatos_erinaisten_virkojen_1947,
  Statutes.paatos_viran_toimen_1947_312,
  Statutes.paatos_kuntien_kalleusryhmityksesta,
  Statutes.paatos_toimintansa_sotatoimien,
  Statutes.paatos_valirauhansopimuksen_mukaan_1946,
  Statutes.paatos_maan_valiaikaisesta_1946,
  Statutes.paatos_maan_valiaikaisesta_1946_947,
  Statutes.paatos_merenkulkuhallituksen_teknill,
  Statutes.paatos_sotatalouden_tarkastuksen,
  Statutes.paatos_toimintansa_sotatoimien_1945,
  Statutes.paatos_toimintansa_sotatoimien_1945_562,
  Statutes.paatos_toimintansa_sotatoimien_1945_533,
  Statutes.paatos_sotapalveluksesta_kotiutuvien,
  Statutes.paatos_lykkayksen_myontamisesta,
  Statutes.paatos_sotatalouden_tarkastuksen_1945,
  Statutes.paatos_joka_sisaltaa_1945_311,
  Statutes.paatos_puolustusvoimain_kayttoon
]

private def puolustusministerioAikakirjaStatutesPart2 : List StatuteId := [
  Statutes.paatos_tulon_omaisuuden,
  Statutes.paatos_koulutoimen_jarjestelyista,
  Statutes.paatos_sotatapaturmalain_edellyttami,
  Statutes.paatos_huojennusten_myontamisesta,
  Statutes.paatos_rikosasiain_kasittelemisesta,
  Statutes.paatos_joka_sisaltaa_1944_135,
  Statutes.paatos_henkilokohtaiselle_irtaimisto,
  Statutes.paatos_vuonna_sattuneen,
  Statutes.paatos_erinaisten_virkojen_1944
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (89 statutes). -/
def puolustusministerioAikakirjaStatutes : List StatuteId :=
  puolustusministerioAikakirjaStatutesPart1 ++ puolustusministerioAikakirjaStatutesPart2

private theorem puolustusministerioAikakirjaStatutes_length : puolustusministerioAikakirjaStatutes.length = 89 := by
  simp only [puolustusministerioAikakirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` anchors for flagship PLM decisions:
    - 1973 Conscripts Regular Service Induction Decision (602/1972): Finlex anchor 1.1.1972
    - Military Injuries Pension Cost-of-Living Classification Decision (964/1972): 1.1.1972
    - Military Injuries Equalization Grant Decision (135/1971): 1.1.1971 -/
inductive PLMAikakirjaInstrument where
  | conscriptsInduction1972
  | militaryPensionLocality1972
  | militaryEqualizationGrant1971
  deriving DecidableEq, Repr

def plmAikakirjaStatute : PLMAikakirjaInstrument → StatuteId
  | .conscriptsInduction1972 => Statutes.paatos_asevelvollisten_vakinaiseen_1972
  | .militaryPensionLocality1972 => Statutes.paatos_paikkakuntien_kalleusluokituk_1972
  | .militaryEqualizationGrant1971 => Statutes.paatos_tasoitusrahan_suorittamisesta

def plmAikakirjaEntryDate : PLMAikakirjaInstrument → Date
  | .conscriptsInduction1972 => { year := 1972, month := 1, day := 1 }
  | .militaryPensionLocality1972 => { year := 1972, month := 1, day := 1 }
  | .militaryEqualizationGrant1971 => { year := 1971, month := 1, day := 1 }

def isPLMAikakirjaInForceOn (inst : PLMAikakirjaInstrument) (d : Date) : Bool :=
  decide (plmAikakirjaEntryDate inst ≤ d)

theorem plm_aikakirja_rules_and_registry :
    puolustusministerioAikakirjaStatutes.length = 89 ∧
    (plmAikakirjaStatute .conscriptsInduction1972).sdkNumber = "602" ∧
    isPLMAikakirjaInForceOn .militaryEqualizationGrant1971 { year := 1971, month := 1, day := 1 } = true ∧
    isPLMAikakirjaInForceOn .conscriptsInduction1972 { year := 1971, month := 12, day := 31 } = false := by
  exact ⟨puolustusministerioAikakirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Chronicle.PuolustusministerioAikakirja
