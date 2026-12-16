import FinnishLaw.Core.Provenance

/-!
# Ombudsman, Chancellor of Justice, Political Parties, Campaign Finance & Åland Autonomy (5 Statutes)

Sources: Finlex Open Data consolidated statutes
1. Laki eduskunnan oikeusasiamiehestä (197/2002): `2002/197/fin@20150374` (3 § legality oversight jurisdiction)
2. Laki valtioneuvoston oikeuskanslerista (193/2000): `2000/193/fin@20221173` (4 § legality oversight jurisdiction)
3. Puoluelaki (10/1969): `1969/10/fin@20260824` (2 § ≥ **5,000** eligible voters to register party; 8 b § **30,000 €/yr** single-donor cap)
4. Vaalirahoituslaki (273/2009): `2009/273/fin@20251076` (4 § municipal **3,000 €** / parliamentary **6,000 €** / EU **10,000 €** donor cap; anonymous donor ban)
5. Ahvenanmaan itsehallintolaki (1144/1991): `1991/1144/fin@20200911` (7 § Åland right of domicile *kotiseutuoikeus*: Finnish citizen + ≥ **5 yrs** Åland domicile + satisfactory Swedish!)
-/

namespace FinnishLaw.Constitutional.OikeusasiamiesPuolueetJaAhvenanmaa

open FinnishLaw.Core

/-! ## 1. Puoluelaki (10/1969, 2 & 8 b §) & Vaalirahoituslaki (273/2009, 4 §) -/

/-- Puoluelaki 2 §: Registering a political party requires ≥ 5,000 eligible-voter supporters
    and democratic association rules. -/
def qualifiesForPartyRegistration (supporterCount : Nat) (democraticRules : Bool) : Bool :=
  supporterCount ≥ 5000 && democraticRules

/-- Puoluelaki 8 b §: Single-donor annual donation to a political party is lawful iff donor
    is identifiable AND total value ≤ 30,000 €/yr (excluding party-affiliated entity). -/
def isPartyDonationLawful (donorIdentifiable : Bool) (annualEuros : Nat) : Bool :=
  donorIdentifiable && annualEuros ≤ 30000

inductive ElectionFundingScope where
  | municipal      -- 4 §: max 3,000 € per donor
  | parliamentary  -- 4 §: max 6,000 € per donor
  | european       -- 4 §: max 10,000 € per donor
  deriving DecidableEq, Repr, BEq

def maxCandidateDonorCapEuros (e : ElectionFundingScope) : Nat :=
  match e with
  | .municipal => 3000
  | .parliamentary => 6000
  | .european => 10000

def isCandidateDonationLawful (e : ElectionFundingScope) (donorIdentifiable : Bool) (eurosAmount : Nat) : Bool :=
  donorIdentifiable && eurosAmount ≤ maxCandidateDonorCapEuros e

/-! ## 2. Ahvenanmaan itsehallintolaki (1144/1991, 7 §) & Legality Overseers (197/2002 & 193/2000) -/

/-- Ahvenanmaan itsehallintolaki 7 §: Right of domicile in Åland (*kotiseutuoikeus / hembygdsrätt*)
    must be granted on application (absent weighty bars) to a Finnish citizen with ≥ 5 years
    uninterrupted domicile in Åland and satisfactory Swedish. -/
def qualifiesForAlandRightOfDomicile
    (isFinnishCitizen : Bool)
    (uninterruptedAlandYears : Nat)
    (satisfactorySwedish : Bool)
    (noWeightyBars : Bool := true) : Bool :=
  isFinnishCitizen && uninterruptedAlandYears ≥ 5 && satisfactorySwedish && noWeightyBars

/-- Parliamentary Ombudsman (197/2002 3 §) & Chancellor of Justice (193/2000 4 §): Both supreme
    overseers investigate complaints within jurisdiction whenever unlawful conduct is suspected. -/
def triggersSupremeLegalityInvestigation (withinJurisdiction reasonToSuspectUnlawfulAct : Bool) : Bool :=
  withinJurisdiction && reasonToSuspectUnlawfulAct

/-! ## Formal Constitutional Oversight, Parties & Åland Theorems -/

/-- Puoluelaki 8 b § & Vaalirahoituslaki 4 §: Unidentifiable (anonymous) donations are NEVER lawful
    for parties or candidates, and candidate caps strictly rise: municipal < parliamentary < EU. -/
theorem anonymous_donations_barred_and_cap_order (e : ElectionFundingScope) (amt : Nat) :
    isPartyDonationLawful false amt = false ∧
    isCandidateDonationLawful e false amt = false ∧
    maxCandidateDonorCapEuros .municipal < maxCandidateDonorCapEuros .parliamentary ∧
    maxCandidateDonorCapEuros .parliamentary < maxCandidateDonorCapEuros .european := by
  exact ⟨rfl, rfl, by decide, by decide⟩

/-- Ahvenanmaan itsehallintolaki 7 §: Non-Finnish citizens and applicants with < 5 yrs Åland
    domicile do not meet the standard 7 § right-of-domicile criteria. -/
theorem aland_domicile_requires_citizenship_and_5_years (yrs : Nat) (sw : Bool) :
    qualifiesForAlandRightOfDomicile false yrs sw true = false ∧
    (yrs < 5 → qualifiesForAlandRightOfDomicile true yrs sw true = false) := by
  constructor
  · rfl
  · intro h
    unfold qualifiesForAlandRightOfDomicile
    have hnot : ¬ (yrs ≥ 5) := by omega
    simp [hnot]

end FinnishLaw.Constitutional.OikeusasiamiesPuolueetJaAhvenanmaa
