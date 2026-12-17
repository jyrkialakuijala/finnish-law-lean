import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of Justice Historical Code Expansion (9 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 9 live consolidated statutes):
- Laki rikoslain täydentämisestä sotilasrikoksia koskevilla säännöksillä (321/1983): `/akn/fi/act/statute-consolidated/1983/321/fin@`
- Asetus puolustusvoimille kuuluneen tavaran löytämisestä ja pelastamisesta (84/1983): `/akn/fi/act/statute-consolidated/1983/84/fin@19881080`
- Asetus Yhdistyneiden Kansakuntien kanssa Yhdistyneiden Kansakuntien yhteydessä toimivan Helsingin kriminaalipoliittisen instituutin perustamisesta tehdyn sopimuksen voimaansaattamisesta ja sopimuksen eräiden määräysten hyväksymisestä sekä sopimuksen soveltamisesta annetun lain voimaantulosta (583/1982): `/akn/fi/act/statute-consolidated/1982/583/fin@`
- Laki keskinäistä oikeusapua rikosasioissa koskevan eurooppalaisen yleissopimuksen eräiden määräysten hyväksymisestä sekä Suomen ja ulkomaan viranomaisen keskinäisestä oikeusavusta rikosasioissa eräissä tapauksissa (284/1981): `/akn/fi/act/statute-consolidated/1981/284/fin@20241037`
- Laki merioikeusjuttujen, meriselitysten ja eräiden muiden merilain mukaisten asioiden sekä alusrekisteriasioiden hoitamisesta Ahvenanmaan maakunnassa (894/1980): `/akn/fi/act/statute-consolidated/1980/894/fin@19930514`
- Asetus raastuvanoikeudesta (179/1978): `/akn/fi/act/statute-consolidated/1978/179/fin@19911621`
- Asetus yksityisoikeudellista vaatimusta koskevien pohjoismaisten tuomioiden tunnustamisesta ja täytäntöönpanosta annetun lain voimaanpanosta Norjan, Ruotsin ja Tanskan osalta (937/1977): `/akn/fi/act/statute-consolidated/1977/937/fin@`
- Asetus kriminaalityön valtionavusta (134/1975): `/akn/fi/act/statute-consolidated/1975/134/fin@19951221`
-/

namespace FinnishLaw.Code.OikeusministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (9 statutes). -/
def oikeusministerioKoodeksiStatutes : List StatuteId := [
  Statutes.rikoslain_taydentamisesta_sotilasrik,
  Statutes.puolustusvoimille_kuuluneen_tavaran,
  Statutes.yhdistyneiden_kansakuntien_kanssa_1982,
  Statutes.keskinaista_oikeusapua_rikosasioissa_1981,
  Statutes.merioikeusjuttujen_meriselitysten_mu,
  Statutes.raastuvanoikeudesta,
  Statutes.yksityisoikeudellista_vaatimusta_kos_1977,
  Statutes.kriminaalityon_valtionavusta,
  Statutes.velvollisuudesta_saapua_toisen_1975
]

/-- Verbatim Finlex entry-into-force dates for flagship Ministry of Justice instruments:
    - Penal Code Military Offences Addition Act (321/1983): 1.1.1984
    - UN HEUNI Criminal Policy Institute Decree (583/1982): 8.8.1982
    - CoE Mutual Assistance in Criminal Matters Act (284/1981): 29.4.1981 -/
inductive JusticeKoodeksiInstrument where
  | militaryOffencesPenalAct1983
  | unHeuniInstitute1982
  | coeMutualAssistanceAct1981
  deriving DecidableEq, Repr

def justiceKoodeksiStatute : JusticeKoodeksiInstrument → StatuteId
  | .militaryOffencesPenalAct1983 => Statutes.rikoslain_taydentamisesta_sotilasrik
  | .unHeuniInstitute1982 => Statutes.yhdistyneiden_kansakuntien_kanssa_1982
  | .coeMutualAssistanceAct1981 => Statutes.keskinaista_oikeusapua_rikosasioissa_1981

def justiceKoodeksiEntryDate : JusticeKoodeksiInstrument → Date
  | .militaryOffencesPenalAct1983 => { year := 1984, month := 1, day := 1 }
  | .unHeuniInstitute1982 => { year := 1982, month := 8, day := 8 }
  | .coeMutualAssistanceAct1981 => { year := 1981, month := 4, day := 29 }

def isJusticeKoodeksiInForceOn (inst : JusticeKoodeksiInstrument) (d : Date) : Bool :=
  decide (justiceKoodeksiEntryDate inst ≤ d)

theorem oikeusministerio_koodeksi_rules_and_registry :
    oikeusministerioKoodeksiStatutes.length = 9 ∧
    (justiceKoodeksiStatute .militaryOffencesPenalAct1983).rank = .actOfParliament ∧
    isJusticeKoodeksiInForceOn .militaryOffencesPenalAct1983 { year := 1984, month := 1, day := 1 } = true ∧
    isJusticeKoodeksiInForceOn .militaryOffencesPenalAct1983 { year := 1983, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.OikeusministerioKoodeksi
