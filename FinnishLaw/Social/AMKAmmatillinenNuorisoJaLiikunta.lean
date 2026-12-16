import FinnishLaw.Core.Provenance

/-!
# Universities of Applied Sciences (AMK), Vocational Education, Kela Rehabilitation, Youth & Sports (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Ammattikorkeakoululaki (932/2014, AMKL): `2014/932/fin@20260596` (14 & 30 § Bachelor 3–4y, Master 1–1.5y, +1 yr full-time study right!)
2. Laki ammatillisesta koulutuksesta (531/2017): `2017/531/fin@20251453` (10 § standard vocational upper secondary = **180** competence points *osaamispiste*)
3. Kela kuntoutuslaki (566/2005): `2005/566/fin@20260620` (18 § rehabilitation allowance for work-life entry/return/retention)
4. Nuorisolaki (1285/2016): `2016/1285/fin@20250621` (3 § statutory "young person" *nuori* = age **< 29**)
5. Liikuntalaki (390/2015): `2015/390/fin@20260452` (5 § municipal statutory responsibility for local sports conditions)
-/

namespace FinnishLaw.Social.AMKAmmatillinenNuorisoJaLiikunta

open FinnishLaw.Core

/-! ## 1. AMKL (932/2014, 14 & 30 §) & Ammatillinen koulutuslaki (531/2017, 10 §) -/

/-- AMKL 30 §: Statutory full-time AMK study right in half-years = `normativeHalfYears + 2` (+1 year). -/
def amkMaxStudyHalfYears (normativeHalfYears : Nat) : Nat :=
  normativeHalfYears + 2

/-- Ammatillinen koulutuslaki 10 §: Standard vocational upper secondary qualification scope = 180 competence points. -/
def standardVocationalQualificationPoints : Nat := 180

def hasCompletedStandardVocationalScope (earnedCompetencePoints : Nat) : Bool :=
  earnedCompetencePoints ≥ standardVocationalQualificationPoints

/-! ## 2. Nuorisolaki (1285/2016, 3 §), Kela Kuntoutus (566/2005, 18 §) & Liikuntalaki (390/2015) -/

/-- Nuorisolaki 3 § 1 k.: Statutory definition of a young person (*nuori*) = strictly under age 29. -/
def isStatutoryYouth (ageYears : Nat) : Bool :=
  ageYears < 29

/-- Kela kuntoutuslaki 18 §: Eligible for statutory rehabilitation allowance when rehabilitation
    is necessary to stay in, return to, or enter working life under a listed statutory basis. -/
def qualifiesForStatutoryRehabAllowance
    (necessaryForWorkLife : Bool)
    (hasStatutoryRehabBasis : Bool) : Bool :=
  necessaryForWorkLife && hasStatutoryRehabBasis

/-- Liikuntalaki 5 §: Municipality has a statutory duty to create local conditions for physical activity. -/
def municipalityHasSportsDuty : Bool := true

/-! ## Formal Higher-Ed, Vocational & Youth Law Theorems -/

/-- Nuorisolaki 3 §: Age 28 is statutorily a youth; age 29+ is NOT. -/
theorem youth_act_under_29_boundary (age : Nat) :
    isStatutoryYouth 28 = true ∧
    (age ≥ 29 → isStatutoryYouth age = false) := by
  constructor
  · decide
  · intro h
    unfold isStatutoryYouth
    have hnot : ¬ (age < 29) := by omega
    simp [hnot]

/-- AMKL 30 § & Ammatillinen koulutuslaki 10 §: A 3.5-year (7 half-year) AMK degree grants
    4.5 years (9 half-years) study right; 180 competence points completes vocational upper secondary. -/
theorem amk_and_vocational_verified :
    amkMaxStudyHalfYears 7 = 9 ∧
    hasCompletedStandardVocationalScope 180 = true ∧
    hasCompletedStandardVocationalScope 179 = false := by
  decide

end FinnishLaw.Social.AMKAmmatillinenNuorisoJaLiikunta
