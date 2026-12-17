import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of Education & Culture Consolidated Index Expansion (24 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 24 live consolidated statutes):
- Valtioneuvoston asetus korkeakoulututkintojen tunnustamisesta tehdystä maailmanlaajuisesta yleissopimuksesta (1146/2023): `/akn/fi/act/statute-consolidated/2023/1146/fin@`
- Opetus- ja kulttuuriministeriön asetus eräiden valtion oppilaitosten maksullisista suoritteista vuosina 2022–2025 (1110/2021): `/akn/fi/act/statute-consolidated/2021/1110/fin@`
- Valtioneuvoston asetus Kiinan kulttuurikeskuksen perustamisesta Suomeen Kiinan kanssa tehdystä sopimuksesta (306/2021): `/akn/fi/act/statute-consolidated/2021/306/fin@`
- Valtioneuvoston asetus valtion rahoituksen perusteena käytettävistä lukiokoulutuksen, taiteen perusopetuksen ja kansalaisopistojen keskimääräisistä yksikköhinnoista vuonna 2021 (831/2020): `/akn/fi/act/statute-consolidated/2020/831/fin@`
- Valtioneuvoston asetus pohjoisen ulottuvuuden kulttuurikumppanuuden sihteeristön perustamisesta Suomen, Latvian, Norjan, Puolan, Ruotsin ja Venäjän välillä tehdystä sopimuksesta (49/2020): `/akn/fi/act/statute-consolidated/2020/49/fin@`
- Valtioneuvoston asetus kansainvälisen arktisen tiedeyhteistyön edistämisestä tehdystä sopimuksesta (384/2020): `/akn/fi/act/statute-consolidated/2020/384/fin@`
- Valtioneuvoston asetus valtion rahoituksen perusteena käytettävistä lukiokoulutuksen, taiteen perusopetuksen ja kansalaisopistojen keskimääräisistä yksikköhinnoista vuonna 2020 (1070/2019): `/akn/fi/act/statute-consolidated/2019/1070/fin@`
- Laki Eurooppalaisen biologisen ja lääketieteellisen kuvantamisen tutkimusinfrastruktuurin oikeushenkilöydestä ja osittaisesta verovapaudesta Suomessa (1292/2019): `/akn/fi/act/statute-consolidated/2019/1292/fin@`
-/

namespace FinnishLaw.Archive.OpetusJaKulttuuriministerioArkisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (24 statutes). -/
def opetusJaKulttuuriministerioArkistoStatutes : List StatuteId := [
  Statutes.korkeakoulututkintojen_tunnustamises,
  Statutes.oppilaitosten_maksullisista_suoritte_2021,
  Statutes.kiinan_kulttuurikeskuksen_perustamis,
  Statutes.rahoituksen_perusteena_kaytettavista_2020,
  Statutes.pohjoisen_ulottuvuuden_kulttuurikump,
  Statutes.kansainvalisen_arktisen_tiedeyhteist,
  Statutes.rahoituksen_perusteena_kaytettavista_2019,
  Statutes.eurooppalaisen_biologisen_laaketiete,
  Statutes.rahoituksen_perusteena_kaytettavista_2018,
  Statutes.kulttuuriperinnon_yhteiskunnallisest,
  Statutes.kulttuuriperinnon_yhteiskunnallisest_2018,
  Statutes.rahoituksen_perusteena_kaytettavista_2017,
  Statutes.rahoituksen_perusteena_kaytettavista_2016,
  Statutes.rahoituksen_perusteena_kaytettavista_2015,
  Statutes.rahoituksen_perusteena_kaytettavista_2014,
  Statutes.taloudellisia_sosiaalisia_sivistykse,
  Statutes.yhteistyosta_ulkomaanopetuksen_alall,
  Statutes.eurooppalaisen_luonnontieteiden_tutk,
  Statutes.eurooppalaisen_luonnontieteiden_tutk_2014,
  Statutes.taloudellisia_sosiaalisia_sivistykse_2014,
  Statutes.yhteistyosta_ulkomaanopetuksen_alall_2014,
  Statutes.rahoituksen_perusteena_kaytettavista_2013,
  Statutes.aineettoman_kulttuuriperinnon_suojel,
  Statutes.rahoituksen_perusteena_kaytettavista_2012
]

/-- Authoritative Finlex entry-into-force dates for flagship OKM education & science decrees:
    - UNESCO Global Convention on Recognition of Higher Education Qualifications (1146/2023): 6.1.2024
    - State Educational Institutions Fee Decree 2022–2025 (1110/2021): 1.1.2022
    - 2021 State Funding Unit Prices Decree (831/2020): 1.1.2021 -/
inductive OKMArchiveInstrument where
  | unescoHigherEdRecognition2023
  | stateSchoolsFee2021
  | unitPrices2021Decree
  deriving DecidableEq, Repr

def okmArchiveStatute : OKMArchiveInstrument → StatuteId
  | .unescoHigherEdRecognition2023 => Statutes.korkeakoulututkintojen_tunnustamises
  | .stateSchoolsFee2021 => Statutes.oppilaitosten_maksullisista_suoritte_2021
  | .unitPrices2021Decree => Statutes.rahoituksen_perusteena_kaytettavista_2020

def okmArchiveEntryDate : OKMArchiveInstrument → Date
  | .unescoHigherEdRecognition2023 => { year := 2024, month := 1, day := 6 }
  | .stateSchoolsFee2021 => { year := 2022, month := 1, day := 1 }
  | .unitPrices2021Decree => { year := 2021, month := 1, day := 1 }

def isOKMArchiveInForceOn (inst : OKMArchiveInstrument) (d : Date) : Bool :=
  decide (okmArchiveEntryDate inst ≤ d)

theorem okm_arkisto_rules_and_registry :
    opetusJaKulttuuriministerioArkistoStatutes.length = 24 ∧
    (okmArchiveStatute .unescoHigherEdRecognition2023).sdkNumber = "1146" ∧
    isOKMArchiveInForceOn .unescoHigherEdRecognition2023 { year := 2024, month := 1, day := 6 } = true ∧
    isOKMArchiveInForceOn .unescoHigherEdRecognition2023 { year := 2024, month := 1, day := 5 } = false ∧
    isOKMArchiveInForceOn .stateSchoolsFee2021 { year := 2022, month := 1, day := 1 } = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Archive.OpetusJaKulttuuriministerioArkisto
