import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Real Estate, Car, Vehicle, Excise & Tax Prepayment Acts (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2026!)
1. Kiinteistöverolaki (654/1992): `1992/654/fin@20261008`
   - 12 §: Municipal permanent-residence building tax rate bounded to **0.41% .. 1.00%** (`41..100 bps`),
     applicable when ≥ **50%** of apartment floor area is used for permanent housing.
2. Autoverolaki (777/2020): `2020/777/fin@20261081`
   - 10 §: CO₂-based car tax rate — zero-emission BEV (0 g/km) carries **0%** car tax!
3. Ajoneuvoverolaki (1281/2003): `2003/1281/fin@20261082`
   - 11 §: Driving-power tax (*käyttövoimavero*) applies to non-petrol passenger cars (diesel = **5.5 c/day**
     per started 100 kg of gross weight; petrol-only passenger car = 0!).
4. Valmisteverotuslaki (182/2010): `2010/182/fin@20260586`
   - 72 §: EU traveller excise exemption applies ONLY when goods are acquired in another EU state
     for personal use AND personally carried into Finland!
5. Ennakkoperintälaki (1118/1996): `1996/1118/fin@20261174`
   - 9 & 25 §: Payer of non-wage work compensation (*työkorvaus*) MUST withhold tax unless the
     recipient is registered in the Tax Administration's Prepayment Register (*ennakkoperintärekisteri*)!
-/

namespace FinnishLaw.Tax.KiinteistoAutoJaValmistevero

open FinnishLaw.Core

/-! ## 1. Kiinteistöverolaki (654/1992, 12 §) -/

/-- Kiinteistöverolaki 12 §: Municipal permanent-residence building tax rate (in bps) is lawful
    iff `41 ≤ rateBps ≤ 100` (0.41% .. 1.00%). -/
def isLawfulPermanentResidenceTaxRateBps (rateBps : BasisPoints) : Bool :=
  41 ≤ rateBps && rateBps ≤ 100

/-- Kiinteistöverolaki 12 § 2 mom.: Building qualifies as permanent residential iff at least 50%
    of its apartment floor area is used for permanent living (`2 * resArea ≥ totalArea`). -/
def qualifiesAsPermanentResidentialBuilding (residentialSqm totalSqm : Nat) : Bool :=
  totalSqm > 0 && 2 * residentialSqm ≥ totalSqm

/-! ## 2. Autoverolaki (777/2020, 10 §) & Ajoneuvoverolaki (1281/2003, 11 §) -/

/-- Autoverolaki 10 §: Zero-emission (0 g/km CO₂) passenger car pays 0 € Finnish car tax. -/
def isZeroEmissionCarTaxExempt (co2GramsPerKm : Nat) : Bool :=
  co2GramsPerKm == 0

/-- Ajoneuvoverolaki 11 § 1 mom. 1 k.: Daily diesel passenger-car driving-power tax in tenths
    of a cent (`55` = 5.5 c/day per started 100 kg of gross mass); petrol cars pay 0. -/
def dieselDailyDrivingPowerTaxTenthsCent (isPetrolOnly : Bool) (grossMassKg : Nat) : Nat :=
  if isPetrolOnly || grossMassKg == 0 then 0
  else ((grossMassKg + 99) / 100) * 55

/-! ## 3. Valmisteverotuslaki (182/2010, 72 §) & Ennakkoperintälaki (1118/1996, 25 §) -/

/-- Valmisteverotuslaki 72 §: Excise-free EU traveller import requires ALL 3 conditions:
    released for consumption in another EU state, for own personal use, AND self-transported! -/
def isExciseFreeEUTravellerImport
    (releasedInOtherEUState : Bool)
    (forOwnPersonalUse : Bool)
    (personallyTransportedByTraveller : Bool) : Bool :=
  releasedInOtherEUState && forOwnPersonalUse && personallyTransportedByTraveller

/-- Ennakkoperintälaki 25 §: Payer of non-wage work/service compensation (*työkorvaus*) must
    withhold advance tax iff the contractor is NOT in the Prepayment Register. -/
def mustWithholdOnWorkCompensation (recipientInPrepaymentRegister : Bool) : Bool :=
  !recipientInPrepaymentRegister

/-! ## Formal Property, Vehicle, Excise & Withholding Tax Theorems -/

/-- Kiinteistöverolaki 12 §: Rate of 0.40% (40 bps) or 1.01% (101 bps) is unlawful; 0.41%..1.00% lawful. -/
theorem permanent_residence_tax_bounds :
    isLawfulPermanentResidenceTaxRateBps 40 = false ∧
    isLawfulPermanentResidenceTaxRateBps 41 = true ∧
    isLawfulPermanentResidenceTaxRateBps 100 = true ∧
    isLawfulPermanentResidenceTaxRateBps 101 = false := by
  decide

/-- Ajoneuvoverolaki 11 §: Petrol-only passenger cars ALWAYS pay 0 driving-power tax, and a
    1,850 kg diesel car pays for 19 started 100 kg blocks (`19 × 5.5 c = 104.5 c/day`)! -/
theorem driving_power_tax_petrol_zero_and_diesel_example (mass : Nat) :
    dieselDailyDrivingPowerTaxTenthsCent true mass = 0 ∧
    dieselDailyDrivingPowerTaxTenthsCent false 1850 = 1045 := by
  constructor
  · unfold dieselDailyDrivingPowerTaxTenthsCent
    simp
  · decide

/-- Valmisteverotuslaki 72 §: Ordering excise goods online from another EU state via courier
    (not personally carried) NEVER qualifies for the 72 § traveller exemption! -/
theorem courier_delivery_never_traveller_exempt (eu own : Bool) :
    isExciseFreeEUTravellerImport eu own false = false := by
  unfold isExciseFreeEUTravellerImport
  simp

/-- Ennakkoperintälaki 25 §: Prepayment-registered contractor exempts payer from withholding. -/
theorem prepayment_register_exempts_withholding :
    mustWithholdOnWorkCompensation true = false ∧
    mustWithholdOnWorkCompensation false = true := by
  decide

end FinnishLaw.Tax.KiinteistoAutoJaValmistevero
