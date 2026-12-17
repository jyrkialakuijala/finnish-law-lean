import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of Transport & Communications Historical Code Expansion (4 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 4 live consolidated statutes):
- Asetus huviveneiden ja huvialusten lipuista (292/1983): `/akn/fi/act/statute-consolidated/1983/292/fin@20181191`
- Asetus posti- ja telelaitoksesta (368/1981): `/akn/fi/act/statute-consolidated/1981/368/fin@19890582`
- Asetus vaarallisten aineiden kuljetusasiain neuvottelukunnasta (862/1974): `/akn/fi/act/statute-consolidated/1974/862/fin@19930466`
- Asetus pääkaupunkiseudun henkilölähiliikenteessä valtionrautateillä noudatettavasta vyöhyketariffista (167/1974): `/akn/fi/act/statute-consolidated/1974/167/fin@19880800`
-/

namespace FinnishLaw.Code.LiikenneJaViestintaministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (4 statutes). -/
def liikenneJaViestintaministerioKoodeksiStatutes : List StatuteId := [
  Statutes.huviveneiden_huvialusten_lipuista,
  Statutes.posti_telelaitoksesta_1981,
  Statutes.vaarallisten_aineiden_kuljetusasiain,
  Statutes.paakaupunkiseudun_henkilolahiliikent
]

/-- Verbatim Finlex entry-into-force dates for flagship LVM maritime & hazmat decrees:
    - Pleasure Craft & Yacht Flags Decree (292/1983): 1.4.1983
    - Dangerous Goods Transport Advisory Board Decree (862/1974): 1.6.1993 -/
inductive LVMKoodeksiInstrument where
  | pleasureCraftFlags1983
  | dangerousGoodsBoard1974
  deriving DecidableEq, Repr

def lvmKoodeksiStatute : LVMKoodeksiInstrument → StatuteId
  | .pleasureCraftFlags1983 => Statutes.huviveneiden_huvialusten_lipuista
  | .dangerousGoodsBoard1974 => Statutes.vaarallisten_aineiden_kuljetusasiain

def lvmKoodeksiEntryDate : LVMKoodeksiInstrument → Date
  | .pleasureCraftFlags1983 => { year := 1983, month := 4, day := 1 }
  | .dangerousGoodsBoard1974 => { year := 1993, month := 6, day := 1 }

def isLVMKoodeksiInForceOn (inst : LVMKoodeksiInstrument) (d : Date) : Bool :=
  decide (lvmKoodeksiEntryDate inst ≤ d)

theorem lvm_koodeksi_rules_and_registry :
    liikenneJaViestintaministerioKoodeksiStatutes.length = 4 ∧
    (lvmKoodeksiStatute .pleasureCraftFlags1983).sdkNumber = "292" ∧
    isLVMKoodeksiInForceOn .pleasureCraftFlags1983 { year := 1983, month := 4, day := 1 } = true ∧
    isLVMKoodeksiInForceOn .pleasureCraftFlags1983 { year := 1983, month := 3, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.LiikenneJaViestintaministerioKoodeksi
