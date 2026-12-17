import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of Education & Culture Historical Digest Expansion (270 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 270 live consolidated statutes):
- Asetus Oulun lääninsairaalan käyttämisestä Oulun yliopiston lääketieteellisen tiedekunnan opetussairaalana (611/1962): `/akn/fi/act/statute-consolidated/1962/611/fin@`
- Asetus Tvärminnen eläintieteellisen aseman asemanhoitajan viran perustamisesta Helsingin yliopistoon (145/1962): `/akn/fi/act/statute-consolidated/1962/145/fin@`
- Asetus Helsingin yliopiston lääketieteellisen radiologian varsinaisen professorin viran opetusalasta (146/1962): `/akn/fi/act/statute-consolidated/1962/146/fin@`
- Asetus kirjastonhoitajan viran perustamisesta Helsingin yliopiston teologisen tiedekunnan kirjastoon (76/1962): `/akn/fi/act/statute-consolidated/1962/76/fin@`
- Asetus Suomen ja Skandinavian kirkkohistorian professorin viran perustamisesta Helsingin Yliopistoon (74/1962): `/akn/fi/act/statute-consolidated/1962/74/fin@`
- Asetus pohjoismaiden terveydenhoitokorkeakoulua koskevan sopimuksen voimaansaattamisesta (383/1962): `/akn/fi/act/statute-consolidated/1962/383/fin@`
- Asetus kahden ammattiopettajan viran perustamisesta Helsingin kotitalousopettajaopistoon (259/1962): `/akn/fi/act/statute-consolidated/1962/259/fin@`
- Asetus eräiden virkojen perustamisesta Jyväskylän kasvatusopilliseen korkeakouluun (96/1962): `/akn/fi/act/statute-consolidated/1962/96/fin@`
-/

namespace FinnishLaw.Digest.OpetusJaKulttuuriministerioHakemisto

open FinnishLaw.Core

private def opetusJaKulttuuriministerioHakemistoStatutesPart1 : List StatuteId := [
  Statutes.oulun_laaninsairaalan_kayttamisesta,
  Statutes.tvarminnen_elaintieteellisen_aseman,
  Statutes.helsingin_yliopiston_laaketieteellis,
  Statutes.kirjastonhoitajan_viran_perustamises,
  Statutes.skandinavian_kirkkohistorian_profess,
  Statutes.pohjoismaiden_terveydenhoitokorkeako_1962,
  Statutes.kahden_ammattiopettajan_viran,
  Statutes.virkojen_perustamisesta_jyvaskylan_1962,
  Statutes.jyvaskylan_kasvatusopillisen_korkeak_1962,
  Statutes.rontgendiagnostiikan_professorin_vir,
  Statutes.sosiaalipsykologian_professorin_vira,
  Statutes.oppikoulujen_virkojen_lakkauttamises_1962,
  Statutes.oulun_yliopiston_professorin,
  Statutes.apulaisen_virkojen_perustamisesta,
  Statutes.lehtorin_virkojen_perustamisesta_1962,
  Statutes.oppikoulun_opettajain_patevyydesta,
  Statutes.tarkastajan_viran_perustamisesta,
  Statutes.pyhaselan_keskikoulun_perustamisesta,
  Statutes.lehtimaen_keskikoulun_perustamisesta,
  Statutes.kiimingin_keskikoulun_perustamisesta,
  Statutes.simon_keskikoulun_perustamisesta,
  Statutes.kuurojen_sokeainkouluista,
  Statutes.turun_yliopiston_valtionavustuksesta,
  Statutes.kirjastonhoitajan_viran_perustamises_1961,
  Statutes.maatalousnormaalikoulussa_suoritetta,
  Statutes.helsingin_yliopiston_farmasian,
  Statutes.toimistonhoitajan_viran_perustamises,
  Statutes.farmasian_teknologian_apulaisen,
  Statutes.valtioneuvoston_oikeuttamisesta_luov_1961,
  Statutes.farmaseuttisen_kemian_farmakognosian,
  Statutes.helsingin_yliopiston_elaintieteen,
  Statutes.lihateknologian_kiintean_ylimaaraise,
  Statutes.fysiikan_kemian_apulaisen,
  Statutes.karis_billnas_samskola,
  Statutes.limnologian_varsinaisen_professorin,
  Statutes.virkojen_perustamisesta_jyvaskylan_1961,
  Statutes.elaintieteen_apulaisprofessorin_vira,
  Statutes.farmakologian_apulaisen_viran,
  Statutes.neurologian_professorin_viran,
  Statutes.virkojen_perustamisesta_kansakouluno,
  Statutes.apulaisen_virkojen_perustamisesta_1961,
  Statutes.kuusankosken_yhteiskoulun_ottamisest,
  Statutes.lehtorin_virkojen_perustamisesta_1961,
  Statutes.virolahden_yhteiskoulun_ottamisesta,
  Statutes.virkojen_perustamisesta_oulun_1961,
  Statutes.kahden_ylitarkastajan_viran,
  Statutes.paltamon_yhteiskoulun_ottamisesta,
  Statutes.museonhoitajan_viran_perustamisesta,
  Statutes.laboraattorin_viran_perustamisesta_1961,
  Statutes.virkojen_perustamisesta_oulun_1961_8,
  Statutes.kerimaen_keskikoulun_perustamisesta,
  Statutes.valiaikaisesta_poikkeuksesta_kansako_1960,
  Statutes.opintolainan_myontamisesta_laakarint,
  Statutes.maanmies_pienviljelysneuvojaopistois,
  Statutes.kirjastonhoitajan_viran_perustamises_1960,
  Statutes.s_opintotakauslautakunnan_ohjesaanto,
  Statutes.valtioneuvoston_oikeuttamisesta_luov_1960,
  Statutes.suomalais_ruotsalaisen_kulttuuriraha,
  Statutes.oppikoulujen_ylimaaraisten_opettajan,
  Statutes.rehtorin_viran_kanslistin,
  Statutes.oppikoulujen_virkojen_toimien_1960,
  Statutes.virkojen_perustamisesta_jyvaskylan_1960,
  Statutes.apulaisen_virkojen_perustamisesta_1960,
  Statutes.professorin_virkojen_perustamisesta,
  Statutes.tammelan_metsakoulun_perustamisesta,
  Statutes.helsingin_kotitalousopettajaopistost,
  Statutes.kansakoulunopettajain_opetusnaytteis,
  Statutes.kansakoulun_asuntolanhoitajain_valmi,
  Statutes.maatalouskerhoneuvojaopistosta,
  Statutes.viikin_opetus_koetilan,
  Statutes.kirkollisverotusta_koskevien_kirkkol,
  Statutes.oulun_yliopiston_toiminnan,
  Statutes.virkojen_toimien_perustamisesta_1959,
  Statutes.kansalaiskoulun_opettajan_tutkinnon,
  Statutes.helsingin_yliopiston_lainopillisen,
  Statutes.muutoksista_lisayksista_evankelis,
  Statutes.tasavallan_unkarin_kansantasavallan_1959,
  Statutes.englannin_kielen_lehtorin,
  Statutes.psykologian_lehtorin_viran,
  Statutes.kahden_talousopettajattaren_toimen
]

private def opetusJaKulttuuriministerioHakemistoStatutesPart2 : List StatuteId := [
  Statutes.oppikoulujen_ylimaaraisten_lehtorin,
  Statutes.sovelletun_matematiikan_professorin,
  Statutes.englantilaisen_filologian_toisen,
  Statutes.puumarkkinatieteen_professorin_viran,
  Statutes.professorin_virkojen_perustamisesta_1959,
  Statutes.virkojen_perustamisesta_oulun_1959,
  Statutes.kansakoulunopettajaseminaareista,
  Statutes.valiaikaisista_opettajakorkeakouluis,
  Statutes.maatalous_kotitalous_kotiteollisuuso,
  Statutes.akatemiasta_apurahoista_korkeimman,
  Statutes.meijerikouluista,
  Statutes.valiaikaisesta_poikkeuksesta_kansako_1958,
  Statutes.jarjestelyista_oppilaiden_ottamisess,
  Statutes.oulun_yliopiston_opettajainvalmistel,
  Statutes.virkojen_toimien_uudelleen,
  Statutes.ammattikoulujen_opettajaopistosta,
  Statutes.oppikoulujen_ensimmaisten_luokkien,
  Statutes.oppikoulujen_virkojen_tointen,
  Statutes.ydinfysiikan_varsinaisen_professorin,
  Statutes.virkojen_perustamisesta_jyvaskylan_1958,
  Statutes.kiuruveden_yhteiskoulun_ottamisesta,
  Statutes.karjaan_yhteiskoulun_ottamisesta,
  Statutes.joensuun_tyttolyseon_muodostamisesta,
  Statutes.kansakoululain_voimaansaattamista_ja,
  Statutes.oulun_opettajakorkeakoulun_toiminnan,
  Statutes.muutoksista_lisayksista_evankelis_1957,
  Statutes.valtioneuvoston_oikeuttamisesta_myym_1957_250,
  Statutes.laaketieteellisen_kemian_apulaisen,
  Statutes.sairaaloiden_luovuttamisesta_yliopis,
  Statutes.helsingin_yliopiston_laaketieteellis_1957,
  Statutes.varsinaisen_professorin_virkojen,
  Statutes.kouvolan_tyttolyseon_muodostamisesta,
  Statutes.virkojen_perustamisesta_oulun_1957,
  Statutes.meteorologian_professorin_viran,
  Statutes.haapamaen_yhteiskoulun_ottamisesta,
  Statutes.toijalan_yhteiskoulun_ottamisesta,
  Statutes.lohjan_yhteiskoulun_ottamisesta,
  Statutes.kahden_kamreerin_viran,
  Statutes.kokkolan_yhteislyseon_muodostamisest,
  Statutes.haminan_yhteislyseon_muodostamisesta,
  Statutes.oulun_lyseon_muodostamisesta,
  Statutes.kasvatus_tiede_kulttuuriaineiston_1956,
  Statutes.kansakoulujen_hammaslaakarintoimesta,
  Statutes.yliopistollisista_keskussairaaloista,
  Statutes.kaytannollistietopuolisista_karjanho,
  Statutes.kiertavista_karjanhoitokouluista,
  Statutes.karjatalouskouluista,
  Statutes.kasvatus_tiede_kulttuuriaineiston_1956_312,
  Statutes.haapaveden_emantakoulun_ottamisesta,
  Statutes.helsingin_yliopiston_musiikin,
  Statutes.oppikoulujen_kansakoulunopettajasemi,
  Statutes.yhdistyneiden_kansakuntien_kasvatus_1956,
  Statutes.helsingin_yliopiston_valtiotieteelli,
  Statutes.lehtorinvirkojen_perustamisesta_jyva,
  Statutes.apulaisen_virkojen_lehtorin,
  Statutes.puutarhatieteen_varsinaisen_professo,
  Statutes.toisen_hoitajattaren_toimen,
  Statutes.rovaniemen_yhteislyseon_muodostamise,
  Statutes.kannaksen_yhteislyseon_muodostamises,
  Statutes.kuopion_tyttolyseon_muodostamisesta,
  Statutes.suonenjoen_yhteiskoulun_ottamisesta,
  Statutes.lieksan_yhteiskoulun_ottamisesta,
  Statutes.joensuun_lyseon_muodostamisesta,
  Statutes.helsingin_yliopistossa_suoritettavis_1955,
  Statutes.oppikoulun_opettajiksi_valmistuvien,
  Statutes.kotiteollisuusopistoista,
  Statutes.elias_lonnrotin_emantakoulun,
  Statutes.lahden_kotiteollisuusopistosta,
  Statutes.kouluhallituksen_hoidossa_tulo,
  Statutes.valtioneuvoston_oikeuttamisesta_luov_1955,
  Statutes.musiikkitieteen_varsinaisen_professo,
  Statutes.oppikoulujen_ensimmaisten_luokkien_1955,
  Statutes.virkojen_toimien_perustamisesta_1955,
  Statutes.virusopin_varsinaisen_professorin,
  Statutes.heurlinska_skolan_i,
  Statutes.salon_yhteislyseon_muodostamisesta,
  Statutes.joensuun_lyseon_muodostamisesta_1955,
  Statutes.helsingin_yliopiston_yhden,
  Statutes.yhden_uuden_kouluneuvoksen,
  Statutes.pietarsaaren_yhteiskoulun_ottamisest
]

private def opetusJaKulttuuriministerioHakemistoStatutesPart3 : List StatuteId := [
  Statutes.parikkalan_yhteiskoulun_ottamisesta,
  Statutes.tyrvaan_yhteiskoulun_ottamisesta,
  Statutes.turun_tyttolyseon_muodostamisesta,
  Statutes.kuopion_keskikoulun_muodostamisesta,
  Statutes.oulun_keskikoulun_muodostamisesta,
  Statutes.kansakoulutointa_valiaikaisista_jarj,
  Statutes.muutoksista_lisayksista_evankelislut,
  Statutes.muutoksista_lisayksista_evankelis_1954,
  Statutes.lisayksista_evankelis_luterilaiselle,
  Statutes.muutoksista_evankelis_luterilaiselle,
  Statutes.muutoksista_evankelis_luterilaiselle_1954,
  Statutes.muutoksista_evankelis_luterilaiselle_1954_116,
  Statutes.muutoksista_evankelisluterilaiselle,
  Statutes.muutoksista_evankelis_luterilaisella,
  Statutes.opetusministerion_alaisten_hallinnon_1954,
  Statutes.kasityonopetusrahaston_lakkauttamise,
  Statutes.teknillisesta_korkeakoulusta_1953,
  Statutes.puutarhurikouluista,
  Statutes.kansakoulujen_laakarintoimesta,
  Statutes.korkeakoulustipendeista,
  Statutes.viiden_nuoremman_alikirjastonhoitaja,
  Statutes.helsingin_yliopiston_lainopilliseen,
  Statutes.oppikoulujen_virkojen_toimien_1953,
  Statutes.kuuden_museonhoitajan_viran,
  Statutes.yksityisoppikoulun_maatilatalouden_o,
  Statutes.yhden_uuden_kouluneuvoksen_1953,
  Statutes.oppikoulujen_opettajanvirkojen_taytt,
  Statutes.loviisan_yhteiskoulun_ottamisesta,
  Statutes.uuden_viran_perustamisesta,
  Statutes.oppikoulujen_ensimmaisten_luokkien_1952,
  Statutes.valtioneuvoston_oikeuttamisesta_vaih_1952,
  Statutes.amerikan_kirjallisuuden_lehtorin,
  Statutes.lovisa_gymnasium_nimisen,
  Statutes.lapuan_yhteiskoulun_ottamisesta,
  Statutes.helsingin_yliopistossa_suoritettavis_1951,
  Statutes.toisen_suomenkielen_varsinaisen,
  Statutes.svenska_samskolan_i,
  Statutes.oppikoulujen_opettajanvirkojen_taytt_1951,
  Statutes.pieksamaen_yhteiskoulun_ottamisesta,
  Statutes.ilomantsin_yhteiskoulun_ottamisesta,
  Statutes.kittilan_yhteiskoulun_ottamisesta,
  Statutes.kouluylilaakarin_viran_lakkauttamise,
  Statutes.kauppakorkeakoulujen_valtionavustuks,
  Statutes.kansakoulunopettajien_valmistuksen_l,
  Statutes.kirkollisten_alkukoulujen_opettajien,
  Statutes.kauppakorkeakoulujen_valtionavustuks_1950,
  Statutes.helsingin_kotitalousopettajaopiston_1950,
  Statutes.kreikkalaiskatolisen_kirkkokunnan_ja,
  Statutes.maalaiskuntien_kauppaloiden_kansakou,
  Statutes.heinolan_keskikoulun_jatkoluokkien,
  Statutes.kreikkalaiskatolisen_kirkkokunnan_ja_1950,
  Statutes.toisen_prosessioikeuden_varsinaisen,
  Statutes.muutoksista_lisayksista_evankelis_1950,
  Statutes.kotitalouden_lehtorin_viran,
  Statutes.tyttojen_kasityon_opetuksen,
  Statutes.helsingin_suomalaisen_tyttokoulun,
  Statutes.oulun_lyseon_muodostamisesta_1950,
  Statutes.vaasan_ruotsalaisen_tyttokoulun,
  Statutes.vaasan_suomalaisen_tyttokoulun,
  Statutes.brahelinnan_emantakoulun_perustamise,
  Statutes.oppikoulun_oppilaiden_koulunkaynnin,
  Statutes.kreikkalaiskatolisen_kirkkokunnan_se,
  Statutes.pappien_kanttorien_urkurien,
  Statutes.muutoksista_lisayksista_evankelis_1949,
  Statutes.helsingin_yliopiston_opettajan,
  Statutes.kreikkalaiskatolisen_kirkkokunnan_vi,
  Statutes.psykologian_varsinaisen_professorin_1949,
  Statutes.helsingin_yliopiston_teoreettisen,
  Statutes.kemijarven_yhteiskoulun_ottamisesta,
  Statutes.imatran_yhteiskoulun_ottamisesta,
  Statutes.kansakoulunopettajien_poikkeuksellis,
  Statutes.helsingin_yliopiston_laaketieteellis_1948,
  Statutes.helsingin_yliopiston_opettajan_1948,
  Statutes.helsingin_yliopiston_lainopilliseen_1948,
  Statutes.ruotsinkielisten_varsinaisten_profes,
  Statutes.kreikkalaiskatolisen_kirkkokunnan_vi_1948,
  Statutes.jyvaskylan_kasvatusopillisen_korkeak_1948,
  Statutes.yleisen_valtio_opin,
  Statutes.lisayksesta_evankelisluterilaiselle,
  Statutes.oppikoulun_perustamisesta_tohmajarve
]

private def opetusJaKulttuuriministerioHakemistoStatutesPart4 : List StatuteId := [
  Statutes.forssan_yhteiskoulun_ottamisesta,
  Statutes.helsingin_yliopiston_opetuskielen,
  Statutes.kahdeksan_kotitalouskoulun_perustami,
  Statutes.sisaltava_ammattikoulukodin_johtosaa,
  Statutes.ruotsinkielisen_tietopuolisen_karjan,
  Statutes.yliassistentin_virkojen_perustamises,
  Statutes.kotkan_talouskoulun_ottamisesta,
  Statutes.kreikkalaiskatolisen_kirkkokunnan_vu,
  Statutes.helsingin_yliopiston_teologisen,
  Statutes.tyttojen_kasityon_kotitalouden,
  Statutes.helsingin_yliopiston_lainopilliseen_1947,
  Statutes.metsatalouden_liiketieteen_varsinais,
  Statutes.kristiinankaupungin_ruotsalaisen_yht,
  Statutes.korsholman_ruotsinkielisen_emantakou,
  Statutes.joensuun_tyttokoulun_muodostamisesta,
  Statutes.varkauden_yhteiskoulun_ottamisesta,
  Statutes.nurmeksen_maamieskoulun_perustamises,
  Statutes.pohjois_karjalan_emantakoulun,
  Statutes.keskusammattikouluista,
  Statutes.s_elainlaaketieteellisen_korkeakoulu,
  Statutes.professorin_virkojen_laboratoriomest,
  Statutes.laakitysvoimistelijain_koulutettujen,
  Statutes.elainlaaketieteellisen_korkeakoulun_1946,
  Statutes.sosiaalipolitiikan_poliittisen_histo,
  Statutes.miesten_kasityonohjaajan_viran,
  Statutes.kodin_taloustieteen_kiintean,
  Statutes.venajan_kielen_kirjallisuuden,
  Statutes.laaketieteellisen_radiologian_varsin,
  Statutes.helsingin_yliopiston_kaytannollisen_1946,
  Statutes.saksan_kielen_toisen
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (270 statutes). -/
def opetusJaKulttuuriministerioHakemistoStatutes : List StatuteId :=
  opetusJaKulttuuriministerioHakemistoStatutesPart1 ++ opetusJaKulttuuriministerioHakemistoStatutesPart2 ++ opetusJaKulttuuriministerioHakemistoStatutesPart3 ++ opetusJaKulttuuriministerioHakemistoStatutesPart4

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` statutory anchors for flagship OKM instruments:
    - Study Loans for Medical Degrees Abroad Act (284/1960): Finlex anchor 1.1.1960
    - Oulu Provincial Hospital University Teaching Decree (611/1962): Finlex anchor 1.1.1962
    - Tvärminne Zoological Station Curator Decree (145/1962): Finlex anchor 1.1.1962 -/
inductive OKMHakemistoInstrument where
  | medicalStudyLoansAbroad1960
  | ouluMedicalTeaching1962
  | tvarminneStation1962
  deriving DecidableEq, Repr

def okmHakemistoStatute : OKMHakemistoInstrument → StatuteId
  | .medicalStudyLoansAbroad1960 => Statutes.opintolainan_myontamisesta_laakarint
  | .ouluMedicalTeaching1962 => Statutes.oulun_laaninsairaalan_kayttamisesta
  | .tvarminneStation1962 => Statutes.tvarminnen_elaintieteellisen_aseman

def okmHakemistoIssuedAnchor : OKMHakemistoInstrument → Date
  | .medicalStudyLoansAbroad1960 => { year := 1960, month := 1, day := 1 }
  | .ouluMedicalTeaching1962 => { year := 1962, month := 1, day := 1 }
  | .tvarminneStation1962 => { year := 1962, month := 1, day := 1 }

def isOKMHakemistoInForceOn (inst : OKMHakemistoInstrument) (d : Date) : Bool :=
  decide (okmHakemistoIssuedAnchor inst ≤ d)

theorem okm_hakemisto_rules_and_registry :
    opetusJaKulttuuriministerioHakemistoStatutes.length = 270 ∧
    (okmHakemistoStatute .medicalStudyLoansAbroad1960).rank = .actOfParliament ∧
    isOKMHakemistoInForceOn .medicalStudyLoansAbroad1960 { year := 1960, month := 1, day := 1 } = true ∧
    isOKMHakemistoInForceOn .tvarminneStation1962 { year := 1961, month := 12, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [opetusJaKulttuuriministerioHakemistoStatutes, List.length_append]
  rfl

end FinnishLaw.Digest.OpetusJaKulttuuriministerioHakemisto
