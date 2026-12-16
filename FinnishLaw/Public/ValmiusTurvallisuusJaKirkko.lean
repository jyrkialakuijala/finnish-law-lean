import FinnishLaw.Core.Provenance

/-!
# Emergency Powers, State of Defence, Military Intelligence, 112 ERC & Church Act (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2024–2026!)
1. Valmiuslaki (1552/2011): `2011/1552/fin@20250571` (6 & 10 § joint Government + President finding, max 6 mo commissioning decree, parliamentary ex-post review)
2. Puolustustilalaki (1083/1991): `1991/1083/fin@20260117` (2 § subsidiarity: ONLY if Valmiuslaki powers are insufficient!)
3. Laki sotilastiedustelusta (590/2019): `2019/590/fin@20260169` (20 § NATO/EU/partner non-personal intelligence exchange)
4. Laki hätäkeskustoiminnasta (692/2010): `2010/692/fin@20260528` (4 § nationwide 112 emergency reception & priority)
5. Kirkkolaki (652/2023): `2023/652/fin@20240216` (2:1 § parish union mandatory when ≥ 2 parishes share one municipality)
-/

namespace FinnishLaw.Public.ValmiusTurvallisuusJaKirkko

open FinnishLaw.Core

/-! ## 1. Valmiuslaki (1552/2011, 6 & 10 §) & Puolustustilalaki (1083/1991, 2 §) -/

/-- Valmiuslaki 6 §: A commissioning decree (*käyttöönottoasetus*) is lawful iff Government
    and President jointly determine emergency conditions AND duration ≤ 6 months! -/
def isEmergencyCommissioningDecreeValid
    (jointGovernmentAndPresidentFinding : Bool)
    (durationMonths : Nat) : Bool :=
  jointGovernmentAndPresidentFinding && 1 ≤ durationMonths && durationMonths ≤ 6

/-- Puolustustilalaki 2 §: State of Defence (*puolustustila*) is strictly subsidiary — it may
    be invoked ONLY when Emergency Powers Act (Valmiuslaki) authorities are insufficient! -/
def mayInvokeStateOfDefence
    (presidentialDecreeIssued : Bool)
    (valmiuslakiPowersSufficient : Bool) : Bool :=
  presidentialDecreeIssued && !valmiuslakiPowersSufficient

/-! ## 2. Military Intelligence (590/2019), 112 ERC (692/2010) & Church Act (652/2023) -/

/-- Sotilastiedustelulaki 20 §: Non-personal intelligence sharing with NATO/EU/allied services
    is lawful when necessary for national security / statutory duties. -/
def mayShareNonPersonalMilitaryIntel (necessaryForNationalSecurity : Bool) : Bool :=
  necessaryForNationalSecurity

/-- Hätäkeskuslaki 4 §: Non-urgent support tasks may be performed by ERC ONLY if they cause
    no manifest harm to core 112 emergency operations. -/
def mayERCPerformNonUrgentSupport (causesManifestHarmTo112 : Bool) : Bool :=
  !causesManifestHarmTo112

/-- Kirkkolaki 2 luku 1 §: Parishes located in the same municipality MUST form a parish union
    (*seurakuntayhtymä*) whenever there are ≥ 2 parishes in that municipality. -/
def mustFormParishUnion (parishesInMunicipality : Nat) : Bool :=
  parishesInMunicipality ≥ 2

/-! ## Formal National Security & Emergency Law Theorems -/

/-- Valmiuslaki 6 §: Any commissioning decree exceeding 6 months OR lacking joint Government +
    President determination is unlawful. -/
theorem emergency_decree_max_6_months (m : Nat) (h : m > 6) :
    isEmergencyCommissioningDecreeValid true m = false ∧
    isEmergencyCommissioningDecreeValid false 3 = false := by
  constructor
  · unfold isEmergencyCommissioningDecreeValid
    have hnot : ¬ (m ≤ 6) := by omega
    simp [hnot]
  · rfl

/-- Puolustustilalaki 2 §: Whenever Valmiuslaki powers suffice, State of Defence is strictly barred. -/
theorem state_of_defence_strictly_subsidiary (decree : Bool) :
    mayInvokeStateOfDefence decree true = false := by
  unfold mayInvokeStateOfDefence
  simp

end FinnishLaw.Public.ValmiusTurvallisuusJaKirkko
