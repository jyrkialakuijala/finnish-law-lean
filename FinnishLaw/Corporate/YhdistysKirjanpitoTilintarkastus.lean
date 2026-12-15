import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Yhdistyslaki (503/1989), Kirjanpitolaki (1336/1997) & Tilintarkastuslaki (1141/2015)
Associations Act (2026), Accounting Act (2026 EU-Adjusted Thresholds) & Auditing Act (2026)

Sources: Finlex Open Data consolidated statutes
1. Yhdistyslaki (503/1989, YhdL):
   - ELI: `http://data.finlex.fi/eli/sd/1989/503/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1989/503/fin@20260389`
2. Kirjanpitolaki (1336/1997, KPL):
   - ELI: `http://data.finlex.fi/eli/sd/1997/1336/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1997/1336/fin@20261111`
3. Tilintarkastuslaki (1141/2015, TTL):
   - ELI: `http://data.finlex.fi/eli/sd/2015/1141/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2015/1141/fin@20261113`

Formalizes:
- YhdL 7 § & 27 §: Minimum 3 founders (≥ 15 yrs) for a registered association (*ry*);
  ordinary (> 1/2) vs. **3/4 qualified majority** for bylaw amendments or dissolution!
- KPL 1 luku 4 a–4 c § (EU Directive 2023/2775 inflation-adjusted thresholds):
  - Micro (*mikroyritys*): ≤ 1 of (balance > 450k €, turnover > 900k €, staff > 10)
  - Small (*pienyritys*): ≤ 1 of (balance > 7.5M €, turnover > 15M €, staff > 50)
  - Large (*suuryritys*): ≥ 2 of (balance > 25M €, turnover > 50M €, staff > 250)
- TTL 2 luku 2 §: Statutory audit obligation (*tilintarkastusvelvollisuus*) triggered when
  ≥ 2 of (balance > 100k €, turnover > 200k €, staff > 3) are exceeded!
-/

namespace FinnishLaw.Corporate.YhdistysKirjanpitoTilintarkastus

open FinnishLaw.Core

/-! ## Part I: Yhdistyslaki (503/1989) — Registered Associations (*ry*) -/

def minAssociationFounders : Nat := 3     -- YhdL 7 §
def minFounderAgeYears : Nat := 15        -- YhdL 7 §

/-- YhdL 7 §: Valid founding charter requires dated deed + bylaws + ≥ 3 signing founders
    (all natural-person founders aged ≥ 15). -/
def isAssociationFoundingValid
    (hasDatedCharterAndBylaws : Bool)
    (founderAges : List Nat) : Bool :=
  hasDatedCharterAndBylaws &&
  founderAges.length ≥ minAssociationFounders &&
  founderAges.all (fun age => decide (age ≥ minFounderAgeYears))

/-- YhdL 27 § 1 mom. 3 kohta: Qualified 3/4 majority (*vähintään kolme neljäsosaa*) for
    amending bylaws, dissolving the association, or transferring the main part of assets:
    `4 * votesFor ≥ 3 * (votesFor + votesAgainst)`. -/
def passesAssociationThreeFourths (votesFor votesAgainst : Nat) : Bool :=
  let total := votesFor + votesAgainst
  total > 0 && 4 * votesFor ≥ 3 * total

/-! ## Part II: Kirjanpitolaki (1336/1997) & Tilintarkastuslaki (1141/2015) -/

/-- Annual financial size metrics for a single financial year (in whole Euros & headcount). -/
structure FinancialYearMetrics where
  balanceSheetTotalEuros : Nat
  turnoverEuros : Nat
  avgEmployees : Nat
  deriving DecidableEq, Repr, BEq

/-- Count how many of the three statutory thresholds `(balMax, turnMax, empMax)` are strictly
    exceeded in a single financial year. -/
def exceededCount (m : FinancialYearMetrics) (balMax turnMax empMax : Nat) : Nat :=
  (if m.balanceSheetTotalEuros > balMax then 1 else 0) +
  (if m.turnoverEuros > turnMax then 1 else 0) +
  (if m.avgEmployees > empMax then 1 else 0)

/-- Enterprise size classification under Kirjanpitolaki 1 luku 4 a–4 c § (2026 thresholds). -/
inductive EnterpriseSizeClass where
  | micro   -- 4 b §: ≤ 1 of (450k €, 900k €, 10) exceeded in BOTH years
  | small   -- 4 a §: ≤ 1 of (7.5M €, 15M €, 50) exceeded in BOTH years
  | medium  -- 4 c § 2 mom.: not micro/small, and ≤ 1 of (25M €, 50M €, 250) exceeded
  | large   -- 4 c § 1 mom.: ≥ 2 of (25M €, 50M €, 250) exceeded in BOTH years
  deriving DecidableEq, Repr, BEq

def meetsMaxOneExceededBothYears (cur prev : FinancialYearMetrics) (b t e : Nat) : Bool :=
  exceededCount cur b t e ≤ 1 && exceededCount prev b t e ≤ 1

/-- Classify an enterprise over two consecutive financial years (`cur`, `prev`) under KPL 1:4 a–c §. -/
def classifyEnterpriseSize (cur prev : FinancialYearMetrics) : EnterpriseSizeClass :=
  if meetsMaxOneExceededBothYears cur prev 450000 900000 10 then
    .micro
  else if meetsMaxOneExceededBothYears cur prev 7500000 15000000 50 then
    .small
  else if exceededCount cur 25000000 50000000 250 ≥ 2 &&
          exceededCount prev 25000000 50000000 250 ≥ 2 then
    .large
  else
    .medium

/-- Tilintarkastuslaki 2 luku 2 § 2 mom.: Whether a company is EXEMPT from appointing a
    statutory auditor (*tilintarkastaja*) based on two consecutive financial years
    (exempt iff at most 1 of `balance > 100k €`, `turnover > 200k €`, `employees > 3` is
    exceeded in BOTH years; assumes non-public-interest, non-holding company). -/
def isExemptFromStatutoryAudit (cur prev : FinancialYearMetrics) : Bool :=
  meetsMaxOneExceededBothYears cur prev 100000 200000 3

/-! ## Formal Association, Accounting & Auditing Theorems -/

/-- YhdL 27 §: An association's 3/4 supermajority strictly implies an ordinary > 1/2 majority
    and even exceeds OYL's 2/3 supermajority! -/
theorem association_three_fourths_implies_two_thirds_and_simple (f a : Nat)
    (h : passesAssociationThreeFourths f a = true) :
    3 * f ≥ 2 * (f + a) ∧ f > a := by
  unfold passesAssociationThreeFourths at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- KPL 1:4 b § & TTL 2:2 §: Every company small enough to be exempt from statutory audit
    (≤ 1 of 100k / 200k / 3 exceeded in both years) is AUTOMATICALLY a KPL micro-enterprise! -/
theorem audit_exempt_implies_micro_enterprise (cur prev : FinancialYearMetrics)
    (hex : isExemptFromStatutoryAudit cur prev = true) :
    classifyEnterpriseSize cur prev = .micro := by
  unfold isExemptFromStatutoryAudit meetsMaxOneExceededBothYears exceededCount at hex
  unfold classifyEnterpriseSize meetsMaxOneExceededBothYears exceededCount
  simp only [Bool.and_eq_true, decide_eq_true_eq] at hex
  have hcur :
      (if cur.balanceSheetTotalEuros > 450000 then 1 else 0) +
      (if cur.turnoverEuros > 900000 then 1 else 0) +
      (if cur.avgEmployees > 10 then 1 else 0) ≤ 1 := by
    have hc := hex.1
    split at hc <;> split at hc <;> split at hc <;>
    (try split) <;> (try split) <;> (try split) <;> omega
  have hprev :
      (if prev.balanceSheetTotalEuros > 450000 then 1 else 0) +
      (if prev.turnoverEuros > 900000 then 1 else 0) +
      (if prev.avgEmployees > 10 then 1 else 0) ≤ 1 := by
    have hp := hex.2
    split at hp <;> split at hp <;> split at hp <;>
    (try split) <;> (try split) <;> (try split) <;> omega
  simp [hcur, hprev]

/-- YhdL 7 §: Two founders are NEVER enough to establish a registered association in Finland. -/
theorem two_founders_cannot_form_association (c : Bool) (a b : Nat) :
    isAssociationFoundingValid c [a, b] = false := by
  unfold isAssociationFoundingValid minAssociationFounders
  simp

end FinnishLaw.Corporate.YhdistysKirjanpitoTilintarkastus
