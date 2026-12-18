import FinnishLaw.Core.ProvenanceExpandedBK
import FinnishLaw.Core.ProvenanceExpandedBL
import FinnishLaw.Core.ProvenanceExpandedBM
import FinnishLaw.Core.ProvenanceExpandedBN
import FinnishLaw.Core.ProvenanceExpandedBO
import FinnishLaw.Core.ProvenanceExpandedBP
import FinnishLaw.Core.ProvenanceExpandedBQ
import FinnishLaw.Core.ProvenanceExpandedBR
import FinnishLaw.Core.Time

/-!
# Prime Minister's Office, Parliament & General Statutory Roll Catalogue (251 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (251 catalogued statutes):
- Laki sosiaali- ja terveyskertomuksesta annetun lain kumoamisesta (20/2014): `/akn/fi/act/statute-consolidated/2014/20/fin@`
- Laki kehitysyhteistyötä koskevan kertomuksen antamisesta eduskunnalle annetun lain kumoamisesta (19/2014): `/akn/fi/act/statute-consolidated/2014/19/fin@`
- Laki aluksen lastiviivojen määräämisestä ja merkitsemisestä suoritettavasta maksusta annetun lain kumoamisesta (1691/2009): `/akn/fi/act/statute-consolidated/2009/1691/fin@`
- Laki valtiopäiväjärjestyksen 61 §:n kumoamisesta (657/1994): `/akn/fi/act/statute-consolidated/1994/657/fin@`
- Laki asiain ratkaisemisesta valtioneuvostossa ja sen ministeriöissä annetun lain kumoamisesta (1121/1993): `/akn/fi/act/statute-consolidated/1993/1121/fin@19941049`
- Laki eräiden virastojen ja laitosten menosääntöjen perusteiden muuttamisesta (10/1987): `/akn/fi/act/statute-consolidated/1987/10/fin@`
-/

namespace FinnishLaw.Roll.ValtioneuvostoJaEduskuntaRulla

open FinnishLaw.Core

private def valtioneuvostoJaEduskuntaRullaStatutesPart1 : List StatuteId := [
  Statutes.eduskunnan_paatos_valtioneuvoston,
  Statutes.eduskunnan_paatos_valtioneuvoston_2024,
  Statutes.pankin_ilmoitus_viitekorosta_2023,
  Statutes.tasavallan_presidentin_avoin_2023,
  Statutes.tasavallan_presidentin_avoin_2023_261,
  Statutes.tasavallan_presidentin_avoin_2023_878,
  Statutes.tasavallan_presidentin_avoin_2023_5,
  Statutes.pankin_ilmoitus_viitekorosta_2022,
  Statutes.pankin_ilmoitus_viitekorosta_2022_519,
  Statutes.tasavallan_presidentin_avoin_2022,
  Statutes.tasavallan_presidentin_avoin_2022_845,
  Statutes.tasavallan_presidentin_avoin_2022_109,
  Statutes.tasavallan_presidentin_avoin_2022_407,
  Statutes.valmiuslain_ssa_saadettyjen,
  Statutes.valmiuslain_n_momentissa,
  Statutes.pankin_ilmoitus_viitekorosta_2021,
  Statutes.tasavallan_presidentin_avoin_2021,
  Statutes.tasavallan_presidentin_avoin_2021_768,
  Statutes.tasavallan_presidentin_avoin_2021_982,
  Statutes.valmiuslain_ssa_saadettyjen_2020,
  Statutes.valmiuslain_ssa_saadettyjen_2020_217,
  Statutes.valmiuslain_ssa_saadetyn,
  Statutes.pankin_ilmoitus_viitekorosta_2020_1213,
  Statutes.tasavallan_presidentin_avoin_2020,
  Statutes.tasavallan_presidentin_avoin_2020_424,
  Statutes.tasavallan_presidentin_avoin_2020_602,
  Statutes.eduskunnan_paatos_valtioneuvoston_2020,
  Statutes.vuoden_iii_lisatalousarvio_2020,
  Statutes.vuoden_ii_lisatalousarvio_2020,
  Statutes.vuoden_lisatalousarvio_2020,
  Statutes.pankin_ilmoitus_viitekorosta_2019,
  Statutes.pankin_ilmoitus_viitekorosta_2019_792,
  Statutes.tasavallan_presidentin_avoin_2019,
  Statutes.tasavallan_presidentin_avoin_2019_945,
  Statutes.tasavallan_presidentin_avoin_2019_1248,
  Statutes.tasavallan_presidentin_avoin_2019_720,
  Statutes.vuoden_iii_lisatalousarvio_2019,
  Statutes.vuoden_iv_lisatalousarvio_2019,
  Statutes.tasavallan_presidentin_avoin_2018,
  Statutes.valtioneuvoston_kansliasta_valtioneu,
  Statutes.pankin_ilmoitus_viitekorosta_2017,
  Statutes.pankin_ilmoitus_viitekorosta_2017_416,
  Statutes.tasavallan_presidentin_avoin_2017,
  Statutes.tasavallan_presidentin_avoin_2017_920,
  Statutes.tasavallan_presidentin_avoin_2017_606,
  Statutes.tasavallan_presidentin_avoin_2017_26,
  Statutes.pankin_ilmoitus_viitekorosta_2016,
  Statutes.pankin_ilmoitus_viitekorosta_2016_518,
  Statutes.tasavallan_presidentin_avoin_2016,
  Statutes.tasavallan_presidentin_avoin_2016_672,
  Statutes.pankin_ilmoitus_viitekorosta_2015,
  Statutes.pankin_ilmoitus_viitekorosta_2015_829,
  Statutes.tasavallan_presidentin_avoin_2015,
  Statutes.tasavallan_presidentin_avoin_2015_699,
  Statutes.sosiaali_terveyskertomuksesta_lain,
  Statutes.kehitysyhteistyota_koskevan_kertomuk,
  Statutes.pankin_ilmoitus_viitekorosta_2014,
  Statutes.pankin_ilmoitus_viitekorosta_2014_479,
  Statutes.tasavallan_presidentin_avoin_2014,
  Statutes.tasavallan_presidentin_avoin_2014_440,
  Statutes.tasavallan_presidentin_avoin_2014_284,
  Statutes.tasavallan_presidentin_avoin_2014_480,
  Statutes.pankin_ilmoitus_viitekorosta_2013,
  Statutes.pankin_ilmoitus_viitekorosta_2013_472,
  Statutes.tasavallan_presidentin_avoin_2013,
  Statutes.tasavallan_presidentin_avoin_2013_768,
  Statutes.tasavallan_presidentin_avoin_2013_719,
  Statutes.maatalousyrittajien_lomituspalveluas,
  Statutes.pankin_ilmoitus_viitekorosta_2012,
  Statutes.pankin_ilmoitus_viitekorosta_2012_380,
  Statutes.tasavallan_presidentin_avoin_2012,
  Statutes.tasavallan_presidentin_avoin_2012_403,
  Statutes.pankin_ilmoitus_viitekorosta_2011,
  Statutes.tasavallan_presidentin_avoin_2011,
  Statutes.tasavallan_presidentin_avoin_2011_773,
  Statutes.vuoden_lisatalousarvio_2011,
  Statutes.pankin_ilmoitus_viitekorosta_2010,
  Statutes.pankin_ilmoitus_viitekorosta_2010_639,
  Statutes.tasavallan_presidentin_avoin_2010,
  Statutes.tasavallan_presidentin_avoin_2010_443,
  Statutes.tasavallan_presidentin_avoin_2010_843,
  Statutes.aluksen_lastiviivojen_maaraamisesta_2009,
  Statutes.pankin_ilmoitus_viitekorosta_2009,
  Statutes.pankin_ilmoitus_viitekorosta_2009_496,
  Statutes.tasavallan_presidentin_avoin_2009,
  Statutes.eduskunnan_paatos_valtioneuvoston_2009,
  Statutes.pankin_ilmoitus_viitekorosta_2008,
  Statutes.tasavallan_presidentin_avoin_2008,
  Statutes.tasavallan_presidentin_avoin_2008_193,
  Statutes.tasavallan_presidentin_avoin_2008_204,
  Statutes.pankin_ilmoitus_viitekorosta_2008_447,
  Statutes.eduskunnan_paatos_valtiontilintarkas,
  Statutes.pankin_ilmoitus_viitekorosta_2007,
  Statutes.pankin_ilmoitus_viitekorosta_2007_732,
  Statutes.tasavallan_presidentin_avoin_2007,
  Statutes.tasavallan_presidentin_avoin_2007_638,
  Statutes.tasavallan_presidentin_avoin_2007_859,
  Statutes.tasavallan_presidentin_avoin_2007_490,
  Statutes.pankin_ilmoitus_viitekorosta_2006,
  Statutes.pankin_ilmoitus_viitekorosta_2006_537
]

private def valtioneuvostoJaEduskuntaRullaStatutesPart2 : List StatuteId := [
  Statutes.tasavallan_presidentin_avoin_2006,
  Statutes.tasavallan_presidentin_avoin_2006_161,
  Statutes.pankin_ilmoitus_viitekorosta_2005,
  Statutes.pankin_ilmoitus_viitekorosta_2005_502,
  Statutes.tasavallan_presidentin_avoin_2005,
  Statutes.tasavallan_presidentin_avoin_2005_692,
  Statutes.pankin_ilmoitus_viitekorosta_2004,
  Statutes.pankin_ilmoitus_viitekorosta_2004_612,
  Statutes.eduskunnan_paatos_valtioneuvoston_2004,
  Statutes.pankin_ilmoitus_viitekorosta_2003,
  Statutes.pankin_ilmoitus_viitekorosta_2003_586,
  Statutes.tasavallan_presidentin_avoin_2003,
  Statutes.tasavallan_presidentin_avoin_2003_320,
  Statutes.pankin_ilmoitus_viitekorosta_2002,
  Statutes.pankin_ilmoitus_viitekorosta_2002_557,
  Statutes.tasavallan_presidentin_avoin_2002,
  Statutes.tasavallan_presidentin_avoin_2002_455,
  Statutes.tasavallan_presidentin_avoin_2002_301,
  Statutes.tasavallan_presidentin_avoin_2002_75,
  Statutes.tasavallan_presidentin_avoin_2002_2,
  Statutes.kolttalain_muuttamisesta_lain_2001,
  Statutes.tasavallan_presidentin_avoin_2001,
  Statutes.valtiopaivien_juhlamenoista_kumoamis,
  Statutes.tasavallan_presidentin_avoin_2000,
  Statutes.tasavallan_presidentin_avoin_2000_629,
  Statutes.tasavallan_presidentin_avoin_2000_354,
  Statutes.tasavallan_presidentin_avoin_2000_779,
  Statutes.tasavallan_presidentin_avoin_1999,
  Statutes.tasavallan_presidentin_avoin_1999_494,
  Statutes.pankin_ilmoitus_vahvistetusta,
  Statutes.pankin_ilmoitus_voimassa,
  Statutes.tasavallan_presidentin_avoin_1998,
  Statutes.tasavallan_presidentin_avoin_1998_667,
  Statutes.pankin_ilmoitus_vahvistetusta_1997,
  Statutes.tasavallan_presidentin_avoin_1997,
  Statutes.tasavallan_presidentin_avoin_1997_291,
  Statutes.tasavallan_presidentin_avoin_1997_251,
  Statutes.pankin_ilmoitus_vahvistetusta_1996,
  Statutes.eduskunnan_paatos_eduskunnan,
  Statutes.pankin_ilmoitus_voimassa_1996,
  Statutes.pankin_ilmoitus_voimassa_1996_28,
  Statutes.tasavallan_presidentin_avoin_1996,
  Statutes.investointien_ohjaamista_koskevien,
  Statutes.eduskunnan_paatos_eduskunnan_1995,
  Statutes.pankin_ilmoitus_vahvistetusta_1995,
  Statutes.pankin_ilmoitus_voimassa_1995,
  Statutes.pankin_ilmoitus_vahvistetusta_1995_515,
  Statutes.pankin_ilmoitus_pankin,
  Statutes.k_tasavallan_presidentin,
  Statutes.tasavallan_presidentin_avoin_1995,
  Statutes.k_tasavallan_presidentin_1995,
  Statutes.valtiopaivajarjestyksen_n_kumoamises,
  Statutes.pankin_ilmoitus_voimassa_1994,
  Statutes.tasavallan_presidentin_avoin_1994,
  Statutes.tasavallan_presidentin_avoin_1994_268,
  Statutes.tasavallan_presidentin_avoin_1994_124,
  Statutes.tasavallan_presidentin_avoin_1994_628,
  Statutes.asiain_ratkaisemisesta_valtioneuvost,
  Statutes.eduskunnan_paatos_eduskunnan_1993,
  Statutes.pankin_ilmoitus_voimassa_1993,
  Statutes.pankin_ilmoitus_voimassa_1993_757,
  Statutes.pankin_ilmoitus_voimassa_1993_428,
  Statutes.pankin_ilmoitus_voimassa_1993_162,
  Statutes.pankin_ilmoitus_voimassa_1993_1012,
  Statutes.tasavallan_presidentin_avoin_1993,
  Statutes.tasavallan_presidentin_avoin_1993_412,
  Statutes.valtioneuvoston_kanslian_eraan_1992,
  Statutes.pankin_ilmoitus_voimassa_1992,
  Statutes.pankin_ilmoitus_voimassa_1992_248,
  Statutes.tasavallan_presidentin_avoin_1992,
  Statutes.tasavallan_presidentin_avoin_1992_682,
  Statutes.pankin_paatos_valuuttalain_1991,
  Statutes.tasavallan_presidentin_avoin_1991,
  Statutes.tasavallan_presidentin_avoin_1991_822,
  Statutes.tasavallan_presidentin_avoin_1991_780,
  Statutes.k_tasavallan_presidentin_1991,
  Statutes.valtioneuvoston_kanslian_eraan_1990,
  Statutes.tasavallan_presidentin_avoin_1990,
  Statutes.tasavallan_presidentin_avoin_1990_752,
  Statutes.tasavallan_presidentin_avoin_1990_184,
  Statutes.pankin_ilmoitus_voimassa_1989,
  Statutes.tasavallan_presidentin_avoin_1989,
  Statutes.tasavallan_presidentin_avoin_1989_390,
  Statutes.tasavallan_presidentin_avoin_1989_860,
  Statutes.tasavallan_presidentin_avoin_1989_122,
  Statutes.tasavallan_presidentin_avoin_1989_776,
  Statutes.tasavallan_presidentin_avoin_1989_84,
  Statutes.tasavallan_presidentin_kanslian_1988_753,
  Statutes.tasavallan_presidentin_kanslian_1988_33,
  Statutes.pankin_ilmoitus_voimassa_1988,
  Statutes.pankin_ilmoitus_voimassa_1988_404,
  Statutes.paaministerin_kirje_valtioneuvostoll,
  Statutes.virastojen_laitosten_menosaantojen,
  Statutes.eduskunnan_paatos_eduskunnan_1987,
  Statutes.eduskunnan_paatos_eduskunnan_1987_318,
  Statutes.virastojen_laitosten_menosaantojen_1987,
  Statutes.valtionrautateiden_viroista_toimista,
  Statutes.valtionrautateiden_hallinnosta_muutt,
  Statutes.julistus_neljasta_kiitos_1987,
  Statutes.tasavallan_presidentin_avoin_1987
]

private def valtioneuvostoJaEduskuntaRullaStatutesPart3 : List StatuteId := [
  Statutes.tasavallan_tulo_menoarvio_1987,
  Statutes.tasavallan_presidentin_avoin_1987_444,
  Statutes.tasavallan_tulo_menoarvio_1987_46,
  Statutes.virastojen_laitosten_menosaantojen_1986,
  Statutes.pohjoismaiden_valtuuskunnasta_lain,
  Statutes.i_pankin_ilmoitus,
  Statutes.i_pankin_ilmoitus_1986,
  Statutes.valiintulosta_aavalla_merella_1986_734,
  Statutes.talousyhteison_kanssa_talousyhteison,
  Statutes.talousyhteison_kanssa_talousyhteison_1986,
  Statutes.j_julistus_neljasta,
  Statutes.k_tasavallan_presidentin_1986,
  Statutes.k_tasavallan_presidentin_1986_57,
  Statutes.virastojen_laitosten_menosaantojen_1985,
  Statutes.saksan_demokraattisen_tasavallan_1985_13,
  Statutes.bulgarian_kanssa_kaupan_1985,
  Statutes.i_pankin_ilmoitus_1985,
  Statutes.i_pankin_ilmoitus_1985_23,
  Statutes.paatos_lasten_kotihoidon,
  Statutes.luopumiskorvauksesta_lain_kumoamises,
  Statutes.j_neljasta_kiitos,
  Statutes.virastojen_laitosten_menosaantojen_1984,
  Statutes.paatos_paineastioita_koskevien,
  Statutes.tsekkoslovakian_kanssa_kaupan_1984,
  Statutes.merilain_muuttamisesta_lain_1984,
  Statutes.puolan_kanssa_kaupan_1984,
  Statutes.valtionhallinnon_vahingonkorvauslaut,
  Statutes.kiinan_kansantasavallan_kanssa_1984,
  Statutes.j_julistus_neljasta_1984,
  Statutes.pohjoismaiden_valtuuskunnasta_lain_1984,
  Statutes.k_tasavallan_presidentin_1984,
  Statutes.k_tasavallan_presidentin_1984_168,
  Statutes.virastojen_laitosten_menosaantojen_1984_310,
  Statutes.virastojen_laitosten_menosaantojen_1983,
  Statutes.paatos_lasten_nuorison,
  Statutes.i_pankin_ilmoitus_1983,
  Statutes.kehitysvammaisten_erityishuollosta_l_1983,
  Statutes.valtioneuvoston_kanslian_kaikkien,
  Statutes.yksityisoikeudellista_vaatimusta_kos_1983,
  Statutes.j_julistus_neljasta_1983,
  Statutes.k_tasavallan_presidentin_1983,
  Statutes.k_tasavallan_presidentin_1983_422,
  Statutes.k_tasavallan_presidentin_1983_5,
  Statutes.virastojen_laitosten_menosaantojen_1982,
  Statutes.tshekkoslovakian_kanssa_kaupan_1982_751,
  Statutes.puolan_kanssa_kaupan_1982_977,
  Statutes.i_pankin_ilmoitus_1982,
  Statutes.tukilisalain_kumoamisesta,
  Statutes.voin_hinnanalennuskorvauksesta_hinna_1982,
  Statutes.lisenssitoimen_valvonnasta_kumoamise,
  Statutes.maidon_sianlihan_markkinoimismaksust
]

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (251 statutes). -/
def valtioneuvostoJaEduskuntaRullaStatutes : List StatuteId :=
  valtioneuvostoJaEduskuntaRullaStatutesPart1 ++ valtioneuvostoJaEduskuntaRullaStatutesPart2 ++ valtioneuvostoJaEduskuntaRullaStatutesPart3

private theorem valtioneuvostoJaEduskuntaRullaStatutes_length : valtioneuvostoJaEduskuntaRullaStatutes.length = 251 := by
  simp only [valtioneuvostoJaEduskuntaRullaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex lifecycles for flagship VNK / Parliament acts in this roll:
    - Social & Health Report Repeal Act (20/2014): issued 17.1.2014, eff. 1.2.2014
    - Development Cooperation Report Repeal Act (19/2014): issued 17.1.2014, eff. 1.2.2014
    - Parliament Act § 61 Repeal (657/1994): issued 15.7.1994, eff. 1.8.1994 -/
inductive VNKRullaInstrument where
  | socialHealthReportRepeal2014
  | devCoopReportRepeal2014
  | parliamentActSec61Repeal1994
  deriving DecidableEq, Repr

def vnkRullaStatute : VNKRullaInstrument → StatuteId
  | .socialHealthReportRepeal2014 => Statutes.sosiaali_terveyskertomuksesta_lain
  | .devCoopReportRepeal2014 => Statutes.kehitysyhteistyota_koskevan_kertomuk
  | .parliamentActSec61Repeal1994 => Statutes.valtiopaivajarjestyksen_n_kumoamises

def vnkRullaLifecycle : VNKRullaInstrument → StatuteLifecycle
  | .socialHealthReportRepeal2014 => {
      enactedOn := { year := 2014, month := 1, day := 17 }
      inForce := { validFrom := { year := 2014, month := 2, day := 1 }, validTo := none }
    }
  | .devCoopReportRepeal2014 => {
      enactedOn := { year := 2014, month := 1, day := 17 }
      inForce := { validFrom := { year := 2014, month := 2, day := 1 }, validTo := none }
    }
  | .parliamentActSec61Repeal1994 => {
      enactedOn := { year := 1994, month := 7, day := 15 }
      inForce := { validFrom := { year := 1994, month := 8, day := 1 }, validTo := none }
    }

def isVNKRullaInForceOn (inst : VNKRullaInstrument) (d : Date) : Bool :=
  (vnkRullaLifecycle inst).inForce.contains d

theorem vnk_rulla_rules_and_registry :
    valtioneuvostoJaEduskuntaRullaStatutes.length = 251 ∧
    (vnkRullaStatute .socialHealthReportRepeal2014).rank = .actOfParliament ∧
    isVNKRullaInForceOn .socialHealthReportRepeal2014 { year := 2014, month := 2, day := 1 } = true ∧
    isVNKRullaInForceOn .socialHealthReportRepeal2014 { year := 2014, month := 1, day := 31 } = false := by
  exact ⟨valtioneuvostoJaEduskuntaRullaStatutes_length, rfl, by decide, by decide⟩

end FinnishLaw.Roll.ValtioneuvostoJaEduskuntaRulla
