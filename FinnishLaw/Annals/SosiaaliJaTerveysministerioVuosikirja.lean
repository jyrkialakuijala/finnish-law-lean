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
# Ministry of Social Affairs & Health Official Decisions & Annals Expansion (329 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 329 live consolidated statutes):
- Asetus koskeva johtajanviran perustamista Helsingin yleisen sairaalan sisätauti- ja propedeutisen osaston yhteiseen röntgenlaitokseen (28-004/1912): `/akn/fi/act/statute-consolidated/1912/28-004/fin@19120028`
- Asetus Porin yleisen sairaalan lääkärin palkan parantamisesta (28-005/1912): `/akn/fi/act/statute-consolidated/1912/28-005/fin@19120028`
- Asetus Tornion yleisen sairaalan rahasäännöstä (4-001/1912): `/akn/fi/act/statute-consolidated/1912/4-001/fin@19120004`
- Asetus Suomen sairaalalääkärien palkkaeduista (23-001/1911): `/akn/fi/act/statute-consolidated/1911/23-001/fin@19110023`
- Asetus sairaanhoitohenkilöistä Suomessa (14-001/1911): `/akn/fi/act/statute-consolidated/1911/14-001/fin@19110014`
- Asetus Tampereen yleisen sairaalan rahasäännöstä (9-005/1911): `/akn/fi/act/statute-consolidated/1911/9-005/fin@19110009`
- Asetus Kajaanin yleisen sairaalan rahasäännöstä (4-001/1911): `/akn/fi/act/statute-consolidated/1911/4-001/fin@19110004`
- Asetus Viipurin lääninsairaalan rahasäännöstä (9-001/1911): `/akn/fi/act/statute-consolidated/1911/9-001/fin@19110009`
-/

namespace FinnishLaw.Annals.SosiaaliJaTerveysministerioVuosikirja

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioVuosikirjaStatutesPart1 : List StatuteId := [
  Statutes.johtajanviran_perustamista_helsingin,
  Statutes.porin_yleisen_sairaalan,
  Statutes.tornion_yleisen_sairaalan_1912,
  Statutes.sairaalalaakarien_palkkaeduista,
  Statutes.sairaanhoitohenkiloista,
  Statutes.tampereen_yleisen_sairaalan_1911,
  Statutes.kajaanin_yleisen_sairaalan_1911,
  Statutes.viipurin_laaninsairaalan_rahasaannos,
  Statutes.elainlaakarinammatin_harjoittamisest,
  Statutes.eri_osaston_perustamisesta,
  Statutes.laakintohallituksen_varastonhoitajan,
  Statutes.sairaanhoitolaitosten_uusista_vuosir,
  Statutes.sisaltava_piirielainlaakarien_ohjesa,
  Statutes.sairaanhoitolaitosten_uusista_vuosir_1909,
  Statutes.vapaaehtoisten_asistenttilaakarien_a,
  Statutes.laakintohallitukselle_paivamaksuista,
  Statutes.s_venajan_itavalta,
  Statutes.kymmenen_uuden_laaninelainlaakarinvi,
  Statutes.joka_koskee_vakijuomista,
  Statutes.alilaakarintointen_perustamisesta_vi,
  Statutes.ylimaaraisen_laaninelainlaakarinvira,
  Statutes.laakintohallitukselle_vahvistetusta,
  Statutes.naisille_suotua_oikeutta,
  Statutes.s_yleinen_terveydenhoito,
  Statutes.sosiaali_terveysministerion_paatos_1999_1285,
  Statutes.apteekkimaksusta_lain_n_1999,
  Statutes.sosiaali_terveysministerion_paatos_1998_1008,
  Statutes.sosiaali_terveysministerion_paatos_1998_1007,
  Statutes.apteekkimaksusta_lain_n_1998,
  Statutes.sosiaali_terveysministerion_paatos_1998_884,
  Statutes.sosiaali_terveysministerion_paatos_1998_886,
  Statutes.sosiaali_terveysministerion_paatos_1998_885,
  Statutes.sosiaali_terveysministerion_paatos_1998_1009,
  Statutes.sosiaali_terveysministerion_paatos_1998_1010,
  Statutes.sosiaali_terveysministerion_paatos_1998_778,
  Statutes.sosiaali_terveysministerion_paatos_1998_86,
  Statutes.sosiaali_terveysministerion_paatos_1997_1140,
  Statutes.sosiaali_terveysministerion_paatos_1997_1063,
  Statutes.sosiaali_terveysministerion_paatos_1997_1139,
  Statutes.apteekkimaksusta_lain_n_1997,
  Statutes.sosiaali_terveysministerion_paatos_1997_1328,
  Statutes.sosiaali_terveysministerion_paatos_1997_1329,
  Statutes.sosiaali_terveysministerion_paatos_1997_1330,
  Statutes.sosiaali_terveysministerion_paatos_1997_1350,
  Statutes.sosiaali_terveysministerion_paatos_1997_1141,
  Statutes.sosiaali_terveysministerion_paatos_1997_1142,
  Statutes.sosiaali_terveysministerion_paatos_1997_957,
  Statutes.sosiaali_terveysministerion_paatos_1997_1211,
  Statutes.sosiaali_terveysministerion_paatos_1996_1318,
  Statutes.sosiaali_terveysministerion_paatos_1996_1115,
  Statutes.apteekkimaksusta_lain_n_1996,
  Statutes.sosiaali_terveysministerion_paatos_1996_1321,
  Statutes.sosiaali_terveysministerion_paatos_1996_1229,
  Statutes.sosiaali_terveysministerion_paatos_1996_1316,
  Statutes.sosiaali_terveysministerion_paatos_1996_1317,
  Statutes.sosiaali_terveysministerion_paatos_1996_741,
  Statutes.sosiaali_terveysministerion_paatos_1995_852,
  Statutes.sosiaali_terveysministerion_paatos_1995_829,
  Statutes.sosiaali_terveysministerion_paatos_1995_1714,
  Statutes.sosiaali_terveysministerion_paatos_1995_1610,
  Statutes.sosiaali_terveysministerion_paatos_1995_1612,
  Statutes.sosiaali_terveysministerion_paatos_1995_1611,
  Statutes.sosiaali_terveysministerion_paatos_1995_1589,
  Statutes.sosiaali_terveysministerion_paatos_1995_1470,
  Statutes.apteekkimaksusta_lain_n_1995,
  Statutes.sosiaali_terveysministerion_paatos_1995_1590,
  Statutes.sosiaali_terveysministerion_paatos_1995_1753,
  Statutes.sosiaali_terveysministerion_paatos_1995_1669,
  Statutes.sosiaali_terveysministerion_paatos_1995_1519,
  Statutes.sosiaali_terveysministerion_paatos_1995_1668,
  Statutes.sosiaali_terveysministerion_paatos_1995_136,
  Statutes.sosiaali_terveysministerion_paatos_1995_1666,
  Statutes.sosiaali_terveysministerion_paatos_1994,
  Statutes.sosiaali_terveysministerion_paatos_1994_964,
  Statutes.apteekkimaksusta_lain_n_1994,
  Statutes.sosiaali_terveysministerion_paatos_1994_1178,
  Statutes.sosiaali_terveysministerion_paatos_1994_1179,
  Statutes.sosiaali_terveysministerion_paatos_1994_1180,
  Statutes.sosiaali_terveysministerion_paatos_1994_1537,
  Statutes.sosiaali_terveysministerion_paatos_1994_36
]

private def sosiaaliJaTerveysministerioVuosikirjaStatutesPart2 : List StatuteId := [
  Statutes.sosiaali_terveysministerion_paatos_1994_1538,
  Statutes.sosiaali_terveysministerion_paatos_1994_1010,
  Statutes.sosiaali_terveysministerion_paatos_1994_992,
  Statutes.sosiaali_terveysministerion_paatos_1994_76,
  Statutes.sosiaali_terveysministerion_paatos_1994_966,
  Statutes.sosiaali_terveysministerion_paatos_1994_1283,
  Statutes.sosiaali_terveysministerion_paatos_1994_1312,
  Statutes.sosiaali_terveysministerion_paatos_1993_1663,
  Statutes.sosiaali_terveysministerion_paatos_1993_1112,
  Statutes.apteekkimaksusta_lain_n_1993,
  Statutes.sosiaali_terveysministerion_paatos_1993_1552,
  Statutes.sosiaali_terveysministerion_paatos_1993_1553,
  Statutes.sosiaali_terveysministerion_paatos_1993_1554,
  Statutes.sosiaali_terveysministerion_paatos_1993_960,
  Statutes.sosiaali_terveysministerion_paatos_1993_1699,
  Statutes.sosiaali_terveysministerion_paatos_1993_113,
  Statutes.virkojen_perustamisesta_lakkauttamis_1993,
  Statutes.sosiaali_terveysministerion_paatos_1993_1241,
  Statutes.sosiaali_terveysministerion_paatos_1992,
  Statutes.sosiaali_terveysministerion_paatos_1992_1493,
  Statutes.pienyrittajan_vuosilomarahasta_annet_1992,
  Statutes.sosiaali_terveysministerion_paatos_1992_1677,
  Statutes.sosiaali_terveysministerion_paatos_1992_1676,
  Statutes.sosiaali_terveysministerion_paatos_1992_1678,
  Statutes.sosiaali_terveysministerion_paatos_1992_778,
  Statutes.sosiaali_terveysministerion_paatos_1992_1604,
  Statutes.sosiaali_terveysministerion_paatos_1992_1071,
  Statutes.virkojen_perustamisesta_lakkauttamis_1992,
  Statutes.sosiaali_terveysministerion_paatos_1992_499,
  Statutes.sosiaali_terveysministerion_paatos_1992_955,
  Statutes.sosiaali_terveysministerion_virkojen_1992,
  Statutes.sosiaali_terveysministerion_paatos_1992_1675,
  Statutes.sosiaali_terveysministerion_virkojen_1992_525,
  Statutes.luxemburgin_kanssa_sosiaaliturvasta_1991_719,
  Statutes.sosiaali_terveysministerion_paatos_1991_1616,
  Statutes.kreikan_kanssa_sosiaaliturvasta_1991_720,
  Statutes.apteekkimaksusta_lain_n_1991,
  Statutes.sosiaali_terveysministerion_paatos_1991_1296,
  Statutes.sosiaali_terveysministerion_paatos_1991_1615,
  Statutes.pienyrittajan_vuosilomarahasta_annet_1991,
  Statutes.sosiaali_terveysministerion_paatos_1991_1021,
  Statutes.sosiaali_terveysministerion_paatos_1991_1613,
  Statutes.laakelain_maksujen_tarkistamisesta,
  Statutes.lomittajatoimintaa_ostopalvelukokeil,
  Statutes.sosiaali_terveysministerion_paatos_1990,
  Statutes.pienyrittajan_vuosilomarahasta_annet_1990,
  Statutes.sosiaali_terveysministerion_paatos_1990_1374,
  Statutes.sosiaali_terveysministerion_paatos_1990_1005,
  Statutes.sosiaali_terveysministerion_paatos_1990_639,
  Statutes.sosiaali_terveysministerion_paatos_1990_940,
  Statutes.sosiaali_terveysministerion_paatos_1990_1064,
  Statutes.sosiaali_terveysministerion_paatos_1990_200,
  Statutes.sosiaali_terveysministerion_paatos_1989,
  Statutes.sosiaali_terveysministerion_paatos_1989_1060,
  Statutes.sosiaali_terveysministerion_paatos_1989_942,
  Statutes.vaarallisia_aineita_sisaltavista,
  Statutes.pienyrittajan_vuosilomarahasta_annet_1989,
  Statutes.maatalousyrittajan_vuosiloman_pituud_1989,
  Statutes.elakkeensaajien_asumistukilain_mukai,
  Statutes.sosiaali_terveysministerion_paatos_1989_1025,
  Statutes.sosiaali_terveysministerion_paatos_1989_1104,
  Statutes.tapaturmavakuutuslain_ssa_saadetyn_1989,
  Statutes.sosiaali_terveysministerion_paatos_1988_920,
  Statutes.sosiaali_terveysministerion_paatos_1988_994,
  Statutes.sosiaali_terveysministerion_paatos_1988_896,
  Statutes.maatalousyrittajan_vuosiloman_pituud_1988,
  Statutes.kanadan_kanssa_sosiaaliturvasta_1988_133,
  Statutes.sosiaali_terveysministerion_paatos_1988_927,
  Statutes.sosiaali_terveysministerion_paatos_1988_315,
  Statutes.elakkeensaajien_asumistukilain_mukai_1988,
  Statutes.pienyrittajan_vuosilomarahasta_annet_1988,
  Statutes.sosiaali_terveysministerion_paatos_1988_995,
  Statutes.sosiaali_terveysministerion_paatos_1988_1077,
  Statutes.tapaturmavakuutuslain_ssa_saadetyn_1988,
  Statutes.sosiaali_terveysministerion_paatos_1987_877,
  Statutes.sosiaali_terveysministerion_paatos_1987_943,
  Statutes.sosiaali_terveysministerion_paatos_1987_896,
  Statutes.itavallan_kanssa_sosiaaliturvasta_1987_557,
  Statutes.espanjan_kanssa_sosiaaliturvasta_1987_696,
  Statutes.vuoden_satovahinkojen_korvaamiseksi_1987_1331
]

private def sosiaaliJaTerveysministerioVuosikirjaStatutesPart3 : List StatuteId := [
  Statutes.sosiaali_terveysministerion_paatos_1987_813,
  Statutes.tapaturmavakuutuslain_ssa_saadetyn_1987,
  Statutes.sosiaali_terveysministerion_paatos_1986,
  Statutes.paatos_tyontekijain_elakelain,
  Statutes.paatos_maatalousyrittajien_elakelain,
  Statutes.paatos_sveitsin_kanssa,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa,
  Statutes.paatos_apteekkimaksusta_lain,
  Statutes.paatos_tyontekijain_elakeasetuksen,
  Statutes.paatos_tapaturmavakuutuslain_ssa,
  Statutes.paatos_liikevaihtoverolain_aiheuttam,
  Statutes.paatos_aitiysavustuksen_suuruuden,
  Statutes.paatos_tyottomyysvakuutusmaksusta_vu,
  Statutes.paatos_aitiysavustuksen_suuruuden_1985,
  Statutes.paatos_maatalousyrittajien_elakelain_1985,
  Statutes.paatos_vesihuoltolaitteiden_rakentam,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1985,
  Statutes.paatos_yrittajien_elakelain,
  Statutes.paatos_kunnan_osuuden,
  Statutes.paatos_yksityislaakareille_terveysla,
  Statutes.paatos_tyontekijain_elakeasetuksen_1985,
  Statutes.paatos_vaikeasti_sairaan,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1985,
  Statutes.paatos_tyottomyysvakuutusmaksusta_vu_1985,
  Statutes.kansanelakkeiden_sitomisesta_elinkus,
  Statutes.sosiaali_terveysministerion_paatos_1984,
  Statutes.paatos_ison_britannian,
  Statutes.paatos_maatalousyrittajien_elakelain_1984,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1984,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1984_658,
  Statutes.paatos_tyontekijain_elakelain_1984,
  Statutes.paatos_kunnan_osuuden_1984,
  Statutes.paatos_vaikeasti_sairaan_1984,
  Statutes.paatos_tyottomyysturvan_peruspaivara,
  Statutes.paatos_tyontekijain_elakeasetuksen_1984,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1984,
  Statutes.paatos_tyontekijain_elakelaissa,
  Statutes.paatos_invaliidihuoltolain_ssa,
  Statutes.paatos_vaikeasti_sairaan_1983,
  Statutes.paatos_maatalousyrittajien_elakelain_1983,
  Statutes.paatos_sairaaloiden_terveyskeskusten,
  Statutes.paatos_vakuutusmaksuverotuksessa_vuo,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1983,
  Statutes.paatos_kuntien_ryhmityksesta,
  Statutes.paatos_tyontekijain_elakelain_1983,
  Statutes.paatos_kunnan_osuuden_1983,
  Statutes.paatos_tasavallan_saksan,
  Statutes.paatos_tyontekijain_elakeasetuksen_1983,
  Statutes.paatos_tyontekijain_elakelain_1983_417,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1983,
  Statutes.paatos_terveyskeskusten_sairaanhoito,
  Statutes.paatos_elakevakuutusmaksujen_alentam,
  Statutes.paatos_maatalousyrittajien_elakelain_1982,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1982,
  Statutes.paatos_tyontekijain_elakelain_1982,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1982_1093,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1982_597,
  Statutes.paatos_tyontekijain_elakelain_1982_596,
  Statutes.paatos_kunnan_osuuden_1982,
  Statutes.paatos_terveyskeskusten_sairaanhoito_1982,
  Statutes.paatos_tyontekijan_elakeasetuksen,
  Statutes.paatos_tyontekijain_elakelain_1982_320,
  Statutes.paatos_sosiaali_terveysministerion,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1982,
  Statutes.paatos_sosiaalisesti_tyorajoitteiste,
  Statutes.paatos_terveyskeskusten_sairaanhoito_1981,
  Statutes.paatos_niista_perusteista,
  Statutes.paatos_maatalousyrittajienelakelain,
  Statutes.paatos_saksan_liittotasavallan,
  Statutes.paatos_sairausvakuutuslain_a,
  Statutes.paatos_siipikarjan_siitoselainten,
  Statutes.paatos_pohjoismaisesta_sosiaaliturva,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1981,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1981_1086,
  Statutes.paatos_terveyskeskusten_sairaanhoito_1981_880,
  Statutes.paatos_tyontekijain_elakelain_1981,
  Statutes.paatos_kunnan_osuuden_1981,
  Statutes.paatos_tyontekijain_elakeasetuksen_1981,
  Statutes.paatos_tyontekijain_elakelain_1981_329,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1981
]

private def sosiaaliJaTerveysministerioVuosikirjaStatutesPart4 : List StatuteId := [
  Statutes.paatos_merimieselakelain_n,
  Statutes.paatos_apteekkitavaralain_c,
  Statutes.sosiaali_terveysministerion_paatos_1980,
  Statutes.paatos_terveyskeskusten_sairaanhoito_1980,
  Statutes.paatos_tyontekijain_elakelain_1980,
  Statutes.paatos_maatalousyrittajien_elakelain_1980,
  Statutes.paatos_kuntien_ryhmityksesta_1980,
  Statutes.paatos_kuntien_ryhmityksesta_1980_392,
  Statutes.paatos_kehitysvammaisten_erityishuol_1980,
  Statutes.paatos_terveyskeskusten_sairaanhoito_1980_1011,
  Statutes.paatos_kunnan_osuuden_1980,
  Statutes.paatos_tyontekijain_elakeasetuksen_1980,
  Statutes.paatos_tyontekijain_elakelain_1980_321,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1980,
  Statutes.paatos_terveyskeskusten_sairaanhoito_1979,
  Statutes.paatos_tyontekijain_elakelain_1979,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1979,
  Statutes.paatos_maatalousyrittajien_elakelain_1979,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1979_713,
  Statutes.paatos_terveyskeskusten_sairaanhoito_1979_1050,
  Statutes.paatos_kunnan_osuuden_1979,
  Statutes.paatos_tyontekijain_elakeasetuksen_1979,
  Statutes.paatos_tyontekijain_elakelain_1979_468,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1979,
  Statutes.paatos_apteekkitavaralain_c_1979,
  Statutes.paatos_tyontekijain_elakelain_1978,
  Statutes.paatos_vakuutetun_kansanelake,
  Statutes.paatos_maatalousyrittajien_elakelain_1978,
  Statutes.paatos_tyoterveyslaitoksen_suorittei,
  Statutes.paatos_siipikarjan_siitoselainten_1978,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1978,
  Statutes.paatos_tyontekijain_elakelain_1978_1131,
  Statutes.paatos_kunnan_osuuden_1978,
  Statutes.paatos_tyontekijain_elakeasetuksen_1978,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1978,
  Statutes.paatos_kehitysvammaisten_erityishuol_1978,
  Statutes.paatos_tyottomyyskorvausten_korottam,
  Statutes.paatos_ylimaaraisten_elakkeiden,
  Statutes.paatos_hyvityksen_toteuttamisesta,
  Statutes.paatos_tyontekijain_elakelain_1977,
  Statutes.paatos_elakevakuutusmaksuista_vuonna,
  Statutes.paatos_alkoholijuomien_mainonnasta,
  Statutes.paatos_maatalousyrittajien_elakelain_1977,
  Statutes.paatos_kuntien_ryhmityksesta_1977,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1977,
  Statutes.paatos_kunnan_osuuden_1977,
  Statutes.paatos_tyontekijain_elakelain_1977_1098,
  Statutes.paatos_sairausvakuutuslain_n,
  Statutes.paatos_tyontekijain_elakeasetuksen_1977,
  Statutes.paatos_tyontekijain_elakelain_1977_376,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1977,
  Statutes.paatos_eraan_sosiaali,
  Statutes.paatos_tyontekijain_elakelain_1976,
  Statutes.paatos_maatalousyrittajien_elakelain_1976,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1976,
  Statutes.paatos_kunnan_osuuden_1976,
  Statutes.paatos_tyontekijain_elakeasetuksen_1976,
  Statutes.paatos_kuntien_ryhmityksesta_1976,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1976,
  Statutes.paatos_piirielainlaakarin_virkojen,
  Statutes.paatos_tyottomyyskorvausten_korottam_1976,
  Statutes.paatos_piirielainlaakarin_virkojen_1976,
  Statutes.paatos_maatalousyrittajien_elakelain_1975,
  Statutes.paatos_tyontekijain_elakeasetuksessa,
  Statutes.paatos_kuntien_ryhmityksesta_1975,
  Statutes.paatos_kunnan_osuuden_1975,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1975,
  Statutes.paatos_piirielainlaakarin_virkojen_1975,
  Statutes.paatos_huoltoloiden_hoitopaivamaksun,
  Statutes.vaikeavammaisille_invalideille_annet,
  Statutes.paatos_mustalaisvaestoon_kuuluvalle,
  Statutes.paatos_maatalousyrittajien_elakelain_1974,
  Statutes.paatos_tyontekijain_elakeasetuksessa_1974,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1974,
  Statutes.paatos_kunnan_osuuden_1974,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1974,
  Statutes.paatos_kaavin_piirin,
  Statutes.paatos_piirielainlaakarin_virkojen_1974,
  Statutes.paatos_huoltoloiden_hoitopaivamaksun_1974,
  Statutes.paatos_erityislapsilisien_korottamis
]

private def sosiaaliJaTerveysministerioVuosikirjaStatutesPart5 : List StatuteId := [
  Statutes.paatos_ylimaaraisen_lapsiavustuksen,
  Statutes.paatos_tyovaen_lomajarjestojen,
  Statutes.paatos_sosiaali_terveysministerion_1974,
  Statutes.paatos_maatalousyrittajien_elakelain_1973,
  Statutes.paatos_tyontekijain_elakeasetuksessa_1973,
  Statutes.paatos_lyhytaikaisissa_tyosuhteissa_1973,
  Statutes.paatos_kunnan_osuuden_1973,
  Statutes.paatos_tapaturmavakuutuslain_ssa_1973,
  Statutes.paatos_piirielainlaakarin_virkojen_1973
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (329 statutes). -/
def sosiaaliJaTerveysministerioVuosikirjaStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioVuosikirjaStatutesPart1 ++ sosiaaliJaTerveysministerioVuosikirjaStatutesPart2 ++ sosiaaliJaTerveysministerioVuosikirjaStatutesPart3 ++ sosiaaliJaTerveysministerioVuosikirjaStatutesPart4 ++ sosiaaliJaTerveysministerioVuosikirjaStatutesPart5

private theorem sosiaaliJaTerveysministerioVuosikirjaStatutes_length : sosiaaliJaTerveysministerioVuosikirjaStatutes.length = 329 := by
  simp only [sosiaaliJaTerveysministerioVuosikirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force dates for flagship STM pension & pharmacy decisions:
    - MYEL Pension Base Rate Decision (1285/1999): 1.1.2000
    - Pharmacy Fee Turnover Brackets Decision (38/1999): 1.2.1999
    - TEL Pension Solvency Decision (1007/1998): 1.1.1999 -/
inductive STMVuosikirjaInstrument where
  | myelBaseRate1999
  | pharmacyFeeBrackets1999
  | telPensionSolvency1998
  deriving DecidableEq, Repr

def stmVuosikirjaStatute : STMVuosikirjaInstrument → StatuteId
  | .myelBaseRate1999 => Statutes.sosiaali_terveysministerion_paatos_1999_1285
  | .pharmacyFeeBrackets1999 => Statutes.apteekkimaksusta_lain_n_1999
  | .telPensionSolvency1998 => Statutes.sosiaali_terveysministerion_paatos_1998_1007

def stmVuosikirjaEntryDate : STMVuosikirjaInstrument → Date
  | .myelBaseRate1999 => { year := 2000, month := 1, day := 1 }
  | .pharmacyFeeBrackets1999 => { year := 1999, month := 2, day := 1 }
  | .telPensionSolvency1998 => { year := 1999, month := 1, day := 1 }

def isSTMVuosikirjaInForceOn (inst : STMVuosikirjaInstrument) (d : Date) : Bool :=
  decide (stmVuosikirjaEntryDate inst ≤ d)

theorem stm_vuosikirja_rules_and_registry :
    sosiaaliJaTerveysministerioVuosikirjaStatutes.length = 329 ∧
    (stmVuosikirjaStatute .myelBaseRate1999).rank = .ministryDecree ∧
    isSTMVuosikirjaInForceOn .pharmacyFeeBrackets1999 { year := 1999, month := 2, day := 1 } = true ∧
    isSTMVuosikirjaInForceOn .myelBaseRate1999 { year := 1999, month := 12, day := 31 } = false := by
  exact ⟨sosiaaliJaTerveysministerioVuosikirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Annals.SosiaaliJaTerveysministerioVuosikirja
