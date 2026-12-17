import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money
import FinnishLaw.Core.OpenTexture

/-!
# Kauppalaki (355/1987) — Sale of Goods Act

Source: Finlex Open Data consolidated statute
- ELI: `http://data.finlex.fi/eli/sd/1987/355/ajantasa`
- Expression: `/akn/fi/act/statute-consolidated/1987/355/fin@19940017`

Formalizes Finland's core commercial and civil sale-of-goods regime (note: dispositional
under 3 §; consumer sales are governed by Kuluttajansuojalaki Ch. 5):
- 19 §: Goods sold "as is" (*sellaisena kuin se on*) — three statutory defect exceptions
- 25 § & 39 §: Cancellation (*kaupan purku*) for fundamental breach (*olennainen sopimusrikkomus*)
  or expiry of reasonable additional period (*lisäaika*, Nachfrist)
- 27 § & 40 §: Nordic **Control Liability** (*kontrollivastuu*) for direct loss, double
  force-majeure test for suppliers/subcontractors, and negligence / express-warranty trigger
  for indirect loss (67 §)
- 32–33 §: Timely notice of defect (*reklamaatio*) & gross-negligence/bad-faith override
  (note: unlike Swedish Köplagen, Finnish Kauppalaki 32 § contains NO 2-year absolute cutoff!)
- 38 §: Proportional price reduction (*hinnanalennus*) formula
- 67–68 § & 70 §: Direct vs. indirect loss, cover transaction (*katekauppa*), and duty to
  mitigate (*vahingon rajoittamisvelvollisuus*)
-/

namespace FinnishLaw.Civil.Kauppalaki

open FinnishLaw.Core

/-! ## 19 § "As Is" (*Sellaisena kuin se on*) Reservation -/

/-- Facts for testing whether goods sold "as is" (*sellaisena kuin se on*) are nevertheless
    legally defective under Kauppalaki 19 § 1 mom. -/
structure AsIsDefectFacts where
  /-- 19 § 1 mom. 1 kohta: Goods fail to match seller's pre-contractual representations
      that can be presumed to have influenced the sale. -/
  contradictsSellerInfo : Bool := false
  /-- 19 § 1 mom. 2 kohta: Seller omitted material defect info seller must have known and
      buyer reasonably expected to be told, influencing the sale. -/
  materialNonDisclosure : Bool := false
  /-- 19 § 1 mom. 3 kohta: Goods are in substantially worse condition (*olennaisesti huonommassa
      kunnossa*) than buyer had justified reason to expect given price and circumstances. -/
  substantiallyWorseThanPriceWarrants : Bool := false
  deriving DecidableEq, Repr, BEq

/-- Whether goods sold "as is" have a statutory defect under KL 19 § 1 mom. -/
def hasAsIsDefect (f : AsIsDefectFacts) : Bool :=
  f.contradictsSellerInfo || f.materialNonDisclosure || f.substantiallyWorseThanPriceWarrants

/-! ## 32–33 § Notice of Defect (*Reklamaatio*) -/

/-- Seller's level of fault relevant to KL 33 §, 27 § 4 mom., and 40 § 3 mom. -/
inductive SellerConduct where
  | blameless                -- No negligence
  | ordinaryNegligence       -- Huolimattomuus
  | grossNegligenceOrBadFaith -- Törkeä huolimattomuus tai kunnianvastainen ja arvoton menettely
  deriving DecidableEq, Repr, BEq

/-- Whether buyer may invoke a defect under KL 32–33 §:
    timely notice (*reklamaatio* within reasonable time) is required UNLESS seller acted
    with gross negligence or contrary to honour and good faith (33 §). -/
def mayInvokeDefect (noticeGivenWithinReasonableTime : Bool) (sellerConduct : SellerConduct) : Bool :=
  noticeGivenWithinReasonableTime || (sellerConduct == .grossNegligenceOrBadFaith)

/-! ## 25 § & 39 § Cancellation (*Kaupan purku*) -/

/-- Whether buyer may cancel the sale for seller's delay under KL 25 §:
    either the breach is of fundamental importance to buyer and seller knew/ought to know,
    OR seller failed to deliver within a reasonable additional period (*lisäaika*, 25 § 2 mom.). -/
def mayCancelForDelay
    (fundamentalToBuyer : Bool)
    (sellerKnewOrOughtToKnow : Bool)
    (additionalPeriodExpiredWithoutDelivery : Bool := false) : Bool :=
  (fundamentalToBuyer && sellerKnewOrOughtToKnow) || additionalPeriodExpiredWithoutDelivery

/-- Whether buyer may cancel the sale for defect under KL 39 §. -/
def mayCancelForDefect
    (fundamentalToBuyer : Bool)
    (sellerKnewOrOughtToKnow : Bool)
    (cancellationNoticeTimely : Bool)
    (sellerConduct : SellerConduct) : Bool :=
  fundamentalToBuyer &&
  sellerKnewOrOughtToKnow &&
  (cancellationNoticeTimely || sellerConduct == .grossNegligenceOrBadFaith)

/-! ## 38 § Proportional Price Reduction (*Hinnanalennus*) -/

/-- Exact statutory reduced price under KL 38 §:
    `reducedPrice / contractPrice = defectiveValue / conformingValue`,
    i.e. `reducedPrice = (contractPrice * defectiveValue) / conformingValue`. -/
def reducedPriceCents
    (contractPriceCents : NatCents)
    (conformingValueCents : NatCents)
    (defectiveValueCents : NatCents) : NatCents :=
  if conformingValueCents == 0 then 0
  else (contractPriceCents * defectiveValueCents) / conformingValueCents

/-- Price reduction refund amount (*hinnanalennus*) under KL 38 §. -/
def priceReductionCents
    (contractPriceCents : NatCents)
    (conformingValueCents : NatCents)
    (defectiveValueCents : NatCents) : NatCents :=
  contractPriceCents - reducedPriceCents contractPriceCents conformingValueCents defectiveValueCents

/-! ## 27 §, 40 §, 67 § & 70 § Control Liability (*Kontrollivastuu*) & Damages -/

/-- Four cumulative conditions for seller exemption from **control liability** (*kontrollivastuu*)
    under KL 27 § 1–2 mom. & 40 § 1 mom. (and double-force-majeure if caused by a supplier/helper). -/
structure ControlLiabilityExcuse where
  beyondSellersControl : Bool
  unforeseeableAtContracting : Bool
  unavoidableAndInsurmountable : Bool
  /-- 27 § 2 mom.: If caused by subcontractor or upstream supplier, that third party must ALSO
      meet all three force-majeure conditions (set `true` if no third party caused it). -/
  subcontractorAlsoExempt : Bool := true
  deriving DecidableEq, Repr, BEq

/-- Whether seller successfully proves exemption from control liability (all 4 elements required). -/
def ControlLiabilityExcuse.isExempt (e : ControlLiabilityExcuse) : Bool :=
  e.beyondSellersControl &&
  e.unforeseeableAtContracting &&
  e.unavoidableAndInsurmountable &&
  e.subcontractorAlsoExempt

/-- Scope of recoverable damages under KL 27 §, 40 §, and 67 §:
    - `none`: seller exempt from control liability AND no negligence / no express warranty breach
    - `directOnly`: seller liable under control liability for direct loss (*välitön vahinko*),
      NOT for 67 § indirect loss (*välillinen vahinko*)
    - `directAndIndirect`: seller negligent (27 § 4 / 40 § 3) OR goods breached an express
      undertaking (*erityinen sitoumus*, 40 § 3 mom.) → BOTH direct and indirect loss recoverable! -/
inductive DamagesScope where
  | none
  | directOnly
  | directAndIndirect
  deriving DecidableEq, Repr, BEq

/-- Determine recoverable damages scope for defect under KL 40 § & 67 §. -/
def defectDamagesScope
    (excuse : ControlLiabilityExcuse)
    (sellerConduct : SellerConduct)
    (breachedExpressWarranty : Bool) : DamagesScope :=
  if sellerConduct != .blameless || breachedExpressWarranty then
    .directAndIndirect
  else if excuse.isExempt then
    .none
  else
    .directOnly

/-- Recoverable damages in Euro cents applying KL 27/40/67 § scope AND KL 70 § duty to mitigate
    (*vahingon rajoittamisvelvollisuus*: avoidable loss is deducted!). -/
def recoverableDamagesCents
    (scope : DamagesScope)
    (directLossCents : NatCents)
    (indirectLossCents : NatCents)
    (avoidableLossByMitigationCents : NatCents := 0) : NatCents :=
  let raw :=
    match scope with
    | .none => 0
    | .directOnly => directLossCents
    | .directAndIndirect => directLossCents + indirectLossCents
  raw - avoidableLossByMitigationCents

/-- Price difference on a prudent, timely cover purchase (*kateosto*, KL 68 §). -/
def coverPurchaseDiffCents (contractPriceCents coverPriceCents : NatCents) : NatCents :=
  coverPriceCents - contractPriceCents

/-! ## Formal Sale of Goods Act Theorems -/

/-- KL 33 §: If seller acted with gross negligence or bad faith, buyer NEVER loses the right
    to invoke a defect due to late notice (*reklamaatio*). -/
theorem section33_gross_negligence_overrides_late_notice (timely : Bool) :
    mayInvokeDefect timely .grossNegligenceOrBadFaith = true := by
  cases timely <;> decide

/-- KL 38 §: When defective value equals conforming value (`v > 0`), price reduction is 0. -/
theorem priceReduction_zero_when_no_value_loss (price v : Nat) (hv : 0 < v) :
    priceReductionCents price v v = 0 := by
  unfold priceReductionCents reducedPriceCents
  have hne : (v == 0) = false := by
    cases v with
    | zero => exact absurd hv (Nat.lt_irrefl 0)
    | succ _ => rfl
  rw [hne]
  simp only [Bool.false_eq_true, ↓reduceIte]
  rw [Nat.mul_div_cancel price hv]
  exact Nat.sub_self price

/-- KL 38 §: Whenever `defectiveValue ≤ conformingValue`, the reduced price never exceeds
    the original contract price (`reducedPrice ≤ contractPrice`). -/
theorem reducedPrice_le_contractPrice (price conf defVal : Nat) (h : defVal ≤ conf) :
    reducedPriceCents price conf defVal ≤ price := by
  unfold reducedPriceCents
  cases conf with
  | zero => simp
  | succ k =>
    simp only [Nat.succ_ne_zero, beq_iff_eq, ↓reduceIte]
    have hmul : price * defVal ≤ price * (k + 1) := Nat.mul_le_mul_left price h
    calc
      (price * defVal) / (k + 1) ≤ (price * (k + 1)) / (k + 1) := Nat.div_le_div_right hmul
      _ = price := Nat.mul_div_cancel price (Nat.succ_pos k)

/-- KL 40 § 3 mom.: Seller negligence ALWAYS opens liability for BOTH direct and indirect loss,
    regardless of any force-majeure excuse. -/
theorem negligence_triggers_indirect_damages (excuse : ControlLiabilityExcuse) (w : Bool) :
    defectDamagesScope excuse .ordinaryNegligence w = .directAndIndirect ∧
    defectDamagesScope excuse .grossNegligenceOrBadFaith w = .directAndIndirect := by
  have h1 : (SellerConduct.ordinaryNegligence != SellerConduct.blameless) = true := by decide
  have h2 : (SellerConduct.grossNegligenceOrBadFaith != SellerConduct.blameless) = true := by decide
  simp [defectDamagesScope, h1, h2]

/-- KL 70 § 1 mom.: Failure to mitigate loss never increases recoverable damages. -/
theorem mitigation_reduces_damages (scope : DamagesScope) (dir ind avoid : Nat) :
    recoverableDamagesCents scope dir ind avoid ≤ recoverableDamagesCents scope dir ind 0 := by
  unfold recoverableDamagesCents
  exact Nat.sub_le _ _

/-- KL 19 § 1 mom. 3 kohta: Even with an "as is" clause, goods in substantially worse condition
    than justified by the price are legally defective. -/
theorem as_is_does_not_shield_substantially_worse_goods (f : AsIsDefectFacts)
    (h : f.substantiallyWorseThanPriceWarrants = true) :
    hasAsIsDefect f = true := by
  unfold hasAsIsDefect
  simp [h]

/-! ## Canonical Fault Bridge, Explicit Double Force Majeure (KL 27 § 2 mom.), & Checked KL 68 § -/

/-- Map canonical `Core.FaultDegree` and `DishonorableConduct` into `Kauppalaki.SellerConduct`. -/
def SellerConduct.ofFaultDegree (f : FaultDegree) (d : DishonorableConduct := .none) : SellerConduct :=
  if f.isAtLeastGross || d == .contraryToHonorAndGoodFaith || d == .fraudulentDeception then
    .grossNegligenceOrBadFaith
  else if f == .none then
    .blameless
  else
    .ordinaryNegligence

/-- Embed `SellerConduct` into the canonical `Core.FaultDegree` scale. -/
def SellerConduct.toFaultDegree : SellerConduct → FaultDegree
  | .blameless                 => .none
  | .ordinaryNegligence        => .ordinary
  | .grossNegligenceOrBadFaith => .gross

/-- Core three force-majeure elements under KL 27 § 1 mom. & 40 § 1 mom. -/
structure ForceMajeureElements where
  beyondControl : Bool
  unforeseeableAtContracting : Bool
  unavoidableAndInsurmountable : Bool
  deriving DecidableEq, Repr, BEq

def ForceMajeureElements.isSatisfied (fm : ForceMajeureElements) : Bool :=
  fm.beyondControl && fm.unforeseeableAtContracting && fm.unavoidableAndInsurmountable

/-- Structured KL 27 § 1–2 mom. control-liability excuse eliminating silent default bias:
    - `subcontractorImpediment = none`: impediment did not originate from a helper/subcontractor.
    - `subcontractorImpediment = some subFM`: helper/subcontractor caused the impediment AND must
      independently satisfy all three force-majeure elements (double force majeure). -/
structure ControlLiabilityExcuseV2 where
  sellerImpediment : ForceMajeureElements
  subcontractorImpediment : Option ForceMajeureElements
  deriving DecidableEq, Repr, BEq

def ControlLiabilityExcuseV2.isExempt (e : ControlLiabilityExcuseV2) : Bool :=
  e.sellerImpediment.isSatisfied &&
    match e.subcontractorImpediment with
    | none       => true
    | some subFM => subFM.isSatisfied

/-- KL 27 § 2 mom. double force-majeure theorem: if an impediment originates from a subcontractor
    who fails any force-majeure element, the seller is NOT exempt from control liability. -/
theorem subcontractor_failure_defeats_control_excuse
    (sellerFM subFM : ForceMajeureElements)
    (hfail : subFM.isSatisfied = false) :
    ControlLiabilityExcuseV2.isExempt { sellerImpediment := sellerFM,
                                        subcontractorImpediment := some subFM } = false := by
  simp [ControlLiabilityExcuseV2.isExempt, hfail]

/-- Checked KL 68 § cover purchase price difference (*kateosto*), explicitly enforcing the
    statutory preconditions that the cover transaction was executed with due care (*huolellisesti*)
    and within a reasonable time (*kohtuullisessa ajassa*) after cancellation. -/
def coverPurchaseDiffChecked
    (contractPriceCents coverPriceCents : NatCents)
    (executedWithDueCare : Bool)
    (withinReasonableTime : Bool) : Option NatCents :=
  if executedWithDueCare && withinReasonableTime then
    some (coverPriceCents - contractPriceCents)
  else
    none

theorem imprudent_or_untimely_cover_purchase_disallowed
    (cPrice covPrice : NatCents) (care timely : Bool)
    (h : care = false ∨ timely = false) :
    coverPurchaseDiffChecked cPrice covPrice care timely = none := by
  rcases h with hc | ht
  · simp [coverPurchaseDiffChecked, hc]
  · simp [coverPurchaseDiffChecked, ht]

end FinnishLaw.Civil.Kauppalaki
