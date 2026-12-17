import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Prime Minister's Office & Parliament Consolidated Index Expansion (4 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 4 live consolidated statutes):
- Valtioneuvoston asetus Pietarissa sijaitsevien tilojen myynnistä Suomen tasavallan hallitukselle Venäjän kanssa tehdystä sopimuksesta (393/2018): `/akn/fi/act/statute-consolidated/2018/393/fin@`
- Laki Itsenäisyyden juhlavuoden lastensäätiön valtuuskunnan asettamisesta ja säätiön pääomittamisesta (1004/2017): `/akn/fi/act/statute-consolidated/2017/1004/fin@`
- Tasavallan presidentin asetus Tanskan, Suomen, Islannin, Norjan ja Ruotsin välillä tehdyn yleisen turvallisuussopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (93/2013): `/akn/fi/act/statute-consolidated/2013/93/fin@`
- Valtioneuvoston asetus pohjoiseurooppalaisen toiminnallisen ilmatilan lohkon perustamisesta Viron tasavallan, Suomen tasavallan, Latvian tasavallan ja Norjan kuningaskunnan välillä tehdyn sopimuksen voimaansaattamisesta ja sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (827/2012): `/akn/fi/act/statute-consolidated/2012/827/fin@`
-/

namespace FinnishLaw.Archive.ValtioneuvostoJaEduskuntaArkisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (4 statutes). -/
def valtioneuvostoJaEduskuntaArkistoStatutes : List StatuteId := [
  Statutes.pietarissa_sijaitsevien_tilojen,
  Statutes.itsenaisyyden_juhlavuoden_lastensaat,
  Statutes.tanskan_islannin_norjan_2013,
  Statutes.pohjoiseurooppalaisen_toiminnallisen_2012
]

/-- Authoritative Finlex entry-into-force dates for all 4 PMO/Government instruments in this module:
    - Itla Children's Foundation Capitalisation Act (1004/2017): 1.1.2018
    - Nordic General Security Agreement Decree (93/2013): 9.1.2013
    - North European Functional Airspace Block (NEFAB) Decree (827/2012): 23.12.2012
    - St. Petersburg Premises Sale Agreement Decree (393/2018): 30.5.2018 -/
inductive VNKArchiveInstrument where
  | itlaChildrensFoundation2017
  | nordicGeneralSecurity2013
  | nefabAirspaceBlock2012
  | stPetersburgPremises2018
  deriving DecidableEq, Repr

def vnkArchiveStatute : VNKArchiveInstrument → StatuteId
  | .itlaChildrensFoundation2017 => Statutes.itsenaisyyden_juhlavuoden_lastensaat
  | .nordicGeneralSecurity2013 => Statutes.tanskan_islannin_norjan_2013
  | .nefabAirspaceBlock2012 => Statutes.pohjoiseurooppalaisen_toiminnallisen_2012
  | .stPetersburgPremises2018 => Statutes.pietarissa_sijaitsevien_tilojen

def vnkArchiveEntryDate : VNKArchiveInstrument → Date
  | .itlaChildrensFoundation2017 => { year := 2018, month := 1, day := 1 }
  | .nordicGeneralSecurity2013 => { year := 2013, month := 1, day := 9 }
  | .nefabAirspaceBlock2012 => { year := 2012, month := 12, day := 23 }
  | .stPetersburgPremises2018 => { year := 2018, month := 5, day := 30 }

def isVNKArchiveInForceOn (inst : VNKArchiveInstrument) (d : Date) : Bool :=
  decide (vnkArchiveEntryDate inst ≤ d)

theorem vnk_arkisto_rules_and_registry :
    valtioneuvostoJaEduskuntaArkistoStatutes.length = 4 ∧
    (vnkArchiveStatute .itlaChildrensFoundation2017).rank = .actOfParliament ∧
    isVNKArchiveInForceOn .itlaChildrensFoundation2017 { year := 2018, month := 1, day := 1 } = true ∧
    isVNKArchiveInForceOn .nefabAirspaceBlock2012 { year := 2012, month := 12, day := 22 } = false ∧
    isVNKArchiveInForceOn .stPetersburgPremises2018 { year := 2018, month := 5, day := 30 } = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Archive.ValtioneuvostoJaEduskuntaArkisto
