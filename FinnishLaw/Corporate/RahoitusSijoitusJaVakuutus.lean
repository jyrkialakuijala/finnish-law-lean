import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Investment Services, Deposit Guarantee, Common Funds, Insurance Companies & Book-Entry System (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Sijoituspalvelulaki (747/2012): `2012/747/fin@20260715` (11:7 § Investor Compensation Fund = 90% up to 20,000 €)
2. Laki rahoitusvakausviranomaisesta (1195/2014): `2014/1195/fin@20250598` (5:8 § Deposit Guarantee cap = 100,000 €)
3. Sijoitusrahastolaki (213/2019): `2019/213/fin@20260719` (13:7 § UCITS diversification: ≤ 10% single issuer, ≤ 20% single bank deposit)
4. Vakuutusyhtiölaki (521/2008): `2008/521/fin@20260600` (11:2 § Solvency II SCR own-funds coverage ≥ 100%)
5. Laki arvo-osuusjärjestelmästä ja selvitystoiminnasta (348/2017): `2017/348/fin@20260182` (4:3 § CSD shareholder register)
-/

namespace FinnishLaw.Corporate.RahoitusSijoitusJaVakuutus

open FinnishLaw.Core

/-! ## 1. Sijoituspalvelulaki (747/2012, 11:7 §) & Rahoitusvakauslaki (1195/2014, 5:8 §) -/

/-- Sijoituspalvelulaki 11 luku 7 §: Investor Compensation Fund payout = 90% of eligible claim,
    capped at 20,000 € per investor per investment firm (0 for criminal proceeds). -/
def investorCompensationPayoutCents
    (eligibleClaimCents : NatCents)
    (isCriminalProceeds : Bool := false) : NatCents :=
  if isCriminalProceeds then 0
  else min ((eligibleClaimCents * 9) / 10) (euros 20000)

/-- Rahoitusvakauslaki 5 luku 8 §: Standard Deposit Guarantee Fund (*Talletussuojarahasto*)
    payout = min(deposit, 100,000 €) per depositor per deposit bank. -/
def depositGuaranteePayoutCents (eligibleDepositCents : NatCents) : NatCents :=
  min eligibleDepositCents (euros 100000)

/-! ## 2. Sijoitusrahastolaki (213/2019, 13:7 §) & Vakuutusyhtiölaki (521/2008, 11:2 §) -/

/-- Sijoitusrahastolaki 13 luku 7 §: UCITS single-issuer securities cap (≤ 10% of fund NAV)
    and single-bank deposit cap (≤ 20% of fund NAV). -/
def meetsUCITSSingleCounterpartyLimits
    (singleIssuerSecuritiesCents singleBankDepositCents fundNavCents : NatCents) : Bool :=
  fundNavCents > 0 &&
  10 * singleIssuerSecuritiesCents ≤ fundNavCents &&
  5 * singleBankDepositCents ≤ fundNavCents

/-- Vakuutusyhtiölaki 11 luku 2 §: Insurer meets Solvency Capital Requirement (SCR) iff
    eligible own funds ≥ SCR (`ownFundsCents ≥ scrCents`). -/
def meetsSolvencyCapitalRequirement (eligibleOwnFundsCents scrCents : NatCents) : Bool :=
  eligibleOwnFundsCents ≥ scrCents

/-- Arvo-osuuslaki 4 luku 3 §: Book-entry CSD (*arvopaperikeskus*) must maintain an issuer-specific
    owner register for equity shares, fund units, and equity-linked securities. -/
def requiresCSDShareholderRegister (isBookEntryEquityOrFundUnit : Bool) : Bool :=
  isBookEntryEquityOrFundUnit

/-! ## Formal Financial Market & Solvency Theorems -/

/-- Sijoituspalvelulaki 11:7 §: Investor compensation NEVER exceeds 20,000 €, and is 0 for criminal proceeds. -/
theorem investor_compensation_capped_at_20k (claim : Nat) :
    investorCompensationPayoutCents claim false ≤ euros 20000 ∧
    investorCompensationPayoutCents claim true = 0 := by
  unfold investorCompensationPayoutCents
  dsimp only [NatCents]
  exact ⟨Nat.min_le_right _ (euros 20000), rfl⟩

/-- Rahoitusvakauslaki 5:8 §: Deposits ≤ 100,000 € are covered 100%, and payout NEVER exceeds 100,000 €. -/
theorem deposit_guarantee_exact_100k_cap (dep : Nat) :
    depositGuaranteePayoutCents dep ≤ euros 100000 ∧
    (dep ≤ euros 100000 → depositGuaranteePayoutCents dep = dep) := by
  unfold depositGuaranteePayoutCents
  dsimp only [NatCents]
  constructor
  · exact Nat.min_le_right dep (euros 100000)
  · intro h
    omega

/-- Sijoitusrahastolaki 13:7 §: Investing > 10% of NAV in a single issuer violates UCITS diversification. -/
theorem ucits_over_10pct_single_issuer_unlawful (sec dep nav : Nat) (h : 10 * sec > nav) :
    meetsUCITSSingleCounterpartyLimits sec dep nav = false := by
  unfold meetsUCITSSingleCounterpartyLimits
  dsimp only [NatCents]
  have hnot : ¬ (10 * sec ≤ nav) := by omega
  simp [hnot]

end FinnishLaw.Corporate.RahoitusSijoitusJaVakuutus
