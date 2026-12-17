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
# Ministry for Foreign Affairs Chronicle Decisions Expansion (5 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 5 live consolidated statutes):
- Päätös markan kansainvälisestä perusarvosta (436/1967): `/akn/fi/act/statute-consolidated/1967/436/fin@`
- Päätös kantakirjakonsulenttien toimialueista (38/1967): `/akn/fi/act/statute-consolidated/1967/38/fin@`
- Päätös välirauhansopimuksella vuokratun entisen Degerbyn kunnan alueen siirtämisestä Inkoon kuntaan (670/1956): `/akn/fi/act/statute-consolidated/1956/670/fin@`
- Päätös välirauhansopimuksen mukaan Sosialististen Neuvostotasavaltain Liitolle palautetun omaisuuden korvaamisesta annetussa laissa tarkoitettujen valtion velkasitoumusten käyttämisestä velkojen maksamiseen (861/1946): `/akn/fi/act/statute-consolidated/1946/861/fin@`
- Päätös välirauhansopimuksen mukaan Sosialististen Neuvostotasavaltain Liitolle palautetun omaisuuden korvaamisesta annetun lain täytäntöönpanosta ja soveltamisesta (1204/1945): `/akn/fi/act/statute-consolidated/1945/1204/fin@`
-/

namespace FinnishLaw.Chronicle.UlkoministerioAikakirja

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (5 statutes). -/
def ulkoministerioAikakirjaStatutes : List StatuteId := [
  Statutes.paatos_markan_kansainvalisesta_1967,
  Statutes.paatos_kantakirjakonsulenttien_toimi,
  Statutes.paatos_valirauhansopimuksella_vuokra,
  Statutes.paatos_valirauhansopimuksen_mukaan,
  Statutes.paatos_valirauhansopimuksen_mukaan_1945
]

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` anchors for flagship UM international decisions:
    - 1967 Finnish Markka International Par Value Decision (436/1967): Finlex anchor 1.1.1967
    - Degerby Territory Transfer to Inkoo Decision (670/1956): Finlex anchor 1.1.1956
    - Armistice Returned-Property Compensation Decision (861/1946): Finlex anchor 1.1.1946 -/
inductive UMAikakirjaInstrument where
  | markkaIntlParValue1967
  | degerbyTransferInkoo1956
  | armisticeCompensation1946
  deriving DecidableEq, Repr

def umAikakirjaStatute : UMAikakirjaInstrument → StatuteId
  | .markkaIntlParValue1967 => Statutes.paatos_markan_kansainvalisesta_1967
  | .degerbyTransferInkoo1956 => Statutes.paatos_valirauhansopimuksella_vuokra
  | .armisticeCompensation1946 => Statutes.paatos_valirauhansopimuksen_mukaan

def umAikakirjaEntryDate : UMAikakirjaInstrument → Date
  | .markkaIntlParValue1967 => { year := 1967, month := 1, day := 1 }
  | .degerbyTransferInkoo1956 => { year := 1956, month := 1, day := 1 }
  | .armisticeCompensation1946 => { year := 1946, month := 1, day := 1 }

def isUMAikakirjaInForceOn (inst : UMAikakirjaInstrument) (d : Date) : Bool :=
  decide (umAikakirjaEntryDate inst ≤ d)

theorem um_aikakirja_rules_and_registry :
    ulkoministerioAikakirjaStatutes.length = 5 ∧
    (umAikakirjaStatute .markkaIntlParValue1967).sdkNumber = "436" ∧
    isUMAikakirjaInForceOn .markkaIntlParValue1967 { year := 1967, month := 1, day := 1 } = true ∧
    isUMAikakirjaInForceOn .markkaIntlParValue1967 { year := 1966, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Chronicle.UlkoministerioAikakirja
