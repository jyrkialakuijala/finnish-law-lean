import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Prime Minister's Office, Government & Parliament Consolidated Expansion (21 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 21 live consolidated statutes):
- Laki tasavallan presidentin kansliasta (100/2012): `/akn/fi/act/statute-consolidated/2012/100/fin@20230234`
- Laki eduskunnan turvatoimista (1421/2025): `/akn/fi/act/statute-consolidated/2025/1421/fin@`
- Laki eduskuntaryhmistä (979/2012): `/akn/fi/act/statute-consolidated/2012/979/fin@20151155`
- Laki valtioneuvoston jäsenen tehtävään liittyvästä karenssista (738/2026): `/akn/fi/act/statute-consolidated/2026/738/fin@`
- Laki turvatoimista valtioneuvostossa (987/2014): `/akn/fi/act/statute-consolidated/2014/987/fin@`
- Laki Euroopan hybridiuhkien torjunnan osaamiskeskuksesta (417/2017): `/akn/fi/act/statute-consolidated/2017/417/fin@`
- Laki viranomaisten sineteistä ja leimoista (19/2009): `/akn/fi/act/statute-consolidated/2009/19/fin@20190036`
- Laki valtioneuvoston tilannekeskuksesta (300/2017): `/akn/fi/act/statute-consolidated/2017/300/fin@`
-/

namespace FinnishLaw.Ministries.ValtioneuvostoJaEduskunta

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (21 statutes). -/
def valtioneuvostoJaEduskuntaStatutes : List StatuteId := [
  Statutes.tasavallan_presidentin_kansliasta,
  Statutes.eduskunnan_turvatoimista,
  Statutes.eduskuntaryhmista,
  Statutes.valtioneuvoston_jasenen_tehtavaan,
  Statutes.turvatoimista_valtioneuvostossa,
  Statutes.hybridiuhkien_torjunnan_osaamiskeskuks,
  Statutes.viranomaisten_sineteista_leimoista,
  Statutes.valtioneuvoston_tilannekeskuksesta,
  Statutes.suvereniteettisaariin_valtakunnanrajan,
  Statutes.maatalousyrittajien_tyoterveyshuollon,
  Statutes.oikeudesta_yleiseen_vesialueeseen,
  Statutes.talousneuvostosta,
  Statutes.tasavallan_presidentin_palkkiosta,
  Statutes.tasavallan_presidentin_elakeoikeudesta,
  Statutes.vapunpaivan_tyontekijain_vapaapaivaksi,
  Statutes.australian_valilla_lentoliikenteenharj,
  Statutes.pohjoismaisen_tyottomyysturvasopimukse,
  Statutes.yhteista_passitusmenettelya_koskevan,
  Statutes.tanskan_islannin_norjan_1987,
  Statutes.islannin_norjan_ruotsin,
  Statutes.vaarallisten_kemikaalien_teollisen
]

/-- Laki valtioneuvoston jäsenen tehtävään liittyvästä karenssista (738/2026) 2 §:
    Post-ministerial cooling-off / notification regime applies for 12 months after the
    President grants a minister release from Government membership. -/
def ministerialCoolingOffActApplies2026 (monthsSinceRelease : Nat) : Bool :=
  decide (monthsSinceRelease ≤ 12)

/-- Laki eduskunnan turvatoimista (1421/2025) 3 § & Laki turvatoimista valtioneuvostossa
    (987/2014) 4 §: Temporary security zone decision may last at most 2 weeks (14 days). -/
def tempParliamentOrGovSecurityZoneValid (days : Nat) : Bool :=
  decide (1 ≤ days ∧ days ≤ 14)

/-- Laki tasavallan presidentin kansliasta (100/2012) 12 §: Probationary period for a
    civil servant appointed to the Office of the President may not exceed 6 months. -/
def presidentialOfficeProbationValid (months : Nat) : Bool :=
  decide (months ≤ 6)

theorem vnk_rules_and_registry :
    valtioneuvostoJaEduskuntaStatutes.length = 21 ∧
    ministerialCoolingOffActApplies2026 12 = true ∧
    ministerialCoolingOffActApplies2026 13 = false ∧
    tempParliamentOrGovSecurityZoneValid 14 = true ∧
    tempParliamentOrGovSecurityZoneValid 15 = false ∧
    presidentialOfficeProbationValid 6 = true ∧
    presidentialOfficeProbationValid 7 = false := by
  decide

end FinnishLaw.Ministries.ValtioneuvostoJaEduskunta
