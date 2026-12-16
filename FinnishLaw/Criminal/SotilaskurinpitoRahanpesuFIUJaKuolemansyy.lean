import FinnishLaw.Core.Provenance

/-!
# Military Discipline, FIU Transaction Freeze, Cause of Death Investigation & Counter-Terrorism (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2020–2026)
1. Laki varojen jäädyttämisestä terrorismin torjumiseksi (325/2013): `2013/325/fin@20260403`
2. Laki räjähteiden lähtöaineiden markkinoille saattamisesta ja käytöstä (73/2021): `2021/73/fin@20250697`
3. Laki Rikosseuraamuslaitoksesta (221/2022, RISE): `2022/221/fin@20251445`
4. Laki Poliisiammattikorkeakoulusta (1164/2013, Polamk): `2013/1164/fin@20250966`
5. Laki kuolemansyyn selvittämisestä (459/1973): `1973/459/fin@20251076` (7 § mandatory police investigation when death is not known to stem from illness under medical care, or involves crime/accident/suicide/poisoning/unexpectedness)
6. Laki sotilaskurinpidosta ja rikostorjunnasta puolustusvoimissa (255/2014): `2014/255/fin@20260978` (12 § company commander *poistumiskielto* confinement max **10 days**; battalion/brigade commander wider powers excluding arrest)
7. Laki rajavartiolaitoksen hallinnosta (577/2005): `2005/577/fin@20260949`
8. Laki eurooppalaisesta tutkintamääräyksestä (430/2017, EIO): `2017/430/fin@20240529`
9. Laki rahanpesun selvittelykeskuksesta (445/2017, FIU): `2017/445/fin@20260582` (6 § FIU senior police officer may order suspension of a suspicious transaction for up to **10 weekdays**)
10. Laki jäädyttämistä ja menetetyksi tuomitsemista koskevien päätösten vastavuoroisesta tunnustamisesta (895/2020): `2020/895/fin@20221319`
-/

namespace FinnishLaw.Criminal.SotilaskurinpitoRahanpesuFIUJaKuolemansyy

open FinnishLaw.Core

/-- Laki rahanpesun selvittelykeskuksesta (445/2017) 6 §: A senior police officer in the
    Financial Intelligence Unit (NBI/KRP) may order an obliged entity to suspend a suspicious
    financial transaction for at most 10 business days (arkipäivää). -/
def fiuTransactionFreezeLawful (freezeBusinessDays : Nat) (isNecessaryForAmlOrCtf : Bool) : Bool :=
  isNecessaryForAmlOrCtf && decide (1 ≤ freezeBusinessDays ∧ freezeBusinessDays ≤ 10)

/-- Sotilaskurinpitolaki (255/2014) 12 §: A company commander (perusyksikön päällikkö)
    may impose confinement to barracks (poistumiskielto) for 1 to 10 days. -/
def companyCommanderConfinementWithinPower (days : Nat) : Bool :=
  decide (1 ≤ days ∧ days ≤ 10)

/-- Laki kuolemansyyn selvittämisestä (459/1973) 7 §: Police must conduct a medico-legal
    investigation of the cause of death if the death was unexpected, not known to stem from
    illness under medical care, or potentially caused by crime/accident/suicide/poisoning. -/
def mandatoryPoliceDeathInvestigation (knownIllnessUnderCare suspectedUnnaturalOrUnexpected : Bool) : Bool :=
  !knownIllnessUnderCare || suspectedUnnaturalOrUnexpected

theorem fiu_freeze_military_discipline_and_death_inquest (d : Nat) :
    (fiuTransactionFreezeLawful d true = true → d ≤ 10) ∧
    companyCommanderConfinementWithinPower 10 = true ∧
    companyCommanderConfinementWithinPower 11 = false ∧
    mandatoryPoliceDeathInvestigation true true = true ∧
    mandatoryPoliceDeathInvestigation true false = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  intro h
  unfold fiuTransactionFreezeLawful at h
  simp only [Bool.true_and, decide_eq_true_eq] at h
  exact h.2

end FinnishLaw.Criminal.SotilaskurinpitoRahanpesuFIUJaKuolemansyy
