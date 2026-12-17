import FinnishLaw.Core.ProvenanceExpandedBC
import FinnishLaw.Core.ProvenanceExpandedBD
import FinnishLaw.Core.ProvenanceExpandedBE
import FinnishLaw.Core.ProvenanceExpandedBF
import FinnishLaw.Core.ProvenanceExpandedBG
import FinnishLaw.Core.ProvenanceExpandedBH
import FinnishLaw.Core.ProvenanceExpandedBI
import FinnishLaw.Core.ProvenanceExpandedBJ
import FinnishLaw.Core.Time

/-!
# Ministry of the Environment Ledger Expansion (29 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 29 live consolidated statutes):
- Päätös luonnon- ja tekokumin säännöstelystä annetun valtioneuvoston päätöksen soveltamisesta. (289/1943): `/akn/fi/act/statute-consolidated/1943/289/fin@19460483`
- Päätös valtion rakennushallinnon rakennuspiireistä. (64/1943): `/akn/fi/act/statute-consolidated/1943/64/fin@`
- Päätös kunnille perheenasuntolainojen rakentamista varten myönnettävien tukilainojen korkokannasta. (26/1943): `/akn/fi/act/statute-consolidated/1943/26/fin@`
- Päätös asemakaavoja ja rakennussuunnitelmia piirrettäessä käytettävistä merkinnöistä (553/1943): `/akn/fi/act/statute-consolidated/1943/553/fin@`
- Päätös julkisen asunnonvälityksen toimeenpanemisesta ja lomanviettoasuntojen määräämisestä asunnonvälityksen alaisiksi Nurmijärven kunnassa (974/1943): `/akn/fi/act/statute-consolidated/1943/974/fin@`
- Päätös julkisen asunnonvälityksen toimeenpanemisesta ja lomanviettoasuntojen määräämisestä asunnonvälityksen alaisiksi Ylöjärven kunnassa (807/1943): `/akn/fi/act/statute-consolidated/1943/807/fin@`
- Päätös kulkulaitosten ja yleisten töiden ministeriön rakennus- ja työvoima-asiain osaston väliaikaisesta tililaitoksesta (1102/1943): `/akn/fi/act/statute-consolidated/1943/1102/fin@`
- Päätös lomanviettoasuntojen määräämisestä asunnonvälityksen alaisiksi eräillä paikkakunnilla (721/1943): `/akn/fi/act/statute-consolidated/1943/721/fin@`
-/

namespace FinnishLaw.Ledger.YmparistoministerioLuettelo

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (29 statutes). -/
def ymparistoministerioLuetteloStatutes : List StatuteId := [
  Statutes.paatos_luonnon_tekokumin,
  Statutes.paatos_rakennushallinnon_rakennuspii_1943,
  Statutes.paatos_kunnille_perheenasuntolainoje,
  Statutes.paatos_asemakaavoja_rakennussuunnite,
  Statutes.paatos_julkisen_asunnonvalityksen_1943,
  Statutes.paatos_julkisen_asunnonvalityksen_1943_807,
  Statutes.paatos_kulkulaitosten_yleisten,
  Statutes.paatos_lomanviettoasuntojen_maaraami_1943,
  Statutes.paatos_lomanviettoasuntojen_maaraami_1943_808,
  Statutes.paatos_lomanviettoasuntojen_maaraami_1943_939,
  Statutes.paatos_tulojen_enimmaismaarista_1943,
  Statutes.paatos_talviasunnoiksi_kelpaavien,
  Statutes.paatos_valiaikaisesta_poikkeuksesta_1942,
  Statutes.paatos_kulkulaitosten_yleisten_1942,
  Statutes.paatos_lainojen_myontamisesta_1941,
  Statutes.paatos_joka_sisaltaa_1941_87,
  Statutes.paatos_joka_sisaltaa_1940,
  Statutes.paatos_perheenasuntolainojen_takuide,
  Statutes.paatos_omakoti_perheasunto,
  Statutes.paatos_rakennustarkastajan_toimista,
  Statutes.paatos_rakennuspiirustuksista,
  Statutes.paatos_pienasuntojen_rakentamisen,
  Statutes.paatos_avustus_kuoletuslainojen,
  Statutes.paatos_virkatalojen_niista,
  Statutes.paatos_jolla_kielletaan_1920_280,
  Statutes.paatos_metalliromun_kumijatteiden,
  Statutes.paatos_metalliromun_erinaisten,
  Statutes.paatos_vapaakirjeoikeudesta_koskivoi,
  Statutes.paatos_joka_koskee_1910_37_003
]

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` anchors for flagship YM planning decisions:
    - Town-Plan & Building-Plan Drafting Symbols Decision (553/1943): Finlex anchor 1.1.1943
    - State Building Administration Districts Decision (64/1943): Finlex anchor 1.1.1943
    - Municipal Family-Housing Loans Interest Decision (26/1943): Finlex anchor 1.1.1943 -/
inductive YMLuetteloInstrument where
  | townPlanSymbols1943
  | buildingAdminDistricts1943
  | familyHousingLoans1943
  deriving DecidableEq, Repr

def ymLuetteloStatute : YMLuetteloInstrument → StatuteId
  | .townPlanSymbols1943 => Statutes.paatos_asemakaavoja_rakennussuunnite
  | .buildingAdminDistricts1943 => Statutes.paatos_rakennushallinnon_rakennuspii_1943
  | .familyHousingLoans1943 => Statutes.paatos_kunnille_perheenasuntolainoje

def ymLuetteloEntryDate : YMLuetteloInstrument → Date
  | .townPlanSymbols1943 => { year := 1943, month := 1, day := 1 }
  | .buildingAdminDistricts1943 => { year := 1943, month := 1, day := 1 }
  | .familyHousingLoans1943 => { year := 1943, month := 1, day := 1 }

def isYMLuetteloInForceOn (inst : YMLuetteloInstrument) (d : Date) : Bool :=
  decide (ymLuetteloEntryDate inst ≤ d)

theorem ym_luettelo_rules_and_registry :
    ymparistoministerioLuetteloStatutes.length = 29 ∧
    (ymLuetteloStatute .townPlanSymbols1943).sdkNumber = "553" ∧
    isYMLuetteloInForceOn .townPlanSymbols1943 { year := 1943, month := 1, day := 1 } = true ∧
    isYMLuetteloInForceOn .townPlanSymbols1943 { year := 1942, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Ledger.YmparistoministerioLuettelo
