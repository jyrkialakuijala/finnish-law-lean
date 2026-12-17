import FinnishLaw.Core.ProvenanceExpandedBC
import FinnishLaw.Core.ProvenanceExpandedBD
import FinnishLaw.Core.ProvenanceExpandedBE
import FinnishLaw.Core.ProvenanceExpandedBF
import FinnishLaw.Core.ProvenanceExpandedBG
import FinnishLaw.Core.ProvenanceExpandedBH
import FinnishLaw.Core.ProvenanceExpandedBI
import FinnishLaw.Core.ProvenanceExpandedBJ
import FinnishLaw.Core.Time

/-!
# Ministry of Finance Ledger Expansion (425 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 425 live consolidated statutes):
- Päätös tulo- ja omaisuusveron ennakkoperinnästä annetun lain täytäntöönpanosta ja soveltamisesta (906/1943): `/akn/fi/act/statute-consolidated/1943/906/fin@19450487`
- Päätös oikeudesta käyttää veronalaista moottoriajoneuvoa liikenteeseen vuoden 1944 tammikuun aikana (1032/1943): `/akn/fi/act/statute-consolidated/1943/1032/fin@`
- Päätös eräiden alueiden valtakunnan yhteyteen palauttamisen aiheuttamista poikkeussäännöksistä tulo- ja omaisuusverosta annettuun lakiin 30 päivänä joulukuuta 1942 annetun lain soveltamisesta eräillä palautettuun alueeseen kuulumattomalla alueella (210/1943): `/akn/fi/act/statute-consolidated/1943/210/fin@`
- Päätös korvausobligatioiden käyttämisestä velkojen ja valtion verojen maksamiseen 30 päivänä heinäkuuta 1943 annetun asetuksen soveltamisesta (727/1943): `/akn/fi/act/statute-consolidated/1943/727/fin@`
- Päätös tulo- ja omaisuusveron ennakkoperinnästä annetussa laissa säädetyssä palkanpidätyksessä noudatettavasta luontoisetujen raha-arvosta (972/1943): `/akn/fi/act/statute-consolidated/1943/972/fin@`
- Päätös palkan laskemisperusteista tulo- ja omaisuusveron ennakkoperinnästä annetun lain 4§:n 3 momentissa mainitussa tapauksessa (908/1943): `/akn/fi/act/statute-consolidated/1943/908/fin@`
- Päätös vuodelta 1942 maksuunpantavan tulo- ja omaisuusveron ennakonkannosta annetun lain täytäntöönpanosta ja soveltamisesta. (114/1943): `/akn/fi/act/statute-consolidated/1943/114/fin@`
- Päätös ylimääräisestä varojen perusteella suoritettavasta verosta annetun lain täytäntöönpanosta ja soveltamisesta (670/1943): `/akn/fi/act/statute-consolidated/1943/670/fin@`
-/

namespace FinnishLaw.Ledger.ValtiovarainministerioLuettelo

open FinnishLaw.Core

private def valtiovarainministerioLuetteloStatutesPart1 : List StatuteId := [
  Statutes.paatos_tulo_omaisuusveron_1943,
  Statutes.paatos_oikeudesta_kayttaa_1943,
  Statutes.paatos_alueiden_valtakunnan_1943,
  Statutes.paatos_korvausobligatioiden_kayttami,
  Statutes.paatos_tulo_omaisuusveron_1943_972,
  Statutes.paatos_palkan_laskemisperusteista,
  Statutes.paatos_vuodelta_maksuunpantavan,
  Statutes.paatos_ylimaaraisesta_varojen_1943,
  Statutes.paatos_kunnallisveron_valiaikaisesta,
  Statutes.paatos_saastopankkien_suoritettavast,
  Statutes.paatos_tulo_omaisuusverotuksessa_1943,
  Statutes.paatos_ylimaaraisesta_metsaverosta,
  Statutes.paatos_vuodelta_maksuunpantavan_1943,
  Statutes.paatos_omaisuudenluovutusveron_kanto_1943,
  Statutes.paatos_maan_jakamisesta_1943,
  Statutes.paatos_leimaverolain_1943,
  Statutes.paatos_niista_ehdoista_1942,
  Statutes.paatos_tulo_omaisuus,
  Statutes.paatos_maahan_tuojan,
  Statutes.paatos_oikeudesta_kayttaa_1942,
  Statutes.paatos_suhdanneverosta_lain,
  Statutes.paatos_takaisinvalloitetun_alueen,
  Statutes.paatos_vuonna_maksuunpantavan,
  Statutes.paatos_ylimaaraisesta_varojen_1942,
  Statutes.paatos_saastopankkien_suoritettavast_1942,
  Statutes.paatos_ylimaaraisesta_tuloverosta_1942,
  Statutes.paatos_ylimaaraisesta_metsaverosta_1942,
  Statutes.paatos_italialais_albanialaiseen,
  Statutes.paatos_ylimaaraisesta_tuloverosta_1942_718,
  Statutes.paatos_tulo_omaisuusverotuksen_1942,
  Statutes.paatos_suhdanneverolain_1942,
  Statutes.tullitariffin_tahtinimikkeiden_tulli,
  Statutes.paatos_vuonna_maksuunpantavan_1942,
  Statutes.paatos_i_veroluokan,
  Statutes.paatos_omaisuudenluovutusveron_kanto_1942,
  Statutes.paatos_maissin_tullivapaudesta,
  Statutes.paatos_omaisuudenluovutusverosta_lai,
  Statutes.paatos_tullitariffiin_liittyva,
  Statutes.paatos_valtiovarainministerion_virko_1942,
  Statutes.paatos_tulo_omaisuusverotuksessa_1942,
  Statutes.paatos_leimaverolain_1942,
  Statutes.paatos_tupakkavalmisteista_suoritett_1941,
  Statutes.paatos_liikevaihtoverokonttorin_tili,
  Statutes.paatos_omaisuudenluovutusverolain_no,
  Statutes.paatos_omaisuudenluovutusveron_suori,
  Statutes.paatos_tulo_omaisuusveron_1941,
  Statutes.paatos_korvausobligatioiden_kayttami_1941,
  Statutes.paatos_oikeudesta_kayttaa_1941,
  Statutes.paatos_margariinivalmisteista_rehuai,
  Statutes.paatos_ruotsin_vastaisen,
  Statutes.paatos_tulo_omaisuusverotuksessa_1941,
  Statutes.paatos_arvopapereita_myytaessa,
  Statutes.paatos_arvopapereita_myytaessa_1941,
  Statutes.paatos_lainausrahastosta_lain,
  Statutes.paatos_lihavalmisteitten_sailykkeide,
  Statutes.paatos_omaisuudenluovutusveron_kanto_1941,
  Statutes.paatos_maissin_sopimustullista,
  Statutes.paatos_sodan_johdosta,
  Statutes.paatos_valtiolle_kunnalle,
  Statutes.paatos_lainojen_myontamisesta_1940,
  Statutes.paatos_sodan_aiheuttamaa,
  Statutes.paatos_valtiovarainministerion_osast,
  Statutes.paatos_niista_perusteista_1940_529,
  Statutes.paatos_oikeudesta_kayttaa_1940,
  Statutes.paatos_vehnan_rukiin,
  Statutes.paatos_niiden_lomakekaavojen,
  Statutes.paatos_arvopapereille_vuonna,
  Statutes.paatos_tulo_omaisuusveron_1940,
  Statutes.paatos_tulo_omaisuusverotuksessa_1940,
  Statutes.paatos_sianlihan_ihran,
  Statutes.paatos_italialais_albanialaiseen_1940,
  Statutes.paatos_tulo_omaisuusveron_1940_43,
  Statutes.paatos_suhdanneverosta_lain_1940,
  Statutes.paatos_lainan_takuun,
  Statutes.paatos_vuonna_toimitettavassa,
  Statutes.paatos_tupakkavalmisteista_suoritett_1940,
  Statutes.paatos_margariiniteollisuudessa_kayt,
  Statutes.paatos_virvoitusjuomaverosta_lain_1940,
  Statutes.paatos_perunajauhon_tullin,
  Statutes.paatos_margariinin_tullivapaudesta
]

private def valtiovarainministerioLuetteloStatutesPart2 : List StatuteId := [
  Statutes.paatos_maissin_sopimustullista_1940,
  Statutes.paatos_tulitikkuverosta_lain_1939,
  Statutes.paatos_sokerista_suoritettavasta,
  Statutes.paatos_kahvista_suoritettavasta,
  Statutes.paatos_oikeudesta_kayttaa_1939,
  Statutes.paatos_tulo_omaisuusverotuksessa_1939,
  Statutes.paatos_vuoden_obligatiolainan,
  Statutes.paatos_veroilmoitusten_jattamisesta,
  Statutes.paatos_saastopankkitarkastuksen_vapa,
  Statutes.paatos_alennetun_maissitullin,
  Statutes.paatos_maissin_sopimustullista_1939,
  Statutes.paatos_maissin_sopimustullista_1939_227,
  Statutes.paatos_maissin_sopimustullista_1939_230,
  Statutes.paatos_traktorien_kumirenkaiden,
  Statutes.paatos_maissin_sopimustullista_1939_41,
  Statutes.paatos_maissin_sopimustullista_1939_61,
  Statutes.paatos_moottoriajoneuvoverosta_lain,
  Statutes.paatos_oikeudesta_kayttaa_1938,
  Statutes.paatos_tulo_omaisuusverotuksessa_1938,
  Statutes.paatos_raha_automaateista,
  Statutes.paatos_autokumirenkaiden_valmistever,
  Statutes.paatos_korotettujen_tullien_1938,
  Statutes.paatos_vuoden_obligatiolainan_1938,
  Statutes.paatos_margariiniteollisuudessa_kayt_1938,
  Statutes.paatos_makeisvalmisteverosta_lain_1937,
  Statutes.paatos_margariinivalmisteista_rehuai_1937,
  Statutes.paatos_vakiviinaverosta_lain,
  Statutes.paatos_marjaviiniverosta_lain,
  Statutes.paatos_korotettujen_tullien_1937,
  Statutes.paatos_tulo_omaisuusverotuksessa_1937,
  Statutes.paatos_merimiesten_avustusrahaston,
  Statutes.paatos_leima_valmisteverokonttorin,
  Statutes.paatos_vuoden_toisen_1937,
  Statutes.paatos_vuoden_obligatiolainan_1937,
  Statutes.paatos_rakennuspahvin_valmistuksessa,
  Statutes.paatos_maissin_sopimustullista_1937,
  Statutes.paatos_korotettujen_tullien_1936,
  Statutes.paatos_uuden_yhtiojarjestyksen,
  Statutes.paatos_perunajauhotullin_korottamise,
  Statutes.paatos_tullivapaasti_maahan,
  Statutes.paatos_leivantullin_korottamisesta,
  Statutes.paatos_ministerion_saastopankkientar,
  Statutes.paatos_vuoden_toisen_1936,
  Statutes.paatos_petrolibentsinista_gasolinist,
  Statutes.paatos_vuoden_obligatiolainan_1936,
  Statutes.paatos_leima_valmisteverokonttorin_1936,
  Statutes.paatos_maissin_sopimustullista_1936,
  Statutes.paatos_maissin_sopimustullista_1936_91,
  Statutes.paatos_korotettujen_tullien_1935,
  Statutes.paatos_postisaastopankkiin_talletett,
  Statutes.paatos_suhdannerahaston_hoidon,
  Statutes.paatos_tulo_omaisuusverotuksessa_1935,
  Statutes.paatos_jarjestelylainojen_myontamise,
  Statutes.paatos_petsamon_inarin,
  Statutes.paatos_tulitikkuverosta_lain_1935,
  Statutes.paatos_mallasjuomaverosta_lain,
  Statutes.paatos_margariinivalmisteista_rehuai_1934,
  Statutes.paatos_koroitettujen_tullien,
  Statutes.paatos_osakeyhtio_maakiinteistopankk,
  Statutes.paatos_koroitettujen_tullien_1934,
  Statutes.paatos_veronmaksun_laiminlyomisen_1934,
  Statutes.paatos_margariinivalmisteista_rehuai_1934_344,
  Statutes.paatos_erinaisista_vakijuomista,
  Statutes.paatos_tulo_omaisuusverotuksessa_1934,
  Statutes.paatos_vuoden_obligatiolainan_1934,
  Statutes.paatos_muutoksista_kansallis,
  Statutes.paatos_teollisuudessa_kaytettavien,
  Statutes.paatos_rehuaineista_suoritettavien,
  Statutes.paatos_koroitettujen_tullien_1933,
  Statutes.paatos_joka_sisaltaa_1933,
  Statutes.m_sen_veronlisayksen,
  Statutes.paatos_osakeyhtio_maakiinteistopankk_1933,
  Statutes.paatos_osakeyhtio_maakiinteistopankk_1933_201,
  Statutes.paatos_osakeyhtio_maakiinteistopankk_1933_63,
  Statutes.paatos_tulo_omaisuusverotuksessa_1933,
  Statutes.paatos_tullitariffin_nimikkeisiin,
  Statutes.paatos_petsamon_inarin_1933,
  Statutes.paatos_tulitikkuverosta_lain_1933,
  Statutes.paatos_vakiviinasta_marjaviineista,
  Statutes.paatos_koroitettujen_tullien_1932
]

private def valtiovarainministerioLuetteloStatutesPart3 : List StatuteId := [
  Statutes.paatos_osakeyhtio_maakiinteistopankk_1932,
  Statutes.paatos_mallasjuomaverosta_lain_1932,
  Statutes.paatos_koroitettujen_tullien_1932_281,
  Statutes.paatos_osuuskassojen_keskuslainaraha,
  Statutes.m_tulonvahennyksesta_joka,
  Statutes.paatos_lomakekaavan_vahvistamisesta,
  Statutes.paatos_vakiviinasta_marjaviineista_1932,
  Statutes.m_tulo_omaisuusverotuksessa,
  Statutes.paatos_ehdoista_joilla_1932,
  Statutes.paatos_markan_palkinto,
  Statutes.paatos_mallasjuomaverosta_lain_1932_68,
  Statutes.paatos_eetteri_esterilajien,
  Statutes.paatos_koroitettujen_tullien_1931,
  Statutes.paatos_osakeyhtio_maakiinteistopankk_1931,
  Statutes.paatos_osuuskassojen_keskuslainaraha_1931,
  Statutes.paatos_sisaltava_tarkemmat_1931,
  Statutes.paatos_osuuskassojen_keskuslainaraha_1931_224,
  Statutes.paatos_hypoteekkiyhdistyksen_vuonna,
  Statutes.paatos_ajasta_jonka_1931,
  Statutes.paatos_hypoteekkiyhdistyksen_vuonna_1931,
  Statutes.m_tulonvahennyksesta_joka_1931,
  Statutes.paatos_tulo_omaisuus_1931,
  Statutes.paatos_bensiiniveron_kantamisesta,
  Statutes.paatos_koroitettujen_tullien_1931_306,
  Statutes.paatos_mallasjuomaverosta_lain_1931,
  Statutes.paatos_makeisvalmisteverosta_lain_1930,
  Statutes.paatos_joka_sisaltaa_1930,
  Statutes.paatos_korotettujen_tullien_1930,
  Statutes.paatos_mallasjuomista_suoritettavast,
  Statutes.m_tulonvahennyksesta_joka_1930,
  Statutes.m_tulo_omaisuusverotuksessa_1930,
  Statutes.paatos_koroitettujen_tullien_1930,
  Statutes.paatos_omistamien_vero,
  Statutes.paatos_leimaverolain_1929,
  Statutes.paatos_tullin_korottamisesta,
  Statutes.paatos_tullin_korottamisesta_1929,
  Statutes.paatos_sisaltava_tarkemmat_1929,
  Statutes.paatos_joka_sisaltaa_1929,
  Statutes.paatos_makeisvalmisteverosta_lain_1929,
  Statutes.paatos_sisaltava_maakuntain,
  Statutes.paatos_maarattya_matkaa,
  Statutes.paatos_joka_sisaltaa_1928,
  Statutes.paatos_tullin_korottamisesta_1928,
  Statutes.paatos_omaisuuteen_kohdistuvaa,
  Statutes.paatos_makeisvalmisteverosta_lain_1928,
  Statutes.paatos_rajajoen_tullikamarin,
  Statutes.paatos_luvan_myontamisesta,
  Statutes.paatos_sisaltava_etela,
  Statutes.paatos_asuntolainojen_myontamisesta,
  Statutes.paatos_tullin_korottamisesta_1927,
  Statutes.paatos_joka_sisaltaa_1927_355,
  Statutes.m_tulo_omaisuusverotuksessa_1927,
  Statutes.m_tulo_omaisuusverotuksessa_1927_6,
  Statutes.paatos_makeisvalmisteverosta_lain_1927,
  Statutes.paatos_leimaverolain_n,
  Statutes.paatos_joka_sisaltaa_1927_149,
  Statutes.paatos_tullinalaisten_esineiden,
  Statutes.paatos_tulo_omaisuusveron_1926,
  Statutes.paatos_joka_sisaltaa_1926,
  Statutes.paatos_sisaasiainministerion_alaiste,
  Statutes.paatos_tullin_korottamisesta_1926,
  Statutes.paatos_makeisvalmisteverosta_lain_1926,
  Statutes.paatos_luvan_myontamisesta_1926,
  Statutes.paatos_luvan_myontamisesta_1926_270,
  Statutes.paatos_luvan_myontamisesta_1926_147,
  Statutes.paatos_joka_sisaltaa_1925_360,
  Statutes.paatos_tullin_korottamisesta_1925,
  Statutes.paatos_saastopankkien_vakuusrahaston,
  Statutes.paatos_makeisvalmisteverosta_lain_1925,
  Statutes.paatos_luvan_myontamisesta_1925,
  Statutes.paatos_jolla_vahvistetaan_1925,
  Statutes.paatos_kuoletuslainain_myontamisesta,
  Statutes.paatos_kuoletuslainain_myontamisesta_1925,
  Statutes.paatos_tullimaksujen_korottamisesta,
  Statutes.paatos_saastopankkien_vuonna,
  Statutes.paatos_niiden_erinaisten,
  Statutes.paatos_sisaltava_tarkemmat_1924,
  Statutes.paatos_lomakekaavan_vahvistamisesta_1924,
  Statutes.paatos_sisaltava_teollisuus,
  Statutes.paatos_luvan_myontamisesta_1924
]

private def valtiovarainministerioLuetteloStatutesPart4 : List StatuteId := [
  Statutes.paatos_vapaakirjeoikeudesta_etsivall,
  Statutes.paatos_luvan_myontamisesta_1924_189,
  Statutes.paatos_joka_sisaltaa_1924_148,
  Statutes.paatos_vapaakirjeoikeudesta_perintov,
  Statutes.paatos_kuoletuslainain_myontamisesta_1924,
  Statutes.paatos_vapaakirjeoikeudesta_sortanla,
  Statutes.paatos_saastopankkien_tarkastuspiiri,
  Statutes.paatos_sisaltava_tarkemmat_1923,
  Statutes.paatos_tullimaksujen_korottamisesta_1923,
  Statutes.paatos_sisaltava_tarkemmat_1923_298,
  Statutes.paatos_erinaisten_ulkomaalaisten,
  Statutes.paatos_joka_sisaltaa_1923_131,
  Statutes.paatos_tullimaksujen_suorittamisesta,
  Statutes.paatos_maaraajasta_jonka_1922,
  Statutes.paatos_jonka_mukaan_1922_263,
  Statutes.paatos_sisaltava_tarkemmat_1922,
  Statutes.paatos_tullimaksujen_korottamisesta_1922,
  Statutes.paatos_luvan_myontamisesta_1922,
  Statutes.paatos_sisaltava_svenska,
  Statutes.paatos_avustuslainain_myontamisesta,
  Statutes.paatos_erinaisista_tavaroista,
  Statutes.paatos_vapaakirjeoikeudesta_pankkita,
  Statutes.paatos_leimaverolain_1921,
  Statutes.paatos_tullimaksujen_korottamisesta_1921,
  Statutes.paatos_joka_sisaltaa_1921_304,
  Statutes.paatos_skandinavian_maista,
  Statutes.paatos_sisaltava_tarkemmat_1921,
  Statutes.paatos_saastopankkien_keskus,
  Statutes.paatos_avustuslainain_myontamisesta_1921,
  Statutes.paatos_joka_sisaltaa_1920,
  Statutes.paatos_leimaverolain_1920,
  Statutes.paatos_jolla_paloheimo,
  Statutes.paatos_jolla_fastighetsbanken,
  Statutes.paatos_jolla_paloheimo_1920,
  Statutes.paatos_jolla_osakeyhtio,
  Statutes.paatos_luvan_myontamisesta_1920,
  Statutes.paatos_sisaltava_savo,
  Statutes.paatos_vapaakirjeoikeudesta_perinto,
  Statutes.paatos_liittopankki_osakeyhtio,
  Statutes.paatos_avustuslainain_myontamisesta_1920,
  Statutes.paatos_kruununveronkannon_toimittami,
  Statutes.paatos_sisaltava_tarkemmat_1919,
  Statutes.paatos_kaavojen_vahvistamisesta_1919,
  Statutes.paatos_seitsemankymmenenviiden_miljo,
  Statutes.kuudenkymmenenkahdeksanmiljoonan_kah,
  Statutes.viidenkymmenenkolmenmiljoonan_sadanv,
  Statutes.paatos_jolla_privatbanken,
  Statutes.m_sisaltava_tarkempia,
  Statutes.paatos_joka_sisaltaa_1919_4_000,
  Statutes.paatos_joka_sisaltaa_1919_155_000,
  Statutes.paatos_erinaisten_tavarain,
  Statutes.paatos_joka_sisaltaa_1919_102_004,
  Statutes.paatos_sisaltava_luotto,
  Statutes.paatos_sisaltava_aktiebolaget,
  Statutes.paatos_joka_sisaltaa_1919_85_020,
  Statutes.paatos_sisaltava_o,
  Statutes.paatos_luvan_myontamisesta_1919,
  Statutes.paatos_sisaltava_kiinteistopankki,
  Statutes.paatos_sisaltava_kansallis,
  Statutes.paatos_lansi_osake,
  Statutes.paatos_sisaltava_pohjolan,
  Statutes.paatos_luvan_myontamisesta_1919_127_005,
  Statutes.paatos_sisaltava_vaasan,
  Statutes.paatos_sisaltava_maatalous,
  Statutes.paatos_maaraajan_pidentamisesta,
  Statutes.paatos_luvan_myontamisesta_1919_10_011,
  Statutes.paatos_sisaltava_alands,
  Statutes.paatos_vapaakirjeoikeudesta_virkatal,
  Statutes.m_seitsemankymmenenviiden_miljoonan,
  Statutes.m_kahdensadan_miljoonan,
  Statutes.m_valuuttalainan_ottamisesta,
  Statutes.paatos_jolla_kumotaan_1918_127_003,
  Statutes.paatos_joka_sisaltaa_1918_180_009,
  Statutes.paatos_sodan_johdosta_1918,
  Statutes.paatos_joka_sisaltaa_1918_51_006,
  Statutes.paatos_sisaltava_kasityolais,
  Statutes.paatos_siita_mihin,
  Statutes.paatos_jolla_muutetaan,
  Statutes.paatos_sisaltava_helsingfors,
  Statutes.paatos_sisaltava_kasityolais_1918
]

private def valtiovarainministerioLuetteloStatutesPart5 : List StatuteId := [
  Statutes.paatos_nylands_aktiebank,
  Statutes.paatos_sisaltava_helsingfors_1918,
  Statutes.paatos_sisaltava_helsingfors_1918_82_004,
  Statutes.paatos_joka_sisaltaa_1918_104_002,
  Statutes.paatos_sisaltava_savo_1918,
  Statutes.paatos_sisaltava_tampereen_1918,
  Statutes.paatos_sisaltava_helsingfors_1918_73_001,
  Statutes.paatos_sisaltava_kauppapankki,
  Statutes.paatos_sisaltava_saastopankkien,
  Statutes.paatos_sisaltava_kansallis_1918,
  Statutes.paatos_joka_sisaltaa_1918_104_009,
  Statutes.paatos_joka_sisaltaa_1918_187_000,
  Statutes.paatos_luvan_myontamisesta_1918,
  Statutes.paatos_joka_sisaltaa_1918_4_009,
  Statutes.paatos_sisaltava_maakuntain_1918,
  Statutes.paatos_sisaltava_finlands,
  Statutes.paatos_sisaltava_pohjois,
  Statutes.paatos_paloheimo_i,
  Statutes.paatos_laajennetusta_vapaakirjeoikeu,
  Statutes.paatos_korko_osinkoveron,
  Statutes.paatos_markan_suuruisen,
  Statutes.paatos_joka_koskee_1918_55_001,
  Statutes.paatos_erinaisten_tavarain_1918,
  Statutes.senaatin_paatos_sisaltava_1917_129_007,
  Statutes.senaatin_paatos_jolla_1917_128_004,
  Statutes.senaatin_paatos_sisaltava_1917_98_000,
  Statutes.keisarillisen_senaatin_paatos_1917_9_001,
  Statutes.paatos_valtionrautateilla_veroina,
  Statutes.senaatin_paatos_markan,
  Statutes.keisarillisen_senaatin_paatos_1917_2_003,
  Statutes.keisarillisen_senaatin_paatos_1917_80_001,
  Statutes.paatos_luvan_myontamisesta_1916,
  Statutes.paatos_luvan_myontamisesta_1916_53_000,
  Statutes.paatos_luvan_myontamisesta_1916_11_003,
  Statutes.paatos_luvan_myontamisesta_1916_4_001,
  Statutes.paatos_osakeyhtiolle_kaupunkien,
  Statutes.paatos_luvan_myontamisesta_1916_92_002,
  Statutes.paatos_luvan_myontamisesta_1916_96_003,
  Statutes.paatos_luvan_myontamisesta_1916_92_008,
  Statutes.paatos_sisaltava_brandon,
  Statutes.paatos_mallasjuomain_verottamisesta,
  Statutes.paatos_sellaisista_velaksiannetuista,
  Statutes.paatos_sisaltava_maarayksia_1915,
  Statutes.paatos_sisaltava_osakeyhtio,
  Statutes.paatos_sisaltava_oulun_1915,
  Statutes.paatos_lyhytaikaisen_markan,
  Statutes.paatos_tarkempia_maarayksia,
  Statutes.paatos_valiaikaisen_paaoma,
  Statutes.paatos_leimaveron_kannosta,
  Statutes.paatos_liikasen_verotilan,
  Statutes.paatos_luvan_myontamisesta_1914,
  Statutes.paatos_kaupunki_maalaiskuntien,
  Statutes.paatos_tullihallituksen_alaisille,
  Statutes.paatos_julkisista_naytannoista,
  Statutes.paatos_ihmisravinnoksi_aijottujen,
  Statutes.paatos_hylkimysholman_yksinaisen,
  Statutes.paatos_postisaastopankkiin_talletett_1913,
  Statutes.paatos_joka_koskee_1913_27_001,
  Statutes.paatos_sen_keisarillisen,
  Statutes.paatos_joka_koskee_1912_50_000,
  Statutes.paatos_luvan_myontamisesta_1912,
  Statutes.paatos_uusien_saantojen,
  Statutes.paatos_yhtiojarjestyksen_vahvistamis_1912,
  Statutes.paatos_yhtiojarjestyksen_vahvistamis_1912_55_001,
  Statutes.paatos_kenraalikuvernoorinhallitukse,
  Statutes.paatos_oikeuden_myontamisesta,
  Statutes.paatos_pohjoismaiden_osakepankin,
  Statutes.paatos_aikaa_jolloin,
  Statutes.paatos_pohjoismaiden_osakepankille,
  Statutes.paatos_osakeyhtiolle_kaupunkien_1911,
  Statutes.paatos_yhdys_pankille,
  Statutes.paatos_sisaltava_lahden,
  Statutes.senaatin_paatos_pankki,
  Statutes.paatos_keisarilliseen_senaattiin,
  Statutes.keisarillisen_senaatin_paatos_1910,
  Statutes.paatos_siita_ajasta_1910_75_001,
  Statutes.paatos_joka_koskee_1910_79_000,
  Statutes.paatos_eraan_keisarilliseen_1909,
  Statutes.paatos_maarattyjen_valityslukujen,
  Statutes.paatos_niiden_lainojen
]

private def valtiovarainministerioLuetteloStatutesPart6 : List StatuteId := [
  Statutes.paatos_sisaltava_lisamaarayksia,
  Statutes.m_suuriruhtinaanmaan_vuonna,
  Statutes.paatos_yhdyspankin_pankkivaliokunnan,
  Statutes.paatos_keisarilliseen_senaattiin_1908,
  Statutes.paatos_lohjan_pitajassa,
  Statutes.paatos_puutavarain_ilmoittamisesta,
  Statutes.paatos_keisarilliseen_senaattiin_1907,
  Statutes.paatos_joka_sisaltaa_1907,
  Statutes.kasky_erinaisten_p,
  Statutes.paatos_nordiska_aktiebanken,
  Statutes.paatos_puutavarain_ilmoittamisesta_1905,
  Statutes.paatos_vaivais_tyohuonerahaston,
  Statutes.paatos_erinaisia_maarayksia,
  Statutes.paatos_saastopankkien_tarkastajan,
  Statutes.paatos_keisarillisen_majesteetin_1903_52_016,
  Statutes.paatos_tarkempia_maarayksia_1903,
  Statutes.paatos_suomesta_valtakunnan,
  Statutes.paatos_yhdyspankki_nimisen,
  Statutes.paatos_eraan_keisarilliseen_1902,
  Statutes.paatos_eraan_keisarilliseen_1902_11_001,
  Statutes.paatos_hameensalo_nimisen,
  Statutes.paatos_myonnetyita_maararahoja,
  Statutes.paatos_keisarilliseen_senaattiin_1901_49_006,
  Statutes.paatos_keisarilliseen_senaattiin_1901_39_001,
  Statutes.venajan_kanssa_tuloveroja_2026
]

private def valtiovarainministerioLuetteloStatutesBlock1 : List StatuteId :=
  valtiovarainministerioLuetteloStatutesPart1 ++ valtiovarainministerioLuetteloStatutesPart2 ++ valtiovarainministerioLuetteloStatutesPart3 ++ valtiovarainministerioLuetteloStatutesPart4 ++ valtiovarainministerioLuetteloStatutesPart5

private theorem valtiovarainministerioLuetteloStatutesBlock1_length : valtiovarainministerioLuetteloStatutesBlock1.length = 400 := by
  simp only [valtiovarainministerioLuetteloStatutesBlock1, List.length_append]
  rfl

private def valtiovarainministerioLuetteloStatutesBlock2 : List StatuteId :=
  valtiovarainministerioLuetteloStatutesPart6

private theorem valtiovarainministerioLuetteloStatutesBlock2_length : valtiovarainministerioLuetteloStatutesBlock2.length = 25 := by
  rfl

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (425 statutes). -/
def valtiovarainministerioLuetteloStatutes : List StatuteId :=
  valtiovarainministerioLuetteloStatutesBlock1 ++ valtiovarainministerioLuetteloStatutesBlock2

private theorem valtiovarainministerioLuetteloStatutes_length : valtiovarainministerioLuetteloStatutes.length = 425 := by
  simp only [valtiovarainministerioLuetteloStatutes, List.length_append, valtiovarainministerioLuetteloStatutesBlock1_length, valtiovarainministerioLuetteloStatutesBlock2_length]

/-- Verbatim Finlex entry-into-force & anchor dates for flagship VM instruments:
    - Russia Double-Taxation Treaty Termination Act (458/2026): 1.7.2026
    - 1943 Income & Wealth Tax Prepayment Decision (906/1943): Finlex anchor 1.1.1943
    - 1943 Indemnity Bonds Tax Payment Decision (727/1943): Finlex anchor 1.1.1943 -/
inductive VMLuetteloInstrument where
  | russiaTaxTreatyTermination2026
  | taxPrepaymentDecision1943
  | indemnityBondsTax1943
  deriving DecidableEq, Repr

def vmLuetteloStatute : VMLuetteloInstrument → StatuteId
  | .russiaTaxTreatyTermination2026 => Statutes.venajan_kanssa_tuloveroja_2026
  | .taxPrepaymentDecision1943 => Statutes.paatos_tulo_omaisuusveron_1943
  | .indemnityBondsTax1943 => Statutes.paatos_korvausobligatioiden_kayttami

def vmLuetteloEntryDate : VMLuetteloInstrument → Date
  | .russiaTaxTreatyTermination2026 => { year := 2026, month := 7, day := 1 }
  | .taxPrepaymentDecision1943 => { year := 1943, month := 1, day := 1 }
  | .indemnityBondsTax1943 => { year := 1943, month := 1, day := 1 }

def isVMLuetteloInForceOn (inst : VMLuetteloInstrument) (d : Date) : Bool :=
  decide (vmLuetteloEntryDate inst ≤ d)

theorem vm_luettelo_rules_and_registry :
    valtiovarainministerioLuetteloStatutes.length = 425 ∧
    (vmLuetteloStatute .russiaTaxTreatyTermination2026).rank = .actOfParliament ∧
    isVMLuetteloInForceOn .russiaTaxTreatyTermination2026 { year := 2026, month := 7, day := 1 } = true ∧
    isVMLuetteloInForceOn .russiaTaxTreatyTermination2026 { year := 2026, month := 6, day := 30 } = false := by
  exact ⟨valtiovarainministerioLuetteloStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Ledger.ValtiovarainministerioLuettelo
