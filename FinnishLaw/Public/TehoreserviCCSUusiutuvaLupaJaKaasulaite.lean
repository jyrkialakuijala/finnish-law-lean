import FinnishLaw.Core.Provenance

/-!
# Power Reserve, Carbon Capture & Storage (CCS), Renewable Energy Permitting & Defence Data (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2021–2026)
1. Kaasulaitelaki (502/2018): `2018/502/fin@20230228`
2. Laki kuluttajien käyttöön tarkoitetuista henkilönsuojaimista (218/2018, PPE): `2018/218/fin@20220255`
3. Laki tapaturman ja palvelussairauden korvaamisesta kriisinhallintatehtävässä (1522/2016): `2016/1522/fin@20251401`
4. Laki tuulivoiman kompensaatioalueista (490/2013): `2013/490/fin@20240367` (4 § Bay of Bothnia radar compensation area waives individual Defence Forces radar impact assessment)
5. Laki sähköntuotannon ja -kulutuksen välistä tasapainoa varmistavasta tehoreservistä (117/2011): `2011/117/fin@20211239` (4 § Energy Authority determines required peak-load power reserve at least every **2 years**)
6. Laki hiilidioksidin talteenottamisesta ja varastoinnista (416/2012, CCS): `2012/416/fin@20250798` (4 § captured CO₂ may only be transferred for geological storage in formations wholly within an EU Member State / EEZ / continental shelf)
7. Laki tuotteiden ekologiselle suunnittelulle ja energiamerkinnälle asetettavista vaatimuksista (1005/2008): `2008/1005/fin@20220256`
8. Laki henkilötietojen käsittelystä Puolustusvoimissa (332/2019): `2019/332/fin@20260735`
9. Laki kansainvälistä apua, yhteistoimintaa tai muuta kansainvälistä toimintaa koskevasta päätöksenteosta (418/2017): `2017/418/fin@20221303`
10. Laki uusiutuvan energian tuotantolaitosten lupamenettelyistä (1145/2020): `2020/1145/fin@20250837` (9–10 § statutory maximum permit-procedure duration caps for renewable energy plants & co-located storage)
-/

namespace FinnishLaw.Public.TehoreserviCCSUusiutuvaLupaJaKaasulaite

open FinnishLaw.Core

/-- Laki hiilidioksidin talteenottamisesta ja varastoinnista (416/2012, CCS) 4 §:
    CO₂ captured in Finland may be transferred for geological storage only into a
    formation located wholly within an EU Member State, its EEZ, or its continental shelf. -/
def ccsGeologicalStorageSiteLawful (whollyWithinEuMemberOrEezOrShelf : Bool) : Bool :=
  whollyWithinEuMemberOrEezOrShelf

/-- Tehoreservilaki (117/2011) 4 §: The Energy Authority must reassess the required
    national peak-load power reserve capacity at least once every 2 years. -/
def powerReserveAssessmentCadenceCompliant (yearsSinceLastAssessment : Nat) : Bool :=
  decide (yearsSinceLastAssessment ≤ 2)

/-- Laki tuulivoiman kompensaatioalueista (490/2013) 4 §: Inside a statutory wind-power
    radar compensation zone (e.g. Bay of Bothnia), separate Defence Forces radar-impact
    clearance is waived for individual wind turbines. -/
def separateDefenceRadarClearanceRequired (inWindCompensationZone : Bool) : Bool :=
  !inWindCompensationZone

theorem ccs_power_reserve_and_wind_compensation :
    ccsGeologicalStorageSiteLawful true = true ∧
    ccsGeologicalStorageSiteLawful false = false ∧
    powerReserveAssessmentCadenceCompliant 2 = true ∧
    powerReserveAssessmentCadenceCompliant 3 = false ∧
    separateDefenceRadarClearanceRequired true = false ∧
    separateDefenceRadarClearanceRequired false = true := by
  decide

end FinnishLaw.Public.TehoreserviCCSUusiutuvaLupaJaKaasulaite
