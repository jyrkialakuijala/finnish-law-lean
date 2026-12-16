import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Foreign Acquisition Screening, Real Estate Funds, Mutual Insurance Associations & Finnvera (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2018–2026)
1. Laki ulkomaalaisten yritysostojen seurannasta (172/2012): `2012/172/fin@20200682` (4–5 §: mandatory prior TEM confirmation for foreign acquisitions of defence/critical-security firms; voluntary notification for other sectors)
2. Kiinteistörahastolaki (1173/1997): `1997/1173/fin@20230600` (4 §, 15 § EEA real-estate investment diversification)
3. Vakuutusyhdistyslaki (1250/1987): `1987/1250/fin@20230604` (1:1 § caps: annual gross premiums ≤ **5 M€**, technical provisions ≤ **25 M€**, inward reinsurance ≤ **10%**)
4. Laki ulkomaisista vakuutusyhtiöistä (398/1995): `1995/398/fin@20260602`
5. Laki valtion erityisrahoitusyhtiöstä (443/1998, Finnvera): `1998/443/fin@20240620`
6. Laki valtion vientitakuista (422/2001): `2001/422/fin@20250246`
7. Laki Innovaatiorahoituskeskus Business Finlandista (1146/2017): `2017/1146/fin@20250149`
8. Laki arvo-osuustileistä (827/1991): `1991/827/fin@20250554`
9. Laki rahoitus- ja vakuutusryhmittymien valvonnasta (699/2004): `2004/699/fin@20250406`
10. Laki eurooppalaisesta taloudellisesta etuyhtymästä (1299/1994, EEIG): `1994/1299/fin@20160634`
-/

namespace FinnishLaw.Corporate.YritysostotKiinteistorahastoJaFinnvera

open FinnishLaw.Core

/-- Yritysostoseurantalaki (172/2012) 4–5 §: Foreign acquisition of a Finnish defence-sector
    or critical security supplier requires mandatory advance approval from the Ministry of
    Economic Affairs and Employment (TEM). -/
def mandatoryPriorForeignAcquisitionApproval (isForeignBuyer isDefenceOrCriticalSecurityTarget : Bool) : Bool :=
  isForeignBuyer && isDefenceOrCriticalSecurityTarget

/-- Vakuutusyhdistyslaki (1250/1987) 1:1 §: A Finnish mutual insurance association must stay
    within the statutory Solvency-II small-insurer thresholds: annual premium income ≤ 5 M€,
    technical provisions ≤ 25 M€, and inward reinsurance ≤ 10% of premiums/provisions. -/
def withinInsuranceAssociationThresholds (annualPremiumsEuros technicalProvisionsEuros inwardReinsuranceBps : Nat) : Bool :=
  decide (annualPremiumsEuros ≤ 5_000_000 ∧ technicalProvisionsEuros ≤ 25_000_000 ∧ inwardReinsuranceBps ≤ 1_000)

theorem foreign_acquisition_and_insurance_association_bounds (p t r : Nat) :
    mandatoryPriorForeignAcquisitionApproval true true = true ∧
    mandatoryPriorForeignAcquisitionApproval false true = false ∧
    (withinInsuranceAssociationThresholds p t r = true → p ≤ 5_000_000 ∧ t ≤ 25_000_000 ∧ r ≤ 1_000) ∧
    withinInsuranceAssociationThresholds 5_000_000 25_000_000 1_000 = true ∧
    withinInsuranceAssociationThresholds 5_000_001 25_000_000 1_000 = false := by
  refine ⟨rfl, rfl, ?_, rfl, rfl⟩
  intro h
  unfold withinInsuranceAssociationThresholds at h
  simp only [decide_eq_true_eq] at h
  exact h

end FinnishLaw.Corporate.YritysostotKiinteistorahastoJaFinnvera
