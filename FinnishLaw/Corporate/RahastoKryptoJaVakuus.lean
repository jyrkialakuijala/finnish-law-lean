import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Alternative Funds (AIFM), Crowdfunding, MiCA Crypto-Assets, Natural Gas & Enterprise Mortgage (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2024–2026!)
1. Laki vaihtoehtorahastojen hoitajista (162/2014, AIFML): `2014/162/fin@20260261` (1:2 § > 100 M€ leveraged / > 500 M€ unleveraged 5-yr lock-up authorization threshold)
2. Laki joukkorahoituspalvelun tarjoamisesta (203/2022): `2022/203/fin@20260262` (1 & 4 § EU ECSPR licence + 5 M€ 12-month project cap)
3. Laki kryptovarapalvelun tarjoajista ja kryptovaramarkkinoista (402/2024): `2024/402/fin@` (MiCA 1 & 4 § FIN-FSA authorization & ancillary business protection)
4. Maakaasumarkkinalaki (587/2017): `2017/587/fin@20251384` (55 § negotiated third-party storage access)
5. Yrityskiinnityslaki (634/1984): `1984/634/fin@20260390` (3 § floating charge covers movable business assets & IP, NOT real estate!)
-/

namespace FinnishLaw.Corporate.RahastoKryptoJaVakuus

open FinnishLaw.Core

/-! ## 1. Laki vaihtoehtorahastojen hoitajista (162/2014, 1 luku 2 §) -/

/-- AIFML 1 luku 2 §: Whether an Alternative Investment Fund Manager (AIFM) requires full
    FIN-FSA authorization (rather than registration-only):
    - AUM > 100 M€ (with leverage OR < 5-yr redemption lock-up), OR
    - AUM > 500 M€ (even if unleveraged AND 5-year redemption lock-up)! -/
def requiresFullAIFMAuthorization
    (aumMillionEuros : Nat)
    (usesLeverage : Bool)
    (hasFiveYearRedemptionLockup : Bool) : Bool :=
  if !usesLeverage && hasFiveYearRedemptionLockup then aumMillionEuros > 500
  else aumMillionEuros > 100

/-! ## 2. Crowdfunding (203/2022), MiCA Crypto (402/2024), Natural Gas (587/2017) & Enterprise Mortgage (634/1984) -/

/-- EU ECSPR / Joukkorahoituslaki (203/2022): Crowdfunding offer is within the ECSPR 5,000,000 €
    12-month project-owner ceiling. -/
def isWithinECSPRCrowdfundingCap (twelveMonthOfferCents : NatCents) : Bool :=
  twelveMonthOfferCents ≤ euros 5000000

/-- Kryptovaralaki (402/2024, 4 §): CASP / ART issuer may conduct ancillary business iff
    authorized and it does not jeopardize client interests. -/
def isCASPAncillaryBusinessLawful (authorizedByFiva jeopardizesClientInterests : Bool) : Bool :=
  authorizedByFiva && !jeopardizesClientInterests

inductive BusinessAssetKind where
  | machineryOrInventory    -- 3 § 1 k.: covered by enterprise mortgage
  | intellectualProperty    -- 3 § 2 k.: covered by enterprise mortgage
  | realEstateLand          -- NOT movable property → covered by Maakaari real-estate mortgage, NOT Yrityskiinnitys!
  deriving DecidableEq, Repr, BEq

/-- Yrityskiinnityslaki 3 §: Enterprise mortgage (*yrityskiinnitys*) attaches to movable business
    assets & IP, NOT real estate land. -/
def isCoveredByEnterpriseMortgage (a : BusinessAssetKind) : Bool :=
  match a with
  | .machineryOrInventory | .intellectualProperty => true
  | .realEstateLand => false

/-- Maakaasumarkkinalaki 55 §: Storage operator must negotiate third-party access when
    technically and economically necessary for efficient network access. -/
def mustNegotiateGasStorageAccess (technicallyAndEconomicallyNecessary : Bool) : Bool :=
  technicallyAndEconomicallyNecessary

/-! ## Formal AIFM, Crowdfunding, Crypto & Enterprise Mortgage Theorems -/

/-- AIFML 1:2 §: Any AIFM managing > 500 M€ ALWAYS requires full FIN-FSA authorization regardless
    of leverage or redemption lock-up! -/
theorem aifm_over_500m_always_needs_authorization (aum : Nat) (lev lock : Bool) (h : aum > 500) :
    requiresFullAIFMAuthorization aum lev lock = true := by
  unfold requiresFullAIFMAuthorization
  cases lev <;> cases lock <;> (simp only [Bool.not_true, Bool.not_false, Bool.false_and, Bool.true_and, ↓reduceIte, Bool.false_eq_true, decide_eq_true_eq]; omega)

/-- Yrityskiinnityslaki 3 § & Crowdfunding (203/2022): IP & machinery are covered by enterprise
    mortgage while real estate land is not; 5,000,000 € fits ECSPR cap while 5,000,001 € exceeds it. -/
theorem enterprise_mortgage_and_crowdfunding_verified :
    isCoveredByEnterpriseMortgage .intellectualProperty = true ∧
    isCoveredByEnterpriseMortgage .realEstateLand = false ∧
    isWithinECSPRCrowdfundingCap (euros 5000000) = true ∧
    isWithinECSPRCrowdfundingCap (euros 5000001) = false := by
  decide

end FinnishLaw.Corporate.RahastoKryptoJaVakuus
