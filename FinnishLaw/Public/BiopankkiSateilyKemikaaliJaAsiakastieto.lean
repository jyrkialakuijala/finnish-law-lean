import FinnishLaw.Core.Provenance

/-!
# Biobanks, Radiation Safety, Chemicals, Sote Client Data & Health Professionals (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2023–2026!)
1. Biopankkilaki (688/2012): `2012/688/fin@20230671` (11–12 § written voluntary informed consent + unconditional withdrawal right)
2. Säteilylaki (859/2018): `2018/859/fin@20260776` (5–7 § justification, ALARA optimization & individual dose-limit principles)
3. Kemikaalilaki (599/2013): `2013/599/fin@20250981` (19 § hazard awareness & duty of care)
4. Asiakastietolaki (703/2023): `2023/703/fin@20261118` (53 § cross-sector sote access restricted to necessary data for joint service)
5. Ammattihenkilölaki (559/1994): `1994/559/fin@20260373` (2 § licensed vs title-protected healthcare professionals)
-/

namespace FinnishLaw.Public.BiopankkiSateilyKemikaaliJaAsiakastieto

open FinnishLaw.Core

/-! ## 1. Biopankkilaki (688/2012, 11 & 12 §) -/

/-- Biopankkilaki 11–12 §: Biobank sample collection is lawful ONLY with active, unwithdrawn,
    voluntary written informed consent. -/
def isBiobankSampleCollectionLawful
    (writtenInformedConsentGiven : Bool)
    (consentWithdrawn : Bool) : Bool :=
  writtenInformedConsentGiven && !consentWithdrawn

/-! ## 2. Säteilylaki (859/2018, 5–7 §) — Three Pillars of Radiation Protection -/

/-- Säteilylaki 5–7 §: Ionizing radiation practice is lawful ONLY when ALL THREE pillars hold:
    (1) Justification (`totalBenefit > totalHarm`), (2) ALARA Optimization, AND
    (3) Individual Dose Limitation (`individualDoseMicroSv ≤ statutoryLimitMicroSv`). -/
def compliesWithRadiationPrinciples
    (totalBenefitScore totalHarmScore : Nat)
    (alaraOptimized : Bool)
    (individualDoseMicroSv statutoryLimitMicroSv : Nat) : Bool :=
  totalBenefitScore > totalHarmScore &&
  alaraOptimized &&
  individualDoseMicroSv ≤ statutoryLimitMicroSv

/-! ## 3. Chemicals (599/2013), Sote Client Data (703/2023) & Health Professionals (559/1994) -/

def compliesWithChemicalsDutyOfCare (awareOfHazards exercisesSufficientCare : Bool) : Bool :=
  awareOfHazards && exercisesSufficientCare

def mayAccessCrossSectorSoteData (participatesInJointService dataNecessaryForService : Bool) : Bool :=
  participatesInJointService && dataNecessaryForService

inductive HealthProfessionalCredential where
  | licensed       -- Laillistettu ammattihenkilö (e.g. physician, nurse — exclusive right to practice)
  | titleProtected -- Nimikesuojattu ammattihenkilö (protected title)
  | unlicensed     -- Not authorized to use licensed practice / protected title
  deriving DecidableEq, Repr, BEq

def mayPracticeLicensedHealthProfession (c : HealthProfessionalCredential) : Bool :=
  c == .licensed

/-! ## Formal Bioethics, Radiation & Health Regulation Theorems -/

/-- Biopankkilaki 12 §: Withdrawing consent ALWAYS halts lawful collection/transfer. -/
theorem biobank_withdrawal_halts_collection (given : Bool) :
    isBiobankSampleCollectionLawful given true = false := by
  unfold isBiobankSampleCollectionLawful
  simp

/-- Säteilylaki 5 & 7 §: Exceeding the statutory individual dose limit OR failing net-benefit
    justification ALWAYS renders radiation practice unlawful! -/
theorem radiation_dose_limit_and_justification_mandatory (b h d lim : Nat) (opt : Bool) :
    (d > lim → compliesWithRadiationPrinciples b h opt d lim = false) ∧
    (b ≤ h → compliesWithRadiationPrinciples b h opt d lim = false) := by
  unfold compliesWithRadiationPrinciples
  constructor
  · intro hd
    have hnot : ¬ (d ≤ lim) := by omega
    simp [hnot]
  · intro hbh
    have hnot : ¬ (b > h) := by omega
    simp [hnot]

/-- Ammattihenkilölaki 2 §: Only licensed professionals may practice a licensed health profession. -/
theorem only_licensed_may_practice_licensed_profession :
    mayPracticeLicensedHealthProfession .licensed = true ∧
    mayPracticeLicensedHealthProfession .titleProtected = false ∧
    mayPracticeLicensedHealthProfession .unlicensed = false := by
  decide

end FinnishLaw.Public.BiopankkiSateilyKemikaaliJaAsiakastieto
