import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Business Information (YTJ), Employee & University Inventions, Topographies & Banking Acts (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2013–2026)
1. Yritys- ja yhteisötietolaki (244/2001, YTJ): `2001/244/fin@20260935`
2. Eurooppaosuuskuntalaki (906/2006, SCE): `2006/906/fin@20250539`
3. Laki oikeudesta työntekijän tekemiin keksintöihin (656/1967): `1967/656/fin@20180618` (4–7 §: 4-month employer claim window; mandatory reasonable compensation)
4. Laki oikeudesta korkeakouluissa tehtäviin keksintöihin (369/2006): `2006/369/fin@20130103` (5–7 §: open vs contract research; 6-month claim window)
5. Laki yksinoikeudesta integroidun piirin piirimalliin (32/1991): `1991/32/fin@20160722` (5 §: 2-year registration filing deadline from first commercial distribution; 10 § reverse-engineering analysis exception)
6. Laki tekijänoikeuden yhteishallinnoinnista (1494/2016): `2016/1494/fin@`
7. Laki kaupanvahvistajista (573/2009): `2009/573/fin@20251375` (1–3 §, 6 § public purchase witness verification & notification to NLS + municipality)
8. Säästöpankkilaki (1502/2001): `2001/1502/fin@20260718`
9. Laki osuuspankeista ja muista osuuskuntamuotoisista luottolaitoksista (423/2013): `2013/423/fin@20260717`
10. Laki liikepankeista ja muista osakeyhtiömuotoisista luottolaitoksista (1501/2001): `2001/1501/fin@20260716`
-/

namespace FinnishLaw.Corporate.PankitKeksintoPiirimalliJaYTJ

open FinnishLaw.Core

/-- Työsuhdekeksintölaki (656/1967) 6 §: Employer must claim rights to an employee invention
    in writing within 4 months of receiving the employee's written disclosure. -/
def employerInventionClaimTimely (monthsSinceDisclosure : Nat) : Bool :=
  decide (monthsSinceDisclosure ≤ 4)

/-- Korkeakoulukeksintölaki (369/2006) 6–7 §:
    In contract research (sopimustutkimus), the university may claim rights within 6 months
    of the invention disclosure. In open research (avoin tutkimus), the university may only
    claim rights if the researcher has neither published nor notified intent to exploit
    within 6 months of disclosure. -/
inductive UniversityResearchType | openResearch | contractResearch
  deriving DecidableEq, Repr, BEq

def universityMayClaimInvention (rt : UniversityResearchType) (monthsSinceDisclosure : Nat)
    (researcherPublishedOrNotified : Bool) : Bool :=
  match rt with
  | .contractResearch => decide (monthsSinceDisclosure ≤ 6)
  | .openResearch => decide (monthsSinceDisclosure > 6) && !researcherPublishedOrNotified

/-- Piirimallilaki (32/1991) 5 §: Application for exclusive semiconductor topography right
    must be filed within 2 years (24 months) from first distribution to the public. -/
def circuitTopographyFilingTimely (monthsSinceFirstDistribution : Nat) : Bool :=
  decide (monthsSinceFirstDistribution ≤ 24)

/-- Banking sector corporate-form classification across the three Finnish bank statutes
    (1501/2001, 1502/2001, 423/2013). -/
inductive FinnishBankForm | commercialBankOyj | savingsBank | cooperativeBank
  deriving DecidableEq, Repr, BEq

def governingBankStatute (form : FinnishBankForm) : StatuteId :=
  match form with
  | .commercialBankOyj => Statutes.liikepankkilaki
  | .savingsBank => Statutes.saastopankkilaki
  | .cooperativeBank => Statutes.osuuspankkilaki

theorem invention_deadlines_and_topography_rule (m : Nat) :
    (employerInventionClaimTimely m = true → m ≤ 4) ∧
    universityMayClaimInvention .openResearch 5 false = false ∧
    universityMayClaimInvention .contractResearch 6 false = true ∧
    circuitTopographyFilingTimely 24 = true ∧
    circuitTopographyFilingTimely 25 = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  intro h
  unfold employerInventionClaimTimely at h
  simp only [decide_eq_true_eq] at h
  exact h

end FinnishLaw.Corporate.PankitKeksintoPiirimalliJaYTJ
