import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of Social Affairs & Health Historical Digest Expansion (122 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 122 live consolidated statutes):
- Laki työnantajan työttömyysvakuutusmaksun suuruudesta vuonna 1963 (621/1962): `/akn/fi/act/statute-consolidated/1962/621/fin@`
- Asetus Seilin sairaalan toimien lakkauttamisesta (691/1962): `/akn/fi/act/statute-consolidated/1962/691/fin@`
- Asetus optikon toimen harjoittamisesta (212/1961): `/akn/fi/act/statute-consolidated/1961/212/fin@19931452`
- Laki vastavuoroisesta sairaan- ja terveydenhoidosta rajaseudulla (307/1961): `/akn/fi/act/statute-consolidated/1961/307/fin@20220585`
- erityislapsilisäasetus (148/1961): `/akn/fi/act/statute-consolidated/1961/148/fin@19710127`
- Asetus eräiden väkijuomain alkoholipitoisuudesta (512/1961): `/akn/fi/act/statute-consolidated/1961/512/fin@`
- Laki eläkeoikeudesta yksityisluontoisen oppilaitoksen lakatessa (279/1960): `/akn/fi/act/statute-consolidated/1960/279/fin@19720014`
- Asetus työttömyyskorvauksesta (449/1960): `/akn/fi/act/statute-consolidated/1960/449/fin@`
-/

namespace FinnishLaw.Digest.SosiaaliJaTerveysministerioHakemisto

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioHakemistoStatutesPart1 : List StatuteId := [
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1962,
  Statutes.seilin_sairaalan_toimien,
  Statutes.optikon_toimen_harjoittamisesta,
  Statutes.vastavuoroisesta_sairaan_terveydenho,
  Statutes.erityislapsilisaasetus,
  Statutes.vakijuomain_alkoholipitoisuudesta,
  Statutes.elakeoikeudesta_yksityisluontoisen_o,
  Statutes.tyottomyyskorvauksesta_1960,
  Statutes.ison_britannian_pohjois_1960,
  Statutes.maailman_terveysjarjeston_perussaann_1960,
  Statutes.sosiaalihuollon_piiritarkastajan_vir,
  Statutes.tyottomyysavustuksesta,
  Statutes.tyonantajan_lapsilisa_kansanelakemak_1959,
  Statutes.tyottomyysavustuksesta_1959,
  Statutes.kalastusvakuutusyhdistyksista,
  Statutes.tyonantajan_lapsilisa_kansanelakemak_1959_531,
  Statutes.kansanelakelain_mukaan_vastattavien,
  Statutes.kansanelakelain_mukaan_vastattavien_1959,
  Statutes.ennakkoperintalain_kunnallis_kirkoll,
  Statutes.liittymisesta_norjan_ruotsin,
  Statutes.islannin_norjan_ruotsin_1959,
  Statutes.norjan_valilla_vakuutusmaksujen,
  Statutes.sosialististen_neuvostotasavaltain_l_1959_436,
  Statutes.denaturoiduista_alkoholipitoisista_a_1958,
  Statutes.merimiesverolain_voimaantulosta_kunn,
  Statutes.sosiaaliministerion_alaisten_hallinn_1958,
  Statutes.helsingin_yleisen_sairaalan,
  Statutes.kuopion_laaninsairaalan_virkojen,
  Statutes.turun_laaninsairaalan_virkojen,
  Statutes.lapinlahden_sairaalan_virkojen,
  Statutes.nurmeksen_yleisen_sairaalan,
  Statutes.hengityshalvauspotilaiden_hoitokusta,
  Statutes.sateilysuojausasetus,
  Statutes.tyonantajan_lapsilisa_kansanelakemak_1957,
  Statutes.palveluksessa_olevan_henkilon,
  Statutes.vuoden_toisen_neljanneksen,
  Statutes.tyonantajan_lapsilisa_kansanelakemak_1957_424,
  Statutes.vuoden_kolmannen_neljanneksen,
  Statutes.valtioneuvoston_oikeuttamisesta_myym_1957_420,
  Statutes.jaostopaallikon_viran_perustamisesta_1957,
  Statutes.ylijohtajan_viran_perustamisesta_1957,
  Statutes.merimieselakelain_1956,
  Statutes.sairaala,
  Statutes.huoltoapuasetus,
  Statutes.huoltoavun_korvausta_elatusvelvollis,
  Statutes.tyonantajan_lapsilisa_kansanelakemak_1956,
  Statutes.pohjoismaiden_valisen_sosiaaliturvas_1956,
  Statutes.laakintolaitoksen_virkojen_perustami_1956,
  Statutes.uuden_osastoylilaakarin_viran,
  Statutes.kotkan_yleisen_sairaalan,
  Statutes.merimieselakeasiain_kasittelemisesta,
  Statutes.elakesaatiolain,
  Statutes.tyonantajan_lapsilisa_kansanelakemak_1955,
  Statutes.sosiaalihallinnon_virkojen_toimien,
  Statutes.vakuutusoikeuden_virkojen_tayttamise,
  Statutes.sairaalloisten_tilojen_korvaamisesta,
  Statutes.islannin_norjan_ruotsin_1954_279,
  Statutes.sosiaaliministerion_sen_hallinnonhaa,
  Statutes.etela_saimaan_yleisen,
  Statutes.jyvaskylan_yleisen_sairaalan,
  Statutes.savonlinnan_yleisen_sairaalan,
  Statutes.pitkaniemen_sairaalan_virkojen,
  Statutes.keskussairaaloiden_sairaanhoidosta_n,
  Statutes.sosiaalihallinnon_virkojen_toimien_1952,
  Statutes.maatalousministerion_elainlaakintaos_1952,
  Statutes.islannin_norjan_ruotsin_1952,
  Statutes.valitusoikeuden_kieltamisesta_ylimaa_1952,
  Statutes.alilaakarin_viran_perustamisesta,
  Statutes.joensuun_yleisen_sairaalan,
  Statutes.aluesairaaloiden_sairasmajojen_lakka,
  Statutes.yleisesta_laakarinhoidosta,
  Statutes.rakennustarkastajalle_tulevasta_toim,
  Statutes.viran_toimen_haltijain_1951,
  Statutes.alkoholistin_maaraamisesta_yleiseen,
  Statutes.omistaman_loviisan_yleisen,
  Statutes.tyottomyysajan_palkan_suorittamisest,
  Statutes.loviisan_yleisen_sairaalan,
  Statutes.aluesairaaloiden_sairasmajojen_toimi,
  Statutes.sosiaalihuollon_hallinnosta,
  Statutes.vakuutusliikkeen_valiaikaisesta_rajo
]

private def sosiaaliJaTerveysministerioHakemistoStatutesPart2 : List StatuteId := [
  Statutes.streptomysiinin_aiheuttaman_sairaall,
  Statutes.varoista_elaketta_saavien,
  Statutes.ison_britannian_pohjois_1950_578,
  Statutes.ison_britannian_pohjois_1950_579,
  Statutes.valtioneuvoston_oikeudesta_myyda_1950,
  Statutes.sosiaalihallinnon_virkojen_toimien_1950,
  Statutes.elainlaakarin_oikeudesta_myyda,
  Statutes.sodan_aikana_kadonneiden,
  Statutes.varoista_elaketta_saavien_1949,
  Statutes.sodan_aikana_kadonneiden_1949,
  Statutes.kansanhuoltoministerion_lakkauttamis,
  Statutes.kansanhuoltoasiain_hoitamisesta_laan,
  Statutes.varoista_elaketta_saavien_1949_490,
  Statutes.sosiaalihallinnon_virkojen_toimien_1949,
  Statutes.moottorialkoholin_sekoittamisesta_be,
  Statutes.keskussairaala,
  Statutes.lapsilisalain,
  Statutes.sotilasavustusasetus,
  Statutes.rangaistus_huolto_hoitolaitoksiin,
  Statutes.tyonantajan_lapsilisa_kansanelakemak_1948,
  Statutes.suoritetun_lapsilisan_korvaamisesta,
  Statutes.ennakkoperintalain_voimaantulosta_ku,
  Statutes.suoritetun_lapsilisan_korvaamisesta_1948,
  Statutes.varoista_elaketta_saavien_1948,
  Statutes.maailman_terveysjarjeston_perussaann_1948,
  Statutes.laakintolaitoksen_virkojen_toimien_1948,
  Statutes.varoista_elaketta_saavien_1947,
  Statutes.j_laakintohallituksen_johtosaanto,
  Statutes.varoista_elaketta_saavien_1947_406,
  Statutes.alkoholistin_maaraamisesta_yleiseen_1947,
  Statutes.varoista_elaketta_saavien_1947_331,
  Statutes.kansanhuoltopiirien_toimistoista,
  Statutes.piirilaakarinvirkojen_lakkauttamises,
  Statutes.tyohuoltotoimiston_perustamisesta_so,
  Statutes.sosiaalihallinnon_virkojen_perustami,
  Statutes.invaliidihuoltoasetus,
  Statutes.maatalousministerion_elainlaakintaos_1946,
  Statutes.siirtovaen_edustuksesta_kansanhuolto,
  Statutes.toimenpiteista_tyottomyyden_lieventa,
  Statutes.oulun_laaninsairaalan_mielisairaiden,
  Statutes.entisen_sortavalan_yleisen,
  Statutes.petsamon_aluelaakarin_viran
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (122 statutes). -/
def sosiaaliJaTerveysministerioHakemistoStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioHakemistoStatutesPart1 ++ sosiaaliJaTerveysministerioHakemistoStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship STM healthcare & welfare instruments:
    - Border-Region Reciprocal Healthcare Act (307/1961): consolidated eff. 1.12.1992
    - Opticians Practice Decree (212/1961): consolidated eff. 1.12.1992
    - Pension Foundations Act Enforcement Decree (509/1955): consolidated eff. 1.4.1991
    - Child Benefit Act Enforcement Decree (547/1948): consolidated eff. 1.3.1991 -/
inductive STMHakemistoInstrument where
  | borderHealthcareAct1961
  | opticiansDecree1961
  | pensionFoundations1955
  | childBenefitDecree1948
  deriving DecidableEq, Repr

def stmHakemistoStatute : STMHakemistoInstrument → StatuteId
  | .borderHealthcareAct1961 => Statutes.vastavuoroisesta_sairaan_terveydenho
  | .opticiansDecree1961 => Statutes.optikon_toimen_harjoittamisesta
  | .pensionFoundations1955 => Statutes.elakesaatiolain
  | .childBenefitDecree1948 => Statutes.lapsilisalain

def stmHakemistoEntryDate : STMHakemistoInstrument → Date
  | .borderHealthcareAct1961 => { year := 1992, month := 12, day := 1 }
  | .opticiansDecree1961 => { year := 1992, month := 12, day := 1 }
  | .pensionFoundations1955 => { year := 1991, month := 4, day := 1 }
  | .childBenefitDecree1948 => { year := 1991, month := 3, day := 1 }

def isSTMHakemistoInForceOn (inst : STMHakemistoInstrument) (d : Date) : Bool :=
  decide (stmHakemistoEntryDate inst ≤ d)

theorem stm_hakemisto_rules_and_registry :
    sosiaaliJaTerveysministerioHakemistoStatutes.length = 122 ∧
    (stmHakemistoStatute .borderHealthcareAct1961).rank = .actOfParliament ∧
    isSTMHakemistoInForceOn .borderHealthcareAct1961 { year := 1992, month := 12, day := 1 } = true ∧
    isSTMHakemistoInForceOn .pensionFoundations1955 { year := 1991, month := 3, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [sosiaaliJaTerveysministerioHakemistoStatutes, List.length_append]
  rfl

end FinnishLaw.Digest.SosiaaliJaTerveysministerioHakemisto
