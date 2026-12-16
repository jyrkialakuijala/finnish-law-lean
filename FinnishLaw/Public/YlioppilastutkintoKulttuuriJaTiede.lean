import FinnishLaw.Core.Provenance

/-!
# Matriculation Examination, Adult & Arts Education, Museums, Built Heritage & Academy of Finland (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2016–2026!)
1. Laki ylioppilastutkinnosta (502/2019): `2019/502/fin@20250617` (min **5** exam subjects incl. mother tongue + ≥ 1 advanced-level test, completed within **3** consecutive exam rounds!)
2. Laki vapaasta sivistystyöstä (632/1998): `1998/632/fin@20260707`
3. Laki taiteen perusopetuksesta (633/1998): `1998/633/fin@20251457`
4. Museolaki (314/2019): `2019/314/fin@`
5. Laki rakennusperinnön suojelemisesta (498/2010): `2010/498/fin@20250808`
6. Laki kulttuuriesineiden maastaviennin rajoittamisesta (933/2016): `2016/933/fin@` (export permit for cultural objects!)
7. Laki Suomen Akatemiasta (922/2009): `2009/922/fin@20250513`
8. Laki Opetushallituksesta (564/2016): `2016/564/fin@20210683`
9. Laki Kansallisgalleriasta (889/2013): `2013/889/fin@20220943`
10. Laki opetus- ja kulttuuritoimen rahoituksesta (1705/2009): `2009/1705/fin@20251371`
-/

namespace FinnishLaw.Public.YlioppilastutkintoKulttuuriJaTiede

open FinnishLaw.Core

/-- Laki ylioppilastutkinnosta (502/2019, 10–12 §): Passing the Finnish Matriculation Examination
    (*ylioppilastutkinto*) requires ≥ 5 passed exams (mother tongue + ≥ 4 others, with ≥ 1 advanced
    syllabus *pitkä oppimäärä*) completed within at most **3** consecutive exam sessions! -/
def passesMatriculationStructure
    (passedExamCount : Nat)
    (passedMotherTongue : Bool)
    (hasAtLeastOneAdvancedExam : Bool)
    (consecutiveSessionsUsed : Nat) : Bool :=
  passedExamCount ≥ 5 && passedMotherTongue &&
  hasAtLeastOneAdvancedExam && consecutiveSessionsUsed ≤ 3

/-- Laki kulttuuriesineiden maastaviennin rajoittamisesta (933/2016): Exporting a protected
    national cultural object outside Finland requires a prior export licence. -/
def mayExportProtectedCulturalObject (hasExportPermit : Bool) : Bool :=
  hasExportPermit

/-- Laki rakennusperinnön suojelemisesta (498/2010): Protected built-heritage structure may not
    be altered/demolished contrary to its protection order without an authority exemption. -/
def isBuiltHeritageAlterationLawful (compliesWithProtectionOrder hasAuthorityExemption : Bool) : Bool :=
  compliesWithProtectionOrder || hasAuthorityExemption

theorem matriculation_5_exams_and_3_sessions_verified (n : Nat) :
    passesMatriculationStructure 5 true true 3 = true ∧
    passesMatriculationStructure 4 true true 2 = false ∧
    (n > 3 → passesMatriculationStructure 5 true true n = false) ∧
    mayExportProtectedCulturalObject false = false := by
  refine ⟨rfl, rfl, ?_, rfl⟩
  intro h
  unfold passesMatriculationStructure
  have hnot : ¬ (n ≤ 3) := by omega
  simp [hnot]

end FinnishLaw.Public.YlioppilastutkintoKulttuuriJaTiede
