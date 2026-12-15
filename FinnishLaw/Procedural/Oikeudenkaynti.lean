import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Oikeudenkäymiskaari (4/1734) & Laki oikeudenkäynnistä hallintoasioissa (808/2019)
Code of Judicial Procedure (1734/2026) & Administrative Judicial Procedure Act (2019/2026)

Sources: Finlex Open Data consolidated statutes
1. Oikeudenkäymiskaari (4/1734, OK):
   - ELI: `http://data.finlex.fi/eli/sd/1734/4/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1734/4-000/fin@20261177`
2. Laki oikeudenkäynnistä hallintoasioissa (808/2019, HOL):
   - ELI: `http://data.finlex.fi/eli/sd/2019/808/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2019/808/fin@20260213`

Formalizes Finland's two parallel judicial appeal ladders (General Courts & Administrative Courts):
- OK 25 luku 5 § & 12 §: Appeal from District Court (*käräjäoikeus*) to Court of Appeal
  (*hovioikeus*) requires BOTH:
  1. Notice of dissatisfaction (*tyytymättömyyden ilmoittaminen*) within **7 days**, AND
  2. Written appeal (*valitus*) within **30 days**!
- OK 30 luku 3 § & 5 §: Appeal from Court of Appeal to Supreme Court (*Korkein oikeus*, KKO)
  within **60 days**; leave to appeal (*valituslupa*) requires precedent value, extraordinary
  reopening error, or another weighty reason!
- HOL 13 § & 107 § & 111 §: Appeal from administrative authority to Administrative Court
  (*hallinto-oikeus*) within **30 days** from service; further appeal to Supreme Administrative
  Court (*Korkein hallinto-oikeus*, KHO) requires leave to appeal (precedent, manifest error,
  or other weighty reason) within **30 days**!
-/

namespace FinnishLaw.Procedural.Oikeudenkaynti

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Oikeudenkäymiskaari (4/1734) — General Courts Appeal Ladder -/

/-- OK 25 luku 5 §: Mandatory 7-day deadline to file notice of dissatisfaction
    (*tyytymättömyyden ilmoittaminen*) against a District Court judgment (Määräaikalaki 5 §). -/
def dissatisfactionNoticeDeadline (judgmentDate : Date) : Date :=
  statutoryDeadline judgmentDate (.days 7)

/-- OK 25 luku 12 §: 30-day deadline to file appeal to the Court of Appeal (*hovioikeus*). -/
def courtOfAppealDeadline (judgmentDate : Date) : Date :=
  statutoryDeadline judgmentDate (.days 30)

/-- Admissibility of a civil/criminal appeal from District Court to Court of Appeal
    (OK 25 luku 5 § & 12 §): BOTH the 7-day dissatisfaction notice AND the 30-day appeal
    filing must be timely! -/
def isDistrictCourtAppealAdmissible
    (judgmentDate : Date)
    (dissatisfactionNoticeDate : Option Date)
    (appealFiledDate : Date) : Bool :=
  match dissatisfactionNoticeDate with
  | none => false
  | some dDate =>
    decide (dDate ≤ dissatisfactionNoticeDeadline judgmentDate) &&
    decide (appealFiledDate ≤ courtOfAppealDeadline judgmentDate)

/-- OK 30 luku 5 §: 60-day deadline to request leave to appeal and appeal to the Supreme Court (KKO). -/
def supremeCourtLeaveDeadline (courtOfAppealDate : Date) : Date :=
  statutoryDeadline courtOfAppealDate (.days 60)

/-- Statutory leave-to-appeal grounds for KKO (OK 30 luku 3 §) & KHO (HOL 111 §). -/
structure SupremeLeaveGrounds where
  /-- Precedent importance for uniform application of law (*ennakkopäätösperuste*). -/
  precedentValue : Bool := false
  /-- Serious procedural/manifest error warranting reversal (*purkuperuste* / *ilmeinen virhe*). -/
  manifestOrReopeningError : Bool := false
  /-- Other weighty reason (*muu painava syy*). -/
  otherWeightyReason : Bool := false
  deriving DecidableEq, Repr, BEq

def SupremeLeaveGrounds.eligible (g : SupremeLeaveGrounds) : Bool :=
  g.precedentValue || g.manifestOrReopeningError || g.otherWeightyReason

/-- Whether a Supreme Court (KKO) leave-to-appeal application is both timely (60 days) and
    satisfies a statutory OK 30 luku 3 § leave ground. -/
def mayGrantKKOLeave
    (courtOfAppealDate filedDate : Date)
    (grounds : SupremeLeaveGrounds) : Bool :=
  decide (filedDate ≤ supremeCourtLeaveDeadline courtOfAppealDate) && grounds.eligible

/-! ## Part II: Laki oikeudenkäynnistä hallintoasioissa (808/2019) — Administrative Courts -/

/-- HOL 13 § 2 mom.: 30-day appeal deadline from service of an administrative decision
    (explicitly referencing Määräaikalaki 150/1930!). -/
def adminAppealDeadline (serviceDate : Date) : Date :=
  statutoryDeadline serviceDate (.days 30)

/-- HOL 107 § & 111 §: Leave to appeal to the Supreme Administrative Court (KHO) requires
    filing within 30 days of service of the Administrative Court decision AND a 111 § ground. -/
def mayGrantKHOLeave
    (adminCourtServiceDate filedDate : Date)
    (grounds : SupremeLeaveGrounds) : Bool :=
  decide (filedDate ≤ adminAppealDeadline adminCourtServiceDate) && grounds.eligible

/-! ## Formal Judicial Procedure Theorems -/

/-- OK 25 luku 5 §: Omitting the 7-day notice of dissatisfaction ALWAYS renders an appeal from
    District Court inadmissible, regardless of how early the appeal brief is filed! -/
theorem appeal_without_dissatisfaction_notice_inadmissible (jDate fDate : Date) :
    isDistrictCourtAppealAdmissible jDate none fDate = false := by
  rfl

/-- OK 30 luku 3 § & HOL 111 §: Absent all three statutory leave grounds (precedent, manifest
    error, weighty reason), neither KKO nor KHO may grant leave to appeal! -/
theorem supreme_leave_barred_without_ground (d₁ d₂ : Date) :
    mayGrantKKOLeave d₁ d₂ {} = false ∧
    mayGrantKHOLeave d₁ d₂ {} = false := by
  simp [mayGrantKKOLeave, mayGrantKHOLeave, SupremeLeaveGrounds.eligible]

/-- Verified Finnish General Courts appeal timeline (OK 25:5, 25:12, 30:5):
    District Court judgment 1.10.2026 → dissatisfaction notice due 8.10.2026 (+7d) →
    Court of Appeal brief due 2.11.2026 (31.10 is Saturday → extended to Mon 2.11!) →
    KKO 60-day deadline from 1.10.2026 = 30.11.2026! -/
theorem general_court_appeal_deadlines_2026 :
    let jDate : Date := { year := 2026, month := 10, day := 1 }
    dissatisfactionNoticeDeadline jDate = { year := 2026, month := 10, day := 8 } ∧
    courtOfAppealDeadline jDate = { year := 2026, month := 11, day := 2 } ∧
    supremeCourtLeaveDeadline jDate = { year := 2026, month := 11, day := 30 } := by
  decide

end FinnishLaw.Procedural.Oikeudenkaynti
