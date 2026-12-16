import FinnishLaw.Core.Provenance

/-!
# Medical Research, Organs/Tissues, Termination of Pregnancy, Fertility & Social Benefits (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2022–2026!)
1. Laki lääketieteellisestä tutkimuksesta (488/1999): `1999/488/fin@20251162` (ethics committee + written informed consent)
2. Kudoslaki (101/2001): `2001/101/fin@20221363` (opt-out deceased organ donation unless refusal known!)
3. Laki raskauden keskeyttämisestä (239/1970): `1970/239/fin@20250762` (1 & 5 § 2023/2025 reform: own request ≤ wk 12; permit ≤ wk 20; medical threat anytime!)
4. Hedelmöityshoitolaki (1237/2006): `2006/1237/fin@20250547` (donor-conceived child's right to learn donor identity at age **18**!)
5. Terveydensuojelulaki (763/1994): `1994/763/fin@20250790`
6. Laki sosiaalihuollon asiakkaan asemasta ja oikeuksista (812/2000): `2000/812/fin@20230739`
7. Elatustukilaki (580/2008): `2008/580/fin@20260622` (Kela maintenance allowance for child < 18)
8. Laki vammaisetuuksista (570/2007): `2007/570/fin@20260983` (3-tier basic/elevated/highest disability allowance)
9. Laki eläkkeensaajan asumistuesta (571/2007): `2007/571/fin@20260623`
10. Laki omaishoidon tuesta (937/2005): `2005/937/fin@20251392` (informal carer statutory minimum **2–3** free days/month!)
-/

namespace FinnishLaw.Social.LaaketiedeKudosTerveysJaTuet

open FinnishLaw.Core

/-- Laki raskauden keskeyttämisestä 1 & 5 § (2023/2025 reform):
    - Weeks 1..12: solely on pregnant person's own request
    - Weeks 13..20: requires authority/two-physician statutory permit
    - Any week: permitted when pregnancy endangers pregnant person's life or health. -/
def isPregnancyTerminationPermitted
    (gestationWeeks : Nat)
    (pregnantPersonRequests : Bool)
    (hasStatutoryAuthorityOrMedicalPermit : Bool)
    (lifeOrHealthEndangered : Bool) : Bool :=
  pregnantPersonRequests &&
  (lifeOrHealthEndangered || gestationWeeks ≤ 12 ||
    (gestationWeeks ≤ 20 && hasStatutoryAuthorityOrMedicalPermit))

/-- Kudoslaki (101/2001, 9 §): Deceased organ/tissue removal for transplantation is permitted
    under Finland's presumed-consent (opt-out) rule UNLESS refusal during life is known! -/
def mayRemoveDeceasedOrgans (knownRefusalDuringLife : Bool) : Bool :=
  !knownRefusalDuringLife

/-- Hedelmöityshoitolaki (1237/2006, 23 §): Donor-conceived person acquires the statutory right
    to obtain the gamete donor's identity upon turning 18. -/
def mayObtainGameteDonorIdentity (personAgeYears : Nat) : Bool :=
  personAgeYears ≥ 18

/-- Laki lääketieteellisestä tutkimuksesta (488/1999): Clinical research requires both ethics
    committee favourable opinion and participant written informed consent. -/
def isMedicalResearchLawful (hasEthicsCommitteeApproval hasWrittenInformedConsent : Bool) : Bool :=
  hasEthicsCommitteeApproval && hasWrittenInformedConsent

theorem health_biomedicine_rules_verified (wk : Nat) :
    (wk ≤ 12 → isPregnancyTerminationPermitted wk true false false = true) ∧
    mayRemoveDeceasedOrgans true = false ∧
    mayRemoveDeceasedOrgans false = true ∧
    mayObtainGameteDonorIdentity 17 = false ∧
    mayObtainGameteDonorIdentity 18 = true := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  intro h
  unfold isPregnancyTerminationPermitted
  simp [h]

end FinnishLaw.Social.LaaketiedeKudosTerveysJaTuet
