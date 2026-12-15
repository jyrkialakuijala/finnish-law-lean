import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Procedural.Maaraaikalaki

/-!
# Patenttilaki (550/1967) & Liikesalaisuuslaki (595/2018)
Patents Act & Trade Secrets Act

Sources: Finlex Open Data consolidated statutes
1. Patenttilaki (550/1967, PatL):
   - ELI: `http://data.finlex.fi/eli/sd/1967/550/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/1967/550/fin@20160717`
2. Liikesalaisuuslaki (595/2018, LSL):
   - ELI: `http://data.finlex.fi/eli/sd/2018/595/ajantasa`
   - Expression: `/akn/fi/act/statute-consolidated/2018/595/fin@20221172`

Formalizes:
- PatL 1–2 §: Substantive patentability criteria (technical invention, industrial applicability,
  absolute novelty, inventive step; statutory exclusion of discoveries, math methods, business
  methods, and computer programs *as such*)
- PatL 40 §: Maximum **20-year** patent protection term from filing date (subject to annual fees)
- LSL 2 §: Cumulative 3-element statutory definition of a trade secret (*liikesalaisuus*):
  (a) not generally known/readily accessible, (b) commercial value due to secrecy,
  (c) reasonable protective measures by lawful holder
- LSL 3 §: Unlawful acquisition (theft, unauthorized copying, bad-faith commercial practice)
  vs. explicitly **lawful** independent invention and **lawful reverse engineering** of a
  publicly available product (unless restricted by valid contract)!
-/

namespace FinnishLaw.IP.PatenttiJaLiikesalaisuus

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki

/-! ## Part I: Patenttilaki (550/1967) — Patents -/

/-- Subject-matter exclusions under PatL 1 § 2 mom. ("sellaisenaan" / *as such*). -/
inductive PatentSubjectMatter where
  | technicalInvention            -- Potentially patentable
  | discoveryOrMathMethodAsSuch   -- Excluded (1 § 2 mom. 1 kohta)
  | aestheticCreationAsSuch       -- Excluded (1 § 2 mom. 2 kohta)
  | businessMethodOrSoftwareAsSuch -- Excluded (1 § 2 mom. 3 kohta)
  deriving DecidableEq, Repr, BEq

structure PatentabilityRecord where
  subjectMatter : PatentSubjectMatter
  industriallyApplicable : Bool   -- 1 § 1 mom. (teollisesti käyttökelpoinen)
  absolutelyNovel : Bool          -- 2 § 1 mom. (uusi tunnettuun tekniikkaan verrattuna)
  hasInventiveStep : Bool         -- 2 § 1 mom. (olennaisesti eroaa / keksinnöllisyys)
  deriving DecidableEq, Repr, BEq

/-- Whether an invention satisfies the core substantive patentability criteria of PatL 1–2 §. -/
def isPatentable (p : PatentabilityRecord) : Bool :=
  p.subjectMatter == .technicalInvention &&
  p.industriallyApplicable &&
  p.absolutelyNovel &&
  p.hasInventiveStep

/-- PatL 40 §: Maximum patent expiry date = 20 years from filing date (*tekemispäivä*). -/
def maxPatentTermYears : Nat := 20

def maxPatentExpiryDate (filingDate : Date) : Date :=
  rawForwardDeadline filingDate (.years maxPatentTermYears)

/-- Whether a granted patent (with paid annual fees) is within its 20-year maximum term on `evalDate`. -/
def isPatentWithinMaxTerm (filingDate evalDate : Date) (annualFeesPaid : Bool := true) : Bool :=
  annualFeesPaid && decide (evalDate ≤ maxPatentExpiryDate filingDate)

/-! ## Part II: Liikesalaisuuslaki (595/2018) — Trade Secrets -/

/-- Cumulative 3-element statutory definition of a trade secret (*liikesalaisuus*, LSL 2 § 1 kohta). -/
structure TradeSecretQualifiers where
  /-- (a) Not generally known or readily accessible to specialists in the field. -/
  notGenerallyKnownOrAccessible : Bool
  /-- (b) Has commercial value in business specifically because it is secret. -/
  hasCommercialValueBecauseSecret : Bool
  /-- (c) Lawful holder took reasonable steps (*kohtuulliset toimenpiteet*) to keep it secret. -/
  reasonableProtectiveStepsTaken : Bool
  deriving DecidableEq, Repr, BEq

def isStatutoryTradeSecret (q : TradeSecretQualifiers) : Bool :=
  q.notGenerallyKnownOrAccessible &&
  q.hasCommercialValueBecauseSecret &&
  q.reasonableProtectiveStepsTaken

/-- Method by which a third party acquired trade-secret information (LSL 3 §). -/
inductive AcquisitionMethod where
  | theftOrUnauthorizedCopying           -- 3 § 2 mom. 1–2 kohta: UNLAWFUL
  | contraryToGoodBusinessPractice       -- 3 § 2 mom. 3 kohta: UNLAWFUL
  | independentInventionOrCreation       -- 3 § 4 mom. 1 kohta: LAWFUL
  | reverseEngineeringPublicProduct      -- 3 § 4 mom. 2 kohta: LAWFUL (absent contractual bar)
  | reverseEngineeringWithContractualBar -- Breaches contractual restriction: UNLAWFUL
  deriving DecidableEq, Repr, BEq

/-- Whether acquiring a statutory trade secret via `method` is lawful under LSL 3 §. -/
def isTradeSecretAcquisitionLawful (q : TradeSecretQualifiers) (method : AcquisitionMethod) : Bool :=
  if !isStatutoryTradeSecret q then
    true -- Not a protected trade secret under 2 §
  else
    match method with
    | .independentInventionOrCreation | .reverseEngineeringPublicProduct => true
    | _ => false

/-! ## Formal Patent & Trade Secret Theorems -/

/-- PatL 1 § 2 mom.: Pure software or business methods *as such* (without technical character)
    are NEVER patentable under Finnish patent law. -/
theorem software_as_such_not_patentable (ind nov inv : Bool) :
    isPatentable {
      subjectMatter := .businessMethodOrSoftwareAsSuch
      industriallyApplicable := ind, absolutelyNovel := nov, hasInventiveStep := inv
    } = false := by
  rfl

/-- LSL 2 § 1 kohta (c): Without reasonable protective steps by the holder, information does
    NOT qualify as a statutory trade secret under Finnish law! -/
theorem unprotected_info_not_trade_secret (q : TradeSecretQualifiers)
    (h : q.reasonableProtectiveStepsTaken = false) :
    isStatutoryTradeSecret q = false := by
  unfold isStatutoryTradeSecret
  simp [h]

/-- LSL 3 § 4 mom.: Independent invention AND reverse engineering of a publicly available
    product (without a contractual restriction) are ALWAYS lawful! -/
theorem independent_creation_and_public_reverse_engineering_lawful (q : TradeSecretQualifiers) :
    isTradeSecretAcquisitionLawful q .independentInventionOrCreation = true ∧
    isTradeSecretAcquisitionLawful q .reverseEngineeringPublicProduct = true := by
  unfold isTradeSecretAcquisitionLawful
  split <;> simp

/-- PatL 40 §: Failing to pay annual renewal fees terminates patent validity even within 20 years. -/
theorem unpaid_patent_fees_lapse (f e : Date) :
    isPatentWithinMaxTerm f e false = false := by
  rfl

end FinnishLaw.IP.PatenttiJaLiikesalaisuus
