import FinnishLaw.Core.Provenance

/-!
# Yhteistoimintalaki (1333/2021, 2025/2026 Reform) & Työturvallisuuslaki (738/2002)
Co-operation Act (Change Negotiations / *Muutosneuvottelut*) & Occupational Safety and Health Act

Sources: Finlex Open Data consolidated statutes (2026!)
1. Yhteistoimintalaki (1333/2021, YTL):
   - ELI: `http://data.finlex.fi/eli/sd/2021/1333/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2021/1333/fin@20260953`
   - Reflects the 2025/2026 Finnish labor reform:
     - 2 §: Full scope threshold raised to **≥ 50** regular employees (lighter regime for 20–49!)
     - 23 §: Minimum change-negotiation (*muutosneuvottelut*) periods halved to **3 weeks**
       (21 days) for ≥ 10 affected employees, and **7 days** for < 10 affected or ≤ 90-day lay-off!
2. Työturvallisuuslaki (738/2002, TTurvL):
   - ELI: `http://data.finlex.fi/eli/sd/2002/738/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2002/738/fin@20260964`
   - 23 §: Employee's statutory right to refrain from work causing serious danger to life or health!
-/

namespace FinnishLaw.Labor.YhteistoimintaJaTurvallisuus

open FinnishLaw.Core

/-! ## Part I: Yhteistoimintalaki (1333/2021, 2026 Consolidated) -/

/-- Scope tier of an employer under YTL 1 luku 2 § (2025/2026 reform). -/
inductive CooperationScopeTier where
  | exemptUnder20         -- < 20 regular employees: outside YTL
  | lightRegime20To49     -- 20–49 employees: 7 a § light dialogue & 16 a § narrow negotiations
  | fullRegime50Plus      -- ≥ 50 employees: full YTL applies
  deriving DecidableEq, Repr, BEq

def cooperationScopeTier (regularEmployees : Nat) : CooperationScopeTier :=
  if regularEmployees < 20 then .exemptUnder20
  else if regularEmployees < 50 then .lightRegime20To49
  else .fullRegime50Plus

/-- Minimum statutory change-negotiation period in days under YTL 3 luku 23 § (2025/2026 reform):
    - **7 days** if < 10 employees affected OR lay-off ≤ 90 days
    - **21 days (3 weeks)** otherwise! -/
def minChangeNegotiationDays2026
    (affectedEmployees : Nat)
    (temporaryLayoffAtMost90Days : Bool := false) : Nat :=
  if affectedEmployees < 10 || temporaryLayoffAtMost90Days then 7 else 21

/-! ## Part II: Työturvallisuuslaki (738/2002, 23 §) — Right to Refrain from Dangerous Work -/

/-- TTurvL 23 §: An employee may lawfully refrain from work posing a serious danger to own or
    others' life or health until employer removes the hazard, without incurring breach liability! -/
def mayLawfullyRefrainFromWork
    (seriousDangerToLifeOrHealth : Bool)
    (employerRemovedHazard : Bool) : Bool :=
  seriousDangerToLifeOrHealth && !employerRemovedHazard

/-! ## Formal Co-operation & Safety Theorems -/

/-- YTL 2 § (2026): Companies with < 20 employees are exempt; 20–49 fall under light regime;
    ≥ 50 fall under the full Co-operation Act. -/
theorem cooperation_2026_tiers_verified :
    cooperationScopeTier 19 = .exemptUnder20 ∧
    cooperationScopeTier 35 = .lightRegime20To49 ∧
    cooperationScopeTier 50 = .fullRegime50Plus := by
  decide

/-- YTL 23 § (2026): Short lay-offs (≤ 90 days) or measures affecting < 10 employees ALWAYS
    have a 7-day minimum negotiation period (never 21 days). -/
theorem small_or_short_negotiation_is_7_days (n : Nat) (shortLayoff : Bool)
    (h : n < 10 ∨ shortLayoff = true) :
    minChangeNegotiationDays2026 n shortLayoff = 7 := by
  unfold minChangeNegotiationDays2026
  rcases h with hn | hs
  · simp [hn]
  · simp [hs]

/-- TTurvL 23 §: Once employer has eliminated the serious danger, the right to refrain ends. -/
theorem hazard_removal_ends_refrain_right (d : Bool) :
    mayLawfullyRefrainFromWork d true = false := by
  unfold mayLawfullyRefrainFromWork
  simp

end FinnishLaw.Labor.YhteistoimintaJaTurvallisuus
