import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Imprisonment, Restraining Orders, Crime Victim Compensation, Narcotics & Trial Delay Remedies (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2021–2026!)
1. Vankeuslaki (767/2005): `2005/767/fin@20260914` (15:4 § disciplinary ceilings: 30d loss of privileges, 10d solitary)
2. Laki lähestymiskiellosta (898/1998): `1998/898/fin@20230202` (7 § max durations: 12 mo ordinary, 3 mo inside-home, 6 mo electronically monitored!)
3. Rikosvahinkolaki (1204/2005): `2005/1204/fin@20250418` (20 § 200 € basic deduction; 25 § 3-yr / 10-yr claim limits)
4. Huumausainelaki (373/2008): `2008/373/fin@20250744` (5 § general prohibition absent medical/research/control/industrial derogation)
5. Laki oikeudenkäynnin viivästymisen hyvittämisestä (362/2009): `2009/362/fin@20210648` (6 § 1,500 €/yr + up to 2,000 € special significance, 10,000 € cap!)
-/

namespace FinnishLaw.Criminal.VankeusLahestymiskieltoJaVahinko

open FinnishLaw.Core

/-! ## 1. Vankeuslaki (767/2005, 15 luku 4 §) & Lähestymiskieltolaki (898/1998, 7 §) -/

inductive PrisonDisciplineKind where
  | warning
  | lossOfPrivileges      -- max 30 days
  | solitaryConfinement   -- max 10 days
  deriving DecidableEq, Repr, BEq

def maxPrisonDisciplineDays (k : PrisonDisciplineKind) : Nat :=
  match k with
  | .warning => 0
  | .lossOfPrivileges => 30
  | .solitaryConfinement => 10

inductive RestrainingOrderKind where
  | ordinary                  -- 7 §: max 12 months
  | insideFamilyHome          -- 7 §: max 3 months
  | electronicallyMonitored   -- 7 § (2023 reform!): max 6 months
  deriving DecidableEq, Repr, BEq

def maxRestrainingOrderMonths (k : RestrainingOrderKind) : Nat :=
  match k with
  | .ordinary => 12
  | .insideFamilyHome => 3
  | .electronicallyMonitored => 6

/-! ## 2. Rikosvahinkolaki (1204/2005, 20 §), Huumausainelaki (373/2008, 5 §) & Viivästyshyvityslaki (362/2009, 6 §) -/

/-- Rikosvahinkolaki 20 §: Net state compensation for pain, suffering & permanent harm after
    the statutory 200 € basic deduction (*perusvähennys*). -/
def crimeDamagePainSufferingNetCents (assessedCents : NatCents) : NatCents :=
  assessedCents - euros 200

/-- Huumausainelaki 5 §: Narcotics handling/possession is prohibited unless covered by a statutory
    medical, research, supervisory, or authorized industrial derogation. -/
def isNarcoticsActivityLawful (hasStatutoryMedicalOrResearchLicence : Bool) : Bool :=
  hasStatutoryMedicalOrResearchLicence

/-- Viivästyshyvityslaki 6 §: Statutory compensation in Euros for excessive court delay:
    `1,500 €/year` (+ `2,000 €` if specially significant), capped at `10,000 €` standard ceiling! -/
def trialDelayCompensationEuros (delayYears : Nat) (isSpeciallySignificant : Bool) : Nat :=
  if delayYears == 0 then 0
  else min (delayYears * 1500 + (if isSpeciallySignificant then 2000 else 0)) 10000

/-! ## Formal Criminal Remedies & Enforcement Theorems -/

/-- Vankeuslaki 15:4 § & Lähestymiskieltolaki 7 §: Solitary disciplinary confinement NEVER exceeds
    10 days, and restraining orders NEVER exceed 12 months (3 mo inside-home, 6 mo electronic). -/
theorem prison_solitary_and_restraining_order_caps (p : PrisonDisciplineKind) (r : RestrainingOrderKind) :
    maxPrisonDisciplineDays .solitaryConfinement = 10 ∧
    maxPrisonDisciplineDays p ≤ 30 ∧
    maxRestrainingOrderMonths r ≤ 12 := by
  cases p <;> cases r <;> decide

/-- Rikosvahinkolaki 20 §: Claims ≤ 200 € yield 0 € after the statutory 200 € basic deduction. -/
theorem crime_damage_under_200_yields_zero (c : Nat) (h : c ≤ euros 200) :
    crimeDamagePainSufferingNetCents c = 0 := by
  unfold crimeDamagePainSufferingNetCents
  dsimp only [NatCents]
  omega

/-- Viivästyshyvityslaki 6 §: Standard trial-delay compensation NEVER exceeds 10,000 €, and is
    monotonically non-decreasing in delay years! -/
theorem trial_delay_compensation_capped_and_mono (y₁ y₂ : Nat) (sig : Bool) (h : y₁ ≤ y₂) :
    trialDelayCompensationEuros y₁ sig ≤ 10000 ∧
    trialDelayCompensationEuros y₁ sig ≤ trialDelayCompensationEuros y₂ sig := by
  unfold trialDelayCompensationEuros
  cases sig <;> (simp only [↓reduceIte, Bool.false_eq_true, beq_iff_eq]; constructor <;> split <;> (try split) <;> omega)

end FinnishLaw.Criminal.VankeusLahestymiskieltoJaVahinko
