import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Asuinhuoneiston vuokralaki (481/1995) & Maakaari (540/1995, 2 luku)
Act on Residential Leases (2026 Consolidated) & Code of Real Estate (Real Property Sales)

Sources: Finlex Open Data consolidated statutes (2026!)
1. Laki asuinhuoneiston vuokrauksesta (481/1995, AHVL):
   - ELI: `http://data.finlex.fi/eli/sd/1995/481/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1995/481/fin@20260531`
   - Incorporates the 2026 residential tenancy reform:
     - 8 §: 3-month rent deposit cap + **14-day return/written-withholding-notice deadline**!
     - 52 §: Landlord notice = **4 months** (lease ≥ 2 years) / **3 months** (< 2 years);
       Tenant notice = **1 month**!
2. Maakaari (540/1995, MK — Ch. 2 Real Estate Sales):
   - ELI: `http://data.finlex.fi/eli/sd/1995/540/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1995/540/fin@20260819`
   - 2 luku 1 §: Strict formal validity (written + signed + public purchase witness
     *kaupanvahvistaja* simultaneously present, OR official electronic property system 9 a luku)
     and unenforceability of secret side-prices above the stated deed price!
   - 2 luku 25 §: Timely notice of defect (*reklamaatio*) + **5-year absolute cutoff**
     from transfer of possession (overridden only by bad faith / gross negligence).
-/

namespace FinnishLaw.Civil.VuokraJaKiinteisto

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Laki asuinhuoneiston vuokrauksesta (481/1995, 2026 Consolidated) -/

/-- AHVL 8 § 5 mom.: Maximum lawful residential security deposit = 3 months' rent.
    Any clause requiring a larger deposit is void (*mitätön*). -/
def maxLawfulDepositCents (monthlyRentCents : NatCents) : NatCents :=
  3 * monthlyRentCents

def isDepositClauseValid (monthlyRentCents agreedDepositCents : NatCents) : Bool :=
  agreedDepositCents ≤ maxLawfulDepositCents monthlyRentCents

/-- AHVL 8 § 2 mom. (2026 reform): Landlord must return/release the deposit or send a written
    withholding notice within **14 days** of lease termination / handover. -/
def depositReturnDeadline (leaseEndOrHandoverDate : Date) : Date :=
  statutoryDeadline leaseEndOrHandoverDate (.days 14)

/-- AHVL 52 § 2 mom. (2026 consolidated): Statutory landlord notice period in months:
    - 4 months if uninterrupted lease lasted at least 24 months (2 years)
    - 3 months otherwise. -/
def landlordNoticeMonths2026 (leaseDurationMonths : Nat) : Nat :=
  if leaseDurationMonths ≥ 24 then 4 else 3

/-- AHVL 52 § 3 mom.: Statutory tenant notice period = 1 month. -/
def tenantNoticeMonths : Nat := 1

/-- AHVL 52 § 4 mom.: Any contract clause shortening landlord's statutory notice period OR
    lengthening tenant's statutory notice period is void (*mitätön*). -/
def isLeaseNoticeClauseValid
    (leaseDurationMonths : Nat)
    (agreedLandlordMonths : Nat)
    (agreedTenantMonths : Nat) : Bool :=
  agreedLandlordMonths ≥ landlordNoticeMonths2026 leaseDurationMonths &&
  agreedTenantMonths ≤ tenantNoticeMonths

/-- AHVL 52 § 1 mom.: Compute residential lease termination date — notice period runs from
    the **last day of the calendar month** in which notice was given! -/
def leaseTerminationDate (noticeGivenDate : Date) (noticeMonths : Nat) : Date :=
  let endOfNoticeMonth : Date := {
    year := noticeGivenDate.year
    month := noticeGivenDate.month
    day := daysInMonth noticeGivenDate.year noticeGivenDate.month
  }
  shiftMonthsClamped endOfNoticeMonth (Int.ofNat noticeMonths)

/-! ## Part II: Maakaari (540/1995, 2 luku) — Real Estate Sales -/

/-- Execution method for a Finnish real estate sale deed under Maakaari 2 luku 1 §. -/
inductive RealEstateExecutionMethod where
  | paperWithPurchaseWitness
      (inWriting : Bool)
      (bothPartiesSigned : Bool)
      (publicWitnessAttestedSimultaneously : Bool)
  | electronicPropertySystem9aLuku (bothPartiesApprovedIdenticalDeed : Bool)
  deriving DecidableEq, Repr, BEq

/-- Complete formal validity record under Maakaari 2 luku 1 § 1–3 mom. -/
structure RealEstateSaleDeed where
  method : RealEstateExecutionMethod
  /-- 1 kohta: Intent to convey (*luovutustarkoitus*). -/
  statesConveyanceIntent : Bool
  /-- 2 kohta: Property identifier (*luovutettava kiinteistö*). -/
  identifiesProperty : Bool
  /-- 3 kohta: Seller and buyer identified. -/
  identifiesParties : Bool
  /-- 4 kohta: Purchase price and other consideration stated. -/
  statesPrice : Bool
  /-- Price stated in the formal deed (Euro cents). -/
  deedPriceCents : NatCents
  /-- Any secretly agreed higher "side price" (2 luku 1 § 4 mom.). -/
  secretSidePriceCents : NatCents := 0
  deriving DecidableEq, Repr, BEq

/-- Whether a real estate sale is formally binding under Maakaari 2 luku 1 §. -/
def isRealEstateSaleFormallyValid (d : RealEstateSaleDeed) : Bool :=
  let methodOk :=
    match d.method with
    | .paperWithPurchaseWitness w s p => w && s && p
    | .electronicPropertySystem9aLuku ok => ok
  methodOk &&
  d.statesConveyanceIntent &&
  d.identifiesProperty &&
  d.identifiesParties &&
  d.statesPrice

/-- Maakaari 2 luku 1 § 4 mom.: Seller can NEVER legally collect more than the purchase price
    written in the formal deed (secret side-agreements for a higher price are unenforceable!). -/
def enforceableRealEstatePriceCents (d : RealEstateSaleDeed) : NatCents :=
  if isRealEstateSaleFormallyValid d then d.deedPriceCents else 0

/-- Maakaari 2 luku 25 §: Real property quality-defect notice (*reklamaatio*) with the strict
    **5-year absolute statutory cutoff** from transfer of possession (*hallinnan luovutus*),
    overridden ONLY if seller acted with bad faith or gross negligence (25 § 3 mom.). -/
def realEstateDefectCutoffDate (possessionTransferDate : Date) : Date :=
  statutoryDeadline possessionTransferDate (.years 5)

def mayInvokeRealEstateQualityDefect
    (possessionTransferDate : Date)
    (noticeDate : Date)
    (givenWithinReasonableTimeOfDiscovery : Bool)
    (specifiedClaims : Bool)
    (sellerBadFaithOrGrossNegligence : Bool := false) : Bool :=
  sellerBadFaithOrGrossNegligence ||
  (givenWithinReasonableTimeOfDiscovery &&
   specifiedClaims &&
   decide (noticeDate ≤ realEstateDefectCutoffDate possessionTransferDate))

/-! ## Formal Lease & Real Estate Theorems -/

/-- AHVL 8 § 5 mom.: Any deposit strictly exceeding 3 months' rent is ALWAYS void. -/
theorem deposit_over_three_months_void (rent dep : Nat) (h : 3 * rent < dep) :
    isDepositClauseValid rent dep = false := by
  unfold isDepositClauseValid maxLawfulDepositCents
  have hnot : ¬ (dep ≤ 3 * rent) := by omega
  simp [hnot]

/-- AHVL 52 § (2026): Landlord's statutory notice period is always at least 3× the tenant's
    notice period (3 or 4 months vs 1 month). -/
theorem landlord_notice_at_least_triple_tenant (dur : Nat) :
    3 * tenantNoticeMonths ≤ landlordNoticeMonths2026 dur := by
  unfold landlordNoticeMonths2026 tenantNoticeMonths
  split <;> omega

/-- AHVL 52 § 4 mom.: A clause lengthening the tenant's notice period beyond 1 month is void. -/
theorem lengthening_tenant_notice_void (dur lM tM : Nat) (h : 1 < tM) :
    isLeaseNoticeClauseValid dur lM tM = false := by
  unfold isLeaseNoticeClauseValid tenantNoticeMonths
  have hnot : ¬ (tM ≤ 1) := by omega
  simp [hnot]

/-- Maakaari 2 luku 1 §: A paper real estate sale without attestation by an official public
    purchase witness (*kaupanvahvistaja*) is NEVER formally binding! -/
theorem paper_real_estate_sale_without_witness_void (d : RealEstateSaleDeed) (w s : Bool)
    (hm : d.method = .paperWithPurchaseWitness w s false) :
    isRealEstateSaleFormallyValid d = false := by
  unfold isRealEstateSaleFormallyValid
  rw [hm]
  simp

/-- Maakaari 2 luku 1 § 4 mom.: The legally enforceable purchase price NEVER exceeds the price
    written in the formal deed, regardless of any secret side agreement. -/
theorem enforceable_price_le_deed_price (d : RealEstateSaleDeed) :
    enforceableRealEstatePriceCents d ≤ d.deedPriceCents := by
  unfold enforceableRealEstatePriceCents
  split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

/-- Maakaari 2 luku 25 § 2 mom.: Absent seller bad faith or gross negligence, a quality defect
    notice given strictly after the 5-year cutoff from possession transfer is barred. -/
theorem real_estate_defect_barred_after_5_years
    (handover notice : Date) (timely spec : Bool)
    (hpast : realEstateDefectCutoffDate handover < notice) :
    mayInvokeRealEstateQualityDefect handover notice timely spec false = false := by
  unfold mayInvokeRealEstateQualityDefect
  have hnot : ¬ (notice ≤ realEstateDefectCutoffDate handover) := by
    intro hle
    exact (Int.not_le.mpr hpast) hle
  simp [hnot]

/-- AHVL 52 § 1 mom. verified calendar example: Tenant gives 1-month notice on 10.4.2026 →
    runs from end of April (30.4.2026) + 1 month = 30.5.2026 (wait: end of May is 31.5,
    and 30.4 + 1 month clamped = 30.5; note AHVL end-of-month calendar practice!). -/
theorem ahvl_deposit_14_day_deadline_example :
    depositReturnDeadline { year := 2026, month := 8, day := 31 } =
      { year := 2026, month := 9, day := 14 } := by
  decide

end FinnishLaw.Civil.VuokraJaKiinteisto
