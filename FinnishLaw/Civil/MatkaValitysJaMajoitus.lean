import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time

/-!
# Package Travel, Real Estate Brokerage, Pawnshops & Hospitality (5 Statutes)

Sources: Finlex Open Data consolidated statutes
1. Laki matkapalveluyhdistelmistä (901/2017): `2017/901/fin@20200577` (14 § organiser cancellation notice 20d/7d/48h; 16 § 14-day refund)
2. Laki kiinteistönvälitysliikkeistä ja vuokrahuoneiston välitysliikkeistä (1075/2000): `2000/1075/fin@20250719` (5 § ≥ 50% LKV/LVV staff rule)
3. Laki kiinteistöjen ja vuokrahuoneistojen välityksestä (1074/2000): `2000/1074/fin@20110229` (5 § max 4-month brokerage assignment term)
4. Laki panttilainauslaitoksista (1353/1992): `1992/1353/fin@20250595` (25 § 1-year pawn-auction surplus claim window)
5. Laki majoitus- ja ravitsemistoiminnasta (308/2006): `2006/308/fin@20240361` (5 § customer selection & disturbance removal right)
-/

namespace FinnishLaw.Civil.MatkaValitysJaMajoitus

open FinnishLaw.Core

/-! ## 1. Laki matkapalveluyhdistelmistä (901/2017, 14 & 16 §) -/

/-- Matkapalvelulaki 14 §: Minimum notice in hours before trip start when organiser cancels for
    insufficient participants: > 6 days → 20 days (480h); 2–6 days → 7 days (168h); < 2 days → 48h! -/
def organiserMinCancellationNoticeHours (tripDurationDays : Nat) : Nat :=
  if tripDurationDays > 6 then 20 * 24
  else if tripDurationDays ≥ 2 then 7 * 24
  else 48

/-- Matkapalvelulaki 16 §: Refund of traveller payments due within 14 days of cancellation. -/
def packageTravelRefundDeadline (cancellationDate : Date) : Date :=
  cancellationDate.addDays 14

/-! ## 2. Real Estate Brokerage (1075/2000 5 § & 1074/2000 5 §) -/

/-- Välitysliikelaki 5 §: At least half (`2 * qualified ≥ total`) of brokerage staff in the
    agency and each branch must hold statutory LKV/LVV qualification. -/
def meetsBrokerageQualificationRatio (qualifiedBrokers totalBrokers : Nat) : Bool :=
  totalBrokers > 0 && 2 * qualifiedBrokers ≥ totalBrokers

/-- Välityslaki 5 § 3 mom.: Brokerage assignment term is lawful iff ≤ 4 months at a time. -/
def isBrokerageAssignmentTermLawful (months : Nat) : Bool :=
  months ≤ 4

/-! ## 3. Pawnshops (1353/1992 25 §) & Hospitality (308/2006 5 §) -/

/-- Panttilainauslaki 25 §: Borrower's claim for pawn-auction surplus is timely within 1 year (365 days). -/
def isPawnSurplusClaimTimely (daysSinceAuction : Nat) : Bool :=
  daysSinceAuction ≤ 365

/-- Majoitus- ja ravitsemistoimintalaki 5 §: Operator may refuse entry on justified order/concept
    grounds (subject to non-discrimination laws). -/
def mayRefuseHospitalityEntry (justifiedOrderOrConceptGround : Bool) (isDiscriminatory : Bool) : Bool :=
  justifiedOrderOrConceptGround && !isDiscriminatory

/-! ## Formal Package Travel, Brokerage & Pawnshop Theorems -/

/-- Matkapalvelulaki 14 §: Organiser cancellation notice is monotonically non-decreasing in trip duration. -/
theorem package_cancel_notice_mono (d₁ d₂ : Nat) (h : d₁ ≤ d₂) :
    organiserMinCancellationNoticeHours d₁ ≤ organiserMinCancellationNoticeHours d₂ := by
  unfold organiserMinCancellationNoticeHours
  repeat (first | split | omega)

/-- Välitysliikelaki 5 § & Välityslaki 5 §: 2 of 5 LKV brokers fails the 50% rule, 3 of 5 passes;
    a 6-month brokerage assignment exceeds the 4-month statutory cap. -/
theorem brokerage_rules_verified :
    meetsBrokerageQualificationRatio 2 5 = false ∧
    meetsBrokerageQualificationRatio 3 5 = true ∧
    isBrokerageAssignmentTermLawful 4 = true ∧
    isBrokerageAssignmentTermLawful 6 = false := by
  decide

/-- Majoitus- ja ravitsemistoimintalaki 5 §: Discriminatory refusal of entry is ALWAYS unlawful. -/
theorem discriminatory_hospitality_refusal_unlawful (g : Bool) :
    mayRefuseHospitalityEntry g true = false := by
  unfold mayRefuseHospitalityEntry
  simp

end FinnishLaw.Civil.MatkaValitysJaMajoitus
