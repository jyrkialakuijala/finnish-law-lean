import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Patient Insurance, Environmental Damages, Nuclear Liability, Lost Property & Burial Act (5 Statutes)

Sources: Finlex Open Data consolidated statutes
1. Potilasvakuutuslaki (948/2019): `2019/948/fin@20250783` (24 § no contributory-negligence reduction unless intent/gross negligence!)
2. Ympäristövahinkolaki (737/1994): `1994/737/fin@20180566` (7 § strict no-fault operator liability for environmental damage)
3. Ydinvastuulaki (484/1972): `1972/484/fin@20211061` (18 § **UNLIMITED** operator liability inside Finland; **1.2 B€** cap outside Finland!)
4. Löytötavaralaki (778/1988): `1988/778/fin@20250559` (10 & 14 § ownership transfers to finder after 3 months unclaimed; no reward for institutional/official finds)
5. Hautaustoimilaki (457/2003): `2003/457/fin@20250605` (18 § ashes released only for permanent placement in one location with written declaration)
-/

namespace FinnishLaw.Civil.PotilasYmparistoYdinJaLoyto

open FinnishLaw.Core

/-! ## 1. Ydinvastuulaki (484/1972, 18 §) — Unlimited Domestic vs 1.2 B€ Foreign Nuclear Liability -/

/-- Ydinvastuulaki 18 §: Recoverable liability of a Finnish nuclear power-plant operator:
    UNLIMITED for damage inside Finland; capped at 1,200,000,000 € for damage outside Finland! -/
def nuclearOperatorLiabilityCapEuros (damageOccurredInFinland : Bool) (provenDamageEuros : Nat) : Nat :=
  if damageOccurredInFinland then provenDamageEuros
  else min provenDamageEuros 1200000000

/-! ## 2. Potilasvakuutuslaki (948/2019, 24 §) & Ympäristövahinkolaki (737/1994, 7 §) -/

/-- Potilasvakuutuslaki 24 § 2 mom.: Patient's own ordinary negligence NEVER reduces patient
    insurance compensation (only intent or gross negligence allows reduction). -/
def mayReducePatientCompensationForOwnConduct (patientIntentOrGrossNegligence : Bool) : Bool :=
  patientIntentOrGrossNegligence

/-- Ympäristövahinkolaki 7 §: Operator is strictly liable for environmental damage from operations
    regardless of fault (`causedByOperation` alone suffices!). -/
def isStrictlyLiableForEnvironmentalDamage (causedByActivity _operatorWasNegligent : Bool) : Bool :=
  causedByActivity

/-! ## 3. Löytötavaralaki (778/1988, 10 & 14 §) & Hautaustoimilaki (457/2003, 18 §) -/

/-- Löytötavaralaki 14 §: Unclaimed lost property transfers to the finder after ≥ 3 months (90 days). -/
def transfersLostPropertyToFinder (unclaimedDays : Nat) (isInstitutionalFind : Bool) : Bool :=
  !isInstitutionalFind && unclaimedDays ≥ 90

/-- Hautaustoimilaki 18 §: Crematorium may release ashes only when written permanent-placement
    notice has been filed and no unlawful handling is suspected. -/
def mayReleaseCremationAshes (writtenPlacementNoticeGiven unlawfulHandlingSuspected : Bool) : Bool :=
  writtenPlacementNoticeGiven && !unlawfulHandlingSuspected

/-! ## Formal Strict Liability & Special Tort Theorems -/

/-- Ydinvastuulaki 18 §: Nuclear damage occurring in Finland is ALWAYS compensated in full with
    no Euro ceiling, whereas foreign damage is capped at 1.2 billion Euros! -/
theorem nuclear_liability_unlimited_in_finland (dmg : Nat) :
    nuclearOperatorLiabilityCapEuros true dmg = dmg ∧
    nuclearOperatorLiabilityCapEuros false dmg ≤ 1200000000 := by
  unfold nuclearOperatorLiabilityCapEuros
  exact ⟨rfl, Nat.min_le_right dmg 1200000000⟩

/-- Ympäristövahinkolaki 7 § & Potilasvakuutuslaki 24 §: Strict environmental liability holds even
    with zero negligence; ordinary patient negligence never reduces patient compensation. -/
theorem strict_environmental_and_patient_protection (neg : Bool) :
    isStrictlyLiableForEnvironmentalDamage true neg = true ∧
    mayReducePatientCompensationForOwnConduct false = false := by
  exact ⟨rfl, rfl⟩

end FinnishLaw.Civil.PotilasYmparistoYdinJaLoyto
