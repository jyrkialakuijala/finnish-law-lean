import FinnishLaw.Core.Provenance

/-!
# Consumer Safety, Market Surveillance, Audiovisual Ratings, Yle, Dangerous Goods, Bills & Cheques (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2019–2026!)
1. Kuluttajaturvallisuuslaki (920/2011): `2011/920/fin@20230225`
2. Laki kuluttajansuojaviranomaisten eräistä toimivaltuuksista (566/2020): `2020/566/fin@20260575`
3. Markkinavalvontalaki (1137/2016): `2016/1137/fin@20261025`
4. Sähköturvallisuuslaki (1135/2016): `2016/1135/fin@20260190`
5. Mittauslaitelaki (707/2011): `2011/707/fin@20250738`
6. Kuvaohjelmalaki (710/2011): `2011/710/fin@20230244` (16 § exact age ratings: S=0, 7, 12, 16, 18 + 3-yr adult-accompanied flexibility for 7/12/16!)
7. Laki Yleisradio Oy:stä (1380/1993): `1993/1380/fin@20250412`
8. Laki vaarallisten aineiden kuljetuksesta (541/2023, VAK): `2023/541/fin@20250704`
9. Vekselilaki (242/1932): `1932/242/fin@20191126` (70 § **3-year** limitation against acceptor, **1-year** recourse!)
10. Shekkilaki (244/1932): `1932/244/fin@20191127` (29 § **20-day** European / **70-day** intercontinental presentation deadline!)
-/

namespace FinnishLaw.Civil.KuluttajaturvaMediaVekseliJaVAK

open FinnishLaw.Core

inductive AudiovisualAgeRating
  | S_allAges   -- 0
  | age7        -- 7 (4+ with adult!)
  | age12       -- 12 (9+ with adult!)
  | age16       -- 16 (13+ with adult!)
  | age18       -- 18 (STRICT — no adult-accompanied flexibility!)
  deriving DecidableEq, Repr, BEq

/-- Kuvaohjelmalaki 6 & 16 §: Whether a viewer of `viewerAge` may view an audiovisual programme
    rated `rating` (3-year flexibility when accompanied by an adult for ratings 7, 12, 16; NEVER for 18!). -/
def mayViewAudiovisualProgramme
    (rating : AudiovisualAgeRating)
    (viewerAge : Nat)
    (accompaniedByAdult : Bool) : Bool :=
  match rating with
  | .S_allAges => true
  | .age7 => viewerAge ≥ (if accompaniedByAdult then 4 else 7)
  | .age12 => viewerAge ≥ (if accompaniedByAdult then 9 else 12)
  | .age16 => viewerAge ≥ (if accompaniedByAdult then 13 else 16)
  | .age18 => viewerAge ≥ 18

/-- Vekselilaki 70 §: Bill of exchange limitation in years (3 yrs vs acceptor, 1 yr recourse). -/
def billOfExchangeLimitationYears (againstAcceptor : Bool) : Nat :=
  if againstAcceptor then 3 else 1

/-- Shekkilaki 29 §: Statutory cheque presentation period in days (20d Europe/Mediterranean, 70d other). -/
def chequePresentationDays (issuedOutsideEuropeAndMediterranean : Bool) : Nat :=
  if issuedOutsideEuropeAndMediterranean then 70 else 20

theorem audiovisual_18_strict_and_negotiable_instruments (age : Nat) :
    (age < 18 → mayViewAudiovisualProgramme .age18 age true = false) ∧
    mayViewAudiovisualProgramme .age12 9 true = true ∧
    mayViewAudiovisualProgramme .age12 9 false = false ∧
    billOfExchangeLimitationYears true = 3 ∧
    chequePresentationDays false = 20 ∧
    chequePresentationDays true = 70 := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl⟩
  intro h
  unfold mayViewAudiovisualProgramme
  have hnot : ¬ (age ≥ 18) := by omega
  simp [hnot]

end FinnishLaw.Civil.KuluttajaturvaMediaVekseliJaVAK
