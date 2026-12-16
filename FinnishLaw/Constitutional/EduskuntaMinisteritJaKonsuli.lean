import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Parliament Procedure, High Court of Impeachment, State Remunerations & Consular Services (10 Statutes)

Sources: Finlex Open Data consolidated statutes (live in-force texts)
1. Eduskunnan työjärjestys (40/2000): `2000/40/fin@20230256` (1 § annual convocation Feb 1 at 12:00; 10 § Nordic Council 18 members)
2. Laki valtakunnanoikeudesta ja ministerivastuuasioiden käsittelystä (196/2000): `2000/196/fin@20110814` (6 § 5 elected members, 4-year term, age limit 67; 8 § quorum 8 members: ≥4 elected + ≥4 ex officio)
3. Laki eduskunnan virkamiehistä (1197/2003): `2003/1197/fin@20250112` (6 § minimum age 18, or 15 if compulsory education completed; 7 § public application period ≥14 calendar days)
4. Laki edustajanpalkkiosta (328/1947): `1947/328/fin@20150480`
5. Laki valtioneuvoston jäsenille maksettavista palkkioista ja korvauksista (1096/2006): `2006/1096/fin@20251066`
6. Laki tasavallan presidentin palkkiosta (1032/1999): `1999/1032/fin@20060359` (1 § annual remuneration 126,000 € + representation allowance 171,000 €, tax-exempt)
7. Laki Suomen vaakunasta (381/1978): `1978/381/fin@`
8. Laki menettelystä neuvoa-antavissa kansanäänestyksissä (571/1987): `1987/571/fin@19980715`
9. Konsulipalvelulaki (498/1999): `1999/498/fin@20240003`
10. Laki Suomen säädöskokoelmasta (188/2000): `2000/188/fin@20241033`
-/

namespace FinnishLaw.Constitutional.EduskuntaMinisteritJaKonsuli

open FinnishLaw.Core

/-- Valtakunnanoikeuslaki (196/2000) 8 §: The High Court of Impeachment has quorum when
    at least 8 members participate, including at least 4 elected by Parliament and
    at least 4 ex officio judicial members. -/
def highCourtOfImpeachmentHasQuorum (electedPresent exOfficioPresent : Nat) : Bool :=
  decide (electedPresent + exOfficioPresent ≥ 8 ∧ electedPresent ≥ 4 ∧ exOfficioPresent ≥ 4)

/-- Valtakunnanoikeuslaki (196/2000) 6 §: Elected member's term ends upon reaching age 67. -/
def highCourtElectedMemberEligibleByAge (ageYears : Nat) : Bool :=
  decide (ageYears < 67)

/-- Laki eduskunnan virkamiehistä (1197/2003) 6–7 §: Minimum age 18 (or 15 if compulsory
    education completed & suitable) and public application window at least 14 calendar days. -/
def parliamentOfficialAgeEligible (ageYears : Nat) (compulsoryEduDone : Bool) : Bool :=
  decide (ageYears ≥ 18) || (decide (ageYears ≥ 15) && compulsoryEduDone)

def parliamentVacancyNoticeValid (applicationCalendarDays : Nat) : Bool :=
  decide (applicationCalendarDays ≥ 14)

/-- Laki tasavallan presidentin palkkiosta (1032/1999) 1 §: Statutory tax-exempt annual
    remuneration (126,000 €) and representation allowance (171,000 €) in cents. -/
def presidentAnnualRemunerationCents : NatCents := 12_600_000
def presidentAnnualRepresentationCents : NatCents := 17_100_000
def presidentTotalAnnualCashAllowanceCents : NatCents :=
  presidentAnnualRemunerationCents + presidentAnnualRepresentationCents

theorem high_court_quorum_and_president_allowance (e j : Nat) :
    (highCourtOfImpeachmentHasQuorum e j = true → e + j ≥ 8 ∧ e ≥ 4 ∧ j ≥ 4) ∧
    highCourtElectedMemberEligibleByAge 67 = false ∧
    parliamentVacancyNoticeValid 14 = true ∧
    presidentTotalAnnualCashAllowanceCents = 29_700_000 := by
  refine ⟨?_, rfl, rfl, rfl⟩
  intro h
  unfold highCourtOfImpeachmentHasQuorum at h
  simp only [decide_eq_true_eq] at h
  exact h

end FinnishLaw.Constitutional.EduskuntaMinisteritJaKonsuli
