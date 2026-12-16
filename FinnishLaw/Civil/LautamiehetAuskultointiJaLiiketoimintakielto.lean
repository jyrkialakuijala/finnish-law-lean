import FinnishLaw.Core.Provenance

/-!
# District Court Lay Judges, Court Training (Auskultointi), Business Prohibition & EU Civil Enforcement (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2012–2026)
1. Laki perintöasioista annetun asetuksen soveltamisesta (682/2015, EU Succession): `2015/682/fin@20191152`
2. Laki kuluttajaneuvonnasta (800/2008): `2008/800/fin@20120676`
3. Laki oikeushallinnon valtakunnallisesta tietojärjestelmästä (372/2010): `2010/372/fin@20190035`
4. Laki käräjäoikeuden lautamiehistä (675/2016): `2016/675/fin@20200848` (2 § age **25–64**, Finnish citizen, municipal resident, solvent, not court/RISE official)
5. Laki konkurssi- ja yrityssaneerausrekisteristä (137/2004): `2004/137/fin@20260384`
6. Laki velkajärjestelyrekisteristä (368/2017): `2017/368/fin@20260386` (6 § same-day entry for opening & interim stay)
7. Laki liiketoimintakiellosta (1059/1985): `1985/1059/fin@20260796` (5 § statutory business prohibition duration **3–7 years**)
8. Laki tuomioistuinharjoittelusta (674/2016): `2016/674/fin@20260401` (2 § court training consists of two 6-month periods = **12 months**)
9. Laki riitauttamattomia vaatimuksia koskevasta eurooppalaisesta täytäntöönpanoperusteesta (825/2005): `2005/825/fin@`
10. Laki elatusvelvoitteita koskevan neuvoston asetuksen soveltamisesta (1077/2010): `2010/1077/fin@20130298`
-/

namespace FinnishLaw.Civil.LautamiehetAuskultointiJaLiiketoimintakielto

open FinnishLaw.Core

/-- Laki käräjäoikeuden lautamiehistä (675/2016) 2 §: A District Court lay judge (lautamies)
    must be a Finnish citizen residing in the court district, aged at least 25 and under 65,
    not bankrupt or legally restricted, and not holding a prohibited judicial/prison office. -/
def layJudgeEligible (ageYears : Nat) (isCitizenInDistrict solventAndCapable holdsProhibitedOffice : Bool) : Bool :=
  decide (25 ≤ ageYears ∧ ageYears < 65) && isCitizenInDistrict && solventAndCapable && !holdsProhibitedOffice

/-- Laki tuomioistuinharjoittelusta (674/2016) 2 §: Statutory duration of Finnish court
    training (tuomioistuinharjoittelu / auskultointi): 2 × 6 months = 12 months. -/
def courtTrainingTotalMonths : Nat := 12

/-- Laki liiketoimintakiellosta (1059/1985) 5 §: Business prohibition order is imposed
    for at least 3 years and at most 7 years. -/
def businessProhibitionDurationLawful (years : Nat) : Bool :=
  decide (3 ≤ years ∧ years ≤ 7)

theorem lay_judge_bounds_court_training_and_business_ban (age : Nat) :
    (layJudgeEligible age true true false = true → 25 ≤ age ∧ age < 65) ∧
    layJudgeEligible 24 true true false = false ∧
    layJudgeEligible 65 true true false = false ∧
    courtTrainingTotalMonths = 12 ∧
    businessProhibitionDurationLawful 3 = true ∧
    businessProhibitionDurationLawful 7 = true ∧
    businessProhibitionDurationLawful 8 = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
  intro h
  unfold layJudgeEligible at h
  simp only [Bool.and_true, Bool.not_false, decide_eq_true_eq] at h
  exact h

end FinnishLaw.Civil.LautamiehetAuskultointiJaLiiketoimintakielto
