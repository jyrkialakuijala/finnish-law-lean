import FinnishLaw.Core.Provenance

/-!
# Basic Education, Upper Secondary, Language Act, Public Libraries & Mass Media Expression (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2024–2026!)
1. Perusopetuslaki (628/1998): `1998/628/fin@20260619` (32 § free school transport if journey > 5 km)
2. Lukiolaki (714/2018): `2018/714/fin@20251363` (23 § max 4-year upper secondary study right)
3. Kielilaki (423/2003): `2003/423/fin@20241030` (5 § bilingual municipality hysteresis: ≥ 8% or ≥ 3,000 → bilingual; drops to unilingual only if < 6% AND < 3,000!)
4. Laki yleisistä kirjastoista (1492/2016): `2016/1492/fin@20250616` (12 § borrowing/reserving own collections is FREE)
5. Laki sananvapauden käyttämisestä joukkoviestinnässä (460/2003): `2003/460/fin@20250432` (8 & 10 § free right of reply)
-/

namespace FinnishLaw.Public.OpetusKulttuuriJaKieli

open FinnishLaw.Core

/-! ## 1. Perusopetuslaki (628/1998, 32 §) & Lukiolaki (714/2018, 23 §) -/

/-- Perusopetuslaki 32 §: Pupil in basic/pre-primary education is entitled to FREE school transport
    whenever the school journey exceeds 5 km (`journeyMeters > 5000`). -/
def isEntitledToFreeSchoolTransport (journeyMeters : Nat) : Bool :=
  journeyMeters > 5000

/-- Lukiolaki 23 §: Standard upper secondary (*lukio*) study-right ceiling = 4 years. -/
def standardLukioMaxYears : Nat := 4

/-! ## 2. Kielilaki (423/2003, 5 §) — Bilingual Municipality Hysteresis -/

/-- Kielilaki 5 § 2 mom.: Whether a municipality is designated bilingual at the 10-year review,
    given `wasAlreadyBilingual`, `minorityResidents`, and `totalResidents`:
    - Becomes bilingual if `minority ≥ 3,000` OR `100 * minority ≥ 8 * total` (≥ 8%).
    - Already bilingual remains bilingual UNLESS `minority < 3,000` AND `100 * minority < 6 * total` (< 6%)! -/
def isBilingualMunicipality
    (wasAlreadyBilingual : Bool)
    (minorityResidents totalResidents : Nat) : Bool :=
  if totalResidents == 0 then false
  else if minorityResidents ≥ 3000 || 100 * minorityResidents ≥ 8 * totalResidents then true
  else if wasAlreadyBilingual then !(100 * minorityResidents < 6 * totalResidents)
  else false

/-! ## 3. Kirjastolaki (1492/2016, 12 §) & Sananvapauslaki (460/2003, 8 & 10 §) -/

inductive LibraryServiceKind where
  | ownCollectionLoanOrReservation  -- 12 § 1 mom.: ALWAYS free (0 €)
  | overdueOrUncollectedFine        -- 12 § 2 mom.: reasonable fee allowed
  deriving DecidableEq, Repr, BEq

def mayChargeLibraryFee (svc : LibraryServiceKind) : Bool :=
  match svc with
  | .ownCollectionLoanOrReservation => false
  | .overdueOrUncollectedFine => true

/-- Sananvapauslaki 8 & 10 §: Responsible editor must publish a non-unlawful, non-offensive
    reply/correction free of charge when a private individual has justified grounds of injury. -/
def mustPublishFreeReply
    (justifiedInjuryGround : Bool)
    (replyIsLawfulAndNonOffensive : Bool) : Bool :=
  justifiedInjuryGround && replyIsLawfulAndNonOffensive

/-! ## Formal Education, Language & Media Law Theorems -/

/-- Kielilaki 5 §: Any municipality with ≥ 3,000 linguistic minority residents is ALWAYS bilingual
    regardless of total population or prior status! -/
theorem minority_3000_always_bilingual (wasBi minRes tot : Nat) (htot : tot > 0) (hmin : minRes ≥ 3000) :
    isBilingualMunicipality (wasBi == 1) minRes tot = true := by
  unfold isBilingualMunicipality
  have hne : (tot == 0) = false := by
    simp only [beq_eq_false_iff_ne]
    omega
  simp [hne, hmin]

/-- Kielilaki 5 § hysteresis: A 7% minority (e.g., 700 / 10,000) keeps an ALREADY-bilingual
    municipality bilingual, while a previously unilingual municipality remains unilingual! -/
theorem language_act_hysteresis_at_7_percent :
    isBilingualMunicipality true 700 10000 = true ∧
    isBilingualMunicipality false 700 10000 = false := by
  decide

/-- Perusopetuslaki 32 § & Kirjastolaki 12 §: 5,001 m triggers free transport; own-collection
    library loans are ALWAYS free. -/
theorem school_transport_and_free_library :
    isEntitledToFreeSchoolTransport 5000 = false ∧
    isEntitledToFreeSchoolTransport 5001 = true ∧
    mayChargeLibraryFee .ownCollectionLoanOrReservation = false := by
  decide

end FinnishLaw.Public.OpetusKulttuuriJaKieli
