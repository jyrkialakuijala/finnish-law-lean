import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# ASP Home Savings Scheme, State Mortgage Guarantees, Housing Repair Grants & Vessel/Vehicle Mortgages (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2016–2026)
1. Laki Maanmittauslaitoksesta (1025/2018, MML): `2018/1025/fin@20260727`
2. Asuntosäästöpalkkiolaki (1634/1992, ASP-laki): `1992/1634/fin@20240986` (3 § saver age **18–44**, or 15–17 from own work earnings; 5 § ≥ **8 calendar quarters** saving & **10%** own-savings share)
3. Laki omistusasuntolainojen valtiontakauksesta (204/1996): `1996/204/fin@20240987` (5 § max **20%** of principal, **25%** for ASP interest-subsidy loans; absolute cap **60,000 €** per home)
4. Laki asuinrakennusten ja asuntojen korjausavustuksista (1087/2016): `2016/1087/fin@20250934` (2 § lift retrofits, accessibility, elderly/disabled home repairs; 5 § no double public subsidy)
5. Aluskiinnityslaki (211/1927): `1927/211/fin@20240153`
6. Autokiinnityslaki (810/1972): `1972/810/fin@20180944` (1–2 § mortgages on trucks, buses, trailers, tractors, heavy machinery; no simultaneous pledge/multiple-vehicle single mortgage)
7. Laki eräistä paloturvallisuuslaitteista (191/2024): `2024/191/fin@20240191`
8. Laki oman asunnon hankintaan myönnettävien lainojen korkotuesta (639/1982, ASP interest subsidy): `1982/639/fin@20240985`
9. Aravalaki (1189/1993): `1993/1189/fin@20241078`
10. Laki valtion asuntorahastosta (1144/1989): `1989/1144/fin@20241076`
-/

namespace FinnishLaw.Property.ASPValtiontakausKorjausavustusJaKiinnitys

open FinnishLaw.Core

/-- Asuntosäästöpalkkiolaki (1634/1992) 3 §: A person aged 18..44 (or 15..17 depositing
    from own work earnings) may open an ASP first-home savings account. -/
def aspSaverAgeEligible (ageYears : Nat) (depositsFromOwnWorkEarnings : Bool) : Bool :=
  (decide (18 ≤ ageYears ∧ ageYears < 45)) ||
  (decide (15 ≤ ageYears ∧ ageYears < 18) && depositsFromOwnWorkEarnings)

/-- Asuntosäästöpalkkiolaki (1634/1992) 5 §: ASP own-savings requirement is met when
    deposits have been made in at least 8 calendar quarters and total savings + interest
    equal at least 10% of the home purchase price. -/
def aspOwnSavingsRequirementMet (savedQuarters : Nat) (totalSavingsCents purchasePriceCents : NatCents) : Bool :=
  decide (savedQuarters ≥ 8 ∧ totalSavingsCents * 10 ≥ purchasePriceCents)

/-- Laki omistusasuntolainojen valtiontakauksesta (204/1996) 5 §:
    State guarantee covers up to 20% of mortgage principal (25% if ASP interest-subsidy loan),
    subject to an absolute statutory cap of **60,000 €** (6,000,000 cents) per home. -/
def maxStateMortgageGuaranteeCents (loanPrincipalCents : NatCents) (isAspInterestSubsidyLoan : Bool) : NatCents :=
  let pct := if isAspInterestSubsidyLoan then 25 else 20
  min 6_000_000 ((loanPrincipalCents * pct) / 100)

theorem asp_eligibility_and_state_guarantee_cap (loan : Nat) (isAsp : Bool) :
    aspSaverAgeEligible 25 false = true ∧
    aspSaverAgeEligible 45 false = false ∧
    aspSaverAgeEligible 16 true = true ∧
    aspOwnSavingsRequirementMet 8 3_000_000 30_000_000 = true ∧
    maxStateMortgageGuaranteeCents loan isAsp ≤ 6_000_000 ∧
    maxStateMortgageGuaranteeCents 20_000_000 true = 5_000_000 := by
  refine ⟨rfl, rfl, rfl, rfl, ?_, rfl⟩
  unfold maxStateMortgageGuaranteeCents
  dsimp only [NatCents]
  omega

end FinnishLaw.Property.ASPValtiontakausKorjausavustusJaKiinnitys
