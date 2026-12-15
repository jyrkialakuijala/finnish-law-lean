import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Kansalaisuuslaki (359/2003) & Tieliikennelaki (729/2018)
Nationality Act (2026 Consolidated 8-Year Reform) & Road Traffic Act (2026)

Sources: Finlex Open Data consolidated statutes
1. Kansalaisuuslaki (359/2003, KansL):
   - ELI: `http://data.finlex.fi/eli/sd/2003/359/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2003/359/fin@20260552`
2. Tieliikennelaki (729/2018, TLL):
   - ELI: `http://data.finlex.fi/eli/sd/2018/729/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2018/729/fin@20261079`

Formalizes:
- KansL 13 §, 18 a §, 22 § (2024–2026 citizenship reforms):
  - General naturalization residence requirement = **8 years** (13 § 1 mom. 2 kohta)
  - Reduced **5-year** residence requirement if applicant meets language requirement + strong
    ties to Finland (18 a §) OR is spouse of a Finnish citizen living together ≥ 3 years (22 §)
  - Cumulative age ≥ 18, clean integrity record, fulfilled payment obligations, secure livelihood,
    and satisfactory Finnish/Swedish/sign language skills!
- TLL 165 §: Exact statutory motor-vehicle speeding administrative penalty fee
  (*liikennevirhemaksu*) schedule for excesses up to 20 km/h:
  - Speed limit ≤ 60 km/h: 1–10 km/h → **100 €**, 11–15 km/h → **170 €**, 16–20 km/h → **200 €**
  - Speed limit > 60 km/h: 1–10 km/h → **70 €**, 11–15 km/h → **140 €**, 16–20 km/h → **170 €**
  - Excess > 20 km/h: escalates out of administrative fee into criminal day-fines (*Rikoslaki* /
    Decree 609/1999 7 §, minimum 200 €)!
-/

namespace FinnishLaw.Public.KansalaisuusJaTieliikenne

open FinnishLaw.Core

/-! ## Part I: Kansalaisuuslaki (359/2003, 2026 Consolidated) — Naturalization -/

def generalResidenceRequirementYears : Nat := 8 -- KansL 13 § 1 mom. 2 kohta (post-2024 reform!)
def reducedResidenceRequirementYears : Nat := 5 -- KansL 18 a § & 22 §

/-- Applicant profile for Finnish citizenship by application (*kansalaistaminen*, KansL Ch. 3). -/
structure NaturalizationApplication where
  ageYears : Nat
  uninterruptedResidenceYears : Nat
  integritySatisfied : Bool            -- 13 § 1 mom. 3 kohta (nuhteettomuusedellytys)
  paymentObligationsFulfilled : Bool   -- 13 § 1 mom. 4 kohta (elatus + julkisoikeudelliset maksut)
  livelihoodSecured : Bool             -- 13 § 1 mom. 5 kohta (toimeentuloedellytys)
  languageSkillSatisfied : Bool        -- 13 § 1 mom. 6 kohta (suomi / ruotsi / viittomakieli)
  strongTiesToFinland : Bool := false  -- 18 a § (kiinteät siteet Suomeen)
  finnishSpouseCohabitationYears : Nat := 0 -- 22 § (≥ 3 years cohabitation with Finnish spouse)
  deriving DecidableEq, Repr, BEq

/-- Required residence duration in years for `app` under KansL 13 §, 18 a §, and 22 §. -/
def requiredResidenceYears (app : NaturalizationApplication) : Nat :=
  if (app.languageSkillSatisfied && app.strongTiesToFinland) ||
     app.finnishSpouseCohabitationYears ≥ 3 then
    reducedResidenceRequirementYears
  else
    generalResidenceRequirementYears

/-- Whether applicant satisfies the statutory naturalization criteria under KansL 13, 18 a, 22 §. -/
def isEligibleForNaturalization (app : NaturalizationApplication) : Bool :=
  app.ageYears ≥ 18 &&
  app.uninterruptedResidenceYears ≥ requiredResidenceYears app &&
  app.integritySatisfied &&
  app.paymentObligationsFulfilled &&
  app.livelihoodSecured &&
  app.languageSkillSatisfied

/-! ## Part II: Tieliikennelaki (729/2018, 165 §) — Speeding Traffic Penalty Fees -/

/-- Outcome of motor-vehicle speeding enforcement under TLL 165 § vs. Rikoslaki day-fines. -/
inductive SpeedingSanction where
  | noViolation
  | adminTrafficFeeEuros (feeEuros : Nat) -- TLL 165 § liikennevirhemaksu (≤ 20 km/h excess)
  | criminalDayFinesRequired              -- > 20 km/h excess → Rikoslaki / Decree 609/1999 7 § (≥ 200 €)
  deriving DecidableEq, Repr, BEq

/-- Exact motor-vehicle speeding sanction under Tieliikennelaki 165 § 1–2 mom., given posted
    `speedLimitKmh` and integer excess `excessKmh` (`actualSpeed - speedLimit`). -/
def evaluateMotorVehicleSpeeding (speedLimitKmh excessKmh : Nat) : SpeedingSanction :=
  if excessKmh == 0 then
    .noViolation
  else if excessKmh > 20 then
    .criminalDayFinesRequired
  else if speedLimitKmh ≤ 60 then
    -- 165 § 1 mom. (≤ 60 km/h zone: 100 / 170 / 200 €)
    if excessKmh ≤ 10 then .adminTrafficFeeEuros 100
    else if excessKmh ≤ 15 then .adminTrafficFeeEuros 170
    else .adminTrafficFeeEuros 200
  else
    -- 165 § 2 mom. (> 60 km/h zone: 70 / 140 / 170 €)
    if excessKmh ≤ 10 then .adminTrafficFeeEuros 70
    else if excessKmh ≤ 15 then .adminTrafficFeeEuros 140
    else .adminTrafficFeeEuros 170

/-! ## Formal Citizenship & Road Traffic Theorems -/

/-- KansL 13 §: Without meeting the 5-year exceptions, less than 8 years of residence ALWAYS
    bars ordinary adult naturalization. -/
theorem ordinary_applicant_needs_8_years (app : NaturalizationApplication)
    (hno18a : app.strongTiesToFinland = false)
    (hno22 : app.finnishSpouseCohabitationYears < 3)
    (hres : app.uninterruptedResidenceYears < 8) :
    isEligibleForNaturalization app = false := by
  unfold isEligibleForNaturalization requiredResidenceYears generalResidenceRequirementYears
  have hnot22 : ¬ (app.finnishSpouseCohabitationYears ≥ 3) := by omega
  have hnotres : ¬ (app.uninterruptedResidenceYears ≥ 8) := by omega
  simp [hno18a, hnot22, hnotres]

/-- KansL 13 § 1 mom. 6 kohta: Missing the language requirement ALWAYS bars ordinary naturalization. -/
theorem language_skill_mandatory_for_naturalization (app : NaturalizationApplication)
    (hlang : app.languageSkillSatisfied = false) :
    isEligibleForNaturalization app = false := by
  unfold isEligibleForNaturalization
  simp [hlang]

/-- TLL 165 §: For every administrative speeding excess (1..20 km/h), speeding in a ≤ 60 km/h
    urban zone carries a strictly higher penalty fee (by exactly 30 €!) than the same excess
    in a > 60 km/h highway zone! -/
theorem urban_speeding_fee_exceeds_highway_by_30_euros (ex : Nat)
    (h1 : 1 ≤ ex) (h2 : ex ≤ 20) :
    ∃ u h : Nat,
      evaluateMotorVehicleSpeeding 50 ex = .adminTrafficFeeEuros u ∧
      evaluateMotorVehicleSpeeding 100 ex = .adminTrafficFeeEuros h ∧
      u = h + 30 := by
  unfold evaluateMotorVehicleSpeeding
  have hne : (ex == 0) = false := by
    cases ex with
    | zero => omega
    | succ _ => rfl
  have hnotgt : ¬ (ex > 20) := by omega
  simp only [hne, hnotgt, Bool.false_eq_true, ↓reduceIte]
  by_cases c1 : ex ≤ 10
  · exact ⟨100, 70, by simp [c1], by simp [c1], rfl⟩
  · by_cases c2 : ex ≤ 15
    · exact ⟨170, 140, by simp [c1, c2], by simp [c1, c2], rfl⟩
    · exact ⟨200, 170, by simp [c1, c2], by simp [c1, c2], rfl⟩

/-- TLL 165 §: Exceeding any speed limit by strictly more than 20 km/h ALWAYS escalates from
    an administrative traffic fee to criminal day-fines. -/
theorem speeding_over_20_kmh_is_criminal (limit ex : Nat) (h : 20 < ex) :
    evaluateMotorVehicleSpeeding limit ex = .criminalDayFinesRequired := by
  unfold evaluateMotorVehicleSpeeding
  have hne : (ex == 0) = false := by
    cases ex with
    | zero => omega
    | succ _ => rfl
  simp [hne, h]

end FinnishLaw.Public.KansalaisuusJaTieliikenne
