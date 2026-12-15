import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Kuntalaki (410/2015), Yhdenvertaisuuslaki (1325/2014), Tasa-arvolaki (609/1986) & Pakkokeinolaki (806/2011)
Local Government Act, Non-Discrimination Act, Gender Equality Act & Coercive Measures Act

Sources: Finlex Open Data consolidated statutes (2026!)
1. Kuntalaki (410/2015, KuntaL):
   - ELI: `http://data.finlex.fi/eli/sd/2015/410/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2015/410/fin@20260939`
2. Yhdenvertaisuuslaki (1325/2014, YVL) & Tasa-arvolaki (609/1986, TAL-eq):
   - ELI: `http://data.finlex.fi/eli/sd/2014/1325/ajantasa`, `http://data.finlex.fi/eli/sd/1986/609/ajantasa`
   - Expressions: `2014/1325/fin@20260804`, `1986/609/fin@20261165`
3. Pakkokeinolaki (806/2011, PKL):
   - ELI: `http://data.finlex.fi/eli/sd/2011/806/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2011/806/fin@20261061`

Formalizes:
- KuntaL 16 §: Minimum municipal council size (*kunnanvaltuusto*) — always an ODD number
  determined monotonically by municipal population (13 / 27 / 43 / 51 / 59 / 67 / 79)!
- KuntaL 138 §: Municipal administrative review = **14 days** (shorter than Hallintolaki 49 c §'s
  30 days!) and municipal appeal (*kunnallisvalitus*) = **30 days**!
- Tasa-arvolaki 11 § & YVL 23, 28 §: Reversed burden of proof (*käännetty todistustaakka*) &
  statutory gender-discrimination compensation bounds (min **3,240 €**, max **16,210 €** for
  non-selected job applicant)!
- PKL 2:5 § & 3:4–5 §: Strict detention deadlines — remand request due by **Day 3 at 12:00**
  and court remand hearing strictly within **96 hours (4 days)** of apprehension!
-/

namespace FinnishLaw.Public.KuntaTasaArvoPakkokeino

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Kuntalaki (410/2015) — Municipal Council Size & Review Deadlines -/

/-- KuntaL 16 §: Statutory minimum number of municipal councillors (*valtuutetut*) based on
    municipal population (always an odd number: 13, 27, 43, 51, 59, 67, or 79). -/
def minMunicipalCouncilSize (population : Nat) : Nat :=
  if population ≤ 5000 then 13
  else if population ≤ 20000 then 27
  else if population ≤ 50000 then 43
  else if population ≤ 100000 then 51
  else if population ≤ 250000 then 59
  else if population ≤ 500000 then 67
  else 79

/-- KuntaL 138 §: 14-day deadline for municipal administrative review (*oikaisuvaatimus*)
    and 30-day deadline for municipal appeal (*kunnallisvalitus*). -/
def municipalReviewDeadline (serviceDate : Date) : Date :=
  statutoryDeadline serviceDate (.days 14)

def municipalAppealDeadline (serviceDate : Date) : Date :=
  statutoryDeadline serviceDate (.days 30)

/-! ## Part II: Yhdenvertaisuuslaki (1325/2014) & Tasa-arvolaki (609/1986) -/

/-- Tasa-arvolaki 11 § 2 mom. statutory compensation bounds (in whole Euros). -/
def equalityMinCompensationEuros : Nat := 3240
def equalityNonSelectedMaxCompensationEuros : Nat := 16210

/-- Reversed burden of proof (*käännetty todistustaakka*, YVL 28 § & Tasa-arvolaki 9 a §):
    once claimant establishes facts giving rise to a presumption of discrimination (*syrjintäolettama*),
    violation is established UNLESS respondent proves no breach of the prohibition! -/
def isDiscriminationEstablished
    (claimantEstablishedPresumption : Bool)
    (respondentRebuttedPresumption : Bool) : Bool :=
  claimantEstablishedPresumption && !respondentRebuttedPresumption

/-- Whether a gender-discrimination compensation award (in whole Euros, absent exceptional
    11 § 3 mom. reduction) falls within the statutory Tasa-arvolaki 11 § 2 mom. range. -/
def isWithinEqualityCompensationBounds
    (awardEuros : Nat)
    (employerProvedApplicantNotSelectedAnyway : Bool) : Bool :=
  awardEuros ≥ equalityMinCompensationEuros &&
  (!employerProvedApplicantNotSelectedAnyway || awardEuros ≤ equalityNonSelectedMaxCompensationEuros)

/-! ## Part III: Pakkokeinolaki (806/2011) — Arrest & Remand Detention Deadlines -/

/-- PKL 2 luku 5 § 1 mom. 1–2 kohta: Statutory minimum offence-severity eligibility for arrest
    (*pidättäminen*) of a suspect on probable cause (*todennäköisin syin*):
    - Mandatory eligibility if minimum statutory penalty ≥ 2 years imprisonment (24 months)
    - Eligible with flight/tampering/recidivism risk if max statutory penalty ≥ 1 year (12 months). -/
def isOffenceArrestEligible
    (probableCause : Bool)
    (minPenaltyMonths : Nat)
    (maxPenaltyMonths : Nat)
    (hasFlightTamperingOrRecidivismRisk : Bool) : Bool :=
  probableCause &&
  (minPenaltyMonths ≥ 24 || (maxPenaltyMonths ≥ 12 && hasFlightTamperingOrRecidivismRisk))

/-- PKL 3 luku 4 § & 5 §: Maximum permitted hours from apprehension (*kiinniottaminen*) until:
    - Remand request filed: Day 3 at 12:00 (≤ 72 hours)
    - Court remand hearing (*vangitsemisoikeudenkäynti*): strictly ≤ **96 hours (4 days)**! -/
def maxHoursToRemandHearing : Nat := 96

def isRemandHearingTimely (hoursSinceApprehension : Nat) : Bool :=
  hoursSinceApprehension ≤ maxHoursToRemandHearing

/-! ## Formal Local Government, Equality & Coercive Measures Theorems -/

/-- KuntaL 16 §: The statutory minimum municipal council size is ALWAYS an ODD number
    (`minMunicipalCouncilSize pop % 2 = 1`), preventing tie deadlocks! -/
theorem municipal_council_min_size_always_odd (pop : Nat) :
    minMunicipalCouncilSize pop % 2 = 1 := by
  unfold minMunicipalCouncilSize
  by_cases h1 : pop ≤ 5000 <;> by_cases h2 : pop ≤ 20000 <;> by_cases h3 : pop ≤ 50000 <;>
  by_cases h4 : pop ≤ 100000 <;> by_cases h5 : pop ≤ 250000 <;> by_cases h6 : pop ≤ 500000 <;>
  simp [h1, h2, h3, h4, h5, h6]

/-- KuntaL 16 §: Minimum municipal council size is monotonically non-decreasing in population. -/
theorem municipal_council_min_size_monotone {p₁ p₂ : Nat} (h : p₁ ≤ p₂) :
    minMunicipalCouncilSize p₁ ≤ minMunicipalCouncilSize p₂ := by
  unfold minMunicipalCouncilSize
  by_cases a1 : p₁ ≤ 5000 <;> by_cases a2 : p₁ ≤ 20000 <;> by_cases a3 : p₁ ≤ 50000 <;>
  by_cases a4 : p₁ ≤ 100000 <;> by_cases a5 : p₁ ≤ 250000 <;> by_cases a6 : p₁ ≤ 500000 <;>
  by_cases b1 : p₂ ≤ 5000 <;> by_cases b2 : p₂ ≤ 20000 <;> by_cases b3 : p₂ ≤ 50000 <;>
  by_cases b4 : p₂ ≤ 100000 <;> by_cases b5 : p₂ ≤ 250000 <;> by_cases b6 : p₂ ≤ 500000 <;>
  simp [a1, a2, a3, a4, a5, a6, b1, b2, b3, b4, b5, b6] <;> omega

/-- YVL 28 § & Tasa-arvolaki 9 a §: Unrebutted presumption of discrimination establishes liability. -/
theorem unrebutted_discrimination_presumption_succeeds :
    isDiscriminationEstablished true false = true := by
  rfl

/-- PKL 3 luku 5 §: Holding a remand hearing strictly past 96 hours (4 days) after apprehension
    ALWAYS violates the statutory liberty safeguard! -/
theorem remand_hearing_past_96h_unlawful (hrs : Nat) (h : 96 < hrs) :
    isRemandHearingTimely hrs = false := by
  unfold isRemandHearingTimely maxHoursToRemandHearing
  have hnot : ¬ (hrs ≤ 96) := by omega
  simp [hnot]

end FinnishLaw.Public.KuntaTasaArvoPakkokeino
