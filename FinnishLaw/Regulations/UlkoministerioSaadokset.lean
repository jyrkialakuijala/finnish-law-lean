import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry for Foreign Affairs Regulations & Treaties Expansion (30 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 30 live consolidated statutes):
- Asetus puolueettomuusmääräyksistä (194/1963): `/akn/fi/act/statute-consolidated/1963/194/fin@`
- Asetus valtion virastojen ja laitosten osallistumisesta kehitysyhteistyöhön (383/1989): `/akn/fi/act/statute-consolidated/1989/383/fin@19970506`
- Valtioneuvoston asetus diplomaattisten edustustojen, konsuliedustustojen tai kansainvälisissä hallitustenvälisissä järjestöissä toimivien edustustojen työntekijöiden perheenjäsenten ansiotyöstä Uruguayn itäisen tasavallan kanssa tehdystä sopimuksesta (566/2026): `/akn/fi/act/statute-consolidated/2026/566/fin@`
- Valtioneuvoston asetus Kaakkois-Aasian ystävyys- ja yhteistyösopimuksesta (1083/2025): `/akn/fi/act/statute-consolidated/2025/1083/fin@`
- Valtioneuvoston asetus diplomaattisten tai konsuliedustustojen tai kansainvälisissä hallitustenvälisissä järjestöissä toimivien edustustojen työntekijöiden perheenjäsenten ansiotyöstä Ukrainan kanssa tehdystä sopimuksesta (68/2025): `/akn/fi/act/statute-consolidated/2025/68/fin@`
- Valtioneuvoston asetus Pohjois-Atlantin sopimuksen mukaisesti perustettujen kansainvälisten sotilasesikuntien asemasta tehdystä pöytäkirjasta (197/2024): `/akn/fi/act/statute-consolidated/2024/197/fin@`
- Valtioneuvoston asetus Pohjois-Atlantin sopimuksen sopimuspuolten välillä niiden joukkojen asemasta tehdystä sopimuksesta (196/2024): `/akn/fi/act/statute-consolidated/2024/196/fin@`
- Valtioneuvoston asetus puolustusyhteistyöstä Suomen tasavallan hallituksen ja Amerikan yhdysvaltojen hallituksen välillä tehdystä sopimuksesta (514/2024): `/akn/fi/act/statute-consolidated/2024/514/fin@`
-/

namespace FinnishLaw.Regulations.UlkoministerioSaadokset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (30 statutes). -/
def ulkoministerioSaadoksetStatutes : List StatuteId := [
  Statutes.puolueettomuusmaarayksista,
  Statutes.virastojen_laitosten_osallistumisest,
  Statutes.diplomaattisten_edustustojen_konsuli,
  Statutes.kaakkois_aasian_ystavyys,
  Statutes.diplomaattisten_konsuliedustustojen,
  Statutes.pohjois_atlantin_sopimuksen,
  Statutes.pohjois_atlantin_sopimuksen_2024,
  Statutes.puolustusyhteistyosta_tasavallan_hal,
  Statutes.pohjois_atlantin_liiton_2023,
  Statutes.tietoturvallisuudesta_pohjois_atlant,
  Statutes.rajoittavista_toimenpiteista_ukraina,
  Statutes.kokonaisvaltaisesta_kumppanuudesta_y,
  Statutes.asekauppasopimuksen_valiaikaisesta,
  Statutes.ulkoasiainministerion_puhtaan_kehity,
  Statutes.talousvyohykkeesta,
  Statutes.yhdistyneiden_kansakuntien_turvallis,
  Statutes.investointituki_kehittyville_maille,
  Statutes.opitaan_yhdessa_ohjelman,
  Statutes.investointituki_kehittyville_maille_2026,
  Statutes.norjan_valisen_valtakunnanrajan,
  Statutes.aasian_kehityspankin_perustamissopim,
  Statutes.etiopian_kanssa_digital,
  Statutes.investointituki_ukrainalle_rahoitusi,
  Statutes.investointituki_kehitysmaille_rahoit,
  Statutes.tuesta_palestiinalaishallinnon_opetu,
  Statutes.kroatian_tasavallan_osallistumisesta,
  Statutes.vientivalvontaneuvottelukunnasta,
  Statutes.perushyodykkeiden_yhteisrahaston_per,
  Statutes.pakotteisiin_liittyvien_poikkeuslupi,
  Statutes.tilapaisen_matkustusasiakirjan_yhten
]

/-- Asetus puolueettomuusmääräyksistä (194/1963) 8–9 §:
    A belligerent warship may stay in a Finnish port or territorial waters for at most 24 hours
    (unless forced by sea damage, grounding, or storm), and may carry out only repairs essential
    for seaworthiness—never work increasing combat capability. -/
def belligerentWarshipStayLawful (hoursInWaters : Nat) (distressOrStorm : Bool) : Bool :=
  distressOrStorm || decide (hoursInWaters ≤ 24)

def belligerentWarshipRepairLawful (essentialForSeaworthiness increasesCombatCapability : Bool) : Bool :=
  essentialForSeaworthiness && !increasesCombatCapability

/-- Representative recent international security & cooperation decrees in this module (2024–2025). -/
inductive ForeignTreatyDecreeKind where
  | natoSOFA2024
  | natoParisProtocol2024
  | finlandUSDCA2024
  | aseanTAC2025
  deriving DecidableEq, Repr

def foreignTreatyDecreeFor : ForeignTreatyDecreeKind → StatuteId
  | .natoSOFA2024 => Statutes.pohjois_atlantin_sopimuksen_2024
  | .natoParisProtocol2024 => Statutes.pohjois_atlantin_sopimuksen
  | .finlandUSDCA2024 => Statutes.puolustusyhteistyosta_tasavallan_hal
  | .aseanTAC2025 => Statutes.kaakkois_aasian_ystavyys

theorem um_saadokset_rules_and_registry :
    ulkoministerioSaadoksetStatutes.length = 30 ∧
    belligerentWarshipStayLawful 24 false = true ∧
    belligerentWarshipStayLawful 25 false = false ∧
    belligerentWarshipStayLawful 48 true = true ∧
    belligerentWarshipRepairLawful true false = true ∧
    belligerentWarshipRepairLawful true true = false ∧
    (foreignTreatyDecreeFor .finlandUSDCA2024).sdkNumber = "514" := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Regulations.UlkoministerioSaadokset
