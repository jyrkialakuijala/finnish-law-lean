import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of Economic Affairs & Employment Historical Code Expansion (8 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 8 live consolidated statutes):
- Asetus teknologian kehittämiskeskuksesta (224/1983): `/akn/fi/act/statute-consolidated/1983/224/fin@19920822`
- Asetus työsuojeluhallituksen suoritteista perittävistä maksuista (761/1982): `/akn/fi/act/statute-consolidated/1982/761/fin@19921372`
- Asetus teollisuussihteerin suoritteista perittävistä maksuista (929/1980): `/akn/fi/act/statute-consolidated/1980/929/fin@19900078`
- Asetus kattilalaitosten käytön valvojien pätevyyskirjoista (213/1978): `/akn/fi/act/statute-consolidated/1978/213/fin@19971098`
- Asetus kuluttajaneuvonnan järjestämisestä kunnassa (608/1978): `/akn/fi/act/statute-consolidated/1978/608/fin@19890118`
- Asetus valtion teknillisen tutkimuskeskuksen suoritteista perittävistä maksuista (262/1977): `/akn/fi/act/statute-consolidated/1977/262/fin@19901243`
- Asetus Suomen ILO-neuvottelukunnasta (851/1977): `/akn/fi/act/statute-consolidated/1977/851/fin@20010157`
- Asetus valtion hankintakeskuksesta (741/1974): `/akn/fi/act/statute-consolidated/1974/741/fin@19891114`
-/

namespace FinnishLaw.Code.TyoJaElinkeinoministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (8 statutes). -/
def tyoJaElinkeinoministerioKoodeksiStatutes : List StatuteId := [
  Statutes.teknologian_kehittamiskeskuksesta,
  Statutes.tyosuojeluhallituksen_suoritteista_p,
  Statutes.teollisuussihteerin_suoritteista_per,
  Statutes.kattilalaitosten_kayton_valvojien_1978,
  Statutes.kuluttajaneuvonnan_kunnassa,
  Statutes.teknillisen_tutkimuskeskuksen_suorit,
  Statutes.ilo_neuvottelukunnasta,
  Statutes.hankintakeskuksesta
]

/-- Verbatim Finlex entry-into-force dates for flagship TEM instruments:
    - Tekes Technology Development Centre Decree (224/1983): 1.9.1992
    - Finnish ILO Advisory Board Decree (851/1977): 1.3.1993
    - Boiler Plant Supervisor Certificates Decree (213/1978): 1.11.1995 -/
inductive TEMKoodeksiInstrument where
  | tekesDecree1983
  | finnishILOBoard1977
  | boilerInspectors1978
  deriving DecidableEq, Repr

def temKoodeksiStatute : TEMKoodeksiInstrument → StatuteId
  | .tekesDecree1983 => Statutes.teknologian_kehittamiskeskuksesta
  | .finnishILOBoard1977 => Statutes.ilo_neuvottelukunnasta
  | .boilerInspectors1978 => Statutes.kattilalaitosten_kayton_valvojien_1978

def temKoodeksiEntryDate : TEMKoodeksiInstrument → Date
  | .tekesDecree1983 => { year := 1992, month := 9, day := 1 }
  | .finnishILOBoard1977 => { year := 1993, month := 3, day := 1 }
  | .boilerInspectors1978 => { year := 1995, month := 11, day := 1 }

def isTEMKoodeksiInForceOn (inst : TEMKoodeksiInstrument) (d : Date) : Bool :=
  decide (temKoodeksiEntryDate inst ≤ d)

theorem tem_koodeksi_rules_and_registry :
    tyoJaElinkeinoministerioKoodeksiStatutes.length = 8 ∧
    (temKoodeksiStatute .tekesDecree1983).sdkNumber = "224" ∧
    isTEMKoodeksiInForceOn .tekesDecree1983 { year := 1992, month := 9, day := 1 } = true ∧
    isTEMKoodeksiInForceOn .finnishILOBoard1977 { year := 1993, month := 2, day := 28 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.TyoJaElinkeinoministerioKoodeksi
