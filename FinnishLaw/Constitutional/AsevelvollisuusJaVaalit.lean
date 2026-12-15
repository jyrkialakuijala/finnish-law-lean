import FinnishLaw.Core.Provenance

/-!
# Asevelvollisuuslaki (1438/2007, 2026 Reform) & Vaalilaki (714/1998)
Conscription Act (2026 65-Year Reserve Reform) & Election Act (D'Hondt Proportional Method)

Sources: Finlex Open Data consolidated statutes (2026!)
1. Asevelvollisuuslaki (1438/2007, AsevelvL):
   - ELI: `http://data.finlex.fi/eli/sd/2007/1438/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2007/1438/fin@20260464`
   - Reflects the 2026 reserve age reform raising upper conscription/reserve age from 60 to **65**!
2. Vaalilaki (714/1998, VaaliL):
   - ELI: `http://data.finlex.fi/eli/sd/1998/714/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1998/714/fin@20260226`
   - Formalizes Finland's exact **D'Hondt proportional seat allocation** (*vertausluvut*, 89 §):
     within each party/electoral alliance, candidates ordered by personal votes receive
     comparative indices `TotalPartyVotes / 1`, `TotalPartyVotes / 2`, `TotalPartyVotes / 3`, ...
     and the top `S` comparative indices win the constituency's `S` seats!
-/

namespace FinnishLaw.Constitutional.AsevelvollisuusJaVaalit

open FinnishLaw.Core

/-! ## Part I: Asevelvollisuuslaki (1438/2007, 2026 Reform) — Conscription & Reserve Age -/

def conscriptionStartAge : Nat := 18          -- AsevelvL 2 §
def conscriptionEndAge2026 : Nat := 65        -- AsevelvL 2 § (2026 reform, raised from 60!)
def peacetimeConscriptMaxAge : Nat := 30      -- AsevelvL 37 § 2 mom.

/-- Whether a male Finnish citizen turning `ageTurningThisYear` is subject to general
    conscription / reserve duty under AsevelvL 2 § (2026 consolidated). -/
def isLiableForMilitaryService2026 (isMaleFinnishCitizen : Bool) (ageTurningThisYear : Nat) : Bool :=
  isMaleFinnishCitizen &&
  conscriptionStartAge ≤ ageTurningThisYear &&
  ageTurningThisYear ≤ conscriptionEndAge2026

/-- Conscript duty track under AsevelvL 37 § 1 mom. -/
inductive ConscriptDutyTrack where
  | rankAndFile         -- 1 kohta: 165 days
  | specializedCrew     -- 2 kohta: 255 days
  | officerOrNCOOrTech  -- 3 kohta: 347 days
  deriving DecidableEq, Repr, BEq

def serviceDurationDays : ConscriptDutyTrack → Nat
  | .rankAndFile        => 165
  | .specializedCrew    => 255
  | .officerOrNCOOrTech => 347

/-! ## Part II: Vaalilaki (714/1998, 89 §) — Exact Finnish D'Hondt Proportional Allocation -/

/-- A party / electoral alliance vote record `(partyId, totalPartyVotes)` for D'Hondt seat allocation. -/
structure PartyVotes where
  partyId : Nat
  totalVotes : Nat
  deriving DecidableEq, Repr, BEq

/-- Exact rational D'Hondt comparative index (*vertausluku*, VaaliL 89 §) for the `rank`-th
    candidate (`rank ≥ 1`) of a party with `totalVotes`: `totalVotes / rank`.
    Compared by exact cross-multiplication `v₁ * r₂ > v₂ * r₁` (zero rounding error!). -/
structure DHondtQuotient where
  partyId : Nat
  partyVotes : Nat
  divisor : Nat -- 1, 2, 3, ...
  deriving DecidableEq, Repr, BEq

def DHondtQuotient.ge (a b : DHondtQuotient) : Bool :=
  a.partyVotes * b.divisor ≥ b.partyVotes * a.divisor

/-- Generate the first `numSeats` D'Hondt quotients (`V/1, V/2, ..., V/numSeats`) for one party. -/
def partyQuotients (p : PartyVotes) (numSeats : Nat) : List DHondtQuotient :=
  (List.range numSeats).map (fun i => { partyId := p.partyId, partyVotes := p.totalVotes, divisor := i + 1 })

/-- Pure structural descending insertion sort for D'Hondt quotients (fully kernel-reducible). -/
def insertQuotient (q : DHondtQuotient) : List DHondtQuotient → List DHondtQuotient
  | [] => [q]
  | x :: xs => if q.ge x then q :: x :: xs else x :: insertQuotient q xs

def sortQuotients : List DHondtQuotient → List DHondtQuotient
  | [] => []
  | q :: qs => insertQuotient q (sortQuotients qs)

private theorem length_insertQuotient (q : DHondtQuotient) (l : List DHondtQuotient) :
    (insertQuotient q l).length = l.length + 1 := by
  induction l with
  | nil => rfl
  | cons x xs ih =>
    unfold insertQuotient
    split <;> simp [ih]

private theorem length_sortQuotients (l : List DHondtQuotient) :
    (sortQuotients l).length = l.length := by
  induction l with
  | nil => rfl
  | cons q qs ih =>
    simp [sortQuotients, length_insertQuotient, ih]

/-- Allocate `numSeats` seats across `parties` using Finland's exact Vaalilaki 89 § D'Hondt
    method, returning the list of winning `DHondtQuotient` entries (of exact length `numSeats`
    whenever `parties` is non-empty!). -/
def allocateDHondtSeats (parties : List PartyVotes) (numSeats : Nat) : List DHondtQuotient :=
  let allQ := parties.flatMap (fun p => partyQuotients p numSeats)
  (sortQuotients allQ).take numSeats

/-- Count how many seats `partyId` won in an allocated seat list. -/
def seatsWonBy (allocated : List DHondtQuotient) (partyId : Nat) : Nat :=
  (allocated.filter (fun q => q.partyId == partyId)).length

/-! ## Formal Conscription & Election Theorems -/

/-- AsevelvL 37 §: Service durations strictly increase across the three statutory tracks:
    165 < 255 < 347 days. -/
theorem service_durations_ordered :
    serviceDurationDays .rankAndFile < serviceDurationDays .specializedCrew ∧
    serviceDurationDays .specializedCrew < serviceDurationDays .officerOrNCOOrTech := by
  decide

/-- AsevelvL 2 § (2026 reform): Under the 2026 law, a 62-year-old Finnish male citizen remains
    in the reserve (≤ 65), whereas a 66-year-old is discharged from conscription liability. -/
theorem reserve_age_65_reform_2026 :
    isLiableForMilitaryService2026 true 62 = true ∧
    isLiableForMilitaryService2026 true 65 = true ∧
    isLiableForMilitaryService2026 true 66 = false := by
  decide

/-- **Vaalilaki 89 § Exact Seat Conservation Theorem**:
    Whenever at least one party runs (`parties ≠ []`), Finland's D'Hondt algorithm ALWAYS
    allocates EXACTLY `numSeats` seats! -/
theorem dhondt_allocates_exact_seat_count (parties : List PartyVotes) (numSeats : Nat)
    (hne : parties ≠ []) :
    (allocateDHondtSeats parties numSeats).length = numSeats := by
  unfold allocateDHondtSeats
  rw [List.length_take]
  have hlen : numSeats ≤ (sortQuotients (parties.flatMap (fun p => partyQuotients p numSeats))).length := by
    rw [length_sortQuotients]
    cases parties with
    | nil => exact absurd rfl hne
    | cons p ps =>
      simp only [List.flatMap_cons, List.length_append, partyQuotients, List.length_map, List.length_range]
      omega
  exact Nat.min_eq_left hlen

/-- Verified Finnish constituency D'Hondt election example (VaaliL 89 §):
    3 parties with 100,000, 80,000, and 30,000 votes competing for 8 seats:
    Quotients:
    - Party 1: 100k, 50k, 33.3k, 25k  → 4 seats
    - Party 2: 80k, 40k, 26.6k        → 3 seats
    - Party 3: 30k                    → 1 seat
    Total = 4 + 3 + 1 = 8 seats! -/
theorem dhondt_8_seat_constituency_verified :
    let parties : List PartyVotes :=
      [{ partyId := 1, totalVotes := 100000 },
       { partyId := 2, totalVotes := 80000 },
       { partyId := 3, totalVotes := 30000 }]
    let seats := allocateDHondtSeats parties 8
    seats.length = 8 ∧
    seatsWonBy seats 1 = 4 ∧
    seatsWonBy seats 2 = 3 ∧
    seatsWonBy seats 3 = 1 := by
  decide

end FinnishLaw.Constitutional.AsevelvollisuusJaVaalit
