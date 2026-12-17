import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Prime Minister's Office & Parliament Consolidated Corpus Expansion (17 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 17 live consolidated statutes):
- Laki eräiden Bermudan kanssa tuloverotuksesta tehtyjen sopimusten lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (914/2009): `/akn/fi/act/statute-consolidated/2009/914/fin@`
- Laki eräiden tehtävien siirtämisestä työ- ja elinkeinoministeriöön (971/2007): `/akn/fi/act/statute-consolidated/2007/971/fin@`
- Kansaneläkelaitoksen valtuutettujen johtosääntö (638/2002): `/akn/fi/act/statute-consolidated/2002/638/fin@20250060`
- Eduskunnan oikeusasiamiehen johtosääntö (209/2002): `/akn/fi/act/statute-consolidated/2002/209/fin@`
- Tasavallan presidentin asetus aavikoitumisen estämiseksi vakavasta kuivuudesta ja/tai aavikoitumisesta kärsivissä maissa, erityisesti Afrikassa, tehdyn Yhdistyneiden Kansakuntien yleissopimuksen alueellista täytäntöönpanoa Keski- ja Itä-Eurooppaa varten tehdyn V liitteen voimaansaattamisesta (758/2001): `/akn/fi/act/statute-consolidated/2001/758/fin@`
- Eduskunnan päätös Suomen Pankille myönnettävästä valtiontakuusta Kansainväliselle valuuttarahastolle annettavan lainan vakuudeksi (139/2017): `/akn/fi/act/statute-consolidated/2017/139/fin@`
- Eduskunnan päätös Suomen Pankille myönnettävästä valtiontakuusta Kansainväliselle valuuttarahastolle annettavan lainan vakuudeksi (734/2012): `/akn/fi/act/statute-consolidated/2012/734/fin@`
- Eduskunnan päätös Kansainvälisen valuuttarahaston neljättätoista yleistä jäsenosuustarkistusta ja johtokuntauudistusta koskevan päätöslauselman nro 66-2 hyväksymisestä sekä valtiontakuusta Suomen Pankille (1273/2011): `/akn/fi/act/statute-consolidated/2011/1273/fin@`
-/

namespace FinnishLaw.Corpus.ValtioneuvostoJaEduskuntaKokoelma

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (17 statutes). -/
def valtioneuvostoJaEduskuntaKokoelmaStatutes : List StatuteId := [
  Statutes.bermudan_kanssa_tuloverotuksesta,
  Statutes.tehtavien_siirtamisesta_tyo,
  Statutes.kansanelakelaitoksen_valtuutettujen,
  Statutes.eduskunnan_oikeusasiamiehen_johtosaa,
  Statutes.aavikoitumisen_estamiseksi_vakavasta,
  Statutes.eduskunnan_paatos_pankille_2017,
  Statutes.eduskunnan_paatos_pankille_2012,
  Statutes.eduskunnan_paatos_kansainvalisen,
  Statutes.eduskunnan_paatos_suostumukseksi,
  Statutes.eduskunnan_paatos_kaupthing,
  Statutes.eduskunnan_paatos_suomalaisille,
  Statutes.cidron_international_oy,
  Statutes.eduskunnan_paatos_suostumuksen,
  Statutes.haminan_kaupungin_vehkalahden,
  Statutes.pattijoen_kunnan_raahen,
  Statutes.kesaajasta_vuosina,
  Statutes.tasavallan_presidentin_kanslian_1995
]

/-- Verbatim Finlex entry-into-force dates for flagship PMO & Parliament governance rules:
    - Parliamentary Ombudsman Rules of Procedure (209/2002): 1.4.2002
    - Kela Trustees Rules of Procedure (638/2002): 1.8.2002
    - Act Transferring Functions to TEM (971/2007): 1.1.2008
    - UN Convention to Combat Desertification Decree (758/2001): 6.9.2001 -/
inductive VNKKokoelmaInstrument where
  | ombudsmanRulesOfProc2002
  | kelaTrusteesRules2002
  | temFormationTransferAct2007
  | unccdDesertification2001
  deriving DecidableEq, Repr

def vnkKokoelmaStatute : VNKKokoelmaInstrument → StatuteId
  | .ombudsmanRulesOfProc2002 => Statutes.eduskunnan_oikeusasiamiehen_johtosaa
  | .kelaTrusteesRules2002 => Statutes.kansanelakelaitoksen_valtuutettujen
  | .temFormationTransferAct2007 => Statutes.tehtavien_siirtamisesta_tyo
  | .unccdDesertification2001 => Statutes.aavikoitumisen_estamiseksi_vakavasta

def vnkKokoelmaEntryDate : VNKKokoelmaInstrument → Date
  | .ombudsmanRulesOfProc2002 => { year := 2002, month := 4, day := 1 }
  | .kelaTrusteesRules2002 => { year := 2002, month := 8, day := 1 }
  | .temFormationTransferAct2007 => { year := 2008, month := 1, day := 1 }
  | .unccdDesertification2001 => { year := 2001, month := 9, day := 6 }

def isVNKKokoelmaInForceOn (inst : VNKKokoelmaInstrument) (d : Date) : Bool :=
  decide (vnkKokoelmaEntryDate inst ≤ d)

theorem vnk_kokoelma_rules_and_registry :
    valtioneuvostoJaEduskuntaKokoelmaStatutes.length = 17 ∧
    (vnkKokoelmaStatute .temFormationTransferAct2007).rank = .actOfParliament ∧
    isVNKKokoelmaInForceOn .ombudsmanRulesOfProc2002 { year := 2002, month := 4, day := 1 } = true ∧
    isVNKKokoelmaInForceOn .kelaTrusteesRules2002 { year := 2002, month := 7, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Corpus.ValtioneuvostoJaEduskuntaKokoelma
