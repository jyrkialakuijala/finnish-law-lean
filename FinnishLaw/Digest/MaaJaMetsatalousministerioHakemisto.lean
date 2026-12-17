import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of Agriculture & Forestry Historical Digest Expansion (141 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 141 live consolidated statutes):
- Laki eräiden lakkautettujen kreikkalaiskatolisten seurakuntien valtiolle luovuttamien kirkollisten irtaimistoesineiden käyttämisestä (61/1962): `/akn/fi/act/statute-consolidated/1962/61/fin@`
- Asetus maanmittauspalkkioiden korottamisesta (577/1962): `/akn/fi/act/statute-consolidated/1962/577/fin@`
- Asetus maanmittauspalkkioiden korottamisesta (271/1962): `/akn/fi/act/statute-consolidated/1962/271/fin@`
- Asetus valtion viljavarastosta (596/1961): `/akn/fi/act/statute-consolidated/1961/596/fin@19660619`
- Asetus vähimmäispalkoista metsä- ja uittotöissä (440/1961): `/akn/fi/act/statute-consolidated/1961/440/fin@`
- Asetus metsänojitustyöstä maksettavista palkkioista (12/1961): `/akn/fi/act/statute-consolidated/1961/12/fin@`
- Asetus maitotaloustuotteiden tarkastuslaitoksesta (53/1961): `/akn/fi/act/statute-consolidated/1961/53/fin@19620341`
- Asetus eräiden yksityisluontoisten maataloudellisten oppilaitosten ottamisesta valtion haltuun (41/1961): `/akn/fi/act/statute-consolidated/1961/41/fin@`
-/

namespace FinnishLaw.Digest.MaaJaMetsatalousministerioHakemisto

open FinnishLaw.Core

private def maaJaMetsatalousministerioHakemistoStatutesPart1 : List StatuteId := [
  Statutes.lakkautettujen_kreikkalaiskatolisten,
  Statutes.maanmittauspalkkioiden_korottamisest_1962,
  Statutes.maanmittauspalkkioiden_korottamisest_1962_271,
  Statutes.viljavarastosta_1961,
  Statutes.vahimmaispalkoista_metsa_uittotoissa,
  Statutes.metsanojitustyosta_maksettavista_pal,
  Statutes.maitotaloustuotteiden_tarkastuslaito,
  Statutes.yksityisluontoisten_maataloudelliste_1961,
  Statutes.vahimmaispalkoista_metsa_uittotoissa_1961,
  Statutes.tampereen_parkanon_seinajoen,
  Statutes.tilusvaihdon_toimittamisesta_sallan,
  Statutes.maanmittaustoimituksessa_tapahtuvast,
  Statutes.maanmittauspalkkioiden_korottamisest_1961,
  Statutes.kaavoitusalueiden_jakoasetus,
  Statutes.lihantarkastusasetus,
  Statutes.lihan_lihavalmisteiden_viennista,
  Statutes.lihavalmisteiden_valmistuksen_valvon,
  Statutes.maanmittaustoimitusten_tukemisesta_v,
  Statutes.maatalouskoneiden_tutkimuslaitoksest_1960,
  Statutes.metsaojitustyosta_maksettavista_palk,
  Statutes.s_maatalouskoneiden_tutkimuslaitokse,
  Statutes.tielain_n_nojalla,
  Statutes.maatalouden_perusparannustoista_suor,
  Statutes.maatalouden_perusparannustoista_suor_1960,
  Statutes.maanmittauskonttoreiden_perustamises,
  Statutes.yksityisluontoisten_maatalousoppilai_1960,
  Statutes.pohjois_karjalan_laanin,
  Statutes.ruotsin_valilla_toukokuun,
  Statutes.virkojen_toimien_perustamisesta_1960,
  Statutes.norjan_valilla_tenojoen,
  Statutes.viljan_hinnasta_eraissa,
  Statutes.metsahallinnon_virkojen_lakkauttamis_1960,
  Statutes.maanmittauspalkkioiden_korottamisest_1960,
  Statutes.maatalousministerion_tehtavista_asut_1959,
  Statutes.maataloudellisten_oppilaitosten_hall,
  Statutes.kotimaisen_kylvosiementuotannon_edis,
  Statutes.maatalousministerion_asutusasiainosa,
  Statutes.yksityisluontoisten_maataloudelliste_1959,
  Statutes.sosialististen_neuvostotasavaltain_l_1959,
  Statutes.viljan_hinnasta_eraissa_1959,
  Statutes.maanmittauspalkkioiden_korottamisest_1959,
  Statutes.maatalouden_hintatasosta_1958,
  Statutes.metsanparannusasetus,
  Statutes.kotimaisen_viljan_menekin,
  Statutes.maatalousministerion_alaisten_hallin_1958,
  Statutes.norjan_kanssa_poroaitojen_1958,
  Statutes.viljan_hinnasta_eraissa_1958,
  Statutes.viljan_hinnasta_eraissa_1958_538,
  Statutes.maanmittauspalkkioiden_korottamisest_1958,
  Statutes.metsanparannuslaki,
  Statutes.viljan_perunan_puutarhatuotteiden_1957,
  Statutes.viljan_perunan_puutarhatuotteiden_1957_319,
  Statutes.maatalouskoelaitoksen_koeasemien_vir,
  Statutes.nylands_svenska_lantbrukssallskap,
  Statutes.porkkalan_palautuslain,
  Statutes.porkkalan_alueella_toimitettavista,
  Statutes.invaliidisaation_maatalousoppilaitok,
  Statutes.porkkalan_palautuslaki,
  Statutes.maanmittauspalkkioiden_korottamisest_1956,
  Statutes.petoelainten_tappamien_porojen,
  Statutes.riekon_jatketusta_metsastyksesta,
  Statutes.maatalouden_tutkimuskeskuksesta_1956,
  Statutes.lapin_laanin_maanmittauskonttorin,
  Statutes.maataloustulon_vakaannuttamisesta_1956,
  Statutes.porkkalan_alueen_valiaikaisesta,
  Statutes.kotimaisen_kylvosiementuotannon_edis_1955,
  Statutes.kotkien_kalasaaksen_tunturihaukan,
  Statutes.liikkumisesta_oleskelusta_porkkalan,
  Statutes.maatalouskemiallisen_laboratorion_to,
  Statutes.kotimaisen_viljan_menekin_1955,
  Statutes.elainten_kuljetuksesta_moottoriajone_1955,
  Statutes.petoelainten_tapporahojen_suorittami,
  Statutes.sosialististen_neuvostotasavaltain_l_1955,
  Statutes.vuoden_poroaitasopimukseen_tehtyjen,
  Statutes.kalanpyydyksissa_kaytettavista_valom,
  Statutes.rusakkojaniksen_metsastyksesta,
  Statutes.viljankuivureiden_viljankuivauslaito,
  Statutes.metsahallituksen_yksityismetsain_val,
  Statutes.maatalousministerion_sen_alaisten_1954,
  Statutes.metsanparannuslaki_1953
]

private def maaJaMetsatalousministerioHakemistoStatutesPart2 : List StatuteId := [
  Statutes.yksityisluontoisten_maatalousoppilai_1953,
  Statutes.tenojoen_kalastuspiirin_kalastussaan,
  Statutes.metsanparannusasetus_1953,
  Statutes.maatalousministerion_yleisen_osaston,
  Statutes.eraan_uuden_viran,
  Statutes.kalastuksesta_kymijoessa_korkeakoske,
  Statutes.norjan_valisen_tenojoen,
  Statutes.maanmittaustoimituksissa_maarattyjen,
  Statutes.toimenpiteista_elaintautien_leviamis,
  Statutes.maanmittaustoimituksissa_maarattyjen_1952,
  Statutes.rusakkojaniksen_metsastyksesta_1952,
  Statutes.norjan_kanssa_poroaitojen_1952,
  Statutes.norjan_kanssa_poroaitojen_1952_471,
  Statutes.valiaikaisista_toimenpiteista_maanha,
  Statutes.virheellisesti_maksettujen_leipavilj,
  Statutes.metsanhoitoyhdistyksista_1951,
  Statutes.viljavarastosta_1951,
  Statutes.valiaikaisesta_kalastusoikeudesta_la,
  Statutes.toimenpiteista_elaintautien_leviamis_1951,
  Statutes.metsanparannus_puutavaran_kuljetusto,
  Statutes.valiaikaisesta_kalastusoikeudesta,
  Statutes.maatalousministerion_tuotanto_osasto,
  Statutes.taydentavista_saannoksista_suoritett,
  Statutes.maatalousministerion_yhden_vanhemman,
  Statutes.kotimaisen_siementuotannon_edistamis,
  Statutes.maataloustilastosta_lain,
  Statutes.viljavarastojen_rakentamisen_rahoitt,
  Statutes.kotielainten_keinosiemennyksen_harjo,
  Statutes.maanmittauskustannusten_suorittamise,
  Statutes.valiaikaisesta_kalastusoikeudesta_la_1949,
  Statutes.maanmittauskustannusten_suorittamise_1949,
  Statutes.valio_laatusiemenen_vaatimuksista,
  Statutes.maatalouskoneiden_tyovalineiden_pako,
  Statutes.valiaikaisesta_kalastusoikeudesta_1949,
  Statutes.norjan_valilla_menettelysta,
  Statutes.norjan_valilla_menettelysta_1949,
  Statutes.sopimukseen_uuden_kalastussaannon,
  Statutes.lakkautettujen_kreikkalaiskatolisten_1949,
  Statutes.poronhoitolain,
  Statutes.metsanparannuslaki_1948,
  Statutes.petoelainten_tapporahojen_suorittami_1948,
  Statutes.leipaviljan_tuotannon_tukemisesta,
  Statutes.metsalintujen_riekon_peltopyyn,
  Statutes.metsanparannuslain_toimeenpanemisest,
  Statutes.yhdistyneiden_kansakuntien_elintarvi_1948,
  Statutes.maatalousministerion_hallintoalaan_k,
  Statutes.siementarkastuslaitoksesta_1947,
  Statutes.valiaikaisesta_kalastusoikeudesta_la_1947,
  Statutes.valiaikaisesta_kalastusoikeudesta_la_1947_34,
  Statutes.maatalousministerion_asutusasiainosa_1947,
  Statutes.valiaikaisesta_kalastusoikeudesta_1947,
  Statutes.valiaikaisesta_kalastusoikeudesta_1947_33,
  Statutes.sosialististen_neuvostotasavaltain_l_1947_480,
  Statutes.kreikkalaiskatolisten_seurakuntain_p,
  Statutes.kreikkalaiskatolisten_seurakuntain_p_1947,
  Statutes.assistentin_viran_perustamisesta,
  Statutes.valiaikaisesta_kalastusoikeudesta_la_1946,
  Statutes.maanmittaustoimituksissa_maarattyjen_1946,
  Statutes.valiaikaisesta_kalastusoikeudesta_1946,
  Statutes.maanmittaustoimituksissa_maarattyjen_1946_496,
  Statutes.maanmittaustoimitusten_avustamisesta
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (141 statutes). -/
def maaJaMetsatalousministerioHakemistoStatutes : List StatuteId :=
  maaJaMetsatalousministerioHakemistoStatutesPart1 ++ maaJaMetsatalousministerioHakemistoStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship MMM instruments:
    - Planning Area Land-Division Decree (Kaavoitusalueiden jakoasetus, 353/1960): consolidated eff. 1.5.1991
    - Meat Inspection Decree (Lihantarkastusasetus, 219/1960): consolidated eff. 1.1.1994
    - Forestry Management Associations Decree (422/1951): consolidated eff. 1.3.1991 -/
inductive MMMHakemistoInstrument where
  | planningLandDivision1960
  | meatInspection1960
  | forestryAssociations1951
  deriving DecidableEq, Repr

def mmmHakemistoStatute : MMMHakemistoInstrument → StatuteId
  | .planningLandDivision1960 => Statutes.kaavoitusalueiden_jakoasetus
  | .meatInspection1960 => Statutes.lihantarkastusasetus
  | .forestryAssociations1951 => Statutes.metsanhoitoyhdistyksista_1951

def mmmHakemistoEntryDate : MMMHakemistoInstrument → Date
  | .planningLandDivision1960 => { year := 1991, month := 5, day := 1 }
  | .meatInspection1960 => { year := 1994, month := 1, day := 1 }
  | .forestryAssociations1951 => { year := 1991, month := 3, day := 1 }

def isMMMHakemistoInForceOn (inst : MMMHakemistoInstrument) (d : Date) : Bool :=
  decide (mmmHakemistoEntryDate inst ≤ d)

theorem mmm_hakemisto_rules_and_registry :
    maaJaMetsatalousministerioHakemistoStatutes.length = 141 ∧
    (mmmHakemistoStatute .meatInspection1960).sdkNumber = "219" ∧
    isMMMHakemistoInForceOn .planningLandDivision1960 { year := 1991, month := 5, day := 1 } = true ∧
    isMMMHakemistoInForceOn .meatInspection1960 { year := 1993, month := 12, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [maaJaMetsatalousministerioHakemistoStatutes, List.length_append]
  rfl

end FinnishLaw.Digest.MaaJaMetsatalousministerioHakemisto
