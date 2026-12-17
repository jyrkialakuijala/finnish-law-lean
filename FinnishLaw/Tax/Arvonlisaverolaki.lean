import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Arvonlisäverolaki (1501/1993) — Value Added Tax Act (2026 Consolidated)

Source: Finlex Open Data consolidated statute (reflecting 2026 VAT reform L 1358/2025!)
- ELI: `http://data.finlex.fi/eli/sd/1993/1501/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/1993/1501/fin@20260989`

Formalizes Finland's exact 2026 Value-Added Tax (ALV) regime:
- 3 §: Small-business VAT exemption threshold (*vähäisen toiminnan raja*) = **20,000 €**
  in BOTH the current calendar year AND the preceding calendar year!
- 84 §: Standard VAT rate = **25.5%** (`2550 bps`)
- 85 § (amended by L 1358/2025, effective 1.1.2026!): Reduced VAT rate lowered from 14% to
  **13.5%** (`1350 bps`) for food, restaurants, books, medicines, passenger transport,
  accommodation, culture & sports!
- 85 a §: Reduced VAT rate = **10.0%** (`1000 bps`) for newspapers & periodicals
- Exact net → VAT → gross calculation AND gross → VAT extraction (`gross * rate / (10000 + rate)`).
-/

namespace FinnishLaw.Tax.Arvonlisaverolaki

open FinnishLaw.Core

/-- Statutory small-business VAT exemption turnover cap (AVL 3 §): 20,000 € = 2,000,000 cents. -/
def smallBusinessThresholdCents : NatCents := euros 20000

/-- Whether a domestic Finnish seller qualifies for the AVL 3 § small-business VAT exemption:
    BOTH current calendar year turnover AND preceding calendar year turnover must be ≤ 20,000 €
    (unless seller voluntarily registered for VAT). -/
def isExemptSmallBusiness
    (currentYearTurnoverCents : NatCents)
    (previousYearTurnoverCents : NatCents)
    (voluntarilyRegistered : Bool := false) : Bool :=
  !voluntarilyRegistered &&
  currentYearTurnoverCents ≤ smallBusinessThresholdCents &&
  previousYearTurnoverCents ≤ smallBusinessThresholdCents

/-- 2026 Finnish statutory VAT rate categories (AVL 84 §, 85 § L 1358/2025, 85 a §). -/
inductive VATCategory2026 where
  | standard25_5        -- 84 §: General goods and services (25.5%)
  | reduced13_5         -- 85 § (eff. 1.1.2026): Food, restaurants, books, medicine, transport, hotels (13.5%)
  | reduced10_0         -- 85 a §: Newspapers and periodicals (10.0%)
  | zeroRatedOrExempt   -- Exports, intra-EU supplies, healthcare, education, financial services (0%)
  deriving DecidableEq, Repr, BEq

/-- Exact 2026 Finnish VAT rate in basis points (100 bps = 1%). -/
def vatRate2026Bps : VATCategory2026 → BasisPoints
  | .standard25_5      => 2550
  | .reduced13_5       => 1350
  | .reduced10_0       => 1000
  | .zeroRatedOrExempt => 0

/-- Exact VAT amount in Euro cents on a tax-exclusive net price `netCents` (half-up rounded). -/
def vatOnNetCents (netCents : NatCents) (cat : VATCategory2026) : NatCents :=
  applyBpsHalfUp netCents (vatRate2026Bps cat)

/-- Tax-inclusive gross price (`net + VAT`). -/
def grossFromNetCents (netCents : NatCents) (cat : VATCategory2026) : NatCents :=
  netCents + vatOnNetCents netCents cat

/-- Extract embedded VAT in Euro cents from a VAT-inclusive gross price `grossCents`:
    `VAT = gross * r / (10000 + r)` (half-up rounded). -/
def vatIncludedInGrossCents (grossCents : NatCents) (cat : VATCategory2026) : NatCents :=
  let r := vatRate2026Bps cat
  let denom := 10000 + r
  (grossCents * r + denom / 2) / denom

/-! ## Formal 2026 Finnish VAT Theorems -/

/-- Exact 2026 VAT rate hierarchy: `0% < 10.0% < 13.5% < 25.5%`. -/
theorem vat_2026_rate_hierarchy :
    vatRate2026Bps .zeroRatedOrExempt < vatRate2026Bps .reduced10_0 ∧
    vatRate2026Bps .reduced10_0 < vatRate2026Bps .reduced13_5 ∧
    vatRate2026Bps .reduced13_5 < vatRate2026Bps .standard25_5 := by
  decide

/-- AVL 3 §: Exceeding 20,000 € in EITHER the current OR the preceding calendar year
    removes small-business VAT exemption! -/
theorem exceeding_20k_either_year_ends_exemption (cur prev : Nat) (vol : Bool)
    (h : euros 20000 < cur ∨ euros 20000 < prev) :
    isExemptSmallBusiness cur prev vol = false := by
  unfold isExemptSmallBusiness smallBusinessThresholdCents
  rcases h with hc | hp
  · have hnot : ¬ (cur ≤ euros 20000) := Nat.not_le.mpr hc
    simp [hnot]
  · have hnot : ¬ (prev ≤ euros 20000) := Nat.not_le.mpr hp
    simp [hnot]

/-- Gross price is ALWAYS ≥ net price for every VAT category. -/
theorem gross_ge_net (net : NatCents) (cat : VATCategory2026) :
    net ≤ grossFromNetCents net cat :=
  Nat.le_add_right net _

/-- Zero-rated/exempt supplies add exactly 0 VAT and leave gross = net. -/
theorem zero_rated_no_vat (net : NatCents) :
    vatOnNetCents net .zeroRatedOrExempt = 0 ∧
    grossFromNetCents net .zeroRatedOrExempt = net := by
  simp [vatOnNetCents, grossFromNetCents, applyBpsHalfUp, vatRate2026Bps]

/-- Verified 2026 VAT calculations on 100.00 € net:
    - Standard 25.5%: VAT = 25.50 €, Gross = 125.50 € (and extracting VAT from 125.50 € = 25.50 €!)
    - Reduced 13.5% (2026 food/restaurant): VAT = 13.50 €, Gross = 113.50 €
    - Reduced 10.0% (newspapers): VAT = 10.00 €, Gross = 110.00 €. -/
theorem vat_2026_concrete_verification :
    grossFromNetCents (euros 100) .standard25_5 = 12550 ∧
    vatIncludedInGrossCents 12550 .standard25_5 = 2550 ∧
    grossFromNetCents (euros 100) .reduced13_5 = 11350 ∧
    vatIncludedInGrossCents 11350 .reduced13_5 = 1350 ∧
    grossFromNetCents (euros 100) .reduced10_0 = 11000 := by
  decide

/-! ## Transaction-Level VAT Engine Wiring AVL 3 § Small-Business Exemption -/

/-- Seller's AVL 3 § turnover profile determining whether supplies are exempt as small business. -/
structure SellerVATProfile where
  currentYearTurnoverCents : NatCents
  previousYearTurnoverCents : NatCents
  voluntarilyRegistered : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Complete statutory outcome of a domestic VAT calculation (distinguishing AVL 3 § small-business
    exemption from zero-rated/exempt supplies and taxable supplies). -/
inductive VATOutcome where
  | exemptSmallBusiness (netCents : NatCents)
  | exemptOrZeroRatedSupply (netCents : NatCents)
  | taxable (rateBps : BasisPoints) (vatCents : NatCents) (grossCents : NatCents)
  deriving DecidableEq, Repr, BEq

/-- Extract the VAT amount in Euro cents from a `VATOutcome`. -/
def VATOutcome.vatCents : VATOutcome → NatCents
  | .exemptSmallBusiness _     => 0
  | .exemptOrZeroRatedSupply _ => 0
  | .taxable _ vat _           => vat

/-- Transaction-level VAT assessment wiring AVL 3 § (`isExemptSmallBusiness`) directly into
    AVL 84–85 a § rate calculation so small-business exemption cannot be bypassed. -/
def computeTransactionVAT (seller : SellerVATProfile) (netCents : NatCents)
    (cat : VATCategory2026) : VATOutcome :=
  if isExemptSmallBusiness seller.currentYearTurnoverCents seller.previousYearTurnoverCents
      seller.voluntarilyRegistered then
    .exemptSmallBusiness netCents
  else
    match cat with
    | .zeroRatedOrExempt => .exemptOrZeroRatedSupply netCents
    | .standard25_5 | .reduced13_5 | .reduced10_0 =>
        .taxable (vatRate2026Bps cat) (vatOnNetCents netCents cat) (grossFromNetCents netCents cat)

/-- AVL 3 § wiring invariant: an exempt small business NEVER charges VAT on any supply category. -/
theorem exempt_small_business_always_zero_vat (seller : SellerVATProfile)
    (netCents : NatCents) (cat : VATCategory2026)
    (hex : isExemptSmallBusiness seller.currentYearTurnoverCents
             seller.previousYearTurnoverCents seller.voluntarilyRegistered = true) :
    computeTransactionVAT seller netCents cat = .exemptSmallBusiness netCents ∧
    (computeTransactionVAT seller netCents cat).vatCents = 0 := by
  simp [computeTransactionVAT, hex, VATOutcome.vatCents]

end FinnishLaw.Tax.Arvonlisaverolaki
