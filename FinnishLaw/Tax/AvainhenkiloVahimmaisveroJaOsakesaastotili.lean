import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Foreign Key Employee Tax, Global Minimum Tax (Pillar Two), Equity Savings Account & Incomes Register (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2021–2026)
1. Laki ulkomailta tulevan palkansaajan lähdeverosta (1551/1995, Avainhenkilölaki): `1995/1551/fin@20261001` (2–3 §: salary ≥ **5,800 €/mo**, non-resident for 5 prior years; **25%** flat source tax reform vs prior **32%**)
2. Laki eräiden juomapakkausten valmisteverosta (1037/2004): `2004/1037/fin@20251467` (5–6 §: **51 cents/litre**; exempt if in functioning deposit-return system)
3. Laki suurten konsernien vähimmäisverosta (1308/2023, OECD Pillar Two): `2023/1308/fin@20260187` (1:2 §: applies to MNE/domestic groups with consolidated revenue ≥ **750,000,000 €** in ≥2 of 4 preceding years; 15% global minimum ETR)
4. Laki tulotietojärjestelmästä (53/2018, Tulorekisteri): `2018/53/fin@20261190` (12 §: employer reporting deadline **5 calendar days** after payday)
5. Laki varojen arvostamisesta verotuksessa (1142/2005): `2005/1142/fin@20260725`
6. Apteekkiverolaki (770/2016): `2016/770/fin@20251427`
7. Laki Euroopan talousalueella sijaitsevan tytäryhtiön lopullisen tappion konsernivähennyksestä (1198/2020): `2020/1198/fin@20211145`
8. Laki raportoitavista järjestelyistä verotuksen alalla (1559/2019, DAC6): `2019/1559/fin@20251045`
9. Laki maataloudessa käytettyjen eräiden energiatuotteiden valmisteveron palautuksesta (603/2006): `2006/603/fin@20260701`
10. Laki osakesäästötilistä (680/2019): `2019/680/fin@20231181` (5 §: Equity Savings Account maximum total cash contribution cap **100,000 €**)
-/

namespace FinnishLaw.Tax.AvainhenkiloVahimmaisveroJaOsakesaastotili

open FinnishLaw.Core

/-- Avainhenkilölaki (1551/1995) 2–3 § (2026 reform): Foreign specialist earning ≥ 5,800 €/mo
    (580,000 cents) who was not generally tax-resident in Finland in the 5 preceding calendar
    years pays a flat final source tax (25% post-reform, 32% prior). -/
def foreignKeyEmployeeEligible (monthlyCashSalaryCents : NatCents) (wasResidentInPrior5Years : Bool) : Bool :=
  decide (monthlyCashSalaryCents ≥ 580_000) && !wasResidentInPrior5Years

def keyEmployeeSourceTaxCents (monthlyWageCents : NatCents) (isPost2026Rate25Pct : Bool) : NatCents :=
  let rate := if isPost2026Rate25Pct then 25 else 32
  (monthlyWageCents * rate) / 100

/-- Juomapakkausverolaki (1037/2004) 5–6 §: 51 cents per litre of packaged beverage,
    exempt (0 cents) if enrolled in an approved Finnish deposit-return system (PALPA). -/
def beverageContainerTaxCents (litres : Nat) (inDepositReturnSystem : Bool) : NatCents :=
  if inDepositReturnSystem then 0 else litres * 51

/-- Vähimmäisverolaki (1308/2023, Pillar Two) 1:2 §: Global 15% minimum tax applies to
    groups with consolidated annual revenues ≥ 750 M€ in at least 2 of the 4 prior fiscal years. -/
def pillarTwoMinimumTaxApplies (yearsMeeting750MEurInLast4 : Nat) : Bool :=
  decide (yearsMeeting750MEurInLast4 ≥ 2)

/-- Laki osakesäästötilistä (680/2019) 5 §: Maximum cumulative cash deposits into an
    individual's Finnish Equity Savings Account (*osakesäästötili*) is 100,000 € (10,000,000 cents). -/
def equitySavingsDepositPermitted (existingNetDepositsCents newDepositCents : NatCents) : Bool :=
  decide (existingNetDepositsCents + newDepositCents ≤ 10_000_000)

/-- Laki tulotietojärjestelmästä (53/2018) 12 §: Standard employer Incomes Register report
    must be filed no later than the 5th calendar day after the payment date. -/
def incomesRegisterReportTimely (calendarDaysAfterPayday : Nat) : Bool :=
  decide (calendarDaysAfterPayday ≤ 5)

theorem key_employee_reform_and_container_deposit_exemption (w l : Nat) :
    keyEmployeeSourceTaxCents w true ≤ keyEmployeeSourceTaxCents w false ∧
    beverageContainerTaxCents l true = 0 ∧
    pillarTwoMinimumTaxApplies 2 = true ∧
    equitySavingsDepositPermitted 8_000_000 2_000_000 = true ∧
    equitySavingsDepositPermitted 8_000_000 2_000_001 = false ∧
    incomesRegisterReportTimely 5 = true := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl⟩
  unfold keyEmployeeSourceTaxCents
  dsimp only [NatCents]
  simp only [Bool.false_eq_true, ↓reduceIte]
  omega

end FinnishLaw.Tax.AvainhenkiloVahimmaisveroJaOsakesaastotili
