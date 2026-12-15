import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Ulosottokaari (705/2007) & Julkisuuslaki (621/1999)
Enforcement Code (2026) & Act on the Openness of Government Activities

Sources: Finlex Open Data consolidated statutes
1. Ulosottokaari (705/2007, UK):
   - ELI: `http://data.finlex.fi/eli/sd/2007/705/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2007/705/fin@20261062`
2. Laki viranomaisten toiminnan julkisuudesta (621/1999, JulkL):
   - ELI: `http://data.finlex.fi/eli/sd/1999/621/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1999/621/fin@20251079`

Formalizes:
- UK 2 luku 24 §: **15-year** enforceability time limit (*ulosottoperusteen määräaika*) for
  natural-person payment obligations, extended to **20 years** if creditor is a natural person
  (not assigned from an entity before judgment!) or debt is crime compensation with imprisonment!
- UK 4 luku 49 §: **Statutory wage garnishment (*palkan ulosmittaus*) & protected portion
  (*suojaosuus*)**:
  - `net ≤ protected` → 0 garnished
  - `protected < net ≤ 2 * protected` → 2/3 of excess over protected (*tulorajaulosmittaus*)
  - `2 * protected < net ≤ 4 * protected` → 1/3 of total net wage
  - `4 * protected < net` → capped at 50% (`net / 2`)
  Proves both **Protected Portion Preservation** AND the **50% Maximum Garnishment Cap**!
- JulkL 14 § 4 mom.: 2-week (ordinary) / 1-month (complex) response deadline for public records
- JulkL 31 §: Secrecy expiration periods — **25 years** default, **50 years** from death for
  personal privacy, or **100 years** if death date is unknown!
-/

namespace FinnishLaw.Procedural.UlosottoJaJulkisuus

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Ulosottokaari (705/2007) — Enforceability Limit & Wage Garnishment -/

/-- Statutory enforceability period in years for a natural-person debtor (UK 2 luku 24 §):
    - 20 years if crime compensation (imprisonment/supervision/community service) OR
      natural-person creditor (unless claim was transferred from a legal entity before judgment!)
    - 15 years otherwise. -/
def enforceabilityLimitYears
    (creditorIsNaturalPerson : Bool)
    (assignedFromEntityBeforeJudgment : Bool := false)
    (isCrimeCompensationWithPrisonOrEquivalent : Bool := false) : Nat :=
  if isCrimeCompensationWithPrisonOrEquivalent then
    20
  else if creditorIsNaturalPerson && !assignedFromEntityBeforeJudgment then
    20
  else
    15

/-- Exact statutory maximum garnishable amount in Euro cents from periodic net salary `netCents`
    given debtor's statutory protected portion `protectedCents` (*suojaosuus*, UK 4 luku 49 §):
    - `net ≤ protected` → `0`
    - `protected < net ≤ 2 * protected` → `(2 * (net - protected)) / 3` (leaves `protected + 1/3 excess`)
    - `2 * protected < net ≤ 4 * protected` → `net / 3` (leaves `2/3 * net`)
    - `4 * protected < net` → `min (net / 2) ((4 * protected) / 3 + (4 * (net - 4 * protected)) / 5)`
      (strictly bounded by `net / 2` per UK 4 luku 49 § 1 mom. 3 kohta!). -/
def maxGarnishableWageCents (netCents protectedCents : Nat) : Nat :=
  if netCents ≤ protectedCents then
    0
  else if netCents ≤ 2 * protectedCents then
    (2 * (netCents - protectedCents)) / 3
  else if netCents ≤ 4 * protectedCents then
    netCents / 3
  else
    min (netCents / 2) ((4 * protectedCents) / 3 + (4 * (netCents - 4 * protectedCents)) / 5)

/-! ## Part II: Julkisuuslaki (621/1999) — Openness of Government Activities -/

/-- Statutory response deadline for an official document request (JulkL 14 § 4 mom. + Määräaikalaki):
    2 weeks ordinary, or 1 month if the matter requires special measures or large volume. -/
def documentRequestDeadline (requestReceivedDate : Date) (isComplexOrVoluminous : Bool) : Date :=
  if isComplexOrVoluminous then
    statutoryDeadline requestReceivedDate (.months 1)
  else
    statutoryDeadline requestReceivedDate (.weeks 2)

/-- Category of secret official document under JulkL 31 §. -/
inductive SecrecyCategory where
  | generalOfficial            -- 31 § 2 mom.: 25 years from document date
  | personalPrivacyKnownDeath  -- 31 § 2 mom.: 50 years from person's death
  | personalPrivacyUnknownDeath -- 31 § 2 mom.: 100 years from document date
  deriving DecidableEq, Repr, BEq

/-- Statutory secrecy duration in years under JulkL 31 § 2 mom. -/
def secrecyDurationYears : SecrecyCategory → Nat
  | .generalOfficial             => 25
  | .personalPrivacyKnownDeath   => 50
  | .personalPrivacyUnknownDeath => 100

/-- Whether a secret official document has become public on `currentYear` (JulkL 31 §). -/
def isSecrecyExpired (cat : SecrecyCategory) (referenceYear currentYear : Int) : Bool :=
  decide (referenceYear + Int.ofNat (secrecyDurationYears cat) ≤ currentYear)

/-! ## Formal Enforcement & Freedom-of-Information Theorems -/

/-- **UK 4 luku 49 § Protected Portion Preservation Theorem**:
    Whenever net salary is at least the protected portion (`protected ≤ net`), wage garnishment
    NEVER invades the debtor's protected portion (`protected ≤ net - garnished`)! -/
theorem garnishment_preserves_protected_portion (net prot : Nat) (h : prot ≤ net) :
    prot ≤ net - maxGarnishableWageCents net prot := by
  unfold maxGarnishableWageCents
  by_cases h1 : net ≤ prot
  · simp [h1]; omega
  · by_cases h2 : net ≤ 2 * prot
    · simp only [h1, h2, ↓reduceIte]; omega
    · by_cases h3 : net ≤ 4 * prot
      · simp only [h1, h2, h3, ↓reduceIte]; omega
      · simp only [h1, h2, h3, ↓reduceIte]; omega

/-- **UK 4 luku 49 § 50% Absolute Garnishment Ceiling Theorem**:
    Under EVERY salary bracket, regular wage garnishment NEVER exceeds half (`net / 2`) of
    the debtor's net salary! -/
theorem garnishment_never_exceeds_half_net_income (net prot : Nat) :
    maxGarnishableWageCents net prot ≤ net / 2 := by
  unfold maxGarnishableWageCents
  by_cases h1 : net ≤ prot
  · simp [h1]
  · by_cases h2 : net ≤ 2 * prot
    · simp only [h1, h2, ↓reduceIte]; omega
    · by_cases h3 : net ≤ 4 * prot
      · simp only [h1, h2, h3, ↓reduceIte]; omega
      · simp only [h1, h2, h3, ↓reduceIte]
        exact Nat.min_le_left _ _

/-- **UK 2 luku 24 § 2 mom. Anti-Assignment Rule**: Assigning a corporate claim to a natural
    person prior to judgment does NOT extend the enforceability limit to 20 years (remains 15). -/
theorem pre_judgment_assignment_stays_15_years :
    enforceabilityLimitYears true true false = 15 := by
  rfl

/-- **JulkL 31 § Secrecy Ordering**: General secrecy (25 yrs) < personal privacy after known
    death (50 yrs) < personal privacy with unknown death (100 yrs). -/
theorem secrecy_durations_strictly_ordered :
    secrecyDurationYears .generalOfficial < secrecyDurationYears .personalPrivacyKnownDeath ∧
    secrecyDurationYears .personalPrivacyKnownDeath < secrecyDurationYears .personalPrivacyUnknownDeath := by
  decide

end FinnishLaw.Procedural.UlosottoJaJulkisuus
