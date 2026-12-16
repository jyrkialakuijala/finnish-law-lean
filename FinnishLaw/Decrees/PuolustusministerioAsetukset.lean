import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of Defence Decree Expansion (23 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 23 live consolidated decrees):
- Puolustusministeriön asetus turvamiehen koulutuksesta, turvaamistehtävän johtajan erityisistä kelpoisuusvaatimuksista, turvamiehen virkamerkistä ja voimakeinojen käytön valvonnasta (287/2017): `/akn/fi/act/statute-consolidated/2017/287/fin@`
- Puolustusministeriön asetus rauhanturvaamistoiminnan käytännön toimeenpanosta (1154/2000): `/akn/fi/act/statute-consolidated/2000/1154/fin@`
- Valtioneuvoston asetus vaarallisten aineiden kuljetuksesta Puolustusvoimissa ja Rajavartiolaitoksessa (898/2025): `/akn/fi/act/statute-consolidated/2025/898/fin@`
- Valtioneuvoston asetus julkisista puolustus- ja turvallisuushankinnoista (1536/2011): `/akn/fi/act/statute-consolidated/2011/1536/fin@`
- Puolustusministeriön asetus vapaaehtoisesta maanpuolustuksesta (1212/2007): `/akn/fi/act/statute-consolidated/2007/1212/fin@20200102`
- Puolustusministeriön asetus vaarallisten aineiden kuljetuksesta Puolustusvoimissa ja Rajavartiolaitoksessa (913/2025): `/akn/fi/act/statute-consolidated/2025/913/fin@`
- Puolustusministeriön asetus Pääesikunnan rikostorjuntatehtäviä hoitavien virkamiesten voimakeinojen käytöstä (960/2025): `/akn/fi/act/statute-consolidated/2025/960/fin@`
- Valtioneuvoston asetus maanpuolustustiedotuksen suunnittelukunnasta (539/2012): `/akn/fi/act/statute-consolidated/2012/539/fin@`
-/

namespace FinnishLaw.Decrees.PuolustusministerioAsetukset

open FinnishLaw.Core

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (23 decrees). -/
def puolustusministerioAsetuksetStatutes : List StatuteId := [
  Statutes.turvamiehen_koulutuksesta_turvaamist,
  Statutes.rauhanturvaamistoiminnan_kaytannon_t,
  Statutes.vaarallisten_aineiden_kuljetuksesta_2025,
  Statutes.julkisista_puolustus_turvallisuushan,
  Statutes.vapaaehtoisesta_maanpuolustuksesta,
  Statutes.vaarallisten_aineiden_kuljetuksesta_2025_913,
  Statutes.paaesikunnan_rikostorjuntatehtavia_h,
  Statutes.maanpuolustustiedotuksen_suunnittelu,
  Statutes.maanpuolustuskorkeakoulusta_annetuss,
  Statutes.toimivallan_jaosta_sotilaskaskyasioi,
  Statutes.maanpuolustuksen_tieteellisesta_neuv,
  Statutes.vapaaehtoisen_maanpuolustuksen_neuvo,
  Statutes.puolustusvoimien_virkamiesten_eroami,
  Statutes.puolustusvoimien_avaruustoiminnan_va,
  Statutes.sitoumusajoista_sitoumuskorvauksista,
  Statutes.turvallisuusselvitysten_hakemisesta,
  Statutes.tammenlehvan_perinneliiton_ansiorist,
  Statutes.naisten_vapaaehtoisesta_asepalveluks,
  Statutes.maanpuolustuksen_kannalta_erityissuo,
  Statutes.koulutuskustannuksien_korvaamisesta,
  Statutes.turvallisuuskomiteasta,
  Statutes.asevelvollisen_vapaaehtoista_asepalv,
  Statutes.maanpuolustusopetuksen_neuvottelukun
]

/-- Puolustusministeriön asetus Maanpuolustuskorkeakoulusta annetussa laissa tarkoitetusta
    päivärahasta (1125/2008) 2 §: National Defence University cadet daily allowance is 46 % of
    the state full domestic per diem during Year 1, and 55 % thereafter. -/
def defenceUniversityCadetAllowanceCents (afterFirstYear : Bool) (stateFullPerDiem : NatCents) : NatCents :=
  if afterFirstYear then stateFullPerDiem * 55 / 100 else stateFullPerDiem * 46 / 100

/-- Valtioneuvoston asetus maanpuolustustiedotuksen suunnittelukunnasta (539/2012) 3 §:
    The Advisory Board for Defence Information (MTS) has a Chair and 12–20 other members. -/
def mtsAdvisoryBoardMembersValid (otherMembers : Nat) : Bool :=
  decide (12 ≤ otherMembers ∧ otherMembers ≤ 20)

/-- Puolustusministeriön asetus turvamiehen koulutuksesta ja virkamerkistä (287/2017) 9 §:
    Security guard official badge follows ISO/IEC 7810 ID-1 dimensions (85.6 × 54.0 mm,
    expressed in tenths of mm: 856 × 540). -/
def defenceSecurityBadgeID1Compliant (widthTenthsMm heightTenthsMm : Nat) : Bool :=
  decide (widthTenthsMm = 856 ∧ heightTenthsMm = 540)

theorem plm_asetukset_rules_and_registry (perDiem : NatCents) :
    puolustusministerioAsetuksetStatutes.length = 23 ∧
    defenceUniversityCadetAllowanceCents false perDiem ≤
      defenceUniversityCadetAllowanceCents true perDiem ∧
    defenceUniversityCadetAllowanceCents false (euros 50) = euros 23 ∧
    mtsAdvisoryBoardMembersValid 12 = true ∧
    mtsAdvisoryBoardMembersValid 20 = true ∧
    mtsAdvisoryBoardMembersValid 11 = false ∧
    defenceSecurityBadgeID1Compliant 856 540 = true := by
  refine ⟨rfl, ?_, rfl, rfl, rfl, rfl, rfl⟩
  simp only [defenceUniversityCadetAllowanceCents, ite_true, ite_false, Bool.false_eq_true]
  dsimp only [NatCents]
  omega

end FinnishLaw.Decrees.PuolustusministerioAsetukset
