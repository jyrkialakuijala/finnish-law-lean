import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Remand, EU & Nordic Extradition, Public Order, Fundraising, Explosives, Signals Intel & Mediation (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2021–2026!)
1. Tutkintavankeuslaki (768/2005): `2005/768/fin@20260915`
2. EU-luovuttamislaki (1286/2003): `2003/1286/fin@20250371` (EAW permits surrendering Finnish citizen with return-to-serve guarantee!)
3. Pohjoismainen luovuttamislaki (1383/2007): `2007/1383/fin@20250372` (Nordic Arrest Warrant)
4. Laki kansainvälisestä oikeusavusta rikosasioissa (4/1994): `1994/4/fin@20210471`
5. Järjestyslaki (612/2003): `2003/612/fin@20250518` (4 § urban public drinking ban; 14 § urban dog-leash rule & beach/playground ban)
6. Rahankeräyslaki (863/2019): `2019/863/fin@20240412` (17 § small-scale fundraising *pienkeräys*: ≥ 5 workdays notice, ≤ 10,000 €, ≤ 3 months!)
7. Kemikaaliturvallisuuslaki (390/2005): `2005/390/fin@20260781`
8. Poliisisäilölaki (841/2006): `2006/841/fin@20240927`
9. Laki tietoliikennetiedustelusta siviilitiedustelussa (582/2019): `2019/582/fin@20260168` (court authorization required!)
10. Rikossovittelulaki (1015/2005): `2005/1015/fin@20260315` (voluntary victim-offender mediation)
-/

namespace FinnishLaw.Criminal.TutkintaLuovutusJarjestysJaTiedustelu

open FinnishLaw.Core

/-- Rahankeräyslaki 17 §: Small-scale fundraising (*pienkeräys*) without full permit is lawful iff
    police notified ≥ 5 working days in advance, raised amount ≤ 10,000 €, and duration ≤ 3 months (92d)! -/
def isSmallScaleFundraisingLawful
    (noticeWorkingDays : Nat)
    (raisedAmountCents : NatCents)
    (durationMonths : Nat) : Bool :=
  noticeWorkingDays ≥ 5 && raisedAmountCents ≤ euros 10000 && durationMonths ≤ 3

/-- Järjestyslaki 14 §: Dog discipline in urban areas (*taajama*): must be leashed, and NEVER
    brought onto public swimming beaches or children's playgrounds! -/
def compliesWithPublicOrderDogRule
    (inUrbanArea : Bool)
    (onLeash : Bool)
    (onPublicBeachOrPlayground : Bool) : Bool :=
  !onPublicBeachOrPlayground && (!inUrbanArea || onLeash)

/-- EU-luovuttamislaki (1286/2003) vs General Extradition Act (456/1970): Under the European
    Arrest Warrant (EAW), Finnish citizens CAN be surrendered (unlike under the 1970 non-EU Act)
    for offences carrying ≥ 12 months imprisonment (or ≥ 4 months imposed sentence). -/
def isEAWProsecutionThresholdMet (maxPenaltyMonths : Nat) : Bool :=
  maxPenaltyMonths ≥ 12

/-- Tietoliikennetiedustelulaki (582/2019) & Rikossovittelulaki (1015/2005): Civilian signals
    intelligence requires a Helsinki District Court warrant; criminal mediation requires voluntary
    consent of BOTH victim and suspect. -/
def isCivilianSignalsIntelLawful (hasCourtWarrant : Bool) : Bool := hasCourtWarrant
def mayCommenceCriminalMediation (victimConsents suspectConsents : Bool) : Bool :=
  victimConsents && suspectConsents

theorem fundraising_10k_cap_and_dog_rules (amt : Nat) (h : amt > euros 10000) :
    isSmallScaleFundraisingLawful 5 amt 2 = false ∧
    compliesWithPublicOrderDogRule true true true = false ∧
    compliesWithPublicOrderDogRule true true false = true ∧
    mayCommenceCriminalMediation false true = false := by
  unfold isSmallScaleFundraisingLawful
  dsimp only [NatCents]
  have hnot : ¬ (amt ≤ euros 10000) := by omega
  simp [hnot, compliesWithPublicOrderDogRule, mayCommenceCriminalMediation]

end FinnishLaw.Criminal.TutkintaLuovutusJarjestysJaTiedustelu
