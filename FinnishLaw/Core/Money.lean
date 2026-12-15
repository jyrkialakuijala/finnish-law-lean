/-!
# Core Financial Arithmetic: Exact Euro Cents, Basis Points, and Tax Brackets

All monetary quantities in this formalization use exact integer arithmetic
(`EuroCents` = integer cents, `BasisPoints` = 1/100 of 1%, so `10000 = 100%`)
to avoid floating-point inaccuracy in statutory tax, interest, inheritance,
and criminal day-fine calculations.
-/

namespace FinnishLaw.Core

/-- Exact Euro amount represented in integer cents (1 € = 100 cents). -/
abbrev EuroCents := Int

/-- Non-negative Euro amount represented in natural-number cents (1 € = 100 cents). -/
abbrev NatCents := Nat

/-- Rate in basis points (1 bp = 0.01%, 100 bps = 1%, 10000 bps = 100%). -/
abbrev BasisPoints := Nat

/-- Construct Euro cents from whole euros. -/
def euros (e : Nat) : NatCents := e * 100

/-- Format cents as `"X.YY €"`. -/
def formatEuroCents (c : Int) : String :=
  let sign := if c < 0 then "-" else ""
  let absC := c.natAbs
  let whole := absC / 100
  let frac := absC % 100
  let fracStr := if frac < 10 then s!"0{frac}" else s!"{frac}"
  s!"{sign}{whole}.{fracStr} €"

/-- Exact floor-rounded percentage of `amount` at rate `bps` (basis points). -/
def applyBpsFloor (amount : Nat) (bps : BasisPoints) : Nat :=
  (amount * bps) / 10000

/-- Exact half-up rounded percentage of `amount` at rate `bps` (basis points). -/
def applyBpsHalfUp (amount : Nat) (bps : BasisPoints) : Nat :=
  (amount * bps + 5000) / 10000

/-- Round a rate in basis points UP to the nearest multiple of `step` basis points
    (e.g. `step = 50` for Korkolaki 12 § half-percentage-point upward rounding). -/
def roundUpToMultiple (val step : Nat) : Nat :=
  if step == 0 then val
  else ((val + step - 1) / step) * step

/-- Monotonicity of `applyBpsFloor` in the principal amount. -/
theorem applyBpsFloor_mono_amount {a b : Nat} (bps : BasisPoints) (h : a ≤ b) :
    applyBpsFloor a bps ≤ applyBpsFloor b bps := by
  unfold applyBpsFloor
  exact Nat.div_le_div_right (Nat.mul_le_mul_right bps h)

/-- Monotonicity of `applyBpsFloor` in the rate. -/
theorem applyBpsFloor_mono_rate (amount : Nat) {r₁ r₂ : BasisPoints} (h : r₁ ≤ r₂) :
    applyBpsFloor amount r₁ ≤ applyBpsFloor amount r₂ := by
  unfold applyBpsFloor
  exact Nat.div_le_div_right (Nat.mul_le_mul_left amount h)

/-- When a tax rate is ≤ 100% (`bps ≤ 10000`), the tax never exceeds the taxable amount. -/
theorem applyBpsFloor_le_self (amount : Nat) {bps : BasisPoints} (h : bps ≤ 10000) :
    applyBpsFloor amount bps ≤ amount := by
  unfold applyBpsFloor
  have hmul : amount * bps ≤ amount * 10000 := Nat.mul_le_mul_left amount h
  calc
    (amount * bps) / 10000 ≤ (amount * 10000) / 10000 := Nat.div_le_div_right hmul
    _ = amount := Nat.mul_div_cancel amount (by decide)

/-- Rounding up to a positive multiple always produces a value ≥ the input. -/
theorem roundUpToMultiple_ge (val step : Nat) (hstep : 0 < step) :
    val ≤ roundUpToMultiple val step := by
  unfold roundUpToMultiple
  have hne : (step == 0) = false := by
    cases step with
    | zero => exact absurd hstep (Nat.lt_irrefl 0)
    | succ k => rfl
  rw [hne]
  simp only [Bool.false_eq_true, ↓reduceIte]
  have hdiv : ((val + step - 1) / step) * step + (val + step - 1) % step = val + step - 1 := by
    rw [Nat.mul_comm]
    exact Nat.div_add_mod (val + step - 1) step
  have hmod : (val + step - 1) % step < step := Nat.mod_lt _ hstep
  omega

/-- Rounding up to a positive multiple is always divisible by `step`. -/
theorem roundUpToMultiple_dvd (val step : Nat) (hstep : 0 < step) :
    step ∣ roundUpToMultiple val step := by
  unfold roundUpToMultiple
  have hne : (step == 0) = false := by
    cases step with
    | zero => exact absurd hstep (Nat.lt_irrefl 0)
    | succ k => rfl
  rw [hne]
  simp only [Bool.false_eq_true, ↓reduceIte]
  exact Nat.dvd_mul_left step _

end FinnishLaw.Core
