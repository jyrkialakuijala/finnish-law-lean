import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# DAC7 Platform Reporting, CESOP Cross-Border Payments, Åland Tax Border & Tax Disputes (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2011–2026)
1. Verontilityslaki (532/1998): `1998/532/fin@20260992`
2. Laki Tullin hallinnosta (960/2012): `2012/960/fin@20251505`
3. Laki hallinnollisesta yhteistyöstä verotuksen alalla (185/2013, DAC): `2013/185/fin@20261013`
4. Laki digitaalisen alustatalouden toimijoiden tiedonantovelvollisuudesta (1267/2022, DAC7): `2022/1267/fin@20251280` (16 § record retention **≥ 6 years** after reporting period)
5. Laki rajat ylittäviä maksuja koskevasta maksupalveluntarjoajien tiedonantovelvollisuudesta (659/2023, CESOP): `2023/659/fin@` (3–4 § triggered at **> 25** quarterly cross-border payments to same payee; **3-year** retention)
6. Laki eräiden yleishyödyllisten yhteisöjen veronhuojennuksista (680/1976): `1976/680/fin@20260987`
7. Laki Ahvenanmaan maakuntaa koskevista poikkeuksista arvonlisävero- ja valmisteverolainsäädäntöön (1266/1996): `1996/1266/fin@20260991`
8. Laki öljyjätemaksusta (894/1986): `1986/894/fin@20110666` (4 § **5.75 cents/kg** oil waste duty)
9. Laki öljysuojarahastosta (1406/2004): `2004/1406/fin@20200776`
10. Laki kansainvälisten veroriitojen ratkaisumenettelystä (530/2019): `2019/530/fin@20220438` (4 § competent authority acknowledgment within **2 months**; taxpayer info reply within **3 months**)
-/

namespace FinnishLaw.Tax.DAC7CESOPAhvenanmaaJaVeroriidat

open FinnishLaw.Core

/-- CESOP-laki (659/2023) 4 §: Payment service provider must report cross-border payments
    for a calendar quarter to the Tax Administration only if it executed strictly more than
    25 cross-border payments to the same payee during that quarter. -/
def cesopReportingTriggered (quarterlyCrossBorderPaymentsToPayee : Nat) : Bool :=
  decide (quarterlyCrossBorderPaymentsToPayee > 25)

/-- DAC7-laki (1267/2022) 16 § & CESOP-laki (659/2023) 3 §: Minimum record retention periods
    (6 years for DAC7 platform operators; 3 years for CESOP payment service providers). -/
def dac7MinRetentionYears : Nat := 6
def cesopMinRetentionYears : Nat := 3

/-- Laki öljyjätemaksusta (894/1986) 4 §: Oil waste duty is 5.75 cents/kg (`(kg * 575) / 100` cents). -/
def oilWasteDutyCents (kilograms : Nat) : NatCents :=
  (kilograms * 575) / 100

/-- Laki kansainvälisten veroriitojen ratkaisumenettelystä (530/2019) 4 §: Competent authority
    must acknowledge a tax-dispute complaint within 2 months of receipt. -/
def taxDisputeAcknowledgementTimely (monthsElapsed : Nat) : Bool :=
  decide (monthsElapsed ≤ 2)

theorem cesop_threshold_oil_duty_and_dac7 (n : Nat) :
    (cesopReportingTriggered n = true → n ≥ 26) ∧
    cesopReportingTriggered 25 = false ∧
    cesopReportingTriggered 26 = true ∧
    oilWasteDutyCents 100 = 575 ∧
    dac7MinRetentionYears = 6 ∧
    taxDisputeAcknowledgementTimely 2 = true := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl⟩
  intro h
  unfold cesopReportingTriggered at h
  simp only [decide_eq_true_eq] at h
  omega

end FinnishLaw.Tax.DAC7CESOPAhvenanmaaJaVeroriidat
