import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of the Interior Historical Code Expansion (11 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 11 live consolidated statutes):
- Asetus vartioimisliikelautakunnasta (744/1983): `/akn/fi/act/statute-consolidated/1983/744/fin@19951081`
- Asetus väliaikaisesta poikkeuksesta raha-automaattiasetukseen (1007/1983): `/akn/fi/act/statute-consolidated/1983/1007/fin@`
- Asetus meripelastuspalvelusta (661/1982): `/akn/fi/act/statute-consolidated/1982/661/fin@19901335`
- Asetus eräiden kansainvälisesti suojattujen tunnusten käytöstä annetun lain voimaanpanosta (645/1980): `/akn/fi/act/statute-consolidated/1980/645/fin@`
- poliisin maksuasetus (928/1978): `/akn/fi/act/statute-consolidated/1978/928/fin@19920182`
- Asetus automaattisten palonilmaisulaitteiden tarkastusmaksujen perusteista (810/1978): `/akn/fi/act/statute-consolidated/1978/810/fin@19920633`
- Laki kuntien yhdistymisavustuksista (560/1978): `/akn/fi/act/statute-consolidated/1978/560/fin@19901267`
- Asetus rajavartiolaitoksen suoritteista perittävistä maksuista (141/1978): `/akn/fi/act/statute-consolidated/1978/141/fin@19891068`
-/

namespace FinnishLaw.Code.SisaministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (11 statutes). -/
def sisaministerioKoodeksiStatutes : List StatuteId := [
  Statutes.vartioimisliikelautakunnasta,
  Statutes.valiaikaisesta_poikkeuksesta_raha_1983,
  Statutes.meripelastuspalvelusta,
  Statutes.kansainvalisesti_suojattujen_tunnust,
  Statutes.poliisin_maksuasetus,
  Statutes.automaattisten_palonilmaisulaitteide,
  Statutes.kuntien_yhdistymisavustuksista,
  Statutes.rajavartiolaitoksen_suoritteista_per,
  Statutes.kuntien_yleisista_rahoitusavustuksis,
  Statutes.kuntien_yleisista_rahoitusavustuksis_1977,
  Statutes.palo_pelastustoimesta
]

/-- Verbatim Finlex entry-into-force dates for flagship SM rescue & policing instruments:
    - Maritime Rescue Service Decree (661/1982): 15.9.1982
    - Fire and Rescue Service Decree (1089/1975): 1.1.1976
    - Municipal Merger Grants Act (560/1978): 1.1.1991 -/
inductive SMKoodeksiInstrument where
  | maritimeRescueService1982
  | fireAndRescue1975
  | municipalMergerGrants1978
  deriving DecidableEq, Repr

def smKoodeksiStatute : SMKoodeksiInstrument → StatuteId
  | .maritimeRescueService1982 => Statutes.meripelastuspalvelusta
  | .fireAndRescue1975 => Statutes.palo_pelastustoimesta
  | .municipalMergerGrants1978 => Statutes.kuntien_yhdistymisavustuksista

def smKoodeksiEntryDate : SMKoodeksiInstrument → Date
  | .maritimeRescueService1982 => { year := 1982, month := 9, day := 15 }
  | .fireAndRescue1975 => { year := 1976, month := 1, day := 1 }
  | .municipalMergerGrants1978 => { year := 1991, month := 1, day := 1 }

def isSMKoodeksiInForceOn (inst : SMKoodeksiInstrument) (d : Date) : Bool :=
  decide (smKoodeksiEntryDate inst ≤ d)

theorem sm_koodeksi_rules_and_registry :
    sisaministerioKoodeksiStatutes.length = 11 ∧
    (smKoodeksiStatute .municipalMergerGrants1978).rank = .actOfParliament ∧
    isSMKoodeksiInForceOn .fireAndRescue1975 { year := 1976, month := 1, day := 1 } = true ∧
    isSMKoodeksiInForceOn .maritimeRescueService1982 { year := 1982, month := 9, day := 14 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.SisaministerioKoodeksi
