import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Yle Tax, Insurance Premium Tax, Interest Withholding, Group Contribution & International Tax (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2020–2026)
1. Laki yleisradioverosta (484/2012): `2012/484/fin@20240920` (2 § L 920/2024 eff. 1.1.2025: 2.5% above 15,150 €, cap 160 €; 3 § corporate: 140 € + 0.35% above 50,000 €, cap 3,000 €)
2. Laki eräistä vakuutusmaksuista suoritettavasta verosta (664/1966): `1966/664/fin@20240463` (3 §: **25.5%** tax on net insurance premiums!)
3. Tonnistoverolaki (476/2002): `2002/476/fin@20260299` (5 §: 10-calendar-year tonnage tax period)
4. Laki korkotulon lähdeverosta (1341/1990): `1990/1341/fin@20260988` (6 §: **30%** final withholding tax, rounded down to full 10 cents)
5. Laki konserniavustuksesta verotuksessa (825/1986): `1986/825/fin@20201190` (3 § & 7 §: ≥90% domestic group ownership for full tax year)
6. Laki ulkomaisten väliyhteisöjen osakkaiden verotuksesta (1217/1994): `1994/1217/fin@20231310` (2 § CFC control threshold ≥25% votes/capital/profit share; 3 § EEA genuine economic activity carve-out)
7. Laki kansainvälisen kaksinkertaisen verotuksen poistamisesta (1552/1995): `1995/1552/fin@20261009` (3–5 § foreign tax credit capped at domestic tax on foreign income; 5-year carryforward of unused credit)
8. Laki Verohallinnosta (503/2010): `2010/503/fin@20250385`
9. Laki veronumerosta ja veronumerorekisteristä (473/2021): `2021/473/fin@`
10. Laki Harmaan talouden selvitysyksiköstä (1207/2010): `2010/1207/fin@20260615`
-/

namespace FinnishLaw.Tax.YleVakuutusKonserniJaKansainvalinenVero

open FinnishLaw.Core

/-- Laki yleisradioverosta (484/2012) 2 § (L 920/2024, eff. 1.1.2025):
    Individual resident aged ≥18 pays 2.5% of net earned + capital income exceeding 15,150 €,
    capped at 160 € (16,000 cents). -/
def individualYleTaxCents (ageAtYearEnd : Nat) (incomeCents : NatCents) : NatCents :=
  if ageAtYearEnd < 18 then 0
  else if incomeCents ≤ 1_515_000 then 0
  else min 16_000 (((incomeCents - 1_515_000) * 25) / 1000)

/-- Laki yleisradioverosta (484/2012) 3 §:
    Corporate entity with taxable income ≥ 50,000 € pays 140 € + 0.35% of excess above 50,000 €,
    capped at 3,000 € (300,000 cents). -/
def corporateYleTaxCents (taxableIncomeCents : NatCents) : NatCents :=
  if taxableIncomeCents < 5_000_000 then 0
  else min 300_000 (14_000 + ((taxableIncomeCents - 5_000_000) * 35) / 10_000)

/-- Laki eräistä vakuutusmaksuista suoritettavasta verosta (664/1966) 3 §:
    Insurance premium tax is **25.5%** (255/1000) of the tax-exclusive premium. -/
def insurancePremiumTaxCents (netPremiumCents : NatCents) : NatCents :=
  (netPremiumCents * 255) / 1000

/-- Laki korkotulon lähdeverosta (1341/1990) 6 §:
    30% final withholding tax on domestic deposit/bond interest, rounded down to full 10 cents. -/
def interestWithholdingTaxCents (interestCents : NatCents) : NatCents :=
  (((interestCents * 30) / 100) / 10) * 10

/-- Konserniavustuslaki (825/1986) 3 § & 7 §: Tax-deductible group contribution requires
    ≥90% ownership (9000 bps) between domestic corporations throughout the entire tax year. -/
def groupContributionEligible (ownershipBps : Nat) (heldFullTaxYear sameAccountingPeriodEnd : Bool) : Bool :=
  decide (ownershipBps ≥ 9000) && heldFullTaxYear && sameAccountingPeriodEnd

/-- Väliyhteisölaki (1217/1994) 2–3 §: CFC control threshold ≥25% (2500 bps), with EEA
    substantive economic activity exemption. -/
def cfcTaxableInFinland (controlShareBps : Nat) (isLowTaxJurisdiction eeaGenuineActivity : Bool) : Bool :=
  decide (controlShareBps ≥ 2500) && isLowTaxJurisdiction && !eeaGenuineActivity

/-- Menetelmälaki (1552/1995) 4–5 §: Foreign tax credit is capped at the Finnish tax attributable
    to the foreign income; any excess carries forward up to 5 tax years. -/
def foreignTaxCreditCents (foreignTaxPaidCents finnishTaxOnForeignIncomeCents : NatCents) : NatCents :=
  min foreignTaxPaidCents finnishTaxOnForeignIncomeCents

def unusedForeignTaxCreditCarryforwardYears : Nat := 5

theorem yle_tax_caps_and_withholding_bounds (age inc corpInc intCents fTax fiTax : Nat) :
    individualYleTaxCents age inc ≤ 16_000 ∧
    corporateYleTaxCents corpInc ≤ 300_000 ∧
    interestWithholdingTaxCents intCents % 10 = 0 ∧
    foreignTaxCreditCents fTax fiTax ≤ fiTax := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold individualYleTaxCents
    dsimp only [NatCents]
    repeat (first | split | omega)
  · unfold corporateYleTaxCents
    dsimp only [NatCents]
    repeat (first | split | omega)
  · unfold interestWithholdingTaxCents
    dsimp only [NatCents]
    omega
  · unfold foreignTaxCreditCents
    dsimp only [NatCents]
    omega

end FinnishLaw.Tax.YleVakuutusKonserniJaKansainvalinenVero
