import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# State Governance, Budget, Charges, Grants, Audit Office, Residency, ID Cards & Conditional Fines (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2022–2026!)
1. Laki valtioneuvostosta (175/2003): `2003/175/fin@20260150`
2. Laki valtion talousarviosta (423/1988): `1988/423/fin@20261183`
3. Valtion maksuperustelaki (150/1992): `1992/150/fin@20220427` (cost-price *omakustannusarvo* principle for public-law performances)
4. Valtionavustuslaki (688/2001): `2001/688/fin@20260938` (mandatory clawback on false info/misuse)
5. Laki valtiontalouden tarkastusvirastosta (676/2000): `2000/676/fin@20251442`
6. Kotikuntalaki (201/1994): `1994/201/fin@20231218` (municipality of residence & ≥ 1-yr stay rule)
7. Henkilökorttilaki (663/2016): `2016/663/fin@20260823` (17 § travel-right refusal when ≥ 1-yr offence suspected)
8. Kuntarakennelaki (1698/2009): `2009/1698/fin@20241072`
9. Laki valtion liikelaitoksista (1062/2010): `2010/1062/fin@20261186`
10. Uhkasakkolaki (1113/1990): `1990/1113/fin@20250431` (6 & 8 § fixed vs running conditional fine *juokseva uhkasakko*)
-/

namespace FinnishLaw.Administrative.ValtioneuvostoTalousJaHallinto

open FinnishLaw.Core

/-- Valtion maksuperustelaki 6 §: Public-law performance fee must match production cost
    (*omakustannusarvo*) absent special statutory exception. -/
def compliesWithCostPricePrinciple (feeCents productionCostCents : NatCents) (hasStatutoryException : Bool) : Bool :=
  hasStatutoryException || feeCents ≤ productionCostCents

/-- Uhkasakkolaki 6 §: Total payable conditional fine (*juokseva uhkasakko*) = fixed base +
    `additionalPerPeriod × nonCompliantPeriods`. -/
def runningConditionalFineCents
    (fixedBaseCents additionalPerPeriodCents : NatCents)
    (nonCompliantPeriods : Nat) : NatCents :=
  fixedBaseCents + additionalPerPeriodCents * nonCompliantPeriods

/-- Henkilökorttilaki 17 §: Travel-valid Finnish ID card may be refused if the citizen is
    probably suspected of an offence carrying ≥ 12 months imprisonment. -/
def mayRefuseTravelIDCard (probableSuspectOfOffence : Bool) (offenceMaxPrisonMonths : Nat) : Bool :=
  probableSuspectOfOffence && offenceMaxPrisonMonths ≥ 12

/-- Kotikuntalaki 4 §: Foreign national moving to Finland generally acquires a Finnish municipality
    of residence when intending permanent stay (or ≥ 1 year continuous residence permit). -/
def acquiresMunicipalityOfResidence (intendedStayMonths : Nat) (hasResidenceRight : Bool) : Bool :=
  hasResidenceRight && intendedStayMonths ≥ 12

theorem state_admin_conditional_fine_and_id_verified (base add p₁ p₂ : Nat) (h : p₁ ≤ p₂) :
    runningConditionalFineCents base add p₁ ≤ runningConditionalFineCents base add p₂ ∧
    mayRefuseTravelIDCard true 12 = true ∧
    mayRefuseTravelIDCard true 6 = false ∧
    acquiresMunicipalityOfResidence 12 true = true := by
  refine ⟨?_, rfl, rfl, rfl⟩
  unfold runningConditionalFineCents
  dsimp only [NatCents]
  have hmul : add * p₁ ≤ add * p₂ := Nat.mul_le_mul_left add h
  omega

end FinnishLaw.Administrative.ValtioneuvostoTalousJaHallinto
