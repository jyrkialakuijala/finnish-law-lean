import FinnishLaw.Core.Provenance

/-!
# Land Lease, Antiquities, Building Energy Certificates, Real Estate Formation & Apartment Register (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2024–2026!)
1. Maanvuokralaki (258/1966): `1966/258/fin@20241051` (52 § residential building-plot lease = **30..100 years**!)
2. Muinaismuistolaki (295/1963): `1963/295/fin@20250620` (16 § unknown-owner find presumed **≥ 100 yrs** old must be delivered uncleaned to Heritage Agency!)
3. Laki rakennuksen energiatodistuksesta (50/2013): `2013/50/fin@20241010` (7 § mandatory public display in public-service buildings > **250 m²**!)
4. Kiinteistönmuodostamislaki (554/1995): `1995/554/fin@20261109` (20 § cadastral parceling *lohkominen* of bounded land/3D parcels)
5. Laki huoneistotietojärjestelmästä (1328/2018): `2018/1328/fin@20260645` (10 § electronic share registration takes legal effect retroactively from filing timestamp!)
-/

namespace FinnishLaw.Property.MaanvuokraMuinaismuistoEnergiaJaHuoneisto

open FinnishLaw.Core

/-! ## 1. Maanvuokralaki (258/1966, 52 §) -/

/-- Maanvuokralaki 52 §: Statutory validity of a residential land lease (*asuntoalueen vuokra*):
    - Always fixed-term ≤ 100 years;
    - If tenant constructs the primary buildings (*tontinvuokra*), MUST be ≥ 30 years! -/
def isResidentialLandLeaseTermLawful
    (leaseYears : Nat)
    (tenantBuildsPrimaryBuildings : Bool) : Bool :=
  1 ≤ leaseYears && leaseYears ≤ 100 && (!tenantBuildsPrimaryBuildings || leaseYears ≥ 30)

/-! ## 2. Muinaismuistolaki (295/1963, 16 §) & Energiatodistuslaki (50/2013, 7 §) -/

/-- Muinaismuistolaki 16 §: Unclaimed artifact find must be delivered uncleaned to the Finnish
    Heritage Agency whenever it is presumed ≥ 100 years old and owner is unknown. -/
def mustDeliverFindToHeritageAgency
    (ownerUnknown : Bool)
    (presumedAgeYears : Nat) : Bool :=
  ownerUnknown && presumedAgeYears ≥ 100

/-- Energiatodistuslaki 7 §: Public-authority premises open to the public MUST display the
    building's energy performance scale whenever floor area exceeds 250 m². -/
def mustPubliclyDisplayEnergyCertificate
    (isPublicAuthorityServiceBuilding : Bool)
    (floorAreaSqm : Nat) : Bool :=
  isPublicAuthorityServiceBuilding && floorAreaSqm > 250

/-! ## 3. Real Estate Formation (554/1995, 20 §) & Apartment Information System (1328/2018, 10 §) -/

/-- Kiinteistönmuodostamislaki 20 §: A bounded area or 3D volume (*määräala*) may be formed
    into an independent real estate unit by cadastral parceling (*lohkominen*). -/
def mayParcelIntoIndependentProperty (hasDefinedBoundariesOr3DExtent : Bool) : Bool :=
  hasDefinedBoundariesOr3DExtent

/-- Huoneistotietolaki 10 §: An approved electronic apartment-share registration takes effect
    from the date the application was marked pending (*vireilletulopäivä*). -/
def effectiveApartmentRegistrationDay (filingDay _approvalDay : Nat) (approved : Bool) : Option Nat :=
  if approved then some filingDay else none

/-! ## Formal Land Lease, Antiquities & Energy Certificate Theorems -/

/-- Maanvuokralaki 52 §: Any residential lease exceeding 100 years is unlawful, and a tenant-built
    residential plot lease shorter than 30 years is unlawful! -/
theorem residential_land_lease_30_to_100_bounds (y : Nat) :
    (y > 100 → isResidentialLandLeaseTermLawful y false = false ∧
               isResidentialLandLeaseTermLawful y true = false) ∧
    (y < 30 → isResidentialLandLeaseTermLawful y true = false) := by
  unfold isResidentialLandLeaseTermLawful
  constructor
  · intro h
    have hnot : ¬ (y ≤ 100) := by omega
    simp [hnot]
  · intro h
    have hnot : ¬ (y ≥ 30) := by omega
    simp [hnot]

/-- Muinaismuistolaki 16 § & Energiatodistuslaki 7 §: 100-year-old unknown-owner coin must be
    delivered to Heritage Agency; 251 m² public library must display its energy certificate. -/
theorem antiquities_100yr_and_energy_250sqm_verified :
    mustDeliverFindToHeritageAgency true 100 = true ∧
    mustDeliverFindToHeritageAgency true 99 = false ∧
    mustPubliclyDisplayEnergyCertificate true 251 = true ∧
    mustPubliclyDisplayEnergyCertificate true 250 = false := by
  decide

end FinnishLaw.Property.MaanvuokraMuinaismuistoEnergiaJaHuoneisto
