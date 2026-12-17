import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of Education & Culture Historical Code Expansion (16 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 16 live consolidated statutes):
- Asetus musiikinopettajan tutkintoon johtavien opintojen väliaikaisesta järjestämisestä Sibelius-Akatemiassa (314/1983): `/akn/fi/act/statute-consolidated/1983/314/fin@19891228`
- Asetus raha-arpa- ja veikkauspelien ylijäämän käyttämisestä (725/1982): `/akn/fi/act/statute-consolidated/1982/725/fin@20010015`
- Asetus Suomen elokuva-arkiston suoritteista perittävistä maksuista (4/1981): `/akn/fi/act/statute-consolidated/1981/4/fin@19900181`
- Asetus Lapin korkeakoulusta (194/1979): `/akn/fi/act/statute-consolidated/1979/194/fin@19900498`
- Liikunta-asetus (1085/1979): `/akn/fi/act/statute-consolidated/1979/1085/fin@19931475`
- Asetus urheiluopistojen valtionavusta (27/1979): `/akn/fi/act/statute-consolidated/1979/27/fin@19890697`
- Asetus näkövammaisten kirjastosta (516/1978): `/akn/fi/act/statute-consolidated/1978/516/fin@19901132`
- Asetus Helsingin ranskalais-suomalaisesta koulusta (373/1977): `/akn/fi/act/statute-consolidated/1977/373/fin@19961277`
-/

namespace FinnishLaw.Code.OpetusJaKulttuuriministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (16 statutes). -/
def opetusJaKulttuuriministerioKoodeksiStatutes : List StatuteId := [
  Statutes.musiikinopettajan_tutkintoon_johtavi,
  Statutes.raha_arpa_veikkauspelien_1982,
  Statutes.elokuva_arkiston_suoritteista,
  Statutes.lapin_korkeakoulusta,
  Statutes.liikunta,
  Statutes.urheiluopistojen_valtionavusta,
  Statutes.nakovammaisten_kirjastosta_1978,
  Statutes.helsingin_ranskalais_suomalaisesta,
  Statutes.suomalais_venalaisesta_koulusta,
  Statutes.steiner_koulusta,
  Statutes.vaasan_korkeakoulusta,
  Statutes.lastentarhanopettajaopistoista,
  Statutes.audiovisuaalisen_keskuksen_suorittei,
  Statutes.museoviraston_suoritteista_perittavi,
  Statutes.audiovisuaalisesta_keskuksesta,
  Statutes.antellin_kokoelmien_rahavarain
]

/-- Verbatim Finlex entry-into-force dates for flagship OKM sports & education decrees:
    - Sports Decree (1085/1979): 1.1.1980
    - University of Lapland Decree (194/1979): 1.8.1990
    - Finnish-Russian School Decree (314/1977): 1.8.1977 -/
inductive OKMKoodeksiInstrument where
  | sportsDecree1979
  | laplandUniversity1979
  | finnishRussianSchool1977
  deriving DecidableEq, Repr

def okmKoodeksiStatute : OKMKoodeksiInstrument → StatuteId
  | .sportsDecree1979 => Statutes.liikunta
  | .laplandUniversity1979 => Statutes.lapin_korkeakoulusta
  | .finnishRussianSchool1977 => Statutes.suomalais_venalaisesta_koulusta

def okmKoodeksiEntryDate : OKMKoodeksiInstrument → Date
  | .sportsDecree1979 => { year := 1980, month := 1, day := 1 }
  | .laplandUniversity1979 => { year := 1990, month := 8, day := 1 }
  | .finnishRussianSchool1977 => { year := 1977, month := 8, day := 1 }

def isOKMKoodeksiInForceOn (inst : OKMKoodeksiInstrument) (d : Date) : Bool :=
  decide (okmKoodeksiEntryDate inst ≤ d)

theorem okm_koodeksi_rules_and_registry :
    opetusJaKulttuuriministerioKoodeksiStatutes.length = 16 ∧
    (okmKoodeksiStatute .sportsDecree1979).sdkNumber = "1085" ∧
    isOKMKoodeksiInForceOn .sportsDecree1979 { year := 1980, month := 1, day := 1 } = true ∧
    isOKMKoodeksiInForceOn .finnishRussianSchool1977 { year := 1977, month := 7, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.OpetusJaKulttuuriministerioKoodeksi
