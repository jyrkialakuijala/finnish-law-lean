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

/-! ## Explicit Rounding Modes, Exact Non-Negative Rationals, and Progressive Tax Schedules -/

/-- Explicit statutory rounding policy for integer division. -/
inductive RoundingMode where
  | floor   -- Round down toward zero
  | halfUp  -- Round half cents / units up
  | ceil    -- Round up away from zero
  deriving DecidableEq, Repr, BEq

/-- Exact integer division under an explicit `RoundingMode` (returns `0` if `den = 0`). -/
def divRound (num den : Nat) (mode : RoundingMode) : Nat :=
  if den == 0 then 0
  else
    match mode with
    | .floor  => num / den
    | .halfUp => (num + den / 2) / den
    | .ceil   => (num + den - 1) / den

theorem divRound_floor_le_halfUp (num den : Nat) :
    divRound num den .floor ≤ divRound num den .halfUp := by
  unfold divRound
  split
  · exact Nat.le_refl 0
  · exact Nat.div_le_div_right (Nat.le_add_right num (den / 2))

theorem divRound_halfUp_le_ceil (num den : Nat) :
    divRound num den .halfUp ≤ divRound num den .ceil := by
  unfold divRound
  split
  · exact Nat.le_refl 0
  · next hne =>
      have hpos : 0 < den := by
        cases den with
        | zero => simp at hne
        | succ k => exact Nat.succ_pos k
      exact Nat.div_le_div_right (by omega)

theorem divRound_floor_le_ceil (num den : Nat) :
    divRound num den .floor ≤ divRound num den .ceil :=
  Nat.le_trans (divRound_floor_le_halfUp num den) (divRound_halfUp_le_ceil num den)

/-- Exact non-negative rational number `num / (denSucc + 1)`.
    Because the denominator is stored as `denSucc + 1`, division by zero is
    unrepresentable by construction. Useful for exact multi-period interest accrual
    (Korkolaki) and exact inheritance share conservation (Perintökaari). -/
structure NonNegRat where
  num : Nat
  denSucc : Nat
  deriving DecidableEq, Repr, BEq

def NonNegRat.den (q : NonNegRat) : Nat := q.denSucc + 1

theorem NonNegRat.den_pos (q : NonNegRat) : 0 < q.den :=
  Nat.succ_pos q.denSucc

def NonNegRat.zero : NonNegRat := ⟨0, 0⟩
def NonNegRat.one : NonNegRat := ⟨1, 0⟩
def NonNegRat.ofNat (n : Nat) : NonNegRat := ⟨n, 0⟩

/-- Construct a `NonNegRat` from `num / den` given a proof that `0 < den`. -/
def NonNegRat.ofFraction (num den : Nat) (_h : 0 < den) : NonNegRat :=
  ⟨num, den - 1⟩

theorem NonNegRat.ofFraction_den (num den : Nat) (h : 0 < den) :
    (NonNegRat.ofFraction num den h).den = den := by
  unfold NonNegRat.ofFraction NonNegRat.den
  dsimp only
  omega

def NonNegRat.add (a b : NonNegRat) : NonNegRat :=
  ⟨a.num * b.den + b.num * a.den, a.den * b.den - 1⟩

def NonNegRat.mul (a b : NonNegRat) : NonNegRat :=
  ⟨a.num * b.num, a.den * b.den - 1⟩

def NonNegRat.le (a b : NonNegRat) : Prop :=
  a.num * b.den ≤ b.num * a.den

def NonNegRat.equiv (a b : NonNegRat) : Prop :=
  a.num * b.den = b.num * a.den

/-- Round an exact non-negative rational once at the end of a calculation. -/
def NonNegRat.toNat (q : NonNegRat) (mode : RoundingMode := .floor) : Nat :=
  divRound q.num q.den mode

/-- Exact sum of a list of non-negative rationals without intermediate truncation. -/
def NonNegRat.sum (qs : List NonNegRat) : NonNegRat :=
  qs.foldl NonNegRat.add NonNegRat.zero

theorem NonNegRat.add_den (a b : NonNegRat) :
    (a.add b).den = a.den * b.den := by
  unfold NonNegRat.add NonNegRat.den
  dsimp only
  have hpos : 0 < (a.denSucc + 1) * (b.denSucc + 1) :=
    Nat.mul_pos (Nat.succ_pos _) (Nat.succ_pos _)
  omega

theorem NonNegRat.mul_den (a b : NonNegRat) :
    (a.mul b).den = a.den * b.den := by
  unfold NonNegRat.mul NonNegRat.den
  dsimp only
  have hpos : 0 < (a.denSucc + 1) * (b.denSucc + 1) :=
    Nat.mul_pos (Nat.succ_pos _) (Nat.succ_pos _)
  omega

theorem NonNegRat.add_comm_equiv (a b : NonNegRat) :
    (a.add b).equiv (b.add a) := by
  unfold NonNegRat.equiv
  rw [NonNegRat.add_den, NonNegRat.add_den]
  unfold NonNegRat.add
  simp only [Nat.add_comm (a.num * b.den), Nat.mul_comm a.den b.den]

theorem NonNegRat.equiv_refl (a : NonNegRat) : a.equiv a := rfl

theorem NonNegRat.equiv_symm {a b : NonNegRat} (h : a.equiv b) : b.equiv a := h.symm

theorem NonNegRat.equiv_trans {a b c : NonNegRat} (hab : a.equiv b) (hbc : b.equiv c) :
    a.equiv c := by
  unfold NonNegRat.equiv at *
  have hbpos : 0 < b.den := b.den_pos
  have h1 : a.num * c.den * b.den = a.num * b.den * c.den := by
    rw [Nat.mul_assoc, Nat.mul_comm c.den b.den, ← Nat.mul_assoc]
  have h2 : c.num * a.den * b.den = c.num * b.den * a.den := by
    rw [Nat.mul_assoc, Nat.mul_comm a.den b.den, ← Nat.mul_assoc]
  have h3 : a.num * b.den * c.den = b.num * a.den * c.den := by rw [hab]
  have h4 : b.num * a.den * c.den = b.num * c.den * a.den := by
    rw [Nat.mul_assoc, Nat.mul_comm a.den c.den, ← Nat.mul_assoc]
  have h5 : b.num * c.den * a.den = c.num * b.den * a.den := by rw [hbc]
  have heq : a.num * c.den * b.den = c.num * a.den * b.den := by
    calc
      a.num * c.den * b.den = a.num * b.den * c.den := h1
      _ = b.num * a.den * c.den := h3
      _ = b.num * c.den * a.den := h4
      _ = c.num * b.den * a.den := h5
      _ = c.num * a.den * b.den := h2.symm
  exact Nat.eq_of_mul_eq_mul_right hbpos heq

theorem NonNegRat.le_add_right (a b : NonNegRat) : a.le (a.add b) := by
  unfold NonNegRat.le
  rw [NonNegRat.add_den]
  unfold NonNegRat.add
  have h : a.num * (a.den * b.den) = a.num * b.den * a.den := by
    rw [Nat.mul_comm a.den b.den, ← Nat.mul_assoc]
  rw [h, Nat.add_mul]
  exact Nat.le_add_right _ _

/-- A single upper bracket in a progressive piecewise-linear tax schedule
    (such as Finland's annual *tuloveroasteikko*). -/
structure TaxBracket where
  lowerBound : NatCents
  baseTax : NatCents
  marginalRateBps : BasisPoints
  deriving DecidableEq, Repr, BEq

/-- First-class progressive tax schedule: a base marginal rate starting at `0` followed by
    ascending `upperBrackets`. Both total tax and marginal rate are derived from this single
    source of truth. -/
structure ProgressiveSchedule where
  firstRateBps : BasisPoints
  upperBrackets : List TaxBracket
  deriving DecidableEq, Repr, BEq

/-- Recursive evaluator for progressive tax brackets (exact cents via floor division). -/
def evalBracketsAux (lower base rate : Nat) : List TaxBracket → Nat → Nat
  | [], inc => base + ((inc - lower) * rate) / 10000
  | b :: rest, inc =>
      if inc ≤ b.lowerBound then
        base + ((inc - lower) * rate) / 10000
      else
        evalBracketsAux b.lowerBound b.baseTax b.marginalRateBps rest inc

/-- Exact scaled (`× 10000`) tax without intermediate floor division. -/
def evalBracketsScaledAux (lower baseScaled rate : Nat) : List TaxBracket → Nat → Nat
  | [], inc => baseScaled + (inc - lower) * rate
  | b :: rest, inc =>
      if inc ≤ b.lowerBound then
        baseScaled + (inc - lower) * rate
      else
        evalBracketsScaledAux b.lowerBound (b.baseTax * 10000) b.marginalRateBps rest inc

/-- Recursive marginal-rate lookup for a progressive schedule. -/
def marginalRateAux (rate : BasisPoints) : List TaxBracket → Nat → BasisPoints
  | [], _ => rate
  | b :: rest, inc =>
      if inc ≤ b.lowerBound then rate
      else marginalRateAux b.marginalRateBps rest inc

def ProgressiveSchedule.eval (s : ProgressiveSchedule) (inc : NatCents) : NatCents :=
  evalBracketsAux 0 0 s.firstRateBps s.upperBrackets inc

def ProgressiveSchedule.evalScaled (s : ProgressiveSchedule) (inc : NatCents) : Nat :=
  evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets inc

def ProgressiveSchedule.marginalRate (s : ProgressiveSchedule) (inc : NatCents) : BasisPoints :=
  marginalRateAux s.firstRateBps s.upperBrackets inc

/-- Exact continuity and rate-cap invariant for a progressive tax schedule:
    thresholds are non-decreasing, every marginal rate is `≤ maxRateBps`, and every
    bracket boundary satisfies exact cent continuity (`base * 10000 + width * rate = nextBase * 10000`). -/
def BracketsExact (lower base rate maxRateBps : Nat) : List TaxBracket → Prop
  | [] => rate ≤ maxRateBps
  | b :: rest =>
      lower ≤ b.lowerBound ∧
      rate ≤ maxRateBps ∧
      base * 10000 + (b.lowerBound - lower) * rate = b.baseTax * 10000 ∧
      BracketsExact b.lowerBound b.baseTax b.marginalRateBps maxRateBps rest

def ProgressiveSchedule.IsExact (s : ProgressiveSchedule) (maxRateBps : BasisPoints) : Prop :=
  BracketsExact 0 0 s.firstRateBps maxRateBps s.upperBrackets

theorem evalBracketsAux_eq_scaled_div (lower base rate : Nat) (bs : List TaxBracket) (inc : Nat) :
    evalBracketsAux lower base rate bs inc =
      evalBracketsScaledAux lower (base * 10000) rate bs inc / 10000 := by
  induction bs generalizing lower base rate with
  | nil =>
      unfold evalBracketsAux evalBracketsScaledAux
      omega
  | cons b rest ih =>
      unfold evalBracketsAux evalBracketsScaledAux
      split
      · omega
      · exact ih b.lowerBound b.baseTax b.marginalRateBps

theorem evalBracketsScaledAux_bounds (lower base rate maxRate : Nat) (bs : List TaxBracket)
    (hvalid : BracketsExact lower base rate maxRate bs)
    {x y : Nat} (hlx : lower ≤ x) (hxy : x ≤ y) :
    evalBracketsScaledAux lower (base * 10000) rate bs x ≤
      evalBracketsScaledAux lower (base * 10000) rate bs y ∧
    evalBracketsScaledAux lower (base * 10000) rate bs y ≤
      evalBracketsScaledAux lower (base * 10000) rate bs x + (y - x) * maxRate := by
  induction bs generalizing lower base rate x y with
  | nil =>
      unfold evalBracketsScaledAux
      have hrm : rate ≤ maxRate := hvalid
      have hdiff : y - lower = (x - lower) + (y - x) := by omega
      rw [hdiff, Nat.add_mul]
      have hmul : (y - x) * rate ≤ (y - x) * maxRate := Nat.mul_le_mul_left (y - x) hrm
      exact ⟨by omega, by omega⟩
  | cons b rest ih =>
      rcases hvalid with ⟨hlb, hrm, hcont, hrest⟩
      unfold evalBracketsScaledAux
      by_cases hx : x ≤ b.lowerBound
      · by_cases hy : y ≤ b.lowerBound
        · simp only [hx, hy, ↓reduceIte]
          have hdiff : y - lower = (x - lower) + (y - x) := by omega
          rw [hdiff, Nat.add_mul]
          have hmul : (y - x) * rate ≤ (y - x) * maxRate := Nat.mul_le_mul_left (y - x) hrm
          exact ⟨by omega, by omega⟩
        · simp only [hx, hy, ↓reduceIte]
          have hby : (b.lowerBound : Nat) ≤ y := Nat.le_of_lt (Nat.lt_of_not_ge hy)
          have hih := ih b.lowerBound b.baseTax b.marginalRateBps hrest (Nat.le_refl b.lowerBound) hby
          have hatB : evalBracketsScaledAux b.lowerBound (b.baseTax * 10000) b.marginalRateBps rest b.lowerBound =
              b.baseTax * 10000 := by
            cases rest with
            | nil => simp [evalBracketsScaledAux]
            | cons b2 rest2 =>
                rcases hrest with ⟨hlb2, _, _, _⟩
                simp [evalBracketsScaledAux, hlb2]
          rw [hatB] at hih
          have hbx : (b.lowerBound : Nat) - lower = (x - lower) + ((b.lowerBound : Nat) - x) := by
            dsimp only [NatCents] at *
            omega
          have hleft_le : base * 10000 + (x - lower) * rate ≤ b.baseTax * 10000 := by
            rw [← hcont, hbx, Nat.add_mul, ← Nat.add_assoc]
            exact Nat.le_add_right _ _
          have hleft_up : b.baseTax * 10000 ≤
              base * 10000 + (x - lower) * rate + (b.lowerBound - x) * maxRate := by
            rw [← hcont, hbx, Nat.add_mul, ← Nat.add_assoc]
            have hmul : (b.lowerBound - x) * rate ≤ (b.lowerBound - x) * maxRate :=
              Nat.mul_le_mul_left (b.lowerBound - x) hrm
            exact Nat.add_le_add_left hmul _
          have hsum : (b.lowerBound - x) * maxRate + (y - b.lowerBound) * maxRate = (y - x) * maxRate := by
            rw [← Nat.add_mul]
            congr 1
            omega
          constructor
          · exact Nat.le_trans hleft_le hih.1
          · calc
              evalBracketsScaledAux b.lowerBound (b.baseTax * 10000) b.marginalRateBps rest y
                  ≤ b.baseTax * 10000 + (y - b.lowerBound) * maxRate := hih.2
              _ ≤ base * 10000 + (x - lower) * rate + (b.lowerBound - x) * maxRate + (y - b.lowerBound) * maxRate :=
                  Nat.add_le_add_right hleft_up _
              _ = base * 10000 + (x - lower) * rate + ((b.lowerBound - x) * maxRate + (y - b.lowerBound) * maxRate) :=
                  Nat.add_assoc _ _ _
              _ = base * 10000 + (x - lower) * rate + (y - x) * maxRate := by rw [hsum]
      · have hy : ¬ (y ≤ b.lowerBound) := by omega
        simp only [hx, hy, ↓reduceIte]
        exact ih b.lowerBound b.baseTax b.marginalRateBps hrest (by omega) hxy

/-- Generic global monotonicity theorem for any exact `ProgressiveSchedule`. -/
theorem ProgressiveSchedule.eval_monotone (s : ProgressiveSchedule) (maxRateBps : BasisPoints)
    (hvalid : s.IsExact maxRateBps) {x y : NatCents} (hxy : x ≤ y) :
    s.eval x ≤ s.eval y := by
  unfold ProgressiveSchedule.eval
  rw [evalBracketsAux_eq_scaled_div, evalBracketsAux_eq_scaled_div]
  exact Nat.div_le_div_right (evalBracketsScaledAux_bounds 0 0 s.firstRateBps maxRateBps s.upperBrackets hvalid (Nat.zero_le x) hxy).1

/-- Generic rate-capped growth bound for any exact `ProgressiveSchedule` with single-step
    rounding slack of at most 1 cent across arbitrarily many brackets. -/
theorem ProgressiveSchedule.eval_growth_bound (s : ProgressiveSchedule) (maxRateBps : Nat)
    (hvalid : s.IsExact maxRateBps) {x y : Nat} (hxy : x ≤ y) :
    s.eval y ≤ s.eval x + ((y - x) * maxRateBps) / 10000 + 1 := by
  unfold ProgressiveSchedule.eval
  rw [evalBracketsAux_eq_scaled_div, evalBracketsAux_eq_scaled_div]
  have hup := (evalBracketsScaledAux_bounds 0 0 s.firstRateBps maxRateBps s.upperBrackets hvalid (Nat.zero_le x) hxy).2
  simp only [Nat.zero_mul] at hup ⊢
  have hdiv : evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets y / 10000 ≤
      (evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x + (y - x) * maxRateBps) / 10000 :=
    Nat.div_le_div_right hup
  change evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets y / 10000 ≤
    evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x / 10000 + ((y - x) * maxRateBps) / 10000 + 1
  omega

/-- Generic exact step bound for any exact `ProgressiveSchedule` whose marginal rates are ≤ 100%. -/
theorem ProgressiveSchedule.eval_step (s : ProgressiveSchedule) (maxRateBps : Nat)
    (hvalid : s.IsExact maxRateBps) (hcap : maxRateBps ≤ 10000) (x : Nat) :
    s.eval x ≤ s.eval (x + 1) ∧ s.eval (x + 1) ≤ s.eval x + 1 := by
  constructor
  · exact s.eval_monotone maxRateBps hvalid (Nat.le_succ x)
  · unfold ProgressiveSchedule.eval
    rw [evalBracketsAux_eq_scaled_div, evalBracketsAux_eq_scaled_div]
    have hup := (evalBracketsScaledAux_bounds 0 0 s.firstRateBps maxRateBps s.upperBrackets hvalid (Nat.zero_le x) (Nat.le_succ x)).2
    simp only [Nat.zero_mul] at hup ⊢
    have h1 : (x + 1 - x) * maxRateBps ≤ 10000 := by
      have : x + 1 - x = 1 := by omega
      rw [this, Nat.one_mul]
      exact hcap
    have h2 : evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets (x + 1) ≤
        evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x + 10000 :=
      Nat.le_trans hup (Nat.add_le_add_left h1 _)
    have hdiv : evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets (x + 1) / 10000 ≤
        (evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x + 10000) / 10000 :=
      Nat.div_le_div_right h2
    change evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets (x + 1) / 10000 ≤
      evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x / 10000 + 1
    omega

/-- Generic zero-income property for any exact `ProgressiveSchedule`. -/
theorem ProgressiveSchedule.eval_zero (s : ProgressiveSchedule) (maxRateBps : Nat)
    (hvalid : s.IsExact maxRateBps) :
    s.eval 0 = 0 := by
  unfold ProgressiveSchedule.eval
  cases hbs : s.upperBrackets with
  | nil => simp [evalBracketsAux]
  | cons b rest =>
      simp only [ProgressiveSchedule.IsExact, hbs, BracketsExact] at hvalid
      simp [evalBracketsAux, hvalid.1]

/-- Generic **No Tax Cliff Theorem** for ANY exact `ProgressiveSchedule` with marginal rates ≤ 100%:
    higher taxable income NEVER reduces after-tax income! -/
theorem ProgressiveSchedule.no_tax_cliff (s : ProgressiveSchedule) (maxRateBps : Nat)
    (hvalid : s.IsExact maxRateBps) (hcap : maxRateBps ≤ 10000)
    {x y : Nat} (hxy : x ≤ y) :
    x - s.eval x ≤ y - s.eval y := by
  unfold ProgressiveSchedule.eval
  rw [evalBracketsAux_eq_scaled_div, evalBracketsAux_eq_scaled_div]
  have hup := (evalBracketsScaledAux_bounds 0 0 s.firstRateBps maxRateBps s.upperBrackets hvalid (Nat.zero_le x) hxy).2
  simp only [Nat.zero_mul] at hup ⊢
  have hmul : (y - x) * maxRateBps ≤ (y - x) * 10000 := Nat.mul_le_mul_left (y - x) hcap
  have hle : evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets y ≤
      evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x + (y - x) * 10000 :=
    Nat.le_trans hup (Nat.add_le_add_left hmul _)
  have hdiv : evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets y / 10000 ≤
      (evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x + (y - x) * 10000) / 10000 :=
    Nat.div_le_div_right hle
  have hzero : evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets 0 = 0 := by
    cases hbs : s.upperBrackets with
    | nil => simp [evalBracketsScaledAux]
    | cons b rest =>
        simp only [ProgressiveSchedule.IsExact, hbs, BracketsExact] at hvalid
        simp [evalBracketsScaledAux, hvalid.1]
  have hx0 := (evalBracketsScaledAux_bounds 0 0 s.firstRateBps maxRateBps s.upperBrackets hvalid (Nat.zero_le 0) (Nat.zero_le x)).2
  simp only [Nat.zero_mul] at hx0
  rw [hzero, Nat.zero_add, Nat.sub_zero] at hx0
  have hxle : evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x ≤ x * 10000 :=
    Nat.le_trans hx0 (Nat.mul_le_mul_left x hcap)
  have hxdiv : evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x / 10000 ≤ x := by
    have := Nat.div_le_div_right (c := 10000) hxle
    omega
  change x - evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets x / 10000 ≤
    y - evalBracketsScaledAux 0 0 s.firstRateBps s.upperBrackets y / 10000
  omega

end FinnishLaw.Core
