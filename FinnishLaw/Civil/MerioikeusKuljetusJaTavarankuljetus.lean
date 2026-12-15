import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Tiekuljetussopimuslaki (345/1979), Merilaki (674/1994) & Ilmailulaki (864/2014)
Road Transport Contracts Act, Maritime Act & Aviation Act

Sources: Finlex Open Data consolidated statutes
1. Tiekuljetussopimuslaki (345/1979, TKSL): `1979/345/fin@20181124`
   - 32 §: Domestic road carrier liability capped at **20 € per missing kg** gross weight.
   - 41 §: Limitation period = **1 year** (or **3 years** in case of intent or gross negligence).
2. Merilaki (674/1994): `1994/674/fin@20250270`
   - 13 luku 30 § (Hague-Visby): Sea carrier cargo liability capped at `max (667 SDR × packages) (2 SDR × kg)`!
   - 19 luku 1 §: Salvage claim limitation = **2 years** from completion of salvage.
3. Ilmailulaki (864/2014): `2014/864/fin@20250697`
   - 136 §: **Strict (no-fault) joint and several liability** of aircraft owner, holder, and operator
     for third-party ground damage (persons or property not carried aboard), excluding pure
     security-interest / lessor entities when the operator is registered in the transport register!
-/

namespace FinnishLaw.Civil.MerioikeusKuljetusJaTavarankuljetus

open FinnishLaw.Core

/-! ## Part I: Tiekuljetussopimuslaki (345/1979, 32 & 41 §) -/

/-- TKSL 32 § 2 mom.: Domestic road carrier maximum payout in Euro cents for `missingKg`
    (capped at 20 €/kg, unless intent/gross negligence pierces the cap). -/
def domesticRoadCarrierLiabilityCents
    (provenLossCents : NatCents)
    (missingKg : Nat)
    (intentOrGrossNegligence : Bool := false) : NatCents :=
  if intentOrGrossNegligence then provenLossCents
  else min provenLossCents (missingKg * euros 20)

/-- TKSL 41 §: Road-carriage claim limitation in years (1 year standard, 3 years if intent/gross negligence). -/
def roadCarriageLimitationYears (intentOrGrossNegligence : Bool) : Nat :=
  if intentOrGrossNegligence then 3 else 1

/-! ## Part II: Merilaki (674/1994, 13 luku 30 §) -/

/-- Merilaki 13 luku 30 §: Hague-Visby statutory sea-cargo liability ceiling in SDR units:
    the HIGHER of `667 SDR × packages` and `2 SDR × grossKg`! -/
def maritimeCargoCapSDR (packages grossKg : Nat) : Nat :=
  max (667 * packages) (2 * grossKg)

/-! ## Part III: Ilmailulaki (864/2014, 136 §) -/

/-- Ilmailulaki 136 § 2 mom.: Strict (no-fault) third-party ground damage liability of an
    aircraft party (exempts a pure lessor / retention-of-title financier if operator is registered). -/
def isStrictlyLiableForAviationGroundDamage
    (isThirdPartyNotOnBoard : Bool)
    (isLessorOrSecurityHolderOnly : Bool)
    (operatorRegisteredInTransportRegister : Bool) : Bool :=
  isThirdPartyNotOnBoard && !(isLessorOrSecurityHolderOnly && operatorRegisteredInTransportRegister)

/-! ## Formal Transport, Maritime & Aviation Theorems -/

/-- TKSL 32 §: Absent intent or gross negligence, domestic road carrier liability NEVER exceeds `20 € × kg`. -/
theorem domestic_road_cap_bounded (loss kg : Nat) :
    domesticRoadCarrierLiabilityCents loss kg false ≤ kg * euros 20 := by
  unfold domesticRoadCarrierLiabilityCents
  dsimp only [NatCents]
  simp only [Bool.false_eq_true, ↓reduceIte]
  exact Nat.min_le_right loss (kg * euros 20)

/-- Merilaki 13 luku 30 §: For any single package weighing > 333 kg (e.g., 500 kg machinery),
    the weight-based `2 SDR/kg` limit strictly exceeds the `667 SDR/package` limit! -/
theorem maritime_heavy_package_uses_weight_cap (kg : Nat) (h : kg ≥ 334) :
    maritimeCargoCapSDR 1 kg = 2 * kg := by
  unfold maritimeCargoCapSDR
  omega

/-- Ilmailulaki 136 § 2 mom.: An aircraft operator/owner is strictly liable for third-party
    ground damage regardless of fault, whereas a registered lessor/financier is exempt. -/
theorem aviation_strict_liability_and_lessor_exemption (reg : Bool) :
    isStrictlyLiableForAviationGroundDamage true false reg = true ∧
    isStrictlyLiableForAviationGroundDamage true true true = false := by
  unfold isStrictlyLiableForAviationGroundDamage
  simp

end FinnishLaw.Civil.MerioikeusKuljetusJaTavarankuljetus
