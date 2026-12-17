import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of Social Affairs & Health Historical Code Expansion (18 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 18 live consolidated statutes):
- Raittiustyöasetus (233/1983): `/akn/fi/act/statute-consolidated/1983/233/fin@20091804`
- Asetus valtion sosiaalihuollon ja terveydenhuollon toimintayksiköiden palveluista perittävistä korvauksista (1057/1983): `/akn/fi/act/statute-consolidated/1983/1057/fin@19921137`
- Asetus lääkärintoimen harjoittamisesta (868/1982): `/akn/fi/act/statute-consolidated/1982/868/fin@19931448`
- Asetus hammaslääkärintoimen harjoittamisesta (869/1982): `/akn/fi/act/statute-consolidated/1982/869/fin@19931449`
- Huumausaineasetus (282/1981): `/akn/fi/act/statute-consolidated/1981/282/fin@19930135`
- Asetus työterveyshuollon neuvottelukunnasta (784/1978): `/akn/fi/act/statute-consolidated/1978/784/fin@20080742`
- Asetus rintamapalvelustunnuksesta (554/1978): `/akn/fi/act/statute-consolidated/1978/554/fin@19930173`
- Asetus terveyskeskuksen lääkärin ja hammaslääkärin kunnalta tai kuntainliitolta saamien toimenpidepalkkioiden huomioon ottamisesta eläkkeen perusteena olevana palkkana (1086/1978): `/akn/fi/act/statute-consolidated/1978/1086/fin@19910388`
-/

namespace FinnishLaw.Code.SosiaaliJaTerveysministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (18 statutes). -/
def sosiaaliJaTerveysministerioKoodeksiStatutes : List StatuteId := [
  Statutes.raittiustyoasetus,
  Statutes.sosiaalihuollon_terveydenhuollon_toi,
  Statutes.laakarintoimen_harjoittamisesta,
  Statutes.hammaslaakarintoimen_harjoittamisest,
  Statutes.huumausaineasetus,
  Statutes.tyoterveyshuollon_neuvottelukunnasta,
  Statutes.rintamapalvelustunnuksesta,
  Statutes.terveyskeskuksen_laakarin_hammaslaak,
  Statutes.alkoholijuomien_anniskelusta_kansain,
  Statutes.sosiaalihallituksesta,
  Statutes.aitiysavustusasetus,
  Statutes.lapsen_elatuksen_turvaamisesta,
  Statutes.kotiuttamisrahan_suorittamisesta,
  Statutes.pienyrittajan_vuosilomarahasta,
  Statutes.kehitysvammaisten_erityishuollosta_l,
  Statutes.joka_sisaltaa_tyoelakekassan,
  Statutes.ehkaisimien_laaduntarkkailusta,
  Statutes.laakelaboratoriosta
]

/-- Verbatim Finlex entry-into-force dates for flagship STM health decrees:
    - Medical Practice Decree (868/1982): 1.1.1983
    - Dental Practice Decree (869/1982): 1.1.1983
    - Temperance Work Decree (233/1983): 1.1.1984
    - Occupational Health Advisory Board Decree (784/1978): 15.12.2008 -/
inductive STMKoodeksiInstrument where
  | medicalPractice1982
  | dentalPractice1982
  | temperanceWork1983
  | oshAdvisoryBoard1978
  deriving DecidableEq, Repr

def stmKoodeksiStatute : STMKoodeksiInstrument → StatuteId
  | .medicalPractice1982 => Statutes.laakarintoimen_harjoittamisesta
  | .dentalPractice1982 => Statutes.hammaslaakarintoimen_harjoittamisest
  | .temperanceWork1983 => Statutes.raittiustyoasetus
  | .oshAdvisoryBoard1978 => Statutes.tyoterveyshuollon_neuvottelukunnasta

def stmKoodeksiEntryDate : STMKoodeksiInstrument → Date
  | .medicalPractice1982 => { year := 1983, month := 1, day := 1 }
  | .dentalPractice1982 => { year := 1983, month := 1, day := 1 }
  | .temperanceWork1983 => { year := 1984, month := 1, day := 1 }
  | .oshAdvisoryBoard1978 => { year := 2008, month := 12, day := 15 }

def isSTMKoodeksiInForceOn (inst : STMKoodeksiInstrument) (d : Date) : Bool :=
  decide (stmKoodeksiEntryDate inst ≤ d)

theorem stm_koodeksi_rules_and_registry :
    sosiaaliJaTerveysministerioKoodeksiStatutes.length = 18 ∧
    (stmKoodeksiStatute .medicalPractice1982).sdkNumber = "868" ∧
    isSTMKoodeksiInForceOn .medicalPractice1982 { year := 1983, month := 1, day := 1 } = true ∧
    isSTMKoodeksiInForceOn .temperanceWork1983 { year := 1983, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.SosiaaliJaTerveysministerioKoodeksi
