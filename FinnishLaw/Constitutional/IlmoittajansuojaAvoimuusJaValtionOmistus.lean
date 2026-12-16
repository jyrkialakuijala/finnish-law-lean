import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Whistleblower Protection, Transparency Register, State Shareholdings & Foreign Service (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2015–2026)
1. Laki Euroopan unionin ja kansallisen oikeuden rikkomisesta ilmoittavien henkilöiden suojelusta (1171/2022, Ilmoittajansuojelulaki): `2022/1171/fin@20250181` (10 § internal channel mandatory for ≥ **50** employees; 16 § feedback within **3 months**; 23 § retaliation ban)
2. Avoimuusrekisterilaki (430/2023): `2023/430/fin@` (3 § & 7 § mandatory registration of lobbying/advisory entities no later than day lobbying starts)
3. Laki valtioneuvoston oikeuskanslerin ja eduskunnan oikeusasiamiehen tehtävien jaosta (330/2022): `2022/330/fin@`
4. Ulkoasiainhallintolaki (204/2000): `2000/204/fin@20150258`
5. Laki hyvinvointialueilla ja kunnissa toimitettavissa neuvoa-antavissa kansanäänestyksissä noudatettavasta menettelystä (656/1990): `1990/656/fin@20260821`
6. Laki valtion lainanannosta sekä valtiontakauksesta ja valtiontakuusta (449/1988): `1988/449/fin@20260997`
7. Laki valtion yhtiöomistuksesta ja omistajaohjauksesta (1368/2007): `2007/1368/fin@20161315` (3 § Parliamentary consent required if state loses sole ownership, drops to ≤50% majority, or falls to ≤1/3 voting power)
8. Laki Valtiokonttorista (305/1991): `1991/305/fin@20261189`
9. Laki kansainvälisten suhteiden ja Euroopan unionin asioiden tutkimuslaitoksesta (544/2006, UPI/FIIA): `2006/544/fin@`
10. Laki oikeudesta luovuttaa valtion kiinteistövarallisuutta (973/2002): `2002/973/fin@20260996` (4 § Government cannot assign state real estate with fair value > **30,000,000 €** without Parliament)
-/

namespace FinnishLaw.Constitutional.IlmoittajansuojaAvoimuusJaValtionOmistus

open FinnishLaw.Core

/-- Ilmoittajansuojelulaki (1171/2022) 10 §: Organizations regularly employing at least
    50 employees/officials must establish an internal whistleblower reporting channel. -/
def requiresInternalWhistleblowerChannel (regularEmployeeCount : Nat) : Bool :=
  decide (regularEmployeeCount ≥ 50)

/-- Ilmoittajansuojelulaki 16 §: Feedback on follow-up measures must be given within 3 months. -/
def whistleblowerFeedbackTimely (monthsSinceAcknowledgement : Nat) : Bool :=
  decide (monthsSinceAcknowledgement ≤ 3)

/-- Valtion yhtiöomistuslaki (1368/2007) 3 §: Parliamentary consent is required whenever an
    ownership transaction causes the State's voting share (in basis points, 10000 = 100%)
    to drop below 100% (10000), drop to or below 50% (5000), or drop to or below 1/3 (3334). -/
def requiresParliamentConsentForStateOwnershipChange (priorVotingBps newVotingBps : Nat) : Bool :=
  (priorVotingBps == 10_000 && newVotingBps < 10_000) ||
  (priorVotingBps > 5_000 && newVotingBps ≤ 5_000) ||
  (priorVotingBps > 3_334 && newVotingBps ≤ 3_334)

/-- Laki oikeudesta luovuttaa valtion kiinteistövarallisuutta (973/2002) 4 §:
    Government cannot convey state real estate whose fair value exceeds 30,000,000 €
    (3,000,000,000 cents) or which has major heritage/conservation significance. -/
def governmentMayAssignStateRealEstate (fairValueCents : NatCents) (majorConservationOrHeritageValue : Bool) : Bool :=
  decide (fairValueCents ≤ 3_000_000_000) && !majorConservationOrHeritageValue

theorem whistleblower_ownership_and_real_estate_checks (n : Nat) :
    (requiresInternalWhistleblowerChannel n = true → n ≥ 50) ∧
    whistleblowerFeedbackTimely 3 = true ∧
    requiresParliamentConsentForStateOwnershipChange 5_500 4_900 = true ∧
    requiresParliamentConsentForStateOwnershipChange 7_000 6_000 = false ∧
    governmentMayAssignStateRealEstate 3_000_000_000 false = true ∧
    governmentMayAssignStateRealEstate 3_000_000_001 false = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl⟩
  intro h
  unfold requiresInternalWhistleblowerChannel at h
  simp only [decide_eq_true_eq] at h
  exact h

end FinnishLaw.Constitutional.IlmoittajansuojaAvoimuusJaValtionOmistus
