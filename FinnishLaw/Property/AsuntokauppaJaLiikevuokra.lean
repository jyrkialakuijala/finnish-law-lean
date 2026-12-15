import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Asuntokauppalaki (843/1994) & Laki liikehuoneiston vuokrauksesta (482/1995)
Housing Transactions Act & Act on Commercial Leases (2026 Consolidated)

Sources: Finlex Open Data consolidated statutes
1. Asuntokauppalaki (843/1994, AsKL):
   - ELI: `http://data.finlex.fi/eli/sd/1994/843/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1994/843/fin@20251493`
2. Laki liikehuoneiston vuokrauksesta (482/1995, LHVL):
   - ELI: `http://data.finlex.fi/eli/sd/1995/482/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1995/482/fin@20260532`

Formalizes two crucial property-contract regimes complementing *Maakaari* & *AHVL*:
- AsKL 6 luku 14 §: Used housing-share sales (*käytetyn asunnon kauppa*):
  - Private seller: strict **2-year absolute defect cutoff** from handover (contrasting with
    *Maakaari* 2:25 §'s 5-year cutoff for real estate!), overridden only by bad faith / gross negligence!
  - Business enterprise seller (*elinkeinonharjoittaja*, 6:14 § 2 mom.): **NO 2-year absolute cutoff!**
- LHVL 42 §: Commercial leases (*liikehuoneiston vuokra*):
  - Default statutory notice: 3 months (landlord), 1 month (tenant), starting from end of month
  - Crucially **dispositional** (unlike residential AHVL 52 § — parties may freely agree to longer
    or shorter commercial notice periods AND deposits > 3 months!).
-/

namespace FinnishLaw.Property.AsuntokauppaJaLiikevuokra

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Asuntokauppalaki (843/1994, 6 luku 14 §) — Used Housing-Share Sales -/

/-- Absolute 2-year defect cutoff date for private-seller used housing-share sales (AsKL 6:14 § 2 mom.). -/
def usedHousingShareCutoffDate (handoverDate : Date) : Date :=
  statutoryDeadline handoverDate (.years 2)

/-- Whether a buyer of a used housing-company apartment (*käytetty asunto-osake*) may invoke
    a defect under AsKL 6 luku 14 §:
    - Always requires timely notice & claim specification within reasonable time of discovery
      (unless seller acted with bad faith / gross negligence).
    - If seller is a PRIVATE individual (not a business): ALSO subject to strict 2-year cutoff!
    - If seller is a BUSINESS enterprise (*elinkeinonharjoittaja*): 2-year cutoff does NOT apply! -/
def mayInvokeUsedHousingDefect
    (handoverDate : Date)
    (noticeDate : Date)
    (timelyFromDiscovery : Bool)
    (sellerIsBusinessEnterprise : Bool)
    (sellerBadFaithOrGrossNegligence : Bool := false) : Bool :=
  if sellerBadFaithOrGrossNegligence then
    true
  else if !timelyFromDiscovery then
    false
  else if sellerIsBusinessEnterprise then
    true -- 6:14 § 2 mom.: 2-year cutoff explicitly inapplicable to business sellers!
  else
    decide (noticeDate ≤ usedHousingShareCutoffDate handoverDate)

/-! ## Part II: Laki liikehuoneiston vuokrauksesta (482/1995, 42 §) — Commercial Leases -/

/-- Effective notice period (in months) for an indefinite commercial lease under LHVL 42 §:
    agreed contractual notice governs; if none agreed, defaults to 3 mo (landlord) / 1 mo (tenant). -/
def effectiveCommercialLeaseNoticeMonths
    (isLandlordGivingNotice : Bool)
    (agreedNoticeMonths : Option Nat := none) : Nat :=
  match agreedNoticeMonths with
  | some m => m -- LHVL 42 § is dispositional!
  | none => if isLandlordGivingNotice then 3 else 1

/-! ## Formal Housing Transaction & Commercial Lease Theorems -/

/-- AsKL 6 luku 14 § 2 mom.: A business seller of a used apartment is NEVER shielded by the
    2-year absolute cutoff when the buyer notifies within reasonable time of discovery! -/
theorem business_seller_no_two_year_cutoff (handover notice : Date) :
    mayInvokeUsedHousingDefect handover notice true true false = true := by
  rfl

/-- AsKL 6 luku 14 § 2 mom.: Absent bad faith / gross negligence, a private seller IS shielded
    after the 2-year cutoff expires. -/
theorem private_seller_barred_after_two_years (handover notice : Date)
    (hpast : usedHousingShareCutoffDate handover < notice) :
    mayInvokeUsedHousingDefect handover notice true false false = false := by
  unfold mayInvokeUsedHousingDefect
  have hnot : ¬ (notice ≤ usedHousingShareCutoffDate handover) := by
    intro hle
    exact (Int.not_le.mpr hpast) hle
  simp [hnot]

/-- LHVL 42 §: Default commercial lease notice without agreement is 3 months (landlord)
    and 1 month (tenant), while any expressly agreed commercial notice period prevails. -/
theorem commercial_lease_defaults_and_freedom (m : Nat) :
    effectiveCommercialLeaseNoticeMonths true none = 3 ∧
    effectiveCommercialLeaseNoticeMonths false none = 1 ∧
    effectiveCommercialLeaseNoticeMonths false (some m) = m := by
  simp [effectiveCommercialLeaseNoticeMonths]

end FinnishLaw.Property.AsuntokauppaJaLiikevuokra
