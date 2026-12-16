import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of Education and Culture Regulations Expansion (49 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 49 live consolidated statutes):
- Asetus eräistä terveydenhuollon tutkinnoista (626/1984): `/akn/fi/act/statute-consolidated/1984/626/fin@19940380`
- Asetus saamelaisalueen ammatillisesta koulutuskeskuksesta (302/1978): `/akn/fi/act/statute-consolidated/1978/302/fin@19950441`
- Asetus Lapin korkeakoulun Arktisesta keskuksesta (1211/1988): `/akn/fi/act/statute-consolidated/1988/1211/fin@`
- Asetus ammatillisesta opettajankoulutuksesta (455/1996): `/akn/fi/act/statute-consolidated/1996/455/fin@`
- Asetus ammattikorkeakoulujen yhteishakujärjestelmästä (1191/1998): `/akn/fi/act/statute-consolidated/1998/1191/fin@20020575`
- Opintokeskusasetus (1216/1993): `/akn/fi/act/statute-consolidated/1993/1216/fin@`
- Asetus Anna Tapion koulusta (1466/1993): `/akn/fi/act/statute-consolidated/1993/1466/fin@`
- Asetus taidenäyttelyiden valtiontakuusta (445/1986): `/akn/fi/act/statute-consolidated/1986/445/fin@20191029`
-/

namespace FinnishLaw.Regulations.OpetusJaKulttuuriministerioSaadokset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (49 statutes). -/
def opetusJaKulttuuriministerioSaadoksetStatutes : List StatuteId := [
  Statutes.terveydenhuollon_tutkinnoista,
  Statutes.saamelaisalueen_ammatillisesta_koulu,
  Statutes.lapin_korkeakoulun_arktisesta,
  Statutes.ammatillisesta_opettajankoulutuksest_1996,
  Statutes.ammattikorkeakoulujen_yhteishakujarj,
  Statutes.opintokeskusasetus,
  Statutes.anna_tapion_koulusta,
  Statutes.taidenayttelyiden_valtiontakuusta_1986,
  Statutes.taiteen_perusopetuksesta,
  Statutes.kirkkojarjestys,
  Statutes.rahoituksen_perusteena_kaytettavista,
  Statutes.akatemiasta,
  Statutes.rahoituksen_perusteena_kaytettavista_2025,
  Statutes.ammattikorkeakoulujen_perusrahoituks,
  Statutes.yliopistojen_perusrahoituksen_lasken,
  Statutes.elokuvien_yhteistuotannosta_tehdysta_2022_853,
  Statutes.elokuvien_yhteistuotannosta_tehdysta_2022_854,
  Statutes.esittavan_taiteen_valtionosuuslautak,
  Statutes.ammattipatevyyden_tunnustamisesta,
  Statutes.ylimaaraisesta_urheilijaelakkeesta,
  Statutes.koulumatkatuesta,
  Statutes.opetusministerion_paatos_jumalan,
  Statutes.opetusministerion_ylemman_korkeakoul,
  Statutes.opetushallituksesta_2025,
  Statutes.museovirastosta_2025,
  Statutes.kansallisarkistosta_2025,
  Statutes.taide_kulttuurineuvostosta,
  Statutes.varhaiskasvatuksen_yksityisen_palvel,
  Statutes.erityisavustuksesta_varhaiskasvatuks,
  Statutes.kuvataiteen_apurahalautakunnasta,
  Statutes.kulttuuriesineiden_maastaviennin_raj,
  Statutes.valtioneuvoston_yleisistunnossaan_te,
  Statutes.saamelaisalueen_koulutuskeskuksesta,
  Statutes.opetusministerion_opintorahaa_vastaa,
  Statutes.opetusministerion_paatos_pakolaisten,
  Statutes.opetusministerion_paatos_kuurojenpap,
  Statutes.opetusministerion_paatos_uskonnollis,
  Statutes.opetusministerion_paatos_mielipidele,
  Statutes.ylimaaraisista_sanomalehtimieselakke,
  Statutes.tiedepalkinnosta,
  Statutes.opintolainan_koron_maksamisesta,
  Statutes.ulkomailla_suoritettavaan_korkeakoul,
  Statutes.opetusministerion_paatos_korkeakoulu,
  Statutes.opetusministerion_paatos_arkkitehdin,
  Statutes.opetusministerion_paatos_kirjastohen,
  Statutes.opetusministerion_paatos_oppisopimus,
  Statutes.alueellisten_taidetoimikuntien_lukum,
  Statutes.tekijanoikeudesta_kirjallisiin_taite,
  Statutes.kansallisgallerian_maastavientilupap
]

/-- Valtioneuvoston asetus valtion rahoituksen perusteena käytettävistä lukiokoulutuksen,
    taiteen perusopetuksen ja kansalaisopistojen keskimääräisistä yksikköhinnoista vuonna 2027
    (972/2026) 1–2 §: 2027 average unit prices — upper secondary 9,269.04 €/student, basic art
    education 99.15 €/teaching hour. -/
def upperSecondaryUnitPrice2027Cents : NatCents := 926904
def basicArtEduUnitPrice2027Cents : NatCents := 9915

/-- Opintokeskusasetus (1216/1993) 2 §:
    A statutory study circle (opintokerho) requires ≥ 5 participants aged ≥ 15, meeting ≥ 5 times
    for at least 10 study-circle hours in total. -/
def statutoryStudyCircleEligible (participantsOver15 meetings totalHours : Nat) : Bool :=
  decide (participantsOver15 ≥ 5 ∧ meetings ≥ 5 ∧ totalHours ≥ 10)

/-- Asetus taidenäyttelyiden valtiontakuusta (445/1986) 3 §:
    Application for Finnish state exhibition indemnity must be submitted ≥ 3 months before start. -/
def exhibitionIndemnityApplicationTimely (monthsBeforeStart : Nat) : Bool :=
  decide (monthsBeforeStart ≥ 3)

/-- Asetus taiteen perusopetuksesta (813/1998) 3 §:
    Student request to reassess an evaluation must be made within 2 months of notice. -/
def basicArtAssessmentReevalTimely (monthsSinceNotice : Nat) : Bool :=
  decide (monthsSinceNotice ≤ 2)

/-- Valtioneuvoston asetus Suomen Akatemiasta (899/2025) 2 §:
    Board/council quorum requires Chair (or Vice-Chair) plus at least half of the other members. -/
def academyOfFinlandHasQuorum2025 (chairOrVicePresent : Bool) (totalOther presentOther : Nat) : Bool :=
  chairOrVicePresent && decide (presentOther * 2 ≥ totalOther)

theorem okm_saadokset_rules_and_registry :
    opetusJaKulttuuriministerioSaadoksetStatutes.length = 49 ∧
    upperSecondaryUnitPrice2027Cents = 926904 ∧
    basicArtEduUnitPrice2027Cents = 9915 ∧
    statutoryStudyCircleEligible 5 5 10 = true ∧
    statutoryStudyCircleEligible 4 5 10 = false ∧
    exhibitionIndemnityApplicationTimely 3 = true ∧
    exhibitionIndemnityApplicationTimely 2 = false ∧
    basicArtAssessmentReevalTimely 2 = true ∧
    basicArtAssessmentReevalTimely 3 = false ∧
    academyOfFinlandHasQuorum2025 true 8 4 = true ∧
    academyOfFinlandHasQuorum2025 true 8 3 = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Regulations.OpetusJaKulttuuriministerioSaadokset
