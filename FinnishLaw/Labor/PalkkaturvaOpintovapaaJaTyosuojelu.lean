import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Pay Security, Municipal Officeholders, Study Leave, Occupational Health & OSH Enforcement (5 Statutes)

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Palkkaturvalaki (866/1998): `1998/866/fin@20260945` (5 § 3-month claim window; 9 § **19,000 €** cap per employee!)
2. Laki kunnan ja hyvinvointialueen viranhaltijasta (304/2003): `2003/304/fin@20260074` (8 § max 6-mo probation, or ≤ 50% of < 1-yr fixed term)
3. Opintovapaalaki (273/1979): `1979/273/fin@20260944` (4 § ≥ 1 yr tenure → up to **2 years** study leave per 5 yrs!)
4. Työterveyshuoltolaki (1383/2001): `2001/1383/fin@20250944` (4 § mandatory employer-funded preventive occupational health from **1** employee!)
5. Työsuojeluvalvontalaki (44/2006): `2006/44/fin@20261116` (29 § ≥ 10 staff → OSH rep + 2 deputies; 38 § ≥ 20 staff → OSH committee!)
-/

namespace FinnishLaw.Labor.PalkkaturvaOpintovapaaJaTyosuojelu

open FinnishLaw.Core

/-! ## 1. Palkkaturvalaki (866/1998, 5 & 9 §) -/

/-- Palkkaturvalaki 5 & 9 §: State Pay Security payout in Euro cents (0 if applied > 3 months
    after due date; otherwise capped at **19,000 €** per employee per employer). -/
def paySecurityPayoutCents (unpaidWageClaimCents : NatCents) (monthsSinceDue : Nat) : NatCents :=
  if monthsSinceDue > 3 then 0
  else min unpaidWageClaimCents (euros 19000)

/-! ## 2. Municipal Officeholders (304/2003, 8 §) & Study Leave (273/1979, 4 §) -/

/-- Viranhaltijalaki 8 §: Maximum probation in days for a municipal/county officeholder
    (max 180 days, and at most half of a fixed term shorter than 1 year). -/
def maxOfficeholderProbationDays (isFixedTermUnderYear : Bool) (termDays : Nat) : Nat :=
  if isFixedTermUnderYear then min 180 (termDays / 2) else 180

/-- Opintovapaalaki 4 §: Maximum cumulative study leave in days within a 5-year window
    (≥ 12 mo tenure → 730 days / 2 years; ≥ 3 mo tenure → 5 days; < 3 mo → 0). -/
def maxStudyLeaveDaysIn5Years (tenureMonths : Nat) : Nat :=
  if tenureMonths ≥ 12 then 730
  else if tenureMonths ≥ 3 then 5
  else 0

/-! ## 3. Occupational Health (1383/2001, 4 §) & OSH Enforcement (44/2006, 29 & 38 §) -/

/-- Työterveyshuoltolaki 4 § & Työsuojeluvalvontalaki 29 & 38 §: Mandatory workplace health/safety
    governance thresholds by regular headcount:
    - ≥ 1 employee: mandatory preventive occupational health care
    - ≥ 10 employees: mandatory elected OSH representative + 2 deputies
    - ≥ 20 employees: mandatory OSH committee (*työsuojelutoimikunta*). -/
def requiresOccupationalHealthCare (regularEmployees : Nat) : Bool := regularEmployees ≥ 1
def requiresOSHRepresentative (regularEmployees : Nat) : Bool := regularEmployees ≥ 10
def requiresOSHCommittee (regularEmployees : Nat) : Bool := regularEmployees ≥ 20

/-! ## Formal Pay Security, Study Leave & Workplace OSH Theorems -/

/-- Palkkaturvalaki 5 & 9 §: Pay Security payout NEVER exceeds 19,000 €, and is 0 if applied > 3 months late. -/
theorem pay_security_capped_at_19k_and_3mo_deadline (claim m : Nat) :
    paySecurityPayoutCents claim m ≤ euros 19000 ∧
    (m > 3 → paySecurityPayoutCents claim m = 0) := by
  unfold paySecurityPayoutCents
  dsimp only [NatCents]
  constructor
  · split
    · exact Nat.zero_le _
    · exact Nat.min_le_right claim (euros 19000)
  · intro h
    simp [h]

/-- OSH governance hierarchy (1383/2001 & 44/2006): Requiring an OSH committee (≥ 20) implies
    requiring an OSH representative (≥ 10), which implies requiring occupational health care (≥ 1)! -/
theorem osh_governance_hierarchy (n : Nat) :
    (requiresOSHCommittee n = true → requiresOSHRepresentative n = true) ∧
    (requiresOSHRepresentative n = true → requiresOccupationalHealthCare n = true) := by
  unfold requiresOSHCommittee requiresOSHRepresentative requiresOccupationalHealthCare
  constructor <;> (intro h; simp only [decide_eq_true_eq] at h ⊢; omega)

/-- Opintovapaalaki 4 § & Viranhaltijalaki 8 §: 12-mo tenure unlocks 2-yr study leave;
    4-month (120d) fixed-term municipal probation is capped at 60 days. -/
theorem study_leave_and_probation_verified :
    maxStudyLeaveDaysIn5Years 12 = 730 ∧
    maxOfficeholderProbationDays true 120 = 60 := by
  decide

end FinnishLaw.Labor.PalkkaturvaOpintovapaaJaTyosuojelu
