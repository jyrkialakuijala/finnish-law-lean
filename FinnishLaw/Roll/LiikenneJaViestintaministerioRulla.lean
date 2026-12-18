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
# Ministry of Transport & Communications Statutory Roll Catalogue (226 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (226 catalogued statutes):
- Laki tie- ja katuverkon tietojärjestelmästä annetun lain kumoamisesta (993/2025): `/akn/fi/act/statute-consolidated/2025/993/fin@`
- Laki alusturvallisuuden valvonnasta annetun lain 2 §:n muuttamisesta annetun lain kumoamisesta (1119/2024): `/akn/fi/act/statute-consolidated/2024/1119/fin@`
- Laki Ruotsin kanssa taksiliikenteestä tiellä tehdyn sopimuksen muuttamisesta tehdystä sopimuksesta (343/2023): `/akn/fi/act/statute-consolidated/2023/343/fin@`
- Laki liikenteen palveluista annetun lain väliaikaisesta muuttamisesta annetun lain sekä laivaväestä ja aluksen turvallisuusjohtamisesta annetun lain 13 §:n väliaikaisesta muuttamisesta annetun lain kumoamisesta (229/2021): `/akn/fi/act/statute-consolidated/2021/229/fin@`
- Laki kevytautoja koskevien lakien kumoamisesta (710/2020): `/akn/fi/act/statute-consolidated/2020/710/fin@`
- Laki tieliikennelain muuttamisesta annetun lain kumoamisesta (1042/2019): `/akn/fi/act/statute-consolidated/2019/1042/fin@`
-/

namespace FinnishLaw.Roll.LiikenneJaViestintaministerioRulla

open FinnishLaw.Core

private def liikenneJaViestintaministerioRullaStatutesPart1 : List StatuteId := [
  Statutes.tie_katuverkon_tietojarjestelmasta,
  Statutes.aluksen_teknisesta_turvallisuudesta,
  Statutes.merenkulun_ymparistonsuojelulain_muu,
  Statutes.alusturvallisuuden_valvonnasta_lain,
  Statutes.merenkulun_ymparistonsuojelulain_muu_2025,
  Statutes.alusturvallisuuden_valvonnasta_lain_2025,
  Statutes.merenkulun_ymparistonsuojelulain_muu_2025_906,
  Statutes.sakon_lain_n,
  Statutes.ymparistonsuojelulain_a_n,
  Statutes.merilain_luvun_a,
  Statutes.jatelain_muuttamisesta_lain,
  Statutes.ruotsin_kanssa_taksiliikenteesta,
  Statutes.alusturvallisuuden_valvonnasta_lain_2024,
  Statutes.ruotsin_kanssa_taksiliikenteesta_2023,
  Statutes.liikenne_viestintaministerion_ilmoit_2022,
  Statutes.ajoneuvon_renkaiden_nastoista,
  Statutes.liikenteen_palveluista_lain,
  Statutes.l_luokan_ajoneuvon,
  Statutes.kevytautoja_koskevien_lakien,
  Statutes.saannollisen_ro_ro,
  Statutes.tiekuljetussopimuslain_muuttamisesta,
  Statutes.tieliikennelain_muuttamisesta_lain,
  Statutes.kansainvalisesta_tieliikenteesta_ven,
  Statutes.liikenne_viestintaministerion_ilmoit_2019,
  Statutes.merenkulun_ymparistonsuojelulain_muu_2018,
  Statutes.taksiliikenteessa_kaytettavan_esteet,
  Statutes.taksiliikenteen_kuluttajilta_peritta,
  Statutes.rataverolain_kumoamisesta,
  Statutes.tieliikenteen_turvaamisesta_liikenne,
  Statutes.laivavaen_luetteloinnista_lain,
  Statutes.vaarallisten_aineiden_kuljetuksista_2018,
  Statutes.liikenne_viestintaministerion_ilmoit_2018,
  Statutes.alusten_aiheuttaman_meren_2017_412,
  Statutes.erikoiskuljetuksista_erikoiskuljetus,
  Statutes.laivapaivakirjan_konepaivakirjan_pit,
  Statutes.painolastivesien_sedimenttien_valvon_2017,
  Statutes.matkustajien_matkatavaroiden_kuljett_2017,
  Statutes.merilain_muuttamisesta_lain,
  Statutes.meriliikenteessa_kaytettavien_aluste_2017,
  Statutes.kauppa_teollisuusministerion_paatoks,
  Statutes.kansainvalisesta_tieliikenteesta_ven_2016,
  Statutes.kansainvalisesta_tieliikenteesta_ven_2016_128,
  Statutes.ehdolliseen_paasyyn_perustuvien,
  Statutes.vaarallisten_aineiden_kuljetuksesta_2015,
  Statutes.liikenneturvallisuusasiain_neuvottel,
  Statutes.ehdolliseen_paasyyn_perustuvien_2015,
  Statutes.kansainvalisesta_maantieliikenteesta,
  Statutes.auton_rakenteen_muuttamisesta,
  Statutes.kuljettajantutkintotoiminnan_kumoami,
  Statutes.merioikeudellisia_vaateita_koskevan,
  Statutes.lastimaksusta_lain_kumoamisesta,
  Statutes.alusten_aiheuttaman_meren_2014_1113,
  Statutes.turvallisista_konteista_vuonna_2014,
  Statutes.yksityisista_yleisista_satamista,
  Statutes.kansainvalisesta_maantieliikenteesta_2014,
  Statutes.sotilasajoneuvoasetuksen_liikennemin,
  Statutes.alusturvallisuudesta_annettujen_aset,
  Statutes.meriliikennetietojen_keraamisesta_me,
  Statutes.aluksenmittauksesta_annettujen_asetu,
  Statutes.lentoliikennesopimuksen_muuttamisest,
  Statutes.liikenne_viestintaministerion_ilmoit_2012,
  Statutes.alusten_radiolaitteista_kumoamisesta,
  Statutes.luotsausliikelaitoksen_muuttamisesta,
  Statutes.alusten_katsastuksista_kumoamisesta,
  Statutes.ilmailulaitoksen_muuttamisesta_osake,
  Statutes.varustamoliikelaitoksen_muuttamisest,
  Statutes.merenkulkulaitoksen_tuotantotoiminna,
  Statutes.linja_autojen_rakenteesta,
  Statutes.meriliikenteessa_kaytettavien_aluste_2009,
  Statutes.merilain_muuttamisesta_lain_2009,
  Statutes.merimieselakelain_n_muuttamisesta,
  Statutes.merentutkimuslaitoksen_maksullisista,
  Statutes.erailta_matkustaja_aluksilta_2008,
  Statutes.tyottomyysetuuksien_rahoituksesta_la,
  Statutes.tyontekijan_elakelain_n,
  Statutes.merimieselakelain_n_muuttamisesta_2008,
  Statutes.ulkomaalaislain_n_muuttamisesta_2008,
  Statutes.tonnistoverolain_n_muuttamisesta,
  Statutes.merentutkimuslaitoksesta_lain_kumoam,
  Statutes.tieliikelaitoksen_muuttamisesta_osak,
  Statutes.erinaisten_meriapua_meripelastusta,
  Statutes.erailta_matkustaja_aluksilta_2007,
  Statutes.ulkomaanliikenteen_kauppa_alusluette,
  Statutes.merilain_luvun_n,
  Statutes.merilain_muuttamisesta_lain_2007,
  Statutes.liikenne_viestintaministerion_ilmoit_2007,
  Statutes.kuljettajantutkintotoiminnan_liikenn,
  Statutes.ulkomaanliikenteen_kauppa_alusluette_2006,
  Statutes.vaarallisten_aineiden_kuljetuksesta_2005,
  Statutes.aluksista_aiheutuvan_vesien_2005,
  Statutes.vastikemaan_luovuttamisesta_yleista,
  Statutes.merilain_luvun_n_2005,
  Statutes.tavaraliikenteen_logistiikan_neuvott,
  Statutes.vuoden_merioikeudellisia_vaateita,
  Statutes.merioikeudellisia_vaateita_koskevan_2004,
  Statutes.ulkomaanliikenteen_kauppa_alusluette_2004,
  Statutes.rajavartiolaitoksesta_lain_muuttamis,
  Statutes.alusrekisterilain_muuttamisesta_lain,
  Statutes.merilain_luvun_muuttamisesta,
  Statutes.pohjois_atlantin_jaavartion
]

private def liikenneJaViestintaministerioRullaStatutesPart2 : List StatuteId := [
  Statutes.oljyn_aiheuttamasta_pilaantumisvahin_2003,
  Statutes.oljyn_aiheuttamien_pilaantumisvahink_2003,
  Statutes.merilain_luvun_muuttamisesta_2003,
  Statutes.ilmailulaitoksen_ilmoitus_ilmailumaa,
  Statutes.ulkomaanliikenteen_kauppa_alusluette_2002,
  Statutes.oljyn_aiheuttamien_pilaantumisvahink_2002,
  Statutes.liikenne_viestintaministerion_ilmoit_2002,
  Statutes.liikenne_viestintaministerion_tiedon,
  Statutes.vaarallisten_aineiden_kuljetuksesta_2001,
  Statutes.ulkomaanliikenteen_kauppa_alusluette_2001,
  Statutes.ilmailulaitoksen_ilmoitus_ilmailumaa_2001,
  Statutes.ulkomaanliikenteen_kauppa_alusluette_2000,
  Statutes.liikenneturvallisuusviranomaisesta_k,
  Statutes.merioikeudellisia_vaateita_koskevan_2000,
  Statutes.aluksista_aiheutuvan_vesien_2000,
  Statutes.kansainvalisessa_posti_teleliikentee,
  Statutes.pohjoismaiden_valisesta_pikatiedotus,
  Statutes.kanadan_kanssa_kummankin_1999,
  Statutes.tieliikennelain_muuttamisesta_lain_1999,
  Statutes.ilmailulaitoksen_ilmoitus_ilmailumaa_1999,
  Statutes.liikenneministerion_paatos_joukkolii_1998,
  Statutes.raskoneen_muuttamisesta_osakeyhtioks,
  Statutes.merenkulkuhallituksen_ilmoitus_paato,
  Statutes.aluksista_aiheutuvista_oljyvahingois,
  Statutes.kauppa_alusten_merikelpoisuuden,
  Statutes.merilain_muuttamisesta_lain_1996,
  Statutes.aluksen_takavarikkoa_koskevan,
  Statutes.liikenneministerion_ilmoitus_eraasta,
  Statutes.autorekisterikeskuksen_muuttamisesta,
  Statutes.rautatiehenkilokunnan_oikeudesta_saa,
  Statutes.viransijaisuuspalkkioista_valtionrau,
  Statutes.valtionrautateiden_muuttamisesta_osa,
  Statutes.liikennetarvikkeiden_kaupasta_asennu,
  Statutes.liikenneministerion_paatos_ajokortti,
  Statutes.tieliikennelain_muuttamisesta_lain_1995,
  Statutes.merenkulkuhallituksen_ilmoitus_meren,
  Statutes.merioikeudellisen_vastuun_vuoksi_1994,
  Statutes.valtionrautateiden_vakinaisen_virkam,
  Statutes.merilain_merioikeudellisen_vastuun,
  Statutes.luvanvaraisesta_henkiloliikenteesta,
  Statutes.luvanvaraisesta_tavaraliikenteesta_t_1994,
  Statutes.kaupunkien_satamanpitoon_liittyvien,
  Statutes.tieliikennelain_muuttamisesta_lain_1994,
  Statutes.ilmailulaitoksesta_n_kumoamisesta,
  Statutes.luotsausasetuksen_a_luvun,
  Statutes.tieliikenteen_ajo_lepoajoista,
  Statutes.posti_telelaitoksen_muuttamisesta,
  Statutes.merilain_n_muuttamisesta,
  Statutes.tieliikennelain_muuttamisesta_lain_1993,
  Statutes.kaapelilahetystoiminnasta_lain_muutt,
  Statutes.ilmailulain_muuttamisesta_lain,
  Statutes.ilmailulaitoksesta_lain_n_1993,
  Statutes.posti_telelaitoksesta_lain,
  Statutes.liikenneministerion_paatos_sisajohto,
  Statutes.liikenneministerion_paatos_radiolahe,
  Statutes.liikenneministerion_paatos_linja_1992,
  Statutes.liikenneministerion_paatos_telepaate,
  Statutes.liikenneministerion_paatos_televisio,
  Statutes.autorekisterikeskuksen_sen_katsastus,
  Statutes.radiolain_teletoimintalain_nojalla,
  Statutes.ilmatieteen_laitoksen_suoritteista,
  Statutes.merenkulkulaitoksen_suoritteista_per,
  Statutes.tielaitoksen_suoritteista_perittavis,
  Statutes.virkalahetysoikeudesta_postiliikente,
  Statutes.merentutkimuslaitoksen_maksuista_kum,
  Statutes.alusten_radioasemien_katsastusmaksui,
  Statutes.luotsausmaksuista_kumoamisesta,
  Statutes.posti_telelaitoksesta_n,
  Statutes.liikenneministerion_paatos_radiolahe_1991,
  Statutes.ulkomaanliikenteen_lastialusten_kilp,
  Statutes.liikenneministerion_paatos_polkupyor,
  Statutes.liikenneministerion_eraan_viran_1991,
  Statutes.ammattimaisen_moottoriajoneuvoliiken,
  Statutes.yksityisista_teista_muuttamisesta,
  Statutes.postiliikenneasetuksen_kumoamisesta,
  Statutes.turun_asennuspajan_osakeyhtioksi,
  Statutes.yksityisista_teista_lain,
  Statutes.liikenneministerion_paatos_telemaksu,
  Statutes.liikenneministerion_paatos_erailta,
  Statutes.liikenneministerion_paatos_keskuslen,
  Statutes.liikenneministerion_paatos_radiolait,
  Statutes.valtionrautateiden_posti_telelaitoks_1990,
  Statutes.lehtien_postimaksuja_kasittelevasta,
  Statutes.liikenneministerion_hallinnonalan_vi_1990,
  Statutes.autorekisterikeskuksen_virkojen_nimi,
  Statutes.liikenneministerion_paatos_ajoneuvoj_1989,
  Statutes.liikenneministerion_paatos_maa,
  Statutes.liikenneministerion_paatos_henkilo,
  Statutes.liikenneministerion_sen_hallinnonala_1989_302,
  Statutes.liikenneministerion_hallinnonalan_vi_1989_773,
  Statutes.tie_vesirakennuslaitoksen_virkojen_1989,
  Statutes.merenkulkulaitoksen_virkojen_nimien,
  Statutes.liikenneministerion_paatos_alhaisemm,
  Statutes.liikenneministerion_paatos_dieselkay,
  Statutes.liikenneministerion_paatos_henkilo_1988,
  Statutes.posti_telelaitoksen_virkojen_1988_839,
  Statutes.yhdistyneiden_kansakuntien_kanssa_1987,
  Statutes.virkapuhelimista_puhelinkustannusten,
  Statutes.moottorikulkuneuvojen_vuokra_autojen,
  Statutes.sisaasiainministerion_paatos_kuntaja_1987
]

private def liikenneJaViestintaministerioRullaStatutesPart3 : List StatuteId := [
  Statutes.sanoma_aikakauslehdista_postiliikent_1987,
  Statutes.laivatyoturvallisuuslain_kumoamisest,
  Statutes.tiedonanto_presidenttiehdokkaista_1987,
  Statutes.paatos_rajan_maaraamisesta_1986_455,
  Statutes.suoraan_julkaisijalta_tilattavien,
  Statutes.paatos_kuntajaon_muuttamisesta_1985,
  Statutes.paatos_kuntajaon_muuttamisesta_1985_564,
  Statutes.paatos_kuntajaon_muuttamisesta_1985_565,
  Statutes.paatos_kuntajaon_muuttamisesta_1985_563,
  Statutes.paatos_kuntajaon_muuttamisesta_1985_559,
  Statutes.paatos_kuntajaon_muuttamisesta_1985_343,
  Statutes.paatos_kuntajaon_muuttamisesta_1985_566,
  Statutes.paatos_kuntajaon_muuttamisesta_1985_428,
  Statutes.norjan_ruotsin_tanskan_1985,
  Statutes.paatos_kuntajaon_muuttamisesta_1984_289,
  Statutes.paatos_kuntajaon_muuttamisesta_1984_290,
  Statutes.paatos_kuntajaon_muuttamisesta_1984_288,
  Statutes.paatos_kuntajaon_muuttamisesta_1984_293,
  Statutes.pohjoismaiden_valisen_kuljetusten,
  Statutes.paatos_rajan_maaraamisesta_1983_226,
  Statutes.virka_itsehallinnon_liikennepaikkoje,
  Statutes.paatos_kuntajaon_muuttamisesta_1982,
  Statutes.paatos_kuntajaon_muuttamisesta_1982_467,
  Statutes.paatos_kuntajaon_muuttamisesta_1982_156,
  Statutes.paatos_kuntajaon_muuttamisesta_1982_332,
  Statutes.lastenkotien_valtionavusta_lain
]

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (226 statutes). -/
def liikenneJaViestintaministerioRullaStatutes : List StatuteId :=
  liikenneJaViestintaministerioRullaStatutesPart1 ++ liikenneJaViestintaministerioRullaStatutesPart2 ++ liikenneJaViestintaministerioRullaStatutesPart3

private theorem liikenneJaViestintaministerioRullaStatutes_length : liikenneJaViestintaministerioRullaStatutes.length = 226 := by
  simp only [liikenneJaViestintaministerioRullaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex lifecycles for flagship LVM acts in this roll:
    - Road & Street Network Info System Repeal Act (993/2025): issued 14.11.2025, eff. 1.1.2026
    - Light-Car Acts Repeal (710/2020): issued 22.10.2020, eff. 1.11.2020
    - Railway Tax Repeal Act (999/2018): issued 23.11.2018, eff. 1.1.2019 -/
inductive LVMRullaInstrument where
  | roadNetworkInfoRepeal2025
  | lightCarActsRepeal2020
  | railwayTaxRepeal2018
  deriving DecidableEq, Repr

def lvmRullaStatute : LVMRullaInstrument → StatuteId
  | .roadNetworkInfoRepeal2025 => Statutes.tie_katuverkon_tietojarjestelmasta
  | .lightCarActsRepeal2020 => Statutes.kevytautoja_koskevien_lakien
  | .railwayTaxRepeal2018 => Statutes.rataverolain_kumoamisesta

def lvmRullaLifecycle : LVMRullaInstrument → StatuteLifecycle
  | .roadNetworkInfoRepeal2025 => {
      enactedOn := { year := 2025, month := 11, day := 14 }
      inForce := { validFrom := { year := 2026, month := 1, day := 1 }, validTo := none }
    }
  | .lightCarActsRepeal2020 => {
      enactedOn := { year := 2020, month := 10, day := 22 }
      inForce := { validFrom := { year := 2020, month := 11, day := 1 }, validTo := none }
    }
  | .railwayTaxRepeal2018 => {
      enactedOn := { year := 2018, month := 11, day := 23 }
      inForce := { validFrom := { year := 2019, month := 1, day := 1 }, validTo := none }
    }

def isLVMRullaInForceOn (inst : LVMRullaInstrument) (d : Date) : Bool :=
  (lvmRullaLifecycle inst).inForce.contains d

theorem lvm_rulla_rules_and_registry :
    liikenneJaViestintaministerioRullaStatutes.length = 226 ∧
    (lvmRullaStatute .roadNetworkInfoRepeal2025).rank = .actOfParliament ∧
    isLVMRullaInForceOn .roadNetworkInfoRepeal2025 { year := 2026, month := 1, day := 1 } = true ∧
    isLVMRullaInForceOn .lightCarActsRepeal2020 { year := 2020, month := 10, day := 31 } = false := by
  exact ⟨liikenneJaViestintaministerioRullaStatutes_length, rfl, by decide, by decide⟩

end FinnishLaw.Roll.LiikenneJaViestintaministerioRulla
