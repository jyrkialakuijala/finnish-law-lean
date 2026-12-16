import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Pre-Emption Rights, Foreign Real Estate Permits, EV Charging Infrastructure & Lift Safety (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2021–2026)
1. Laki vuokra-asuntolainojen ja asumisoikeustalolainojen korkotuesta (604/2001): `2001/604/fin@20260009`
2. Aravarajoituslaki (1190/1993): `1993/1190/fin@20251486`
3. Kiinteistörekisterilaki (392/1985): `1985/392/fin@20230762`
4. Laki kiinteistötoimitusmaksusta (558/1995): `1995/558/fin@20210996`
5. Laki eräiden kiinteistönhankintojen luvanvaraisuudesta (470/2019): `2019/470/fin@20250328` (1–2 § & 4 §: non-EU/EEA buyers require Ministry of Defence permit before or within 2 months of real estate purchase)
6. Laki valtion etuosto-oikeudesta eräillä alueilla (469/2019): `2019/469/fin@20221099` (1–2 §: State pre-emption right overrides municipal right within **1,000 m** of Defence Forces / Border Guard / radar / strategic port/airport zones)
7. Etuostolaki (608/1977): `1977/608/fin@20230808` (5 §: municipal pre-emption excluded if area ≤ **5,000 m²**; 9 §: must be exercised within **3 months** of purchase authentication)
8. Laki eräiden rakennustuotteiden tuotehyväksynnästä (954/2012): `2012/954/fin@20260788`
9. Laki rakennusten varustamisesta sähköajoneuvojen latauspisteillä (733/2020): `2020/733/fin@20240476` (5 §: new residential >4 spaces → 100% readiness; new non-residential 11–50 → ≥1, 51–100 → ≥2, >100 → ≥3 chargers; 7 § existing non-residential >20 spaces → ≥1 charger by 31.12.2024; 10 § micro-enterprise exemption)
10. Hissiturvallisuuslaki (1134/2016): `2016/1134/fin@20250194`
-/

namespace FinnishLaw.Property.EtuostoKorkotukiLatauspisteJaHissi

open FinnishLaw.Core

/-- Etuostolaki (608/1977) 5 § & 9 §: Municipal pre-emption right requires total land
    area strictly exceeding 5,000 m², non-exempt buyer (not close relative/state/forced auction),
    and exercise notification within 3 months of authentication. -/
def municipalPreEmptionAvailable (areaSqm : Nat) (isCloseRelativeOrState isForcedAuction : Bool)
    (monthsSinceAuthentication : Nat) : Bool :=
  decide (areaSqm > 5_000) && !isCloseRelativeOrState && !isForcedAuction &&
  decide (monthsSinceAuthentication ≤ 3)

/-- Valtion etuostolaki (469/2019) 1–2 §: State national-security pre-emption right applies
    to real property within 1,000 m of Defence Forces / Border Guard / strategic sites and
    takes precedence over municipal pre-emption. -/
def stateSecurityPreEmptionZone (distanceToStrategicSiteMeters : Nat) : Bool :=
  decide (distanceToStrategicSiteMeters ≤ 1_000)

/-- Laki eräiden kiinteistönhankintojen luvanvaraisuudesta (470/2019) 1–2 § & 4 §:
    Non-EU/EEA buyer needs Ministry of Defence permit (unless acquiring from spouse/heir)
    and must apply before purchase or within 2 months of confirmation. -/
def defenceMinistryLandPermitRequired (isEuOrEeaBuyer isSpouseOrHeirTransfer : Bool) : Bool :=
  !isEuOrEeaBuyer && !isSpouseOrHeirTransfer

/-- Latauspistelaki (733/2020) 5 § 3 mom: Minimum normal-power EV charging points required
    in a new non-residential building (alternative to 1 high-power point):
    ≤10 spaces: 0; 11–50 spaces: 1; 51–100 spaces: 2; >100 spaces: 3. -/
def newNonResidentialMinEvChargers (parkingSpaces : Nat) (isMicroEnterpriseOwnedAndUsed : Bool) : Nat :=
  if isMicroEnterpriseOwnedAndUsed then 0
  else if parkingSpaces ≤ 10 then 0
  else if parkingSpaces ≤ 50 then 1
  else if parkingSpaces ≤ 100 then 2
  else 3

theorem preemption_defence_permit_and_ev_chargers (p : Nat) :
    municipalPreEmptionAvailable 5_000 false false 1 = false ∧
    municipalPreEmptionAvailable 5_001 false false 3 = true ∧
    stateSecurityPreEmptionZone 1_000 = true ∧
    defenceMinistryLandPermitRequired false false = true ∧
    newNonResidentialMinEvChargers 120 false = 3 ∧
    newNonResidentialMinEvChargers p true = 0 := by
  refine ⟨rfl, rfl, rfl, rfl, rfl, ?_⟩
  unfold newNonResidentialMinEvChargers
  simp

end FinnishLaw.Property.EtuostoKorkotukiLatauspisteJaHissi
