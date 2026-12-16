import FinnishLaw.Core.Provenance

/-!
# Criminal Records, Community Sanctions, Prosecution, Extradition & Fine Enforcement (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2015–2026!)
1. Rikosrekisterilaki (770/1993): `1993/770/fin@20261179` (10 § expungement: 5y conditional/community/corporate, 10y ≤2y prison, 20y 2–5y prison)
2. Laki yhdyskuntaseuraamusten täytäntöönpanosta (400/2015): `2015/400/fin@20260880` (37 § community service **14..240 hours**, max **30h** rehab/program!)
3. Laki Syyttäjälaitoksesta (32/2019): `2019/32/fin@20260908` (9 § impartial, prompt & independent prosecutorial duty)
4. Yleinen luovuttamislaki (456/1970): `1970/456/fin@20150660` (2 § NO extradition of Finnish citizen; 4 § dual criminality ≥ 12 mo max / ≥ 4 mo sentence; 6 § NO political extradition!)
5. Laki sakon täytäntöönpanosta (672/2002): `2002/672/fin@20261169` (24 & 28 § fine-to-prison conversion summons & unreasonableness waiver)
-/

namespace FinnishLaw.Criminal.RikosrekisteriYhdyskuntaJaLuovuttaminen

open FinnishLaw.Core

/-! ## 1. Rikosrekisterilaki (770/1993, 10 §) — Criminal Record Expungement -/

inductive CriminalRecordEntryKind where
  | conditionalOrCorporateFine       -- 10 § 1 k.: 5 years
  | unconditionalUpTo2Years          -- 10 § 2 k.: 10 years
  | unconditionalOver2UpTo5Years     -- 10 § 3 k.: 20 years
  deriving DecidableEq, Repr, BEq

def criminalRecordExpungementYears (k : CriminalRecordEntryKind) : Nat :=
  match k with
  | .conditionalOrCorporateFine => 5
  | .unconditionalUpTo2Years => 10
  | .unconditionalOver2UpTo5Years => 20

/-! ## 2. Community Sanctions (400/2015, 37 §) & General Extradition Act (456/1970, 2, 4 & 6 §) -/

/-- Yhdyskuntaseuraamuslaki 37 §: Community service hours must lie in `[14, 240]`, and at most
    30 hours may consist of treatment/rehabilitation programs. -/
def isLawfulCommunityServiceOrder (totalHours treatmentProgramHours : Nat) : Bool :=
  14 ≤ totalHours && totalHours ≤ 240 &&
  treatmentProgramHours ≤ 30 && treatmentProgramHours ≤ totalHours

/-- Luovuttamislaki (456/1970) 2, 4 & 6 §: Extradition under the General (non-EU/Nordic) Act
    is lawful ONLY if:
    - NOT a Finnish citizen (2 §),
    - NOT a political offence (6 §), AND
    - Finnish equivalent max penalty ≥ 12 months prison (and if already sentenced, ≥ 4 months, 4 §)! -/
def isGeneralExtraditionPermitted
    (isFinnishCitizen : Bool)
    (isPoliticalOffence : Bool)
    (finnishMaxPenaltyMonths : Nat)
    (alreadySentenced : Bool := false)
    (imposedCustodyMonths : Nat := 0) : Bool :=
  !isFinnishCitizen &&
  !isPoliticalOffence &&
  finnishMaxPenaltyMonths ≥ 12 &&
  (!alreadySentenced || imposedCustodyMonths ≥ 4)

/-- Sakon täytäntöönpanolaki 28 § & Syyttäjälaitoslaki 9 §: Prosecutor may waive requesting
    fine-to-prison conversion when conversion would be unreasonable or pointless. -/
def mayProsecutorWaiveFineConversion (isUnreasonableOrPointless : Bool) : Bool :=
  isUnreasonableOrPointless

/-! ## Formal Criminal Record, Community Service & Extradition Theorems -/

/-- Rikosrekisterilaki 10 §: Expungement periods strictly increase with sentence severity:
    5 yrs < 10 yrs < 20 yrs. -/
theorem criminal_record_expungement_strict_order :
    criminalRecordExpungementYears .conditionalOrCorporateFine <
      criminalRecordExpungementYears .unconditionalUpTo2Years ∧
    criminalRecordExpungementYears .unconditionalUpTo2Years <
      criminalRecordExpungementYears .unconditionalOver2UpTo5Years := by
  decide

/-- Luovuttamislaki 2 & 6 §: Under the General Extradition Act, NEITHER a Finnish citizen
    NOR a political offence may EVER be extradited! -/
theorem finnish_citizen_and_political_offence_never_extradited
    (maxP imp : Nat) (sent pol cit : Bool) :
    isGeneralExtraditionPermitted true pol maxP sent imp = false ∧
    isGeneralExtraditionPermitted cit true maxP sent imp = false := by
  unfold isGeneralExtraditionPermitted
  simp

/-- Yhdyskuntaseuraamuslaki 37 §: 13 hours or 241 hours or 31 program hours are all unlawful;
    80 hours including 20 treatment hours is lawful. -/
theorem community_service_bounds_verified :
    isLawfulCommunityServiceOrder 13 0 = false ∧
    isLawfulCommunityServiceOrder 241 0 = false ∧
    isLawfulCommunityServiceOrder 80 31 = false ∧
    isLawfulCommunityServiceOrder 80 20 = true := by
  decide

end FinnishLaw.Criminal.RikosrekisteriYhdyskuntaJaLuovuttaminen
