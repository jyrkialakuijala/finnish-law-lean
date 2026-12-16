import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Creditor Priority, Legal Aid, Court Mediation, Class Actions & Court Fees (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2015–2026!)
1. Laki velkojien maksunsaantijärjestyksestä (1578/1992, MJL): `1992/1578/fin@20150672`
   - 2 §: Default *pari passu* proportional distribution when estate assets are insufficient.
   - 5 §: Enterprise mortgage (*yrityskiinnitys*) gives bankruptcy priority to **50%** of net
     mortgaged asset value (balance ranks pari passu as unsecured!).
2. Oikeusapulaki (257/2002): `2002/257/fin@20260399` (2–3 § EU/EEA residence or Finnish-court jurisdiction + means test)
3. Laki riita-asioiden sovittelusta (394/2011): `2011/394/fin@20260404` (4 § voluntary court mediation)
4. Ryhmäkannelaki (444/2007): `2007/444/fin@20260403` (4 § qualified entity standing)
5. Tuomioistuinmaksulaki (1455/2015): `2015/1455/fin@20260967`
   - 2 § (2026 fee level!): KKO = **610 €**, KHO = **610 €**, Hovioikeus (criminal/enforcement) = **310 €**
   - 5 §: Individual social-welfare & healthcare appeals are **FREE (0 €)**!
-/

namespace FinnishLaw.Insolvency.MaksunsaantiOikeusapuJaSovittelu

open FinnishLaw.Core

/-! ## 1. Laki velkojien maksunsaantijärjestyksestä (1578/1992, 5 §) -/

/-- MJL 5 §: Priority bankruptcy payout to an enterprise-mortgage (*yrityskiinnitys*) holder
    from net encumbered estate value `netMortgagedValueCents` (50% cap before unsecured pool). -/
def enterpriseMortgagePriorityPayoutCents
    (securedClaimCents netMortgagedValueCents : NatCents) : NatCents :=
  min securedClaimCents (netMortgagedValueCents / 2)

/-! ## 2. Tuomioistuinmaksulaki (1455/2015, 2 & 5 § — 2026 Consolidated) -/

inductive FinnishCourtFeeCase where
  | supremeCourtKKO2026                 -- 2 § 1 k.: 610 €
  | supremeAdminCourtKHO2026            -- 2 § 2 k.: 610 €
  | courtOfAppealCriminalOrEnf2026      -- 2 § 3a k.: 310 €
  | individualSocialOrHealthAppeal      -- 5 § 1 k.: FREE (0 €)!
  deriving DecidableEq, Repr, BEq

def statutoryCourtFee2026Euros (c : FinnishCourtFeeCase) : Nat :=
  match c with
  | .supremeCourtKKO2026 => 610
  | .supremeAdminCourtKHO2026 => 610
  | .courtOfAppealCriminalOrEnf2026 => 310
  | .individualSocialOrHealthAppeal => 0

/-! ## 3. Legal Aid (257/2002), Court Mediation (394/2011) & Class Actions (444/2007) -/

/-- Oikeusapulaki 2 §: Personal/jurisdictional eligibility for Finnish state legal aid. -/
def isJurisdictionallyEligibleForLegalAid
    (domiciledInFinlandOrEUEEA : Bool)
    (caseHeardInFinnishCourt : Bool) : Bool :=
  domiciledInFinlandOrEUEEA || caseHeardInFinnishCourt

/-- Tuomioistuinsovittelulaki 4 §: Court mediation requires voluntary agreement of all parties. -/
def mayCommenceCourtMediation (allPartiesConsent isSuitableForMediation : Bool) : Bool :=
  allPartiesConsent && isSuitableForMediation

/-- Ryhmäkannelaki 4 §: Only a designated qualified entity (*oikeutettu yksikkö*, e.g. Consumer
    Ombudsman) has standing to file a Finnish class action. -/
def hasClassActionStanding (isDesignatedQualifiedEntity : Bool) : Bool :=
  isDesignatedQualifiedEntity

/-! ## Formal Insolvency Priority, Legal Aid & Court Fee Theorems -/

/-- MJL 5 §: In bankruptcy, an enterprise mortgage NEVER captures more than 50% of the net
    encumbered asset value on a priority basis (leaving ≥ 50% for the general estate!). -/
theorem enterprise_mortgage_priority_le_half_estate (claim val : Nat) :
    enterpriseMortgagePriorityPayoutCents claim val ≤ val / 2 := by
  unfold enterpriseMortgagePriorityPayoutCents
  dsimp only [NatCents]
  exact Nat.min_le_right claim (val / 2)

/-- Tuomioistuinmaksulaki 2 & 5 § (2026): Both Supreme Courts charge 610 € in 2026, while
    individual social/healthcare appeals are completely free (0 €). -/
theorem court_fees_2026_verified :
    statutoryCourtFee2026Euros .supremeCourtKKO2026 = 610 ∧
    statutoryCourtFee2026Euros .supremeAdminCourtKHO2026 = 610 ∧
    statutoryCourtFee2026Euros .courtOfAppealCriminalOrEnf2026 = 310 ∧
    statutoryCourtFee2026Euros .individualSocialOrHealthAppeal = 0 := by
  decide

/-- Tuomioistuinsovittelulaki 4 § & Ryhmäkannelaki 4 §: Court mediation cannot be forced without
    consent; an ordinary private individual lacks standing to file a class action directly. -/
theorem mediation_voluntary_and_class_action_standing :
    mayCommenceCourtMediation false true = false ∧
    hasClassActionStanding false = false := by
  decide

end FinnishLaw.Insolvency.MaksunsaantiOikeusapuJaSovittelu
