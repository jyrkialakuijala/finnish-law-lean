import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of the Environment Historical Code Expansion (7 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 7 live consolidated statutes):
- Laki Urho Kekkosen kansallispuistosta (228/1983): `/akn/fi/act/statute-consolidated/1983/228/fin@20250814`
- Asetus eräisiin lämmityslaitoshankkeisiin myönnettävistä lainoista ja korkotuesta (194/1982): `/akn/fi/act/statute-consolidated/1982/194/fin@19951349`
- eräästä poikkeuksesta lakiin kunnalle suoritettavasta katumaksusta (708/1981): `/akn/fi/act/statute-consolidated/1981/708/fin@`
- Asetus kunnalle suoritettavasta katumaksusta (513/1980): `/akn/fi/act/statute-consolidated/1980/513/fin@19900358`
- Jätehuoltoasetus (307/1979): `/akn/fi/act/statute-consolidated/1979/307/fin@19930273`
- Asetus asuntojen perusparantamisesta (844/1979): `/akn/fi/act/statute-consolidated/1979/844/fin@19891369`
- Asetus mustalaisväestön asunto-olojen parantamisesta (45/1976): `/akn/fi/act/statute-consolidated/1976/45/fin@19951350`
-/

namespace FinnishLaw.Code.YmparistoministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (7 statutes). -/
def ymparistoministerioKoodeksiStatutes : List StatuteId := [
  Statutes.urho_kekkosen_kansallispuistosta,
  Statutes.lammityslaitoshankkeisiin_myonnettav,
  Statutes.eraasta_poikkeuksesta_lakiin,
  Statutes.kunnalle_suoritettavasta_katumaksust,
  Statutes.jatehuoltoasetus,
  Statutes.asuntojen_perusparantamisesta,
  Statutes.mustalaisvaeston_asunto_olojen
]

/-- Verbatim Finlex entry-into-force dates for flagship YM conservation & waste statutes:
    - Urho Kekkonen National Park Act (228/1983): consolidated version eff. 1.6.2023
    - Waste Management Decree (307/1979): 1.7.1991
    - Heating Plant Loans & Interest Subsidy Decree (194/1982): 9.12.1992 -/
inductive YMKoodeksiInstrument where
  | urhoKekkonenParkAct1983
  | wasteManagementDecree1979
  | heatingPlantLoans1982
  deriving DecidableEq, Repr

def ymKoodeksiStatute : YMKoodeksiInstrument → StatuteId
  | .urhoKekkonenParkAct1983 => Statutes.urho_kekkosen_kansallispuistosta
  | .wasteManagementDecree1979 => Statutes.jatehuoltoasetus
  | .heatingPlantLoans1982 => Statutes.lammityslaitoshankkeisiin_myonnettav

def ymKoodeksiEntryDate : YMKoodeksiInstrument → Date
  | .urhoKekkonenParkAct1983 => { year := 2023, month := 6, day := 1 }
  | .wasteManagementDecree1979 => { year := 1991, month := 7, day := 1 }
  | .heatingPlantLoans1982 => { year := 1992, month := 12, day := 9 }

def isYMKoodeksiInForceOn (inst : YMKoodeksiInstrument) (d : Date) : Bool :=
  decide (ymKoodeksiEntryDate inst ≤ d)

theorem ym_koodeksi_rules_and_registry :
    ymparistoministerioKoodeksiStatutes.length = 7 ∧
    (ymKoodeksiStatute .urhoKekkonenParkAct1983).rank = .actOfParliament ∧
    isYMKoodeksiInForceOn .urhoKekkonenParkAct1983 { year := 2023, month := 6, day := 1 } = true ∧
    isYMKoodeksiInForceOn .wasteManagementDecree1979 { year := 1991, month := 6, day := 30 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.YmparistoministerioKoodeksi
