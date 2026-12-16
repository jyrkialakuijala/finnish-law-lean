import FinnishLaw.Core.Provenance

/-!
# EPPO, Europol, ECRIS, Supervised Probationary Freedom & Defence Forces Police Assistance (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2017–2026)
1. Laki kemiallisten aseiden yleissopimuksen soveltamisesta (346/1997): `1997/346/fin@20250533`
2. Laki yksityisoikeuden alalla määrättyjen suojelutoimenpiteiden vastavuoroisesta tunnustamisesta (227/2015): `2015/227/fin@20190637`
3. Laki Puolustusvoimien virka-avusta poliisille (342/2022): `2022/342/fin@20260423` (2 § Defence Forces executive assistance to Police requires insufficient Police resources AND non-impairment of primary national-defence mission)
4. Laki Suomen osallistumisesta Euroopan syyttäjänviraston (EPPO) toimintaan (66/2021): `2021/66/fin@20220492`
5. Laki Euroopan unionin lainvalvontayhteistyövirastosta (214/2017, Europol): `2017/214/fin@`
6. Laki rikosrekisteritietojen säilyttämisestä ja luovuttamisesta EU:ssa (214/2012, ECRIS): `2012/214/fin@20250312`
7. Laki valvotusta koevapaudesta (629/2013): `2013/629/fin@20260881` (2–3 § supervised probationary freedom: promotes sentence plan, compliance likely, suitable residence & activity obligation)
8. Laki Suomen ja muiden pohjoismaiden välisestä yhteistoiminnasta rikosasioissa annettujen tuomioiden täytäntöönpanossa (326/1963): `1963/326/fin@20250484`
9. Laki kansainvälisestä yhteistoiminnasta eräiden rikosoikeudellisten seuraamusten täytäntöönpanossa (21/1987): `1987/21/fin@20250548`
10. Laki vastavuoroisen tunnustamisen periaatteen soveltamisesta taloudellisiin seuraamuksiin (231/2007): `2007/231/fin@20250486`
-/

namespace FinnishLaw.Criminal.EPPOEuropolKoevapausJaVirkaApu

open FinnishLaw.Core

/-- Laki Puolustusvoimien virka-avusta poliisille (342/2022) 2 §: Police are entitled to
    Defence Forces executive assistance only when Police resources are insufficient AND
    providing assistance does not jeopardize the Defence Forces' primary national-defence duty. -/
def defenceForcesPoliceAssistanceLawful (policeResourcesInsufficient impairsNationalDefenceMission : Bool) : Bool :=
  policeResourcesInsufficient && !impairsNationalDefenceMission

/-- Laki valvotusta koevapaudesta (629/2013) 3 §: Placement in supervised probationary
    freedom (valvottu koevapaus, max 6 months before conditional release under RL 2c:8 §)
    requires sentence-plan alignment, likely compliance, and suitable housing/activity. -/
def supervisedProbationaryFreedomEligible (monthsBeforeConditionalRelease : Nat)
    (supportsSentencePlan complianceLikely hasSuitableResidence : Bool) : Bool :=
  decide (monthsBeforeConditionalRelease ≤ 6) && supportsSentencePlan && complianceLikely && hasSuitableResidence

theorem police_assistance_and_probationary_freedom :
    defenceForcesPoliceAssistanceLawful true false = true ∧
    defenceForcesPoliceAssistanceLawful true true = false ∧
    defenceForcesPoliceAssistanceLawful false false = false ∧
    supervisedProbationaryFreedomEligible 6 true true true = true ∧
    supervisedProbationaryFreedomEligible 7 true true true = false := by
  decide

end FinnishLaw.Criminal.EPPOEuropolKoevapausJaVirkaApu
