import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of Education and Culture Decree Expansion (53 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 53 live consolidated decrees):
- Valtioneuvoston asetus perusopetuksen jälkeisen koulutuksen valtakunnallisesta hakumenettelystä (834/2021): `/akn/fi/act/statute-consolidated/2021/834/fin@20211229`
- Valtioneuvoston asetus nuorisotyöstä ja -politiikasta (211/2017): `/akn/fi/act/statute-consolidated/2017/211/fin@20250967`
- Valtioneuvoston asetus liikunnan edistämisestä (550/2015): `/akn/fi/act/statute-consolidated/2015/550/fin@20260941`
- Valtioneuvoston asetus yliopistoista (770/2009): `/akn/fi/act/statute-consolidated/2009/770/fin@20240159`
- Valtioneuvoston asetus Helsingin eurooppalaisesta koulusta (15/2008): `/akn/fi/act/statute-consolidated/2008/15/fin@`
- Valtioneuvoston asetus auktorisoiduista kääntäjistä (1232/2007): `/akn/fi/act/statute-consolidated/2007/1232/fin@`
- Valtioneuvoston asetus suomen ja ruotsin kielen taidon osoittamisesta valtionhallinnossa (481/2003): `/akn/fi/act/statute-consolidated/2003/481/fin@20260475`
- Opetusministeriön asetus eräiden oppilailta ja opiskelijoilta perittävien maksujen perusteista (1323/2001): `/akn/fi/act/statute-consolidated/2001/1323/fin@20211001`
-/

namespace FinnishLaw.Decrees.OpetusJaKulttuuriministerioAsetukset

open FinnishLaw.Core

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (53 decrees). -/
def opetusJaKulttuuriministerioAsetuksetStatutes : List StatuteId := [
  Statutes.perusopetuksen_jalkeisen_koulutuksen,
  Statutes.nuorisotyosta_politiikasta,
  Statutes.liikunnan_edistamisesta,
  Statutes.yliopistoista,
  Statutes.helsingin_eurooppalaisesta_koulusta,
  Statutes.auktorisoiduista_kaantajista,
  Statutes.ruotsin_kielen_taidon,
  Statutes.opetusministerion_oppilailta_opiskel,
  Statutes.oppilaitosten_paivakotien_sisailma,
  Statutes.venajan_ita_instituutista,
  Statutes.opiskelijaksi_ottamisen_perusteista,
  Statutes.elokuvatarkastamosta,
  Statutes.kansallisgalleriasta,
  Statutes.kansallisesta_koulutuksen_arviointik,
  Statutes.elinikaisen_oppimisen_neuvostosta,
  Statutes.unesco_toimikunnasta,
  Statutes.ylioppilastutkinnosta,
  Statutes.mediakasvatus_kuvaohjelmakeskuksesta,
  Statutes.korkeakoulujen_arviointineuvostosta,
  Statutes.liikuntakulttuurin_urheilun_ansioris,
  Statutes.opetusministerion_opetushallituksen,
  Statutes.yleisista_kielitutkinnoista,
  Statutes.ammatillisesta_opettajankoulutuksest,
  Statutes.taide_kulttuuriviraston_kuvaohjelmal,
  Statutes.opetushallituksen_sen_erillisyksikoi,
  Statutes.ammatteja_koskevan_saantelyn,
  Statutes.museoviraston_suoritteiden_maksullis,
  Statutes.korkeakoulujen_yhteishausta,
  Statutes.tekijanoikeuden_yhteishallinnoinnin,
  Statutes.saamenkieliseen_saamen_kielen,
  Statutes.opetusministerion_opetus_kirjastotoi,
  Statutes.kansainvalisen_liikkuvuuden_yhteisty,
  Statutes.ammatilliseen_aikuiskoulutukseen_myo,
  Statutes.museoviraston_suoritteiden_maksullis_2025,
  Statutes.ulkomailla_jarjestettavan_yksityisen,
  Statutes.oikeustulkkirekisterista,
  Statutes.ammattikorkeakoulujen_toiminnasta_pe,
  Statutes.orpoteosten_kayttamisesta_2014,
  Statutes.oppilaitosten_johtokunnista,
  Statutes.yliopistojen_toiminnassa_perittavist,
  Statutes.opetusministerion_vieraskielisten_sa,
  Statutes.helsingin_eurooppalaisen_koulun,
  Statutes.museoista,
  Statutes.ammatilliseen_aikuiskoulutukseen_myo_2002,
  Statutes.taideteostoimikunnasta,
  Statutes.kansallisarkiston_suoritteiden_maksu,
  Statutes.korkeakouluopiskelijoiden_ruokailun,
  Statutes.varhaiskasvatuksesta,
  Statutes.ylimaaraisen_taiteilijaelakkeen_peru,
  Statutes.ylimaaraisista_taiteilijaelakkeista,
  Statutes.kuvaohjelmalautakunnasta,
  Statutes.opetusministerion_opintojen_tuottama,
  Statutes.ammattipatevyyden_tunnustamisessa_ed
]

/-- Valtioneuvoston asetus perusopetuksen jälkeisen koulutuksen valtakunnallisesta
    hakumenettelystä (834/2021) 9 §: An applicant in the national joint application after basic
    education may list at most 7 study preferences. -/
def jointPostBasicApplicationChoicesValid (numPreferences : Nat) : Bool :=
  decide (1 ≤ numPreferences ∧ numPreferences ≤ 7)

/-- Valtioneuvoston asetus auktorisoiduista kääntäjistä (1232/2007) 1 §:
    University degree track for authorised translator eligibility requires at least 6 ECTS credits
    of authorised-translation studies. -/
def authorisedTranslatorStudiesMet (ectsCredits : Nat) : Bool :=
  decide (ectsCredits ≥ 6)

/-- Opetusministeriön asetus oppilailta ja opiskelijoilta perittävien maksujen perusteista
    ulkomailla toimivissa perusopetusta ja lukiokoulutusta järjestävissä kouluissa (1323/2001)
    2–3 §: Annual tuition fee cap is 2,420 € (standard) and 2,900 € (Spanish Finnish upper
    secondary school). -/
def abroadFinnishSchoolTuitionCapCents (isSpanishUpperSecondary : Bool) : NatCents :=
  if isSpanishUpperSecondary then euros 2900 else euros 2420

/-- Valtioneuvoston asetus yliopistoista (770/2009) 3 §:
    External (non-student-union) members of a student union's financial administration body may
    constitute at most 50 % of the body. -/
def studentUnionFinanceBodyExternalCapMet (externalMembers totalMembers : Nat) : Bool :=
  decide (externalMembers * 2 ≤ totalMembers)

theorem okm_asetukset_rules_and_registry :
    opetusJaKulttuuriministerioAsetuksetStatutes.length = 53 ∧
    jointPostBasicApplicationChoicesValid 7 = true ∧
    jointPostBasicApplicationChoicesValid 8 = false ∧
    authorisedTranslatorStudiesMet 6 = true ∧
    authorisedTranslatorStudiesMet 5 = false ∧
    abroadFinnishSchoolTuitionCapCents false = euros 2420 ∧
    abroadFinnishSchoolTuitionCapCents true = euros 2900 ∧
    studentUnionFinanceBodyExternalCapMet 4 8 = true ∧
    studentUnionFinanceBodyExternalCapMet 5 8 = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Decrees.OpetusJaKulttuuriministerioAsetukset
