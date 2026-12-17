import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of Education & Culture Statute-Book Expansion (161 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 161 live consolidated statutes):
- Asetus eräistä ammattikorkeakouluopintoja koskevan lainsäädännön toimeenpanoon liittyvistä järjestelyistä (259/1995): `/akn/fi/act/statute-consolidated/1995/259/fin@`
- Asetus Teknillisestä korkeakoulusta (1420/1995): `/akn/fi/act/statute-consolidated/1995/1420/fin@`
- Asetus Turun kauppakorkeakoulusta (1065/1995): `/akn/fi/act/statute-consolidated/1995/1065/fin@`
- Asetus Tampereen yliopistosta (1085/1995): `/akn/fi/act/statute-consolidated/1995/1085/fin@`
- Asetus taideteollisesta korkeakoulusta (833/1995): `/akn/fi/act/statute-consolidated/1995/833/fin@`
- Asetus tekijänoikeuslain soveltamisesta eräissä tapauksissa Euroopan talousalueeseen kuuluvista valtioista peräisin oleviin suojan kohteisiin (575/1995): `/akn/fi/act/statute-consolidated/1995/575/fin@`
- Asetus musiikkioppilaitoksista (880/1995): `/akn/fi/act/statute-consolidated/1995/880/fin@`
- Laki eräiden valtion ammatillisten oppilaitosten kiinteistöjen luovuttamisesta kunnalle tai kuntayhtymälle (1334/1995): `/akn/fi/act/statute-consolidated/1995/1334/fin@`
-/

namespace FinnishLaw.StatuteBook.OpetusJaKulttuuriministerioLakikirja

open FinnishLaw.Core

private def opetusJaKulttuuriministerioLakikirjaStatutesPart1 : List StatuteId := [
  Statutes.ammattikorkeakouluopintoja_koskevan,
  Statutes.teknillisesta_korkeakoulusta,
  Statutes.turun_kauppakorkeakoulusta,
  Statutes.tampereen_yliopistosta,
  Statutes.taideteollisesta_korkeakoulusta,
  Statutes.tekijanoikeuslain_eraissa_tapauksiss,
  Statutes.musiikkioppilaitoksista,
  Statutes.ammatillisten_oppilaitosten_kiinteis_1995,
  Statutes.ammatillisten_oppilaitosten_kiinteis_1995_917,
  Statutes.akatemiasta_1994,
  Statutes.aikuislukioasetus,
  Statutes.opintotuen_muutoksenhakulautakunnast,
  Statutes.ammattitutkintoasetus,
  Statutes.oulun_yliopistosta,
  Statutes.lappeenrannan_teknillisesta_korkeako,
  Statutes.poikkeuksista_ammatillisia_oppilaito,
  Statutes.ammatillisten_oppilaitosten_kiinteis_1994,
  Statutes.ammatillisten_oppilaitosten_kiinteis_1994_329,
  Statutes.opetus_kulttuuritoimen_vuoden,
  Statutes.kotimaisten_kielten_tutkimuskeskukse,
  Statutes.valtionosuutta_saavista_kansanopisto,
  Statutes.saamelaisalueen_koulutuskeskuksesta_1993,
  Statutes.joensuun_yliopistosta,
  Statutes.akatemiasta_1993,
  Statutes.ammatillisten_oppilaitosten_luovutta,
  Statutes.opetus_kulttuuritoimen_vuoden_1993,
  Statutes.kiinteiston_luovuttamisesta_ferenda,
  Statutes.teatterikorkeakoulusta,
  Statutes.kansalaisopistoasetus,
  Statutes.valtionosuutta_saavista_liikunnan,
  Statutes.tampereen_teknillisesta_korkeakoulus,
  Statutes.turun_yliopistosta,
  Statutes.kirjastoasetus,
  Statutes.opintotuen_hallinnosta,
  Statutes.ammatillisesta_aikuiskoulutuksesta,
  Statutes.opintotuen_muutoksenhakulautakunnast_1992,
  Statutes.poikkeuksista_ammatillisia_oppilaito_1992,
  Statutes.korkeakouluopiskelijoiden_opintotues,
  Statutes.laskentatoimen_erityisesti_rahoitust,
  Statutes.hoitotieteen_professorin_viran,
  Statutes.opetusministerion_virkojen_perustami,
  Statutes.arkistolaitoksen_virkojen_perustamis,
  Statutes.korkeakoulujen_virkojen_perustamises,
  Statutes.museoviraston_virkojen_perustamisest,
  Statutes.opetusministerion_hallinnonalan_virk,
  Statutes.yhteisista_opettajista,
  Statutes.taiteen_perusopetuksesta_1992,
  Statutes.hoitotieteen_professorin_viran_1992,
  Statutes.korkeakoulujen_opetuksesta_opiskelij,
  Statutes.taiteen_edistamisen_jarjestelysta,
  Statutes.helsingin_yliopistosta,
  Statutes.abo_akademista,
  Statutes.vaasan_yliopistosta,
  Statutes.lapin_yliopistosta,
  Statutes.korkeakoulun_professorin_apulaisprof,
  Statutes.helsingin_yliopiston_svenska,
  Statutes.opintokeskusten_valtionavusta,
  Statutes.tietotekniikan_professorin_viran,
  Statutes.sahkonkayttotekniikan_professorin_vi,
  Statutes.palvelujen_markkinoinnin_professorin,
  Statutes.opetusministerion_sen_hallinnonalan,
  Statutes.taloushistorian_varsinaisen_professo,
  Statutes.kansainvalisten_suhteiden_professori,
  Statutes.metallurgian_professorin_viran,
  Statutes.opetusministerion_hallinnonalan_virk_1991,
  Statutes.opetusministerion_hallinnonalan_virk_1991_184,
  Statutes.kolmen_professorin_viran,
  Statutes.arkistolaitoksen_virkojen_perustamis_1991,
  Statutes.opetusministerion_hallinnonalan_virk_1991_1103,
  Statutes.heinolan_kurssikeskuksen_virkojen,
  Statutes.museoviraston_virkojen_perustamisest_1991,
  Statutes.soveltavan_kemian_professorin,
  Statutes.opetusministerion_hallinnonalan_virk_1991_1726,
  Statutes.ruotsinkielisen_korkeakouluopetuksen,
  Statutes.opintotukikeskuksen_eraan_viran,
  Statutes.korkeakoulujen_virkojen_perustamises_1991,
  Statutes.opetusministerion_hallinnonalan_virk_1991_927,
  Statutes.kiinteistovaihdosta_rovaniemen_kaupu,
  Statutes.aluevaihdosta_helsingin_kaupungin_1991,
  Statutes.tutkimuseettisesta_neuvottelukunnast
]

private def opetusJaKulttuuriministerioLakikirjaStatutesPart2 : List StatuteId := [
  Statutes.ammatillisista_aikuiskoulutuskeskuks,
  Statutes.ammatillisista_opettajankoulutuslait,
  Statutes.taidemuseosta_1990,
  Statutes.ammatillisten_kurssikeskusten_muuttu,
  Statutes.koulutussopimuksen_perusteella_tyona,
  Statutes.taidemuseon_suoritteista_perittavist,
  Statutes.hameenlinnan_ammatillisen_opettajako,
  Statutes.tietotekniikan_apulaisprofessorin_vi,
  Statutes.yleislaaketieteen_apulaisprofessorin,
  Statutes.yrityshallinnon_professorin_viran,
  Statutes.ammatillisten_oppilaitosten_ruotsink,
  Statutes.sosiaali_terveydenhuollon_koulutukse,
  Statutes.helsingin_yliopiston_eraaseen,
  Statutes.opetusministerion_sen_hallinnonalan_1990,
  Statutes.opetusministerion_hallinnonalan_virk_1990,
  Statutes.polymeerikemian_apulaisprofessorin_v,
  Statutes.opetusministerion_hallinnonalan_virk_1990_1384,
  Statutes.helsingin_yliopiston_eraan,
  Statutes.arkistolaitoksen_virkojen_perustamis_1990,
  Statutes.korkeakoulujen_virkojen_perustamises_1990,
  Statutes.opetusministerion_hallinnonalan_virk_1990_768,
  Statutes.opetusministerion_hallinnonalan_virk_1990_89,
  Statutes.helsingin_yliopiston_virkojen,
  Statutes.opetusministerion_virkojen_siirtamis,
  Statutes.taidemuseon_virkojen_perustamisesta,
  Statutes.lisenssivirastolle_suoritettavista_m,
  Statutes.helsingin_yliopiston_kahden,
  Statutes.ammatillisista_erityisoppilaitoksist,
  Statutes.elainlaaketieteellisesta_korkeakoulu,
  Statutes.kuvataideakatemian_virkojen_perustam,
  Statutes.kliinisen_farmakologian_toksikologia,
  Statutes.taidehistorian_apulaisprofessorin_vi,
  Statutes.tietoliikennejarjestelmien_professor,
  Statutes.laskentatoimen_apulaisprofessorin_vi,
  Statutes.kotimaisten_kielten_tutkimuskeskukse_1989,
  Statutes.opetusministerion_sen_hallinnonalan_1989,
  Statutes.kotimaisten_kielten_tutkimuskeskukse_1989_510,
  Statutes.yleislaaketieteen_varsinaisen_profes,
  Statutes.opetusministerion_hallinnonalan_virk_1989,
  Statutes.helsingin_yliopiston_virkojen_1989,
  Statutes.kouluhallituksen_virkojen_perustamis,
  Statutes.kouluhallinnon_virkojen_perustamises,
  Statutes.korkeakoulujen_virkojen_perustamises_1989,
  Statutes.opetusministerion_hallinnonalan_virk_1989_671,
  Statutes.museoiden_valtionosuuksista_avustuks,
  Statutes.varastokirjaston_virkojen_perustamis,
  Statutes.lakkautettujen_seurakuntien_keskusar,
  Statutes.helsingin_yliopiston_eraan_1989,
  Statutes.kuopion_yliopistosta,
  Statutes.ortodoksisesta_seminaarista,
  Statutes.kouluhallituksesta,
  Statutes.jyvaskylan_yliopistosta,
  Statutes.ammattikasvatushallinnon_koulutuskes,
  Statutes.poikkeuksista_ammatillisten_oppilait,
  Statutes.automaatiotekniikan_professorin_vira,
  Statutes.tietotekniikan_professorin_viran_1988,
  Statutes.opetusministerion_hallinnonalan_virk_1988,
  Statutes.lastenneurologian_varsinaisen_profes,
  Statutes.opetusministerion_sen_hallinnonaloje,
  Statutes.opetusministerion_hallinnonalan_virk_1988_1331,
  Statutes.helsingin_yliopiston_virkojen_1988,
  Statutes.kouluhallituksen_virkojen_perustamis_1988,
  Statutes.opetusministerion_hallinnonalan_virk_1988_675,
  Statutes.korkeakoulujen_virkojen_perustamises_1988,
  Statutes.tampereen_teknillisen_korkeakoulun,
  Statutes.opetusministerion_hallinnonalan_virk_1988_673,
  Statutes.opetusministerion_hallinnonalan_virk_1988_674,
  Statutes.virkojen_siirtamisesta_oulun,
  Statutes.joensuun_yliopiston_virkajarjestelyi,
  Statutes.arkistolaitoksen_virkajarjestelyista,
  Statutes.eraan_viran_perustamisesta_1988,
  Statutes.helsingin_yliopiston_maatalous,
  Statutes.musiikkioppilaitosasetus,
  Statutes.ammatillisista_erikoisoppilaitoksist,
  Statutes.video_muiden_kuvaohjelmien,
  Statutes.ammatillisten_oppilaitosten_rahoituk,
  Statutes.nuorisotyoasetus,
  Statutes.kuvataideakatemiasta,
  Statutes.kansanopistojen_valtionavusta,
  Statutes.merenkulkualan_koulutuskeskuksesta
]

private def opetusJaKulttuuriministerioLakikirjaStatutesPart3 : List StatuteId := [
  Statutes.geeniteknologian_laitoksen_johtajan
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (161 statutes). -/
def opetusJaKulttuuriministerioLakikirjaStatutes : List StatuteId :=
  opetusJaKulttuuriministerioLakikirjaStatutesPart1 ++ opetusJaKulttuuriministerioLakikirjaStatutesPart2 ++ opetusJaKulttuuriministerioLakikirjaStatutesPart3

/-- Verbatim Finlex entry-into-force dates for flagship OKM university & copyright decrees:
    - Helsinki University of Technology (TKK) Decree (1420/1995): 1.8.1996
    - University of Tampere Decree (1085/1995): 1.1.1996
    - University of Art and Design Helsinki (TAIK) Decree (833/1995): 1.8.1995
    - EEA Copyright Application Decree (575/1995): 1.5.1995 -/
inductive OKMLakikirjaInstrument where
  | tkkUniversityDecree1995
  | tampereUniversityDecree1995
  | taikUniversityDecree1995
  | eeaCopyrightDecree1995
  deriving DecidableEq, Repr

def okmLakikirjaStatute : OKMLakikirjaInstrument → StatuteId
  | .tkkUniversityDecree1995 => Statutes.teknillisesta_korkeakoulusta
  | .tampereUniversityDecree1995 => Statutes.tampereen_yliopistosta
  | .taikUniversityDecree1995 => Statutes.taideteollisesta_korkeakoulusta
  | .eeaCopyrightDecree1995 => Statutes.tekijanoikeuslain_eraissa_tapauksiss

def okmLakikirjaEntryDate : OKMLakikirjaInstrument → Date
  | .tkkUniversityDecree1995 => { year := 1996, month := 8, day := 1 }
  | .tampereUniversityDecree1995 => { year := 1996, month := 1, day := 1 }
  | .taikUniversityDecree1995 => { year := 1995, month := 8, day := 1 }
  | .eeaCopyrightDecree1995 => { year := 1995, month := 5, day := 1 }

def isOKMLakikirjaInForceOn (inst : OKMLakikirjaInstrument) (d : Date) : Bool :=
  decide (okmLakikirjaEntryDate inst ≤ d)

theorem okm_lakikirja_rules_and_registry :
    opetusJaKulttuuriministerioLakikirjaStatutes.length = 161 ∧
    (okmLakikirjaStatute .tkkUniversityDecree1995).sdkNumber = "1420" ∧
    isOKMLakikirjaInForceOn .eeaCopyrightDecree1995 { year := 1995, month := 5, day := 1 } = true ∧
    isOKMLakikirjaInForceOn .tkkUniversityDecree1995 { year := 1996, month := 7, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [opetusJaKulttuuriministerioLakikirjaStatutes, List.length_append]
  rfl

end FinnishLaw.StatuteBook.OpetusJaKulttuuriministerioLakikirja
