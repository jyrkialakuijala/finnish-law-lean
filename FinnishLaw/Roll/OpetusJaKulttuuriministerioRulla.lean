import FinnishLaw.Core.ProvenanceExpandedBK
import FinnishLaw.Core.ProvenanceExpandedBL
import FinnishLaw.Core.ProvenanceExpandedBM
import FinnishLaw.Core.ProvenanceExpandedBN
import FinnishLaw.Core.ProvenanceExpandedBO
import FinnishLaw.Core.ProvenanceExpandedBP
import FinnishLaw.Core.ProvenanceExpandedBQ
import FinnishLaw.Core.ProvenanceExpandedBR
import FinnishLaw.Core.Time

/-!
# Ministry of Education & Culture Statutory Roll Catalogue (166 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (166 catalogued statutes):
- Laki yliopistolain muuttamisesta annetun lain voimaanpanosta (942/2017): `/akn/fi/act/statute-consolidated/2017/942/fin@`
- Laki evankelis-luterilaisen kirkon työmarkkinalaitoksesta annetun lain kumoamisesta (1603/2015): `/akn/fi/act/statute-consolidated/2015/1603/fin@`
- Laki Mediakasvatus- ja kuvaohjelmakeskuksesta annetun lain kumoamisesta (675/2013): `/akn/fi/act/statute-consolidated/2013/675/fin@`
- Laki ammatillisesta opettajankoulutuksesta annetun lain kumoamisesta (488/2013): `/akn/fi/act/statute-consolidated/2013/488/fin@`
- Laki Venäjän ja Itä-Euroopan instituutin muuttamisesta säätiöksi (698/2012): `/akn/fi/act/statute-consolidated/2012/698/fin@20230323`
- Laki evankelis-luterilaisen kirkon vaakunoista annetun lain kumoamisesta (250/2012): `/akn/fi/act/statute-consolidated/2012/250/fin@`
-/

namespace FinnishLaw.Roll.OpetusJaKulttuuriministerioRulla

open FinnishLaw.Core

private def opetusJaKulttuuriministerioRullaStatutesPart1 : List StatuteId := [
  Statutes.varhaiskasvatuksen_neuvottelukunnast,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2023,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2022,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2022_1116,
  Statutes.suomalais_tanskalaisesta_kulttuurira,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2021,
  Statutes.paasysta_korkeampaan_koulutukseen,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2019,
  Statutes.yliopistolain_muuttamisesta_lain,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2017,
  Statutes.koulutustoimikuntajarjestelmasta_val,
  Statutes.paasysta_korkeampaan_koulutukseen_2016,
  Statutes.erikoislaakarin_erikoishammaslaakari,
  Statutes.evankelis_luterilaisen_kirkon_2015,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2015,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2014,
  Statutes.yliopistojen_maisteriohjelmista_opet,
  Statutes.paasysta_korkeampaan_koulutukseen_2013,
  Statutes.mediakasvatus_kuvaohjelmakeskuksesta_2013,
  Statutes.ammatillisesta_opettajankoulutuksest_2013,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2013,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2013_830,
  Statutes.venajan_ita_instituutin,
  Statutes.liikenneopettajankoulutuksesta_valti,
  Statutes.evankelis_luterilaisen_kirkon_2012,
  Statutes.kirkon_keskusrahastosta_lain_2012,
  Statutes.yliopistolain_muuttamisesta_lain_2012,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2012,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2012_1053,
  Statutes.opetus_kulttuuriministerion_ilmoitus_2012_1052,
  Statutes.sektoritutkimuksen_neuvottelukunnast,
  Statutes.yliopistojen_palvelukeskuksen_muutta,
  Statutes.korkeampaan_koulutukseen_paasysta,
  Statutes.opetusministerion_ilmoitus_kansainva,
  Statutes.opetusministerion_ilmoitus_dopingin,
  Statutes.opetusalan_koulutuskeskuksen_muuttam,
  Statutes.pohjoismaisesta_kulttuurirahastosta_2004,
  Statutes.pohjoismaisesta_kulttuurirahastosta_2004_69,
  Statutes.tieteellisista_keskuskirjastoista_va,
  Statutes.nuorisoneuvostosta_valtioneuvoston_p,
  Statutes.julistus_neljasta_kiitos,
  Statutes.ruotsin_kielen_tutkinnoista,
  Statutes.fysiikan_tutkimuslaitoksesta_kumoami,
  Statutes.kirkkolain_luvun_n,
  Statutes.julistus_neljasta_kiitos_2001,
  Statutes.opetuksen_tutkimuksen_kulttuurin,
  Statutes.elokuvan_tuotantotuesta_valtioneuvos,
  Statutes.ruumiiden_luovuttamisesta_anatomian,
  Statutes.ammatillisen_lisakoulutuksen_rahoitu_2000,
  Statutes.julistus_neljasta_kiitos_2000,
  Statutes.korkeakouluissa_suoritettujen_tutkin,
  Statutes.opettajankoulutuslain_kumoamisesta,
  Statutes.julistus_neljasta_kiitos_1999,
  Statutes.nuorisoasteen_koulutuksen_ammattikor,
  Statutes.evankelisluterilaisten_seurakuntien_1998,
  Statutes.julistus_neljasta_kiitos_1998,
  Statutes.koulutussuunnittelun_neuvottelukunna,
  Statutes.julistus_neljasta_kiitos_1997,
  Statutes.opetustointa_koskeviin_asetuksiin,
  Statutes.opetusministerion_paatos_tuomiokapit,
  Statutes.ammatillisten_oppilaitosten_korkeako,
  Statutes.kreikkalaiskatolisen_kirkkokunnan_se_1996,
  Statutes.saamelaisten_koulutusasiainneuvostos,
  Statutes.julistus_neljasta_kiitos_1996,
  Statutes.oppisopimuskoulutuksesta_lain_n,
  Statutes.elainlaaketieteellisen_korkeakoulun_1995,
  Statutes.oikeudesta_valokuvaan_lain,
  Statutes.opettajankoulutusasetuksen_saannoste,
  Statutes.peruskouluasetuksen_n_kumoamisesta,
  Statutes.julistus_neljasta_kiitos_1995,
  Statutes.elainlaaketieteellisesta_korkeakoulu_1994,
  Statutes.lastentarhanopettajaopistoista_lain_1994,
  Statutes.eta_n_sekakomitean,
  Statutes.opetus_kulttuuritoimen_rahoituksesta,
  Statutes.hotelli_ravintolaoppilaitoksista_n,
  Statutes.terveydenhuolto_oppilaitoksista_n,
  Statutes.maatalousalan_oppilaitoksista_n,
  Statutes.ammattioppilaitoksista_n_kumoamisest,
  Statutes.julistus_neljasta_kiitos_1994,
  Statutes.harjoittelukouluasetuksen_saannosten,
  Statutes.opetushallituksen_toimialaan_kuuluvi,
  Statutes.audiovisuaalisesta_keskuksesta_lain,
  Statutes.korkeakouluilta_tilatuista_tutkimuks,
  Statutes.jyvaskylan_yliopistossa_suoritettavi,
  Statutes.rauhan_konfliktintutkimuslaitoksesta_1993,
  Statutes.kirjailijoille_kaantajille_suoritett_1993,
  Statutes.antellin_kokoelmien_rahavarain_1993,
  Statutes.ammatillisten_oppilaitosten_oppilaid,
  Statutes.peruskoulua_korvaavasta_koulusta,
  Statutes.oulun_yliopistossa_suoritettavista,
  Statutes.julistus_neljasta_kiitos_1993,
  Statutes.korkeakouluopiskelijoiden_opintotuen_1992,
  Statutes.valtionarkiston_maakunta_arkistojen_1992,
  Statutes.kansanopistojen_valtionavusta_muutta,
  Statutes.ammatillisista_opettajankoulutuslait_1992,
  Statutes.peruskouluasetuksen_saannosten_kumoa,
  Statutes.lukioasetuksen_saannosten_kumoamises,
  Statutes.julistus_neljasta_kiitos_1992,
  Statutes.korkeakoulujen_professorin_apulaispr,
  Statutes.opetusministerion_hallinnonalan_virk_1991_1104
]

private def opetusJaKulttuuriministerioRullaStatutesPart2 : List StatuteId := [
  Statutes.jyvaskylan_yliopiston_virkojen_1991,
  Statutes.opetusministerion_hallinnonalan_virk_1991_677,
  Statutes.abo_akademin_kahden,
  Statutes.opetusministerion_hallinnonalan_eraa_1991,
  Statutes.elokuva_arkiston_eraan,
  Statutes.joensuun_yliopistosta_muuttamisesta,
  Statutes.kouluasiainneuvostosta_kumoamisesta,
  Statutes.ammatillisista_oppilaitoksista_lain,
  Statutes.kunnan_kouluhallinnosta_lain,
  Statutes.iltalukioasetuksen_muuttamisesta,
  Statutes.lukiolain_muuttamisesta,
  Statutes.ammatillisista_erityisoppilaitoksist_1991,
  Statutes.ammatillisista_erikoisoppilaitoksist_1991,
  Statutes.kouluhallituksesta_sen_alaisesta,
  Statutes.julistus_neljasta_kiitos_1991,
  Statutes.turun_tampereen_yliopistojen,
  Statutes.museoviraston_virkojen_perustamisest_1990,
  Statutes.helsingin_yliopiston_eraan_1990,
  Statutes.opetusministerion_hallinnonalan_virk_1990_562,
  Statutes.opetusministerion_hallinnonalan_virk_1990_499,
  Statutes.opetusministerion_hallinnonalan_virk_1990_645,
  Statutes.opetusministerion_hallinnonalan_virk_1990_354,
  Statutes.opetusministerion_hallinnonalan_virk_1990_117,
  Statutes.opetusministerion_hallinnonalan_virk_1990_981,
  Statutes.tampereen_yliopiston_eraan,
  Statutes.sibelius_akatemian_eraan,
  Statutes.korkeakoulujen_virkojen_opetusalan,
  Statutes.evankelis_luterilaisen_kirkon_1990,
  Statutes.evankelis_luterilaisen_kirkon_1990_1130,
  Statutes.julistus_neljasta_kiitos_1990,
  Statutes.helsingin_yliopiston_eraan_1989_489,
  Statutes.teknillisen_korkeakoulun_virkojen,
  Statutes.abo_akademi_nimisen_1989,
  Statutes.teknillisen_korkeakoulun_eraan_1989,
  Statutes.opetusministerion_hallinnonalan_virk_1989_672,
  Statutes.helsingin_yliopiston_kahden_1989,
  Statutes.video_muiden_kuvaohjelmien_1989,
  Statutes.lapin_korkeakoulun_eraan,
  Statutes.helsingin_kauppakorkeakoulun_eraan,
  Statutes.teknillisen_korkeakoulun_eraan_1989_593,
  Statutes.korkeakoulujen_virkojen_opetusalan_1989,
  Statutes.kouluhallinnon_virkojen_nimien,
  Statutes.arkistolaitoksen_virkojen_nimien,
  Statutes.museoviraston_virkojen_nimien,
  Statutes.ammatillisista_oppilaitoksista_lain_1989,
  Statutes.elokuvien_tarkastuksen_toimittamises_1989,
  Statutes.elokuva_arkistosta_lain_1989,
  Statutes.peruskoululain_n_momentin,
  Statutes.lukiolain_n_momentin,
  Statutes.julistus_neljasta_kiitos_1989,
  Statutes.mielipidelehtien_tukemiseen_osoitetu,
  Statutes.uskonnollisten_lehtien_tukemiseen,
  Statutes.ammatillisen_peruskoulutuksen_valiai,
  Statutes.ammattikasvatushallituksen_alaisten_1988,
  Statutes.jyvaskylan_joensuun_oulun,
  Statutes.opetusministerion_hallinnonalan_virk_1988_1155,
  Statutes.tampereen_yliopiston_terveyshuollon,
  Statutes.turun_yliopiston_klassillisen,
  Statutes.eraan_tampereen_yliopiston,
  Statutes.opintotukikeskuksen_virkojen_nimien,
  Statutes.korkeakoulujen_virkojen_muuttamisest,
  Statutes.kouluhallituksen_virkojen_nimien,
  Statutes.julistus_neljasta_kiitos_1988,
  Statutes.elokuvien_tarkastuksen_toimittamises_1987,
  Statutes.korkeakouluilta_tilatuista_tutkimuks_1986,
  Statutes.eraan_viran_opetusalan
]

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (166 statutes). -/
def opetusJaKulttuuriministerioRullaStatutes : List StatuteId :=
  opetusJaKulttuuriministerioRullaStatutesPart1 ++ opetusJaKulttuuriministerioRullaStatutesPart2

private theorem opetusJaKulttuuriministerioRullaStatutes_length : opetusJaKulttuuriministerioRullaStatutes.length = 166 := by
  simp only [opetusJaKulttuuriministerioRullaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex lifecycles for flagship OKM acts in this roll:
    - Universities Act Amendment Implementation (942/2017): issued 19.12.2017, eff. 27.12.2017
    - Church Labour Market Institution Repeal Act (1603/2015): issued 30.12.2015, eff. 1.1.2016
    - Russia & East Europe Institute Foundation Act (698/2012): issued 30.11.2012, eff. 1.1.2013 -/
inductive OKMRullaInstrument where
  | universitiesImpl2017
  | churchLabourInstRepeal2015
  | eastEuropeInstitute2012
  deriving DecidableEq, Repr

def okmRullaStatute : OKMRullaInstrument → StatuteId
  | .universitiesImpl2017 => Statutes.yliopistolain_muuttamisesta_lain
  | .churchLabourInstRepeal2015 => Statutes.evankelis_luterilaisen_kirkon_2015
  | .eastEuropeInstitute2012 => Statutes.venajan_ita_instituutin

def okmRullaLifecycle : OKMRullaInstrument → StatuteLifecycle
  | .universitiesImpl2017 => {
      enactedOn := { year := 2017, month := 12, day := 19 }
      inForce := { validFrom := { year := 2017, month := 12, day := 27 }, validTo := none }
    }
  | .churchLabourInstRepeal2015 => {
      enactedOn := { year := 2015, month := 12, day := 30 }
      inForce := { validFrom := { year := 2016, month := 1, day := 1 }, validTo := none }
    }
  | .eastEuropeInstitute2012 => {
      enactedOn := { year := 2012, month := 11, day := 30 }
      inForce := { validFrom := { year := 2013, month := 1, day := 1 }, validTo := none }
    }

def isOKMRullaInForceOn (inst : OKMRullaInstrument) (d : Date) : Bool :=
  (okmRullaLifecycle inst).inForce.contains d

theorem okm_rulla_rules_and_registry :
    opetusJaKulttuuriministerioRullaStatutes.length = 166 ∧
    (okmRullaStatute .universitiesImpl2017).rank = .actOfParliament ∧
    isOKMRullaInForceOn .universitiesImpl2017 { year := 2017, month := 12, day := 27 } = true ∧
    isOKMRullaInForceOn .churchLabourInstRepeal2015 { year := 2015, month := 12, day := 31 } = false := by
  exact ⟨opetusJaKulttuuriministerioRullaStatutes_length, rfl, by decide, by decide⟩

end FinnishLaw.Roll.OpetusJaKulttuuriministerioRulla
