import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of Education & Culture Decrees & Treaties Expansion (34 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 34 live consolidated statutes):
- Opetus- ja kulttuuriministeriön asetus eräiden koulumatkakustannusten laskentaperusteista (465/2019): `/akn/fi/act/statute-consolidated/2019/465/fin@`
- Opetus- ja kulttuuriministeriön asetus varhaiskasvatuksen yksityisen palveluntuottajan ilmoitusmenettelystä (772/2018): `/akn/fi/act/statute-consolidated/2018/772/fin@`
- Valtioneuvoston asetus tutkintojen ja muiden osaamiskokonaisuuksien viitekehyksestä (120/2017): `/akn/fi/act/statute-consolidated/2017/120/fin@20260368`
- Opetus- ja kulttuuriministeriön asetus oppisopimuskoulutuksessa olevan opiskelijan opintososiaalisista etuuksista (679/2017): `/akn/fi/act/statute-consolidated/2017/679/fin@`
- Opetus- ja kulttuuriministeriön asetus yleisistä kirjastoista (660/2017): `/akn/fi/act/statute-consolidated/2017/660/fin@`
- Valtioneuvoston asetus integroidun hiilipitoisuuksien seurantajärjestelmän eurooppalaisen tutkimusinfrastruktuurikonsortion (ICOS ERIC) oikeushenkilöllisyydestä ja osittaisesta verovapaudesta Suomessa annetun lain voimaantulosta (1432/2015): `/akn/fi/act/statute-consolidated/2015/1432/fin@`
- Valtioneuvoston asetus ulkomailla suoritettuja korkeakouluopintoja täydentävistä opinnoista (1460/2015): `/akn/fi/act/statute-consolidated/2015/1460/fin@`
- Opetusministeriön asetus ulkomailla järjestettävän yksityisen lukiokoulutuksen yksikköhinnan määräämisestä (1779/2009): `/akn/fi/act/statute-consolidated/2009/1779/fin@`
-/

namespace FinnishLaw.Treaties.OpetusJaKulttuuriministerioSopimukset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (34 statutes). -/
def opetusJaKulttuuriministerioSopimuksetStatutes : List StatuteId := [
  Statutes.koulumatkakustannusten_laskentaperus,
  Statutes.varhaiskasvatuksen_yksityisen_palvel_2018,
  Statutes.tutkintojen_muiden_osaamiskokonaisuu,
  Statutes.oppisopimuskoulutuksessa_olevan_opis,
  Statutes.yleisista_kirjastoista,
  Statutes.integroidun_hiilipitoisuuksien_seura,
  Statutes.ulkomailla_suoritettuja_korkeakouluo,
  Statutes.opetusministerion_ulkomailla_jarjest,
  Statutes.opetusministerion_ulkomailla_jarjest_2009,
  Statutes.tietokantojen_erityissuojan_mansaare,
  Statutes.opetusministerion_valtionapuviranoma,
  Statutes.opetusministerion_yleiseen_kielitutk,
  Statutes.oulun_yliopistossa_suoritettujen,
  Statutes.elokuvien_video_muiden,
  Statutes.opetusministerion_paatos_ulkomailla,
  Statutes.wipon_esitys_aanitesopimuksen_2010,
  Statutes.etelaisen_observatorion_eso,
  Statutes.wipon_tekijanoikeussopimuksen_voimaa,
  Statutes.kansainvalisen_dopingin_vastaisen,
  Statutes.kulttuuri_ilmaisujen_moninaisuuden,
  Statutes.eurooppa_koulujen_perussaannosta,
  Statutes.pohjoismaiden_valilla_lukioita,
  Statutes.pohjoismaiden_valilla_paasysta,
  Statutes.opetus_kulttuuriministerion_maksulli,
  Statutes.oppilaitosten_maksullisista_suoritte,
  Statutes.akatemian_suoritteista_perittavista,
  Statutes.opetusministerion_varastokirjaston_s,
  Statutes.opetusministerion_paatos_elokuva,
  Statutes.opetusministerion_paatos_kansainvali,
  Statutes.opetusministerion_paatos_opetusalan,
  Statutes.ammatillisen_koulutuksen_toiminnanoh,
  Statutes.opetusministerion_paatos_yksityinen,
  Statutes.opetus_kulttuuriministerion_ilmoitus,
  Statutes.pohjoiskalotin_koulutussaatiosta_nor
]

/-- Opetus- ja kulttuuriministeriön asetus oppisopimuskoulutuksessa olevan opiskelijan
    opintososiaalisista etuuksista (679/2017) 1 §: Apprenticeship classroom-period daily allowance
    is 15 €/day, plus family allowance of 17 €/day. -/
def apprenticeshipDailyBenefitCents (hasFamilyAllowance : Bool) : NatCents :=
  euros 15 + if hasFamilyAllowance then euros 17 else 0

/-- Opetusministeriön asetus yleiseen kielitutkintoon osallistuvalta perittävän maksun
    enimmäismäärästä (1329/2001) 1 §: Maximum VAT-free YKI exam fees:
    Basic 50 €, Intermediate 67 €, Advanced 119 €. -/
inductive YKIExamFeeTier where
  | basic | intermediate | advanced
  deriving DecidableEq, Repr

def ykiMaxFeeDecreeCents : YKIExamFeeTier → NatCents
  | .basic => euros 50
  | .intermediate => euros 67
  | .advanced => euros 119

/-- Opetusministeriön asetus liikuntapaikkojen perustamishankkeiden valtionapuviranomaisesta
    (1303/2001) 1 §: Regional authority handles sports-facility grants with total cost ≤ 700,000 €. -/
def sportsFacilityGrantRegionalCompetence (estimatedTotalCost : NatCents) : Bool :=
  decide (estimatedTotalCost ≤ euros 700_000)

/-- Valtioneuvoston asetus ulkomailla suoritettuja korkeakouluopintoja täydentävistä opinnoista
    (1460/2015) 1 §: Required complementary higher-education studies may not exceed 1/3 of the degree. -/
def foreignDegreeComplementaryStudiesWithinCap (requiredCredits fullDegreeCredits : Nat) : Bool :=
  decide (requiredCredits * 3 ≤ fullDegreeCredits)

theorem okm_sopimukset_rules_and_registry :
    opetusJaKulttuuriministerioSopimuksetStatutes.length = 34 ∧
    apprenticeshipDailyBenefitCents false = euros 15 ∧
    apprenticeshipDailyBenefitCents true = euros 32 ∧
    ykiMaxFeeDecreeCents .basic = euros 50 ∧
    ykiMaxFeeDecreeCents .intermediate = euros 67 ∧
    ykiMaxFeeDecreeCents .advanced = euros 119 ∧
    sportsFacilityGrantRegionalCompetence (euros 700_000) = true ∧
    sportsFacilityGrantRegionalCompetence (euros 700_001) = false ∧
    foreignDegreeComplementaryStudiesWithinCap 60 180 = true ∧
    foreignDegreeComplementaryStudiesWithinCap 61 180 = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Treaties.OpetusJaKulttuuriministerioSopimukset
