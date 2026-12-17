import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry for Foreign Affairs Historical Code Expansion (12 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 12 live consolidated statutes):
- Asetus esittävien taiteilijoiden, äänitteiden valmistajien sekä radioyritysten suojaamisesta tehdyn kansainvälisen yleissopimuksen voimaansaattamisesta (795/1983): `/akn/fi/act/statute-consolidated/1983/795/fin@20160849`
- Asetus tullimenetelmien yksinkertaistamisesta ja yhdenmukaistamisesta tehdyn kansainvälisen yleissopimuksen liitteiden A.1., A.2., E.3., E.4., E.6., F.1. ja F.3. voimaansaattamisesta (721/1983): `/akn/fi/act/statute-consolidated/1983/721/fin@19911263`
- Asetus kansainvälisten sopimusten julkaisemisesta (361/1982): `/akn/fi/act/statute-consolidated/1982/361/fin@19921046`
- Asetus keskinäistä oikeusapua rikosasioissa koskevan eurooppalaisen yleissopimuksen voimaansaattamisesta ja soveltamisesta ja yleissopimuksen eräiden määräysten hyväksymisestä sekä Suomen ja ulkomaan viranomaisen keskinäisestä oikeusavusta rikosasioissa eräissä tapauksissa annetun lain voimaantulosta (287/1981): `/akn/fi/act/statute-consolidated/1981/287/fin@20140337`
- Asetus valtiosopimusoikeutta koskevan Wienin yleissopimuksen voimaansaattamisesta (454/1980): `/akn/fi/act/statute-consolidated/1980/454/fin@20010346`
- Asetus tullimenetelmien yksinkertaistamisesta ja yhdenmukaistamisesta tehdyn kansainvälisen yleissopimuksen liitteiden B.1., E.1. ja E.5. voimaansaattamisesta (598/1980): `/akn/fi/act/statute-consolidated/1980/598/fin@19911262`
- Laki valtiosopimusoikeutta koskevan Wienin yleissopimuksen eräiden määräysten hyväksymisestä (453/1980): `/akn/fi/act/statute-consolidated/1980/453/fin@`
- Asetus Pohjoismaiden kesken tehdyn yksityisoikeudellista vaatimusta koskevien tuomioiden tunnustamista ja täytäntöönpanoa tarkoittavan sopimuksen voimaansaattamisesta (882/1977): `/akn/fi/act/statute-consolidated/1977/882/fin@`
-/

namespace FinnishLaw.Code.UlkoministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (12 statutes). -/
def ulkoministerioKoodeksiStatutes : List StatuteId := [
  Statutes.esittavien_taiteilijoiden_aanitteide,
  Statutes.tullimenetelmien_yksinkertaistamises_1983,
  Statutes.kansainvalisten_sopimusten_julkaisem,
  Statutes.keskinaista_oikeusapua_rikosasioissa_1981_287,
  Statutes.valtiosopimusoikeutta_koskevan_wieni,
  Statutes.tullimenetelmien_yksinkertaistamises_1980,
  Statutes.valtiosopimusoikeutta_koskevan_wieni_1980,
  Statutes.pohjoismaiden_kesken_tehdyn_1977,
  Statutes.kansainvalisista_saannoista_yhteento_1977,
  Statutes.todisteiden_vastaanottamista_ulkomai_1976,
  Statutes.kansalaisoikeuksia_poliittisia_oikeu_1976,
  Statutes.korean_tasavallan_kanssa_1974
]

/-- Verbatim Finlex entry-into-force dates for flagship UM public-international-law decrees:
    - Vienna Convention on the Law of Treaties Decree (454/1980): consolidated eff. 25.4.2001
    - Publication of International Treaties Decree (361/1982): 1.1.1983
    - Rome Convention on Performers & Phonograms Decree (795/1983): 7.2.1994 -/
inductive UMKoodeksiInstrument where
  | viennaTreatyLaw1980
  | treatyPublication1982
  | romePerformersConvention1983
  deriving DecidableEq, Repr

def umKoodeksiStatute : UMKoodeksiInstrument → StatuteId
  | .viennaTreatyLaw1980 => Statutes.valtiosopimusoikeutta_koskevan_wieni
  | .treatyPublication1982 => Statutes.kansainvalisten_sopimusten_julkaisem
  | .romePerformersConvention1983 => Statutes.esittavien_taiteilijoiden_aanitteide

def umKoodeksiEntryDate : UMKoodeksiInstrument → Date
  | .viennaTreatyLaw1980 => { year := 2001, month := 4, day := 25 }
  | .treatyPublication1982 => { year := 1983, month := 1, day := 1 }
  | .romePerformersConvention1983 => { year := 1994, month := 2, day := 7 }

def isUMKoodeksiInForceOn (inst : UMKoodeksiInstrument) (d : Date) : Bool :=
  decide (umKoodeksiEntryDate inst ≤ d)

theorem um_koodeksi_rules_and_registry :
    ulkoministerioKoodeksiStatutes.length = 12 ∧
    (umKoodeksiStatute .viennaTreatyLaw1980).sdkNumber = "454" ∧
    isUMKoodeksiInForceOn .treatyPublication1982 { year := 1983, month := 1, day := 1 } = true ∧
    isUMKoodeksiInForceOn .treatyPublication1982 { year := 1982, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.UlkoministerioKoodeksi
