import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry of Economic Affairs & Employment Consolidated Corpus Expansion (133 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 133 live consolidated statutes):
- Tasavallan presidentin asetus Pohjoiskalotin koulutussäätiöstä Suomen, Norjan ja Ruotsin välillä tehdyn sopimuksen voimaansaattamisesta (61/2012): `/akn/fi/act/statute-consolidated/2012/61/fin@`
- Työ- ja elinkeinoministeriön asetus eräistä leluja koskevista kemiallisista vaatimuksista (1352/2011): `/akn/fi/act/statute-consolidated/2011/1352/fin@20210406`
- Työ- ja elinkeinoministeriön asetus kaivosten nostolaitoksista (1455/2011): `/akn/fi/act/statute-consolidated/2011/1455/fin@`
- Valtioneuvoston asetus turvavarastointiohjelmasta vuonna 2012 (1542/2011): `/akn/fi/act/statute-consolidated/2011/1542/fin@`
- Tasavallan presidentin asetus Eurooppapatenttien myöntämisestä tehdyn yleissopimuksen 65 artiklan soveltamisesta tehdyn sopimuksen voimaasaattamisesta ja sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (1095/2011): `/akn/fi/act/statute-consolidated/2011/1095/fin@`
- Valtioneuvoston asetus turvavarastointiohjelmasta vuonna 2011 (185/2011): `/akn/fi/act/statute-consolidated/2011/185/fin@`
- Tasavallan presidentin asetus kansainvälisen uusiutuvan energian viraston (IRENA) perussäännön voimaansaattamisesta ja perussäännön lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (260/2011): `/akn/fi/act/statute-consolidated/2011/260/fin@`
- Tasavallan presidentin asetus Suomen, Norjan ja Ruotsin välisen Pohjoiskalotin koulutussäätiöstä tehdyn sopimuksen jatkamisesta koskemaan vuotta 2011 noottienvaihdolla tehdyn sopimuksen voimaansaattamisesta (280/2011): `/akn/fi/act/statute-consolidated/2011/280/fin@`
-/

namespace FinnishLaw.Corpus.TyoJaElinkeinoministerioKokoelma

open FinnishLaw.Core

private def tyoJaElinkeinoministerioKokoelmaStatutesPart1 : List StatuteId := [
  Statutes.pohjoiskalotin_koulutussaatiosta_nor_2012,
  Statutes.leluja_kemiallisista_vaatimuksista,
  Statutes.kaivosten_nostolaitoksista,
  Statutes.turvavarastointiohjelmasta_vuonna,
  Statutes.eurooppapatenttien_myontamisesta_teh_2011,
  Statutes.turvavarastointiohjelmasta_vuonna_2011,
  Statutes.kansainvalisen_uusiutuvan_energian,
  Statutes.norjan_ruotsin_valisen_2011,
  Statutes.eurooppapatenttien_myontamisesta_teh_2011_742,
  Statutes.kansainvalisen_uusiutuvan_energian_2011,
  Statutes.paastooikeuksien_kaupan_jarjestelmaa,
  Statutes.turvavarastointiohjelmasta_vuonna_2010,
  Statutes.latvian_valilla_raakaoljyn_2010,
  Statutes.kosmeettisten_valmisteiden_elainkoek,
  Statutes.turvavarastointiohjelmasta_vuonna_2009,
  Statutes.turvavarastointiohjelmasta_vuonna_2008,
  Statutes.tyoministerion_siviilipalvelusvelvol,
  Statutes.kauppa_teollisuusministerion_torjunt,
  Statutes.kauppa_teollisuusministerion_torjunt_2007,
  Statutes.kauppa_teollisuusministerion_torjunt_2007_245,
  Statutes.kauppa_teollisuusministerion_torjunt_2007_1037,
  Statutes.kauppa_teollisuusministerion_torjunt_2007_515,
  Statutes.kauppa_teollisuusministerion_torjunt_2007_814,
  Statutes.kauppa_teollisuusministerion_torjunt_2007_887,
  Statutes.kauppa_teollisuusministerion_torjunt_2007_754,
  Statutes.kauppa_teollisuusministerion_torjunt_2007_822,
  Statutes.kauppa_teollisuusministerion_torjunt_2007_967,
  Statutes.kauppa_teollisuusministerion_elintar,
  Statutes.kauppa_teollisuusministerion_lastenr,
  Statutes.tyoministerion_ihmiskaupan_uhrien,
  Statutes.tyoministerion_merimiespalvelutoimis,
  Statutes.virkojen_perustamisesta_virkojen,
  Statutes.kauppa_teollisuusministerion_sahkonj,
  Statutes.tyoministerion_maahanmuuttoasiain_to,
  Statutes.kauppa_teollisuusministerion_elintar_2006,
  Statutes.kauppa_teollisuusministerion_torjunt_2006,
  Statutes.kauppa_teollisuusministerion_torjunt_2006_1008,
  Statutes.kauppa_teollisuusministerion_torjunt_2006_383,
  Statutes.kauppa_teollisuusministerion_torjunt_2006_554,
  Statutes.kauppa_teollisuusministerion_torjunt_2006_732,
  Statutes.kauppa_teollisuusministerion_torjunt_2006_262,
  Statutes.kauppa_teollisuusministerion_torjunt_2006_955,
  Statutes.kauppa_teollisuusministerion_torjunt_2006_319,
  Statutes.kauppa_teollisuusministerion_torjunt_2006_175,
  Statutes.kauppa_teollisuusministerion_torjunt_2006_81,
  Statutes.kauppa_teollisuusministerion_elintar_2006_762,
  Statutes.turvavarastointiohjelmasta_vuonna_2006,
  Statutes.turvavarastointiohjelmasta_vuonna_2006_169,
  Statutes.viron_valilla_raakaoljyn_2006,
  Statutes.ariane_kantoraketin_tuotantovaihetta,
  Statutes.julkisesti_tuettujen_vienti,
  Statutes.vahingonkorvausvastuusta_ydinvoiman_2005,
  Statutes.vahingonkorvausvastuusta_ydinvoiman_2005_491,
  Statutes.kauppa_teollisuusministerion_elintar_2005,
  Statutes.tyoministerion_siviilipalvelusvelvol_2005,
  Statutes.kauppa_teollisuusministerion_torjunt_2005,
  Statutes.kauppa_teollisuusministerion_torjunt_2005_909,
  Statutes.kauppa_teollisuusministerion_torjunt_2005_935,
  Statutes.kauppa_teollisuusministerion_elintar_2005_181,
  Statutes.kauppa_teollisuusministerion_elintar_2005_141,
  Statutes.turvavarastointiohjelmasta_vuonna_2005,
  Statutes.patenttilakisopimuksen_lainsaadannon,
  Statutes.kauppa_teollisuusministerion_torjunt_2004,
  Statutes.kauppa_teollisuusministerion_torjunt_2004_869,
  Statutes.kauppa_teollisuusministerion_torjunt_2004_464,
  Statutes.kauppa_teollisuusministerion_torjunt_2004_620,
  Statutes.turvavarastointiohjelmasta_vuonna_2004,
  Statutes.kauppa_teollisuusministerion_voimala,
  Statutes.kauppa_teollisuusministerion_sahkont,
  Statutes.kauppa_teollisuusministerion_torjunt_2003,
  Statutes.kauppa_teollisuusministerion_nayttee,
  Statutes.kauppa_teollisuusministerion_torjunt_2003_476,
  Statutes.kauppa_teollisuusministerion_torjunt_2003_777,
  Statutes.kauppa_teollisuusministerion_torjunt_2003_241,
  Statutes.kauppa_teollisuusministerion_torjunt_2003_308,
  Statutes.kauppa_teollisuusministerion_kaakao,
  Statutes.turvavarastointiohjelmasta_vuonna_2003,
  Statutes.kauppa_teollisuusministerion_merkkia,
  Statutes.kauppa_teollisuusministerion_torjunt_2002,
  Statutes.kauppa_teollisuusministerion_torjunt_2002_952
]

private def tyoJaElinkeinoministerioKokoelmaStatutesPart2 : List StatuteId := [
  Statutes.kauppa_teollisuusministerion_torjunt_2002_727,
  Statutes.julkisesta_tyovoimapalvelusta_lain,
  Statutes.kauppa_teollisuusministerion_torjunt_2002_104,
  Statutes.tyoministerion_sailoon_otetulle,
  Statutes.turvavarastointiohjelmasta_vuonna_2002,
  Statutes.el_salvadorin_tasavallan,
  Statutes.uruguayn_itaisen_tasavallan,
  Statutes.dominikaanisen_tasavallan_kanssa_2002,
  Statutes.tunisian_kanssa_tehdyn_2002,
  Statutes.qatarin_kanssa_tehdyn_2002,
  Statutes.costa_rican_kanssa_2002,
  Statutes.kuuban_kanssa_tehdyn,
  Statutes.kauppa_teollisuusministerion_torjunt_2001,
  Statutes.kauppa_teollisuusministerion_torjunt_2001_500,
  Statutes.kauppa_teollisuusministerion_torjunt_2001_273,
  Statutes.kauppa_teollisuusministerion_kotimyy,
  Statutes.turvavarastointiohjelmasta_vuonna_2001,
  Statutes.tyoministerion_tyossakayntialueista,
  Statutes.tyoministerion_tyonantajan_velvollis,
  Statutes.kauppa_teollisuusministerion_sahkon,
  Statutes.kauppa_teollisuusministerion_elintar_2000,
  Statutes.kauppa_teollisuusministerion_kahviuu,
  Statutes.yhteison_sen_jasenvaltioiden_2000,
  Statutes.yhteison_sen_jasenvaltioiden_2000_996,
  Statutes.lapsityon_pahimpien_muotojen,
  Statutes.yksityisia_tyonvalitystoimistoja_kos,
  Statutes.osa_aikatyota_koskevan,
  Statutes.kotityota_koskevan_yleissopimuksen,
  Statutes.huoltovarmuuden_tavoitteista_2018,
  Statutes.huoltovarmuuden_tavoitteista_2013,
  Statutes.huoltovarmuuden_tavoitteista_2008,
  Statutes.teollisuussijoitus_oy_n,
  Statutes.huoltovarmuuden_tavoitteista_2002,
  Statutes.kauppa_teollisuusministerion_paatos_2000,
  Statutes.kauppa_teollisuusministerion_paatos_2000_180,
  Statutes.kauppa_teollisuusministerion_paatos_2000_181,
  Statutes.turvavarastointiohjelmasta_vuonna_2000,
  Statutes.kattilalaitosten_kayton_valvojien,
  Statutes.kynnysarvot_ylittavista_vesi,
  Statutes.kynnysarvot_ylittavista_tavara,
  Statutes.ydinlaitoksen_haltijan_ydinvastuulai,
  Statutes.ammattientarkastusta_koskevaan_yleis,
  Statutes.terveytta_turvallisuutta_kaivoksissa,
  Statutes.yritystuesta_lain_saannosten,
  Statutes.pitkaaikaistyottomien_omaehtoisen_op,
  Statutes.vahittaiskaupan_tyoliikkeiden_liikea,
  Statutes.sahkolain_mukaisten_tehtavien,
  Statutes.ydinenergialain_a_n,
  Statutes.pientyonantajien_palvelukeskuksesta,
  Statutes.patenttisopimukseen_liittymista_kosk,
  Statutes.tilintarkastuslain_n_voimaantulosta,
  Statutes.turvatekniikan_keskuksesta,
  Statutes.tavaroiden_vientivalvonnasta
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (133 statutes). -/
def tyoJaElinkeinoministerioKokoelmaStatutes : List StatuteId :=
  tyoJaElinkeinoministerioKokoelmaStatutesPart1 ++ tyoJaElinkeinoministerioKokoelmaStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship TEM instruments:
    - European Patent Convention Art. 65 London Agreement Decree (1095/2011): 1.11.2011
    - Toy Chemical Safety Requirements Decree (1352/2011): 20.7.2013
    - Mine Hoisting Installations Decree (1455/2011): 1.1.2012 -/
inductive TEMKokoelmaInstrument where
  | epcLondonAgreement2011
  | toyChemicalSafety2011
  | mineHoisting2011
  deriving DecidableEq, Repr

def temKokoelmaStatute : TEMKokoelmaInstrument → StatuteId
  | .epcLondonAgreement2011 => Statutes.eurooppapatenttien_myontamisesta_teh_2011
  | .toyChemicalSafety2011 => Statutes.leluja_kemiallisista_vaatimuksista
  | .mineHoisting2011 => Statutes.kaivosten_nostolaitoksista

def temKokoelmaEntryDate : TEMKokoelmaInstrument → Date
  | .epcLondonAgreement2011 => { year := 2011, month := 11, day := 1 }
  | .toyChemicalSafety2011 => { year := 2013, month := 7, day := 20 }
  | .mineHoisting2011 => { year := 2012, month := 1, day := 1 }

def isTEMKokoelmaInForceOn (inst : TEMKokoelmaInstrument) (d : Date) : Bool :=
  decide (temKokoelmaEntryDate inst ≤ d)

theorem tem_kokoelma_rules_and_registry :
    tyoJaElinkeinoministerioKokoelmaStatutes.length = 133 ∧
    (temKokoelmaStatute .epcLondonAgreement2011).sdkNumber = "1095" ∧
    isTEMKokoelmaInForceOn .toyChemicalSafety2011 { year := 2013, month := 7, day := 20 } = true ∧
    isTEMKokoelmaInForceOn .toyChemicalSafety2011 { year := 2013, month := 7, day := 19 } = false ∧
    isTEMKokoelmaInForceOn .mineHoisting2011 { year := 2012, month := 1, day := 1 } = true := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  simp only [tyoJaElinkeinoministerioKokoelmaStatutes, List.length_append]
  rfl

end FinnishLaw.Corpus.TyoJaElinkeinoministerioKokoelma
