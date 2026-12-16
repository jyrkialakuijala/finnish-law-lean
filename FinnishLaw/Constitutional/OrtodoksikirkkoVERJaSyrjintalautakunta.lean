import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Orthodox Church, State Pension Fund (VER), Municipal Guarantee Board & Equality Tribunal (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2022–2026)
1. Laki ortodoksisesta kirkosta (985/2006): `2006/985/fin@20251368` (1–2 § canonical archbishopric & statutory public-law church status)
2. Laki Suomen Pankin virkamiehistä (1166/1998): `1998/1166/fin@20260720`
3. Laki valtion eläkerahastosta (1297/2006, VER): `2006/1297/fin@20251067` (6 § annual transfer to state budget = **46.2%** of annual state pension expenditure)
4. Laki valtiontakuurahastosta (444/1998): `1998/444/fin@20240767`
5. Laki Kuntien takauskeskuksesta (487/1996): `1996/487/fin@20220428`
6. Maakuntajakolaki (1159/1997): `1997/1159/fin@`
7. Laki Pelastusopistosta (607/2006): `2006/607/fin@20230437`
8. Laki poliisin hallinnosta (110/1992): `1992/110/fin@20260377`
9. Laki yhdenvertaisuus- ja tasa-arvolautakunnasta (1327/2014): `2014/1327/fin@20260518` (1 § & 3 § independent tribunal; Chair must meet judge qualification requirements)
10. Laki tilastokeskuksesta (48/1992): `1992/48/fin@20261168`
-/

namespace FinnishLaw.Constitutional.OrtodoksikirkkoVERJaSyrjintalautakunta

open FinnishLaw.Core

/-- Laki valtion eläkerahastosta (1297/2006) 6 §: Annual transfer from the State Pension
    Fund (VER) to the state budget equals 46.2% (462/1000) of annual state pension outlays. -/
def verAnnualBudgetTransferCents (annualStatePensionExpenditureCents : NatCents) : NatCents :=
  (annualStatePensionExpenditureCents * 462) / 1000

/-- Laki yhdenvertaisuus- ja tasa-arvolautakunnasta (1327/2014) 3 §: Tribunal Chair must
    meet statutory judicial qualification requirements and possess proven leadership skill. -/
def equalityTribunalChairQualified (meetsJudgeQualification hasDomainExpertiseAndLeadership : Bool) : Bool :=
  meetsJudgeQualification && hasDomainExpertiseAndLeadership

/-- Finland's two statutory public-law churches: Evangelical Lutheran (652/2023) and
    Orthodox Church of Finland (985/2006). -/
inductive FinnishPublicLawChurch | evangelicalLutheran | orthodoxChurch
  deriving DecidableEq, Repr, BEq

def churchStatuteFor (c : FinnishPublicLawChurch) : StatuteId :=
  match c with
  | .evangelicalLutheran => Statutes.kirkkolaki
  | .orthodoxChurch => Statutes.ortodoksinenkirkkolaki

theorem ver_transfer_bound_and_tribunal_chair (exp : Nat) :
    verAnnualBudgetTransferCents exp ≤ exp ∧
    verAnnualBudgetTransferCents 1_000_000 = 462_000 ∧
    equalityTribunalChairQualified true true = true ∧
    churchStatuteFor .orthodoxChurch = Statutes.ortodoksinenkirkkolaki := by
  refine ⟨?_, rfl, rfl, rfl⟩
  unfold verAnnualBudgetTransferCents
  dsimp only [NatCents]
  omega

end FinnishLaw.Constitutional.OrtodoksikirkkoVERJaSyrjintalautakunta
