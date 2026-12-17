import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry of Defence Consolidated Corpus Expansion (13 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 13 live consolidated statutes):
- Tasavallan presidentin asetus SSDR-ohjelmistoradioteknologiaa koskevasta tutkimus- ja kehitystiedon vaihdosta Suomen, Ranskan, Italian, Puolan, Espanjan, Ruotsin ja Amerikan yhdysvaltojen välillä tehdyn sopimuksen voimaansaattamisesta sekä sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta ja sopimuksen soveltamisesta annetun lain voimaantulosta (215/2011): `/akn/fi/act/statute-consolidated/2011/215/fin@`
- Laki SSDR-ohjelmistoradioteknologiaa koskevasta tutkimus- ja kehitystiedon vaihdosta Suomen, Ranskan, Italian, Puolan, Espanjan, Ruotsin ja Amerikan yhdysvaltojen välillä tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta ja sopimuksen soveltamisesta (156/2011): `/akn/fi/act/statute-consolidated/2011/156/fin@`
- Laki Amerikan yhdysvaltojen kanssa tutkimus- ja kehitystiedon vaihdosta tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta ja sopimuksen soveltamisesta (852/2010): `/akn/fi/act/statute-consolidated/2010/852/fin@`
- Laki Suomen ja puolustusmateriaalialan yhteistyöorganisaation (OCCAR) välillä OCCARin ESSOR-ohjelmaan liittyvän turvallisuusluokitellun tiedon suojaamisesta tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (631/2008): `/akn/fi/act/statute-consolidated/2008/631/fin@`
- Puolustusministeriön asetus puolustusvoimista annetun lain 8 d §:n mukaisissa kansainvälisissä tehtävissä toimivien rinnastamisesta ulkomaanedustuksen virkamiehiin paikalliskorotuksia ja ulkomaanedustuksen eräitä muita korvauksia maksettaessa (64/2007): `/akn/fi/act/statute-consolidated/2007/64/fin@`
- Tasavallan presidentin asetus sotilas- ja palvelusarvoista (1355/2006): `/akn/fi/act/statute-consolidated/2006/1355/fin@`
- Puolustusministeriön asetus asevelvollisten yleisistä varusmiespalvelukseen astumispäivistä vuosina 2008-2009 (80/2006): `/akn/fi/act/statute-consolidated/2006/80/fin@`
- Puolustusministeriön asetus asevelvollisten yleisistä varusmiespalvelukseen astumispäivistä vuosina 2006-2007 (411/2003): `/akn/fi/act/statute-consolidated/2003/411/fin@`
-/

namespace FinnishLaw.Corpus.PuolustusministerioKokoelma

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (13 statutes). -/
def puolustusministerioKokoelmaStatutes : List StatuteId := [
  Statutes.ssdr_ohjelmistoradioteknologiaa_tutk,
  Statutes.ssdr_ohjelmistoradioteknologiaa_tutk_2011,
  Statutes.amerikan_yhdysvaltojen_kanssa_2010,
  Statutes.puolustusmateriaalialan_yhteistyoorg_2008,
  Statutes.puolustusvoimista_lain_d,
  Statutes.sotilas_palvelusarvoista,
  Statutes.asevelvollisten_yleisista_varusmiesp,
  Statutes.asevelvollisten_yleisista_varusmiesp_2003,
  Statutes.puolustusvoimien_terveydenhuoltovast,
  Statutes.asevelvollisten_yleisista_varusmiesp_2000,
  Statutes.maan_jakamisesta_maanpuolustusalueis,
  Statutes.vaarallisten_kemikaalien_teollisesta,
  Statutes.puolustusvoimien_rajahteista
]

/-- Verbatim Finlex entry-into-force dates for flagship PLM defence statutes:
    - Military & Service Ranks Presidential Decree (1355/2006): 1.1.2007
    - Finland–US R&D Information Exchange Act (852/2010): 13.10.2010
    - OCCAR ESSOR Software-Defined Radio Act (631/2008): 10.12.2008 -/
inductive PLMKokoelmaInstrument where
  | militaryRanksDecree2006
  | finlandUSRDExchangeAct2010
  | occarEssorAct2008
  deriving DecidableEq, Repr

def plmKokoelmaStatute : PLMKokoelmaInstrument → StatuteId
  | .militaryRanksDecree2006 => Statutes.sotilas_palvelusarvoista
  | .finlandUSRDExchangeAct2010 => Statutes.amerikan_yhdysvaltojen_kanssa_2010
  | .occarEssorAct2008 => Statutes.puolustusmateriaalialan_yhteistyoorg_2008

def plmKokoelmaEntryDate : PLMKokoelmaInstrument → Date
  | .militaryRanksDecree2006 => { year := 2007, month := 1, day := 1 }
  | .finlandUSRDExchangeAct2010 => { year := 2010, month := 10, day := 13 }
  | .occarEssorAct2008 => { year := 2008, month := 12, day := 10 }

def isPLMKokoelmaInForceOn (inst : PLMKokoelmaInstrument) (d : Date) : Bool :=
  decide (plmKokoelmaEntryDate inst ≤ d)

theorem plm_kokoelma_rules_and_registry :
    puolustusministerioKokoelmaStatutes.length = 13 ∧
    (plmKokoelmaStatute .finlandUSRDExchangeAct2010).rank = .actOfParliament ∧
    isPLMKokoelmaInForceOn .militaryRanksDecree2006 { year := 2007, month := 1, day := 1 } = true ∧
    isPLMKokoelmaInForceOn .occarEssorAct2008 { year := 2008, month := 12, day := 9 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Corpus.PuolustusministerioKokoelma
