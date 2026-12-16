import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Crime Victim Surcharge, Wrongful Detention Compensation, Intelligence Oversight & Sanctions (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2025–2026)
1. Laki rikosuhrimaksusta (669/2015): `2015/669/fin@20250430` (2–3 §: natural person ≥18 pays **60 €** if max statutory imprisonment ≤6 mo, **120 €** if >6 mo; legal entity pays **1,200 €**; 4 § never exceeds imposed fine)
2. Laki syyttömästi vangitulle tai tuomitulle valtion varoista vapauden menetyksen johdosta maksettavasta korvauksesta (422/1974): `1974/422/fin@20250557` (1 §, 5 §: 6-month claim window to State Treasury)
3. Laki henkilötietojen käsittelystä rikosasioissa ja kansallisen turvallisuuden ylläpitämisen yhteydessä (1054/2018): `2018/1054/fin@20250337`
4. Laki henkilötietojen käsittelystä poliisitoimessa (616/2019): `2019/616/fin@20261065`
5. Laki henkilötietojen käsittelystä Rajavartiolaitoksessa (639/2019): `2019/639/fin@20261066`
6. Laki henkilötietojen käsittelystä Tullissa (650/2019): `2019/650/fin@20261067`
7. Laki rikostorjunnasta Tullissa (623/2015): `2015/623/fin@20260731`
8. Laki rikostorjunnasta Rajavartiolaitoksessa (108/2018): `2018/108/fin@20260979`
9. Laki tiedustelutoiminnan valvonnasta (121/2019): `2019/121/fin@20250096` (3 § Parliamentary Intelligence Oversight Committee; 5 § & 15 § independent Intelligence Ombudsman stop-order power)
10. Pakotelaki (659/1967): `1967/659/fin@20250182` (2 b § asset freezing enforced by bailiff upon Foreign Ministry application; 4 § cross-reference to Criminal Code Ch. 46 § 3 a–d)
-/

namespace FinnishLaw.Criminal.RikosuhrimaksuKoppikorvausJaPakotteet

open FinnishLaw.Core

/-- Laki rikosuhrimaksusta (669/2015) 2–3 § (updated 2025 rates):
    - Natural person < 18 at offence time: 0 €
    - Natural person ≥ 18, max statutory imprisonment = 0 months (fine-only offence): 0 €
    - Natural person ≥ 18, max statutory imprisonment 1..6 months: **60 €** (6,000 cents)
    - Natural person ≥ 18, max statutory imprisonment > 6 months: **120 €** (12,000 cents)
    - Legal entity sentenced to corporate fine: **1,200 €** (120,000 cents) -/
def crimeVictimSurchargeCents (isLegalEntity : Bool) (offenderAgeAtOffence maxStatutoryImprisonmentMonths : Nat) : NatCents :=
  if isLegalEntity then 120_000
  else if offenderAgeAtOffence < 18 then 0
  else if maxStatutoryImprisonmentMonths == 0 then 0
  else if maxStatutoryImprisonmentMonths ≤ 6 then 6_000
  else 12_000

/-- Rikosuhrimaksulaki 4 § 2 mom: Surcharge must not be imposed if it would exceed the
    euro amount of the fine imposed on the offender (when only a fine is imposed). -/
def surchargeImposableWithFine (surchargeCents imposedFineCents : NatCents) : Bool :=
  decide (surchargeCents ≤ imposedFineCents)

/-- Koppikorvauslaki (422/1974) 5 §: Claim for state compensation for wrongful detention/imprisonment
    must be submitted to the State Treasury (Valtiokonttori) within 6 months of final acquittal/closure. -/
def wrongfulDetentionClaimTimely (monthsSinceFinalDecision : Nat) : Bool :=
  decide (monthsSinceFinalDecision ≤ 6)

theorem victim_surcharge_tiers_and_minor_exemption (maxMo : Nat) :
    crimeVictimSurchargeCents false 17 maxMo = 0 ∧
    crimeVictimSurchargeCents false 25 6 = 6_000 ∧
    crimeVictimSurchargeCents false 25 12 = 12_000 ∧
    crimeVictimSurchargeCents true 0 0 = 120_000 ∧
    surchargeImposableWithFine 6_000 4_000 = false ∧
    wrongfulDetentionClaimTimely 6 = true := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl⟩
  unfold crimeVictimSurchargeCents
  simp

end FinnishLaw.Criminal.RikosuhrimaksuKoppikorvausJaPakotteet
