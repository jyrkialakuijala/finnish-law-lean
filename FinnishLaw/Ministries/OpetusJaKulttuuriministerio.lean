import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of Education and Culture Consolidated Expansion (54 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 54 live consolidated statutes):
- Laki evankelis-luterilaisen kirkon viranhaltijasta (653/2023): `/akn/fi/act/statute-consolidated/2023/653/fin@20260077`
- Laki yhteistoiminnasta evankelis-luterilaisessa kirkossa (941/2025): `/akn/fi/act/statute-consolidated/2025/941/fin@`
- Arkistointilaki (529/2026): `/akn/fi/act/statute-consolidated/2026/529/fin@`
- Laki evankelis-luterilaisen kirkon eläkerahastosta (656/2023): `/akn/fi/act/statute-consolidated/2023/656/fin@20231292`
- Laki yksityisten arkistojen valtionavusta (1006/2006): `/akn/fi/act/statute-consolidated/2006/1006/fin@20230325`
- Laki ammatillisen koulutuksen toiminnanohjauksen kokeilusta (1077/2024): `/akn/fi/act/statute-consolidated/2024/1077/fin@`
- Laki opiskelijoiden oikeusturvalautakunnasta (956/2011): `/akn/fi/act/statute-consolidated/2011/956/fin@20250611`
- Laki ulkomailla suoritettujen opintojen tuottamasta kelpoisuudesta eräisiin virkoihin ja tehtäviin (1101/2026): `/akn/fi/act/statute-consolidated/2026/1101/fin@`
-/

namespace FinnishLaw.Ministries.OpetusJaKulttuuriministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (54 statutes). -/
def opetusJaKulttuuriministerioStatutes : List StatuteId := [
  Statutes.evankelis_luterilaisen_kirkon,
  Statutes.yhteistoiminnasta_evankelis_luterilais,
  Statutes.arkistointilaki,
  Statutes.evankelis_luterilaisen_kirkon_2023,
  Statutes.yksityisten_arkistojen_valtionavusta,
  Statutes.ammatillisen_koulutuksen_toiminnanohja,
  Statutes.opiskelijoiden_oikeusturvalautakunnast,
  Statutes.ulkomailla_suoritettujen_opintojen,
  Statutes.rahoituksesta_kansallisille_taidelaito,
  Statutes.ylimaaraisen_taiteilijaelakkeen_perust,
  Statutes.svenska_finlands_folkting,
  Statutes.varhaiskasvatuksen_palvelusetelista,
  Statutes.valtakunnallisesta_osaamistietovaranno,
  Statutes.evankelis_luterilaisen_kirkon_2023_654,
  Statutes.kuntien_kulttuuritoiminnasta,
  Statutes.toisen_kotimaisen_kielen,
  Statutes.jasenvaltion_alueelta_laittomasti,
  Statutes.orpoteosten_kayttamisesta,
  Statutes.museovirastosta,
  Statutes.tieteellisten_seurain_valtuuskunnasta,
  Statutes.yksityisen_jarjestaman_koulutuksen,
  Statutes.opetus_kulttuuriministerion_hallinnona,
  Statutes.opetushallituksesta,
  Statutes.tutkimustietovarannosta,
  Statutes.tuomiokapitulien_yllapidon_kuurojenpap,
  Statutes.taide_kulttuurivirastosta,
  Statutes.kansallisarkistosta,
  Statutes.ylimaaraisista_urheilijaelakkeista,
  Statutes.suomeen_tuotavien_nayttelyesineiden,
  Statutes.naisjarjestojen_valtionavusta,
  Statutes.saavutettavuuskirjasto_celian_palvelui,
  Statutes.rahoituksesta_evankelis_luterilaiselle,
  Statutes.taidenayttelyiden_valtiontakuusta,
  Statutes.csc_tieteen_tietotekniikan,
  Statutes.evankelis_luterilaisten_seurakuntien,
  Statutes.pienhiukkasten_pilvien_hivenkaasujen,
  Statutes.korkeakoulututkintojen_tunnustamisesta,
  Statutes.elokuvien_yhteistuotannosta_tehdysta,
  Statutes.elokuvien_yhteistuotannosta_tehdysta_2022,
  Statutes.integroidun_hiilipitoisuuksien_seurant,
  Statutes.evankelis_luterilaisen_kirkon_2005,
  Statutes.wipon_esitys_aanitesopimuksen,
  Statutes.wipon_tekijanoikeussopimuksen_lainsaad,
  Statutes.tekijanoikeusasetus,
  Statutes.helsingin_kauppakorkeakoulusta,
  Statutes.opetus_kulttuuriministerion_asetus,
  Statutes.opetus_kulttuuriministerion_asetus_2025,
  Statutes.lukiokoulutuksesta,
  Statutes.taidemuseosta,
  Statutes.korkeakoulututkintojen_jarjestelmasta,
  Statutes.nakovammaisten_kirjastosta,
  Statutes.opintotuesta,
  Statutes.koulutuksen_arvioinnista,
  Statutes.elokuva_arkistosta
]

/-- Laki yksityisten arkistojen valtionavusta (1006/2006) 7 §: Permanent state operating
    subsidy to a private archive may not exceed 80% of eligible expenses. -/
def maxPrivateArchiveSubsidyCents (eligibleExpensesCents : NatCents) : NatCents :=
  (eligibleExpensesCents * 80) / 100

/-- Laki ammatillisen koulutuksen toiminnanohjauksen kokeilusta (1077/2024) 9 §: At most
    40 vocational education providers may be selected into the 2026–2033 steering trial. -/
def vocationalSteeringTrialCapMet (selectedProviders : Nat) : Bool :=
  decide (selectedProviders ≤ 40)

/-- Laki opiskelijoiden oikeusturvalautakunnasta (956/2011) 2 §: Student Legal Protection
    Board consists of Chair + Vice-Chair + 10 members = 12 members. -/
def studentLegalProtectionBoardSize : Nat := 12

/-- Laki Svenska Finlands folkting -nimisestä järjestöstä (1331/2003) 7 §: Folktinget board
    includes Chair, 2 Vice-Chairs, and 5..15 additional members (total 8..18). -/
def folktingetAdditionalMembersValid (additionalMembers : Nat) : Bool :=
  decide (5 ≤ additionalMembers ∧ additionalMembers ≤ 15)

theorem okm_rules_and_registry (exp : Nat) :
    opetusJaKulttuuriministerioStatutes.length = 54 ∧
    maxPrivateArchiveSubsidyCents exp ≤ exp ∧
    vocationalSteeringTrialCapMet 40 = true ∧
    vocationalSteeringTrialCapMet 41 = false ∧
    studentLegalProtectionBoardSize = 12 ∧
    folktingetAdditionalMembersValid 10 = true := by
  refine ⟨by decide, ?_, rfl, rfl, rfl, rfl⟩
  unfold maxPrivateArchiveSubsidyCents; dsimp only [NatCents]; omega

end FinnishLaw.Ministries.OpetusJaKulttuuriministerio
