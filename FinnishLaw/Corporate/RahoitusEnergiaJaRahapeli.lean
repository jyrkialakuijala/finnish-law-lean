import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Luottolaitoslaki (610/2014), Sähkömarkkinalaki (588/2013) & Arpajaislaki (1047/2001)
Credit Institutions Act (Mortgage LTV Cap), Electricity Market Act (Outage Compensation) & Lotteries Act

Sources: Finlex Open Data consolidated statutes (2026!)
1. Laki luottolaitostoiminnasta (610/2014, LLL): `2014/610/fin@20260714`
   - 15 luku 11 §: Statutory housing-loan LTV ceiling (*enimmäisluototussuhde* / *lainakatto*):
     - General housing loan: max **90%** of collateral fair value (personal guarantees excluded!)
     - First-home buyer (*ensiasunto*): max **95%** of collateral fair value
     - FIN-FSA (*Finanssivalvonta*) may tighten both caps by up to **10 percentage points**.
2. Sähkömarkkinalaki (588/2013): `2013/588/fin@20260548`
   - 100 §: Automatic statutory standard compensation (*vakiokorvaus*) for continuous electricity outage
     as a percentage of annual network service fee (*vuotuinen siirtopalvelumaksu*):
     - 12–23h: **10%** | 24–47h: **25%** | 48–71h: **50%**
     - 72–119h: **100%** | 120–287h: **150%** | ≥ 288h: **200%**
     - Calendar-year cap: `min (200% of annual network fee) (2,000 €)`!
3. Arpajaislaki (1047/2001): `2001/1047/fin@20261095`
   - 14 & 14 a §: Strict **18-year** age limit for gambling, mandatory player identification, and
     strictly **one personal gaming account** per player.
-/

namespace FinnishLaw.Corporate.RahoitusEnergiaJaRahapeli

open FinnishLaw.Core

/-! ## Part I: Laki luottolaitostoiminnasta (610/2014, 15 luku 11 §) — Mortgage LTV Cap -/

/-- LLL 15 luku 11 §: Statutory base LTV cap in percent (95% first-home, 90% other),
    reduced by any FIN-FSA macroprudential tightening `finFsaTighteningPct` (0..10 pp). -/
def effectiveMortgageLTVCapPct
    (isFirstHomeBuyer : Bool)
    (finFsaTighteningPct : Nat := 0) : Nat :=
  let base := if isFirstHomeBuyer then 95 else 90
  let tighten := min finFsaTighteningPct 10
  base - tighten

/-- Maximum lawful housing loan in Euro cents given real collateral fair value
    (note: LLL 15:11 § 2 mom. excludes personal guarantees from collateral!). -/
def maxLawfulHousingLoanCents
    (realCollateralFairValueCents : NatCents)
    (isFirstHomeBuyer : Bool)
    (finFsaTighteningPct : Nat := 0) : NatCents :=
  (realCollateralFairValueCents * effectiveMortgageLTVCapPct isFirstHomeBuyer finFsaTighteningPct) / 100

/-! ## Part II: Sähkömarkkinalaki (588/2013, 100 §) — Electricity Outage Compensation -/

/-- Sähkömarkkinalaki 100 § 2 mom.: Standard compensation percentage of annual network fee
    by continuous outage duration in hours. -/
def outageCompensationPct (outageHours : Nat) : Nat :=
  if outageHours < 12 then 0
  else if outageHours < 24 then 10
  else if outageHours < 48 then 25
  else if outageHours < 72 then 50
  else if outageHours < 120 then 100
  else if outageHours < 288 then 150
  else 200

/-- Sähkömarkkinalaki 100 § 2–3 mom.: Standard compensation in Euro cents, capped at the
    calendar-year statutory ceiling of `min (200% × annualFee) (2,000 €)`. -/
def electricityOutageCompensationCents
    (annualNetworkFeeCents : NatCents)
    (outageHours : Nat) : NatCents :=
  let raw := (annualNetworkFeeCents * outageCompensationPct outageHours) / 100
  min raw (euros 2000)

/-! ## Part III: Arpajaislaki (1047/2001, 14 & 14 a §) — Gambling Age & Identification -/

def mayPlayGamblingGame
    (playerAgeYears : Nat)
    (isIdentifiedRegisteredPlayer : Bool) : Bool :=
  playerAgeYears ≥ 18 && isIdentifiedRegisteredPlayer

/-! ## Formal Banking, Energy & Gambling Law Theorems -/

/-- LLL 15:11 §: Even under maximum FIN-FSA tightening (10 pp), first-home buyer LTV cap is ≥ 85%
    and general LTV cap is ≥ 80%, and first-home cap ALWAYS exceeds general cap by 5 pp. -/
theorem mortgage_ltv_cap_bounds_and_first_home_advantage (t : Nat) :
    effectiveMortgageLTVCapPct true t = effectiveMortgageLTVCapPct false t + 5 ∧
    80 ≤ effectiveMortgageLTVCapPct false t ∧
    effectiveMortgageLTVCapPct true t ≤ 95 := by
  unfold effectiveMortgageLTVCapPct
  simp only [↓reduceIte, Bool.false_eq_true]
  omega

/-- Sähkömarkkinalaki 100 §: Outage compensation percentage is monotonically non-decreasing in
    outage duration (`h₁ ≤ h₂ → pct h₁ ≤ pct h₂`), and payout NEVER exceeds 2,000 €! -/
theorem outage_compensation_monotone_and_capped (fee h₁ h₂ : Nat) (hle : h₁ ≤ h₂) :
    outageCompensationPct h₁ ≤ outageCompensationPct h₂ ∧
    electricityOutageCompensationCents fee h₁ ≤ euros 2000 := by
  constructor
  · unfold outageCompensationPct
    split <;> split <;> try omega
    all_goals (repeat (first | split | omega))
  · unfold electricityOutageCompensationCents
    dsimp only [NatCents]
    exact Nat.min_le_right _ (euros 2000)

/-- Arpajaislaki 14 & 14 a §: Both minors (< 18) and unidentified players are strictly barred
    from gambling games. -/
theorem minor_or_unidentified_barred_from_gambling (age : Nat) (id : Bool) :
    (age < 18 → mayPlayGamblingGame age id = false) ∧
    mayPlayGamblingGame age false = false := by
  constructor
  · intro h
    unfold mayPlayGamblingGame
    have hnot : ¬ (age ≥ 18) := by omega
    simp [hnot]
  · unfold mayPlayGamblingGame
    simp

end FinnishLaw.Corporate.RahoitusEnergiaJaRahapeli
