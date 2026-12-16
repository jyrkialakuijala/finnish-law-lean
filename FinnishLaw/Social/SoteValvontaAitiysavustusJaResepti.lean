import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Health & Social Care Oversight, E-Prescriptions, Maternity Grant, Cross-Border Residence & Foster Care (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2022–2026)
1. Laki sosiaali- ja terveydenhuollon järjestämisestä (612/2021): `2021/612/fin@20251424`
2. Laki sosiaali- ja terveydenhuollon valvonnasta (741/2023): `2023/741/fin@20260525`
3. Laki sähköisestä lääkemääräyksestä (61/2007): `2007/61/fin@20251428` (5 § mandatory electronic prescribing; national medication list check eff. 1.10.2027)
4. Laki lääkinnällisistä laitteista (719/2021): `2021/719/fin@20251161`
5. Laki rajat ylittävästä terveydenhuollosta (1201/2013): `2013/1201/fin@20251109`
6. Veripalvelulaki (197/2005): `2005/197/fin@20220543`
7. Äitiysavustuslaki (477/1993): `1993/477/fin@20260634` (2 §: pregnancy duration ≥ **154 days** AND prenatal health check before end of 4th pregnancy month; choice of maternity box or cash grant)
8. Laki asumisperusteisesta sosiaaliturvasta rajat ylittävissä tilanteissa (16/2019): `2019/16/fin@20260066` (6 §: temporary stay abroad ≤ **6 months** retains Finnish residence-based social security)
9. Laki sosiaalisesta luototuksesta (1133/2002): `2002/1133/fin@20220956` (2 § wellbeing services county obligation; 7 a § repayment-free month)
10. Perhehoitolaki (263/2015): `2015/263/fin@20251393` (7–8 § max **4** cared-for persons in a family home, **6** with 2 qualified carers, **7** in a professional family home; 13 § **2 days** statutory rest per month with ≥14 care days; 16 § base minimum care fee 775 €/mo)
-/

namespace FinnishLaw.Social.SoteValvontaAitiysavustusJaResepti

open FinnishLaw.Core

/-- Äitiysavustuslaki (477/1993) 2 §: Eligibility for Finnish maternity grant (äitiyspakkaus /
    maternity box or cash grant) requires pregnancy ≥ 154 days and prenatal checkup before
    the end of the 4th month (or Kela special exemption). -/
def maternityGrantEligible (pregnancyDays : Nat) (prenatalCheckBeforeEndOf4thMonth : Bool) : Bool :=
  decide (pregnancyDays ≥ 154) && prenatalCheckBeforeEndOf4thMonth

/-- Laki asumisperusteisesta sosiaaliturvasta rajat ylittävissä tilanteissa (16/2019) 6 §:
    Permanent Finnish resident temporarily staying abroad retains Finnish residence-based
    social security coverage if the continuous stay abroad is at most 6 months. -/
def retainsFinnishSocialSecurityAbroad (permanentHomeInFinland : Bool) (temporaryAbroadMonths : Nat) : Bool :=
  permanentHomeInFinland && decide (temporaryAbroadMonths ≤ 6)

/-- Perhehoitolaki (263/2015) 7–8 §: Maximum number of cared-for persons simultaneously
    in a family care home (including carer's own pre-school children and special-care members). -/
inductive FamilyCareHomeType
  | standardSingleCarer       -- 7 § 1 mom: max 4
  | standardTwoQualified      -- 7 § 2 mom: max 6
  | professionalFamilyHome    -- 8 §: max 7
  deriving DecidableEq, Repr, BEq

def familyCareMaxClients (homeType : FamilyCareHomeType) : Nat :=
  match homeType with
  | .standardSingleCarer => 4
  | .standardTwoQualified => 6
  | .professionalFamilyHome => 7

/-- Perhehoitolaki 13 §: Family carer earns 2 days of statutory rest for each calendar
    month during which they acted as carer under a commission agreement for at least 14 days. -/
def familyCarerMonthlyRestDays (careDaysInMonth : Nat) : Nat :=
  if careDaysInMonth ≥ 14 then 2 else 0

theorem maternity_residence_and_foster_care_rules (d : Nat) :
    maternityGrantEligible 154 true = true ∧
    maternityGrantEligible 153 true = false ∧
    retainsFinnishSocialSecurityAbroad true 6 = true ∧
    retainsFinnishSocialSecurityAbroad true 7 = false ∧
    familyCareMaxClients .standardSingleCarer < familyCareMaxClients .standardTwoQualified ∧
    familyCareMaxClients .standardTwoQualified < familyCareMaxClients .professionalFamilyHome ∧
    familyCarerMonthlyRestDays d ≤ 2 := by
  refine ⟨rfl, rfl, rfl, rfl, by decide, by decide, ?_⟩
  unfold familyCarerMonthlyRestDays
  split <;> omega

end FinnishLaw.Social.SoteValvontaAitiysavustusJaResepti
