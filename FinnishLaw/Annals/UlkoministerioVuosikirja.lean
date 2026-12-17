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
# Ministry for Foreign Affairs Official Decisions & Annals Expansion (13 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 13 live consolidated statutes):
- Asetus juustonvalmistuskonsulentin asettamisesta (27-004/1912): `/akn/fi/act/statute-consolidated/1912/27-004/fin@19120027`
- S koskeva eräitä kansainväliseen yksityisoikeuteen kuuluvia asioita (46-001/1909): `/akn/fi/act/statute-consolidated/1909/46-001/fin@19090046`
- S Ohjesääntö Venäjän konsuleille, annettu 31 p. Joulukuuta 1902 (29-071/1904): `/akn/fi/act/statute-consolidated/1904/29-071/fin@19040029`
- Ulkoasiainministeriön päätös kemiallisten aseiden kehittämisen, tuotannon, varastoinnin ja käytön kieltämistä sekä niiden hävittämistä koskevaan yleissopimukseen liittyvien tehtävien hoitamisesta (1216/1997): `/akn/fi/act/statute-consolidated/1997/1216/fin@`
- Ulkoasiainministeriön päätös edustossa ratkaistavista asioista (131/1997): `/akn/fi/act/statute-consolidated/1997/131/fin@`
- Valtioneuvoston päätös ETA-sopimuksen liitteen I (eläinlääkintä- ja kasvinsuojeluasiat) ja liitteen II (tekniset määräykset, standardit, testaus ja varmentaminen) muuttamista koskevan ETA:n sekakomitean päätöksen N:o 12/94 voimaansaattamisesta (1077/1994): `/akn/fi/act/statute-consolidated/1994/1077/fin@`
- Valtioneuvoston päätös yhteistyöstä muilla kuin neljän vapauden alaan kuuluvilla erityisalueilla tehdyn ETA-sopimuksen pöytäkirjan 31 muuttamista koskevan ETA:n sekakomitean päätöksen N:o 8/94 voimaansaattamisesta (929/1994): `/akn/fi/act/statute-consolidated/1994/929/fin@`
- Valtioneuvoston päätös laaja-alaisista mukautuksista tehdyn ETA-sopimuksen pöytäkirjan 1 muuttamista koskevan ETA:n sekakomitean päätöksen N:o 2/94 voimaansaattamisesta (492/1994): `/akn/fi/act/statute-consolidated/1994/492/fin@`
-/

namespace FinnishLaw.Annals.UlkoministerioVuosikirja

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (13 statutes). -/
def ulkoministerioVuosikirjaStatutes : List StatuteId := [
  Statutes.juustonvalmistuskonsulentin_asettami,
  Statutes.s_kansainvaliseen_yksityisoikeuteen,
  Statutes.s_ohjesaanto_venajan,
  Statutes.ulkoasiainministerion_paatos_kemiall,
  Statutes.ulkoasiainministerion_paatos_edustos,
  Statutes.eta_sopimuksen_liitteen,
  Statutes.yhteistyosta_muilla_kuin_1994,
  Statutes.laaja_alaisista_mukautuksista,
  Statutes.valtiovarainministerion_paatos_efta,
  Statutes.kehitysmaiden_taloudellista_kehityst,
  Statutes.ulkoasiainministerion_paatos_kehitys,
  Statutes.etela_afrikalle_myonnettavista,
  Statutes.paatos_markan_kansainvalisesta
]

/-- Verbatim Finlex entry-into-force dates for flagship UM foreign-affairs decisions:
    - Chemical Weapons Convention Implementation Decision (1216/1997): 15.12.1997
    - Diplomatic Mission Decision Authority (131/1997): 1.3.1997
    - EEA Agreement Annex I & II Decision (1077/1994): 1.12.1994 -/
inductive UMVuosikirjaInstrument where
  | chemicalWeapons1997
  | missionDecisionAuthority1997
  | eeaAgreementAnnexes1994
  deriving DecidableEq, Repr

def umVuosikirjaStatute : UMVuosikirjaInstrument → StatuteId
  | .chemicalWeapons1997 => Statutes.ulkoasiainministerion_paatos_kemiall
  | .missionDecisionAuthority1997 => Statutes.ulkoasiainministerion_paatos_edustos
  | .eeaAgreementAnnexes1994 => Statutes.eta_sopimuksen_liitteen

def umVuosikirjaEntryDate : UMVuosikirjaInstrument → Date
  | .chemicalWeapons1997 => { year := 1997, month := 12, day := 15 }
  | .missionDecisionAuthority1997 => { year := 1997, month := 3, day := 1 }
  | .eeaAgreementAnnexes1994 => { year := 1994, month := 12, day := 1 }

def isUMVuosikirjaInForceOn (inst : UMVuosikirjaInstrument) (d : Date) : Bool :=
  decide (umVuosikirjaEntryDate inst ≤ d)

theorem um_vuosikirja_rules_and_registry :
    ulkoministerioVuosikirjaStatutes.length = 13 ∧
    (umVuosikirjaStatute .chemicalWeapons1997).rank = .ministryDecree ∧
    isUMVuosikirjaInForceOn .chemicalWeapons1997 { year := 1997, month := 12, day := 15 } = true ∧
    isUMVuosikirjaInForceOn .chemicalWeapons1997 { year := 1997, month := 12, day := 14 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Annals.UlkoministerioVuosikirja
