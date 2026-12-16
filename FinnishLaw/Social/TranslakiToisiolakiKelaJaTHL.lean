import FinnishLaw.Core.Provenance

/-!
# Legal Gender Recognition (Translaki 2023), Secondary Use of Health Data (Toisiolaki), Kela & THL (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2023–2026)
1. Laki Kansaneläkelaitoksesta (731/2001, Kela): `2001/731/fin@20251057`
2. Laki Terveyden ja hyvinvoinnin laitoksesta (668/2008, THL): `2008/668/fin@20251163`
3. Laki Lääkealan turvallisuus- ja kehittämiskeskuksesta (593/2009, Fimea): `2009/593/fin@20250757`
4. Laki sosiaalihuollon ammattihenkilöistä (817/2015): `2015/817/fin@20260374`
5. Laki sukupuolen vahvistamisesta (295/2023, Translaki): `2023/295/fin@20231234` (1–2 §: adult ≥ **18**, Finnish citizen or resident, self-declaration to DVV, mandatory **30-day** reflection period before confirmation)
6. Laki potilasasiavastaavista ja sosiaaliasiavastaavista (739/2023): `2023/739/fin@20250763`
7. Laki sosiaali- ja terveystietojen toissijaisesta käytöstä (552/2019, Toisiolaki): `2019/552/fin@20260260` (4 § Findata independent permit authority at THL)
8. Steriloimislaki (283/1970): `1970/283/fin@20250596` (1 §: eligible upon own request if aged ≥ **30** OR has ≥ **3** minor children OR medical/genetic ground)
9. Geenitekniikkalaki (377/1995): `1995/377/fin@20260302`
10. Laki kosmeettisista valmisteista (492/2013): `2013/492/fin@20240240`
-/

namespace FinnishLaw.Social.TranslakiToisiolakiKelaJaTHL

open FinnishLaw.Core

/-- Laki sukupuolen vahvistamisesta (295/2023, Translaki) 1–2 §: Legal gender confirmation
    by DVV requires age ≥ 18, Finnish citizenship or Finnish residence, self-statement of
    permanent identification, and written confirmation at least 30 days after application. -/
def legalGenderConfirmationEligible (ageYears : Nat) (isCitizenOrResident : Bool)
    (daysSinceApplication : Nat) (confirmedInWriting : Bool) : Bool :=
  decide (ageYears ≥ 18) && isCitizenOrResident &&
  decide (daysSinceApplication ≥ 30) && confirmedInWriting

/-- Steriloimislaki (283/1970) 1 §: Statutory grounds for voluntary sterilisation on
    own request include age ≥ 30, having at least 3 children, or qualifying medical/health ground. -/
def voluntarySterilisationEligible (ageYears numberOfChildren : Nat) (hasMedicalOrContraceptionGround : Bool) : Bool :=
  decide (ageYears ≥ 30) || decide (numberOfChildren ≥ 3) || hasMedicalOrContraceptionGround

theorem translaki_reflection_period_and_sterilisation_grounds (age d : Nat) :
    (legalGenderConfirmationEligible age true d true = true → age ≥ 18 ∧ d ≥ 30) ∧
    legalGenderConfirmationEligible 18 true 29 true = false ∧
    legalGenderConfirmationEligible 18 true 30 true = true ∧
    voluntarySterilisationEligible 30 0 false = true ∧
    voluntarySterilisationEligible 25 3 false = true ∧
    voluntarySterilisationEligible 25 2 false = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl⟩
  intro h
  unfold legalGenderConfirmationEligible at h
  simp only [Bool.and_true, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

end FinnishLaw.Social.TranslakiToisiolakiKelaJaTHL
