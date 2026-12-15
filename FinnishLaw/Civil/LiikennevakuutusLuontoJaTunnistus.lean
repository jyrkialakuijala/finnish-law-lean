import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Liikennevakuutuslaki (460/2016), Eläinten hyvinvointilaki (693/2023), Kalastuslaki (379/2015) & Tunnistuslaki (617/2009)
Motor Liability Insurance Act, Animal Welfare Act, Fishing Act & Strong Electronic Identification Act

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Liikennevakuutuslaki (460/2016, LVL): `2016/460/fin@20260047`
2. Laki eläinten hyvinvoinnista (693/2023, EHL): `2023/693/fin@20260545`
3. Kalastuslaki (379/2015, KalL): `2015/379/fin@20250632`
4. Laki vahvasta sähköisestä tunnistamisesta ja sähköisistä luottamuspalveluista (617/2009): `2009/617/fin@20260811`

Formalizes:
- LVL 38 §: Motor liability insurance property-damage cap = **5,000,000 €** per insured vehicle
  (while personal injury compensation has **NO upper Euro ceiling**!)
- EHL 16 § & 21 §: Mandatory pain relief for painful animal procedures (unless mild/momentary or
  urgent) & mandatory continuous drinking water in permanent mammal/bird housing!
- KalL 7 § & 79 §: Free general fishing rights (*onginta* angling & *pilkkiminen* ice fishing),
  and state fisheries management fee (*kalastonhoitomaksu*: 45 €/yr, 15 €/7d, 6 €/day) required
  ONLY for ages **18–69**!
- Tunnistuslaki 2 § & eIDAS: Strong electronic identification (*vahva sähköinen tunnistaminen*,
  e.g. Finnish BankID / Mobiilivarmenne) requires ≥ 2 independent authentication factors!
-/

namespace FinnishLaw.Civil.LiikennevakuutusLuontoJaTunnistus

open FinnishLaw.Core

/-! ## Part I: Liikennevakuutuslaki (460/2016, 38 §) — Motor Liability Caps -/

/-- LVL 38 §: Maximum statutory property-damage payout per liable motor insurance policy = 5,000,000 €. -/
def motorPropertyDamageCapCents : NatCents := euros 5000000

/-- Recoverable motor insurance payout: personal injury is UNCAPPED; property damage capped at 5M €! -/
def motorInsurancePayoutCents (isPersonalInjury : Bool) (provenLossCents : NatCents) : NatCents :=
  if isPersonalInjury then provenLossCents
  else min motorPropertyDamageCapCents provenLossCents

/-! ## Part II: Kalastuslaki (379/2015, 7 § & 79 §) — Finnish Fishing Rights & Fee -/

inductive FishingMethod where
  | hookAndLineAngling  -- Onginta (7 §: ALWAYS free, no fee!)
  | iceFishing          -- Pilkkiminen (7 §: ALWAYS free, no fee!)
  | lureOrOtherFishing  -- Viehekalastus ym. (79 §: requires fee for ages 18–69)
  deriving DecidableEq, Repr, BEq

/-- KalL 7 § & 79 §: Whether a fisher of age `ageYears` using `method` must pay the Finnish
    state fisheries management fee (*kalastonhoitomaksu*: 45 €/yr, 15 €/wk, 6 €/day). -/
def requiresFisheriesManagementFee (ageYears : Nat) (method : FishingMethod) : Bool :=
  match method with
  | .hookAndLineAngling | .iceFishing => false
  | .lureOrOtherFishing => 18 ≤ ageYears && ageYears ≤ 69

/-! ## Part III: Laki eläinten hyvinvoinnista (693/2023, 16 § & 21 §) -/

/-- EHL 21 § 2 mom.: Permanent housing for mammals or birds requires continuous water access
    (absent narrow statutory exceptions: newborn, veterinary restriction, extensive outdoor farming). -/
def compliesWithContinuousWaterRule
    (isPermanentMammalOrBirdHousing : Bool)
    (continuousWaterAvailable : Bool)
    (statutoryExceptionApplies : Bool := false) : Bool :=
  !isPermanentMammalOrBirdHousing || continuousWaterAvailable || statutoryExceptionApplies

/-! ## Part IV: Tunnistuslaki (617/2009) — Strong Electronic Identification -/

/-- Strong electronic identification (*vahva sähköinen tunnistaminen*) requires multi-factor
    authentication using at least 2 distinct independent factors (knowledge, possession, inherence). -/
structure ElectronicAuthFactors where
  hasKnowledgeFactor : Bool := false  -- PIN / password
  hasPossessionFactor : Bool := false -- Hardware token / SIM / mobile app
  hasInherenceFactor : Bool := false  -- Biometric (fingerprint / face)
  deriving DecidableEq, Repr, BEq

def ElectronicAuthFactors.factorCount (f : ElectronicAuthFactors) : Nat :=
  (if f.hasKnowledgeFactor then 1 else 0) +
  (if f.hasPossessionFactor then 1 else 0) +
  (if f.hasInherenceFactor then 1 else 0)

def meetsStrongAuthFactorRequirement (f : ElectronicAuthFactors) : Bool :=
  f.factorCount ≥ 2

/-! ## Formal Motor Insurance, Fishing, Animal Welfare & eID Theorems -/

/-- LVL 38 §: Motor liability property payout NEVER exceeds 5,000,000 €, whereas personal injury
    payout ALWAYS covers the full proven loss without statutory cap! -/
theorem motor_liability_cap_vs_uncapped_injury (loss : NatCents) :
    motorInsurancePayoutCents false loss ≤ euros 5000000 ∧
    motorInsurancePayoutCents true loss = loss := by
  unfold motorInsurancePayoutCents motorPropertyDamageCapCents
  exact ⟨Nat.min_le_left (euros 5000000) loss, rfl⟩

/-- KalL 7 § & 79 §: Children (< 18) and seniors (≥ 70) NEVER owe the fisheries management fee,
    and angling (*onginta*) / ice fishing (*pilkkiminen*) are free for ALL ages! -/
theorem fishing_fee_exemptions (age : Nat) (m : FishingMethod) :
    requiresFisheriesManagementFee age .hookAndLineAngling = false ∧
    requiresFisheriesManagementFee age .iceFishing = false ∧
    (age < 18 → requiresFisheriesManagementFee age m = false) ∧
    (70 ≤ age → requiresFisheriesManagementFee age m = false) := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · intro h
    cases m <;> simp [requiresFisheriesManagementFee]
    omega
  · intro h
    cases m <;> simp [requiresFisheriesManagementFee]
    omega

/-- Tunnistuslaki: A single-factor password alone NEVER qualifies as strong electronic identification. -/
theorem password_alone_not_strong_eid :
    meetsStrongAuthFactorRequirement { hasKnowledgeFactor := true } = false ∧
    meetsStrongAuthFactorRequirement { hasKnowledgeFactor := true, hasPossessionFactor := true } = true := by
  decide

end FinnishLaw.Civil.LiikennevakuutusLuontoJaTunnistus
