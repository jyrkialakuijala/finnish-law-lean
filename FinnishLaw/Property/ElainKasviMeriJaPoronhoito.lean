import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Animal Diseases, Veterinary Practice, Feed, Fertilisers, Marine Protection, Reindeer & Game Damages (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Eläintautilaki (76/2021): `2021/76/fin@20260266` (mandatory immediate reporting of easily spread animal diseases)
2. Laki eläinlääkärinammatin harjoittamisesta (29/2000): `2000/29/fin@20250638`
3. Laki eläinten tunnistamisesta ja rekisteröinnistä (1069/2021): `2021/1069/fin@20260544`
4. Rehulaki (1263/2020): `2020/1263/fin@20250689`
5. Lannoitelaki (711/2022): `2022/711/fin@20260193`
6. Kasvinterveyslaki (1110/2019): `2019/1110/fin@20250633`
7. Merensuojelulaki (1415/1994): `1994/1415/fin@20250805` (prohibition of dumping/incineration at sea!)
8. Vesienhoitolaki (1299/2004): `2004/1299/fin@20250816` (EU Water Framework Directive: good ecological status!)
9. Poronhoitolaki (848/1990): `1990/848/fin@20260444` (21 § 10-year Government maximum reindeer herd quota per *paliskunta*!)
10. Riistavahinkolaki (105/2009): `2009/105/fin@20250691` (state compensation for moose/large-carnivore damage > **170 €** threshold!)
-/

namespace FinnishLaw.Property.ElainKasviMeriJaPoronhoito

open FinnishLaw.Core

/-- Poronhoitolaki 21 §: Reindeer herding cooperative (*paliskunta*) and member comply with the
    10-year Government Decree herd cap iff both cooperative total and individual herd stay within caps. -/
def compliesWithReindeerQuota
    (paliskuntaReindeer paliskuntaMax memberReindeer memberMax : Nat) : Bool :=
  paliskuntaReindeer ≤ paliskuntaMax && memberReindeer ≤ memberMax

/-- Riistavahinkolaki (105/2009, 9 §): State compensates verified game-animal damage (moose, wolf,
    bear, lynx, wolverine) when annual eligible damages exceed the **170 €** statutory threshold. -/
def qualifiesForGameDamageCompensation (verifiedAnnualDamageCents : NatCents) : Bool :=
  verifiedAnnualDamageCents > euros 170

/-- Merensuojelulaki (1415/1994, 7–8 §): Dumping waste or incinerating waste at sea is strictly
    prohibited (narrow exception only for permitted clean dredged spoil). -/
def isSeaDisposalLawful (isPermittedCleanDredgedSpoil : Bool) : Bool :=
  isPermittedCleanDredgedSpoil

/-- Eläintautilaki (76/2021) & Eläinlääkärilaki (29/2000): Suspected easily spread animal disease
    triggers immediate reporting duty; veterinary practice requires Ruokavirasto licensing. -/
def requiresImmediateAnimalDiseaseReport (suspectsEasilySpreadDisease : Bool) : Bool :=
  suspectsEasilySpreadDisease

theorem reindeer_game_damage_and_sea_protection_verified (d : Nat) :
    compliesWithReindeerQuota 4500 5000 280 300 = true ∧
    compliesWithReindeerQuota 5100 5000 280 300 = false ∧
    (d ≤ euros 170 → qualifiesForGameDamageCompensation d = false) ∧
    isSeaDisposalLawful false = false := by
  refine ⟨rfl, rfl, ?_, rfl⟩
  intro h
  unfold qualifiesForGameDamageCompensation
  dsimp only [NatCents]
  have hnot : ¬ (d > euros 170) := by omega
  simp [hnot]

end FinnishLaw.Property.ElainKasviMeriJaPoronhoito
