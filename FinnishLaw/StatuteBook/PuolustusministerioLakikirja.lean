import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of Defence Statute-Book Expansion (23 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 23 live consolidated statutes):
- Asetus poliisin tehtävien suorittamisesta puolustusvoimissa (1344/1995): `/akn/fi/act/statute-consolidated/1995/1344/fin@`
- Laki aluevaihdosta valtion ja Turun kaupungin välillä (637/1994): `/akn/fi/act/statute-consolidated/1994/637/fin@`
- Laki Lapuan kaupungissa sijaitsevan tehdaskiinteistön ja eräiden alueiden luovuttamisesta apporttiomaisuutena Patruunatehdas Lapua Oy:lle (336/1993): `/akn/fi/act/statute-consolidated/1993/336/fin@`
- Asetus miinanraivausmitalista (823/1993): `/akn/fi/act/statute-consolidated/1993/823/fin@`
- Asetus maanpuolustuskorkeakoulusta (668/1992): `/akn/fi/act/statute-consolidated/1992/668/fin@20060735`
- Asetus kemikaalilain valvontaviranomaisista puolustusvoimissa (469/1992): `/akn/fi/act/statute-consolidated/1992/469/fin@`
- Asetus puolustusvoimien eräiden virkojen lakkauttamisesta ja perustamisesta (233/1992): `/akn/fi/act/statute-consolidated/1992/233/fin@`
- Asetus puolustusvoimien eräiden virkojen lakkauttamisesta ja perustamisesta (1735/1991): `/akn/fi/act/statute-consolidated/1991/1735/fin@`
-/

namespace FinnishLaw.StatuteBook.PuolustusministerioLakikirja

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (23 statutes). -/
def puolustusministerioLakikirjaStatutes : List StatuteId := [
  Statutes.poliisin_tehtavien_suorittamisesta,
  Statutes.aluevaihdosta_turun_kaupungin,
  Statutes.lapuan_kaupungissa_sijaitsevan,
  Statutes.miinanraivausmitalista,
  Statutes.maanpuolustuskorkeakoulusta_1992,
  Statutes.kemikaalilain_valvontaviranomaisista,
  Statutes.puolustusvoimien_virkojen_lakkauttam,
  Statutes.puolustusvoimien_virkojen_lakkauttam_1991,
  Statutes.puolustusvoimien_virkojen_lakkauttam_1991_1240,
  Statutes.puolustusvoimien_virkojen_perustamis,
  Statutes.kouvolan_kasarmialueen_myymisesta,
  Statutes.puolustusvoimien_virkojen_lakkauttam_1990,
  Statutes.puolustusministerion_hallinnonalan_v,
  Statutes.puolustusvoimien_virkojen_lakkauttam_1990_741,
  Statutes.insinooriupseeriliiton_ansiomitalist,
  Statutes.kadettikunnan_ansiomitalista,
  Statutes.aluevaihdosta_helsingin_kaupungin_1990_1046,
  Statutes.puolustusvoimien_virkojen_perustamis_1989,
  Statutes.puolustusministerion_hallinnonalan_v_1988,
  Statutes.puolustusvoimien_virkojen_perustamis_1988,
  Statutes.puolustusvoimien_eraan_viran,
  Statutes.terveydenhuollon_puolustusvoimissa,
  Statutes.vakinaisesta_palveluksesta_kieltayty
]

/-- Verbatim Finlex entry-into-force dates for flagship PLM defence decrees:
    - Police Duties in the Defence Forces Decree (1344/1995): 15.12.1995
    - Mine Clearance Medal Decree (823/1993): 1.10.1993
    - National Defence University (MPKK) Decree (668/1992): 1.1.1993 -/
inductive PLMLakikirjaInstrument where
  | defencePoliceDuties1995
  | mineClearanceMedal1993
  | nationalDefenceUniv1992
  deriving DecidableEq, Repr

def plmLakikirjaStatute : PLMLakikirjaInstrument → StatuteId
  | .defencePoliceDuties1995 => Statutes.poliisin_tehtavien_suorittamisesta
  | .mineClearanceMedal1993 => Statutes.miinanraivausmitalista
  | .nationalDefenceUniv1992 => Statutes.maanpuolustuskorkeakoulusta_1992

def plmLakikirjaEntryDate : PLMLakikirjaInstrument → Date
  | .defencePoliceDuties1995 => { year := 1995, month := 12, day := 15 }
  | .mineClearanceMedal1993 => { year := 1993, month := 10, day := 1 }
  | .nationalDefenceUniv1992 => { year := 1993, month := 1, day := 1 }

def isPLMLakikirjaInForceOn (inst : PLMLakikirjaInstrument) (d : Date) : Bool :=
  decide (plmLakikirjaEntryDate inst ≤ d)

theorem plm_lakikirja_rules_and_registry :
    puolustusministerioLakikirjaStatutes.length = 23 ∧
    (plmLakikirjaStatute .nationalDefenceUniv1992).sdkNumber = "668" ∧
    isPLMLakikirjaInForceOn .nationalDefenceUniv1992 { year := 1993, month := 1, day := 1 } = true ∧
    isPLMLakikirjaInForceOn .defencePoliceDuties1995 { year := 1995, month := 12, day := 14 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.StatuteBook.PuolustusministerioLakikirja
