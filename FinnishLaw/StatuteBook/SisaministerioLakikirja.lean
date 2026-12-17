import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of the Interior Statute-Book Expansion (90 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 90 live consolidated statutes):
- Asetus hätäkeskuksia koskevasta kokeilusta (1532/1995): `/akn/fi/act/statute-consolidated/1995/1532/fin@`
- Laki eräistä kuntien valtionosuuksien järjestelyistä vuonna 1996 (1443/1995): `/akn/fi/act/statute-consolidated/1995/1443/fin@`
- Laki kiinteistövaihdosta valtion ja Helsingin kaupungin välillä (1704/1995): `/akn/fi/act/statute-consolidated/1995/1704/fin@`
- Asetus Pelastusopistosta (1237/1994): `/akn/fi/act/statute-consolidated/1994/1237/fin@20031110`
- Laki eräistä poikkeuksista kuntien valtionosuuslain 3 ja 4 §:n säännöksiin vuosina 1994 ja 1995 (853/1994): `/akn/fi/act/statute-consolidated/1994/853/fin@`
- Laki eräistä poikkeuksista kuntien valtionosuuslain säännöksiin vuonna 1995 (1524/1994): `/akn/fi/act/statute-consolidated/1994/1524/fin@`
- Asetus alueiden kehittämisestä (1315/1993): `/akn/fi/act/statute-consolidated/1993/1315/fin@20010574`
- Laki hätäkeskuksia koskevasta kokeilusta (1257/1993): `/akn/fi/act/statute-consolidated/1993/1257/fin@19990060`
-/

namespace FinnishLaw.StatuteBook.SisaministerioLakikirja

open FinnishLaw.Core

private def sisaministerioLakikirjaStatutesPart1 : List StatuteId := [
  Statutes.hatakeskuksia_kokeilusta,
  Statutes.kuntien_valtionosuuksien_jarjestelyi,
  Statutes.kiinteistovaihdosta_helsingin_kaupun,
  Statutes.pelastusopistosta_1994,
  Statutes.poikkeuksista_kuntien_valtionosuusla,
  Statutes.poikkeuksista_kuntien_valtionosuusla_1994,
  Statutes.alueiden_kehittamisesta,
  Statutes.hatakeskuksia_kokeilusta_1993,
  Statutes.kunnallistalouden_hallinnon_neuvotte_1993,
  Statutes.entisen_jugoslavian_kansalaisten,
  Statutes.kuntien_kantokykyluokituksen_toimitt,
  Statutes.kuntaliiton_perustamiseen_liittyvist,
  Statutes.laaninhallitusasetus,
  Statutes.rajavartiolaitoksen_eraan_viran,
  Statutes.kaarinan_kiuruveden_narpion,
  Statutes.turun_porin_laaninhallituksen,
  Statutes.poliisin_virkojen_perustamisesta,
  Statutes.pelastushallinnon_virkojen_perustami,
  Statutes.laaninhallitusten_virkojen_perustami,
  Statutes.kuntien_valtionosuusasetus,
  Statutes.pelastusoppilaitoksista,
  Statutes.kuntien_kantokykyluokituksen_toimitt_1992,
  Statutes.rajavartiolaitoksen_virkojen_perusta,
  Statutes.rajavartiolaitoksen_virkajarjestelyi,
  Statutes.rajavartiolaitoksen_virkajarjestelyi_1991,
  Statutes.virkojen_lakkauttamisesta_perustamis,
  Statutes.virkojen_perustamisesta_lakkauttamis_1991,
  Statutes.virkojen_lakkauttamisesta_perustamis_1991,
  Statutes.oulun_lapin_laaninhallitusten,
  Statutes.laaninhallitusten_virkojen_perustami_1991,
  Statutes.pelastushallinnon_virkojen_perustami_1991,
  Statutes.poliisin_virkojen_perustamisesta_1991,
  Statutes.kiteen_nivalan_orimattilan,
  Statutes.kuntien_vapaaehtoisen_yhdistymisen,
  Statutes.rajavartiolaitoksen_eraan_viran_1990,
  Statutes.rajavartiolaitoksen_sotilasvirkojen,
  Statutes.rajavartiolaitoksen_virkojen_lakkaut,
  Statutes.rajavartiolaitoksen_virkajarjestelyi_1990,
  Statutes.rajavartiolaitoksen_virkajarjestelyi_1990_931,
  Statutes.virkojen_perustamisesta_lakkauttamis_1990,
  Statutes.virkojen_lakkauttamisesta_perustamis_1990_1175,
  Statutes.virkojen_lakkauttamisesta_perustamis_1990_1154,
  Statutes.virkojen_lakkauttamisesta_perustamis_1990_854,
  Statutes.virkojen_lakkauttamisesta_perustamis_1990_748,
  Statutes.hameen_mikkelin_laaninhallitusten,
  Statutes.pelastushallinnon_koulutuskeskuksen,
  Statutes.veikkauksen_valvonnan_valtiolle,
  Statutes.eraan_viran_siirtamisesta_1990,
  Statutes.sisaasiainministerion_virkojen_perus,
  Statutes.rajavartiolaitoksen_virkajarjestelyi_1990_1051,
  Statutes.poliisin_virkojen_perustamisesta_1990,
  Statutes.laaninhallitusten_virkojen_perustami_1990,
  Statutes.pelastushallinnon_virkojen_perustami_1990,
  Statutes.poliisin_eraan_viran,
  Statutes.aluejakoneuvottelukunnasta,
  Statutes.rajavartiolaitoksen_virkojen_lakkaut_1989,
  Statutes.rajavartiolaitoksen_virkojen_lakkaut_1989_607,
  Statutes.rajavartiolaitoksen_virkojen_perusta_1989,
  Statutes.turun_porin_keski,
  Statutes.sisaasiainministerion_hallinnonalan,
  Statutes.sisaasiainministerion_hallinnonalan_1989,
  Statutes.vaestorekisterikeskuksen_virkojen_la,
  Statutes.kymen_lapin_laaninhallituksen,
  Statutes.sisaasiainministerion_hallinnonalaan,
  Statutes.sisaasiainministerion_virkojen_perus_1989,
  Statutes.pelastushallinnon_koulutuskeskuksen_1989,
  Statutes.poliisin_virkojen_perustamisesta_1989,
  Statutes.sisaasiainministerion_eraan_viran,
  Statutes.merenkulkulaitoksen_henkilokunnan_vi,
  Statutes.laaninneuvottelukunnista,
  Statutes.rajavartiolaitoksen_virkojen_lakkaut_1988,
  Statutes.pelastushallinnon_neuvottelukunnasta,
  Statutes.laaninhallitusten_vaestorekisterikes,
  Statutes.sisaasiainministerion_hallinnonalaan_1988,
  Statutes.kuntien_yleisesta_valtionosuudesta,
  Statutes.sisaasiainministerion_hallinnonalaan_1988_809,
  Statutes.pelastushallinnon_koulutuskeskuksen_1988,
  Statutes.pelastushallinnon_koulutuskeskuksen_1988_521,
  Statutes.sisaasiainministerion_virkajarjestel,
  Statutes.sisaasiainministerion_virkojen_perus_1988
]

private def sisaministerioLakikirjaStatutesPart2 : List StatuteId := [
  Statutes.poliisin_virkojen_perustamisesta_1988,
  Statutes.poliisin_virkojen_perustamisesta_1988_1339,
  Statutes.poliisin_virkojen_perustamisesta_1988_1117,
  Statutes.apulaisnimismiehen_viran_perustamise,
  Statutes.valiaikaisesta_poikkeuksesta_raha,
  Statutes.valiaikaisesta_poikkeuksesta_raha_1988,
  Statutes.kuntien_kantokykyluokituksesta,
  Statutes.valiaikaisesta_poikkeuksesta_raha_1985,
  Statutes.vaestokirjahallinnosta,
  Statutes.ulkomaalaisasetus
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (90 statutes). -/
def sisaministerioLakikirjaStatutes : List StatuteId :=
  sisaministerioLakikirjaStatutesPart1 ++ sisaministerioLakikirjaStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship SM rescue & municipal statutes:
    - Emergency Response Centre Trial Decree (1532/1995): 1.1.1996
    - Emergency Services College (Pelastusopisto) Decree (1237/1994): 1.1.1995
    - State–Helsinki Real Estate Exchange Act (1704/1995): 2.1.1996 -/
inductive SMLakikirjaInstrument where
  | emergencyCentreTrial1995
  | rescueCollege1994
  | stateHelsinkiLandSwap1995
  deriving DecidableEq, Repr

def smLakikirjaStatute : SMLakikirjaInstrument → StatuteId
  | .emergencyCentreTrial1995 => Statutes.hatakeskuksia_kokeilusta
  | .rescueCollege1994 => Statutes.pelastusopistosta_1994
  | .stateHelsinkiLandSwap1995 => Statutes.kiinteistovaihdosta_helsingin_kaupun

def smLakikirjaEntryDate : SMLakikirjaInstrument → Date
  | .emergencyCentreTrial1995 => { year := 1996, month := 1, day := 1 }
  | .rescueCollege1994 => { year := 1995, month := 1, day := 1 }
  | .stateHelsinkiLandSwap1995 => { year := 1996, month := 1, day := 2 }

def isSMLakikirjaInForceOn (inst : SMLakikirjaInstrument) (d : Date) : Bool :=
  decide (smLakikirjaEntryDate inst ≤ d)

theorem sm_lakikirja_rules_and_registry :
    sisaministerioLakikirjaStatutes.length = 90 ∧
    (smLakikirjaStatute .stateHelsinkiLandSwap1995).rank = .actOfParliament ∧
    isSMLakikirjaInForceOn .rescueCollege1994 { year := 1995, month := 1, day := 1 } = true ∧
    isSMLakikirjaInForceOn .stateHelsinkiLandSwap1995 { year := 1996, month := 1, day := 1 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [sisaministerioLakikirjaStatutes, List.length_append]
  rfl

end FinnishLaw.StatuteBook.SisaministerioLakikirja
