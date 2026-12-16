import FinnishLaw.Core.Provenance

/-!
# Designs, Utility Models, Plant Breeders' Rights, Citizens' Initiative & Summary Fines (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2019–2026!)
1. Mallioikeuslaki (221/1971): `1971/221/fin@20190551` (24 § max **25 years** = 5×5 yrs, or **15 years** for spare repair parts!)
2. Laki hyödyllisyysmallioikeudesta (800/1991): `1991/800/fin@20261104` (25 § max **10 years** = 4 + 4 + 2 yrs!)
3. Laki kasvinjalostajanoikeudesta (1279/2009): `2009/1279/fin@20210563` (21 § max **30 years** from Jan 1 of year following approval!)
4. Kansalaisaloitelaki (12/2012): `2012/12/fin@20260820` (3 & 5 § ≥ 5 citizen organizers, ≥ **50,000** signatures within **6 months**!)
5. Laki sakon ja rikesakon määräämisestä (754/2010, Sakkomenettelylaki): `2010/754/fin@20260695`
   - 3 § (2026!): Police summary fine (*sakkomääräys*) up to **40 day-fines** (for offences with max 6 mo prison)
   - 4 §: Strictly requires suspect's express **consent** (waiving right to oral court hearing)!
-/

namespace FinnishLaw.IP.MalliHyodyllisyysKasviAloiteJaSakko

open FinnishLaw.Core

/-! ## 1. Industrial IP Protection Ceilings (221/1971, 800/1991 & 1279/2009) -/

/-- Mallioikeuslaki 24 §: Maximum design registration duration in years (25 yrs standard = 5×5,
    15 yrs for component parts of complex products used for repair). -/
def maxDesignProtectionYears (isComplexProductRepairPart : Bool) : Nat :=
  if isComplexProductRepairPart then 15 else 25

/-- Hyödyllisyysmallilaki 25 §: Maximum utility model protection = 10 years (4 + 4 + 2). -/
def maxUtilityModelYears : Nat := 10

/-- Kasvinjalostajanoikeuslaki 21 §: Maximum plant breeders' right = 30 years from year following approval. -/
def maxPlantBreedersRightYears : Nat := 30

/-! ## 2. Kansalaisaloitelaki (12/2012, 3 & 5 §; PL 53 §) -/

/-- Kansalaisaloitelaki 3 & 5 § + PL 53 § 3 mom.: Whether a Finnish Citizens' Initiative
    qualifies for mandatory submission to Parliament (*Eduskunta*):
    ≥ 5 eligible citizen organizers, ≥ 50,000 verified citizen signatures collected within 6 months (183 days). -/
def qualifiesCitizensInitiativeForParliament
    (organizerCount verifiedSignatures collectionDays : Nat) : Bool :=
  organizerCount ≥ 5 && verifiedSignatures ≥ 50000 && collectionDays ≤ 183

/-! ## 3. Sakkomenettelylaki (754/2010, 3 & 4 § — 2026 Consolidated) -/

/-- Sakkomenettelylaki 3 & 4 § (2026): Whether police may issue a summary fine order (*sakkomääräys*):
    suspect MUST consent (waiving oral trial), offence max penalty ≤ 6 months prison, and
    imposed fine ≤ **40 day-fines**! -/
def mayPoliceIssueSummaryFineOrder2026
    (suspectConsents : Bool)
    (offenceMaxPrisonMonths : Nat)
    (imposedDayFines : Nat) : Bool :=
  suspectConsents && offenceMaxPrisonMonths ≤ 6 && imposedDayFines ≤ 40

/-! ## Formal IP Duration, Citizens' Initiative & Summary Fine Theorems -/

/-- Strict Finnish IP duration ordering: utility model (10y) < repair design (15y) < standard
    design (25y) < plant breeders' right (30y). -/
theorem finnish_ip_term_hierarchy :
    maxUtilityModelYears < maxDesignProtectionYears true ∧
    maxDesignProtectionYears true < maxDesignProtectionYears false ∧
    maxDesignProtectionYears false < maxPlantBreedersRightYears := by
  decide

/-- Kansalaisaloitelaki 5 §: Fewer than 50,000 signatures NEVER qualifies an initiative for Parliament. -/
theorem citizens_initiative_requires_50000_signatures (org sigs days : Nat) (h : sigs < 50000) :
    qualifiesCitizensInitiativeForParliament org sigs days = false := by
  unfold qualifiesCitizensInitiativeForParliament
  have hnot : ¬ (sigs ≥ 50000) := by omega
  simp [hnot]

/-- Sakkomenettelylaki 3 & 4 § (2026): Police CANNOT impose a summary fine without suspect consent,
    nor above 40 day-fines! -/
theorem summary_fine_requires_consent_and_max_40_day_fines (maxP df : Nat) :
    mayPoliceIssueSummaryFineOrder2026 false maxP df = false ∧
    (df > 40 → mayPoliceIssueSummaryFineOrder2026 true maxP df = false) := by
  constructor
  · rfl
  · intro h
    unfold mayPoliceIssueSummaryFineOrder2026
    have hnot : ¬ (df ≤ 40) := by omega
    simp [hnot]

end FinnishLaw.IP.MalliHyodyllisyysKasviAloiteJaSakko
