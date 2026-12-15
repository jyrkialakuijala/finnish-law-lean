import FinnishLaw.Core.Provenance

/-!
# Family, Custody, Adoption, Names, Cohabitation & Continuing Powers of Attorney (5 Statutes)

Sources: Finlex Open Data consolidated statutes
1. Laki lapsen huollosta ja tapaamisoikeudesta (361/1983): `1983/361/fin@20250552` (4, 11 §)
2. Adoptiolaki (22/2012): `2012/22/fin@20250535` (6 § age 25–50, 7 § age gap 18–45, 10 § child ≥ 12 consent)
3. Etu- ja sukunimilaki (946/2017): `2017/946/fin@20220630` (1 § 1..4 forenames, 6 § common surname)
4. Avopuolisolaki (26/2011): `2011/26/fin@20191147` (3 § ≥ 5 yrs cohabitation OR common child, unmarried)
5. Laki edunvalvontavaltuutuksesta (648/2007): `2007/648/fin@20260113` (5–6 § age ≥ 18, written + 2 simultaneous witnesses)
-/

namespace FinnishLaw.Family.PerheLapsiJaValtuutus

open FinnishLaw.Core

/-! ## 1. Adoptiolaki (22/2012, 6, 7 & 10 §) -/

/-- Standard minor-adoption age and consent eligibility under Adoptiolaki 6, 7 & 10 §:
    - Adopter age 25..50, age difference to minor 18..45, and mandatory child consent if child ≥ 12. -/
def isStandardMinorAdoptionEligible
    (adopterAge childAge : Nat)
    (childConsents : Bool) : Bool :=
  childAge < 18 &&
  25 ≤ adopterAge && adopterAge ≤ 50 &&
  18 ≤ adopterAge - childAge && adopterAge - childAge ≤ 45 &&
  (childAge < 12 || childConsents)

/-! ## 2. Etu- ja sukunimilaki (946/2017, 1 §) -/

/-- Nimilaki 1 §: Every person must have at least 1 and at most 4 forenames. -/
def isForenameCountValid (count : Nat) : Bool :=
  1 ≤ count && count ≤ 4

/-! ## 3. Avopuolisolaki (26/2011, 3 §) -/

/-- Avopuolisolaki 3 §: Statutory cohabiting partners (*avopuolisot*) covered by the Act:
    unmarried, living in a joint household for ≥ 5 years OR having/having had a common/joint-custody child. -/
def qualifiesUnderCohabitationAct
    (unmarried : Bool)
    (cohabitationYears : Nat)
    (hasCommonOrJointCustodyChild : Bool) : Bool :=
  unmarried && (cohabitationYears ≥ 5 || hasCommonOrJointCustodyChild)

/-! ## 4. Laki edunvalvontavaltuutuksesta (648/2007, 5–6 §) & Lapsenhuoltolaki (361/1983, 11 §) -/

/-- Edunvalvontavaltuutuslaki 5–6 §: Formal validity of a continuing power of attorney
    (principal ≥ 18 with understanding, in writing, signed before 2 simultaneously present witnesses). -/
def isContinuingPowerOfAttorneyFormallyValid
    (principalAge : Nat)
    (understandsSignificance : Bool)
    (inWriting : Bool)
    (simultaneousWitnessCount : Nat) : Bool :=
  principalAge ≥ 18 && understandsSignificance && inWriting && simultaneousWitnessCount ≥ 2

/-- Lapsenhuoltolaki 11 §: Child's own wishes and views must be ascertained whenever possible
    given age and maturity; mandatory hearing once age ≥ 12 in contested matters. -/
def mustAscertainChildViews (childAge : Nat) (sufficientlyMature : Bool) : Bool :=
  childAge ≥ 12 || sufficientlyMature

/-! ## Formal Family & Continuing Power of Attorney Theorems -/

/-- Adoptiolaki 10 §: A 12-year-old (or older) child CANNOT be adopted without consent. -/
theorem adoption_requires_consent_at_age_12 (adopterAge childAge : Nat) (h : childAge ≥ 12) :
    isStandardMinorAdoptionEligible adopterAge childAge false = false := by
  unfold isStandardMinorAdoptionEligible
  have hnot : ¬ (childAge < 12) := by omega
  simp [hnot]

/-- Avopuolisolaki 3 § 2 mom.: A person who is still married NEVER qualifies under the Cohabitation Act. -/
theorem married_person_excluded_from_cohabitation_act (yrs : Nat) (child : Bool) :
    qualifiesUnderCohabitationAct false yrs child = false := by
  rfl

/-- Edunvalvontavaltuutuslaki 6 §: Fewer than 2 simultaneous witnesses renders the power of attorney invalid. -/
theorem continuing_poa_requires_two_witnesses (age w : Nat) (u wr : Bool) (hw : w < 2) :
    isContinuingPowerOfAttorneyFormallyValid age u wr w = false := by
  unfold isContinuingPowerOfAttorneyFormallyValid
  have hnot : ¬ (w ≥ 2) := by omega
  simp [hnot]

/-- Nimilaki 1 §: 0 forenames and 5+ forenames are both invalid; 1..4 are valid. -/
theorem forename_count_bounds :
    isForenameCountValid 0 = false ∧
    isForenameCountValid 1 = true ∧
    isForenameCountValid 4 = true ∧
    isForenameCountValid 5 = false := by
  decide

end FinnishLaw.Family.PerheLapsiJaValtuutus
