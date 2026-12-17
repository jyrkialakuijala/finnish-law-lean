import FinnishLaw.Core.ProvenanceExpandedAU
import FinnishLaw.Core.ProvenanceExpandedAV
import FinnishLaw.Core.ProvenanceExpandedAW
import FinnishLaw.Core.ProvenanceExpandedAX
import FinnishLaw.Core.ProvenanceExpandedAY
import FinnishLaw.Core.ProvenanceExpandedAZ
import FinnishLaw.Core.ProvenanceExpandedBA
import FinnishLaw.Core.ProvenanceExpandedBB
import FinnishLaw.Core.Time

/-!
# Ministry of the Environment Chronicle Decisions Expansion (34 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 34 live consolidated statutes):
- Päätös asuntoaluehankinnan korkotukiluoton korosta (635/1972): `/akn/fi/act/statute-consolidated/1972/635/fin@`
- Päätös asunto-osakeyhtiön osakkeen lunastusoikeuden lakkaamisesta eräissä tapauksissa (94/1971): `/akn/fi/act/statute-consolidated/1971/94/fin@`
- Päätös valtionavustuksesta mustalaisten asunto-olojen parantamiseksi (211/1970): `/akn/fi/act/statute-consolidated/1970/211/fin@19720355`
- Päätös luonnonniityn ja luonnonlaitumen muuntamisesta pelloksi (612/1970): `/akn/fi/act/statute-consolidated/1970/612/fin@`
- Päätös valtion virkamiesasuntojen vuokrista (841/1969): `/akn/fi/act/statute-consolidated/1969/841/fin@`
- Päätös valtion virkamiesasuntojen vuokrista (606/1968): `/akn/fi/act/statute-consolidated/1968/606/fin@`
- Päätös valtion virkamiesasuntojen vuokrien tarkistamisesta (473/1967): `/akn/fi/act/statute-consolidated/1967/473/fin@`
- Päätös eräiden asuntoluottojen korosta ja takaisinmaksamisesta (502/1966): `/akn/fi/act/statute-consolidated/1966/502/fin@19750792`
-/

namespace FinnishLaw.Chronicle.YmparistoministerioAikakirja

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (34 statutes). -/
def ymparistoministerioAikakirjaStatutes : List StatuteId := [
  Statutes.paatos_asuntoaluehankinnan_korkotuki_1972,
  Statutes.paatos_asunto_osakeyhtion,
  Statutes.paatos_valtionavustuksesta_mustalais,
  Statutes.paatos_luonnonniityn_luonnonlaitumen,
  Statutes.paatos_virkamiesasuntojen_vuokrista,
  Statutes.paatos_virkamiesasuntojen_vuokrista_1968,
  Statutes.paatos_virkamiesasuntojen_vuokrien,
  Statutes.paatos_asuntoluottojen_korosta,
  Statutes.paatos_abo_akademin,
  Statutes.paatos_tulojen_enimmaismaarista,
  Statutes.paatos_asuntorakennustoiminnan_kehit,
  Statutes.paatos_rakennustoimikunnasta,
  Statutes.paatos_asuntolainojen_korkokannasta,
  Statutes.paatos_rakennustoiminnan_saannostely,
  Statutes.paatos_rakennustoiminnan_saannostely_1952,
  Statutes.paatos_rakennustoiminnan_saannostely_1951,
  Statutes.paatos_toisen_kayttoon,
  Statutes.paatos_asuntolainojen_takuiden,
  Statutes.paatos_asunto_osakeyhtiolainojen,
  Statutes.paatos_rahaolojen_saannostelemisesta,
  Statutes.paatos_asunto_osakeyhtiolainojen_1950,
  Statutes.paatos_tulojen_enimmaismaarista_1949,
  Statutes.paatos_asuntolainojen_myontamien,
  Statutes.paatos_tulojen_enimmaismaarista_1948,
  Statutes.paatos_puutavaravarastojen_luovuttam,
  Statutes.paatos_rakennustyonantajan_ilmoittam,
  Statutes.paatos_maaraaikana_luovuttamatta,
  Statutes.paatos_huoneistojen_kayton_1944,
  Statutes.paatos_lomanviettoasuntojen_maaraami_1944,
  Statutes.paatos_lomanviettoasuntojen_maaraami_1944_939,
  Statutes.paatos_lomanviettoasuntojen_maaraami_1944_576,
  Statutes.paatos_lomanviettoasuntojen_maaraami_1944_813,
  Statutes.paatos_rakennushallinnon_rakennuspii,
  Statutes.paatos_pienasuntolainojen_myontamise
]

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` anchors for flagship YM housing decisions:
    - Municipal Housing-Land Interest Subsidy Rate Decision (635/1972): Finlex anchor 1.1.1972
    - Housing Company Share Redemption Cessation Decision (94/1971): Finlex anchor 1.1.1971
    - State Housing Loans Interest & Repayment Decision (502/1966): Finlex anchor 1.1.1966 -/
inductive YMAikakirjaInstrument where
  | housingLandInterestRate1972
  | housingShareRedemption1971
  | stateHousingLoansInterest1966
  deriving DecidableEq, Repr

def ymAikakirjaStatute : YMAikakirjaInstrument → StatuteId
  | .housingLandInterestRate1972 => Statutes.paatos_asuntoaluehankinnan_korkotuki_1972
  | .housingShareRedemption1971 => Statutes.paatos_asunto_osakeyhtion
  | .stateHousingLoansInterest1966 => Statutes.paatos_asuntoluottojen_korosta

def ymAikakirjaEntryDate : YMAikakirjaInstrument → Date
  | .housingLandInterestRate1972 => { year := 1972, month := 1, day := 1 }
  | .housingShareRedemption1971 => { year := 1971, month := 1, day := 1 }
  | .stateHousingLoansInterest1966 => { year := 1966, month := 1, day := 1 }

def isYMAikakirjaInForceOn (inst : YMAikakirjaInstrument) (d : Date) : Bool :=
  decide (ymAikakirjaEntryDate inst ≤ d)

theorem ym_aikakirja_rules_and_registry :
    ymparistoministerioAikakirjaStatutes.length = 34 ∧
    (ymAikakirjaStatute .housingLandInterestRate1972).sdkNumber = "635" ∧
    isYMAikakirjaInForceOn .stateHousingLoansInterest1966 { year := 1966, month := 1, day := 1 } = true ∧
    isYMAikakirjaInForceOn .housingLandInterestRate1972 { year := 1971, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Chronicle.YmparistoministerioAikakirja
