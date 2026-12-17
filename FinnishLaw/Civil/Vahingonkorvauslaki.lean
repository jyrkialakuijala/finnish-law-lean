import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.OpenTexture

/-!
# Vahingonkorvauslaki (412/1974) — Tort Liability Act (VahL)

Source: Finlex Open Data consolidated statute
- ELI: `http://data.finlex.fi/eli/sd/1974/412/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/1974/412/fin@20101051`

Formalizes Finland's non-contractual tort liability regime and its sharp doctrinal boundary
with contract law (VahL 1 luku 1 § & 5 luku 1 §):
- 2 luku 1–2 §: Fault liability (*tuottamusvastuu*: intent/negligence) & minor's mitigated liability (< 18)
- 3 luku 1 §: Employer's vicarious liability (*isännänvastuu*) for employee's workplace fault
- 4 luku 1 §: Employee's channeled liability (*kanavointisääntö*):
  - Slight negligence (*lievä tuottamus*) → **0 personal liability**!
  - Ordinary negligence → reasonable mitigated share
  - Intent (*tahallisuus*) → full liability (unless special reasons)
- 5 luku 1 §: **Pure economic loss** (*puhdas varallisuusvahinko*): unlike contract law,
  non-contractual pure economic loss unconnected to personal injury or property damage is
  recoverable ONLY if caused by (1) a criminal act, (2) exercise of public authority, or
  (3) *especially weighty reasons* (*erittäin painavat syyt*)!
-/

namespace FinnishLaw.Civil.Vahingonkorvauslaki

open FinnishLaw.Core

/-- Degree of fault under VahL Ch. 2 & Ch. 4. -/
inductive TortFault where
  | none                  -- Tapaturma / no negligence
  | slightNegligence      -- Lievä tuottamus (exempts employee under 4 luku 1 §!)
  | ordinaryNegligence    -- Tavallinen tuottamus
  | grossNegligence       -- Törkeä tuottamus
  | intentional           -- Tahallisuus (full compensation default)
  deriving DecidableEq, Repr, BEq

def TortFault.isFaulty : TortFault → Bool
  | .none => false
  | _     => true

/-- Category of harm under VahL 5 luku 1 §. -/
inductive HarmKind where
  | personalInjury        -- Henkilövahinko
  | propertyDamage        -- Esinevahinko
  | pureEconomicLoss      -- Puhdas varallisuusvahinko (strictly gated in tort!)
  deriving DecidableEq, Repr, BEq

/-- Special qualifying triggers required for pure economic loss in Finnish tort law (VahL 5 luku 1 §). -/
structure PureEconomicLossTriggers where
  causedByCriminalAct : Bool := false
  causedInExerciseOfPublicAuthority : Bool := false
  especiallyWeightyReasons : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Whether a harm is compensable in non-contractual tort law under VahL 5 luku 1 §. -/
def isHarmCompensableInTort (harm : HarmKind) (triggers : PureEconomicLossTriggers) : Bool :=
  match harm with
  | .personalInjury | .propertyDamage => true
  | .pureEconomicLoss =>
    triggers.causedByCriminalAct ||
    triggers.causedInExerciseOfPublicAuthority ||
    triggers.especiallyWeightyReasons

/-- Tort liability outcome for an employee who causes harm at work (VahL 3 luku 1 § & 4 luku 1 §). -/
inductive WorkplaceTortAllocation where
  | noLiability                   -- No fault
  | employerOnly_EmployeeExempt   -- 3:1 + 4:1 § (slight negligence: employee pays 0!)
  | employerPrimary_EmployeeMitigated -- 3:1 + 4:1 § (ordinary/gross negligence: reasonable portion)
  | employerAndEmployeeFull       -- 3:1 + 4:1 § 2 mom. (intentional: employee liable in full)
  deriving DecidableEq, Repr, BEq

/-- Allocate workplace tort liability between employer (*isännänvastuu*, 3 luku 1 §) and
    employee (*kanavointisääntö*, 4 luku 1 §). -/
def allocateWorkplaceTort (fault : TortFault) (harm : HarmKind)
    (triggers : PureEconomicLossTriggers) : WorkplaceTortAllocation :=
  if !fault.isFaulty || !isHarmCompensableInTort harm triggers then
    .noLiability
  else
    match fault with
    | .none => .noLiability
    | .slightNegligence => .employerOnly_EmployeeExempt
    | .ordinaryNegligence | .grossNegligence => .employerPrimary_EmployeeMitigated
    | .intentional => .employerAndEmployeeFull

/-- Personal tort liability status of an individual tortfeasor under VahL 2 luku 1–2 § & 5 luku 1 §. -/
inductive IndividualTortStatus where
  | notLiable
  | liableFullDefault             -- Adult, general rule (subject to 2:1 § 2 adjustment)
  | liableMinorReasonablePortion  -- Under 18 (VahL 2 luku 2 §)
  deriving DecidableEq, Repr, BEq

def evaluateIndividualTort
    (ageYears : Nat)
    (fault : TortFault)
    (harm : HarmKind)
    (triggers : PureEconomicLossTriggers) : IndividualTortStatus :=
  if !fault.isFaulty || !isHarmCompensableInTort harm triggers then
    .notLiable
  else if ageYears < 18 then
    .liableMinorReasonablePortion
  else
    .liableFullDefault

/-! ## Formal Tort Liability Act Theorems -/

/-- **VahL 5 luku 1 § Pure Economic Loss Gate Theorem**:
    In Finnish non-contractual tort law, pure economic loss is NOT compensable unless caused
    by a criminal act, exercise of public authority, or especially weighty reasons
    (contrasting sharply with contract law, where pure economic loss is routinely compensated!). -/
theorem pure_economic_loss_barred_without_trigger :
    isHarmCompensableInTort .pureEconomicLoss {} = false := by
  rfl

/-- **VahL 4 luku 1 § 1 mom. Employee Slight-Negligence Immunity Theorem**:
    An employee who causes workplace damage through mere slight negligence (*lievä tuottamus*)
    bears ZERO personal tort liability; liability is channeled exclusively to the employer
    (3 luku 1 §). -/
theorem employee_exempt_for_slight_negligence (harm : HarmKind)
    (triggers : PureEconomicLossTriggers)
    (hcomp : isHarmCompensableInTort harm triggers = true) :
    allocateWorkplaceTort .slightNegligence harm triggers = .employerOnly_EmployeeExempt := by
  unfold allocateWorkplaceTort
  simp [TortFault.isFaulty, hcomp]

/-- **VahL 2 luku 1 § Fault Principle**: Absent fault (*tapaturma*), VahL imposes no tort liability. -/
theorem no_fault_no_tort_liability (age : Nat) (harm : HarmKind)
    (triggers : PureEconomicLossTriggers) :
    evaluateIndividualTort age .none harm triggers = .notLiable := by
  rfl

/-- **VahL 2 luku 2 § Minor's Mitigated Liability**: Any minor under 18 who incurs tort liability
    is subject to reasonableness assessment rather than automatic full adult liability. -/
theorem minor_never_automatic_full_adult_liability (age : Nat) (h : age < 18)
    (fault : TortFault) (harm : HarmKind) (triggers : PureEconomicLossTriggers) :
    evaluateIndividualTort age fault harm triggers ≠ .liableFullDefault := by
  unfold evaluateIndividualTort
  split
  · decide
  · simp

/-! ## Canonical Fault Bijection, Open-Texture VahL 5:1 §, and VahL 4:1 § 2 Escape Hatch -/

/-- Order-preserving bijection between `TortFault` and canonical `Core.FaultDegree`. -/
def TortFault.toFaultDegree : TortFault → FaultDegree
  | .none               => .none
  | .slightNegligence   => .slight
  | .ordinaryNegligence => .ordinary
  | .grossNegligence    => .gross
  | .intentional        => .intentional

def TortFault.ofFaultDegree : FaultDegree → TortFault
  | .none        => .none
  | .slight      => .slightNegligence
  | .ordinary    => .ordinaryNegligence
  | .gross       => .grossNegligence
  | .intentional => .intentional

theorem TortFault.faultDegree_roundtrip (f : TortFault) :
    TortFault.ofFaultDegree f.toFaultDegree = f := by
  cases f <;> rfl

/-- Open-texture-safe VahL 5 luku 1 § pure economic loss triggers: keeps the vague standard
    *erittäin painavat syyt* (`especiallyWeightyReasons`) as a three-valued `JudicialFinding`
    so unassessed cases are never silently coerced to `false`. -/
structure PureEconomicLossTriggersV2 where
  causedByCriminalAct : Bool := false
  causedInExerciseOfPublicAuthority : Bool := false
  especiallyWeightyReasons : JudicialFinding String := .unassessed
  deriving DecidableEq, Repr, BEq

inductive PureEconomicLossAssessment where
  | compensable
  | barred
  | requiresJudicialWeightyReasonsAssessment
  deriving DecidableEq, Repr, BEq

def assessHarmCompensabilityV2 (harm : HarmKind) (t : PureEconomicLossTriggersV2) :
    PureEconomicLossAssessment :=
  match harm with
  | .personalInjury | .propertyDamage => .compensable
  | .pureEconomicLoss =>
      if t.causedByCriminalAct || t.causedInExerciseOfPublicAuthority then
        .compensable
      else
        match t.especiallyWeightyReasons with
        | .established _ => .compensable
        | .negated       => .barred
        | .unassessed    => .requiresJudicialWeightyReasonsAssessment

/-- VahL 4 luku 1 § 2 mom. complete workplace tort allocation restoring the statutory
    *erityisiä syitä* ("special reasons") mitigation escape hatch for intentional employee torts:
    "Jos vahinko on aiheutettu tahallisesti, on täysi korvaus tuomittava, jollei erityisistä
    syistä harkita kohtuulliseksi alentaa korvausta." -/
def allocateWorkplaceTortWithReasons
    (fault : TortFault) (harm : HarmKind)
    (triggers : PureEconomicLossTriggers)
    (specialReasonsForMitigation : Bool := false) : WorkplaceTortAllocation :=
  if !fault.isFaulty || !isHarmCompensableInTort harm triggers then
    .noLiability
  else
    match fault with
    | .none => .noLiability
    | .slightNegligence => .employerOnly_EmployeeExempt
    | .ordinaryNegligence | .grossNegligence => .employerPrimary_EmployeeMitigated
    | .intentional =>
        if specialReasonsForMitigation then
          .employerPrimary_EmployeeMitigated
        else
          .employerAndEmployeeFull

/-- VahL 4 luku 1 § 2 mom. theorem: even for an intentional workplace tort, established
    *erityisiä syitä* permit mitigation below full liability. -/
theorem intentional_workplace_tort_mitigable_for_special_reasons
    (harm : HarmKind) (triggers : PureEconomicLossTriggers)
    (hcomp : isHarmCompensableInTort harm triggers = true) :
    allocateWorkplaceTortWithReasons .intentional harm triggers true =
      .employerPrimary_EmployeeMitigated := by
  simp [allocateWorkplaceTortWithReasons, TortFault.isFaulty, hcomp]

end FinnishLaw.Civil.Vahingonkorvauslaki
