import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of Transport & Communications Historical Digest Expansion (92 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 92 live consolidated statutes):
- Asetus eräiden posti-ja lennätinlaitoksen tointen lakkauttamisesta (531/1962): `/akn/fi/act/statute-consolidated/1962/531/fin@`
- Asetus Suomen sotien 1939-1945 sotavammaismerkistä (365/1962): `/akn/fi/act/statute-consolidated/1962/365/fin@`
- Laki tonttien vaihdosta valtion ja Kotkan kaupungin välillä (336/1962): `/akn/fi/act/statute-consolidated/1962/336/fin@`
- Laki valtioneuvoston oikeuttamisesta tekemään sopimus postisäästöpankin kanssa erään tontin rakentamisesta Helsingin kaupungissa (321/1961): `/akn/fi/act/statute-consolidated/1961/321/fin@19680564`
- Laki valtioneuvoston oikeuttamisesta myymään eräs kiinteistö Tampereen kaupungissa postisäästöpankille (320/1961): `/akn/fi/act/statute-consolidated/1961/320/fin@`
- Laki tonttien vaihdosta valtion ja Vaasan kaupungin kesken (190/1961): `/akn/fi/act/statute-consolidated/1961/190/fin@`
- Rajakuntien tilusjärjestelyasetus (283/1960): `/akn/fi/act/statute-consolidated/1960/283/fin@19650668`
- Asetus postimatkakreditiiveistä Suomen,Islannin, Norjan, Ruotsin ja Tanskan välillä tehdyn sopimuksen voimassaolon lakkaamisesta (145/1960): `/akn/fi/act/statute-consolidated/1960/145/fin@`
-/

namespace FinnishLaw.Digest.LiikenneJaViestintaministerioHakemisto

open FinnishLaw.Core

private def liikenneJaViestintaministerioHakemistoStatutesPart1 : List StatuteId := [
  Statutes.posti_lennatinlaitoksen_tointen_1962,
  Statutes.sotien_sotavammaismerkista,
  Statutes.tonttien_vaihdosta_kotkan,
  Statutes.valtioneuvoston_oikeuttamisesta_teke,
  Statutes.valtioneuvoston_oikeuttamisesta_myym_1961,
  Statutes.tonttien_vaihdosta_vaasan,
  Statutes.rajakuntien_tilusjarjestelyasetus,
  Statutes.postimatkakreditiiveista_islannin_no,
  Statutes.pohjoismaista_postiliittoa_koskevan,
  Statutes.aluevaihdosta_osakeyhtio_vuoksennisk,
  Statutes.islannin_valisen_lentoliikennesopimu,
  Statutes.maailman_ilmatieteellisen_jarjeston_1960,
  Statutes.maailmanpostisopimuksen_voimaansaatt,
  Statutes.kauppa_alusten_konepaallyston,
  Statutes.ison_britannian_pohjois_1959,
  Statutes.hyvinkaan_karkkilan_rautatien,
  Statutes.yhdistyneiden_kansakuntien_erityisja_1959_379,
  Statutes.merenkulkulaitoksen_alusten_virkojen,
  Statutes.norjan_ruotsin_tanskan_1959,
  Statutes.sveitsin_valisen_lentoliikennesopimu,
  Statutes.liikennemerkkeja_koskevan_poytakirja_1959,
  Statutes.sosialististen_neuvostotasavaltain_l_1958,
  Statutes.virkojen_toimien_siirtamisesta,
  Statutes.yhdistyneiden_kansakuntien_nimen,
  Statutes.asessorin_viran_perustamisesta,
  Statutes.paikanvuokrista_maa_alueiden,
  Statutes.tilusvaihdosta_kymin_osakeyhtio,
  Statutes.kuntien_velvollisuudesta_huolehtia,
  Statutes.muutoksista_evankelisluterilaisten_s_1956,
  Statutes.tanskan_tanskan_norjan,
  Statutes.tanskan_valilla_ajokorttien,
  Statutes.ruotsin_valilla_ajokorttien,
  Statutes.norjan_valilla_ajokorttien,
  Statutes.ruotsin_valisen_vastuumaarayksia,
  Statutes.lapuan_hiippakunnan_perustamisesta,
  Statutes.tilusvaihdosta_osakeyhtio_vuoksennis,
  Statutes.yhdistyneiden_kansakuntien_peruskirj_1956,
  Statutes.kolttien_asuttamisesta_lain,
  Statutes.piikkion_mynamaen_kihlakuntien,
  Statutes.tieteellis_teknillisesta_yhteistoimi,
  Statutes.tuomioistuimen_toimivallan_rajoittam,
  Statutes.tasavallan_sosialististen_neuvostota_1955,
  Statutes.intian_valisen_alusten,
  Statutes.hyrynsalmen_sotkamon_reittien,
  Statutes.etela_afrikan_liittovaltion,
  Statutes.maailmanpostisopimuksen_voimaansaatt_1954,
  Statutes.metalli_laivanrakennusteollisuuden_t,
  Statutes.merenkulunopettajan_tutkinnosta,
  Statutes.hangon_valtionsataman_nostokurkien,
  Statutes.hangon_valtionsatamassa_suoritettavi,
  Statutes.hangon_valtionsatamassa_kannettavien,
  Statutes.merenkulkulaitoksen_alusten_virkojen_1953,
  Statutes.kanavalaitoksen_taksasta,
  Statutes.maaraajasta_jonka_kuluessa,
  Statutes.posti_lennatinlaitoksen_talouden,
  Statutes.autovastuulaissa_saadettyjen_korvaus,
  Statutes.merenkulkuhallintoon_kuuluvien_toimi,
  Statutes.metalli_laivanrakennusteollisuuden_t_1950,
  Statutes.lastenkotien_valtionavusta,
  Statutes.merenkulkumaksujen_valiaikaisesta_ko,
  Statutes.lastenkotien_vuosimenoihin_vuonna,
  Statutes.eraitten_italian_kauppa,
  Statutes.tsekkoslovakian_valisen_lentoliikenn,
  Statutes.merenkulkulaitoksen_virkojen_tointen,
  Statutes.aluksenmittauksesta_kauppa_alusten,
  Statutes.laivahoyrykattilain_katsastuksesta_s,
  Statutes.evankelis_luterilaisten_seurakuntien_1949,
  Statutes.amerikan_yhdysvaltain_valisen_1949,
  Statutes.alankomaiden_valisen_lentoliikenneso,
  Statutes.tanskan_valisen_lentoliikennesopimuk,
  Statutes.ruotsin_valisen_lentoliikennesopimuk,
  Statutes.norjan_valisen_lentoliikennesopimuks,
  Statutes.eraitten_kunnallisten_lautakuntien,
  Statutes.maailmanpostisopimuksen_voimaansaatt_1949,
  Statutes.evankelisluterilaisten_seurakuntien,
  Statutes.yksityisten_rautateiden_liittamisest,
  Statutes.pohjois_kuntien_toiminnan,
  Statutes.pohjoismaista_postiliittoa_koskevan_1948,
  Statutes.joka_sisaltaa_valiaikaisia,
  Statutes.alueluovutuksen_johdosta_toimintansa
]

private def liikenneJaViestintaministerioHakemistoStatutesPart2 : List StatuteId := [
  Statutes.autonkuljettajan_toimien_perustamise,
  Statutes.evankelisluterilaisten_seurakuntien_1947,
  Statutes.pohjoismaista_postiliittoa_koskevan_1947,
  Statutes.sisaltava_valiaikaisia_maarayksia,
  Statutes.tiedoitustoiminnan_valiaikaisesta_va,
  Statutes.maksuista_sisaisessa_lennatinliikent,
  Statutes.tasavallan_sosialististen_neuvostota_1946,
  Statutes.tanskan_islannin_norjan_1946,
  Statutes.tasavallan_sosialististen_neuvostota_1946_710,
  Statutes.sisaltava_valiaikaisia_maarayksia_1946,
  Statutes.saksalaisille_kuuluneiden_lakanneide,
  Statutes.puhelinkeskuksen_hoitajan_toimen
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (92 statutes). -/
def liikenneJaViestintaministerioHakemistoStatutes : List StatuteId :=
  liikenneJaViestintaministerioHakemistoStatutesPart1 ++ liikenneJaViestintaministerioHakemistoStatutesPart2

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` statutory anchors for flagship LVM instruments:
    - Universal Postal Convention Decree (431/1960): Finlex anchor 1.1.1960
    - Nordic Postal Union Convention Decree (206/1960): Finlex anchor 1.1.1960
    - Canal Administration Tariff Decree (230/1952): Finlex anchor 1.1.1952
    - Motor Vehicle Liability Compensation Limits Act (339/1951): Finlex anchor 1.1.1951 -/
inductive LVMHakemistoInstrument where
  | universalPostal1960
  | nordicPostalUnion1960
  | canalTariff1952
  | motorLiabilityLimitsAct1951
  deriving DecidableEq, Repr

def lvmHakemistoStatute : LVMHakemistoInstrument → StatuteId
  | .universalPostal1960 => Statutes.maailmanpostisopimuksen_voimaansaatt
  | .nordicPostalUnion1960 => Statutes.pohjoismaista_postiliittoa_koskevan
  | .canalTariff1952 => Statutes.kanavalaitoksen_taksasta
  | .motorLiabilityLimitsAct1951 => Statutes.autovastuulaissa_saadettyjen_korvaus

def lvmHakemistoIssuedAnchor : LVMHakemistoInstrument → Date
  | .universalPostal1960 => { year := 1960, month := 1, day := 1 }
  | .nordicPostalUnion1960 => { year := 1960, month := 1, day := 1 }
  | .canalTariff1952 => { year := 1952, month := 1, day := 1 }
  | .motorLiabilityLimitsAct1951 => { year := 1951, month := 1, day := 1 }

def isLVMHakemistoInForceOn (inst : LVMHakemistoInstrument) (d : Date) : Bool :=
  decide (lvmHakemistoIssuedAnchor inst ≤ d)

theorem lvm_hakemisto_rules_and_registry :
    liikenneJaViestintaministerioHakemistoStatutes.length = 92 ∧
    (lvmHakemistoStatute .motorLiabilityLimitsAct1951).rank = .actOfParliament ∧
    isLVMHakemistoInForceOn .universalPostal1960 { year := 1960, month := 1, day := 1 } = true ∧
    isLVMHakemistoInForceOn .canalTariff1952 { year := 1951, month := 12, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [liikenneJaViestintaministerioHakemistoStatutes, List.length_append]
  rfl

end FinnishLaw.Digest.LiikenneJaViestintaministerioHakemisto
