import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Tuotevastuulaki (694/1990, 2026 Reform) & Tavaramerkkilaki (544/2019)
Product Liability Act (2026 EU Directive 2024/2853 Transposition) & Trademarks Act

Sources: Finlex Open Data consolidated statutes
1. Tuotevastuulaki (694/1990, TuoteVL):
   - ELI: `http://data.finlex.fi/eli/sd/1990/694/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1990/694/fin@20261107`
   - Reflects the 2026 reform: personal data destruction/corruption is explicitly compensable (8 §),
     3-year knowledge limitation + 10-year market-placement cutoff + **25-year latent personal
     injury cutoff** (9 §), and mandatory voidness of pre-damage liability waivers (10 §)!
2. Tavaramerkkilaki (544/2019, TMerkkiL):
   - ELI: `http://data.finlex.fi/eli/sd/2019/544/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2019/544/fin@`
   - 30 §: **10-year** renewable registration period (6-month post-expiry grace renewal)
   - 46 §: **5-year** continuous non-use revocation rule!
-/

namespace FinnishLaw.Civil.TuotevastuuJaTavaramerkki

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Tuotevastuulaki (694/1990, 2026 Consolidated) — Product Liability -/

/-- Category of harm covered under TuoteVL 8 § (2026 consolidated). -/
inductive ProductHarmKind where
  | personalInjury
  | consumerPropertyDamage
  | personalDataDestructionOrCorruption -- 8 § 2 mom. (2026 reform!)
  | commercialBusinessPropertyDamage    -- Outside consumer/personal scope
  deriving DecidableEq, Repr, BEq

def isCompensableUnderProductLiability : ProductHarmKind → Bool
  | .commercialBusinessPropertyDamage => false
  | _                                 => true

/-- TuoteVL 9 § (2026): Timeliness of a product liability lawsuit:
    - Always within **3 years** from knowledge of harm, defect, and liable party (9 § 1 mom.)
    - AND within **10 years** from market placement (or **25 years** for latent personal injury,
      9 § 2–3 mom.)! -/
def isProductLiabilityClaimTimely
    (marketPlacementDate : Date)
    (knowledgeDate : Date)
    (lawsuitFiledDate : Date)
    (isLatentPersonalInjury : Bool := false) : Bool :=
  let longStopYears := if isLatentPersonalInjury then 25 else 10
  decide (lawsuitFiledDate ≤ statutoryDeadline knowledgeDate (.years 3)) &&
  decide (lawsuitFiledDate ≤ statutoryDeadline marketPlacementDate (.years longStopYears))

/-- TuoteVL 10 §: Pre-damage contractual limitation/waiver of product liability is ALWAYS void. -/
def isProductLiabilityWaiverValid (madeBeforeHarmAppeared : Bool) : Bool :=
  !madeBeforeHarmAppeared

/-! ## Part II: Tavaramerkkilaki (544/2019) — Trademarks -/

def trademarkTermYears : Nat := 10        -- TMerkkiL 30 §
def trademarkNonUseYears : Nat := 5       -- TMerkkiL 46 §

/-- TMerkkiL 30 §: Initial trademark expiry date = 10 years from filing date (*hakemispäivä*),
    with a 6-month grace period (*lisäaika*) for late renewal against surcharge. -/
def trademarkExpiryDate (filingDate : Date) : Date :=
  rawForwardDeadline filingDate (.years trademarkTermYears)

def trademarkGraceRenewalDeadline (filingDate : Date) : Date :=
  rawForwardDeadline (trademarkExpiryDate filingDate) (.months 6)

/-- TMerkkiL 46 §: Whether a registered trademark is vulnerable to revocation for non-use
    (≥ 5 continuous years without genuine use AND no proper reasons for non-use). -/
def isVulnerableToNonUseRevocation
    (continuousNonUseYears : Nat)
    (hasProperReasonsForNonUse : Bool := false) : Bool :=
  continuousNonUseYears ≥ trademarkNonUseYears && !hasProperReasonsForNonUse

/-! ## Formal Product Liability & Trademark Theorems -/

/-- TuoteVL 8 § 2 mom. (2026 reform): Destruction/corruption of exclusively personal data caused
    by a defective product is explicitly compensable under Finnish product liability law. -/
theorem personal_data_loss_compensable_2026 :
    isCompensableUnderProductLiability .personalDataDestructionOrCorruption = true := by
  rfl

/-- TuoteVL 10 §: Pre-damage contractual exclusion of product liability is ALWAYS void. -/
theorem pre_damage_product_liability_waiver_void :
    isProductLiabilityWaiverValid true = false := by
  rfl

/-- TMerkkiL 46 §: A trademark with < 5 years of non-use is NEVER vulnerable to non-use revocation. -/
theorem trademark_protected_under_5_years_nonuse (yrs : Nat) (h : yrs < 5) (prop : Bool) :
    isVulnerableToNonUseRevocation yrs prop = false := by
  unfold isVulnerableToNonUseRevocation trademarkNonUseYears
  have hnot : ¬ (yrs ≥ 5) := by omega
  simp [hnot]

/-- TuoteVL 9 § verified latent personal injury example:
    Product placed on market 1.1.2010; latent injury discovered 1.6.2025; suit filed 1.6.2026:
    - Ordinary 10-year cap expired in 2020 → barred for ordinary harm!
    - Latent personal injury 25-year cap runs to 2035 → TIMELY! -/
theorem latent_injury_25_year_rule_example :
    let mkt : Date := { year := 2010, month := 1, day := 1 }
    let know : Date := { year := 2025, month := 6, day := 1 }
    let filed : Date := { year := 2026, month := 6, day := 1 }
    isProductLiabilityClaimTimely mkt know filed false = false ∧
    isProductLiabilityClaimTimely mkt know filed true = true := by
  decide

end FinnishLaw.Civil.TuotevastuuJaTavaramerkki
