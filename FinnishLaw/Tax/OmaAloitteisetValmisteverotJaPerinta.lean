import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Self-Assessed Tax Procedure (OVML), Tax Collection, Tax Publicity, Excises & Lottery Tax (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2022–2026!)
1. Laki oma-aloitteisten verojen verotusmenettelystä (768/2016, OVML): `2016/768/fin@20260283` (35 § late-filing fee; 37 § tax surcharge)
2. Veronkantolaki (11/2018): `2018/11/fin@20260284`
3. Laki verotustietojen julkisuudesta ja salassapidosta (1346/1999): `1999/1346/fin@20261012` (annual public income tax data!)
4. Laki veronlisäyksestä ja viivekorosta (1556/1995): `1995/1556/fin@20260291`
5. Laki alkoholi- ja alkoholijuomaverosta (1471/1994): `1994/1471/fin@20261097`
6. Laki tupakkaverosta (1470/1994): `1994/1470/fin@20261098`
7. Laki virvoitusjuomaverosta (1127/2010): `2010/1127/fin@20251466`
8. Laki sähkön ja eräiden polttoaineiden valmisteverosta (1260/1996): `1996/1260/fin@20260186` (Class I general vs Class II industrial electricity tax!)
9. Jäteverolaki (1126/2010): `2010/1126/fin@20220962` (landfill waste tax per tonne)
10. Arpajaisverolaki (552/1992): `1992/552/fin@20261007` (4 § 2026 reform L 14/2026: **12%** → **22%** eff. 1.7.2027!)
-/

namespace FinnishLaw.Tax.OmaAloitteisetValmisteverotJaPerinta

open FinnishLaw.Core

/-- Arpajaisverolaki 4 § (L 14/2026): Finnish gambling/lottery tax rate on gross gaming revenue:
    12% prior to 1.7.2027, rising to **22%** from 1.7.2027 (post-monopoly licence market reform!). -/
def lotteryTaxRatePct (isPostJuly2027Reform : Bool) : Nat :=
  if isPostJuly2027Reform then 22 else 12

def lotteryTaxCents (grossGamingRevenueCents : NatCents) (isPostJuly2027Reform : Bool) : NatCents :=
  (grossGamingRevenueCents * lotteryTaxRatePct isPostJuly2027Reform) / 100

/-- OVML 35 §: Daily late-filing penalty for self-assessed tax returns (3 €/day for days 1..45,
    capped at 135 € for the daily component). -/
def ovmlDailyLateFilingFeeEuros (daysLate : Nat) : Nat :=
  min daysLate 45 * 3

/-- Sähköverolaki (1260/1996): Industrial manufacturing/data-center/agriculture users qualify
    for lower Class II electricity excise rate; households/services pay Class I. -/
inductive ElectricityTaxClass | classIStandard | classIIIndustrial
  deriving DecidableEq, Repr, BEq

def electricityTaxClassFor (isManufacturingOrDataCenterOrFarming : Bool) : ElectricityTaxClass :=
  if isManufacturingOrDataCenterOrFarming then .classIIIndustrial else .classIStandard

theorem lottery_tax_2027_increase_and_ovml_cap (rev d : Nat) :
    lotteryTaxCents rev false ≤ lotteryTaxCents rev true ∧
    ovmlDailyLateFilingFeeEuros d ≤ 135 ∧
    lotteryTaxRatePct true = 22 ∧
    electricityTaxClassFor true = .classIIIndustrial := by
  refine ⟨?_, ?_, rfl, rfl⟩
  · unfold lotteryTaxCents lotteryTaxRatePct
    dsimp only [NatCents]
    simp only [Bool.false_eq_true, ↓reduceIte]
    omega
  · unfold ovmlDailyLateFilingFeeEuros
    omega

end FinnishLaw.Tax.OmaAloitteisetValmisteverotJaPerinta
