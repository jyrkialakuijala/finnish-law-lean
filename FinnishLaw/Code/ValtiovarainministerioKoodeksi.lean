import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of Finance Historical Code Expansion (12 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 12 live consolidated statutes):
- Laki rehuseosverosta (1099/1982): `/akn/fi/act/statute-consolidated/1982/1099/fin@19880985`
- Asetus valtiontakauksista perittävistä maksuista (927/1981): `/akn/fi/act/statute-consolidated/1981/927/fin@19920877`
- Asetus tullihallinnosta (142/1980): `/akn/fi/act/statute-consolidated/1980/142/fin@19880614`
- Asetus Suomen rahapajasta (878/1980): `/akn/fi/act/statute-consolidated/1980/878/fin@19880873`
- Asetus tullilaitoksen suoritteista perittävistä maksuista (333/1979): `/akn/fi/act/statute-consolidated/1979/333/fin@19890575`
- Asetus eräistä väliaikaisista poikkeuksista ennakkoperintäasetukseen (71/1979): `/akn/fi/act/statute-consolidated/1979/71/fin@`
- Tulliasetus (574/1978): `/akn/fi/act/statute-consolidated/1978/574/fin@19931164`
- Laki metalli- ja rakennusteollisuuden edistämiseksi myönnettävistä veronhuojennuksista (5/1978): `/akn/fi/act/statute-consolidated/1978/5/fin@19940625`
-/

namespace FinnishLaw.Code.ValtiovarainministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (12 statutes). -/
def valtiovarainministerioKoodeksiStatutes : List StatuteId := [
  Statutes.rehuseosverosta,
  Statutes.valtiontakauksista_perittavista_maks,
  Statutes.tullihallinnosta,
  Statutes.rahapajasta,
  Statutes.tullilaitoksen_suoritteista_perittav_1979,
  Statutes.valiaikaisista_poikkeuksista_ennakko,
  Statutes.tulliasetus,
  Statutes.metalli_rakennusteollisuuden_edistam,
  Statutes.oikeaksi_todistamattomista_jaljennok,
  Statutes.taloudellisen_kehityksen_turvaamises_1977,
  Statutes.kerman_vaharasvaisen_maidon,
  Statutes.valmisteveroasetus
]

/-- Verbatim Finlex entry-into-force dates for flagship VM customs & tax instruments:
    - Customs Decree (574/1978): 1.3.1991
    - State Guarantee Fees Decree (927/1981): 23.9.1992
    - Metal & Construction Industry Tax Relief Act (5/1978): 1.9.1994 -/
inductive VMKoodeksiInstrument where
  | customsDecree1978
  | stateGuaranteeFees1981
  | industryTaxReliefAct1978
  deriving DecidableEq, Repr

def vmKoodeksiStatute : VMKoodeksiInstrument → StatuteId
  | .customsDecree1978 => Statutes.tulliasetus
  | .stateGuaranteeFees1981 => Statutes.valtiontakauksista_perittavista_maks
  | .industryTaxReliefAct1978 => Statutes.metalli_rakennusteollisuuden_edistam

def vmKoodeksiEntryDate : VMKoodeksiInstrument → Date
  | .customsDecree1978 => { year := 1991, month := 3, day := 1 }
  | .stateGuaranteeFees1981 => { year := 1992, month := 9, day := 23 }
  | .industryTaxReliefAct1978 => { year := 1994, month := 9, day := 1 }

def isVMKoodeksiInForceOn (inst : VMKoodeksiInstrument) (d : Date) : Bool :=
  decide (vmKoodeksiEntryDate inst ≤ d)

theorem vm_koodeksi_rules_and_registry :
    valtiovarainministerioKoodeksiStatutes.length = 12 ∧
    (vmKoodeksiStatute .industryTaxReliefAct1978).rank = .actOfParliament ∧
    isVMKoodeksiInForceOn .customsDecree1978 { year := 1991, month := 3, day := 1 } = true ∧
    isVMKoodeksiInForceOn .stateGuaranteeFees1981 { year := 1992, month := 9, day := 22 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.ValtiovarainministerioKoodeksi
