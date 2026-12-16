import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of Economic Affairs and Employment Regulations Expansion (61 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 61 live consolidated statutes):
- Valtioneuvoston asetus vaatimustenmukaisuuden arviointiasiain neuvottelukunnasta (977/2005): `/akn/fi/act/statute-consolidated/2005/977/fin@`
- Mallioikeusasetus (252/1971): `/akn/fi/act/statute-consolidated/1971/252/fin@20130583`
- Mittayksikköasetus (371/1992): `/akn/fi/act/statute-consolidated/1992/371/fin@20100130`
- Opintovapaa-asetus (864/1979): `/akn/fi/act/statute-consolidated/1979/864/fin@20251179`
- Merimieskatselmusasetus (516/1987): `/akn/fi/act/statute-consolidated/1987/516/fin@`
- Asetus oikeudesta työntekijän tekemiin keksintöihin (527/1988): `/akn/fi/act/statute-consolidated/1988/527/fin@20001218`
- Työ- ja elinkeinoministeriön asetus päästökauppakaudelle 2021–2030 maksutta jaettaviin päästöoikeuksiin liittyvien tietojen tarkkailusta (1079/2019): `/akn/fi/act/statute-consolidated/2019/1079/fin@`
- Valtioneuvoston asetus tutkimustarkoituksessa siirrettävän käytetyn ydinpolttoaineen ja sen tutkimustoiminnan seurauksena syntyvän radioaktiivisen jätteen loppusijoittamisesta Ruotsin kuningaskunnan alueella Ruotsin kanssa tehdystä sopimuksesta (1088/2026): `/akn/fi/act/statute-consolidated/2026/1088/fin@`
-/

namespace FinnishLaw.Regulations.TyoJaElinkeinoministerioSaadokset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (61 statutes). -/
def tyoJaElinkeinoministerioSaadoksetStatutes : List StatuteId := [
  Statutes.vaatimustenmukaisuuden_arviointiasia,
  Statutes.mallioikeusasetus,
  Statutes.mittayksikkoasetus,
  Statutes.opintovapaa,
  Statutes.merimieskatselmusasetus,
  Statutes.oikeudesta_tyontekijan_tekemiin,
  Statutes.paastokauppakaudelle_maksutta_jaetta,
  Statutes.tutkimustarkoituksessa_siirrettavan,
  Statutes.teollisuussijoitus_oy_nimisesta,
  Statutes.monikielisesta_yhteiskuntaorientaati,
  Statutes.verkossa_toimivia_valityspalveluja,
  Statutes.yhteistyosta_kilpailuasioissa_tehdys,
  Statutes.sahkokaupassa_sahkontoimitusten_selv,
  Statutes.henkilostorahastoista,
  Statutes.yhteiskunta_yritysvastuun_neuvottelu,
  Statutes.kuljetusten_alueellisesta_tukemisest,
  Statutes.ydinenergian_kayton_valvontaan,
  Statutes.maakaasun_lisavarastointivelvoittees,
  Statutes.ydinvastuulain_tietynlaisiin_ydinain,
  Statutes.satelliittikaukokartoitusta_raja_arv,
  Statutes.alueiden_kehittamisesta_alue_2022,
  Statutes.turvallisuustekniikan_neuvottelukunn,
  Statutes.sahko_hissiturvallisuuden_neuvottelu,
  Statutes.korvauksesta_kuntouttavan_tyotoiminn,
  Statutes.tuotteiden_ekologiselle_suunnittelul,
  Statutes.tyossakayntialueista,
  Statutes.turvatekniikan_keskuksen_tehtavista,
  Statutes.kuljetusten_alueellisesta_tukemisest_2007,
  Statutes.kiinteistonvalitysliikkeista_vuokrah,
  Statutes.kauppa_teollisuusministerion_paatos,
  Statutes.kauppa_teollisuusministerion_paatos_1985,
  Statutes.laivatyossa_noudatettavista_jarjesty,
  Statutes.kauppa_teollisuusministerion_paatos_1983,
  Statutes.pienten_keskisuurten_yritysten,
  Statutes.kauppa_teollisuusministerion_paatos_1983_344,
  Statutes.ulkomaanliikenteen_lastialusten_kork,
  Statutes.rakennemuutosmaararahan_kayttoperust,
  Statutes.tyosuhdekeksintolautakunnasta,
  Statutes.maatalousperaisia_raaka_aineita,
  Statutes.nuorten_kesatyotuesta,
  Statutes.ammatinvalinnanohjaukseen_liittyvien,
  Statutes.valtionyhtioiden_neuvottelukunnasta,
  Statutes.nayttopaatetyosta,
  Statutes.perunan_vientituesta,
  Statutes.tyollisyyskoulutukseen_osallistuvien,
  Statutes.energiateknologisen_tutkimuksen_edis,
  Statutes.varmuusvarastoinnista,
  Statutes.metrologian_neuvottelukunnasta,
  Statutes.yksinoikeudesta_integroidun_piirin_1995,
  Statutes.teknillisen_tarkastuskeskuksen_suori,
  Statutes.maantiepolttonesteiden_hinnoista,
  Statutes.indeksilla_tarkistetusta_kayttamatta,
  Statutes.ydinvastuulain_pieniin_ydinainemaari,
  Statutes.teollisuustuki_oy_nimisesta_2025,
  Statutes.tyontekijan_oleskeluluvan_palkkaraja,
  Statutes.tilaajan_selvitysvelvollisuudesta_va,
  Statutes.tyosopimuslaissa_saadetyn_seuraamusm,
  Statutes.yhteistoimintalaissa_saadetyn_hyvity,
  Statutes.ulkomaalaislaissa_tarkoitetun_tyonan,
  Statutes.merityosopimuslaissa_tarkoitettujen,
  Statutes.tyoehtosopimuslaissa_tarkoitettujen
]

/-- Valtioneuvoston asetus Suomen Teollisuussijoitus Oy -nimisestä valtionyhtiöstä (868/2025) 2 §:
    Any single direct Tesi investment strictly exceeding 30,000,000 € must be brought by TEM to
    the Ministerial Committee on Economic Policy. -/
def tesiInvestmentRequiresMinisterialCommittee2025 (investmentCents : NatCents) : Bool :=
  decide (investmentCents > euros 30_000_000)

/-- Valtioneuvoston asetus monikielisestä yhteiskuntaorientaatiosta (576/2024, eff. 2025) 2 §:
    Multilingual civic orientation must include at least 70 hours of instruction and independent study. -/
def multilingualCivicOrientationHoursMet (totalHours : Nat) : Bool :=
  decide (totalHours ≥ 70)

/-- Mallioikeusasetus (252/1971) 4 §:
    Registered design illustrations must be filed in 3 copies and not exceed A4 (210 × 297 mm). -/
def designFilingIllustrationCompliant (copies widthMm heightMm : Nat) : Bool :=
  decide (copies = 3 ∧ widthMm ≤ 210 ∧ heightMm ≤ 297)

/-- Valtioneuvoston asetus vaatimustenmukaisuuden arviointiasiain neuvottelukunnasta (977/2005) 3 §:
    Conformity Assessment Advisory Board has a 3-year term and at most 20 other members. -/
def conformityBoardValid (termYears otherMembers : Nat) : Bool :=
  decide (termYears = 3 ∧ otherMembers ≤ 20)

theorem tem_saadokset_rules_and_registry :
    tyoJaElinkeinoministerioSaadoksetStatutes.length = 61 ∧
    tesiInvestmentRequiresMinisterialCommittee2025 (euros 30_000_001) = true ∧
    tesiInvestmentRequiresMinisterialCommittee2025 (euros 30_000_000) = false ∧
    multilingualCivicOrientationHoursMet 70 = true ∧
    multilingualCivicOrientationHoursMet 69 = false ∧
    designFilingIllustrationCompliant 3 210 297 = true ∧
    designFilingIllustrationCompliant 3 211 297 = false ∧
    conformityBoardValid 3 20 = true ∧
    conformityBoardValid 3 21 = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Regulations.TyoJaElinkeinoministerioSaadokset
