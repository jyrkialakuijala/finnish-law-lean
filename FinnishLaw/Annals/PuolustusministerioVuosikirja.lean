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
# Ministry of Defence Official Decisions & Annals Expansion (74 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 74 live consolidated statutes):
- Asetus koskeva korotettuja palkkaetuja sotilas- ja siviilivirkakunnan sekä kirkollisviraston virkataloinmetsänhoitajille (41-006/1907): `/akn/fi/act/statute-consolidated/1907/41-006/fin@19070041`
- Asetus oikeuden myöntämisestä niille hajoitettujen Suomen sotajoukkojen upseereille, jotka ovat siirtyneet palvelemaan Keisarikunnassa, niin myös niiden perheille, saada ylimääräistä eläkettä Suomen yleisistä varoista emeritaalieläkettä vastaava määrä (32-001/1906): `/akn/fi/act/statute-consolidated/1906/32-001/fin@19060032`
- Asetus Suomen valtiovaroista valtakunnanrahastoon sotilastarpeisiin vuonna 1905 suoritettavasta apumaksusta (34-006/1905): `/akn/fi/act/statute-consolidated/1905/34-006/fin@19050034`
- siitä että sotajoukkojen hallinnosta ja linnoitusten hoidosta annettujen Asetusten sekä sotatilaan julistettuja paikkakuntia koskevain Säännösten vaikutus ulotetaan Suomenmaahan (35-005/1904): `/akn/fi/act/statute-consolidated/1904/35-005/fin@19040035`
- Asetus koskeva Keisarillisen Suomen Senaatin Sota-asiain toimituskunnan lakkauttamista (32-006/1903): `/akn/fi/act/statute-consolidated/1903/32-006/fin@19030032`
- Asetus Suomen Sotakomisariaatin lakkauttamisesta (32-011/1903): `/akn/fi/act/statute-consolidated/1903/32-011/fin@19030032`
- Laki Suomen Suuriruhtinanmaan Sotilasrahaston meno- ja tuloarvio vuodeksi 1900. (7-001/1900): `/akn/fi/act/statute-consolidated/1900/7-001/fin@19000007`
- Puolustusministeriön päätös asevelvollisten yleisistä varusmiespalvelukseen astumispäivistä vuosina 2001-2002 (68/1999): `/akn/fi/act/statute-consolidated/1999/68/fin@`
-/

namespace FinnishLaw.Annals.PuolustusministerioVuosikirja

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (74 statutes). -/
def puolustusministerioVuosikirjaStatutes : List StatuteId := [
  Statutes.korotettuja_palkkaetuja_sotilas,
  Statutes.oikeuden_myontamisesta_niille,
  Statutes.valtiovaroista_valtakunnanrahastoon,
  Statutes.siita_etta_sotajoukkojen,
  Statutes.keisarillisen_senaatin_sota,
  Statutes.sotakomisariaatin_lakkauttamisesta,
  Statutes.suuriruhtinanmaan_sotilasrahaston_me,
  Statutes.puolustusministerion_paatos_asevelvo,
  Statutes.puolustusministerion_paatos_puolustu,
  Statutes.puolustusministerion_paatos_asevelvo_1997,
  Statutes.puolustusministerion_paatos_puolustu_1995,
  Statutes.puolustusministerion_paatos_alueen,
  Statutes.puolustusministerion_paatos_vapaaeht,
  Statutes.puolustusministerion_paatos_vapaaeht_1994,
  Statutes.puolustusministerion_virkojen_lakkau,
  Statutes.puolustusministerion_paatos_asevelvo_1994,
  Statutes.puolustusministerion_paatos_asevelvo_1993,
  Statutes.puolustusministerion_paatos_ilmakuva,
  Statutes.puolustusministerion_paatos_puolustu_1992,
  Statutes.puolustusministerion_paatos_asevelvo_1992,
  Statutes.puolustusministerion_paatos_asevelvo_1991,
  Statutes.puolustusministerion_paatos_alueen_1990,
  Statutes.puolustusministerion_paatos_asevelvo_1990,
  Statutes.puolustusministerion_paatos_asevelvo_1989,
  Statutes.puolustusministerion_paatos_sota,
  Statutes.puolustusministerion_paatos_asevelvo_1988,
  Statutes.puolustusministerion_paatos_asevelvo_1987,
  Statutes.sosiaali_terveysministerion_paatos_1987_1014,
  Statutes.puolustusministerion_paatos_asevelvo_1987_410,
  Statutes.paatos_sotilasvammalain_n,
  Statutes.paatos_asevelvollisten_vakinaiseen,
  Statutes.paatos_sotilasvammalain_n_1985,
  Statutes.paatos_asevelvollisten_vakinaiseen_1985,
  Statutes.rauhanturvaamishenkiloston_palveluss,
  Statutes.paatos_asevelvolliselle_muulta,
  Statutes.paatos_sotilasvammalain_n_1984,
  Statutes.paatos_asevelvollisten_vakinaiseen_1984,
  Statutes.paatos_ylimaaraisen_veteraanielakkee,
  Statutes.paatos_niista_vuonna,
  Statutes.paatos_paikkakuntien_kalleusluokituk,
  Statutes.paatos_kuntien_ryhmityksesta_1983,
  Statutes.paatos_sotilasvammalain_n_1983,
  Statutes.paatos_asevelvollisten_vakinaiseen_1983,
  Statutes.paatos_niista_vuonna_1982,
  Statutes.paatos_sotilasvammalain_n_1982,
  Statutes.paatos_asevelvollisten_vakinaiseen_1982,
  Statutes.paatos_niista_vuosina,
  Statutes.paatos_niista_vuonna_1981,
  Statutes.paatos_paikkakuntien_kalleusluokituk_1981,
  Statutes.paatos_sotilasvammalain_n_1981,
  Statutes.paatos_asevelvollisten_vakinaiseen_1981,
  Statutes.paatos_paikkakuntien_kalleusluokituk_1980,
  Statutes.paatos_sotilasvammalain_n_1980,
  Statutes.paatos_kuntien_ryhmityksesta_1980_1003,
  Statutes.paatos_kuntien_ryhmityksesta_1980_393,
  Statutes.paatos_asevelvollisten_vakinaiseen_1980,
  Statutes.paatos_sotilasvammalain_n_1979,
  Statutes.paatos_asevelvollisen_vakinaiseen,
  Statutes.paatos_paikkakuntien_kalleusluokituk_1978,
  Statutes.paatos_sotilasvammalain_n_1978,
  Statutes.paatos_asevelvollisten_vakinaiseen_1978,
  Statutes.paatos_kuntien_ryhmityksesta_1977_1046,
  Statutes.paatos_paikkakuntien_kalleusluokituk_1977,
  Statutes.paatos_kuntien_ryhmityksesta_1977_362,
  Statutes.paatos_asevelvollisten_vakinaiseen_1977,
  Statutes.paatos_paikkakuntien_kalleusluokituk_1976,
  Statutes.paatos_asevelvollisten_vakinaiseen_1976,
  Statutes.paatos_asevelvollisten_vakinaiseen_1975,
  Statutes.paatos_ylimaaraisista_sotaelakkeista,
  Statutes.paatos_asevelvollisten_vakinaiseen_1974,
  Statutes.paatos_korvauksen_suorittamisesta_1973_680,
  Statutes.paatos_paikkakuntien_kalleusluokituk_1973,
  Statutes.paatos_korvauksen_suorittamisesta_1973_681,
  Statutes.paatos_asevelvollisten_vakinaiseen_1973
]

/-- Verbatim Finlex entry-into-force dates for flagship PLM defence decisions:
    - Conscript Induction Dates 2001– Decision (68/1999): 15.2.1999
    - Defence Materiel Export & Transit Decision (192/1997): 15.3.1997
    - Territorial Surveillance & Integrity Decision (292/1994): 1.5.1994 -/
inductive PLMVuosikirjaInstrument where
  | conscriptInduction2001
  | defenceExportTransit1997
  | territorialSurveillance1994
  deriving DecidableEq, Repr

def plmVuosikirjaStatute : PLMVuosikirjaInstrument → StatuteId
  | .conscriptInduction2001 => Statutes.puolustusministerion_paatos_asevelvo
  | .defenceExportTransit1997 => Statutes.puolustusministerion_paatos_puolustu
  | .territorialSurveillance1994 => Statutes.puolustusministerion_paatos_alueen

def plmVuosikirjaEntryDate : PLMVuosikirjaInstrument → Date
  | .conscriptInduction2001 => { year := 1999, month := 2, day := 15 }
  | .defenceExportTransit1997 => { year := 1997, month := 3, day := 15 }
  | .territorialSurveillance1994 => { year := 1994, month := 5, day := 1 }

def isPLMVuosikirjaInForceOn (inst : PLMVuosikirjaInstrument) (d : Date) : Bool :=
  decide (plmVuosikirjaEntryDate inst ≤ d)

theorem plm_vuosikirja_rules_and_registry :
    puolustusministerioVuosikirjaStatutes.length = 74 ∧
    (plmVuosikirjaStatute .conscriptInduction2001).rank = .ministryDecree ∧
    isPLMVuosikirjaInForceOn .territorialSurveillance1994 { year := 1994, month := 5, day := 1 } = true ∧
    isPLMVuosikirjaInForceOn .conscriptInduction2001 { year := 1999, month := 2, day := 14 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Annals.PuolustusministerioVuosikirja
