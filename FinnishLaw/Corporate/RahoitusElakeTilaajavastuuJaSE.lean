import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Payment Institutions, Trading Venues, Insurance Distribution, Pension Cos, Tilaajavastuu & SE (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2022–2026!)
1. Maksulaitoslaki (297/2010): `2010/297/fin@20250082`
2. Laki joukkolainanhaltijoiden edustajasta (574/2017): `2017/574/fin@20220210`
3. Laki kaupankäynnistä rahoitusvälineillä (1070/2017): `2017/1070/fin@20260258` (regulated market / MTF / OTF)
4. Laki vakuutusten tarjoamisesta (234/2018): `2018/234/fin@20260038` (IDD insurance distribution registration)
5. Työttömyyskassalaki (603/1984): `1984/603/fin@20260636`
6. Laki työeläkevakuutusyhtiöistä (354/1997): `1997/354/fin@20260603`
7. Laki eläkesäätiöistä ja eläkekassoista (946/2021): `2021/946/fin@20260564`
8. Tilaajavastuulaki (1233/2006): `2006/1233/fin@20250729` (5 § mandatory contractor checks for subcontracts ≥ **9,000 €** or agency work > **10 workdays**!)
9. Kriisinratkaisulaki (1194/2014): `2014/1194/fin@20260722` (BRRD bank bail-in & NCWO safeguard!)
10. Eurooppayhtiölaki (742/2004): `2004/742/fin@20250540` (Societas Europaea min share capital **120,000 €**!)
-/

namespace FinnishLaw.Corporate.RahoitusElakeTilaajavastuuJaSE

open FinnishLaw.Core

/-- Tilaajavastuulaki (1233/2006) 4–5 §: Contractor's mandatory statutory check duty (*tilaajan
    selvitysvelvollisuus*) triggers when agency work lasts > 10 workdays OR subcontract value ≥ 9,000 € (ex-VAT)! -/
def triggersContractorLiabilityCheck
    (isAgencyWork : Bool)
    (agencyWorkDays : Nat)
    (subcontractExVatEuros : Nat) : Bool :=
  if isAgencyWork then agencyWorkDays > 10
  else subcontractExVatEuros ≥ 9000

/-- Eurooppayhtiölaki (742/2004) & EU SE Regulation Art. 4: Minimum share capital of a
    Societas Europaea (SE) = 120,000 € (vs. 80,000 € for Finnish Oyj, 0 € for Oy). -/
def meetsSEMinimumCapital (subscribedCapitalCents : NatCents) : Bool :=
  subscribedCapitalCents ≥ euros 120000

/-- Kriisinratkaisulaki (1194/2014): Bank resolution "No Creditor Worse Off" (NCWO) principle —
    creditor's resolution recovery must be ≥ hypothetical ordinary bankruptcy liquidation recovery! -/
def satisfiesNCWOSafeguard (resolutionRecoveryCents hypotheticalLiquidationCents : NatCents) : Bool :=
  resolutionRecoveryCents ≥ hypotheticalLiquidationCents

theorem contractor_liability_and_se_capital_verified :
    triggersContractorLiabilityCheck true 10 0 = false ∧
    triggersContractorLiabilityCheck true 11 0 = true ∧
    triggersContractorLiabilityCheck false 0 8999 = false ∧
    triggersContractorLiabilityCheck false 0 9000 = true ∧
    meetsSEMinimumCapital (euros 120000) = true ∧
    meetsSEMinimumCapital (euros 80000) = false ∧
    satisfiesNCWOSafeguard (euros 50000) (euros 40000) = true := by
  decide

end FinnishLaw.Corporate.RahoitusElakeTilaajavastuuJaSE
