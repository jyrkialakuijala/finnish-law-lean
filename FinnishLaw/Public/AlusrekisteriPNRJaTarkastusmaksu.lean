import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Ship Register, Maritime Safety, Air Passenger PNR, Vehicle Relocation & Transit Penalty Fare (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2019–2026)
1. Alusrekisterilaki (512/1993): `1993/512/fin@20260644` (1–2 §: mandatory registration for Finnish commercial vessels ≥ **15 m**; voluntary registration for commercial vessels **10–14 m**)
2. Laki aluksen teknisestä turvallisuudesta ja turvallisesta käytöstä (1686/2009): `2009/1686/fin@20241117`
3. Laki laivaväestä ja aluksen turvallisuusjohtamisesta (1687/2009): `2009/1687/fin@20230156`
4. Laki meriliikenteessä käytettävien alusten kilpailukyvyn parantamisesta (1277/2007): `2007/1277/fin@20211357`
5. Alusliikennepalvelulaki (623/2005, VTS): `2005/623/fin@20250482`
6. Laki lentoliikenteen matkustajarekisteritietojen käytöstä (657/2019, PNR): `2019/657/fin@20260424` (12 §: depersonalization/masking after **6 months**; mandatory deletion after **5 years** / 60 months)
7. Laki lentoasemaverkosta ja -maksuista (210/2011): `2011/210/fin@20240494`
8. Laki ajoneuvojen siirtämisestä (1508/2019): `2019/1508/fin@20250699` (5 §: relocation for unlawful road parking earliest after **2 days** / 48 hours unless causing safety hazard)
9. Laki kadun ja eräiden yleisten alueiden kunnossa- ja puhtaanapidosta (669/1978): `1978/669/fin@20250800`
10. Laki joukkoliikenteen tarkastusmaksusta (469/1979): `1979/469/fin@20190622` (5 §: inspection penalty fare capped at **40×** the lowest adult single fare; 9 § ne bis in idem bar against criminal prosecution)
-/

namespace FinnishLaw.Public.AlusrekisteriPNRJaTarkastusmaksu

open FinnishLaw.Core

/-- Alusrekisterilaki (512/1993) 1–2 §: Finnish merchant vessel registration regime by length. -/
inductive VesselRegistrationRegime | mandatory | voluntaryEligible | notEligible
  deriving DecidableEq, Repr, BEq

def finnishMerchantVesselRegistration (lengthMeters : Nat) : VesselRegistrationRegime :=
  if lengthMeters ≥ 15 then .mandatory
  else if lengthMeters ≥ 10 then .voluntaryEligible
  else .notEligible

/-- PNR-laki (657/2019) 12 §: Retention status of Passenger Name Record (PNR) data by
    months elapsed since transmission to the Passenger Information Unit:
    0..5 mo: full access; 6..59 mo: depersonalized (masked); ≥60 mo (5 years): must be deleted. -/
inductive PnrDataState | identifiable | depersonalizedMasked | mustDelete
  deriving DecidableEq, Repr, BEq

def pnrRetentionStatus (monthsSinceTransfer : Nat) : PnrDataState :=
  if monthsSinceTransfer ≥ 60 then .mustDelete
  else if monthsSinceTransfer ≥ 6 then .depersonalizedMasked
  else .identifiable

/-- Tarkastusmaksulaki (469/1979) 5 §: Public transport inspection fee must not exceed
    40 times the lowest adult single ticket price in the authority's area. -/
def maxPublicTransitInspectionFeeCents (lowestAdultSingleFareCents : NatCents) : NatCents :=
  40 * lowestAdultSingleFareCents

/-- Ajoneuvonsiirtolaki (1508/2019) 5 §: Standard relocation of an unlawfully parked
    vehicle on a public road is permitted once 2 days (48 hours) have elapsed. -/
def standardParkingRelocationPermitted (hoursUnlawfullyParked : Nat) : Bool :=
  decide (hoursUnlawfullyParked ≥ 48)

theorem vessel_pnr_and_transit_fee_rules (fare : Nat) :
    finnishMerchantVesselRegistration 15 = .mandatory ∧
    finnishMerchantVesselRegistration 12 = .voluntaryEligible ∧
    pnrRetentionStatus 6 = .depersonalizedMasked ∧
    pnrRetentionStatus 60 = .mustDelete ∧
    standardParkingRelocationPermitted 48 = true ∧
    maxPublicTransitInspectionFeeCents fare = 40 * fare := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Public.AlusrekisteriPNRJaTarkastusmaksu
