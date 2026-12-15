import FinnishLaw.Core.Provenance

/-!
# Opintotukilaki (65/1994), Varhaiskasvatuslaki (540/2018) & Yliopistolaki (558/2009)
Student Financial Aid Act (2026), Early Childhood Education Act & Universities Act

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Opintotukilaki (65/1994): `1994/65/fin@20260635`
   - 7 §: Maximum higher-education financial aid = **54 months** (or **57 months** for 360 ECTS degrees).
   - 17 § (2026!): Student's annual free-income limit (*vapaa tulo*) =
     `1,040 € × aidedMonths + 3,120 € × (12 - aidedMonths)`!
2. Varhaiskasvatuslaki (540/2018): `2018/540/fin@20251452`
   - 12 §: Subjective right to municipal ECEC starts from the beginning of the calendar month in
     which the child turns **9 months** (unless full parental allowance is paid for the same period)
     until compulsory education begins.
3. Yliopistolaki (558/2009): `2009/558/fin@20260595`
   - 40 & 41 §: Normative duration = **3 yrs** Bachelor + **2 yrs** Master (5 yrs combined), with
     statutory right to study = normative + **2 yrs** (combined) or normative + **1 yr** (single degree)!
-/

namespace FinnishLaw.Social.OpintoKoulutusJaVarhaiskasvatus

open FinnishLaw.Core

/-! ## Part I: Opintotukilaki (65/1994, 7 & 17 § — 2026 Consolidated) -/

def maxHigherEdAidMonths (totalECTS : Nat) : Nat :=
  if totalECTS ≥ 360 then 57 else 54

/-- Opintotukilaki 17 § (2026): Annual student free-income limit (*vapaa tulo*) in Euros
    for `aidedMonths` (clamped at 12): `1,040 € / aided month + 3,120 € / unaided month`. -/
def studentAnnualFreeIncomeEuros2026 (aidedMonths : Nat) : Nat :=
  let m := min aidedMonths 12
  1040 * m + 3120 * (12 - m)

/-! ## Part II: Varhaiskasvatuslaki (540/2018, 12 §) -/

/-- Varhaiskasvatuslaki 12 §: Whether a child has a statutory right to municipal ECEC
    (age ≥ 9 months, below compulsory education, and not receiving full parental allowance). -/
def hasSubjectiveRightToECEC
    (ageMonths : Nat)
    (inCompulsoryEducation : Bool)
    (receivingFullParentalAllowance : Bool) : Bool :=
  ageMonths ≥ 9 && !inCompulsoryEducation && !receivingFullParentalAllowance

/-! ## Part III: Yliopistolaki (558/2009, 40 & 41 §) -/

inductive UniversityStudyTrack where
  | bachelorOnly             -- 40–41 §: 3 yrs normative + 1 yr extra = 4 yrs
  | masterOnly               -- 40–41 §: 2 yrs normative + 2 yrs extra = 4 yrs (ordinary 2-yr Master)
  | combinedBachelorMaster   -- 40–41 §: 5 yrs normative + 2 yrs extra = 7 yrs
  deriving DecidableEq, Repr, BEq

def statutoryMaxStudyYears (track : UniversityStudyTrack) : Nat :=
  match track with
  | .bachelorOnly => 4
  | .masterOnly => 4
  | .combinedBachelorMaster => 7

/-! ## Formal Student Aid, ECEC & Universities Act Theorems -/

/-- Opintotukilaki 17 § (2026): Returning or cancelling 1 month of student financial aid (`m + 1 → m`,
    with `m < 12`) increases the student's annual free-income limit by EXACTLY **2,080 €**! -/
theorem returning_one_aid_month_adds_2080_euros (m : Nat) (hm : m < 12) :
    studentAnnualFreeIncomeEuros2026 m = studentAnnualFreeIncomeEuros2026 (m + 1) + 2080 := by
  unfold studentAnnualFreeIncomeEuros2026
  dsimp only
  omega

/-- Opintotukilaki 17 § (2026): Standard 9-month academic year grants an exact 18,720 € free-income limit,
    and 12 aided months grants 12,480 €. -/
theorem student_free_income_benchmarks_2026 :
    studentAnnualFreeIncomeEuros2026 9 = 18720 ∧
    studentAnnualFreeIncomeEuros2026 12 = 12480 ∧
    studentAnnualFreeIncomeEuros2026 0 = 37440 := by
  decide

/-- Varhaiskasvatuslaki 12 §: Receiving full Kela parental allowance pauses the right to municipal ECEC
    for that period (partial parental allowance for part-time work does NOT bar ECEC). -/
theorem full_parental_allowance_pauses_ecec (age : Nat) (comp : Bool) :
    hasSubjectiveRightToECEC age comp true = false := by
  unfold hasSubjectiveRightToECEC
  simp

/-- Yliopistolaki 40–41 §: Combined Bachelor + Master track grants 7 years statutory right to study. -/
theorem university_combined_study_right_7_years :
    statutoryMaxStudyYears .combinedBachelorMaster = 7 ∧
    statutoryMaxStudyYears .bachelorOnly = 4 := by
  decide

end FinnishLaw.Social.OpintoKoulutusJaVarhaiskasvatus
