import FinnishLaw.Core.Provenance

/-!
# Wilderness Reserves, Rapids Protection, Metka Forestry Incentives & Farm Relief Services (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2013–2026)
1. Erämaalaki (62/1991): `1991/62/fin@20250678` (1 § & 3 §: 12 statutory wilderness reserves in Lapland, incl. Käsivarsi 221,000 ha, Muotkatunturi 157,000 ha, Paistunturi 157,000 ha)
2. Koskiensuojelulaki (35/1987): `1987/35/fin@20110615` (1–2 § statutory ban on new hydropower permits in 53 protected rapids/waterways; full fair-value state compensation)
3. Laki eräiden ympäristölle aiheutuneiden vahinkojen korjaamisesta (383/2009): `2009/383/fin@20250685`
4. Laki puutavaran mittauksesta (414/2013): `2013/414/fin@20250675`
5. Laki metsätalouden määräaikaisesta kannustejärjestelmästä (71/2023, Metka): `2023/71/fin@20250672` (4–5 § private forest owners only; excludes undertakings in difficulty & insurable losses)
6. Laki Euroopan unionin suorista viljelijätuista (1332/2022): `2022/1332/fin@20251225`
7. Maatalousyrittäjien lomituspalvelulaki (1231/1996): `1996/1231/fin@20251153` (6 § **26 days/yr** annual leave relief; 7 § up to **20 days/yr** sickness substitute aid, medical certificate required past **7 days**)
8. Laki luonnonmukaisesta tuotannosta (1330/2021, Luomulaki): `2021/1330/fin@20250679`
9. Siemenlaki (600/2019): `2019/600/fin@20250677`
10. Laki kasvinsuojeluaineista (1563/2011): `2011/1563/fin@20250674`
-/

namespace FinnishLaw.Property.EramaaKoskiensuojeluMetkaJaLomitus

open FinnishLaw.Core

/-- Koskiensuojelulaki (35/1987) 1 §: No Water Act permit may be granted to construct
    a new hydroelectric power plant in a statutorily protected rapid/waterway. -/
def newHydropowerPermitPermitted (isInProtectedRapidsList : Bool) : Bool :=
  !isInProtectedRapidsList

/-- Metka-laki (71/2023) 4–5 §: Forestry incentive grant may be awarded only to private
    landowners who are not undertakings in difficulty and not claiming insurable damage. -/
def metkaForestryGrantEligible (isPrivateLandowner isUndertakingInDifficulty isInsurableDamage : Bool) : Bool :=
  isPrivateLandowner && !isUndertakingInDifficulty && !isInsurableDamage

/-- Maatalousyrittäjien lomituspalvelulaki (1231/1996) 6–7 §:
    Eligible livestock farmer is entitled to 26 days of annual leave relief per calendar year
    and up to 20 days of sickness substitute relief (medical certificate required past 7 days). -/
def farmAnnualLeaveReliefDays : Nat := 26
def farmMaxShortTermSicknessReliefDays : Nat := 20

def sicknessReliefRequiresMedicalCertificate (cumulativeSicknessDaysInYear : Nat) : Bool :=
  decide (cumulativeSicknessDaysInYear > 7)

theorem rapids_metka_and_farm_relief_rules :
    newHydropowerPermitPermitted true = false ∧
    metkaForestryGrantEligible true false false = true ∧
    metkaForestryGrantEligible false false false = false ∧
    farmAnnualLeaveReliefDays = 26 ∧
    sicknessReliefRequiresMedicalCertificate 7 = false ∧
    sicknessReliefRequiresMedicalCertificate 8 = true := by
  decide

end FinnishLaw.Property.EramaaKoskiensuojeluMetkaJaLomitus
