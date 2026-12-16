import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of Defence Regulations Expansion (17 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 17 live consolidated statutes):
- Puolustusministeriön asetus varusmiespalveluksessa olevan asevelvollisen ja vapaaehtoista asepalvelusta suorittavan naisen maksuttomien lomamatkojen lukumääristä ja matkakorvauksista (1060/2005): `/akn/fi/act/statute-consolidated/2005/1060/fin@`
- Valtioneuvoston asetus upseerien suomen ja ruotsin kielen taitoa koskevista kelpoisuusvaatimuksista (9/2004): `/akn/fi/act/statute-consolidated/2004/9/fin@`
- Valtioneuvoston asetus Pariisin pöytäkirjan täydentämisestä Suomen tasavallan hallituksen sekä Naton operaatiojohtoportaan johtoesikunnan ja Naton transformaatiojohtoportaan johtoesikunnan välillä tehdystä sopimuksesta (670/2026): `/akn/fi/act/statute-consolidated/2026/670/fin@`
- Valtioneuvoston asetus Pääesikunnan rikostorjuntatehtävää hoitavien virkamiesten voimankäyttö- ja suojavälineistä (959/2025): `/akn/fi/act/statute-consolidated/2025/959/fin@`
- Valtioneuvoston asetus sotilaskurinpitorangaistusten täytäntöönpanosta sekä sotilaskurinpitorangaistuksiin liittyvistä hyvityksistä (958/2025): `/akn/fi/act/statute-consolidated/2025/958/fin@`
- Valtioneuvoston asetus puolustukseen liittyvien, patentoitavaksi haettujen keksintöjen salassapidon vastavuoroiseksi turvaamiseksi tehdystä sopimuksesta ja sen täytäntöönpanomenettelyistä (176/2024): `/akn/fi/act/statute-consolidated/2024/176/fin@`
- Puolustusministeriön asetus puolustusvoimien palotarkastustoiminnasta valtakunnan turvallisuuden vuoksi salassa pidettävissä kohteissa (363/2008): `/akn/fi/act/statute-consolidated/2008/363/fin@`
- Puolustusministeriön asetus asevelvollisten varusmiespalveluksen aloittamispäivistä vuosina 2030–2032 (1045/2026): `/akn/fi/act/statute-consolidated/2026/1045/fin@`
-/

namespace FinnishLaw.Regulations.PuolustusministerioSaadokset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (17 statutes). -/
def puolustusministerioSaadoksetStatutes : List StatuteId := [
  Statutes.varusmiespalveluksessa_olevan_asevel,
  Statutes.upseerien_ruotsin_kielen,
  Statutes.pariisin_poytakirjan_taydentamisesta_2026,
  Statutes.paaesikunnan_rikostorjuntatehtavaa_h,
  Statutes.sotilaskurinpitorangaistusten_sotila,
  Statutes.puolustukseen_liittyvien_patentoitav,
  Statutes.puolustusvoimien_palotarkastustoimin,
  Statutes.asevelvollisten_varusmiespalveluksen,
  Statutes.asevelvollisten_varusmiespalveluksen_2023,
  Statutes.yhteistyosta_puolustusmateriaalialal,
  Statutes.kiinteistonhankintojen_luvanvaraisuu,
  Statutes.puolustusvoimien_turvamiehen_voimank,
  Statutes.asevelvollisten_varusmiespalveluksen_2015,
  Statutes.puolustusvoimien_aluetoimistoista,
  Statutes.suoja_alueista,
  Statutes.alueella_olevista_suoja,
  Statutes.kiinteistonhankintojen_ehdottomista
]

/-- Valtioneuvoston asetus sotilaskurinpitorangaistusten täytäntöönpanosta sekä
    sotilaskurinpitorangaistuksiin liittyvistä hyvityksistä (958/2025) 3 §:
    Statutory compensation under Military Discipline Act (89/2025) 65 §:
    warning 30 €, extra duty 30 €/instance, confinement to barracks (poistumiskielto) 50 €/day. -/
inductive MilitaryDisciplinarySanction where
  | warning
  | extraDuty (instances : Nat)
  | confinementDays (days : Nat)
  deriving DecidableEq, Repr

def militaryDisciplinaryCompensation2025Cents : MilitaryDisciplinarySanction → NatCents
  | .warning => euros 30
  | .extraDuty n => n * euros 30
  | .confinementDays d => d * euros 50

theorem plm_saadokset_rules_and_registry (d : Nat) :
    puolustusministerioSaadoksetStatutes.length = 17 ∧
    militaryDisciplinaryCompensation2025Cents (.confinementDays d) = d * euros 50 ∧
    militaryDisciplinaryCompensation2025Cents .warning = euros 30 ∧
    militaryDisciplinaryCompensation2025Cents (.extraDuty 2) = euros 60 ∧
    militaryDisciplinaryCompensation2025Cents (.confinementDays 5) = euros 250 := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Regulations.PuolustusministerioSaadokset
