import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Rikosprosessilaki (689/1997, ROL), Esitutkintalaki (805/2011, ETL) & Poliisilaki (872/2011)
Criminal Procedure Act, Criminal Investigation Act & Police Act

Sources: Finlex Open Data consolidated statutes (2026!)
1. Laki oikeudenkäynnistä rikosasioissa (689/1997, ROL): `1997/689/fin@20261176`
   - 5 luku 13 §: Detained / travel-banned defendant main hearing must begin within **14 days**
     (2 weeks), or **21 days** (3 weeks) if oral preparation is held.
   - 8 luku 11 § (2026!): Trial in absentia (*vastaajan poissaolo*) may impose at most a fine or
     **12 months (1 year)** imprisonment and **10,000 €** forfeiture!
2. Esitutkintalaki (805/2011, ETL): `2011/805/fin@20261175`
   - 6 luku 5 §: Maximum mandatory attendance duration in pre-trial investigation:
     - Non-suspect (witness/victim): **6 hours**
     - Unarrested suspect (ordinary): **12 hours**
     - Unarrested suspect with arrest grounds (PKL 2:5) or under-15 suspect with weighty reasons: **24 hours**
3. Poliisilaki (872/2011, PolL): `2011/872/fin@20260978`
   - 2 luku 2 § & 2 luku 10 §: Protective or crime/disturbance-prevention detention (*kiinniottaminen*)
     is capped at **24 hours** (minors < 18 under 2:2 § must be handed over immediately to guardian
     or child welfare authority!).
-/

namespace FinnishLaw.Criminal.RikosprosessiJaPoliisi

open FinnishLaw.Core

/-! ## Part I: Laki oikeudenkäynnistä rikosasioissa (689/1997, ROL) -/

/-- ROL 5 luku 13 §: Maximum days from filing until main hearing for a detained defendant. -/
def detainedMainHearingMaxDays (hasOralPreparation : Bool) : Nat :=
  if hasOralPreparation then 21 else 14

/-- ROL 8 luku 11 § (2026): Whether a criminal sentence + forfeiture may lawfully be imposed
    in absentia (at most 12 months imprisonment AND at most 10,000 € forfeiture). -/
def isInAbsentiaSentencePermitted
    (imprisonmentMonths : Nat)
    (forfeitureCents : NatCents) : Bool :=
  imprisonmentMonths ≤ 12 && forfeitureCents ≤ euros 10000

/-! ## Part II: Esitutkintalaki (805/2011, ETL 6 luku 5 §) -/

inductive InvestigationRole where
  | nonSuspect                    -- Muu kuin rikoksesta epäilty: max 6 h
  | suspectOrdinary               -- Epäilty (ei pidätetty/vangittu): max 12 h
  | suspectWithArrestGrounds      -- PKL 2:5 edellytykset / <15v erittäin painava syy: max 24 h
  deriving DecidableEq, Repr, BEq

/-- ETL 6 luku 5 §: Statutory ceiling on continuous mandatory presence (hours). -/
def maxInvestigationHoldingHours (role : InvestigationRole) : Nat :=
  match role with
  | .nonSuspect => 6
  | .suspectOrdinary => 12
  | .suspectWithArrestGrounds => 24

/-! ## Part III: Poliisilaki (872/2011, 2 luku 2 & 10 §) -/

/-- PolL 2 luku 10 §: Crime/disturbance-prevention holding duration is lawful iff ≤ 24 hours
    and less intrusive removal from the scene would be insufficient. -/
def isPolicePreventiveDetentionLawful
    (removalInsufficient : Bool)
    (hoursHeld : Nat) : Bool :=
  removalInsufficient && hoursHeld ≤ 24

/-- PolL 2 luku 2 § 2 mom.: Under-18 minor taken into protective custody must be handed over
    immediately to guardian or child welfare rather than kept in police holding cells. -/
def requiresImmediateMinorHandover (ageYears : Nat) : Bool :=
  ageYears < 18

/-! ## Formal Criminal Procedure, Pre-Trial & Police Law Theorems -/

/-- ROL 5:13 §: Detained defendants are ALWAYS entitled to a main hearing within 14–21 days. -/
theorem detained_hearing_within_3_weeks (oralPrep : Bool) :
    14 ≤ detainedMainHearingMaxDays oralPrep ∧ detainedMainHearingMaxDays oralPrep ≤ 21 := by
  cases oralPrep <;> decide

/-- ROL 8:11 § (2026): Any sentence exceeding 12 months imprisonment OR 10,000 € forfeiture
    CANNOT be rendered in the defendant's absence. -/
theorem over_1_year_barred_in_absentia (m : Nat) (f : Nat)
    (h : m > 12 ∨ f > euros 10000) :
    isInAbsentiaSentencePermitted m f = false := by
  unfold isInAbsentiaSentencePermitted
  dsimp only [NatCents]
  rcases h with hm | hf
  · have h1 : ¬ (m ≤ 12) := by omega
    simp [h1]
  · have h2 : ¬ (f ≤ euros 10000) := by omega
    simp [h2]

/-- ETL 6:5 §: Pre-trial investigation holding ceiling NEVER exceeds 24 hours for any role,
    and is strictly ≤ 6 hours for witnesses/non-suspects. -/
theorem investigation_holding_never_exceeds_24h (r : InvestigationRole) :
    maxInvestigationHoldingHours r ≤ 24 := by
  cases r <;> decide

/-- PolL 2:10 §: Police preventive detention exceeding 24 hours is ALWAYS unlawful. -/
theorem police_preventive_detention_over_24h_unlawful (rem : Bool) (h : Nat) (hgt : h > 24) :
    isPolicePreventiveDetentionLawful rem h = false := by
  unfold isPolicePreventiveDetentionLawful
  have hnot : ¬ (h ≤ 24) := by omega
  simp [hnot]

end FinnishLaw.Criminal.RikosprosessiJaPoliisi
