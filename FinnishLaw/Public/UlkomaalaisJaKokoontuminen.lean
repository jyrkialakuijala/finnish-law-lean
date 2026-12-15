import FinnishLaw.Core.Provenance

/-!
# Ulkomaalaislaki (301/2004, 2026 Reform) & Kokoontumislaki (530/1999)
Aliens Act (2026 6-Year Permanent Residence Reform) & Assembly Act

Sources: Finlex Open Data consolidated statutes
1. Ulkomaalaislaki (301/2004, UlkL):
   - ELI: `http://data.finlex.fi/eli/sd/2004/301/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2004/301/fin@20260912`
   - 56 & 56 a § (2026 reform!): Standard permanent residence permit (*pysyvä oleskelulupa*)
     requires **6 years** continuous residence + satisfactory Finnish/Swedish/sign language +
     **2 years** work history (language waived for age ≥ 65!)
   - 58 §: Permit revocation after **2 uninterrupted years** outside Finland (or 6 yrs outside
     Finland / 2 yrs outside EU for EU long-term resident permit!)
2. Kokoontumislaki (530/1999, KokL):
   - ELI: `http://data.finlex.fi/eli/sd/1999/530/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1999/530/fin@20211159`
   - 7 §: Outdoor public demonstration (*yleinen kokous*) notice ≥ **24 hours** before start
     (late notice still valid if no unreasonable disruption to public order — no permit needed!)
   - 14 §: Public event (*yleisötilaisuus*) written notice ≥ **5 days** (120 hours) before start!
-/

namespace FinnishLaw.Public.UlkomaalaisJaKokoontuminen

open FinnishLaw.Core

/-! ## Part I: Ulkomaalaislaki (301/2004, 2026 Consolidated) — Permanent Residence & Revocation -/

def permanentResidenceYears2026 : Nat := 6 -- UlkL 56 a § (2026 reform!)
def permanentResidenceWorkYears2026 : Nat := 2 -- UlkL 56 a §

structure PermanentResidenceApplication2026 where
  continuousResidenceYears : Nat
  ageYears : Nat
  satisfactoryLanguageSkill : Bool
  workHistoryYears : Nat
  noStatutoryBars : Bool := true
  deriving DecidableEq, Repr, BEq

/-- UlkL 56 & 56 a § (2026): Standard 6-year permanent residence eligibility (age ≥ 65 exempt
    from language requirement per 56 a § 2 mom.). -/
def isEligibleForPermanentResidence2026 (a : PermanentResidenceApplication2026) : Bool :=
  a.noStatutoryBars &&
  a.continuousResidenceYears ≥ permanentResidenceYears2026 &&
  (a.ageYears ≥ 65 || (a.satisfactoryLanguageSkill && a.workHistoryYears ≥ permanentResidenceWorkYears2026))

/-- UlkL 58 § 1 mom.: National fixed-term or permanent residence permit is revoked upon
    permanent emigration OR uninterrupted absence from Finland of ≥ 2 years (24 months). -/
def triggersAbsenceRevocation (uninterruptedMonthsOutsideFinland : Nat)
    (movedPermanentlyAbroad : Bool := false) : Bool :=
  movedPermanentlyAbroad || uninterruptedMonthsOutsideFinland ≥ 24

/-! ## Part II: Kokoontumislaki (530/1999) — Freedom of Assembly Notice Rules -/

/-- KokL 7 §: Outdoor public meeting/demonstration notice validity (notice ≥ 24h before start,
    OR even late notice if it causes no unreasonable disruption to public order!). -/
def isDemonstrationNoticeValid
    (hoursNoticeBeforeStart : Nat)
    (causesUnreasonableDisruption : Bool := false) : Bool :=
  hoursNoticeBeforeStart ≥ 24 || !causesUnreasonableDisruption

/-- KokL 14 §: Public event written notice timeliness (≥ 5 days before start, or small/low-impact
    event exempt from notice under 14 § 2 mom.). -/
def isPublicEventNoticeTimely
    (daysNoticeBeforeStart : Nat)
    (exemptSmallEvent : Bool := false) : Bool :=
  exemptSmallEvent || daysNoticeBeforeStart ≥ 5

/-! ## Formal Aliens Act & Assembly Act Theorems -/

/-- UlkL 56 a § 2 mom. (2026): A 65-year-old applicant with 6 years continuous residence and no
    statutory bars qualifies for permanent residence WITHOUT proving Finnish/Swedish language! -/
theorem senior_65_exempt_from_language_for_permanent_residence (lang : Bool) (work : Nat) :
    isEligibleForPermanentResidence2026 {
      continuousResidenceYears := 6, ageYears := 65,
      satisfactoryLanguageSkill := lang, workHistoryYears := work, noStatutoryBars := true
    } = true := by
  simp [isEligibleForPermanentResidence2026, permanentResidenceYears2026]

/-- UlkL 56 a § (2026): Any applicant under 6 years continuous residence fails the standard
    6-year permanent residence track. -/
theorem under_6_years_fails_standard_permanent_residence (a : PermanentResidenceApplication2026)
    (h : a.continuousResidenceYears < 6) :
    isEligibleForPermanentResidence2026 a = false := by
  unfold isEligibleForPermanentResidence2026 permanentResidenceYears2026
  have hnot : ¬ (a.continuousResidenceYears ≥ 6) := by omega
  simp [hnot]

/-- KokL 7 §: A peaceful demonstration causing no unreasonable disruption is ALWAYS valid even
    when notified less than 24 hours in advance (constitutional freedom of assembly, PL 13 §)! -/
theorem peaceful_spontaneous_demonstration_valid (hrs : Nat) :
    isDemonstrationNoticeValid hrs false = true := by
  unfold isDemonstrationNoticeValid
  simp

end FinnishLaw.Public.UlkomaalaisJaKokoontuminen
