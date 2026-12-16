import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Prime Minister's Office & Government Decree Expansion (13 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 13 live consolidated decrees):
- Valtioneuvoston asetus puunkorjuutyön turvallisuudesta (749/2001): `/akn/fi/act/statute-consolidated/2001/749/fin@`
- Valtioneuvoston asetus lainsäädännön arviointineuvostosta (1735/2015): `/akn/fi/act/statute-consolidated/2015/1735/fin@`
- Tasavallan presidentin asetus tasavallan presidentin kanslian kansliasäännöstä (150/2015): `/akn/fi/act/statute-consolidated/2015/150/fin@`
- Valtioneuvoston asetus valtion viranomaisten sineteistä ja leimoista (346/2009): `/akn/fi/act/statute-consolidated/2009/346/fin@`
- Valtioneuvoston asetus valtion yksikköjen ja toimintojen sijoittamista koskevasta toimivallasta (567/2002): `/akn/fi/act/statute-consolidated/2002/567/fin@20110350`
- Tasavallan presidentin asetus eräiden Ahvenanmaan maakunnan palveluksessa olevien henkilöiden eläketurvan hoitamisesta (206/2026): `/akn/fi/act/statute-consolidated/2026/206/fin@`
- Valtioneuvoston asetus turvatoimista valtioneuvostossa (884/2016): `/akn/fi/act/statute-consolidated/2016/884/fin@20250318`
- Tasavallan presidentin asetus tasavallan presidentin arkistosta (151/2015): `/akn/fi/act/statute-consolidated/2015/151/fin@`
-/

namespace FinnishLaw.Decrees.ValtioneuvostoJaEduskuntaAsetukset

open FinnishLaw.Core

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (13 decrees). -/
def valtioneuvostoJaEduskuntaAsetuksetStatutes : List StatuteId := [
  Statutes.puunkorjuutyon_turvallisuudesta,
  Statutes.lainsaadannon_arviointineuvostosta,
  Statutes.tasavallan_presidentin_kanslian,
  Statutes.viranomaisten_sineteista_leimoista_2009,
  Statutes.yksikkojen_toimintojen_sijoittamista,
  Statutes.ahvenanmaan_maakunnan_palveluksessa,
  Statutes.turvatoimista_valtioneuvostossa_2016,
  Statutes.tasavallan_presidentin_arkistosta,
  Statutes.talousneuvostosta_2011,
  Statutes.hylkeidensuojelualueista,
  Statutes.tutkimus_innovaationeuvostosta,
  Statutes.valtioneuvoston_ruotsin_kielen,
  Statutes.ax_maakuntatunnukseen_paattyvista
]

/-- Valtioneuvoston asetus puunkorjuutyön turvallisuudesta (749/2001) 5 §:
    Mandatory safety distance around a tree being felled is at least twice (2×) the tree's height. -/
def loggingFellingSafetyDistanceMet (treeHeightMeters clearanceMeters : Nat) : Bool :=
  decide (clearanceMeters ≥ treeHeightMeters * 2)

/-- Valtioneuvoston asetus turvatoimista valtioneuvostossa (884/2016) 2–3 §:
    Government security inspector initial training must be at least 40 hours, with at least
    8 hours of annual refresher training. -/
def govSecurityInspectorTrainingMet (initialHours annualRefresherHours : Nat) : Bool :=
  decide (initialHours ≥ 40 ∧ annualRefresherHours ≥ 8)

/-- Valtioneuvoston asetus lainsäädännön arviointineuvostosta (1735/2015) 3–4 §:
    The Finnish Council of Regulatory Impact Analysis comprises a Chair, 2 Vice-Chairs, and at
    most 6 other members, appointed for a 3-year term. -/
def regulatoryImpactCouncilValid (otherMembers termYears : Nat) : Bool :=
  decide (otherMembers ≤ 6 ∧ termYears = 3)

/-- Valtioneuvoston asetus talousneuvostosta (411/2011) 1 §:
    The Economic Council of Finland comprises between 10 and 20 members. -/
def economicCouncilSizeValid (members : Nat) : Bool :=
  decide (10 ≤ members ∧ members ≤ 20)

/-- Valtioneuvoston asetus viranomaisten sineteistä ja leimoista (346/2009) 3 §:
    The Government emboss seal diameter is 80 mm. -/
def governmentEmbossSealDiameterMm : Nat := 80

theorem vnk_asetukset_rules_and_registry :
    valtioneuvostoJaEduskuntaAsetuksetStatutes.length = 13 ∧
    loggingFellingSafetyDistanceMet 20 40 = true ∧
    loggingFellingSafetyDistanceMet 20 39 = false ∧
    govSecurityInspectorTrainingMet 40 8 = true ∧
    govSecurityInspectorTrainingMet 39 8 = false ∧
    regulatoryImpactCouncilValid 6 3 = true ∧
    regulatoryImpactCouncilValid 7 3 = false ∧
    economicCouncilSizeValid 15 = true ∧
    economicCouncilSizeValid 9 = false ∧
    governmentEmbossSealDiameterMm = 80 := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Decrees.ValtioneuvostoJaEduskuntaAsetukset
