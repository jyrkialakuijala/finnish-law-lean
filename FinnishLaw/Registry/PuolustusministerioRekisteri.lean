import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of Defence Historical Registry Expansion (26 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 26 live consolidated statutes):
- Asetus eräiden puolustusvoimien toimien lakkauttamisesta ja perustamisesta (961/1974): `/akn/fi/act/statute-consolidated/1974/961/fin@`
- Asetus eräiden puolustuslaitoksen virkojen ja toimien perustamisesta (477/1973): `/akn/fi/act/statute-consolidated/1973/477/fin@`
- Sotilaskurinpitoasetus (435/1972): `/akn/fi/act/statute-consolidated/1972/435/fin@`
- Asetus eräiden vakinaisesta palveluksesta kieltäytyvien asevelvollisten rankaisemisesta annetun lain soveltamisesta (44/1972): `/akn/fi/act/statute-consolidated/1972/44/fin@`
- Asetus asevelvollisten palveluskelpoisuuden tarkastuksista (662/1971): `/akn/fi/act/statute-consolidated/1971/662/fin@19910258`
- Laki valtion Porvoon maalaiskunnassa omistamaan sotilasvirkataloon kuuluvan määräalan luovuttamisesta (258/1971): `/akn/fi/act/statute-consolidated/1971/258/fin@`
- Laki puolustuslaitoksen virkamiesten työajasta (218/1970): `/akn/fi/act/statute-consolidated/1970/218/fin@20190873`
- Asetus puolustuslaitoksen virkamiesten työajasta (301/1970): `/akn/fi/act/statute-consolidated/1970/301/fin@`
-/

namespace FinnishLaw.Registry.PuolustusministerioRekisteri

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (26 statutes). -/
def puolustusministerioRekisteriStatutes : List StatuteId := [
  Statutes.puolustusvoimien_toimien_lakkauttami,
  Statutes.puolustuslaitoksen_virkojen_toimien,
  Statutes.sotilaskurinpitoasetus,
  Statutes.vakinaisesta_palveluksesta_kieltayty_1972,
  Statutes.asevelvollisten_palveluskelpoisuuden,
  Statutes.porvoon_maalaiskunnassa_omistamaan,
  Statutes.puolustuslaitoksen_virkamiesten_tyoa,
  Statutes.puolustuslaitoksen_virkamiesten_tyoa_1970,
  Statutes.puolustuslaitoksen_toimien_lakkautta,
  Statutes.rintamasotilastunnuksesta,
  Statutes.norjan_ruotsin_tanskan_1968,
  Statutes.norjan_valisen_vapautumisesta,
  Statutes.luopumisesta_oikeudestaan_valtakunna,
  Statutes.poliisitoiminnasta_puolustuslaitokse,
  Statutes.puolustusministerion_puolustuslaitok,
  Statutes.vuonna_vakinaisessa_palveluksessa,
  Statutes.sotilaspapin_eroamisvelvollisuudesta,
  Statutes.sotilastorppien_jarjestelysta,
  Statutes.sotilastorppien_jarjestelysta_1965,
  Statutes.puolustuslaitoksen_sotilaslaakarin_t,
  Statutes.vuonna_vakinaisessa_palveluksessa_1965,
  Statutes.puolustusministerion_puolustuslaitok_1963,
  Statutes.puolustuslaitoksen_tunnuskuvasta,
  Statutes.maaliskunnissa_olevia_sotilastorppia,
  Statutes.argentiinan_kanssa_tehdyn_1963,
  Statutes.sotilasvammalain_mukaisen_elinkoron
]

/-- Verbatim Finlex entry-into-force dates for flagship PLM defence statutes:
    - Defence Forces Officials Working Time Act (218/1970): 1.6.1970
    - Front-Line Soldier Emblem Decree (772/1969): 17.2.1993
    - Conscript Service-Fitness Examinations Decree (662/1971): 1.3.1991 -/
inductive PLMRekisteriInstrument where
  | defenceWorkingTimeAct1970
  | frontLineEmblem1969
  | conscriptFitness1971
  deriving DecidableEq, Repr

def plmRekisteriStatute : PLMRekisteriInstrument → StatuteId
  | .defenceWorkingTimeAct1970 => Statutes.puolustuslaitoksen_virkamiesten_tyoa
  | .frontLineEmblem1969 => Statutes.rintamasotilastunnuksesta
  | .conscriptFitness1971 => Statutes.asevelvollisten_palveluskelpoisuuden

def plmRekisteriEntryDate : PLMRekisteriInstrument → Date
  | .defenceWorkingTimeAct1970 => { year := 1970, month := 6, day := 1 }
  | .frontLineEmblem1969 => { year := 1993, month := 2, day := 17 }
  | .conscriptFitness1971 => { year := 1991, month := 3, day := 1 }

def isPLMRekisteriInForceOn (inst : PLMRekisteriInstrument) (d : Date) : Bool :=
  decide (plmRekisteriEntryDate inst ≤ d)

theorem plm_rekisteri_rules_and_registry :
    puolustusministerioRekisteriStatutes.length = 26 ∧
    (plmRekisteriStatute .defenceWorkingTimeAct1970).rank = .actOfParliament ∧
    isPLMRekisteriInForceOn .defenceWorkingTimeAct1970 { year := 1970, month := 6, day := 1 } = true ∧
    isPLMRekisteriInForceOn .defenceWorkingTimeAct1970 { year := 1970, month := 5, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Registry.PuolustusministerioRekisteri
