import FinnishLaw.Core.ProvenanceExpandedAM
import FinnishLaw.Core.ProvenanceExpandedAN
import FinnishLaw.Core.ProvenanceExpandedAO
import FinnishLaw.Core.ProvenanceExpandedAP
import FinnishLaw.Core.ProvenanceExpandedAQ
import FinnishLaw.Core.ProvenanceExpandedAR
import FinnishLaw.Core.ProvenanceExpandedAS
import FinnishLaw.Core.ProvenanceExpandedAT
import FinnishLaw.Core.Time

/-!
# Ministry of Economic Affairs & Employment Official Decisions & Annals Expansion (270 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 270 live consolidated statutes):
- Asetus maan seminaarien työmestarien ja puutarhurien palkkausetujen parantamisesta (31-001/1912): `/akn/fi/act/statute-consolidated/1912/31-001/fin@19120031`
- Asetus sisältävä selityksen voimassa oleviin määräyksiin työnjaotuksesta Suomen Suuriruhtinaanmaan Valtiosihteerinvirastossa ja Hänen Majesteettinsa Keisarin Suomen Kansliassa (2-003/1908): `/akn/fi/act/statute-consolidated/1908/2-003/fin@19080002`
- Asetus sisältävä johtosäännön Suomen kruununmetsiä varten asetettaville työnjohtajille (8-001/1908): `/akn/fi/act/statute-consolidated/1908/8-001/fin@19080008`
- Laki Liittokirja koskeva väkijuomain tuontia Afrikaan. (34-001/1908): `/akn/fi/act/statute-consolidated/1908/34-001/fin@19080034`
- Asetus toisen sihteerinviran perustamisesta Teollisuushallitukseen (8-001/1907): `/akn/fi/act/statute-consolidated/1907/8-001/fin@19070008`
- Asetus Teollisuushallituksen vahtimestarin palkkauksesta (29-006/1906): `/akn/fi/act/statute-consolidated/1906/29-006/fin@19060029`
- Asetus jolla 8 § valtaus- ja kaivossäännössä 12 p:ltä Marraskuuta 1883 muutetaan toisin kuuluvaksi (31-252/1902): `/akn/fi/act/statute-consolidated/1902/31-252/fin@19020031`
- Laki sähkölaitoksista valon synnyttämistä tahi voiman siirtoa varten. (9-001/1901): `/akn/fi/act/statute-consolidated/1901/9-001/fin@19280168`
-/

namespace FinnishLaw.Annals.TyoJaElinkeinoministerioVuosikirja

open FinnishLaw.Core

private def tyoJaElinkeinoministerioVuosikirjaStatutesPart1 : List StatuteId := [
  Statutes.maan_seminaarien_tyomestarien,
  Statutes.sisaltava_selityksen_voimassa,
  Statutes.sisaltava_johtosaannon_kruununmetsia,
  Statutes.liittokirja_vakijuomain_tuontia,
  Statutes.toisen_sihteerinviran_perustamisesta,
  Statutes.teollisuushallituksen_vahtimestarin,
  Statutes.jolla_valtaus_kaivossaannossa,
  Statutes.sahkolaitoksista_valon_synnyttamista,
  Statutes.niista_ehdoista_joilla,
  Statutes.kauppa_teollisuusministerion_paatos_1999,
  Statutes.turvavarastointiohjelmasta_vuonna_1999,
  Statutes.kauppa_teollisuusministerion_paatos_1998,
  Statutes.kauppa_teollisuusministerion_paatos_1998_415,
  Statutes.kauppa_teollisuusministerion_paatos_1998_1038,
  Statutes.liikkeen_ammatinharjoittajan_tyomatk_1998_52,
  Statutes.turvavarastointiohjelmasta_vuonna_1998,
  Statutes.kauppa_teollisuusministerion_paatos_1997,
  Statutes.kauppa_teollisuusministerion_paatos_1997_278,
  Statutes.kauppa_teollisuusministerion_paatos_1997_895,
  Statutes.kauppa_teollisuusministerion_paatos_1997_371,
  Statutes.turvavarastointiohjelmasta_vuonna_1997,
  Statutes.kauppa_teollisuusministerion_paatos_1996,
  Statutes.tyoministerion_paatos_merionnettomuu,
  Statutes.kauppa_teollisuusministerion_paatos_1996_1033,
  Statutes.kauppa_teollisuusministerion_paatos_1996_471,
  Statutes.turvavarastointiohjelmasta_vuonna_1996,
  Statutes.kauppa_teollisuusministerion_paatos_1996_215,
  Statutes.tukien_ilmoittamisessa_komissiolle,
  Statutes.kauppa_teollisuusministerion_paatos_1995,
  Statutes.kauppa_teollisuusministerion_paatos_1995_1424,
  Statutes.kauppa_teollisuusministerion_paatos_1995_1256,
  Statutes.kauppa_teollisuusministerion_paatos_1995_844,
  Statutes.tyoministerion_paatos_merionnettomuu_1995,
  Statutes.kauppa_teollisuusministerion_paatos_1995_1218,
  Statutes.huoltovarmuuden_tavoitteista_1995,
  Statutes.kauppa_teollisuusministerion_paatos_1995_827,
  Statutes.tyoministerion_paatos_ety,
  Statutes.tyoministerion_paatos_merimieslaissa,
  Statutes.kauppa_teollisuusministerion_paatos_1995_1123,
  Statutes.kauppa_teollisuusministerion_paatos_1995_478,
  Statutes.turvavarastointiohjelmasta_vuonna_1995,
  Statutes.maatalousperaisten_raaka_aineiden,
  Statutes.kauppa_teollisuusministerion_paatos_1995_1215,
  Statutes.kauppa_teollisuusministerion_paatos_1994,
  Statutes.tyoministerion_paatos_merionnettomuu_1994,
  Statutes.kauppa_teollisuusministerion_paatos_1994_909,
  Statutes.tyoministerion_paatos_rakennustyomai,
  Statutes.kauppa_teollisuusministerion_paatos_1994_197,
  Statutes.kauppa_teollisuusministerion_paatos_1994_551,
  Statutes.kauppa_teollisuusministerion_paatos_1994_293,
  Statutes.kauppa_teollisuusministerion_eraan_1994,
  Statutes.kauppa_teollisuusministerion_paatos_1994_1536,
  Statutes.kauppa_teollisuusministerion_eraan_1994_630,
  Statutes.kauppa_teollisuusministerion_paatos_1994_746,
  Statutes.kauppa_teollisuusministerion_paatos_1994_967,
  Statutes.kauppa_teollisuusministerion_paatos_1993,
  Statutes.kauppa_teollisuusministerion_paatos_1993_307,
  Statutes.turvavarastointiohjelmasta_vuonna_1993,
  Statutes.kauppa_teollisuusministerion_paatos_1993_435,
  Statutes.kauppa_teollisuusministerion_paatos_1993_1497,
  Statutes.kansallisista_mittauspaikoista,
  Statutes.kauppa_teollisuusministerion_paatos_1993_1417,
  Statutes.tyoministerion_paatos_merionnettomuu_1993,
  Statutes.tyoministerion_paatos_rajaytys,
  Statutes.kuluttajaviraston_paatos_kulutustava,
  Statutes.kasin_tehtavista_nostoista,
  Statutes.kauppa_teollisuusministerion_paatos_1993_1285,
  Statutes.eraan_viran_perustamisesta_1993,
  Statutes.kauppa_teollisuusministerion_hallinn_1993,
  Statutes.kauppa_teollisuusministerion_paatos_1993_1162,
  Statutes.kauppa_teollisuusministerion_paatos_1993_899,
  Statutes.kauppa_teollisuusministerion_paatos_1993_166,
  Statutes.nuorten_kesatyotuesta_1993,
  Statutes.kauppa_teollisuusministerion_paatos_1992,
  Statutes.kauppa_teollisuusministerion_paatos_1992_268,
  Statutes.tyoministerion_paatos_merionnettomuu_1992,
  Statutes.tyoministerion_paatos_ennen,
  Statutes.kauppa_teollisuusministerion_virkoje_1992,
  Statutes.kauppa_teollisuusministerion_paatos_1992_1560,
  Statutes.turvavarastointiohjelmasta_vuonna_1992
]

private def tyoJaElinkeinoministerioVuosikirjaStatutesPart2 : List StatuteId := [
  Statutes.kauppa_teollisuusministerion_paatos_1992_134,
  Statutes.tyollisyyspoliittisesta_rakennetuest,
  Statutes.nuorten_kesatyotuesta_1992,
  Statutes.kauppa_teollisuusministerion_paatos_1991,
  Statutes.kauppa_teollisuusministerion_paatos_1991_362,
  Statutes.kauppa_teollisuusministerion_paatos_1991_1188,
  Statutes.kauppa_teollisuusministerion_paatos_1991_1187,
  Statutes.kauppa_teollisuusministerion_paatos_1991_1653,
  Statutes.tavaroiden_tuonnista_viennista,
  Statutes.kauppa_teollisuusministerion_paatos_1991_1652,
  Statutes.kehitysaluerahasto_oy_n,
  Statutes.kauppa_teollisuusministerion_paatos_1991_1186,
  Statutes.turvavarastointiohjelmasta_vuonna_1991,
  Statutes.turvavarastointiohjelmasta_vuonna_1991_249,
  Statutes.kauppa_teollisuusministerion_paatos_1990,
  Statutes.kauppa_teollisuusministerion_paatos_1990_756,
  Statutes.kauppa_teollisuusministerion_paatos_1990_221,
  Statutes.kauppa_teollisuusministerion_paatos_1990_222,
  Statutes.investointi_kaynnistys_kehittamisavu,
  Statutes.yotyota_tekevalle_tyontekijalle,
  Statutes.yleisista_perusteista_joiden,
  Statutes.kunnan_tuotantorakennusten_korkotuki,
  Statutes.tyosuojeluhallituksen_paatos_asbesti,
  Statutes.tyoministerion_paatos_merimiehen,
  Statutes.kauppa_teollisuusministerion_paatos_1989,
  Statutes.turvavarastointiohjelmasta_vuonna_1989,
  Statutes.pientonniston_korkomenojen_alentamis_1989_331,
  Statutes.wartsila_meriteollisuus_oy,
  Statutes.rakennemuutosmaararahan_kayttoperust_1989,
  Statutes.kauppa_teollisuusministerion_paatos_1988,
  Statutes.hintasulun_aiheuttamien_tarkastusten,
  Statutes.nestemaisten_polttoaineiden_hinnoist,
  Statutes.kehitysaluerahasto_oy_utvecklingsomr,
  Statutes.pientonniston_korkomenojen_alentamis_1988,
  Statutes.turvavarastointiohjelmasta_vuonna_1988,
  Statutes.palkkasaataviin_rinnastettavien_saam,
  Statutes.ulkomaanliikenteen_lastialusten_kork_1988,
  Statutes.kauppa_teollisuusministerion_paatos_1987,
  Statutes.ruokaperunan_hintatason_vakaannuttam_1987,
  Statutes.kauppa_teollisuusministerion_paatos_1986,
  Statutes.maan_jakamisesta_tyovoimapiireihin,
  Statutes.tuontikaupparahastosta_1986,
  Statutes.paatos_tyon_suorittamisesta,
  Statutes.maaseudun_sahkoistamisen_tukemiseen,
  Statutes.paatos_tyoelakkeen_laskemisesta,
  Statutes.paatos_osamaksukaupan_lomakkeista,
  Statutes.paatos_tyorajoitteisten_henkiloiden,
  Statutes.paatos_vapaakauppaliiton_jasenvaltio,
  Statutes.paatos_vapaakauppaliiton_jasenvaltio_1986,
  Statutes.paatos_vapaakauppaliiton_jasenvaltio_1986_669,
  Statutes.paatos_korjausrakentamisen_suunnitte,
  Statutes.paatos_tyollisyystyotehtavissa_tyosk,
  Statutes.paatos_ruokaperunan_hintatason,
  Statutes.paatos_espanjasta_portugalista,
  Statutes.tuotekehitysavustusten_tuotekehitysl,
  Statutes.paatos_teollisuuden_vesiensuojelulai,
  Statutes.paatos_tyorajoitteisten_henkiloiden_1985,
  Statutes.paatos_tyollisyystehtavissa_tyoskent,
  Statutes.paatos_opiskelijoiden_kesatyossa,
  Statutes.paatos_tavaroista_suoritetun,
  Statutes.kauppa_teollisuusministerion_paatos_1984,
  Statutes.kauppa_teollisuusministerion_paatos_1984_172,
  Statutes.paatos_tyorajoitteisten_henkiloiden_1984,
  Statutes.paatos_tyorajoitteisten_henkiloiden_1984_623,
  Statutes.paatos_tasavallan_vapaakauppaliiton,
  Statutes.paatos_tavaramerkkien_rekisteroinnis,
  Statutes.paatos_tyorajoitteisten_henkiloiden_1983,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1983,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1983_668,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1983_397,
  Statutes.kauppa_teollisuusministerion_paatos_1982,
  Statutes.kauppa_teollisuusministerion_paatos_1982_783,
  Statutes.paatos_vientituotteiden_markkinoinni,
  Statutes.paatos_ehdoista_joilla_1982,
  Statutes.paatos_hintasulusta_hyodykkeiden,
  Statutes.paatos_tyossa_vallitsevan,
  Statutes.paatos_hyodykkeiden_vapauttamisesta,
  Statutes.paatos_nestemaisten_polttoaineiden,
  Statutes.paatos_kotimaista_polttoainetta,
  Statutes.paatos_kotimaista_polttoainetta_1982
]

private def tyoJaElinkeinoministerioVuosikirjaStatutesPart3 : List StatuteId := [
  Statutes.paatos_ruokaperunan_hintatason_1982,
  Statutes.tyottomyyskorvausten_korottamisesta,
  Statutes.kauppa_teollisuusministerion_paatos_1981,
  Statutes.kauppa_teollisuusministerion_paatos_1981_966,
  Statutes.paatos_tavaroista_suoritetun_1981,
  Statutes.paatos_vuosityoansion_laskemisesta,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1981,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1981_642,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1981_806,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1981_589,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1981_590,
  Statutes.paatos_ruokaperunan_hintatason_1981,
  Statutes.paatos_tyollisyysasetuksen,
  Statutes.tyosuojeluhallituksen_paatos_laivava,
  Statutes.paatos_pienteollisuuden_korkotukiluo,
  Statutes.tyosuojeluhallituksen_paatos_tyomaal,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1980,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1980_739,
  Statutes.paatos_makeutusaineiden_kauppatavan,
  Statutes.paatos_merimiesten_palkkaturvalain,
  Statutes.paatos_ruokaperunan_hintatason_1980,
  Statutes.paatos_teollisuusperunan_tuotantopal,
  Statutes.paatos_nuorten_tyollistamistuesta,
  Statutes.paatos_tyoelakkeen_laskemisesta_1979,
  Statutes.paatos_invalidien_muiden,
  Statutes.paatos_tyonantajalle_oppisopimuslain,
  Statutes.paatos_teollisuuden_ilmansuojelulain,
  Statutes.paatos_teollisuusperunan_tuotantopal_1979,
  Statutes.viranomaisten_yhteistoiminnasta_raja,
  Statutes.kauppa_teollisuusministerion_paatos_1978,
  Statutes.valtioneuvoston_tyollisyysehtopaatos,
  Statutes.paatos_teollisuuden_vesiensuojelulai_1978,
  Statutes.paatos_taloudellisen_kehityksen,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1978,
  Statutes.paatos_kauppa_teollisuusministerion,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1978_261,
  Statutes.paatos_tehdasteollisuuden_kone,
  Statutes.paatos_irtolaisten_tyolaitoshoidon,
  Statutes.paatos_poikkeuksista_teollisuuden,
  Statutes.paatos_naudanmaksasta_tuontimaksun,
  Statutes.paatos_tyovoimapiirien_toimistojen,
  Statutes.paatos_tarkkelysteollisuusperunan_tu,
  Statutes.paatos_nuorten_tyollistamistuesta_1978,
  Statutes.kauppa_teollisuusministerion_paatos_1977,
  Statutes.tyosuojeluhallituksen_paatos_suurimm,
  Statutes.paatos_atomienergia_alaan,
  Statutes.paatos_hyodykkeiden_hintavalvonnasta,
  Statutes.paatos_yritysten_tyollisyyspoliittis,
  Statutes.paatos_tarkkelysteollisuusperunan_tu_1977,
  Statutes.paatos_yritysten_tyollisyyspoliittis_1977,
  Statutes.paatos_nuorten_tyollistamistuesta_1977,
  Statutes.paatos_nuorten_tyollistamistuesta_1977_830,
  Statutes.paatos_kauppa_teollisuusministerion_1976,
  Statutes.paatos_hintasulusta_hyodykkeiden_1976,
  Statutes.paatos_tyon_suorittamisesta_1976,
  Statutes.tyollisyyslain_ssa_tarkoitetuista,
  Statutes.paatos_tavaroista_suoritettavasta,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1976,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1976_934,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1976_933,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1976_581,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1976_66,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1976,
  Statutes.paatos_teollisuuden_alennusvoin,
  Statutes.paatos_traktorien_tyoturvallisuusmaa,
  Statutes.paatos_tarkkelysteollisuusperunan_tu_1976,
  Statutes.paatos_hintojen_valvonnasta,
  Statutes.paatos_suurkuluttajamargariinien_hin,
  Statutes.paatos_yritysten_tyollisyyspoliittis_1976,
  Statutes.kauppa_teollisuusministerion_paatos_1975,
  Statutes.kauppa_teollisuusministerion_paatos_1975_71,
  Statutes.kauppa_teollisuusministerion_paatos_1975_70,
  Statutes.kauppa_teollisuusministerion_paatos_1975_921,
  Statutes.paatos_teollisuuden_alennusvoin_1975,
  Statutes.paatos_tuontitavaroiden_alkuperamerk,
  Statutes.paatos_tarkkelysteollisuusperunan_tu_1975,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1975,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1975,
  Statutes.paatos_tavaroiden_vapauttamisesta_1975_207,
  Statutes.paatos_naisten_yotyota
]

private def tyoJaElinkeinoministerioVuosikirjaStatutesPart4 : List StatuteId := [
  Statutes.paatos_kehitysalueiden_hintapoliitti,
  Statutes.paatos_tarkkelysteollisuusperunan_tu_1975_760,
  Statutes.paatos_teollisuuden_vesiensuojelulai_1974,
  Statutes.kauppa_teollisuusministerion_paatos_1974,
  Statutes.paatos_teollisuuden_alennusvoin_1974,
  Statutes.paatos_hinnanerojen_maksamisesta,
  Statutes.paatos_teollisuusbensiinin_polttoolj,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1974,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1974_995,
  Statutes.paatos_hinnanerojen_maksamisesta_1974,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1974,
  Statutes.paatos_hinnanerojen_perimisesta_1974,
  Statutes.paatos_kehitysalueiden_hintapoliitti_1974,
  Statutes.paatos_hyodykkeiden_hintasaannostely,
  Statutes.paatos_pienteollisuuslainojen_yleise,
  Statutes.paatos_tyosuojelupiireista,
  Statutes.paatos_nestemaisten_kiinteiden,
  Statutes.paatos_kehitysalueiden_hintapoliitti_1973,
  Statutes.paatos_muutoksenhakuoikeuden_kieltam,
  Statutes.paatos_salaojitustyota_varten,
  Statutes.paatos_elavien_kasvien,
  Statutes.paatos_teollisuuden_alennusvoin_1973,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1973,
  Statutes.paatos_muutoksista_tasavallan,
  Statutes.paatos_muutoksista_tasavallan_1973,
  Statutes.paatos_kauppa_teollisuusministerion_1973,
  Statutes.paatos_tasavallan_vapaakauppaliiton_1973_245,
  Statutes.paatos_kehitysalueiden_tuotannollise,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1973,
  Statutes.paatos_tuontimaksujen_vapauttamisehd
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (270 statutes). -/
def tyoJaElinkeinoministerioVuosikirjaStatutes : List StatuteId :=
  tyoJaElinkeinoministerioVuosikirjaStatutesPart1 ++ tyoJaElinkeinoministerioVuosikirjaStatutesPart2 ++ tyoJaElinkeinoministerioVuosikirjaStatutesPart3 ++ tyoJaElinkeinoministerioVuosikirjaStatutesPart4

private theorem tyoJaElinkeinoministerioVuosikirjaStatutes_length : tyoJaElinkeinoministerioVuosikirjaStatutes.length = 270 := by
  simp only [tyoJaElinkeinoministerioVuosikirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force dates for flagship TEM trade & industry decisions:
    - Household Appliances Energy Labelling Decision (1038/1998): 28.12.1998
    - 1999 Security Stockpile Programme Decision (65/1999): 3.2.1999
    - Service-Station Hazardous Chemicals Storage Decision (415/1998): 1.7.1998 -/
inductive TEMVuosikirjaInstrument where
  | applianceEnergyLabel1998
  | stockpileProgramme1999
  | hazardousChemicalsStation1998
  deriving DecidableEq, Repr

def temVuosikirjaStatute : TEMVuosikirjaInstrument → StatuteId
  | .applianceEnergyLabel1998 => Statutes.kauppa_teollisuusministerion_paatos_1998_1038
  | .stockpileProgramme1999 => Statutes.turvavarastointiohjelmasta_vuonna_1999
  | .hazardousChemicalsStation1998 => Statutes.kauppa_teollisuusministerion_paatos_1998_415

def temVuosikirjaEntryDate : TEMVuosikirjaInstrument → Date
  | .applianceEnergyLabel1998 => { year := 1998, month := 12, day := 28 }
  | .stockpileProgramme1999 => { year := 1999, month := 2, day := 3 }
  | .hazardousChemicalsStation1998 => { year := 1998, month := 7, day := 1 }

def isTEMVuosikirjaInForceOn (inst : TEMVuosikirjaInstrument) (d : Date) : Bool :=
  decide (temVuosikirjaEntryDate inst ≤ d)

theorem tem_vuosikirja_rules_and_registry :
    tyoJaElinkeinoministerioVuosikirjaStatutes.length = 270 ∧
    (temVuosikirjaStatute .applianceEnergyLabel1998).rank = .ministryDecree ∧
    isTEMVuosikirjaInForceOn .stockpileProgramme1999 { year := 1999, month := 2, day := 3 } = true ∧
    isTEMVuosikirjaInForceOn .applianceEnergyLabel1998 { year := 1998, month := 12, day := 27 } = false := by
  exact ⟨tyoJaElinkeinoministerioVuosikirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Annals.TyoJaElinkeinoministerioVuosikirja
