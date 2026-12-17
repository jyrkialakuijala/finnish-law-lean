import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of Defence Historical Code Expansion (4 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 4 live consolidated statutes):
- Asetus Päällystöliiton ansiomitalista (138/1983): `/akn/fi/act/statute-consolidated/1983/138/fin@19910257`
- Tasavallan presidentin asetus Reserviläisliitto – Reservistförbundet ry:n ansiorististä (665/1982): `/akn/fi/act/statute-consolidated/1982/665/fin@20250262`
- Asetus puolustusministeriön hallinnonalan suoritteista perittävistä maksuista (256/1979): `/akn/fi/act/statute-consolidated/1979/256/fin@19911448`
- Asetus sotilasopetuslaitoksista ja niissä suoritettavista tutkinnoista (479/1974): `/akn/fi/act/statute-consolidated/1974/479/fin@19910908`
-/

namespace FinnishLaw.Code.PuolustusministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (4 statutes). -/
def puolustusministerioKoodeksiStatutes : List StatuteId := [
  Statutes.paallystoliiton_ansiomitalista,
  Statutes.reservilaisliitto_reservistforbundet,
  Statutes.puolustusministerion_hallinnonalan_s,
  Statutes.sotilasopetuslaitoksista_niissa_suor
]

/-- Verbatim Finlex entry-into-force dates for flagship PLM decorations & academies decrees:
    - Reservists' Association Cross of Merit Decree (665/1982): 1.10.1982
    - Officers' Union Merit Medal Decree (138/1983): 1.3.1991
    - Military Academies & Degrees Decree (479/1974): 1.7.1991 -/
inductive PLMKoodeksiInstrument where
  | reservistsCross1982
  | officersMeritMedal1983
  | militaryAcademies1974
  deriving DecidableEq, Repr

def plmKoodeksiStatute : PLMKoodeksiInstrument → StatuteId
  | .reservistsCross1982 => Statutes.reservilaisliitto_reservistforbundet
  | .officersMeritMedal1983 => Statutes.paallystoliiton_ansiomitalista
  | .militaryAcademies1974 => Statutes.sotilasopetuslaitoksista_niissa_suor

def plmKoodeksiEntryDate : PLMKoodeksiInstrument → Date
  | .reservistsCross1982 => { year := 1982, month := 10, day := 1 }
  | .officersMeritMedal1983 => { year := 1991, month := 3, day := 1 }
  | .militaryAcademies1974 => { year := 1991, month := 7, day := 1 }

def isPLMKoodeksiInForceOn (inst : PLMKoodeksiInstrument) (d : Date) : Bool :=
  decide (plmKoodeksiEntryDate inst ≤ d)

theorem plm_koodeksi_rules_and_registry :
    puolustusministerioKoodeksiStatutes.length = 4 ∧
    (plmKoodeksiStatute .reservistsCross1982).sdkNumber = "665" ∧
    isPLMKoodeksiInForceOn .reservistsCross1982 { year := 1982, month := 10, day := 1 } = true ∧
    isPLMKoodeksiInForceOn .reservistsCross1982 { year := 1982, month := 9, day := 30 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.PuolustusministerioKoodeksi
