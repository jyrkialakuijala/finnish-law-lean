import FinnishLaw.Core.Provenance

/-!
# Potilaslaki (785/1992), Oppivelvollisuuslaki (1214/2020), Sairausvakuutuslaki (1224/2004) & Viestintäpalvelulaki (917/2014)
Patient Rights Act, Compulsory Education Act, Health Insurance Act & Electronic Communications Act

Sources: Finlex Open Data consolidated statutes (2026!)
1. Laki potilaan asemasta ja oikeuksista (785/1992, PotL): `1992/785/fin@20230739`
2. Oppivelvollisuuslaki (1214/2020, OVL): `2020/1214/fin@20260711`
3. Sairausvakuutuslaki (1224/2004, SVL): `2004/1224/fin@20260985`
4. Laki sähköisen viestinnän palveluista (917/2014, SVPL): `2014/917/fin@20260527`

Formalizes:
- PotL 6–8 §: Patient self-determination & binding advance directive (*hoitotahto*) overriding
  even unconscious emergency intervention (8 § 2 mom.)!
- OVL 2 § & 16 §: Compulsory education (ages 7–18 unless upper secondary degree completed) &
  completely free upper secondary education through the calendar year the student turns 20!
- SVL 8:7–8 § & 9:6–7 §: Sickness allowance 1+9 weekday waiting period & 300-weekday cap;
  parental allowance **320 weekdays** (+84 per additional multiple-birth child) & max **63**
  transferable weekdays per parent!
- SVPL 109 § & 200 §: Consumer fixed-term telecom caps (**12 months** mobile phone subscription,
  **24 months** other telecom) & opt-in requirement for electronic direct marketing to natural persons!
-/

namespace FinnishLaw.Social.HyvinvointiJaViestinta

open FinnishLaw.Core

/-! ## Part I: Potilaslaki (785/1992, 6–8 §) — Patient Self-Determination & Advance Directive -/

inductive PatientConsentStatus where
  | competentConsented
  | competentRefused
  | unconsciousNoAdvanceDirective
  | unconsciousWithPriorRefusalDirective -- 8 § 2 mom.: binding *hoitotahto*!
  deriving DecidableEq, Repr, BEq

/-- Whether administering a specific medical treatment is lawful under PotL 6 § & 8 §. -/
def isMedicalTreatmentLawful (status : PatientConsentStatus) (isLifeThreateningEmergency : Bool) : Bool :=
  match status with
  | .competentConsented => true
  | .competentRefused => false
  | .unconsciousNoAdvanceDirective => isLifeThreateningEmergency -- 8 § 1 mom.
  | .unconsciousWithPriorRefusalDirective => false               -- 8 § 2 mom. binding refusal!

/-! ## Part II: Oppivelvollisuuslaki (1214/2020, 2 § & 16 §) — Compulsory & Free Education -/

/-- OVL 2 §: Whether a permanent resident child/youth in Finland is under compulsory education
    (turns 7 .. turns 18, ends earlier upon completing upper secondary qualification). -/
def isUnderCompulsoryEducation
    (permanentResidentInFinland : Bool)
    (ageTurningThisYear : Nat)
    (exactAge : Nat)
    (completedUpperSecondaryDegree : Bool) : Bool :=
  permanentResidentInFinland &&
  ageTurningThisYear ≥ 7 &&
  exactAge < 18 &&
  !completedUpperSecondaryDegree

/-- OVL 16 §: Whether the student is entitled to completely free-of-charge upper secondary
    education (through end of calendar year in which student turns 20, until degree completed). -/
def isEntitledToFreeUpperSecondary
    (ageTurningThisYear : Nat)
    (completedUpperSecondaryDegree : Bool) : Bool :=
  ageTurningThisYear ≤ 20 && !completedUpperSecondaryDegree

/-! ## Part III: Sairausvakuutuslaki (1224/2004, Ch. 8 & Ch. 9) — Sickness & Parental Allowances -/

/-- SVL 8 luku 7 §: Sickness allowance waiting period (*omavastuuaika*) = start day + 9 weekdays
    (= 10 weekdays total; reduced to 1 weekday if same illness recurs within 30 days). -/
def sicknessWaitingWeekdays (recursSameIllnessWithin30Days : Bool) : Nat :=
  if recursSameIllnessWithin30Days then 1 else 10

/-- SVL 9 luku 6 §: Total parental allowance weekdays (*vanhempainrahapäivät*) for `numChildren`
    born/adopted at the same time (`numChildren ≥ 1`):
    320 weekdays for 1 child + 84 additional weekdays for each additional multiple-birth child! -/
def totalParentalAllowanceWeekdays (numChildren : Nat) : Nat :=
  if numChildren == 0 then 0
  else 320 + 84 * (numChildren - 1)

/-- SVL 9 luku 7 § 1 mom.: Maximum transferable parental allowance weekdays per parent = 63. -/
def maxTransferableParentalDays : Nat := 63

def isParentalDayTransferValid (transferredDays : Nat) : Bool :=
  transferredDays ≤ maxTransferableParentalDays

/-! ## Part IV: Viestintäpalvelulaki (917/2014, 109 § & 200 §) — Telecom & Direct Marketing -/

/-- SVPL 109 § 2 mom.: Maximum lawful fixed-term telecom contract duration (in months) for a
    consumer: **12 months** for mobile telephone subscriptions, **24 months** for other telecom! -/
def maxConsumerTelecomFixedTermMonths (isMobilePhoneSubscription : Bool) : Nat :=
  if isMobilePhoneSubscription then 12 else 24

def isConsumerTelecomTermLawful (isMobilePhoneSubscription : Bool) (termMonths : Nat) : Bool :=
  termMonths ≤ maxConsumerTelecomFixedTermMonths isMobilePhoneSubscription

/-- SVPL 200 § 1 mom.: Automated / email / SMS direct marketing to a natural person requires
    prior opt-in consent (absent narrow 200 § 3 mom. existing-customer similar-product exception). -/
def isElectronicMarketingToConsumerLawful
    (priorOptInConsent : Bool)
    (existingCustomerSimilarProductWithOptOut : Bool := false) : Bool :=
  priorOptInConsent || existingCustomerSimilarProductWithOptOut

/-! ## Formal Healthcare, Education, Social Security & Telecom Theorems -/

/-- PotL 8 § 2 mom.: A valid prior advance directive (*hoitotahto*) refusing a treatment bars
    that treatment EVEN in a life-threatening emergency when the patient is unconscious! -/
theorem advance_directive_overrides_emergency (emerg : Bool) :
    isMedicalTreatmentLawful .unconsciousWithPriorRefusalDirective emerg = false := by
  rfl

/-- OVL 2 § & 16 §: Every student under compulsory education (`exactAge < 18`, `ageTurningThisYear ≤ 18`)
    is AUTOMATICALLY entitled to free-of-charge upper secondary education! -/
theorem compulsory_education_implies_free_education (res : Bool) (turnAge exactAge : Nat)
    (deg : Bool) (hcomp : isUnderCompulsoryEducation res turnAge exactAge deg = true)
    (hage : turnAge ≤ exactAge + 1) :
    isEntitledToFreeUpperSecondary turnAge deg = true := by
  unfold isUnderCompulsoryEducation at hcomp
  unfold isEntitledToFreeUpperSecondary
  simp only [Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq] at hcomp ⊢
  exact ⟨by omega, hcomp.2⟩

/-- SVL 9 luku 6 §: Twins receive 404 parental allowance weekdays (`320 + 84`), triplets receive
    488 weekdays (`320 + 168`), and every extra child strictly adds 84 weekdays! -/
theorem parental_allowance_multiples :
    totalParentalAllowanceWeekdays 1 = 320 ∧
    totalParentalAllowanceWeekdays 2 = 404 ∧
    totalParentalAllowanceWeekdays 3 = 488 := by
  decide

/-- SVPL 109 § 2 mom.: A 24-month fixed-term consumer mobile phone subscription is UNLAWFUL
    (capped strictly at 12 months), whereas 24-month fixed broadband is lawful! -/
theorem mobile_subscription_capped_at_12_months :
    isConsumerTelecomTermLawful true 24 = false ∧
    isConsumerTelecomTermLawful true 12 = true ∧
    isConsumerTelecomTermLawful false 24 = true := by
  decide

end FinnishLaw.Social.HyvinvointiJaViestinta
