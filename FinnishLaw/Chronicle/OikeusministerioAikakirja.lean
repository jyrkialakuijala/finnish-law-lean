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
# Ministry of Justice Chronicle Decisions Expansion (118 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 118 live consolidated statutes):
- Päätös eräälle sairaalalle myönnetystä oikeudesta perityttää sairaalamaksuja ulosottotoimin ilman tuomiota tai päätöstä (945/1972): `/akn/fi/act/statute-consolidated/1972/945/fin@`
- Päätös kunnallisvaaleissa käytettävän vaalipöytäkirjan kaavasta (649/1972): `/akn/fi/act/statute-consolidated/1972/649/fin@`
- Päätös eräille sairaaloille myönnetystä oikeudesta perityttää sairaalamaksuja ulosottotoimin ilman tuomiota tai päätöstä (654/1971): `/akn/fi/act/statute-consolidated/1971/654/fin@`
- Päätös kansanedustajain paikkojen jaosta vaalipiirien kesken (746/1971): `/akn/fi/act/statute-consolidated/1971/746/fin@`
- Päätös Loviisan raastuvanoikeuden ja maistraatin kokoonpanosta ja toiminnasta (639/1970): `/akn/fi/act/statute-consolidated/1970/639/fin@`
- Päätös eräille sairaaloille myönnetystä oikeudesta perityttää sairaalamaksuja ulosottotoimin ilman tuomiota tai päätöstä (492/1970): `/akn/fi/act/statute-consolidated/1970/492/fin@`
- Päätös Iisalmen raastuvanoikeuden ja maistraatin kokoonpanosta ja toiminnasta (336/1970): `/akn/fi/act/statute-consolidated/1970/336/fin@`
- Päätös eräille sairaaloille myönnetystä oikeudesta ulosottaa sairaala- ja poliklinikkamaksut ilman tuomiota tai päätöstä (146/1969): `/akn/fi/act/statute-consolidated/1969/146/fin@`
-/

namespace FinnishLaw.Chronicle.OikeusministerioAikakirja

open FinnishLaw.Core

private def oikeusministerioAikakirjaStatutesPart1 : List StatuteId := [
  Statutes.paatos_eraalle_sairaalalle,
  Statutes.paatos_kunnallisvaaleissa_kaytettava,
  Statutes.paatos_eraille_sairaaloille,
  Statutes.paatos_kansanedustajain_paikkojen_1971,
  Statutes.paatos_loviisan_raastuvanoikeuden_1970,
  Statutes.paatos_eraille_sairaaloille_1970,
  Statutes.paatos_iisalmen_raastuvanoikeuden,
  Statutes.paatos_eraille_sairaaloille_1969,
  Statutes.paatos_sairaalamaksujen_perimisesta,
  Statutes.paatos_kansanedustajain_paikkojen_1969,
  Statutes.oikeusministerion_paatos_jarjestyssa,
  Statutes.paatos_valitsijayhdistysten_jasenten,
  Statutes.paatos_uudenkaupungin_raastuvanoikeu,
  Statutes.paatos_kuopion_raastuvanoikeuden,
  Statutes.paatos_tasavallan_presidentin_1967,
  Statutes.paatos_lappeenrannan_raastuvanoikeud,
  Statutes.paatos_pietarsaaren_raastuvanoikeude,
  Statutes.paatos_mikkelin_mantyharjun,
  Statutes.paatos_helsingin_kihlakunnan,
  Statutes.paatos_kansanedustajain_paikkojen_1965,
  Statutes.paatos_naantalin_raastuvanoikeuden,
  Statutes.paatos_jyvaskylan_raastuvanoikeuden,
  Statutes.paatos_valitsijayhdistyksen_jasenten,
  Statutes.paatos_kunnallisvaalissa_kaytettavis,
  Statutes.paatos_kunnallisvaalilain_ssa,
  Statutes.paatos_oikeusministerion_vankeinhoit,
  Statutes.paatos_mikkelin_raastuvanoikeuden,
  Statutes.paatos_heinolan_raastuvanoikeuden_1962,
  Statutes.paatos_imatran_tuomiokunnan,
  Statutes.paatos_halikon_ulvilan,
  Statutes.paatos_tasavallan_presidentin_1961,
  Statutes.paatos_kansanedustajain_paikkojen_1961,
  Statutes.paatos_kemin_raastuvanoikeuden,
  Statutes.paatos_ison_britannian_1960,
  Statutes.paatos_valitsijayhdistyksen_jasenten_1960,
  Statutes.paatos_lahden_raastuvanoikeuden_1960,
  Statutes.paatos_pirkkalan_tuomiokunnan,
  Statutes.paatos_porvoon_kihlakunnan,
  Statutes.paatos_kansanedustajain_paikkojen_1958,
  Statutes.paatos_islannin_norjan_1956,
  Statutes.paatos_niista_lomakkeista,
  Statutes.paatos_valitsijayhdistyksen_jasenten_1956,
  Statutes.paatos_yleisen_virallisen,
  Statutes.paatos_ikaalisten_tuomiokunnan,
  Statutes.paatos_raaseporin_kihlakunnan,
  Statutes.paatos_haminan_raastuvanoikeuden,
  Statutes.paatos_kajaanin_raastuvanoikeuden_1955,
  Statutes.paatos_tasavallan_presidentin_1955,
  Statutes.paatos_loimaan_tuomiokunnan,
  Statutes.paatos_iisalmen_raastuvanoikeuden_1954,
  Statutes.paatos_ahvenanmaan_tuomiokunnan,
  Statutes.paatos_turun_raastuvanoikeuden,
  Statutes.paatos_kuopion_raastuvanoikeuden_1953,
  Statutes.paatos_oulun_raastuvanoikeuden_1953,
  Statutes.paatos_joensuun_raastuvanoikeuden_1953,
  Statutes.paatos_valitsijayhdistyksen_jasenten_1953,
  Statutes.paatos_kunnallisvaalissa_kaytettavis_1953,
  Statutes.paatos_hameenlinnan_raastuvanoikeude_1953,
  Statutes.paatos_mikkelin_raastuvanoikeuden_1953,
  Statutes.paatos_kansanedustajain_lukumaarasta,
  Statutes.paatos_raaseporin_tuomiokuntaan,
  Statutes.paatos_lainhuudatus_kiinnitysasiain,
  Statutes.paatos_lainhuudatus_kiinnitysasiain_1953,
  Statutes.paatos_narpion_tuomiokuntaan,
  Statutes.paatos_lainhuudatus_kiinnitysasiain_1953_255,
  Statutes.paatos_kotkan_raastuvanoikeuden_1953,
  Statutes.paatos_piikkion_tuomiokunnan,
  Statutes.paatos_turun_helsingin,
  Statutes.paatos_kesalahden_uukuniemen,
  Statutes.paatos_muutoksesta_tammelan,
  Statutes.paatos_hyvantekevaisyystarkoituksiin,
  Statutes.paatos_edustajanpaikkojen_jakamisest,
  Statutes.paatos_helsingin_raastuvanoikeuden,
  Statutes.paatos_pietarsaaren_raastuvanoikeude_1950,
  Statutes.paatos_tekstiili_nahkatarvikkeiden,
  Statutes.paatos_niiden_valitsijamiesten,
  Statutes.paatos_porin_raastuvanoikeuden_1949,
  Statutes.paatos_edustajanpaikkojen_jakamisest_1949,
  Statutes.paatos_lahden_raastuvanoikeuden_1949,
  Statutes.paatos_kemin_raastuvanoikeuden_1949
]

private def oikeusministerioAikakirjaStatutesPart2 : List StatuteId := [
  Statutes.paatos_turun_raastuvanoikeuden_1949,
  Statutes.paatos_muutoksesta_salon,
  Statutes.paatos_siirtovakeen_kuuluvien,
  Statutes.paatos_hameenlinnan_kaupungin,
  Statutes.paatos_kouvolan_kihlakunnan,
  Statutes.paatos_kalastuksen_harjoittamisesta,
  Statutes.paatos_eraan_tupakkavalmisteen,
  Statutes.paatos_kotimaassa_valmistettujen,
  Statutes.paatos_valaistustarkoituksiin_kaytet,
  Statutes.paatos_kotimaassa_valmistettujen_1947,
  Statutes.paatos_helsingin_tuomiokunnan,
  Statutes.paatos_kalastuksen_harjoittamisesta_1946,
  Statutes.paatos_jyvaskylan_kaupungin,
  Statutes.paatos_tampereen_kaupungin_1946,
  Statutes.paatos_turun_kaupungin_1946,
  Statutes.paatos_muutoksesta_pirkkalan,
  Statutes.paatos_kristiinankaupungin_raastuvan,
  Statutes.paatos_erityisten_vaalitoimituspaikk,
  Statutes.paatos_eraan_kihlakunnanoikeuden,
  Statutes.paatos_lappeenrannan_maistraatin,
  Statutes.paatos_sauva_taskulampunparistojen,
  Statutes.paatos_vaaliluettelon_oikaisemista,
  Statutes.paatos_lapin_laanin,
  Statutes.paatos_uuden_palkkaussaannon_1945,
  Statutes.paatos_palkkauksen_vahvistamisesta,
  Statutes.paatos_tuusulan_kihlakunnan,
  Statutes.paatos_uuden_palkkaussaannon_1945_347,
  Statutes.paatos_tampereen_kaupungin_1945,
  Statutes.paatos_porin_kaupungin,
  Statutes.paatos_palkkaussaannon_vahvistamises_1945,
  Statutes.paatos_hangon_raastuvanoikeuden,
  Statutes.paatos_muutoksesta_tammelan_1945,
  Statutes.paatos_kansanedustajain_luvun,
  Statutes.paatos_vaaliluetteloiden_asettamises,
  Statutes.paatos_limingan_tyrnavan,
  Statutes.paatos_palkkaussaannon_vahvistamises_1944,
  Statutes.paatos_rovaniemen_ranuan,
  Statutes.paatos_kotimaassa_valmistetun
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (118 statutes). -/
def oikeusministerioAikakirjaStatutes : List StatuteId :=
  oikeusministerioAikakirjaStatutesPart1 ++ oikeusministerioAikakirjaStatutesPart2

private theorem oikeusministerioAikakirjaStatutes_length : oikeusministerioAikakirjaStatutes.length = 118 := by
  simp only [oikeusministerioAikakirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` anchors for flagship Ministry of Justice decisions:
    - 1971 Parliamentary Seat Allocation Decision (746/1971): Finlex anchor 1.1.1971
    - Municipal Elections Tally Form Decision (649/1972): Finlex anchor 1.1.1972
    - Loviisa Town Court & Magistrate Decision (639/1970): Finlex anchor 1.1.1970 -/
inductive JusticeAikakirjaInstrument where
  | parliamentarySeats1971
  | municipalElectionForm1972
  | loviisaTownCourt1970
  deriving DecidableEq, Repr

def justiceAikakirjaStatute : JusticeAikakirjaInstrument → StatuteId
  | .parliamentarySeats1971 => Statutes.paatos_kansanedustajain_paikkojen_1971
  | .municipalElectionForm1972 => Statutes.paatos_kunnallisvaaleissa_kaytettava
  | .loviisaTownCourt1970 => Statutes.paatos_loviisan_raastuvanoikeuden_1970

def justiceAikakirjaEntryDate : JusticeAikakirjaInstrument → Date
  | .parliamentarySeats1971 => { year := 1971, month := 1, day := 1 }
  | .municipalElectionForm1972 => { year := 1972, month := 1, day := 1 }
  | .loviisaTownCourt1970 => { year := 1970, month := 1, day := 1 }

def isJusticeAikakirjaInForceOn (inst : JusticeAikakirjaInstrument) (d : Date) : Bool :=
  decide (justiceAikakirjaEntryDate inst ≤ d)

theorem oikeusministerio_aikakirja_rules_and_registry :
    oikeusministerioAikakirjaStatutes.length = 118 ∧
    (justiceAikakirjaStatute .parliamentarySeats1971).sdkNumber = "746" ∧
    isJusticeAikakirjaInForceOn .parliamentarySeats1971 { year := 1971, month := 1, day := 1 } = true ∧
    isJusticeAikakirjaInForceOn .municipalElectionForm1972 { year := 1971, month := 12, day := 31 } = false := by
  exact ⟨oikeusministerioAikakirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Chronicle.OikeusministerioAikakirja
