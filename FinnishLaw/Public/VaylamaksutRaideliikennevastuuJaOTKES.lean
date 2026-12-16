import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Fairway Dues, Rail Strict Liability, Safety Investigation (OTKES), Fuel Fee & Vehicle Inspection (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2016–2026)
1. Väylämaksulaki (1122/2005): `2005/1122/fin@20260643` (6, 8, 10 §: per-call cap **94,408 €** cargo / **28,414 €** passenger / **38,990 €** cruise; annual exemption after **10** cargo calls or **30** passenger/high-speed calls)
2. Turvallisuustutkintalaki (525/2011, OTKES): `2011/525/fin@20250141` (1 § safety investigation is strictly non-punitive and never allocates legal liability)
3. Laki Väylävirastosta (862/2009): `2009/862/fin@20250655`
4. Merimiespalvelulaki (447/2007): `2007/447/fin@20250481`
5. Laki huviveneiden turvallisuudesta ja päästövaatimuksista (1712/2015): `2015/1712/fin@20240497`
6. Laki tie- ja maastoliikenneonnettomuuksien tutkinnasta (1512/2016): `2016/1512/fin@20250659`
7. Laki polttoainemaksusta (1280/2003): `2003/1280/fin@20220445` (10 § surcharge for untaxed fuel: +30% non-notification, +50% repeat, up to 2× aggravated)
8. Raideliikennevastuulaki (113/1999): `1999/113/fin@20160465` (3–4 § strict liability for rail operators and track managers unless external force majeure)
9. Rautatiekuljetuslaki (1119/2000): `2000/1119/fin@20230552`
10. Laki ajoneuvojen katsastustoiminnasta (957/2013): `2013/957/fin@20250173`
-/

namespace FinnishLaw.Public.VaylamaksutRaideliikennevastuuJaOTKES

open FinnishLaw.Core

/-- Väylämaksulaki (1122/2005) 8 § & 10 §: Maximum fairway due per port call (in euros)
    and annual paid-call cap beyond which the vessel is exempt for the calendar year. -/
inductive FairwayVesselClass | cargo | passenger | cruise
  deriving DecidableEq, Repr, BEq

def fairwayDuePerCallCapEuros (cls : FairwayVesselClass) : Nat :=
  match cls with
  | .cargo => 94_408
  | .passenger => 28_414
  | .cruise => 38_990

def fairwayDueExemptForRestOfYear (cls : FairwayVesselClass) (priorPaidCallsInYear : Nat) : Bool :=
  match cls with
  | .cargo => decide (priorPaidCallsInYear ≥ 10)
  | .passenger => decide (priorPaidCallsInYear ≥ 30)
  | .cruise => decide (priorPaidCallsInYear ≥ 30)

/-- Raideliikennevastuulaki (113/1999) 3–4 §: Rail operator is strictly liable for damage
    from rail vehicle operation unless caused by an unrelated force majeure event. -/
def railOperatorStrictlyLiable (damageFromRailOperation externalForceMajeure : Bool) : Bool :=
  damageFromRailOperation && !externalForceMajeure

/-- Turvallisuustutkintalaki (525/2011) 1 §: OTKES safety investigations are solely to
    improve public safety and prevent accidents, never to apportion legal blame/liability. -/
def safetyInvestigationAllocatesLiability : Bool := false

theorem fairway_caps_rail_strict_liability_and_otkes :
    fairwayDuePerCallCapEuros .cargo = 94_408 ∧
    fairwayDuePerCallCapEuros .passenger = 28_414 ∧
    fairwayDueExemptForRestOfYear .cargo 10 = true ∧
    fairwayDueExemptForRestOfYear .passenger 29 = false ∧
    railOperatorStrictlyLiable true false = true ∧
    railOperatorStrictlyLiable true true = false ∧
    safetyInvestigationAllocatesLiability = false := by
  decide

end FinnishLaw.Public.VaylamaksutRaideliikennevastuuJaOTKES
