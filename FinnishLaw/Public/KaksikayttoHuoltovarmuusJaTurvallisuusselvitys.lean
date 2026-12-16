import FinnishLaw.Core.Provenance

/-!
# Dual-Use & Defence Exports, Security of Supply, Mandatory Reserves, Precious Metals & Security Clearances (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2020–2026)
1. Laki kaksikäyttötuotteiden vientivalvonnasta (500/2024): `2024/500/fin@` (4 § Foreign Ministry licensing authority, Customs enforcement; 12 § classification ruling)
2. Laki puolustustarvikkeiden viennistä (282/2012): `2012/282/fin@20250087`
3. Laki huoltovarmuuden turvaamisesta (1390/1992): `1992/1390/fin@20240768` (National Emergency Supply Agency / HVK)
4. Laki tuontipolttoaineiden velvoitevarastoinnista (1070/1994): `1994/1070/fin@20260205` (4 § coal plant reserve ≥ **3 months** average consumption)
5. Laki lääkkeiden velvoitevarastoinnista (979/2008): `2008/979/fin@20200554` (5–6 § mandatory pharmaceutical reserves: **10 months** antibiotics/IV fluids, **6 months** cardiovascular/critical drugs, **3 months** other essential groups)
6. Laki eräiden polttoaineiden kestävyyskriteereistä (393/2013): `2013/393/fin@20260549`
7. Laki jalometallituotteista (1029/2000): `2000/1029/fin@20260303` (3 § minimum fineness in parts per thousand: Gold ≥ **375‰**, Silver ≥ **800‰**, Platinum ≥ **500‰**, Palladium ≥ **500‰**; 4 § mandatory hallmarking)
8. Painelaitelaki (1144/2016): `2016/1144/fin@20260779`
9. Turvallisuusselvityslaki (726/2014): `2014/726/fin@20260951` (19–21 § & 36 § concise, standard, comprehensive personal & facility security clearances matched to TL I–IV classifications)
10. Laki siviilihenkilöiden osallistumisesta kriisinhallintaan (1287/2004): `2004/1287/fin@20221313`
-/

namespace FinnishLaw.Public.KaksikayttoHuoltovarmuusJaTurvallisuusselvitys

open FinnishLaw.Core

/-- Laki lääkkeiden velvoitevarastoinnista (979/2008) 5–6 §: Mandatory reserve stock
    expressed in months of average domestic consumption by statutory drug category. -/
inductive MandatoryDrugStockGroup
  | group1To2AntimicrobialsAndIvFluids   -- 10 months
  | group3To7CardioAndCritical           -- 6 months
  | group8To14OtherEssential             -- 3 months
  deriving DecidableEq, Repr, BEq

def mandatoryMedicineReserveMonths (g : MandatoryDrugStockGroup) : Nat :=
  match g with
  | .group1To2AntimicrobialsAndIvFluids => 10
  | .group3To7CardioAndCritical => 6
  | .group8To14OtherEssential => 3

/-- Laki jalometallituotteista (1029/2000) 3 §: Minimum pure-metal fineness (per mille, ‰)
    required to market or sell an article as a precious metal product in Finland. -/
inductive PreciousMetal | gold | silver | platinum | palladium
  deriving DecidableEq, Repr, BEq

def minPreciousMetalFinenessPerMille (m : PreciousMetal) : Nat :=
  match m with
  | .gold => 375
  | .silver => 800
  | .platinum => 500
  | .palladium => 500

def preciousMetalArticleCompliant (m : PreciousMetal) (finenessPerMille : Nat)
    (hasFinenessMark hasResponsibilityOrControlMark : Bool) : Bool :=
  decide (finenessPerMille ≥ minPreciousMetalFinenessPerMille m) &&
  hasFinenessMark && hasResponsibilityOrControlMark

/-- Turvallisuusselvityslaki (726/2014) 19–21 §: Minimum personal security clearance tier
    associated with non-incidental access to Finnish Security Classification levels TL I–IV. -/
inductive SecurityClearanceTier | concise | standard | comprehensive
  deriving DecidableEq, Repr, BEq

def requiredClearanceForClassificationLevel (tlLevel : Nat) : SecurityClearanceTier :=
  if tlLevel ≤ 2 then .comprehensive  -- TL I or TL II (20 §)
  else if tlLevel == 3 then .standard -- TL III non-incidental (19 §)
  else .concise                       -- TL IV / restricted access (21 §)

theorem medicine_reserves_precious_metals_and_clearance :
    mandatoryMedicineReserveMonths .group1To2AntimicrobialsAndIvFluids = 10 ∧
    mandatoryMedicineReserveMonths .group3To7CardioAndCritical = 6 ∧
    mandatoryMedicineReserveMonths .group8To14OtherEssential = 3 ∧
    preciousMetalArticleCompliant .gold 585 true true = true ∧
    preciousMetalArticleCompliant .silver 750 true true = false ∧
    requiredClearanceForClassificationLevel 1 = .comprehensive ∧
    requiredClearanceForClassificationLevel 3 = .standard := by
  decide

end FinnishLaw.Public.KaksikayttoHuoltovarmuusJaTurvallisuusselvitys
