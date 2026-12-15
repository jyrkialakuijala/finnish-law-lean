import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Verotusmenettelylaki (1558/1995), Alkoholilaki (1102/2017), Vanhemmuuslaki (775/2022) & Elatuslaki (704/1975)
Tax Assessment Procedure Act, Alcohol Act (2026), Parentage Act & Child Maintenance Act

Sources: Finlex Open Data consolidated statutes (2026!)
1. Laki verotusmenettelystä (1558/1995, VML): `1995/1558/fin@20260990`
2. Alkoholilaki (1102/2017, AlkL): `2017/1102/fin@20260589`
3. Vanhemmuuslaki (775/2022, VanL): `2022/775/fin@20231231`
4. Laki lapsen elatuksesta (704/1975, ElatL): `1975/704/fin@20251055`

Formalizes:
- VML 64 §: Taxpayer's **3-year** claim-for-adjustment deadline (*oikaisuvaatimus*) from Jan 1
  of the year following the tax year (plus 60-day minimum window from decision notice!)
- AlkL 17 §, 37 §, 42 § (2024–2026 reforms):
  - Grocery store retail ABV limit: **≤ 8.0%** fermented / **≤ 5.5%** other (Alko monopoly above!)
  - Minimum buyer age: **18** for mild (≤ 22% ABV), **20** for strong (> 22% ABV)
  - Retail hours: **09:00–21:00**, except ≤ **2.8% ABV** exempt from time restriction!
- VanL 3 § & 24 §: Marital paternity presumption & 30-day post-birth cancellation window for
  pre-birth parentage acknowledgment
- ElatL 3 §: Statutory child maintenance ends at age **18**, with continuing reasonable
  education-cost support (*koulutusavustus*) after 18!
-/

namespace FinnishLaw.Public.VeroAlkoholiJaPerhe

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Laki verotusmenettelystä (1558/1995, 64 §) — Tax Assessment Appeal Deadline -/

/-- VML 64 § 1 mom.: Last day of the standard 3-year tax adjustment period for `taxYear`
    = Dec 31 of `taxYear + 3` (adjusted under Määräaikalaki 5 § if non-business day). -/
def taxAdjustmentDeadline (taxYear : Int) : Date :=
  adjustSection5 { year := taxYear + 3, month := 12, day := 31 }

/-- VML 64 § 1 & 3 mom.: Taxpayer's adjustment claim is timely if filed on or before
    `taxAdjustmentDeadline taxYear` OR within 60 days of receiving a tax decision! -/
def isTaxAdjustmentClaimTimely (taxYear : Int) (decisionReceiptDate filedDate : Date) : Bool :=
  decide (filedDate ≤ taxAdjustmentDeadline taxYear) ||
  decide (filedDate ≤ statutoryDeadline decisionReceiptDate (.days 60))

/-! ## Part II: Alkoholilaki (1102/2017, 2026 Consolidated) — Retail ABV, Age & Hours -/

/-- Production method relevant to AlkL 17 § (8.0% fermented vs. 5.5% distilled/other). -/
inductive AlcoholProductionMethod where
  | fermented       -- Käymisteitse valmistettu: grocery retail up to 8.0% ABV (80 tenths%)
  | distilledOrOther -- Muulla tavoin valmistettu: grocery retail up to 5.5% ABV (55 tenths%)
  deriving DecidableEq, Repr, BEq

/-- AlkL 17 § (2024–2026 reform): Whether a beverage with strength `abvTenthsPct` (e.g. 80 = 8.0%,
    55 = 5.5%, 220 = 22.0%) may be sold in ordinary licensed Finnish grocery stores (otherwise Alko). -/
def maySellInGroceryStore (method : AlcoholProductionMethod) (abvTenthsPct : Nat) : Bool :=
  match method with
  | .fermented        => abvTenthsPct ≤ 80
  | .distilledOrOther => abvTenthsPct ≤ 55

/-- AlkL 37 §: Statutory minimum buyer age in Finnish alcohol retail:
    - Mild alcoholic beverages (≤ 22.0% ABV = 220 tenths): **18 years**
    - Strong alcoholic beverages (> 22.0% ABV): **20 years**. -/
def minRetailBuyerAge (abvTenthsPct : Nat) : Nat :=
  if abvTenthsPct ≤ 220 then 18 else 20

/-- AlkL 42 §: Whether retail sale is allowed at `hourOfDay` (0..23):
    - ≤ 2.8% ABV (28 tenths): allowed 24/7 (42 § 3 mom.)
    - > 2.8% ABV: allowed strictly between 09:00 and 21:00 (`9 ≤ hour ∧ hour < 21`)! -/
def isAlcoholRetailHourAllowed (abvTenthsPct hourOfDay : Nat) : Bool :=
  abvTenthsPct ≤ 28 || (9 ≤ hourOfDay && hourOfDay < 21)

/-! ## Part III: Vanhemmuuslaki (775/2022) & Elatuslaki (704/1975) -/

/-- ElatL 3 §: Statutory child maintenance entitlement status. -/
inductive ChildMaintenanceStatus where
  | fullStatutoryMaintenance    -- Age < 18 (3 § 1 mom.)
  | educationSupportIfReasonable -- Age ≥ 18 in education (3 § 2 mom.: koulutusavustus)
  | ended                       -- Age ≥ 18 and not in education
  deriving DecidableEq, Repr, BEq

def childMaintenanceStatus (ageYears : Nat) (inEducation : Bool) : ChildMaintenanceStatus :=
  if ageYears < 18 then .fullStatutoryMaintenance
  else if inEducation then .educationSupportIfReasonable
  else .ended

/-- VanL 24 §: 30-day post-birth cancellation deadline for a pre-birth parentage acknowledgment. -/
def preBirthAcknowledgmentCancelDeadline (birthDate : Date) : Date :=
  statutoryDeadline birthDate (.days 30)

/-! ## Formal Tax Procedure, Alcohol & Family Maintenance Theorems -/

/-- AlkL 17 §: Fermented beverages between 5.6% and 8.0% ABV (e.g., 7.5% wine/cider) are
    permitted in Finnish grocery stores, whereas distilled/mixed beverages of the same strength
    are reserved for Alko! -/
theorem alcohol_8_pct_fermented_vs_distilled :
    maySellInGroceryStore .fermented 75 = true ∧
    maySellInGroceryStore .distilledOrOther 75 = false ∧
    maySellInGroceryStore .fermented 80 = true ∧
    maySellInGroceryStore .fermented 81 = false := by
  decide

/-- AlkL 37 §: Strong alcohol (> 22.0% ABV) ALWAYS requires buyer age ≥ 20, while mild alcohol
    (≤ 22.0% ABV) requires age 18. -/
theorem alcohol_age_limits_exact (abv : Nat) :
    (abv ≤ 220 → minRetailBuyerAge abv = 18) ∧
    (220 < abv → minRetailBuyerAge abv = 20) := by
  unfold minRetailBuyerAge
  constructor
  · intro h; simp [h]
  · intro h
    have hnot : ¬ (abv ≤ 220) := by omega
    simp [hnot]

/-- AlkL 42 § 3 mom.: Low-alcohol drinks ≤ 2.8% ABV may be sold at retail at any hour of the day. -/
theorem low_abv_exempt_from_curfew (abv hr : Nat) (h : abv ≤ 28) :
    isAlcoholRetailHourAllowed abv hr = true := by
  unfold isAlcoholRetailHourAllowed
  simp [h]

/-- ElatL 3 §: Every child under 18 is entitled to full statutory parental maintenance. -/
theorem minor_entitled_to_full_maintenance (age : Nat) (h : age < 18) (edu : Bool) :
    childMaintenanceStatus age edu = .fullStatutoryMaintenance := by
  unfold childMaintenanceStatus
  simp [h]

end FinnishLaw.Public.VeroAlkoholiJaPerhe
