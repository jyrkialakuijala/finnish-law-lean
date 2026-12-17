import FinnishLaw.Core.ProvenanceExpandedAU
import FinnishLaw.Core.ProvenanceExpandedAV
import FinnishLaw.Core.ProvenanceExpandedAW
import FinnishLaw.Core.ProvenanceExpandedAX
import FinnishLaw.Core.ProvenanceExpandedAY
import FinnishLaw.Core.ProvenanceExpandedAZ
import FinnishLaw.Core.ProvenanceExpandedBA
import FinnishLaw.Core.ProvenanceExpandedBB
import FinnishLaw.Core.Time

/-!
# Ministry of Economic Affairs & Employment Chronicle Decisions Expansion (301 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 301 live consolidated statutes):
- Päätös valtion virastojen ja laitosten energian käytöstä (858/1973): `/akn/fi/act/statute-consolidated/1973/858/fin@`
- Päätös teollisuuden alennusvoin hinnanalennuskorvauksesta (140/1972): `/akn/fi/act/statute-consolidated/1972/140/fin@`
- Päätös teollisuuden alennusvoin hinnanalennuskorvauksesta (493/1972): `/akn/fi/act/statute-consolidated/1972/493/fin@`
- Päätös kehitysalueiden hintapoliittisen tuen jakamisesta (701/1972): `/akn/fi/act/statute-consolidated/1972/701/fin@`
- Päätös kehitysalueiden kunnille yritystoiminnan edistämiseksi myönnettävistä korkotukiluotoista (164/1971): `/akn/fi/act/statute-consolidated/1971/164/fin@19750172`
- Päätös teollisuuden alennusvoin hinnanalennuskorvauksesta (209/1971): `/akn/fi/act/statute-consolidated/1971/209/fin@`
- Päätös teollisuuden alennusvoin hinnanalennuskorvauksesta (38/1971): `/akn/fi/act/statute-consolidated/1971/38/fin@`
- Päätös pienteollisuuden korkotukiluotoista (145/1970): `/akn/fi/act/statute-consolidated/1970/145/fin@19750173`
-/

namespace FinnishLaw.Chronicle.TyoJaElinkeinoministerioAikakirja

open FinnishLaw.Core

private def tyoJaElinkeinoministerioAikakirjaStatutesPart1 : List StatuteId := [
  Statutes.paatos_virastojen_laitosten,
  Statutes.paatos_teollisuuden_alennusvoin_1972,
  Statutes.paatos_teollisuuden_alennusvoin_1972_493,
  Statutes.paatos_kehitysalueiden_hintapoliitti_1972,
  Statutes.paatos_kehitysalueiden_kunnille,
  Statutes.paatos_teollisuuden_alennusvoin_1971,
  Statutes.paatos_teollisuuden_alennusvoin_1971_38,
  Statutes.paatos_pienteollisuuden_korkotukiluo_1970,
  Statutes.paatos_lopen_kunnan,
  Statutes.paatos_pienteollisuuden_vuoden,
  Statutes.paatos_pienteollisuuden_vuoden_1970,
  Statutes.paatos_teollisuuden_alennusvoin_1970,
  Statutes.kauppa_teollisuusministerion_paatos_1969,
  Statutes.paatos_tyon_suorittamisesta_1969,
  Statutes.paatos_kehitysalueiden_teollisuuden,
  Statutes.paatos_huoneenvuokrien_valvonnasta,
  Statutes.paatos_teollisuuslainojen_yleisista,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1969,
  Statutes.paatos_hinta_palkkaneuvostosta,
  Statutes.paatos_teollisuuden_alennusvoin_1969,
  Statutes.paatos_tuontimaksujen_vapauttamisehd_1968,
  Statutes.paatos_hinta_palkkaneuvostosta_1968,
  Statutes.paatos_sahkolaitoksien_sahkolla,
  Statutes.paatos_huoneenvuokrien_valvonnasta_1968,
  Statutes.paatos_huoneenvuokrien_valvonnasta_1968_211,
  Statutes.paatos_tavaroiden_vapauttamisesta_1968,
  Statutes.paatos_tavaroiden_vapauttamisesta_1968_82,
  Statutes.paatos_lainoista_teollisuuden,
  Statutes.paatos_kotimaisen_liima,
  Statutes.paatos_tuontimaksujen_vapauttamisehd_1967,
  Statutes.paatos_kehitysalueiden_teollisuuden_1966,
  Statutes.paatos_tuontimaksujen_vapauttamisehd_1966,
  Statutes.paatos_tuontimaksujen_vapauttamisehd_1965,
  Statutes.paatos_teollisuusbensiinin_polttoolj_1965,
  Statutes.paatos_eraasta_maaraaikaisesta,
  Statutes.paatos_kasi_pienteollisuuslainojen,
  Statutes.paatos_kananmunien_lisahinnan,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1962,
  Statutes.paatos_kotimaisen_rukiin_1961,
  Statutes.paatos_erailta_tyovoima,
  Statutes.paatos_vuokra_alueiden_1960,
  Statutes.paatos_saamingin_kunnassa,
  Statutes.paatos_kotimaisen_rukiin_1960,
  Statutes.paatos_kotimaisen_rukiin_1960_345,
  Statutes.paatos_kotimaisen_rukiin_1960_384,
  Statutes.paatos_kotimaisen_rukiin_1960_403,
  Statutes.paatos_tyontekijain_tyokirjasta,
  Statutes.paatos_valuutan_saannostelysta,
  Statutes.paatos_valuutan_saannostelysta_1959,
  Statutes.paatos_kotimaisen_rukiin_1959,
  Statutes.paatos_kotimaisen_rukiin_1959_298,
  Statutes.paatos_kotimaisen_rukiin_1959_373,
  Statutes.paatos_kotimaisen_rukiin_1959_201,
  Statutes.paatos_kotimaisen_rukiin_1959_358,
  Statutes.paatos_kotimaisen_rukiin_1959_158,
  Statutes.paatos_ammatinopettajan_tutkinnosta,
  Statutes.paatos_tyontekijain_elakkeista,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1959,
  Statutes.paatos_polttoaineiden_saannostelemis,
  Statutes.paatos_liikehuoneistoja_koskevien,
  Statutes.paatos_kotimaisen_rukiin_1958,
  Statutes.paatos_kotimaisen_rukiin_1958_431,
  Statutes.paatos_kotimaisen_rukiin_1958_542,
  Statutes.paatos_kotimaisen_rukiin_1958_99,
  Statutes.paatos_jarjestysohjeista_tekoainetta,
  Statutes.paatos_sahkolaitoksien_sahkolla_1958,
  Statutes.paatos_tavaroista_suoritettavan,
  Statutes.paatos_huoneenvuokrasaannostelysta,
  Statutes.paatos_huoneenvuokrasaannostelysta_1957,
  Statutes.paatos_huoneenvuokrasaannostelysta_v,
  Statutes.paatos_liikehuoneistoja_koskevien_1957,
  Statutes.paatos_poikkeuksesta_kotimaisen,
  Statutes.paatos_kotimaisen_rukiin_1957,
  Statutes.paatos_kotimaisen_rukiin_1957_478,
  Statutes.paatos_kotimaisen_rukiin_1957_354,
  Statutes.paatos_kotimaisen_rukiin_1957_337,
  Statutes.paatos_kotimaisen_rukiin_1957_276,
  Statutes.paatos_kotimaisen_rukiin_1957_109,
  Statutes.paatos_kotimaisen_rukiin_1957_204,
  Statutes.paatos_kotimaisen_rukiin_1957_62
]

private def tyoJaElinkeinoministerioAikakirjaStatutesPart2 : List StatuteId := [
  Statutes.paatos_maahan_tuotavien_1957,
  Statutes.paatos_tavaroista_suoritettavan_1957,
  Statutes.paatos_kotimaisten_tarvikkeiden,
  Statutes.paatos_kotimaisten_tarvikkeiden_1957,
  Statutes.paatos_tavaroiden_vapauttamisesta_1957,
  Statutes.paatos_hameenlinnan_kauppakamarin,
  Statutes.paatos_tyollisyysasetuksen_1957,
  Statutes.maan_jakamisesta_alusrekisterialueis,
  Statutes.paatos_hintaneuvostosta,
  Statutes.paatos_kotimaisen_rukiin_1956,
  Statutes.paatos_liikehuoneistoja_koskevien_1956,
  Statutes.paatos_liikehuoneistoja_koskevien_1956_568,
  Statutes.paatos_poikkeuksesta_kotimaisen_1956,
  Statutes.paatos_poikkeuksesta_kotimaisen_1956_612,
  Statutes.paatos_kotimaisen_rukiin_1956_302,
  Statutes.paatos_kotimaisen_rukiin_1956_462,
  Statutes.paatos_kotimaisen_rukiin_1956_501,
  Statutes.paatos_kotimaisen_rukiin_1956_488,
  Statutes.paatos_kotimaisen_rukiin_1956_168,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1956,
  Statutes.paatos_valtionrautateiden_polttoaine,
  Statutes.paatos_alueiden_julistamisesta,
  Statutes.paatos_kotimaisen_rukiin_1955,
  Statutes.paatos_tyoajasta_virastoissa,
  Statutes.paatos_vaasan_kauppakamarin,
  Statutes.paatos_kaakkois_kauppakamarin,
  Statutes.paatos_riihimaen_hyvinkaan,
  Statutes.paatos_etela_pohjanmaan,
  Statutes.paatos_lansi_uudenmaan,
  Statutes.paatos_keski_pohjanmaan,
  Statutes.paatos_jyvaskylan_kauppakamarin,
  Statutes.paatos_ahvenanmaan_kauppakamarin,
  Statutes.paatos_helsingin_kauppakamarin,
  Statutes.paatos_tampereen_kauppakamarin,
  Statutes.paatos_lahden_kauppakamarin,
  Statutes.paatos_kotkan_kauppakamarin,
  Statutes.paatos_porin_kauppakamarin,
  Statutes.paatos_kuopion_kauppakamarin,
  Statutes.paatos_turun_kauppakamarin,
  Statutes.paatos_kemin_kauppakamarin,
  Statutes.paatos_oulun_kauppakamarin,
  Statutes.paatos_pakollisten_elinkeinoyhdistys,
  Statutes.paatos_mikkelin_kauppakamarin,
  Statutes.paatos_valuutan_saannostelemisesta,
  Statutes.paatos_ulkomaankaupan_saannostelysta,
  Statutes.paatos_tukku_vahittaiskaupassa,
  Statutes.paatos_tukku_vahittaiskaupassa_1953,
  Statutes.paatos_liikeyrityslaskennan_suoritta,
  Statutes.paatos_merimiestyonvalityksen_jarjes,
  Statutes.paatos_helpotuksista_helsingin,
  Statutes.paatos_olympiakisojen_aiheuttamista_1952,
  Statutes.paatos_koivuhalkojen_hintatakuusta,
  Statutes.paatos_lainojen_myontamisesta,
  Statutes.paatos_eraan_lapin,
  Statutes.paatos_valuutan_saannostelemisesta_1951,
  Statutes.paatos_helpotuksista_helsingin_1951,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1951,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1951,
  Statutes.paatos_tyopalkkojen_saannostelysta_1951,
  Statutes.paatos_polttoaineita_ilmoitusvelvoll,
  Statutes.paatos_koivuhalkojen_hintatakuusta_1951,
  Statutes.paatos_kauppaoppilaitosten_opettajik,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1950,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1950_343,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1950_211,
  Statutes.paatos_hintojen_saannostelyn,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1950,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1950_61,
  Statutes.paatos_huoneenvuokrasaannostelysta_h,
  Statutes.paatos_tarvikkeiden_viennin,
  Statutes.paatos_sahatavaran_viennin,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1949,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1949_337,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1949_429,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1949_601,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1949_223,
  Statutes.paatos_maidon_vapauttamisesta,
  Statutes.paatos_joka_sisaltaa_1948,
  Statutes.paatos_laukkuteollisuustuotteiden_hi,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1948
]

private def tyoJaElinkeinoministerioAikakirjaStatutesPart3 : List StatuteId := [
  Statutes.paatos_joka_sisaltaa_1948_431,
  Statutes.paatos_vapaaehtoisiin_toihin,
  Statutes.paatos_joka_sisaltaa_1948_846,
  Statutes.paatos_joka_sisaltaa_1948_637,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1948_580,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1948_766,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1948_39,
  Statutes.paatos_lumppujen_saannostelysta,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1948,
  Statutes.paatos_yleisista_ohjeista,
  Statutes.paatos_eraissa_vapaaehtoisissa_1948,
  Statutes.paatos_tyonantajain_vapauttamisesta,
  Statutes.vnp_ison_britannian,
  Statutes.paatos_huhtikuun_paivana,
  Statutes.paatos_kotiteollisuuden_edistamislai,
  Statutes.paatos_sahkolaitoksien_sahkolla_1948,
  Statutes.paatos_lihan_saannostelysta,
  Statutes.paatos_joka_sisaltaa_1947_182,
  Statutes.paatos_vari_vernissa,
  Statutes.paatos_kuivien_variaineiden,
  Statutes.paatos_joka_sisaltaa_1947_497,
  Statutes.paatos_joka_sisaltaa_1947_603,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1947,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1947_394,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1947_689,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1947_829,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1947_244,
  Statutes.paatos_kaupparaudan_perushinnasta,
  Statutes.paatos_paperin_saannostelysta,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1947,
  Statutes.paatos_tyopalkkojen_yleisesta,
  Statutes.paatos_lampiman_veden_1947,
  Statutes.paatos_kotiteollisuuden_edistamislai_1947,
  Statutes.paatos_perunan_saannostelysta,
  Statutes.paatos_joka_sisaltaa_1946,
  Statutes.paatos_jarean_havu,
  Statutes.paatos_joka_sisaltaa_1946_886,
  Statutes.paatos_kaivospuun_ostajiksi,
  Statutes.paatos_elinkeinonharjoittajan_hallus,
  Statutes.paatos_joka_sisaltaa_1946_414,
  Statutes.paatos_joka_sisaltaa_1946_949,
  Statutes.paatos_joka_sisaltaa_1946_362,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_237,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_701,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_347,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_752,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_547,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_393,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_659,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_212,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_881,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_14,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1946_59,
  Statutes.paatos_koneturpeen_hintatakuusta,
  Statutes.paatos_tiilien_saannostelysta,
  Statutes.paatos_paperin_saannostelysta_1946,
  Statutes.paatos_joka_sisaltaa_1946_256,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1946,
  Statutes.paatos_irtolaisten_tyolaitoshoidon_1946,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1946_86,
  Statutes.paatos_joka_sisaltaa_1946_680,
  Statutes.paatos_perunan_kuljetuksen,
  Statutes.paatos_tyoasiamiehen_tehtavista,
  Statutes.paatos_sahkovoiman_saannostelysta,
  Statutes.paatos_tarjoilupalkkioista_tyoajasta,
  Statutes.paatos_paperipuun_kaivospuun,
  Statutes.paatos_rahaolojen_saannostelemisesta_1945,
  Statutes.paatos_joka_sisaltaa_1945,
  Statutes.paatos_tyoajasta_rannikko,
  Statutes.paatos_polttoaineiden_kaytosta,
  Statutes.paatos_helsingin_kaupungin_1945,
  Statutes.paatos_puuasiamiestoimesta_kayttopuu,
  Statutes.paatos_kaivospuuksi_kelpaavan,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_1144,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_1254,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_1097,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_237,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_971
]

private def tyoJaElinkeinoministerioAikakirjaStatutesPart4 : List StatuteId := [
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_813,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_360,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_582,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_679,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_936,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_757,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_447,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_417,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_556,
  Statutes.paatos_huoneenvuokrasaannostelysta_h_1945_319,
  Statutes.paatos_eraissa_vapaaehtoisissa_1945,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_628,
  Statutes.paatos_joka_sisaltaa_1945_1112,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_139,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_338,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_740,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_525,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_474,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_255,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_172,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_72,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_996,
  Statutes.paatos_huoneenvuokrasaannostelysta_v_1945_847,
  Statutes.paatos_niista_ehdoista_1945_71,
  Statutes.paatos_irtolaisen_tyolaitoshoidon,
  Statutes.paatos_joka_sisaltaa_1945_963,
  Statutes.paatos_tyonvalitysasioiden_valiaikai,
  Statutes.paatos_joka_koskee_1945,
  Statutes.paatos_rauta_terasputkien,
  Statutes.paatos_sahatavaran_saannostelysta,
  Statutes.paatos_kotiteollisuuden_edistamislai_1945,
  Statutes.paatos_kahvin_kahvinkorvikkeen,
  Statutes.paatos_myytavaksi_tarkoitetun_1944,
  Statutes.paatos_joka_sisaltaa_1944_682,
  Statutes.paatos_polttoaineiden_kaytosta_1944,
  Statutes.paatos_joka_sisaltaa_1944_88,
  Statutes.paatos_tyonantajan_velvollisuudesta,
  Statutes.paatos_kotimaisen_kantotervan,
  Statutes.paatos_niista_ehdoista_1944,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi,
  Statutes.paatos_joka_sisaltaa_1944_83,
  Statutes.paatos_tyontekijain_vuosilomien,
  Statutes.paatos_polttoaineita_ilmoitusvelvoll_1944,
  Statutes.paatos_joka_sisaltaa_1944_609,
  Statutes.kauppa_teollisuusministerion_paatos_1944,
  Statutes.paatos_niista_kunnista,
  Statutes.paatos_hevoskauppaa_rajoittavista,
  Statutes.paatos_siirtovakeen_kuuluvan,
  Statutes.paatos_huoneenvuokrasaannostelyn_jul,
  Statutes.paatos_huoneenvuokrasaannostelyn_jul_1944,
  Statutes.paatos_paperi_kaivospuun,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1944,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1944_795,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1944_578,
  Statutes.paatos_huoneenvuokrasaannostelyn_toi_1944_192,
  Statutes.paatos_huoneenvuokrasaannostelyn_lak,
  Statutes.paatos_havupuutuotteiden_tuotannon,
  Statutes.paatos_tyosopimusten_valiaikaisesta,
  Statutes.paatos_tyopalkkojen_ylimaaraisesta,
  Statutes.paatos_viipurin_sortavalan
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (301 statutes). -/
def tyoJaElinkeinoministerioAikakirjaStatutes : List StatuteId :=
  tyoJaElinkeinoministerioAikakirjaStatutesPart1 ++ tyoJaElinkeinoministerioAikakirjaStatutesPart2 ++ tyoJaElinkeinoministerioAikakirjaStatutesPart3 ++ tyoJaElinkeinoministerioAikakirjaStatutesPart4

private theorem tyoJaElinkeinoministerioAikakirjaStatutes_length : tyoJaElinkeinoministerioAikakirjaStatutes.length = 301 := by
  simp only [tyoJaElinkeinoministerioAikakirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship TEM decisions:
    - Mine Hoisting Installations Safety Decision (372/1969): consolidated eff. 1.11.1995
    - Ship Register Districts Division Decision (210/1956): consolidated eff. 1.11.1992
    - 1973 State Agencies Energy Conservation Decision (858/1973): Finlex anchor 1.1.1973 -/
inductive TEMAikakirjaInstrument where
  | mineHoistingSafety1969
  | shipRegisterDistricts1956
  | stateEnergyConservation1973
  deriving DecidableEq, Repr

def temAikakirjaStatute : TEMAikakirjaInstrument → StatuteId
  | .mineHoistingSafety1969 => Statutes.kauppa_teollisuusministerion_paatos_1969
  | .shipRegisterDistricts1956 => Statutes.maan_jakamisesta_alusrekisterialueis
  | .stateEnergyConservation1973 => Statutes.paatos_virastojen_laitosten

def temAikakirjaEntryDate : TEMAikakirjaInstrument → Date
  | .mineHoistingSafety1969 => { year := 1995, month := 11, day := 1 }
  | .shipRegisterDistricts1956 => { year := 1992, month := 11, day := 1 }
  | .stateEnergyConservation1973 => { year := 1973, month := 1, day := 1 }

def isTEMAikakirjaInForceOn (inst : TEMAikakirjaInstrument) (d : Date) : Bool :=
  decide (temAikakirjaEntryDate inst ≤ d)

theorem tem_aikakirja_rules_and_registry :
    tyoJaElinkeinoministerioAikakirjaStatutes.length = 301 ∧
    (temAikakirjaStatute .mineHoistingSafety1969).rank = .ministryDecree ∧
    isTEMAikakirjaInForceOn .shipRegisterDistricts1956 { year := 1992, month := 11, day := 1 } = true ∧
    isTEMAikakirjaInForceOn .mineHoistingSafety1969 { year := 1995, month := 10, day := 31 } = false := by
  exact ⟨tyoJaElinkeinoministerioAikakirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Chronicle.TyoJaElinkeinoministerioAikakirja
