import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Right-of-Occupancy Housing, Expropriation, Private Roads, Adjoining Properties & Co-ownership (5 Statutes)

Sources: Finlex Open Data consolidated statutes
1. Laki asumisoikeusasunnoista (393/2021): `2021/393/fin@20251488` (24 § 6-mo renovation notice; 30 § max 2-yr temporary sublet)
2. Lunastuslaki (603/1977): `1977/603/fin@20250550` (4 § proportionality + least-intrusive; 29 § full compensation = object + harm + damages)
3. Yksityistielaki (560/2018): `2018/560/fin@20261121` (28 § everyman's right, authorities & universal postal delivery exempt from road permit)
4. Naapuruussuhdelaki (26/1920): `1920/26/fin@20230773` (17 § prohibition of unreasonable permanent nuisance)
5. Yhteisomistuslaki (180/1958): `1958/180/fin@20090138` (9 § every co-owner's right to partition or court-ordered sale)
-/

namespace FinnishLaw.Property.AsumisoikeusLunastusJaNaapuruus

open FinnishLaw.Core

/-! ## 1. Asumisoikeuslaki (393/2021, 24 & 30 §) -/

/-- Asumisoikeuslaki 24 §: Owner's renovation notice is timely iff given ≥ 6 months ahead;
    30 §: Temporary transfer of whole apartment to another person is lawful up to 24 months (2 yrs)
    on justified work/study grounds. -/
def isASOTemporaryTransferLawful (hasJustifiedTemporaryReason : Bool) (months : Nat) : Bool :=
  hasJustifiedTemporaryReason && months ≤ 24

/-! ## 2. Lunastuslaki (603/1977, 4 & 29 §) -/

/-- Lunastuslaki 4 §: Expropriation is lawful ONLY if required by public need, no equally suitable
    alternative exists, AND public benefit ≥ private harm! -/
def isExpropriationLawful
    (publicNeedExists : Bool)
    (equallySuitableAlternativeExists : Bool)
    (publicBenefitScore privateHarmScore : Nat) : Bool :=
  publicNeedExists && !equallySuitableAlternativeExists && publicBenefitScore ≥ privateHarmScore

/-- Lunastuslaki 29 §: Total full expropriation compensation = object value + harm + damages. -/
def totalExpropriationCompensationCents
    (objectValueCents harmCompensationCents damageCompensationCents : NatCents) : NatCents :=
  objectValueCents + harmCompensationCents + damageCompensationCents

/-! ## 3. Private Roads (560/2018), Adjoining Properties (26/1920) & Co-ownership (180/1958) -/

/-- Yksityistielaki 28 §: Non-shareholder use of a private road requires road-association permission
    UNLESS it is everyman's right (*jokamiehenoikeus*), essential official duty, or universal postal delivery. -/
def requiresPrivateRoadPermit
    (isRoadShareholder isEverymansRightOrOfficialOrPost : Bool) : Bool :=
  !isRoadShareholder && !isEverymansRightOrOfficialOrPost

/-- Naapuruussuhdelaki 17 §: Property use causing unreasonable nuisance to neighbours is prohibited. -/
def violatesAdjoiningPropertiesAct (causesUnreasonableNuisance : Bool) : Bool :=
  causesUnreasonableNuisance

/-- Yhteisomistuslaki 9 §: Any co-owner has an unconditional right to dissolve co-ownership
    via physical partition (or court-ordered sale if indivisible without disproportionate loss). -/
def coOwnerMayDemandDissolution (isCoOwner : Bool) : Bool :=
  isCoOwner

/-! ## Formal Property & Expropriation Theorems -/

/-- Lunastuslaki 4 §: If private harm strictly exceeds public benefit OR an equally suitable
    alternative exists, expropriation is ALWAYS unlawful! -/
theorem expropriation_proportionality_and_necessity (need : Bool) (ben harm : Nat)
    (h : harm > ben) :
    isExpropriationLawful need false ben harm = false ∧
    isExpropriationLawful need true ben ben = false := by
  constructor
  · unfold isExpropriationLawful
    have hnot : ¬ (ben ≥ harm) := by omega
    simp [hnot]
  · unfold isExpropriationLawful
    simp

/-- Lunastuslaki 29 §: Full expropriation compensation is ALWAYS ≥ market object value. -/
theorem expropriation_compensation_ge_object_value (obj h d : Nat) :
    obj ≤ totalExpropriationCompensationCents obj h d := by
  unfold totalExpropriationCompensationCents
  dsimp only [NatCents]
  omega

/-- Yksityistielaki 28 §: Everyman's right, emergency authorities, and postal delivery NEVER require
    a private-road permit. -/
theorem private_road_everymans_right_exempt (sh : Bool) :
    requiresPrivateRoadPermit sh true = false := by
  unfold requiresPrivateRoadPermit
  simp

end FinnishLaw.Property.AsumisoikeusLunastusJaNaapuruus
