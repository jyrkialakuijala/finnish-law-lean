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
# Ministry of Social Affairs & Health Ledger Expansion (231 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 231 live consolidated statutes):
- Päätös Joroisten piirilääkärin piirin lakkauttamisesta (66/1944): `/akn/fi/act/statute-consolidated/1944/66/fin@`
- Päätös veroäyrien enimmäismääristä äitiysavustushakemuksia käsiteltäessä (954/1943): `/akn/fi/act/statute-consolidated/1943/954/fin@`
- Päätös siirtoväen huoltotehtävien siirtämisestä eräissä tapauksissa kunnallisten huoltoviranomaisten hoidettavaksi. (179/1943): `/akn/fi/act/statute-consolidated/1943/179/fin@`
- Päätös poliisitoimen haltijain matkakustannusten korvauksesta ja päivärahasta eräissä tapauksissa (337/1943): `/akn/fi/act/statute-consolidated/1943/337/fin@`
- Päätös kansaneläkelakia koskevista poikkeuksista. (521/1943): `/akn/fi/act/statute-consolidated/1943/521/fin@`
- Päätös kansaneläkelakia koskevista poikkeuksista. (243/1943): `/akn/fi/act/statute-consolidated/1943/243/fin@`
- Päätös lyhytaikaisesta tilapäisestä työstä saadun palkan siitä vähimmäismäärästä, josta alkaen kansaneläkelaissa säädetty vakuutusmaksun ennakkomaksu on suoritettava (1099/1943): `/akn/fi/act/statute-consolidated/1943/1099/fin@`
- Päätös eräiden piirilääkärien piirien lakkauttamisesta (75/1943): `/akn/fi/act/statute-consolidated/1943/75/fin@`
-/

namespace FinnishLaw.Ledger.SosiaaliJaTerveysministerioLuettelo

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioLuetteloStatutesPart1 : List StatuteId := [
  Statutes.paatos_joroisten_piirilaakarin,
  Statutes.paatos_veroayrien_enimmaismaarista_1943,
  Statutes.paatos_siirtovaen_huoltotehtavien_1943,
  Statutes.paatos_poliisitoimen_haltijain,
  Statutes.paatos_kansanelakelakia_poikkeuksist,
  Statutes.paatos_kansanelakelakia_poikkeuksist_1943,
  Statutes.paatos_lyhytaikaisesta_tilapaisesta,
  Statutes.paatos_piirilaakarien_piirien_1943,
  Statutes.paatos_yleisten_kansanhuoltoa,
  Statutes.paatos_kansanhuoltoa_koskevien,
  Statutes.kansanelakelakia_poikkeuksista,
  Statutes.paatos_niista_perusteista_1942,
  Statutes.paatos_kansanelakelakia_poikkeuksist_1942,
  Statutes.paatos_jonka_mukaan_1942,
  Statutes.paatos_siirtovaen_huoltotehtavien_1942,
  Statutes.paatos_ravintorasvojen_jakelusta,
  Statutes.paatos_ravintorasvojen_jakelusta_1942,
  Statutes.paatos_siirtovaen_huoltotehtavien_1942_645,
  Statutes.paatos_siirtovaen_huoltotehtavien_1942_839,
  Statutes.paatos_laatokalla_meripalveluksessa,
  Statutes.paatos_kansanhuoltopiirien_toimistoj,
  Statutes.paatos_jonka_mukaan_1941,
  Statutes.paatos_posion_kunnan,
  Statutes.paatos_tyontekijain_tapaturmavakuutu_1941,
  Statutes.paatos_liikevaihtoverolain_aiheuttam_1941,
  Statutes.paatos_liikevaihtoveron_aiheuttamist,
  Statutes.paatos_vakuutusmaksujen_palauttamise,
  Statutes.paatos_kansanhuoltopiirien_toimistoj_1940,
  Statutes.paatos_siirtovaen_siirretyn,
  Statutes.paatos_sisaltava_kansanhuoltoministe,
  Statutes.paatos_huolto_nimiselle,
  Statutes.paatos_kansanhuoltoministerion_tilit,
  Statutes.paatos_siirtovaen_huoltojohtajille,
  Statutes.paatos_maan_jakamisesta_1939,
  Statutes.paatos_henkivakuutussopimuksen_ehtoj,
  Statutes.paatos_uuden_laaketaksan,
  Statutes.paatos_uuden_laaketaksan_1939,
  Statutes.paatos_metsahallinnon_viran,
  Statutes.paatos_jonka_mukaan_1938,
  Statutes.paatos_niista_perusteista_1938,
  Statutes.paatos_jonka_mukaan_1938_309,
  Statutes.paatos_jonka_mukaan_1938_163,
  Statutes.paatos_jonka_mukaan_1938_407,
  Statutes.paatos_niiden_vahinkojen_1938,
  Statutes.paatos_tyopalkan_laskemisperusteista,
  Statutes.paatos_niista_perusteista_1937,
  Statutes.paatos_jonka_mukaan_1937,
  Statutes.paatos_kajaanin_kaupungin,
  Statutes.paatos_kansanelakelaitoksen_erinaist,
  Statutes.paatos_yleisen_alkoholistihuoltolan,
  Statutes.paatos_uuden_laaketaksan_1937,
  Statutes.paatos_merimieselakelaitoksen_lakkau,
  Statutes.paatos_niista_perusteista_1936,
  Statutes.paatos_jonka_mukaan_1936,
  Statutes.paatos_jonka_mukaan_1936_232,
  Statutes.paatos_jonka_mukaan_1936_94,
  Statutes.paatos_jonka_mukaan_1936_95,
  Statutes.paatos_jonka_mukaan_1936_231,
  Statutes.paatos_apteekkitavara_muiden_1936,
  Statutes.paatos_joka_sisaltaa_1935_312,
  Statutes.paatos_ohjesaannon_vahvistamisesta,
  Statutes.paatos_jonka_mukaan_1935,
  Statutes.paatos_jonka_mukaan_1935_339,
  Statutes.paatos_n_s,
  Statutes.paatos_uuden_laaketaksan_1935,
  Statutes.paatos_henkivakuutusyhtion_aktuaarin,
  Statutes.paatos_uuden_laaketaksan_1934,
  Statutes.paatos_jonka_mukaan_1933,
  Statutes.paatos_lyhytaikaisten_velkasitoumust,
  Statutes.paatos_jonka_mukaan_1932,
  Statutes.paatos_jonka_mukaan_1932_204,
  Statutes.paatos_jonka_mukaan_1932_304,
  Statutes.paatos_ahvenanmaan_yleisen,
  Statutes.paatos_tyottomyyden_lieventamiseksi,
  Statutes.paatos_markan_obligatiolainasta,
  Statutes.paatos_sairaanhoitolaitosten_nimityk,
  Statutes.paatos_tampereen_piirilaakarin,
  Statutes.paatos_jonka_mukaan_1931,
  Statutes.paatos_jonka_mukaan_1931_144,
  Statutes.paatos_vaasan_laanin_1931
]

private def sosiaaliJaTerveysministerioLuetteloStatutesPart2 : List StatuteId := [
  Statutes.paatos_jonka_mukaan_1930,
  Statutes.paatos_jolla_maarataan_1930,
  Statutes.paatos_jonka_mukaan_1930_173,
  Statutes.paatos_jonka_mukaan_1930_228,
  Statutes.paatos_jonka_mukaan_1929,
  Statutes.valtioneuvoston_paatos_jonka,
  Statutes.paatos_denaturoitujen_alkoholipitois,
  Statutes.paatos_raittiuslautakunnista_raittiu,
  Statutes.paatos_jonka_mukaan_1928,
  Statutes.paatos_jonka_mukaan_1928_45,
  Statutes.paatos_tie_vesirakennushallinnon,
  Statutes.paatos_sisaltava_laakintohallituksen,
  Statutes.paatos_jonka_mukaan_1927,
  Statutes.paatos_jonka_mukaan_1927_57,
  Statutes.paatos_metsatieteellisen_koelaitokse,
  Statutes.paatos_jonka_mukaan_1926,
  Statutes.paatos_jonka_mukaan_1926_227,
  Statutes.paatos_jonka_mukaan_1926_300,
  Statutes.paatos_jonka_mukaan_1926_313,
  Statutes.paatos_jonka_mukaan_1926_257,
  Statutes.paatos_jonka_mukaan_1926_228,
  Statutes.paatos_tapaturmavakuutuslain_toimeen,
  Statutes.paatos_jonka_mukaan_1925,
  Statutes.paatos_joka_koskee_1925,
  Statutes.paatos_alkoholiliikkeen_tililaitokse,
  Statutes.paatos_jolla_tyovaen,
  Statutes.paatos_jolla_tyovaen_1924,
  Statutes.paatos_spriin_alkoholijuomain,
  Statutes.paatos_jolla_vakuutusneuvosto,
  Statutes.paatos_uuden_elakeohjesaannon,
  Statutes.paatos_jonka_mukaan_1923,
  Statutes.paatos_jonka_mukaan_1923_210,
  Statutes.paatos_jonka_mukaan_1923_227,
  Statutes.paatos_jonka_mukaan_1923_226,
  Statutes.paatos_ruotsin_tanskan,
  Statutes.paatos_joka_koskee_1923_20,
  Statutes.paatos_valtionrautateiden_elakelaito,
  Statutes.paatos_jonka_mukaan_1922,
  Statutes.paatos_joka_sisaltaa_1921,
  Statutes.paatos_joka_koskee_1921,
  Statutes.paatos_jonka_mukaan_1921,
  Statutes.paatos_jonka_mukaan_1921_248,
  Statutes.paatos_sosialiministerion_raittiusos,
  Statutes.paatos_alkoholiliikkeen_johdosta,
  Statutes.paatos_jolla_petsamon_1921,
  Statutes.paatos_vapaakirjeoikeudesta_laakinto,
  Statutes.paatos_denaturoitujen_alkoholipitois_1920,
  Statutes.paatos_joka_sisaltaa_1920_153,
  Statutes.paatos_joka_koskee_1920,
  Statutes.paatos_siita_ettei,
  Statutes.paatos_korotetun_apumaksun,
  Statutes.paatos_niista_perusteista_1920,
  Statutes.paatos_postirahanvapaudesta_sosialim,
  Statutes.paatos_joka_koskee_1919_153_003,
  Statutes.paatos_niista_ohjeista,
  Statutes.paatos_kemin_kaupungin,
  Statutes.paatos_alkoholipitoisten_aineiden,
  Statutes.paatos_joka_koskee_1919_12_007,
  Statutes.paatos_joka_koskee_1918,
  Statutes.paatos_jonka_mukaan_1918,
  Statutes.paatos_alkoholipitoisten_aineiden_1918,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_101_003,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_145_001,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_176_003,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_122_000,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_65_016,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_78_001,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_65_036,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_36_001,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_54_007,
  Statutes.paatos_joka_koskee_1918_49_006,
  Statutes.paatos_takavarikoitujen_alkoholipito,
  Statutes.paatos_alkoholipitoisten_aineiden_1918_148_006,
  Statutes.paatos_sosiaalivaltuutettujen_asetta,
  Statutes.paatos_erinaisten_apteekkitavarain,
  Statutes.senaatin_paatos_alkoholipitoisten,
  Statutes.senaatin_paatos_alkoholipitoisten_1917,
  Statutes.senaatin_paatos_alkoholipitoisten_1917_63_001,
  Statutes.senaatin_paatos_jolla_1917_120_031,
  Statutes.senaatin_paatos_alkoholipitoisten_1917_104_000
]

private def sosiaaliJaTerveysministerioLuetteloStatutesPart3 : List StatuteId := [
  Statutes.senaatin_paatos_jonka,
  Statutes.keisarillisen_senaatin_paatos_1917_6_001,
  Statutes.senaatin_paatos_jonka_1917,
  Statutes.keisarillisen_senaatin_paatos_1917_12_002,
  Statutes.senaatin_paatos_jonka_1917_62_522,
  Statutes.senaatin_paatos_jonka_1917_62_022,
  Statutes.senaatin_paatos_joka_1917_122_022,
  Statutes.senaatin_paatos_tilastollisia,
  Statutes.paatos_alkoholinpitoisten_aineiden,
  Statutes.paatos_valiaikaista_veroa,
  Statutes.paatos_vapaakirjeoikeudesta_kunnalli,
  Statutes.paatos_valiaikaisen_maksun,
  Statutes.paatos_sen_erityisen,
  Statutes.paatos_sen_maksun,
  Statutes.paatos_sen_valiaikaisen,
  Statutes.paatos_alkoholinpitoisten_aineiden_1915,
  Statutes.paatos_laakarinkatsastuksen_lakkautt,
  Statutes.paatos_laakarintarkastuksen_toimitta,
  Statutes.paatos_laakarintarkastuksen_toimitta_1915,
  Statutes.paatos_jolla_muutetaan_1914,
  Statutes.paatos_vakuutusosakeyhtio_kalevalle,
  Statutes.paatos_erityisen_maksun,
  Statutes.paatos_porvoon_kaupungin_1914,
  Statutes.paatos_tornion_kaupungin_1914,
  Statutes.paatos_vapaasijojen_luvusta,
  Statutes.paatos_sairaaloissa_suoritettavia,
  Statutes.paatos_kakisalmen_kaupungin,
  Statutes.paatos_helsingin_yleisen,
  Statutes.paatos_sisaltava_tarkempia_1912,
  Statutes.paatos_vapaasijain_jakamisesta,
  Statutes.paatos_tornion_yleisen,
  Statutes.paatos_armollisen_kaskyn,
  Statutes.paatos_viipurin_kaupungin,
  Statutes.paatos_ajasta_milloin,
  Statutes.paatos_porin_yleisen,
  Statutes.paatos_ajasta_mista,
  Statutes.paatos_joka_koskee_1911_9_008,
  Statutes.paatos_viipurin_laaninsairaalan,
  Statutes.paatos_joka_koskee_1910_78_004,
  Statutes.paatos_joka_koskee_1910_37_004,
  Statutes.paatos_tampereen_yleisen,
  Statutes.paatos_sairaaloissa_suoritettavia_1910,
  Statutes.paatos_elainlaakaripiireja,
  Statutes.paatos_tutkimuksia_varten,
  Statutes.paatos_helsingin_kaupungin_1909,
  Statutes.paatos_postirahanvapauden_myontamise_1909,
  Statutes.paatos_kajaanin_uuden,
  Statutes.paatos_suojarven_pitajan,
  Statutes.m_ylimaaraisen_elainlaakaripiirin,
  Statutes.m_yksityisen_henkilon,
  Statutes.paatos_helsingin_yleisen_1907,
  Statutes.paatos_niuvanniemen_keskuslaitoksen,
  Statutes.paatos_luotsi_majakkalaitoksen,
  Statutes.paatos_joensuun_yleisen,
  Statutes.paatos_kittilan_piirin,
  Statutes.paatos_joensuun_kaupungin,
  Statutes.paatos_yhden_ylihoitajattarentoimen,
  Statutes.paatos_wiipurin_laaninsairaalan,
  Statutes.paatos_kunnanelainlaakareille_myonne,
  Statutes.m_laakarin_asettamisesta,
  Statutes.paatos_nikolainkaupungin_maistraatin,
  Statutes.paatos_hameenlinnan_kaupunginlaakari,
  Statutes.paatos_vakuutusmaksutaksaa_keisariku,
  Statutes.paatos_laaninelainlaakarinvirkain_ko,
  Statutes.paatos_viipurin_laanin_1903,
  Statutes.paatos_ohjesaantoa_merimiesten,
  Statutes.paatos_keisarilliseen_senaattiin_1901_3_001,
  Statutes.paatos_keisarilliseen_senaattiin_1901_3_013,
  Statutes.paatos_keisarilliseen_senaattiin_1901_13_003,
  Statutes.paatos_keisarillisen_majesteetin_1900_38_006,
  Statutes.paatos_keisarilliseen_senaattiin_1900_38_017
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (231 statutes). -/
def sosiaaliJaTerveysministerioLuetteloStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioLuetteloStatutesPart1 ++ sosiaaliJaTerveysministerioLuetteloStatutesPart2 ++ sosiaaliJaTerveysministerioLuetteloStatutesPart3

private theorem sosiaaliJaTerveysministerioLuetteloStatutes_length : sosiaaliJaTerveysministerioLuetteloStatutes.length = 231 := by
  simp only [sosiaaliJaTerveysministerioLuetteloStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship STM decisions:
    - 1917 Senate Alcohol Requisition Decision (79-000/1917): 4.10.1917
    - 1943 Maternity Grant Tax-Unit Ceiling Decision (954/1943): Finlex anchor 1.1.1943
    - 1943 National Pensions Act Exceptions Decision (521/1943): Finlex anchor 1.1.1943 -/
inductive STMLuetteloInstrument where
  | senateAlcoholOrder1917
  | maternityGrantCeiling1943
  | nationalPensionsExcept1943
  deriving DecidableEq, Repr

def stmLuetteloStatute : STMLuetteloInstrument → StatuteId
  | .senateAlcoholOrder1917 => Statutes.senaatin_paatos_alkoholipitoisten
  | .maternityGrantCeiling1943 => Statutes.paatos_veroayrien_enimmaismaarista_1943
  | .nationalPensionsExcept1943 => Statutes.paatos_kansanelakelakia_poikkeuksist

def stmLuetteloEntryDate : STMLuetteloInstrument → Date
  | .senateAlcoholOrder1917 => { year := 1917, month := 10, day := 4 }
  | .maternityGrantCeiling1943 => { year := 1943, month := 1, day := 1 }
  | .nationalPensionsExcept1943 => { year := 1943, month := 1, day := 1 }

def isSTMLuetteloInForceOn (inst : STMLuetteloInstrument) (d : Date) : Bool :=
  decide (stmLuetteloEntryDate inst ≤ d)

theorem stm_luettelo_rules_and_registry :
    sosiaaliJaTerveysministerioLuetteloStatutes.length = 231 ∧
    (stmLuetteloStatute .senateAlcoholOrder1917).sdkNumber = "79-000" ∧
    isSTMLuetteloInForceOn .senateAlcoholOrder1917 { year := 1917, month := 10, day := 4 } = true ∧
    isSTMLuetteloInForceOn .senateAlcoholOrder1917 { year := 1917, month := 10, day := 3 } = false := by
  exact ⟨sosiaaliJaTerveysministerioLuetteloStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Ledger.SosiaaliJaTerveysministerioLuettelo
