import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Cybersecurity Act (NIS2), Suomi.fi Digital Infrastructure, Security Network (TUVE) & Defence Procurement (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2015–2026)
1. Tilastolaki (280/2004): `2004/280/fin@20230146` (12–13 § strict statistical confidentiality)
2. Laki julkisen hallinnon yhteispalvelusta (223/2007): `2007/223/fin@20251356`
3. Laki julkisen hallinnon turvallisuusverkkotoiminnasta (10/2015, TUVE): `2015/10/fin@20240259`
4. Laki hallinnon yhteisistä sähköisen asioinnin tukipalveluista (571/2016, Suomi.fi): `2016/571/fin@20260814`
5. Laki viranomaisten suunnitelmien ja ohjelmien ympäristövaikutusten arvioinnista (200/2005, SOVA): `2005/200/fin@20240901`
6. Kyberturvallisuuslaki (124/2025, NIS2 implementation): `2025/124/fin@20261115` (11 §: significant incident early warning within **24 h**, incident notification within **72 h**; 13 § final report within **1 month** / 30 days; 35 § public-sector authorities immune from administrative fines)
7. Laki valtion yhteisten tieto- ja viestintäteknisten palvelujen järjestämisestä (1226/2013, Valtori): `2013/1226/fin@20200113`
8. Laki paikkatietoinfrastruktuurista (421/2009, INSPIRE): `2009/421/fin@20151502`
9. Laki vaatimustenmukaisuuden arviointipalvelujen pätevyyden toteamisesta (920/2005, FINAS): `2005/920/fin@20240362`
10. Laki julkisista puolustus- ja turvallisuushankinnoista (1531/2011): `2011/1531/fin@20260800` (12–13 § national thresholds **100,000 €** goods/services & **500,000 €** works; statutory EU baseline 400,000 € / 5,000,000 €)
-/

namespace FinnishLaw.Public.KyberturvallisuusSuomiFiJaTilasto

open FinnishLaw.Core

/-- Kyberturvallisuuslaki (124/2025, NIS2) 11 § & 13 §: Statutory incident reporting
    deadlines after detecting a significant cybersecurity incident. -/
def nis2EarlyWarningTimely (hoursSinceDetection : Nat) : Bool :=
  decide (hoursSinceDetection ≤ 24)

def nis2FollowUpNotificationTimely (hoursSinceDetection : Nat) : Bool :=
  decide (hoursSinceDetection ≤ 72)

/-- Kyberturvallisuuslaki (124/2025) 35 § 2 mom: Administrative cybersecurity fines cannot
    be imposed on state/municipal/wellbeing-county authorities or state churches. -/
def nis2AdminFinePermitted (isPublicAuthorityOrStateChurch intentionalOrGrossNegligence : Bool) : Bool :=
  !isPublicAuthorityOrStateChurch && intentionalOrGrossNegligence

/-- Laki julkisista puolustus- ja turvallisuushankinnoista (1531/2011) 13 §: National
    procurement thresholds below which the Act generally does not apply:
    100,000 € (goods/services) and 500,000 € (construction works). -/
inductive DefenceProcurementKind | goodsOrServices | constructionWorks
  deriving DecidableEq, Repr, BEq

def defenceProcurementNationalThresholdCents (k : DefenceProcurementKind) : NatCents :=
  match k with
  | .goodsOrServices => 10_000_000     -- 100,000 €
  | .constructionWorks => 50_000_000   -- 500,000 €

def defenceProcurementActApplies (k : DefenceProcurementKind) (estimatedValueExclVatCents : NatCents) : Bool :=
  decide (estimatedValueExclVatCents ≥ defenceProcurementNationalThresholdCents k)

theorem nis2_deadlines_and_defence_thresholds (h : Nat) :
    (nis2EarlyWarningTimely h = true → nis2FollowUpNotificationTimely h = true) ∧
    nis2AdminFinePermitted true true = false ∧
    nis2AdminFinePermitted false true = true ∧
    defenceProcurementActApplies .goodsOrServices 10_000_000 = true ∧
    defenceProcurementActApplies .constructionWorks 49_999_999 = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  intro hh
  unfold nis2EarlyWarningTimely at hh
  unfold nis2FollowUpNotificationTimely
  simp only [decide_eq_true_eq] at hh ⊢
  omega

end FinnishLaw.Public.KyberturvallisuusSuomiFiJaTilasto
