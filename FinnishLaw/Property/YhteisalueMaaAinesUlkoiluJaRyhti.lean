import FinnishLaw.Core.Provenance

/-!
# Jointly Owned Areas, Land Extraction, Outdoor Recreation, Ryhti & Land Information System (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2019–2026)
1. Yhteisaluelaki (758/1989): `1989/758/fin@20260466` (15 § vote tie-break: share-majority → headcount-majority → chair's vote if shareholder → lot)
2. Maa-aineslaki (555/1981): `1981/555/fin@20261028` (4 & 10 § permit max **10 years**, special grounds **15 years**, bedrock quarrying **20 years**; household own-use exempt)
3. Ulkoilulaki (606/1973): `1973/606/fin@20250813` (18 § statutory camping site if **≥ 25** cabins/pitches total OR **≥ 10** camping cabins)
4. Laki FLEGT-lupajärjestelmästä (1425/2014): `2014/1425/fin@20210492`
5. Laki vuokra-asuntojen rakentamislainojen valtiontakauksesta (856/2008): `2008/856/fin@20251485`
6. Laki vuokratalojen rakentamislainojen lyhytaikaisesta korkotuesta (574/2016): `2016/574/fin@20251482`
7. Laki kiinteistötietojärjestelmästä ja siitä tuotettavasta tietopalvelusta (453/2002, KTJ): `2002/453/fin@20250654`
8. Laki rakennetun ympäristön tietojärjestelmästä (431/2023, Ryhti): `2023/431/fin@20250807`
9. Laki verkkoinfrastruktuurin yhteisrakentamisesta ja -käytöstä (276/2016): `2016/276/fin@20191543`
10. Laki maakaaren voimaanpanosta (541/1995): `1995/541/fin@20241046`
-/

namespace FinnishLaw.Property.YhteisalueMaaAinesUlkoiluJaRyhti

open FinnishLaw.Core

/-- Maa-aineslaki (555/1981) 10 §: Maximum statutory validity (in years) of a land
    extraction permit (stone, gravel, sand, clay, topsoil). -/
inductive ExtractionPermitCategory
  | standardSoilOrGravel     -- max 10 years
  | specialGroundsExtended   -- max 15 years
  | bedrockQuarrying         -- max 20 years
  deriving DecidableEq, Repr, BEq

def maxLandExtractionPermitYears (cat : ExtractionPermitCategory) : Nat :=
  match cat with
  | .standardSoilOrGravel => 10
  | .specialGroundsExtended => 15
  | .bedrockQuarrying => 20

/-- Ulkoilulaki (606/1973) 18 §: An accommodation area qualifies as a regulated camping
    site (*leirintäalue*) if it has ≥ 25 cabins/tent/caravan pitches combined OR ≥ 10 cabins. -/
def isStatutoryCampingSite (cabins totalCabinsAndPitches : Nat) : Bool :=
  decide (totalCabinsAndPitches ≥ 25 ∨ cabins ≥ 10)

theorem extraction_permit_caps_and_camping_site :
    maxLandExtractionPermitYears .standardSoilOrGravel = 10 ∧
    maxLandExtractionPermitYears .specialGroundsExtended = 15 ∧
    maxLandExtractionPermitYears .bedrockQuarrying = 20 ∧
    isStatutoryCampingSite 10 10 = true ∧
    isStatutoryCampingSite 5 25 = true ∧
    isStatutoryCampingSite 9 24 = false := by
  decide

end FinnishLaw.Property.YhteisalueMaaAinesUlkoiluJaRyhti
