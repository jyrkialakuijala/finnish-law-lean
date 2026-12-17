import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of Education & Culture Historical Registry Expansion (245 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 245 live consolidated statutes):
- Asetus valtion oppikoulujen opettajanvirkojen ja -toimien täyttämisestä eräissä tapauksissa (777/1974): `/akn/fi/act/statute-consolidated/1974/777/fin@`
- Asetus pohjoismaiden terveydenhoitokorkeakoulua koskevan sopimuksen voimassaoloajan jatkamisesta (341/1974): `/akn/fi/act/statute-consolidated/1974/341/fin@`
- Laki eräistä ruotsinkielisen opettajakoulutuksen uudelleenjärjestelyyn liittyvistä toimenpiteistä (519/1974): `/akn/fi/act/statute-consolidated/1974/519/fin@`
- Asetus Helsingin yliopiston eräiden virkojen ja toimien lakkauttamisesta ja perustamisesta (221/1974): `/akn/fi/act/statute-consolidated/1974/221/fin@`
- Asetus Helsingin ja Turun väliaikaisten opettajakorkeakoulujen lakkauttamisesta (431/1974): `/akn/fi/act/statute-consolidated/1974/431/fin@`
- Asetus Vasa svenska aftonläroverk -nimisen iltaoppikoulun perustamisesta (653/1974): `/akn/fi/act/statute-consolidated/1974/653/fin@`
- Asetus Tampereen yliopiston eräiden virkojen ja toimien perustamisesta (463/1974): `/akn/fi/act/statute-consolidated/1974/463/fin@`
- Asetus eräiden virkojen perustamisesta Helsingin yliopiston kirjastoon (129/1974): `/akn/fi/act/statute-consolidated/1974/129/fin@`
-/

namespace FinnishLaw.Registry.OpetusJaKulttuuriministerioRekisteri

open FinnishLaw.Core

private def opetusJaKulttuuriministerioRekisteriStatutesPart1 : List StatuteId := [
  Statutes.oppikoulujen_opettajanvirkojen_toimi,
  Statutes.pohjoismaiden_terveydenhoitokorkeako_1974,
  Statutes.ruotsinkielisen_opettajakoulutuksen,
  Statutes.helsingin_yliopiston_virkojen_1974,
  Statutes.helsingin_turun_valiaikaisten,
  Statutes.vasa_svenska_aftonlaroverk_1974,
  Statutes.tampereen_yliopiston_virkojen,
  Statutes.virkojen_perustamisesta_helsingin_1974,
  Statutes.talonmies_lammittajan_toimen,
  Statutes.kuopion_korkeakoulun_eraan_1974,
  Statutes.helsingin_yliopiston_virkojen_1974_692,
  Statutes.kuopion_turun_kuurojenkoulujen,
  Statutes.harjoittelukoulun_perustamisesta_vaa,
  Statutes.oppikoulujen_lakkauttamisesta,
  Statutes.korkeakoulujen_virkojen_lakkauttamis_1973,
  Statutes.opetusministerion_sen_alaisten_1973,
  Statutes.ruotsinkieliseen_erityisopettajan_tu,
  Statutes.jyvaskylan_yliopiston_joensuun,
  Statutes.korkeakoulujen_virkojen_toimien_1973,
  Statutes.tanskan_norjan_ruotsin_1973,
  Statutes.bulgarian_kanssa_yhteistyosta,
  Statutes.jugoslavian_kanssa_yhteistyosta_1973,
  Statutes.puolan_kanssa_yhteistyosta_1973,
  Statutes.joensuun_korkeakouluun_kuuluvan,
  Statutes.haltuun_siirtyvan_helsingin,
  Statutes.opetusministerion_alaisten_hallinnon_1973,
  Statutes.savonlinnan_seminaarin_lakkautetun,
  Statutes.helsingin_tyttokoulun_helsingin,
  Statutes.lehtorin_virkojen_perustamisesta,
  Statutes.helsingin_yliopiston_virkojen_1973,
  Statutes.taideteollisen_korkeakoulun_virkojen,
  Statutes.ylijohtajan_viran_perustamisesta,
  Statutes.heinolan_kurssikeskuksesta,
  Statutes.tampereen_teknillisen_korkeakoulun_1972,
  Statutes.korkeakouluneuvostosta,
  Statutes.oppikoulun_kouluneuvoston_jasenten,
  Statutes.peruskoulun_viranhaltijain_palkkauks,
  Statutes.opetusministerion_sen_alaisten_1972,
  Statutes.helsingin_yliopiston_virkojen_1972,
  Statutes.oppikoulun_kouluneuvostosta,
  Statutes.lakkautetun_oppikoulun_henkilokunnan,
  Statutes.museoviraston_perustamiseen_liittyvi,
  Statutes.s_jyvaskylan_yliopiston,
  Statutes.s_jyvaskylan_yliopiston_1972,
  Statutes.teknillisten_korkeakoulujen_virkojen,
  Statutes.oulun_yliopiston_lehtorin,
  Statutes.kuopion_korkeakoulun_virkojen_1972,
  Statutes.peruskoulun_aineenopettajan_viran,
  Statutes.kunnallisista_kuulovammaisten_koului,
  Statutes.helsingin_yliopiston_voimistelulaito,
  Statutes.kunnan_peruskouluksi_muutetun,
  Statutes.kristiinan_yhteislyseon_keskikouluas,
  Statutes.etela_hameen_keskusammattikoulun,
  Statutes.joensuun_korkeakoulun_virkojen_1972,
  Statutes.abo_svenska_samskola,
  Statutes.oulun_yliopiston_virkojen,
  Statutes.jyvaskylan_yliopiston_virkojen,
  Statutes.helsingin_kuopion_sokeainkoulujen,
  Statutes.jyvaskylan_nakovammaisten_koulun,
  Statutes.taiteilijaprofessorin_viran_perustam,
  Statutes.oulun_yliopistolle_suoritettavista,
  Statutes.opetusministerion_sen_alaisten_1971,
  Statutes.valiaikaisesta_poikkeuksesta_kansako,
  Statutes.helsingin_yliopiston_virkojen_1971,
  Statutes.kahden_professorin_viran,
  Statutes.opiskelijain_valitsemisesta_korkeako,
  Statutes.oulun_yliopiston_virkojen_1971,
  Statutes.vaestonsuojelukoulun_johtajan_viran,
  Statutes.virkojen_perustamisesta_joensuun,
  Statutes.ammattikoulukodin_lakkauttamisesta,
  Statutes.norjan_ruotsin_tanskan_1971,
  Statutes.svenska_klassiska_lyceum,
  Statutes.opetusministerion_sen_alaisten_1971_543,
  Statutes.kulttuuriyhteistyosta_islannin_norja,
  Statutes.vakuutus_vahingonkorvausoikeuden_kii,
  Statutes.kansakoululaitoksen_viranhaltijain_e,
  Statutes.helsingin_yliopiston_maatalous_1971,
  Statutes.valiaikaisista_poikkeuksesta_kansako,
  Statutes.valiaikaisesta_poikkeuksesta_oppikou,
  Statutes.teknillisten_korkeakoulujen_lukukaus
]

private def opetusJaKulttuuriministerioRekisteriStatutesPart2 : List StatuteId := [
  Statutes.helsingin_yliopiston_kaytannollisen,
  Statutes.oulun_yliopiston_lehtorin_1971,
  Statutes.helsingin_yliopiston_sisatautiopin,
  Statutes.jyvaskylan_yliopiston_virkojen_1971,
  Statutes.helsingin_yliopiston_maantieteen,
  Statutes.vanhemman_hallitussihteerin_viran,
  Statutes.helsingin_yliopiston_sovelletun,
  Statutes.kasvatusopin_virkatutkinnon_suoritta,
  Statutes.kuoreveden_yhteiskoulun_ottamisesta,
  Statutes.jyvaskylan_iltaoppikoulun_perustamis,
  Statutes.oppikoulujen_oppimaarista,
  Statutes.peruskoulun_luokanopettajan_valmistu,
  Statutes.virkojen_toimien_perustamisesta_1970,
  Statutes.valiaikaisesta_poikkeuksesta_kansako_1970,
  Statutes.kouluhallituksen_alaisen_piirihallin,
  Statutes.keskikoulun_oppimaaraan_perustuvasta,
  Statutes.helsingin_yliopiston_virkojen_1970,
  Statutes.helsingin_yliopiston_hallinnon,
  Statutes.kansakoulunopettajaseminaarien_virko,
  Statutes.virkojen_perustamisesta_oulun,
  Statutes.kansakoulun_luokkien_enimmaisoppilas,
  Statutes.jyvaskylan_kuulovikaisten_koulusta,
  Statutes.kansakoulunopettajaseminaarien_lakka,
  Statutes.helsingin_yliopiston_virkojen_1970_165,
  Statutes.jyvaskylan_yliopiston_virkojen_1970,
  Statutes.nykarleby_samskola_nimisen,
  Statutes.iltaoppikoulun_virkojen_lakkauttamis,
  Statutes.ostenson_koulukodin_apulaisjohtajan,
  Statutes.oppikouluja_jarjestelyista,
  Statutes.iltaoppikoulun_vakinaistamisesta,
  Statutes.seinajoen_iltaoppikoulun_perustamise,
  Statutes.eraissa_ammattiin_valmistavissa,
  Statutes.koulutoimen_johtajista_sihteereista,
  Statutes.professorin_viran_perustamisesta,
  Statutes.professorin_viran_perustamisesta_1969,
  Statutes.uusien_oppilaiden_ottamisesta,
  Statutes.opetusministerion_sen_alaisten_1969,
  Statutes.opetusministerion_sen_alaisten_1969_917,
  Statutes.kansakoulunopettajaseminaarien_lakka_1969,
  Statutes.kouluhallituksen_virkojen_toimien,
  Statutes.jyvaskylan_yliopiston_virkojen_1969,
  Statutes.oulun_yliopiston_virkojen_1969,
  Statutes.helsingin_yliopiston_virkojen_1969,
  Statutes.tasavallan_sosialististen_neuvostota,
  Statutes.oulun_yliopiston_opettajainvalmistus,
  Statutes.ammattiopintojen_avustuslain_mukaist,
  Statutes.pohjoismaisesta_kulttuurirahastosta_1969,
  Statutes.ylitarkastajan_viran_perustamisesta,
  Statutes.helsingin_suomalaisen_yhteiskoulun,
  Statutes.iltaoppikouluista_oppikoulujen_iltal,
  Statutes.uusien_oppilaiden_ottamisesta_1968,
  Statutes.virkojen_toimien_perustamisesta_1968_138,
  Statutes.hallintojohtajan_viran_perustamisest,
  Statutes.asioiden_ratkaisemisesta_opetusminis,
  Statutes.helsingin_yliopistolle_suoritettavis,
  Statutes.virkojen_perustamisesta_oulun_1968,
  Statutes.kansakoululaitoksen_perhe_elakkeista,
  Statutes.svenska_lyceum_i,
  Statutes.ylemman_palkkaluokan_fonetiikan,
  Statutes.unkarin_valilla_tehdyn,
  Statutes.laakintohallituksen_sairaanhoitajako,
  Statutes.tietojenkasittelyopin_professorin_vi,
  Statutes.helsingin_yliopistossa_suoritettavis,
  Statutes.oppikouluja_jarjestelyista_1968,
  Statutes.oppikoulujen_virkojen_perustamisesta,
  Statutes.vahtimestarin_toimen_perustamisesta_1968,
  Statutes.virkojen_perustamisesta_oulun_1968_64,
  Statutes.oppisopimusasetus,
  Statutes.oulangan_biologisen_aseman,
  Statutes.helsingin_yliopiston_virkojen_1967,
  Statutes.opetusministerion_virkojen_toimien,
  Statutes.opetusministerion_virkojen_toimien_1967,
  Statutes.uusien_oppilaiden_ottamisesta_1967,
  Statutes.jyvaskylan_yliopiston_ylioppilasasun,
  Statutes.yhdistyneiden_kansakuntien_kasvatus,
  Statutes.kodin_talouden_lehtorin,
  Statutes.kansakouluun_kuuluvan_kokeilukoulun,
  Statutes.pohjoismaisesta_kulttuurirahastosta_1967,
  Statutes.oppikoulujen_virkojen_lakkauttamises,
  Statutes.virkojen_perustamisesta_jyvaskylan
]

private def opetusJaKulttuuriministerioRekisteriStatutesPart3 : List StatuteId := [
  Statutes.virkojen_perustamisesta_jyvaskylan_1967,
  Statutes.virkojen_perustamisesta_oulun_1967,
  Statutes.oppikoulujen_perustamisesta,
  Statutes.elokuvien_tarkastuksen_toimittamises,
  Statutes.kansakoululaitoksen_viranhaltijain_p,
  Statutes.korkeakoululaitoksen_kehittamisesta,
  Statutes.korkeakoululaitoksen_kehittamisesta_1966,
  Statutes.sibelius_akatemiasta,
  Statutes.joensuun_korkeakoulun_perustamisesta,
  Statutes.kuopion_korkeakoulun_perustamisesta,
  Statutes.kansakoululaitoksen_viranhaltijain_p_1966,
  Statutes.arkkipiispan_sihteerin_viran,
  Statutes.peltosalmen_maamieskoulun_peltosalme,
  Statutes.kansakoulun_tyon_paattamisesta,
  Statutes.virkojen_perustamisesta_oulun_1966,
  Statutes.lappeenrannan_teknillisen_korkeakoul_1966,
  Statutes.helsingin_yliopiston_kanslerin,
  Statutes.helsingin_yliopiston_fysiikan,
  Statutes.psykologian_varsinaisen_professorin_1966,
  Statutes.sosiaalipolitiikan_erityisesti_osuus,
  Statutes.opettajan_viran_perustamisesta,
  Statutes.virkojen_perustamisesta_jyvaskylan_1966,
  Statutes.oppikoulujen_virkojen_lakkauttamises_1966,
  Statutes.kahden_laboratorioinsinoorin_viran,
  Statutes.epaorgaanisen_kemian_professorin,
  Statutes.virkojen_perustamisesta_jyvaskylan_1966_25,
  Statutes.virkojen_perustamisesta_helsingin_1966_272,
  Statutes.oulun_yliopiston_historian,
  Statutes.virkojen_perustamisesta_oulun_1966_94,
  Statutes.tampereen_teknillisen_korkeakoulun_1966,
  Statutes.saaren_keskikoulun_perustamisesta,
  Statutes.kansakoulun_toisen_kotimaisen,
  Statutes.kulttuurihistoriallisesti_huomattavi,
  Statutes.sairaaloiden_kayttamisesta_laakariko,
  Statutes.helsingin_yliopiston_radiokemian,
  Statutes.liikuntahygienian_kansanterveyden_pr,
  Statutes.virkojen_perustamisesta_jyvaskylan_1965,
  Statutes.virkojen_perustamisesta_jyvaskylan_1965_121,
  Statutes.oulun_yliopiston_laaketieteellisen,
  Statutes.oulun_yliopiston_virkojen_1965,
  Statutes.oppikoulujen_virkojen_toimien,
  Statutes.virkojen_perustamisesta_oulun_1965,
  Statutes.kyyjarven_keskikoulun_perustamisesta,
  Statutes.kansalaiskoulunopettajien_kelpoisuud,
  Statutes.yksityisoppikouluille_maksettavien_v,
  Statutes.professorin_apulaisprofessorin_virko,
  Statutes.virkojen_perustamisesta_jyvaskylan_1964,
  Statutes.oppikoulujen_virkojen_lakkauttamises_1964,
  Statutes.oulun_yliopiston_virkojen_1964,
  Statutes.laboraattorin_virkojen_perustamisest,
  Statutes.aluevaihdosta_helsingin_yliopiston,
  Statutes.peraseinajoen_keskikoulun_perustamis,
  Statutes.maaningan_keskikoulun_perustamisesta,
  Statutes.vieraskielisista_yksityisista_koului,
  Statutes.kansalais_tyovaenopistojen_valtionav,
  Statutes.toisen_germaanisen_filologian,
  Statutes.opintolainan_myontamisesta_hammaslaa,
  Statutes.neurokirurgian_kiintean_ylimaaraisen,
  Statutes.kansakoulunopettajaseminaarien_virko_1963,
  Statutes.helsingin_yliopiston_julkisoikeuden,
  Statutes.radiokemian_kiintean_ylimaaraisen,
  Statutes.virkojen_perustamisesta_jyvaskylan_1963,
  Statutes.lammin_biologisen_aseman_1963,
  Statutes.virkojen_perustamisesta_jyvaskylan_1963_68,
  Statutes.apulaisprofessorin_virkojen_perustam,
  Statutes.nuoremman_hallitussihteerin_viran_1963,
  Statutes.virkojen_perustamisesta_jyvaskylan_1963_3,
  Statutes.lehtorin_virkojen_perustamisesta_1963,
  Statutes.kuurojenkoulun_virkojen_perustamises,
  Statutes.laboraattorin_viran_perustamisesta,
  Statutes.apukamreerin_viran_perustamisesta,
  Statutes.virkojen_perustamisesta_oulun_1963,
  Statutes.isojoen_keskikoulun_perustamisesta,
  Statutes.kirjastoasetus_1962,
  Statutes.kotitalouskouluista,
  Statutes.opetusministerion_alaisten_hallinnon_1962,
  Statutes.hartolan_keskikoulun_perustamisesta,
  Statutes.jalleenrakennettujen_kansakouluraken,
  Statutes.toisen_pohjoismaisen_filologian,
  Statutes.oulun_yliopiston_mikrobiologian
]

private def opetusJaKulttuuriministerioRekisteriStatutesPart4 : List StatuteId := [
  Statutes.jyvaskylan_kasvatusopillisen_korkeak,
  Statutes.virkojen_perustamisesta_oulun_1962,
  Statutes.helsingin_yliopiston_sosiologian,
  Statutes.kuopion_sokeainkoulun_talonmiehen,
  Statutes.suojelu_parantamiskasvatusopin_lehto
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (245 statutes). -/
def opetusJaKulttuuriministerioRekisteriStatutes : List StatuteId :=
  opetusJaKulttuuriministerioRekisteriStatutesPart1 ++ opetusJaKulttuuriministerioRekisteriStatutesPart2 ++ opetusJaKulttuuriministerioRekisteriStatutesPart3 ++ opetusJaKulttuuriministerioRekisteriStatutesPart4

/-- Verbatim Finlex entry-into-force dates for flagship OKM education decrees:
    - Apprenticeship Decree (Oppisopimusasetus, 563/1967): 1.1.1991
    - Foreign-Language Private Schools Decree (460/1963): 6.3.1996
    - Civic & Workers' Institutes State Aid Decree (386/1963): 1.2.1991 -/
inductive OKMRekisteriInstrument where
  | apprenticeshipDecree1967
  | foreignLangSchools1963
  | civicInstitutesAid1963
  deriving DecidableEq, Repr

def okmRekisteriStatute : OKMRekisteriInstrument → StatuteId
  | .apprenticeshipDecree1967 => Statutes.oppisopimusasetus
  | .foreignLangSchools1963 => Statutes.vieraskielisista_yksityisista_koului
  | .civicInstitutesAid1963 => Statutes.kansalais_tyovaenopistojen_valtionav

def okmRekisteriEntryDate : OKMRekisteriInstrument → Date
  | .apprenticeshipDecree1967 => { year := 1991, month := 1, day := 1 }
  | .foreignLangSchools1963 => { year := 1996, month := 3, day := 6 }
  | .civicInstitutesAid1963 => { year := 1991, month := 2, day := 1 }

def isOKMRekisteriInForceOn (inst : OKMRekisteriInstrument) (d : Date) : Bool :=
  decide (okmRekisteriEntryDate inst ≤ d)

theorem okm_rekisteri_rules_and_registry :
    opetusJaKulttuuriministerioRekisteriStatutes.length = 245 ∧
    (okmRekisteriStatute .apprenticeshipDecree1967).sdkNumber = "563" ∧
    isOKMRekisteriInForceOn .apprenticeshipDecree1967 { year := 1991, month := 1, day := 1 } = true ∧
    isOKMRekisteriInForceOn .civicInstitutesAid1963 { year := 1991, month := 1, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [opetusJaKulttuuriministerioRekisteriStatutes, List.length_append]
  rfl

end FinnishLaw.Registry.OpetusJaKulttuuriministerioRekisteri
