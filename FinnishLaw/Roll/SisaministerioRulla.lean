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
# Ministry of the Interior Statutory Roll Catalogue (325 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (325 catalogued statutes):
- Laki eräiden poliisin virka-apukustannusten korvaamisesta annetun lain kumoamisesta (1002/2022): `/akn/fi/act/statute-consolidated/2022/1002/fin@`
- Laki ampuma-aselain muuttamisesta annetun lain voimaantulosäännöksen muuttamisesta annetun lain kumoamisesta (88/2020): `/akn/fi/act/statute-consolidated/2020/88/fin@`
- Laki Rajatylittävän yhteistyön tehostamisesta erityisesti terrorismin ja rajatylittävän rikollisuuden torjumiseksi tehdyn neuvoston päätöksen eräiden säännösten täytäntöönpanosta annetun lain kumoamisesta (736/2018): `/akn/fi/act/statute-consolidated/2018/736/fin@`
- Laki öljyvahinkojen torjuntalain kumoamisesta (1358/2018): `/akn/fi/act/statute-consolidated/2018/1358/fin@`
- Laki totopelien tuottojen käyttämisestä hevoskasvatuksen ja hevosurheilun edistämiseen annetun lain kumoamisesta (1290/2016): `/akn/fi/act/statute-consolidated/2016/1290/fin@`
- Laki raha-arpajaisten sekä veikkaus- ja vedonlyöntipelien tuoton käyttämisestä annetun lain kumoamisesta (1288/2016): `/akn/fi/act/statute-consolidated/2016/1288/fin@`
-/

namespace FinnishLaw.Roll.SisaministerioRulla

open FinnishLaw.Core

private def sisaministerioRullaStatutesPart1 : List StatuteId := [
  Statutes.automaattisesta_tietojen_hausta_2026,
  Statutes.ampuma_aselain_n_2025,
  Statutes.henkilotietojen_kasittelysta_poliisi,
  Statutes.sisaministerion_ilmoitus_sisaministe_2023,
  Statutes.sisaministerion_ilmoitus_sisaministe_2023_353,
  Statutes.kokoontumislain_n_muuttamisesta,
  Statutes.katsojien_vakivaltaa_epasopivaa,
  Statutes.poliisin_virka_apukustannusten,
  Statutes.sisaministerion_ilmoitus_sisaministe_2022,
  Statutes.sisaministerion_ilmoitus_sisaministe_2022_132,
  Statutes.sisaministerion_ilmoitus_sisaministe_2022_295,
  Statutes.sisaministerion_ilmoitus_sisaministe_2021_1295,
  Statutes.sisaministerion_ilmoitus_sisaministe_2021_550,
  Statutes.sisaministerion_ilmoitus_sisaministe_2021_250,
  Statutes.sisaministerion_ilmoitus_sisaministe_2021_906,
  Statutes.ampuma_aselain_muuttamisesta,
  Statutes.sisaministerion_ilmoitus_sisaministe_2020,
  Statutes.sisaministerion_ilmoitus_sisaministe_2020_288,
  Statutes.sisaministerion_ilmoitus_sisaministe_2020_671,
  Statutes.sisaministerion_ilmoitus_sisaministe_2019,
  Statutes.sisaministerion_ilmoitus_sisaministe_2019_611,
  Statutes.rajatylittavan_yhteistyon_tehostamis,
  Statutes.ulkomaalaislain_muuttamisesta_lain_2018,
  Statutes.oljyvahinkojen_torjuntalain_kumoamis,
  Statutes.sisaministerion_ilmoitus_sisaministe_2018,
  Statutes.sisaministerion_ilmoitus_sisaministe_2018_797,
  Statutes.sisaministerion_ilmoitus_sisaministe_2018_482,
  Statutes.sisaministerion_ilmoitus_sisaministe_2018_386,
  Statutes.sisaministerion_ilmoitus_sisaministe_2018_82,
  Statutes.sisaministerion_ilmoitus_sisaministe_2018_9,
  Statutes.sisaministerion_ilmoitus_sisaministe_2017_850,
  Statutes.sisaministerion_ilmoitus_sisaministe_2017_662,
  Statutes.sisaministerion_ilmoitus_sisaministe_2017_282,
  Statutes.sisaministerion_ilmoitus_sisaministe_2017_185,
  Statutes.sisaministerion_ilmoitus_sisaministe_2017_877,
  Statutes.sisaministerion_paatos_talousalueese,
  Statutes.valtioista_alueista_joiden,
  Statutes.totopelien_tuottojen_kayttamisesta,
  Statutes.raha_arpajaisten_veikkaus,
  Statutes.hallinnon_tietotekniikkakeskuksesta,
  Statutes.raha_automaattiavustuksista_lain,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_1416,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_822,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_765,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_155,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_360,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_212,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_433,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_350,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_372,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_48,
  Statutes.sisaministerion_ilmoitus_sisaministe_2016_594,
  Statutes.jarjestyksenvalvojista_lain_kumoamis,
  Statutes.sisaministerion_ilmoitus_sisaministe_2015,
  Statutes.sisaministerion_ilmoitus_sisaministe_2015_1312,
  Statutes.sisaministerion_ilmoitus_sisaministe_2015_1108,
  Statutes.sisaministerion_ilmoitus_sisaministe_2015_153,
  Statutes.sisaministerion_ilmoitus_sisaministe_2015_585,
  Statutes.sisaministerion_ilmoitus_sisaministe_2015_827,
  Statutes.sisaministerion_ilmoitus_sisaministe_2014,
  Statutes.sisaministerion_ilmoitus_sisaministe_2014_708,
  Statutes.sisaministerion_ilmoitus_sisaministe_2014_381,
  Statutes.sisaministerion_ilmoitus_sisaministe_2014_361,
  Statutes.henkilotietojen_kasittelysta_poliisi_2013,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2013,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2013_678,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2013_5,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2013_6,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2013_1105,
  Statutes.sisaasiainministerion_ilmoitus_kanne,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2012,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2012_178,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2012_130,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2011,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2011_1483,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2011_1481,
  Statutes.kansainvalisesti_suojattujen_tunnust_2009,
  Statutes.sisaasiainministerion_paatos_kuntaja,
  Statutes.kuntajaon_muuttamisesta_sipoon,
  Statutes.sisaasiainministerion_paatos_kuntaja_2007,
  Statutes.sisaasiainministerion_paatos_kuntaja_2007_165,
  Statutes.sisaasiainministerion_paatos_kuntaja_2007_846,
  Statutes.poliisiviraston_perustamisesta_tehdy_2007,
  Statutes.henkilotietojen_kasittelysta_poliisi_2007,
  Statutes.rikoslain_luvun_n_2007,
  Statutes.ampuma_aselain_n_2007,
  Statutes.poliisilain_n_muuttamisesta,
  Statutes.ulkomaalaislain_muuttamisesta_lain_2007,
  Statutes.poliisiviraston_perustamisesta_tehdy_2007_288,
  Statutes.sisaasiainministerion_paatos_kuntaja_2006,
  Statutes.sisaasiainministerion_paatos_kuntaja_2006_560,
  Statutes.sisaasiainministerion_paatos_kuntaja_2006_564,
  Statutes.vaestotietolain_muuttamisesta_lain,
  Statutes.kotikuntalain_muuttamisesta_lain,
  Statutes.puolan_kanssa_yhteistyosta_2005,
  Statutes.sisaasiainministerion_paatos_kuntaja_2005,
  Statutes.kuntajaon_muuttamisesta_kortesjarven,
  Statutes.kuntajaon_muuttamisesta_kortesjarven_2005,
  Statutes.kuntajaon_muuttamisesta_toholammin
]

private def sisaministerioRullaStatutesPart2 : List StatuteId := [
  Statutes.kotikunta_kumoamisesta,
  Statutes.valtioista_joiden_rahanpesun,
  Statutes.henkilokunnan_aseman_kunnallisen,
  Statutes.sisaasiainministerion_paatos_kuntaja_2004,
  Statutes.sisaasiainministerion_ilmoitus_paloi,
  Statutes.sisaasiainministerion_paatos_kuntaja_2003,
  Statutes.kuntajaon_muuttamisesta_nakkilan,
  Statutes.kuntajaon_muuttamisesta_ilmajoen,
  Statutes.sisaasiainministerion_paatos_kuntaja_2003_448,
  Statutes.kuntajaon_muuttamisesta_kittilan,
  Statutes.teraaselain_kumoamisesta,
  Statutes.suojelupoliisin_ennalta_estavassa,
  Statutes.sisaasiainministerion_paatos_kuntaja_2002,
  Statutes.kuntajaon_muuttamisesta_raakkylan,
  Statutes.sisaasiainministerion_paatos_kuntaja_2002_580,
  Statutes.kuntajaon_muuttamisesta_kokemaen,
  Statutes.luvan_hankkimisesta_huvitusten,
  Statutes.ulkomaalaislain_muuttamisesta_lain_2001,
  Statutes.ampuma_aselain_muuttamisesta_2001,
  Statutes.sisaasiainministerion_paatos_kuntaja_2001,
  Statutes.sisaasiainministerion_paatos_kuntaja_2001_503,
  Statutes.sisaasiainministerion_paatos_kuntaja_2001_597,
  Statutes.sisaasiainministerion_paatos_kuntaja_2001_460,
  Statutes.sisaasiainministerion_paatos_kuntaja_2001_598,
  Statutes.sisaasiainministerion_paatos_kuntaja_2001_623,
  Statutes.sisaasiainministerion_paatos_kuntaja_2001_609,
  Statutes.poliisin_henkilorekistereista_lain,
  Statutes.sisaasiainministerion_paatos_kuntaja_2000,
  Statutes.sisaasiainministerion_paatos_kuntaja_2000_431,
  Statutes.kuntajaon_muuttamisesta_raakkylan_2000,
  Statutes.kuntajaon_muuttamisesta_askaisten,
  Statutes.kuntajaon_muuttamisesta_kiukaisten,
  Statutes.sisaasiainministerion_ilmoitus_sisaa_2000,
  Statutes.jolla_kielletaan_painotuotteiden,
  Statutes.poikkeussaannoksia_eraanlaatuisista,
  Statutes.henkilokorttiasetuksen_kumoamisesta,
  Statutes.sisaasiainministerion_paatos_kuntaja_1999,
  Statutes.sisaasiainministerion_paatos_kuntaja_1999_618,
  Statutes.sisaasiainministerion_paatos_kuntaja_1999_771,
  Statutes.sisaasiainministerion_paatos_kuntaja_1999_708,
  Statutes.sisaasiainministerion_paatos_kuntaja_1999_617,
  Statutes.sisaasiainministerion_paatos_kuntaja_1999_707,
  Statutes.kuntajaon_muuttamisesta_janakkalan,
  Statutes.kuntajaon_muuttamisesta_siuntion,
  Statutes.yleisten_kokouksien_jarjestysmiehist,
  Statutes.sisaasiainministerion_paatos_liikkum,
  Statutes.valtionavustuksesta_elinkeinojen_edi,
  Statutes.sisaasiainministerion_paatos_kuntaja_1998,
  Statutes.sisaasiainministerion_paatos_kuntaja_1998_490,
  Statutes.sisaasiainministerion_paatos_kuntaja_1998_344,
  Statutes.sisaasiainministerion_paatos_kuntaja_1998_439,
  Statutes.sisaasiainministerion_paatos_kuntaja_1998_486,
  Statutes.sisaasiainministerion_paatos_kuntaja_1998_468,
  Statutes.sisaasiainministerion_paatos_kuntaja_1998_383,
  Statutes.syntyman_kuoleman_rekisteroinnista,
  Statutes.poliisin_henkilorekistereista_lain_1998,
  Statutes.tullilain_n_muuttamisesta_1998,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_655,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_738,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_659,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_818,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_652,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_654,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_687,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_668,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_657,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_658,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_410,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_734,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_733,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_653,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_669,
  Statutes.kuntajaon_muuttamisesta_jamsankosken,
  Statutes.sisaasiainministerion_paatos_kuntaja_1997_686,
  Statutes.laanien_vaakunoista_valtioneuvoston,
  Statutes.laanien_vaakunoista_kumoamisesta,
  Statutes.sisaasiainministerion_paatos_kehitys,
  Statutes.opetustointa_koskeviin_lakeihin,
  Statutes.sisaasiainministerion_paatos_kuntaja_1996,
  Statutes.kuntien_valisen_rajan_1996,
  Statutes.sisaasiainministerion_paatos_kuntaja_1996_392,
  Statutes.kuntajaon_muuttamisesta_karstulan,
  Statutes.sisaasiainministerion_paatos_kuntaja_1996_404,
  Statutes.sisaasiainministerion_paatos_kuntaja_1996_403,
  Statutes.sisaasiainministerion_paatos_kuntaja_1996_406,
  Statutes.sisaasiainministerion_paatos_poliisi_1996,
  Statutes.kehitysalueesta_sen_tukialueista,
  Statutes.sisaasiainministerion_paatos_kuntaja_1995,
  Statutes.sisaasiainministerion_paatos_kuntaja_1995_1546,
  Statutes.sisaasiainministerion_paatos_kuntaja_1995_1547,
  Statutes.sisaasiainministerion_paatos_kuntaja_1995_1730,
  Statutes.sisaasiainministerion_paatos_kuntaja_1995_1548,
  Statutes.sisaasiainministerion_paatos_kuntaja_1995_1681,
  Statutes.sisaasiainministerion_paatos_rajan_1995,
  Statutes.sisaministerion_paatos_vartijan,
  Statutes.sisaasiainministerion_paatos_kuntaja_1995_135,
  Statutes.sisaasiainministerion_paatos_kuntaja_1995_142,
  Statutes.sisaasiainministerion_paatos_kuntaja_1995_249,
  Statutes.kuntien_kantokykyluokituksesta_lain
]

private def sisaministerioRullaStatutesPart3 : List StatuteId := [
  Statutes.sisaasiainministerion_paatos_poliisi_1995,
  Statutes.sisaasiainministerion_paatos_kuntaja_1994,
  Statutes.sisaasiainministerion_paatos_kuntaja_1994_344,
  Statutes.sisaasiainministerion_paatos_kuntaja_1994_262,
  Statutes.sisaasiainministerion_paatos_kuntaja_1994_291,
  Statutes.kuntien_yleisen_valtionosuuden_1993,
  Statutes.sisaasiainministerion_paatos_rajan_1993,
  Statutes.sisaasiainministerion_paatos_kuntaja_1993,
  Statutes.sisaasiainministerion_paatos_kuntaja_1993_448,
  Statutes.sisaasiainministerion_paatos_kuntaja_1993_679,
  Statutes.laaninhallitusten_suoritteista_perit,
  Statutes.vaestokirjanpidon_paikallishallinnon,
  Statutes.vaestorekisterikeskuksen_maksuasetuk,
  Statutes.sisaasiainministerion_paatos_kuntaja_1993_678,
  Statutes.ulkomaalaislain_muuttamisesta_lain_1993,
  Statutes.tavara_arpajaisasetuksen_n,
  Statutes.sisaasiainministerion_paatos_kuntaja_1992,
  Statutes.kunnallisten_luottamushenkiloiden_el,
  Statutes.sisaasiainministerion_paatos_kuntaja_1992_664,
  Statutes.sisaasiainministerion_paatos_kuntaja_1992_34,
  Statutes.sisaministerion_paatos_kuntajaon,
  Statutes.sisaasiainministerion_eraan_viran_1992,
  Statutes.sisaasiainministerion_virkojen_nimie,
  Statutes.sisaasiainministerion_paatos_kuntaja_1992_202,
  Statutes.poliisin_virkojen_nimien,
  Statutes.kunnalle_suoritettavasta_katumaksust_1992,
  Statutes.maalaiskuntain_kunnallishallinnosta,
  Statutes.kuntajaon_muuttamisesta_kunnan,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991,
  Statutes.sisaasiainministerion_liikkuvan_poli,
  Statutes.virkojen_lakkauttamisesta_perustamis_1991_1575,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_886,
  Statutes.sisaministerion_paatos_kuntajaon_1991,
  Statutes.kuntajaon_muuttamisesta_erailta,
  Statutes.sisaministerion_paatos_kuntajaon_1991_1242,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_903,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_840,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_644,
  Statutes.sisaministerion_paatos_kuntajaon_1991_1119,
  Statutes.kuntajaon_muuttamisesta_erailta_1991,
  Statutes.kuntajaon_muuttamisesta_erailta_1991_1210,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_968,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_951,
  Statutes.kuntajaon_muuttamisesta_erailta_1991_601,
  Statutes.kuntajaon_muuttamisesta_erailta_1991_600,
  Statutes.kuntajaon_muuttamisesta_erailta_1991_787,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_650,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_586,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_646,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_970,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_905,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_841,
  Statutes.virkojen_siirtamisesta_virkojen,
  Statutes.sisaasiainministerion_paatos_kuntaja_1991_842,
  Statutes.kuntajaon_muuttamisesta_erailta_1991_543,
  Statutes.kuntajaon_muuttamisesta_erailta_1991_546,
  Statutes.kuntajaon_muuttamisesta_erailta_1991_783,
  Statutes.virkojen_nimien_muuttamisesta,
  Statutes.virkojen_nimien_muuttamisesta_1991,
  Statutes.virkojen_nimien_muuttamisesta_1991_890,
  Statutes.poliisin_virkojen_nimien_1991,
  Statutes.valtakunnan_maarajan_lahella_1990,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_615,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_401,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_455,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_462,
  Statutes.kuntajaon_muuttamisesta_erailta_1990,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_510,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_630,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_629,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_628,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_626,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_625,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_648,
  Statutes.sisaasiainministerion_paatos_kuntaja_1990_636,
  Statutes.virkojen_nimien_muuttamisesta_1990,
  Statutes.virkojen_nimien_muuttamisesta_1990_1143,
  Statutes.virkojen_nimien_muuttamisesta_1990_250,
  Statutes.poliisin_virkojen_nimien_1990,
  Statutes.poliisin_virkojen_nimien_1990_853,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989_630,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989_313,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989_743,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989_646,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989_643,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989_653,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989_644,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989_648,
  Statutes.pietarsaaren_oulun_nimismiespiirien,
  Statutes.sisaasiainministerion_paatos_kuntaja_1989_341,
  Statutes.sisaasiainministerion_virkojen_nimie_1989,
  Statutes.vaestorekisterikeskuksen_eraan_viran,
  Statutes.poliisin_virkojen_nimien_1989,
  Statutes.poliisin_virkojen_nimien_1989_782,
  Statutes.polttohautauksesta_kumoamisesta,
  Statutes.poliisilain_a_n,
  Statutes.sisaasiainministeriosta_n_kohdan,
  Statutes.sisaasiainministerion_paatos_kuntaja_1988
]

private def sisaministerioRullaStatutesPart4 : List StatuteId := [
  Statutes.sisaasiainministerion_paatos_kuntaja_1988_638,
  Statutes.sisaasiainministerion_paatos_kuntaja_1988_637,
  Statutes.sisaasiainministerion_paatos_kuntaja_1988_655,
  Statutes.sisaasiainministerion_paatos_kuntaja_1988_656,
  Statutes.tornion_poliisilaitoksen_muuttamises,
  Statutes.toimenpiteista_kunnallisen_jaotuksen,
  Statutes.poliisin_virkojen_nimien_1988,
  Statutes.sisaasiainministerion_paatos_kuntaja_1988_86,
  Statutes.sisaasiainministerion_paatos_kuntaja_1987_170,
  Statutes.sisaasiainministerion_paatos_kuntaja_1987_562,
  Statutes.rajavartiolaitoksesta_muuttamisesta,
  Statutes.paatos_paikallisten_vaestokirjojen,
  Statutes.paatos_rajan_maaraamisesta_1986_351,
  Statutes.paatos_kuntajaon_muuttamisesta,
  Statutes.paatos_kuntajaon_muuttamisesta_1986,
  Statutes.rajavartiolaitoksesta_liitteena_olev,
  Statutes.paatos_kuntajaon_muuttamisesta_1985_562,
  Statutes.paatos_kuntajaon_muuttamisesta_1985_560,
  Statutes.paatos_kuntajaon_muuttamisesta_1984,
  Statutes.paatos_paikallisten_vaestokirjojen_1984,
  Statutes.paatos_kuntajaon_muuttamisesta_1984_286,
  Statutes.paatos_kuntajaon_muuttamisesta_1984_478,
  Statutes.paatos_kuntajaon_muuttamisesta_1984_357,
  Statutes.kaavoitusalueiden_jakoasetuksen_n,
  Statutes.kunnallisten_yksityisten_kasvatuslai_1982
]

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (325 statutes). -/
def sisaministerioRullaStatutes : List StatuteId :=
  sisaministerioRullaStatutesPart1 ++ sisaministerioRullaStatutesPart2 ++ sisaministerioRullaStatutesPart3 ++ sisaministerioRullaStatutesPart4

private theorem sisaministerioRullaStatutes_length : sisaministerioRullaStatutes.length = 325 := by
  simp only [sisaministerioRullaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex lifecycles for flagship SM acts in this roll:
    - Police Assistance Costs Repeal Act (1002/2022): issued 9.12.2022, eff. 1.1.2023
    - Oil Pollution Response Act Repeal (1358/2018): issued 28.12.2018, eff. 1.1.2019
    - Prüm Cross-Border Terrorism Cooperation Act (736/2018): issued 10.8.2018, eff. 1.6.2020 -/
inductive SMRullaInstrument where
  | policeAssistanceRepeal2022
  | oilPollutionRepeal2018
  | prumCrossBorderCoop2018
  deriving DecidableEq, Repr

def smRullaStatute : SMRullaInstrument → StatuteId
  | .policeAssistanceRepeal2022 => Statutes.poliisin_virka_apukustannusten
  | .oilPollutionRepeal2018 => Statutes.oljyvahinkojen_torjuntalain_kumoamis
  | .prumCrossBorderCoop2018 => Statutes.rajatylittavan_yhteistyon_tehostamis

def smRullaLifecycle : SMRullaInstrument → StatuteLifecycle
  | .policeAssistanceRepeal2022 => {
      enactedOn := { year := 2022, month := 12, day := 9 }
      inForce := { validFrom := { year := 2023, month := 1, day := 1 }, validTo := none }
    }
  | .oilPollutionRepeal2018 => {
      enactedOn := { year := 2018, month := 12, day := 28 }
      inForce := { validFrom := { year := 2019, month := 1, day := 1 }, validTo := none }
    }
  | .prumCrossBorderCoop2018 => {
      enactedOn := { year := 2018, month := 8, day := 10 }
      inForce := { validFrom := { year := 2020, month := 6, day := 1 }, validTo := none }
    }

def isSMRullaInForceOn (inst : SMRullaInstrument) (d : Date) : Bool :=
  (smRullaLifecycle inst).inForce.contains d

theorem sm_rulla_rules_and_registry :
    sisaministerioRullaStatutes.length = 325 ∧
    (smRullaStatute .policeAssistanceRepeal2022).rank = .actOfParliament ∧
    isSMRullaInForceOn .policeAssistanceRepeal2022 { year := 2023, month := 1, day := 1 } = true ∧
    isSMRullaInForceOn .prumCrossBorderCoop2018 { year := 2020, month := 5, day := 31 } = false := by
  exact ⟨sisaministerioRullaStatutes_length, rfl, by decide, by decide⟩

end FinnishLaw.Roll.SisaministerioRulla
