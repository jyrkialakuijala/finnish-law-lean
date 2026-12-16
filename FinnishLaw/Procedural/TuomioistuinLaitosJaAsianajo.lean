import FinnishLaw.Core.Provenance

/-!
# Finnish Judiciary, Supreme Courts, Special Courts, Legal Profession & Trial Publicity (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2018–2026!)
1. Tuomioistuinlaki (673/2016): `2016/673/fin@20260966` (1:2 § 3-branch Finnish court architecture)
2. Laki asianajajista (496/1958): `1958/496/fin@20250543` (3 § Bar admission: age ≥ 25 + Finnish OTM law degree + good repute)
3. Laki luvan saaneista oikeudenkäyntiavustajista (715/2011): `2011/715/fin@20241039` (licensed trial counsel)
4. Laki oikeudenkäynnin julkisuudesta yleisissä tuomioistuimissa (370/2007): `2007/370/fin@20261178`
5. Laki oikeudenkäynnin julkisuudesta hallintotuomioistuimissa (381/2007): `2007/381/fin@20230237`
6. Laki korkeimmasta oikeudesta (665/2005): `2005/665/fin@20180886` (2:7 § 11-Justice reinforced chamber / plenary to depart from precedent)
7. Laki korkeimmasta hallinto-oikeudesta (1265/2006): `2006/1265/fin@20260496`
8. Laki oikeudenkäynnistä markkinaoikeudessa (100/2013): `2013/100/fin@20260510`
9. Laki oikeudenkäynnistä työtuomioistuimessa (646/1974): `1974/646/fin@20260965`
10. Laki oikeudenkäynnistä vakuutusoikeudessa (677/2016): `2016/677/fin@20260081`
-/

namespace FinnishLaw.Procedural.TuomioistuinLaitosJaAsianajo

open FinnishLaw.Core

inductive FinnishCourtBranch where
  | generalCourt       -- Käräjäoikeus, Hovioikeus, Korkein oikeus (Tuomioistuinlaki 1:2 §)
  | administrativeCourt -- Hallinto-oikeus, Korkein hallinto-oikeus
  | specialCourt       -- Markkinaoikeus, Työtuomioistuin, Vakuutusoikeus
  deriving DecidableEq, Repr, BEq

inductive FinnishCourtKind where
  | districtCourt | courtOfAppeal | supremeCourtKKO
  | administrativeCourt | supremeAdminCourtKHO
  | marketCourt | labourCourt | insuranceCourt
  deriving DecidableEq, Repr, BEq

def courtBranchOf (c : FinnishCourtKind) : FinnishCourtBranch :=
  match c with
  | .districtCourt | .courtOfAppeal | .supremeCourtKKO => .generalCourt
  | .administrativeCourt | .supremeAdminCourtKHO => .administrativeCourt
  | .marketCourt | .labourCourt | .insuranceCourt => .specialCourt

/-- Asianajajalaki 3 §: Core admission check for Finnish Bar (*Asianajaja*): age ≥ 25,
    Finnish Master of Laws (OTM), Bar exam, and honesty/suitability. -/
def meetsAdvocateAdmissionCore
    (ageYears : Nat)
    (hasFinnishOTMDegree : Bool)
    (passedBarExamAndReputable : Bool) : Bool :=
  ageYears ≥ 25 && hasFinnishOTMDegree && passedBarExamAndReputable

/-- KKO-laki 2 luku 7 §: Minimum Justices in a reinforced KKO chamber departing from prior precedent = 11
    (ordinary appeal panel = 5 Justices). -/
def kkoRequiredJustices (departingFromPriorPrecedent : Bool) : Nat :=
  if departingFromPriorPrecedent then 11 else 5

/-- Trial Publicity Acts (370/2007 & 381/2007): Hearings and judgments are public by default
    unless a specific statutory secrecy ground applies. -/
def isCourtHearingPublic (statutorySecrecyOrderApplies : Bool) : Bool :=
  !statutorySecrecyOrderApplies

theorem judiciary_architecture_and_kko_panel_verified (age : Nat) :
    courtBranchOf .marketCourt = .specialCourt ∧
    courtBranchOf .supremeAdminCourtKHO = .administrativeCourt ∧
    kkoRequiredJustices true = 11 ∧
    kkoRequiredJustices false = 5 ∧
    (age < 25 → meetsAdvocateAdmissionCore age true true = false) := by
  refine ⟨rfl, rfl, rfl, rfl, ?_⟩
  intro h
  unfold meetsAdvocateAdmissionCore
  have hnot : ¬ (age ≥ 25) := by omega
  simp [hnot]

end FinnishLaw.Procedural.TuomioistuinLaitosJaAsianajo
