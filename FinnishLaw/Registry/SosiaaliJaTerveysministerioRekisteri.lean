import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of Social Affairs & Health Historical Registry Expansion (113 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 113 live consolidated statutes):
- Laki vuodelta 1975 suoritettavan vakuutetun ja työnantajan kansaneläkemaksun korottamisesta (1098/1974): `/akn/fi/act/statute-consolidated/1974/1098/fin@`
- Asetus eräiden sosiaali- ja terveysministeriön virkojen ja toimien lakkauttamisesta ja perustamisesta (74/1974): `/akn/fi/act/statute-consolidated/1974/74/fin@`
- Asetus Pohjoismaiden välisen sosiaaliturvasopimuksen muutoksen voimaansaattamisesta (59/1974): `/akn/fi/act/statute-consolidated/1974/59/fin@`
- Laki työnantajan työttömyysvakuutusmaksun suuruudesta vuonna 1975 (976/1974): `/akn/fi/act/statute-consolidated/1974/976/fin@`
- Laki eläkeoikeuden valintaa koskevan ilmoituksen tekemisestä eräissä tapauksissa (1002/1973): `/akn/fi/act/statute-consolidated/1973/1002/fin@19740755`
- Asetus sosiaali- ja terveysministeriön sekä sen hallinnonalan eräiden virkojen perustamisesta ja lakkauttamisesta (587/1973): `/akn/fi/act/statute-consolidated/1973/587/fin@`
- Asetus eräiden sosiaali- ja terveysministeriön hallinnonalan virkojen perustamisesta ja lakkauttamisesta (629/1973): `/akn/fi/act/statute-consolidated/1973/629/fin@`
- Asetus sosiaali- ja terveysministeriön hallinnonalan eräiden virkojen perustamisesta ja lakkauttamisesta (468/1973): `/akn/fi/act/statute-consolidated/1973/468/fin@`
-/

namespace FinnishLaw.Registry.SosiaaliJaTerveysministerioRekisteri

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioRekisteriStatutesPart1 : List StatuteId := [
  Statutes.vuodelta_suoritettavan_vakuutetun_1974_1098,
  Statutes.sosiaali_terveysministerion_virkojen_1974_74,
  Statutes.pohjoismaiden_valisen_sosiaaliturvas,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1974,
  Statutes.elakeoikeuden_valintaa_koskevan_1973,
  Statutes.sosiaali_terveysministerion_sen_1973,
  Statutes.sosiaali_terveysministerion_hallinno_1973,
  Statutes.sosiaali_terveysministerion_hallinno_1973_468,
  Statutes.sosiaali_terveysministerion_hallinno_1973_117,
  Statutes.sosiaali_terveysministerion_hallinno_1973_368,
  Statutes.sosiaali_terveysministerion_hallinno_1973_64,
  Statutes.valitusoikeuden_kieltamisesta_vuosie_1973,
  Statutes.vuodelta_suoritettavan_vakuutetun_1973,
  Statutes.oulun_laaninsairaalan_virkojen,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1973,
  Statutes.sosiaali_terveysministerion_hallinno_1972,
  Statutes.sosiaali_terveysministerion_hallinno_1972_116,
  Statutes.sosiaali_terveysministerion_hallinno_1972_590,
  Statutes.terveyskeskusten_laakarien_hammaslaa,
  Statutes.terveyskeskuksen_terveydenhoitajan_p,
  Statutes.sosialististen_neuvostotasavaltain_l_1972,
  Statutes.sosiaali_terveysministerion_hallinno_1972_454,
  Statutes.vakuutetun_kansanelakevakuutusmaksun_1972,
  Statutes.sosiaali_terveysministerion_hallinno_1972_402,
  Statutes.vuodelta_suoritettavan_vakuutetun_1972,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1972,
  Statutes.elainlaakintahuollosta_ahvenanmaan_m,
  Statutes.sosiaali_terveysministerion_alaisen,
  Statutes.sosiaali_terveysministerion_hallinno_1971,
  Statutes.huoltoapulain_n_momentissa,
  Statutes.sosiaalihuollon_terveyden_sairaanhoi,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1971,
  Statutes.maatalousministerion_elainlaakintaos,
  Statutes.sosiaali_terveysministerion_virkojen_1970,
  Statutes.laakintolaitoksen_virkojen_toimien,
  Statutes.invaliidihuoltolaissa_tarkoitetusta_1970,
  Statutes.hammaslaakarien_yhteispohjoismaisia,
  Statutes.sosiaali_terveysministerion_toimien,
  Statutes.alkoholikemistin_viran_lakkauttamise,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1970,
  Statutes.sosiaali_terveysministerion_hallinno_1969,
  Statutes.valitusoikeuden_kieltamisesta_rintam,
  Statutes.vuodelta_suoritettavan_vakuutetun_1969,
  Statutes.sosiaali_terveysministerion_virkojen_1969,
  Statutes.kajaanin_yleisen_sairaalan,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1969,
  Statutes.denaturoiduista_alkoholipitoisista_a,
  Statutes.keskioluesta,
  Statutes.tapaturmavakuutuslain_n_momentissa_1968,
  Statutes.vakiviinasta_alkoholivalmisteista,
  Statutes.sosiaali_terveysministerion_tehtavis,
  Statutes.alkoholijuomien_myynnista_ulkomaiden,
  Statutes.alkoholiyhtion_hallintoneuvoston_joh,
  Statutes.sosiaali_terveysministerion_sen_1968,
  Statutes.sosiaaliministerion_sen_alaisten,
  Statutes.alkoholijuomaverosta_lain,
  Statutes.poikkeuksista_valtakunnallisista_tyo_1968,
  Statutes.valitusoikeuden_kieltamisesta_rintam_1968,
  Statutes.yksityisten_sairaanhoito_huoltolaito,
  Statutes.vuodelta_suoritettavan_vakuutetun_1968,
  Statutes.vanhemman_hallitussihteerin_viran_1968,
  Statutes.amerikan_yhdysvaltain_valisen,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1968,
  Statutes.sairaalassa_sateilyvahingollisessa_t,
  Statutes.kunnallisista_yleissairaaloista,
  Statutes.piirielainlaakarien_ohjesaannoista,
  Statutes.vuodelta_suoritettavan_vakuutetun_1967,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1967,
  Statutes.elainlaakintahuoltoasetus,
  Statutes.sairaanhoitolaitosten_henkilokunnan,
  Statutes.valiaikaisista_poikkeussaannoksista_1966,
  Statutes.laakintolaitoksen_virkojen_perustami,
  Statutes.valtioneuvoston_oikeudesta_myyda,
  Statutes.vuodelta_suoritettavan_vakuutetun_1966,
  Statutes.eraan_ilmajoen_kunnassa,
  Statutes.tornion_yleisen_sairaalan,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1966,
  Statutes.liikennevakuutuskorvausta_saavien_in,
  Statutes.keskussairaalapiirien_kuntainliitoll,
  Statutes.tapaturmavakuutuslaissa_saadettyjen
]

private def sosiaaliJaTerveysministerioRekisteriStatutesPart2 : List StatuteId := [
  Statutes.aluevaihdon_toimittamisesta_oy,
  Statutes.sairaaloiden_virkojen_toimien,
  Statutes.vuoden_merimiestulosta_suoritettavan,
  Statutes.vuoden_merimiestulosta_suoritettavan_1965,
  Statutes.kansanelakelaitoksen_varojen_sijoitt,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1965,
  Statutes.hammasteknikon_toimen_harjoittamises,
  Statutes.kunnallisista_terveyssisarista_lain,
  Statutes.yksityisista_sairaanhoito_tutkimusla,
  Statutes.valiaikaisista_poikkeussaannoksista_1964,
  Statutes.chlorpromazine_nimisen_aineen,
  Statutes.oulun_laaninsairaalan_korva,
  Statutes.sairausvakuutusmaksun_poikkeuksellis,
  Statutes.oulun_laaninsairaalan_virkojen_1964,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1964,
  Statutes.kansanelakelain_b_ssa,
  Statutes.lyhytaikaisissa_tyosuhteissa_olevien_1963,
  Statutes.sairausvakuutuslain_voimaantulosta,
  Statutes.sosiaaliministerion_alaisten_hallinn,
  Statutes.tyottomyyskorvauksesta,
  Statutes.maatalousministerion_elainlaakintaos_1963,
  Statutes.kansanelakelaissa_saadettyjen_elakke_1963,
  Statutes.valtioneuvoston_oikeudesta_myyda_1963,
  Statutes.laakintolaitoksen_virkojen_toimien_1963,
  Statutes.tampereen_yleisen_sairaalan,
  Statutes.tyonantajan_tyottomyysvakuutusmaksun_1963,
  Statutes.lapsiperheiden_asumistuesta,
  Statutes.tyonantajan_lapsilisa_kansanelakemak,
  Statutes.valiaikaisista_poikkeussaannoksista_1962,
  Statutes.rajavartiolaitoksen_viran_toimen_1962,
  Statutes.sosiaaliministerion_sen_alaisten_1962,
  Statutes.tyonantajan_lapsilisa_kansanelakemak_1962,
  Statutes.tyonantajan_lapsilisa_kansanelakemak_1962_653
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (113 statutes). -/
def sosiaaliJaTerveysministerioRekisteriStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioRekisteriStatutesPart1 ++ sosiaaliJaTerveysministerioRekisteriStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship STM alcohol & insurance decrees:
    - Medium Beer Decree (Asetus keskioluesta, 645/1968): consolidated eff. 15.5.1991
    - Accident Insurance 57 § Decree (697/1968): 1.1.1969
    - Hospital Radiation Workers Annual Leave Decree (175/1967): 1.12.1990 -/
inductive STMRekisteriInstrument where
  | mediumBeerDecree1968
  | accidentInsuranceSec57Decree1968
  | hospitalRadiationLeave1967
  deriving DecidableEq, Repr

def stmRekisteriStatute : STMRekisteriInstrument → StatuteId
  | .mediumBeerDecree1968 => Statutes.keskioluesta
  | .accidentInsuranceSec57Decree1968 => Statutes.tapaturmavakuutuslain_n_momentissa_1968
  | .hospitalRadiationLeave1967 => Statutes.sairaalassa_sateilyvahingollisessa_t

def stmRekisteriEntryDate : STMRekisteriInstrument → Date
  | .mediumBeerDecree1968 => { year := 1991, month := 5, day := 15 }
  | .accidentInsuranceSec57Decree1968 => { year := 1969, month := 1, day := 1 }
  | .hospitalRadiationLeave1967 => { year := 1990, month := 12, day := 1 }

def isSTMRekisteriInForceOn (inst : STMRekisteriInstrument) (d : Date) : Bool :=
  decide (stmRekisteriEntryDate inst ≤ d)

theorem stm_rekisteri_rules_and_registry :
    sosiaaliJaTerveysministerioRekisteriStatutes.length = 113 ∧
    (stmRekisteriStatute .mediumBeerDecree1968).sdkNumber = "645" ∧
    isSTMRekisteriInForceOn .accidentInsuranceSec57Decree1968 { year := 1969, month := 1, day := 1 } = true ∧
    isSTMRekisteriInForceOn .accidentInsuranceSec57Decree1968 { year := 1968, month := 12, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [sosiaaliJaTerveysministerioRekisteriStatutes, List.length_append]
  rfl

end FinnishLaw.Registry.SosiaaliJaTerveysministerioRekisteri
