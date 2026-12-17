import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of Agriculture & Forestry Historical Registry Expansion (104 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 104 live consolidated statutes):
- Laki Itävallan kanssa maataloustuotteiden kaupasta tehdyn sopimuksen eräiden määräysten hyväksymisestä (747/1974): `/akn/fi/act/statute-consolidated/1974/747/fin@`
- Asetus Itävallan kanssa maataloustuotteiden kaupasta tehdyn sopimuksen voimaansaattamisesta (748/1974): `/akn/fi/act/statute-consolidated/1974/748/fin@`
- Asetus metsähallinnon peruspalkkaisten virkojen ja tointen perustamisesta ja lakkauttamisesta (54/1974): `/akn/fi/act/statute-consolidated/1974/54/fin@`
- Laki eräiden asutusluottojen järjestelystä (597/1973): `/akn/fi/act/statute-consolidated/1973/597/fin@19880329`
- Asetus maataloustuotteiden tuontimaksuista (259/1973): `/akn/fi/act/statute-consolidated/1973/259/fin@19730542`
- Asetus eräiden myrskytuhoalueiden metsänviljelytöiden suorittamisesta (204/1973): `/akn/fi/act/statute-consolidated/1973/204/fin@19730476`
- Asetus eräiden kotieläinten maahan tuonnista (933/1973): `/akn/fi/act/statute-consolidated/1973/933/fin@19740305`
- Asetus eräiden maa- ja metsätalousministeriön sekä sen alaisten hallinnonalojen virkojen perustamisesta ja lakkauttamisesta (57/1973): `/akn/fi/act/statute-consolidated/1973/57/fin@`
-/

namespace FinnishLaw.Registry.MaaJaMetsatalousministerioRekisteri

open FinnishLaw.Core

private def maaJaMetsatalousministerioRekisteriStatutesPart1 : List StatuteId := [
  Statutes.itavallan_kanssa_maataloustuotteiden,
  Statutes.itavallan_kanssa_maataloustuotteiden_1974,
  Statutes.metsahallinnon_peruspalkkaisten_virk,
  Statutes.asutusluottojen_jarjestelysta,
  Statutes.maataloustuotteiden_tuontimaksuista,
  Statutes.myrskytuhoalueiden_metsanviljelytoid_1973,
  Statutes.kotielainten_maahan_tuonnista,
  Statutes.maa_metsatalousministerion_sen_1973,
  Statutes.karhun_metsastamisesta_1973,
  Statutes.metsahallinnon_virkojen_peruspalkkai,
  Statutes.viran_lakkauttamisesta_perustamisest,
  Statutes.maanmittaushallinnosta,
  Statutes.norjan_kanssa_tenojoen_1972,
  Statutes.norjan_kanssa_tenojoen_1972_948,
  Statutes.maa_metsatalousministerion_alaisten_1972,
  Statutes.luonnonsuojelunvalvojan_tehtavien_si,
  Statutes.metsahallinnon_virkojen_lakkauttamis,
  Statutes.maatalouslautakunnista_1971,
  Statutes.riista_kalatalouden_tutkimuslaitokse_1971,
  Statutes.yhteismetsaosuuksien_lunastamisesta,
  Statutes.maatalousministerion_alaisten_hallin,
  Statutes.yksityisluontoisen_etela_pohjanmaan,
  Statutes.elainten_kuljetuksesta_moottoriajone,
  Statutes.karhun_metsastamisesta_1971,
  Statutes.metsahallinnon_virkojen_lakkauttamis_1971,
  Statutes.viran_lakkauttamisesta_perustamisest_1971,
  Statutes.maanmittauspalkkioiden_korottamisest,
  Statutes.maatalousministerion_alaisten_hallin_1970,
  Statutes.neuvostoliiton_kanssa_kalastuksesta_1970,
  Statutes.kalastuselinkeinon_harjoittamisen_tu,
  Statutes.norjan_ruotsin_tanskan_1970,
  Statutes.metsahallinnon_virkojen_lakkauttamis_1970,
  Statutes.eraan_toimen_perustamisesta,
  Statutes.maanmittauspalkkioiden_korottamisest_1970,
  Statutes.porotila,
  Statutes.maataloustulon_vakaannuttamisesta,
  Statutes.viljantutkimustoimikunnan_tutkimusla,
  Statutes.maatalousministerion_sen_alaisten,
  Statutes.kylvosiementuotannon_edistamisesta_1969,
  Statutes.karhun_metsastamisesta_1969,
  Statutes.tanskan_kesken_maataloustuotteiden,
  Statutes.tanskan_kesken_maataloustuotteiden_1969,
  Statutes.metsahallinnon_toimien_perustamisest,
  Statutes.metsahallinnon_virkojen_siirtamisest,
  Statutes.rehu_lannoiteasetus,
  Statutes.tyoaikalain_virkamiehiin,
  Statutes.maataloustuotteiden_tuontimaksuista_1968,
  Statutes.yksityisluontoisten_maatalousoppilai,
  Statutes.maatalousministerion_alaisten_hallin_1968,
  Statutes.tanskan_kesken_maataloustuotteiden_1968,
  Statutes.tanskan_kesken_maataloustuotteiden_1968_601,
  Statutes.metsahallinnon_eraan_viran_1968,
  Statutes.metsahallinnon_virkojen_siirtamisest_1968,
  Statutes.maanmittauspalkkioiden_korottamisest_1968,
  Statutes.teurasruhojen_punnituksesta,
  Statutes.maataloustuotteiden_hintatasosta,
  Statutes.metsalautakunnista,
  Statutes.maataloustuotteiden_hintatasosta_1967,
  Statutes.elainten_kuljetuksen_rajoittamisesta,
  Statutes.yksityisluontoisten_maataloudelliste,
  Statutes.ruotsin_valilla_paivana,
  Statutes.yhdistyneiden_kansakuntien_elintarvi_1967,
  Statutes.maataloustuotteiden_tuontimaksuista_1966,
  Statutes.tyoaikalain_alaisten_virkamiesten,
  Statutes.maatalouskemian_laitoksesta_1966,
  Statutes.maataloustuotteiden_tuontimaksuista_1966_732,
  Statutes.karhun_metsastamisesta_1966,
  Statutes.sosialististen_neuvostotasavaltain_l_1966,
  Statutes.ruotsin_valilla_tehdyn_1966,
  Statutes.tanskan_kesken_maataloustuotteiden_1966,
  Statutes.tanskan_kesken_maataloustuotteiden_1966_631,
  Statutes.sosialististen_neuvostotasavaltain_l_1966_130,
  Statutes.maanmittauspalkkioiden_korottamisest_1966,
  Statutes.maatalouden_hintapoliittisen_tuen,
  Statutes.maatalouden_perusluotosta,
  Statutes.maatalousministerion_tehtavista_asut,
  Statutes.eraitten_riistaelainten_metsastysaja,
  Statutes.maataloustuotteiden_tuontimaksuista_1965,
  Statutes.metsaoppilaitosten_virkojen_tointen,
  Statutes.yhdistyneiden_kansakuntien_elintarvi_1965
]

private def maaJaMetsatalousministerioRekisteriStatutesPart2 : List StatuteId := [
  Statutes.maanmittauspalkkioiden_korottamisest_1965,
  Statutes.maataloustuotteiden_tuontimaksuista_1964,
  Statutes.kylvosiementuotannon_edistamisesta_1964,
  Statutes.metsanviljelyn_edistamisesta_lain,
  Statutes.maataloustuotteiden_tuontimaksuista_1964_661,
  Statutes.karhun_metsastamisesta_1964,
  Statutes.virkojen_toimien_perustamisesta_1964,
  Statutes.metsa_uittotoissa_suoritetavasta,
  Statutes.maanmittauspalkkioiden_korottamisest_1964,
  Statutes.metsa_uittotoissa_suoritettavasta_1963,
  Statutes.maataloudellisten_oppilaitosten_kurs,
  Statutes.viljan_perunan_puutarhatuotteiden,
  Statutes.yksityisluontoisten_maataloudelliste_1963,
  Statutes.metsa_uittotoissa_suoritettavasta_1963_64,
  Statutes.metsastysasetus,
  Statutes.metsastyksesta_riistanhoidon_omistam,
  Statutes.maatalouden_hintatasosta,
  Statutes.metsa_uittotoissa_suoritettavasta_1962,
  Statutes.vesioikeuksien_toimialueista_sijaint,
  Statutes.viljan_perunan_puutarhatuotteiden_1962,
  Statutes.maatalouden_hintatasosta_1962,
  Statutes.yksityisluontoisten_maataloudelliste_1962,
  Statutes.virkojen_toimien_perustamisesta_1962,
  Statutes.metsastajain_keskusjarjeston_jarjest
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (104 statutes). -/
def maaJaMetsatalousministerioRekisteriStatutes : List StatuteId :=
  maaJaMetsatalousministerioRekisteriStatutesPart1 ++ maaJaMetsatalousministerioRekisteriStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship MMM instruments:
    - Hunting Decree (Metsästysasetus, 406/1962): consolidated eff. 1.8.1992
    - Carcass Weighing Decree (80/1967): 1.6.1990 -/
inductive MMMRekisteriInstrument where
  | huntingDecree1962
  | carcassWeighing1967
  deriving DecidableEq, Repr

def mmmRekisteriStatute : MMMRekisteriInstrument → StatuteId
  | .huntingDecree1962 => Statutes.metsastysasetus
  | .carcassWeighing1967 => Statutes.teurasruhojen_punnituksesta

def mmmRekisteriEntryDate : MMMRekisteriInstrument → Date
  | .huntingDecree1962 => { year := 1992, month := 8, day := 1 }
  | .carcassWeighing1967 => { year := 1990, month := 6, day := 1 }

def isMMMRekisteriInForceOn (inst : MMMRekisteriInstrument) (d : Date) : Bool :=
  decide (mmmRekisteriEntryDate inst ≤ d)

theorem mmm_rekisteri_rules_and_registry :
    maaJaMetsatalousministerioRekisteriStatutes.length = 104 ∧
    (mmmRekisteriStatute .huntingDecree1962).sdkNumber = "406" ∧
    isMMMRekisteriInForceOn .huntingDecree1962 { year := 1992, month := 8, day := 1 } = true ∧
    isMMMRekisteriInForceOn .carcassWeighing1967 { year := 1990, month := 5, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [maaJaMetsatalousministerioRekisteriStatutes, List.length_append]
  rfl

end FinnishLaw.Registry.MaaJaMetsatalousministerioRekisteri
