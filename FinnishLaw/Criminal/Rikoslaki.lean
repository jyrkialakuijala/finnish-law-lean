import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Rikoslaki (39/1889) & Asetus päiväsakon rahamäärästä (609/1999)
Criminal Code of Finland & Government Decree on the Calculation of Day-Fines

Sources: Finlex Open Data consolidated statutes
1. Rikoslaki (39/1889):
   - ELI: `http://data.finlex.fi/eli/sd/1889/39/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1889/39-001/fin@20261070`
2. Asetus päiväsakon rahamäärästä (609/1999):
   - ELI: `http://data.finlex.fi/eli/sd/1999/609/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1999/609/fin@20210865`

Formalizes:
- Ch. 2 a, 1–2 § & Decree 609/1999 (2–7 §): Day-fine (*päiväsakko*) count (1–120),
  daily unit formula `(netMonthly - 255) / 60 - 3 * dependents` floored to whole euros
  with 6 € statutory minimum, and statutory minimum speeding fines (100/120/200 €)
- Ch. 3, 1 §: Principle of legality (*laillisuusperiaate*)
- Ch. 3, 4 §: Age of criminal responsibility (15 years) & criminal accountability (*syyntakeisuus*)
- Ch. 3, 5–7 §: Mens rea (*tahallisuus*, *tuottamus*, *tapaturma*) & intent default rule
- Ch. 4, 4–5 §: Self-defence (*hätävarjelu*) and necessity (*pakkotila*)
- Ch. 8, 1 §: Statute of limitations (*syyteoikeuden vanhentuminen*), including the modern
  imprescriptibility of life-imprisonment offences and completed manslaughter (*täytetty tappo*)
-/

namespace FinnishLaw.Criminal.Rikoslaki

open FinnishLaw.Core

/-! ## Chapter 3 & Chapter 4: General Conditions of Criminal Liability -/

/-- Age of criminal responsibility in Finland (RL 3 luku 4 § 1 mom.: 15 years). -/
def criminalResponsibilityAge : Nat := 15

/-- Criminal accountability status at the time of the act (RL 3 luku 4 § 2–4 mom.). -/
inductive Accountability where
  | accountable          -- Syyntakeinen
  | diminished           -- Alentunut syyntakeisuus (mitigates sentence, 6 luku 8 §)
  | unaccountable        -- Syyntakeeton (exempt from criminal liability)
  deriving DecidableEq, Repr, BEq

/-- Mens rea / culpability level (RL 3 luku 5–7 §). -/
inductive Culpability where
  | intentional          -- Tahallisuus (3 luku 6 §)
  | grosslyNegligent     -- Törkeä tuottamus (3 luku 7 § 2 mom.)
  | negligent            -- Tuottamus (3 luku 7 § 1 mom.)
  | accidental           -- Tapaturma (3 luku 7 § 3 mom.: never punishable)
  deriving DecidableEq, Repr, BEq

/-- Required culpability threshold of a statutory offence definition (RL 3 luku 5 § 2 mom.:
    default in the Criminal Code is `intentOnly`). -/
inductive RequiredMensRea where
  | intentOnly           -- Vain tahallisena rangaistava (default)
  | grossNegligenceOrIntent
  | negligenceOrIntent
  deriving DecidableEq, Repr, BEq

/-- Check whether actor's culpability satisfies the statutory offence's mens rea requirement
    (exhaustive 4×3 match with zero wildcards so new constructors trigger compiler checks). -/
def Culpability.satisfies : Culpability → RequiredMensRea → Bool
  | .intentional,      .intentOnly              => true
  | .intentional,      .grossNegligenceOrIntent => true
  | .intentional,      .negligenceOrIntent      => true
  | .grosslyNegligent, .intentOnly              => false
  | .grosslyNegligent, .grossNegligenceOrIntent => true
  | .grosslyNegligent, .negligenceOrIntent      => true
  | .negligent,        .intentOnly              => false
  | .negligent,        .grossNegligenceOrIntent => false
  | .negligent,        .negligenceOrIntent      => true
  | .accidental,       .intentOnly              => false
  | .accidental,       .grossNegligenceOrIntent => false
  | .accidental,       .negligenceOrIntent      => false

/-- Explicit exhaustive accountability predicate (RL 3 luku 4 § 2–4 mom.). -/
def Accountability.isPunishable : Accountability → Bool
  | .accountable   => true
  | .diminished    => true
  | .unaccountable => false

/-- Grounds of justification or excuse under RL Ch. 4 (4–5 §). -/
inductive DefenceStatus where
  | none
  | justifiedSelfDefence         -- 4 luku 4 § 1 mom. (hätävarjelu)
  | excusableSelfDefenceExcess   -- 4 luku 4 § 2 mom. (anteeksiantava hätävarjelun liioittelu)
  | justifiedNecessity           -- 4 luku 5 § 1 mom. (pakkotila)
  | excusableNecessity           -- 4 luku 5 § 2 mom. (anteeksiantava pakkotila)
  deriving DecidableEq, Repr, BEq

/-- Elements for evaluating criminal liability under RL Ch. 3–4. -/
structure CriminalCaseElements where
  /-- 3 luku 1 §: Act expressly criminalized by statute at the time of commission. -/
  criminalizedByStatuteAtTime : Bool
  /-- 3 luku 4 § 1 mom.: Actor's completed age in years at the time of the act. -/
  actorAgeAtAct : Nat
  /-- 3 luku 4 § 2–4 mom.: Accountability (note: self-induced intoxication is normally accountable). -/
  accountability : Accountability
  /-- Statutory mens rea requirement of the offence. -/
  requiredMensRea : RequiredMensRea := .intentOnly
  /-- Actor's proven culpability. -/
  actorCulpability : Culpability
  /-- Justification or excuse under Ch. 4, 4–5 §. -/
  defence : DefenceStatus := .none
  deriving DecidableEq, Repr, BEq

/-- Explicit exhaustive defence check (RL 4 luku 4–5 §): true iff no justification or excuse applies. -/
def DefenceStatus.noDefenceApplies : DefenceStatus → Bool
  | .none                       => true
  | .justifiedSelfDefence       => false
  | .excusableSelfDefenceExcess => false
  | .justifiedNecessity         => false
  | .excusableNecessity         => false

/-- Master predicate for criminal liability under RL Ch. 3 & Ch. 4 (zero wildcards). -/
def isCriminallyLiable (c : CriminalCaseElements) : Bool :=
  c.criminalizedByStatuteAtTime &&
  c.actorAgeAtAct ≥ criminalResponsibilityAge &&
  c.accountability.isPunishable &&
  c.actorCulpability.satisfies c.requiredMensRea &&
  c.defence.noDefenceApplies

/-! ## Chapter 2 a, 1–2 § & Government Decree 609/1999: Day-Fines (*Päiväsakko*) -/

/-- Statutory day-fine parameters (RL 2 a luku 1–2 § & Asetus 609/1999 §§ 2, 3, 5, 6). -/
def minDayFineCount : Nat := 1
def maxDayFineCount : Nat := 120
def basicConsumptionDeductionEuros : Nat := 255 -- Asetus 609/1999 2 §
def dependentDeductionEuros : Nat := 3          -- Asetus 609/1999 3 §
def minDayFineUnitEuros : Nat := 6              -- Asetus 609/1999 5 §

/-- Exact Finnish day-fine unit amount in whole Euros (RL 2 a luku 2 § & Asetus 609/1999 §§ 2–6):
    1. Subtract 255 € basic consumption deduction from net monthly income
    2. Divide by 60 (truncated to whole euros per 6 §)
    3. Subtract 3 € for each dependent (spouse/minor child, 3 §)
    4. Floor at 6 € minimum (5 §). -/
def dayFineUnitEuros (netMonthlyIncomeEuros : Nat) (dependents : Nat) : Nat :=
  let disposable := netMonthlyIncomeEuros - basicConsumptionDeductionEuros
  let baseUnit := disposable / 60
  let afterDeps := baseUnit - dependentDeductionEuros * dependents
  max minDayFineUnitEuros afterDeps

/-- Vehicle category for statutory minimum total speeding fines (Asetus 609/1999 7 §). -/
inductive SpeedingVehicle where
  | none        -- Non-speeding offence (no 7 § floor)
  | moped       -- Mopoilija: min 100 €
  | watercraft  -- Vesikulkuneuvo: min 120 €
  | motorVehicle -- Muu moottorikäyttöinen ajoneuvo: min 200 €
  deriving DecidableEq, Repr, BEq

def SpeedingVehicle.minTotalFineEuros : SpeedingVehicle → Nat
  | .none         => 0
  | .moped        => 100
  | .watercraft   => 120
  | .motorVehicle => 200

/-- Total fine amount in whole Euros for `dayFineCount` day-fines (valid count: 1..120),
    respecting the 7 § speeding minimum if applicable. -/
def totalDayFineEuros (dayFineCount : Nat) (netMonthlyIncomeEuros : Nat)
    (dependents : Nat) (speeding : SpeedingVehicle := .none) : Nat :=
  let raw := dayFineCount * dayFineUnitEuros netMonthlyIncomeEuros dependents
  max speeding.minTotalFineEuros raw

/-! ## Chapter 8, 1 §: Statute of Limitations (*Syyteoikeuden vanhentuminen*) -/

/-- Maximum statutory penalty class of an offence (RL 8 luku 1 §). -/
inductive MaxStatutoryPenalty where
  | fineOrUpTo1Year          -- Sakko, rikesakko, tai enintään 1 v vankeutta → 2 v
  | over1UpTo2Years          -- Yli 1 v ja enintään 2 v vankeutta → 5 v
  | over2UpTo8Years          -- Yli 2 v ja enintään 8 v vankeutta → 10 v
  | over8YearsFixed          -- Määräaikainen vankeus yli 8 v → 20 v
  | lifeImprisonment         -- Elinkautinen vankeus → ei vanhennu
  deriving DecidableEq, Repr, BEq

/-- Special offence categories affecting limitation under RL 8 luku 1 § 1 & 4 mom. -/
inductive LimitationCategory where
  | general
  | completedManslaughter    -- Täytetty tappo: ei vanhennu (8 luku 1 § 1 mom.)
  | officialOffence          -- Virkarikos: vähintään 5 v (8 luku 1 § 4 mom.)
  | environmentalOffence     -- Ympäristön turmeleminen jne.: 10 v (8 luku 1 § 4 mom.)
  deriving DecidableEq, Repr, BEq

/-- Limitation period result: either imprescriptible (*ei vanhennu*) or a number of years. -/
inductive LimitationPeriod where
  | imprescriptible
  | years (n : Nat)
  deriving DecidableEq, Repr, BEq

/-- Total ordering on `LimitationPeriod` where `.imprescriptible` is the top element (`∞`). -/
def LimitationPeriod.le : LimitationPeriod → LimitationPeriod → Prop
  | _, .imprescriptible          => True
  | .imprescriptible, .years _   => False
  | .years a, .years b           => a ≤ b

/-- Maximum (longer) of two limitation periods (`.imprescriptible` absorbs every finite period). -/
def LimitationPeriod.max : LimitationPeriod → LimitationPeriod → LimitationPeriod
  | .imprescriptible, _          => .imprescriptible
  | _, .imprescriptible          => .imprescriptible
  | .years a, .years b           => .years (Nat.max a b)

/-- Base statutory limitation period determined solely by the offence's maximum penalty
    (RL 8 luku 1 § 2 mom., exhaustive with zero wildcards). -/
def baseLimitation : MaxStatutoryPenalty → LimitationPeriod
  | .fineOrUpTo1Year  => .years 2
  | .over1UpTo2Years  => .years 5
  | .over2UpTo8Years  => .years 10
  | .over8YearsFixed  => .years 20
  | .lifeImprisonment => .imprescriptible

/-- Minimum special-category limitation floor (RL 8 luku 1 § 1 & 4 mom., exhaustive with zero wildcards).
    Taking `LimitationPeriod.max` with `baseLimitation` guarantees a special category floor can
    NEVER shorten a longer base limitation period (e.g., an environmental offence carrying > 8 years
    imprisonment keeps its 20-year limitation rather than shrinking to 10 years). -/
def specialLimitationFloor : LimitationCategory → LimitationPeriod
  | .general               => .years 0
  | .completedManslaughter => .imprescriptible
  | .officialOffence       => .years 5
  | .environmentalOffence  => .years 10

/-- Compute statute of limitations for prosecution under RL 8 luku 1 § (2026 consolidated text). -/
def prosecutionLimitation (maxPenalty : MaxStatutoryPenalty)
    (category : LimitationCategory := .general) : LimitationPeriod :=
  LimitationPeriod.max (baseLimitation maxPenalty) (specialLimitationFloor category)

/-! ## Formal Criminal Law Theorems -/

/-- RL 3 luku 4 § 1 mom.: A person under 15 years of age at the time of the act
    is NEVER criminally liable in Finland. -/
theorem under_15_never_liable (c : CriminalCaseElements) (h : c.actorAgeAtAct < 15) :
    isCriminallyLiable c = false := by
  unfold isCriminallyLiable criminalResponsibilityAge
  have hnot : ¬ (c.actorAgeAtAct ≥ 15) := by omega
  simp [hnot]

/-- RL 3 luku 1 § (*nulla poena sine lege*): Without a statutory criminalization in force
    at the time of the act, there is no criminal liability. -/
theorem legality_principle_required (c : CriminalCaseElements)
    (h : c.criminalizedByStatuteAtTime = false) :
    isCriminallyLiable c = false := by
  unfold isCriminallyLiable
  simp [h]

/-- RL 3 luku 7 § 3 mom.: An act based on pure accident (*tapaturma*) is NEVER punishable,
    regardless of the offence's mens rea threshold. -/
theorem accident_never_liable (c : CriminalCaseElements)
    (h : c.actorCulpability = .accidental) :
    isCriminallyLiable c = false := by
  unfold isCriminallyLiable
  rw [h]
  cases c.requiredMensRea <;> simp [Culpability.satisfies]

/-- RL 4 luku 4 § 1 mom.: Justified self-defence (*hätävarjelu*) negates criminal liability. -/
theorem self_defence_negates_liability (c : CriminalCaseElements)
    (h : c.defence = .justifiedSelfDefence) :
    isCriminallyLiable c = false := by
  unfold isCriminallyLiable
  rw [h]
  simp only [Bool.and_eq_false_iff]
  right
  decide

/-- Asetus 609/1999 5 §: The day-fine unit is ALWAYS at least 6 €. -/
theorem dayFineUnit_ge_six (income dependents : Nat) :
    6 ≤ dayFineUnitEuros income dependents := by
  unfold dayFineUnitEuros minDayFineUnitEuros
  exact Nat.le_max_left 6 _

/-- Monotonicity of day-fine unit in net monthly income: higher income never yields
    a smaller day-fine unit (for fixed dependents). -/
theorem dayFineUnit_mono_income {i₁ i₂ : Nat} (deps : Nat) (h : i₁ ≤ i₂) :
    dayFineUnitEuros i₁ deps ≤ dayFineUnitEuros i₂ deps := by
  unfold dayFineUnitEuros
  dsimp only
  have hsub : i₁ - basicConsumptionDeductionEuros ≤ i₂ - basicConsumptionDeductionEuros :=
    Nat.sub_le_sub_right h _
  have hdiv : (i₁ - basicConsumptionDeductionEuros) / 60 ≤
      (i₂ - basicConsumptionDeductionEuros) / 60 :=
    Nat.div_le_div_right hsub
  have hdep : (i₁ - basicConsumptionDeductionEuros) / 60 - dependentDeductionEuros * deps ≤
      (i₂ - basicConsumptionDeductionEuros) / 60 - dependentDeductionEuros * deps :=
    Nat.sub_le_sub_right hdiv _
  omega

/-- RL 8 luku 1 § 1 mom.: Completed manslaughter (*täytetty tappo*) and offences punishable
    by life imprisonment NEVER expire under the statute of limitations. -/
theorem life_and_manslaughter_imprescriptible (p : MaxStatutoryPenalty) (cat : LimitationCategory) :
    prosecutionLimitation .lifeImprisonment cat = .imprescriptible ∧
    prosecutionLimitation p .completedManslaughter = .imprescriptible := by
  constructor
  · cases cat <;> rfl
  · cases p <;> rfl

/-- **RL 8 luku 1 § Floor Non-Shortening Theorem**: For EVERY penalty class and EVERY special
    offence category, `prosecutionLimitation` is ALWAYS at least as long as `baseLimitation` —
    a special-category floor (official/environmental offence) can NEVER shorten an offence's
    base limitation period! -/
theorem prosecutionLimitation_ge_base (p : MaxStatutoryPenalty) (cat : LimitationCategory) :
    LimitationPeriod.le (baseLimitation p) (prosecutionLimitation p cat) := by
  cases p <;> cases cat <;> simp [prosecutionLimitation, baseLimitation, specialLimitationFloor,
    LimitationPeriod.max, LimitationPeriod.le]

/-- Verified fix for aggravated (> 8 years) environmental offences: retains full 20-year
    limitation rather than being shortened to the 10-year floor. -/
theorem environmental_aggravated_retains_20_years :
    prosecutionLimitation .over8YearsFixed .environmentalOffence = .years 20 ∧
    prosecutionLimitation .fineOrUpTo1Year .environmentalOffence = .years 10 ∧
    prosecutionLimitation .fineOrUpTo1Year .officialOffence = .years 5 := by
  decide

/-- Verified concrete day-fine calculation (Asetus 609/1999):
    Net monthly income 3,255 €, 2 minor children:
    `(3255 - 255) / 60 - 3*2 = 3000 / 60 - 6 = 50 - 6 = 44 €` per day-fine;
    20 day-fines = 880 €. -/
theorem dayFine_example_3255 :
    dayFineUnitEuros 3255 2 = 44 ∧ totalDayFineEuros 20 3255 2 = 880 := by
  decide

end FinnishLaw.Criminal.Rikoslaki
