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
# Ministry of Justice Official Decisions & Annals Expansion (91 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 91 live consolidated statutes):
- Asetus uusien edustajanvaalien toimittamisesta (9-001/1913): `/akn/fi/act/statute-consolidated/1913/9-001/fin@19130009`
- Asetus Raahen kaupungin ulosottoviranomaisten järjestämisestä (21-001/1912): `/akn/fi/act/statute-consolidated/1912/21-001/fin@19120021`
- Asetus Suomen keskusvankilain uusista vuosirahansäännöistä (27-001/1911): `/akn/fi/act/statute-consolidated/1911/27-001/fin@19110027`
- Asetus uusien edustajavaalien toimittamisesta (61-002/1910): `/akn/fi/act/statute-consolidated/1910/61-002/fin@19100061`
- Asetus koskeva Kajaanin kaupungin ulosottoviranomaisten järjestämistä (24-001/1909): `/akn/fi/act/statute-consolidated/1909/24-001/fin@19090024`
- Asetus uusien edustajavaalien toimittamisesta (60-002/1909): `/akn/fi/act/statute-consolidated/1909/60-002/fin@19090060`
- Asetus uusien edustajanvaalien toimittamisesta (7-002/1909): `/akn/fi/act/statute-consolidated/1909/7-002/fin@19090007`
- Asetus uusien edustajavaalien toimittamisesta (11-002/1908): `/akn/fi/act/statute-consolidated/1908/11-002/fin@19080011`
-/

namespace FinnishLaw.Annals.OikeusministerioVuosikirja

open FinnishLaw.Core

private def oikeusministerioVuosikirjaStatutesPart1 : List StatuteId := [
  Statutes.uusien_edustajanvaalien_toimittamise,
  Statutes.raahen_kaupungin_ulosottoviranomaist,
  Statutes.keskusvankilain_uusista_vuosirahansa,
  Statutes.uusien_edustajavaalien_toimittamises,
  Statutes.kajaanin_kaupungin_ulosottoviranomai,
  Statutes.uusien_edustajavaalien_toimittamises_1909,
  Statutes.uusien_edustajanvaalien_toimittamise_1909,
  Statutes.uusien_edustajavaalien_toimittamises_1908,
  Statutes.tyonvalvojantoimien_perustamisesta_k,
  Statutes.joka_kasittaa_suuriruhtinaanmaan,
  Statutes.niista_ajoista_jolloin,
  Statutes.maan_kuritushuoneiden_tyo,
  Statutes.jolla_kumotaan_paivana_1905,
  Statutes.toisen_esittelijasihteerinviran_peru,
  Statutes.matkastipendeja_henkiloille_jotka,
  Statutes.kansanedustajien_paikkojen_jaosta_1998,
  Statutes.laaninoikeuksien_tuomiopiireista,
  Statutes.oikeusministerion_paatos_suomesta,
  Statutes.oikeusministerion_paatos_valitsijayh_1996,
  Statutes.korkeimman_oikeuden_tyojarjestys_1994,
  Statutes.oikeusministerion_hallinnonalan_virk_1994,
  Statutes.oikeusministerion_hallinnonalan_virk_1994_63,
  Statutes.kansanedustajien_paikkojen_jaosta_1994,
  Statutes.oikeusministerion_hallinnonalan_virk_1993,
  Statutes.oikeusministerion_hallinnonalan_virk_1993_164,
  Statutes.kaupunginviskaalinvirastoista,
  Statutes.oikeusministerion_paatos_tasavallan,
  Statutes.porvoon_raastuvanoikeuden_lakkauttam,
  Statutes.oikeusministerion_paatos_suojaosuude,
  Statutes.vesiylioikeuden_tyojarjestys,
  Statutes.vesioikeuksien_tyojarjestys,
  Statutes.oikeusministerion_paatos_rangaistusm,
  Statutes.iisalmen_raastuvanoikeuden_lakkautta,
  Statutes.oikeusministerion_paatos_suojaosuude_1990,
  Statutes.kansanedustajien_paikkojen_jaosta_1990,
  Statutes.iin_tuomiokunnan_oulun,
  Statutes.tornion_raastuvanoikeuden_lakkauttam,
  Statutes.henkilorekisterien_rekisteriselostei,
  Statutes.oikeusministerion_paatos_suojaosuude_1988,
  Statutes.oikeusministerion_paatos_tasavallan_1987,
  Statutes.oikeusministerion_paatos_suojaosuude_1987,
  Statutes.tasavallan_presidentin_valitsijamies_1987,
  Statutes.palkkasaataviin_rinnastettavien_saam_1987,
  Statutes.oikeusministerion_paatos_suojaosuude_1986,
  Statutes.paatos_oikeusministerion_virkojen,
  Statutes.paatos_kansanedustajain_paikkojen,
  Statutes.oikeusministerion_paatos_suojaosuude_1985,
  Statutes.paatos_toimenpiteista_kansainvalisii,
  Statutes.paatos_heinolan_raastuvanoikeuden,
  Statutes.paatos_porin_kihlakunnan,
  Statutes.oikeusministerion_paatos_suojaosuude_1984,
  Statutes.paatos_loviisan_raastuvanoikeuden,
  Statutes.paatos_varkauden_kihlakunnan,
  Statutes.oikeusministerion_paatos_suojaosuude_1983,
  Statutes.paatos_pudasjarven_kihlakunnan,
  Statutes.virka_itsehallintoalueiden_liikennep,
  Statutes.oikeusministerion_paatos_virka,
  Statutes.paatos_niista_palkkioista,
  Statutes.oikeusministerion_paatos_suojaosuude_1982,
  Statutes.paatos_raastuvanoikeuksien_lakkautta,
  Statutes.paatos_yleisten_oikeusaputoimistojen,
  Statutes.paatos_kansanedustajain_paikkojen_1982,
  Statutes.paatos_uudenkaarlepyyn_kihlakunnan,
  Statutes.paatos_tasavallan_presidentin_1981,
  Statutes.paatos_maarianhaminan_raastuvanoikeu,
  Statutes.paatos_tasavallan_presidentin_1981_751,
  Statutes.korkeimman_hallinto_oikeuden_1979,
  Statutes.paatos_tammisaaren_raastuvanoikeuden,
  Statutes.paatos_turun_ita,
  Statutes.paatos_turun_vaasan,
  Statutes.paatos_kansanedustajain_paikkojen_1978,
  Statutes.paatos_kajaanin_raastuvanoikeuden,
  Statutes.paatos_tasavallan_presidentin_1977,
  Statutes.paatos_vaasan_raastuvanoikeuden,
  Statutes.paatos_kokkolan_raastuvanoikeuden,
  Statutes.paatos_porvoon_raastuvanoikeuden,
  Statutes.paatos_lahden_raastuvanoikeuden,
  Statutes.paatos_hameenlinnan_raastuvanoikeude,
  Statutes.paatos_joensuun_raastuvanoikeuden,
  Statutes.paatos_kotkan_raastuvanoikeuden
]

private def oikeusministerioVuosikirjaStatutesPart2 : List StatuteId := [
  Statutes.paatos_hollolan_iitin,
  Statutes.paatos_tampereen_raastuvanoikeuden,
  Statutes.paatos_kansanedustajain_paikkojen_1975,
  Statutes.paatos_porin_raastuvanoikeuden,
  Statutes.paatos_rauman_raastuvanoikeuden,
  Statutes.paatos_oulun_raastuvanoikeuden,
  Statutes.paatos_korvauksen_suorittamisesta_1973,
  Statutes.paatos_korvauksen_suorittamisesta_1973_443,
  Statutes.paatos_savonlinnan_raastuvanoikeuden,
  Statutes.paatos_tornion_raastuvanoikeuden,
  Statutes.paatos_raahen_raastuvanoikeuden
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (91 statutes). -/
def oikeusministerioVuosikirjaStatutes : List StatuteId :=
  oikeusministerioVuosikirjaStatutesPart1 ++ oikeusministerioVuosikirjaStatutesPart2

private theorem oikeusministerioVuosikirjaStatutes_length : oikeusministerioVuosikirjaStatutes.length = 91 := by
  simp only [oikeusministerioVuosikirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force dates for flagship Ministry of Justice instruments:
    - Supreme Court (KKO) Rules of Procedure (787/1994): 1.9.1994
    - Parliamentary Seat Allocation Across Constituencies (756/1998): 1.11.1998
    - County Administrative Courts Jurisdictions (795/1997): 1.9.1997 -/
inductive JusticeVuosikirjaInstrument where
  | supremeCourtRules1994
  | parliamentarySeats1998
  | countyAdminCourts1997
  deriving DecidableEq, Repr

def justiceVuosikirjaStatute : JusticeVuosikirjaInstrument → StatuteId
  | .supremeCourtRules1994 => Statutes.korkeimman_oikeuden_tyojarjestys_1994
  | .parliamentarySeats1998 => Statutes.kansanedustajien_paikkojen_jaosta_1998
  | .countyAdminCourts1997 => Statutes.laaninoikeuksien_tuomiopiireista

def justiceVuosikirjaEntryDate : JusticeVuosikirjaInstrument → Date
  | .supremeCourtRules1994 => { year := 1994, month := 9, day := 1 }
  | .parliamentarySeats1998 => { year := 1998, month := 11, day := 1 }
  | .countyAdminCourts1997 => { year := 1997, month := 9, day := 1 }

def isJusticeVuosikirjaInForceOn (inst : JusticeVuosikirjaInstrument) (d : Date) : Bool :=
  decide (justiceVuosikirjaEntryDate inst ≤ d)

theorem oikeusministerio_vuosikirja_rules_and_registry :
    oikeusministerioVuosikirjaStatutes.length = 91 ∧
    (justiceVuosikirjaStatute .supremeCourtRules1994).sdkNumber = "787" ∧
    isJusticeVuosikirjaInForceOn .supremeCourtRules1994 { year := 1994, month := 9, day := 1 } = true ∧
    isJusticeVuosikirjaInForceOn .parliamentarySeats1998 { year := 1998, month := 10, day := 31 } = false := by
  exact ⟨oikeusministerioVuosikirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Annals.OikeusministerioVuosikirja
