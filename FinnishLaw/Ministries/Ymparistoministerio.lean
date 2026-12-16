import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of the Environment Consolidated Expansion (107 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 107 live consolidated statutes):
- Laki asuntosäästöjärjestelmästä (339/2025): `/akn/fi/act/statute-consolidated/2025/339/fin@`
- Laki ympäristövahinkorahastosta (1262/2022): `/akn/fi/act/statute-consolidated/2022/1262/fin@20250818`
- Laki rauhoitettujen eläinten aiheuttamien vahinkojen ennalta ehkäisemisestä ja korvaamisesta (15/2022): `/akn/fi/act/statute-consolidated/2022/15/fin@20260694`
- Laki eräiden ympäristöasioiden käsittelystä Lupa- ja valvontavirastossa (823/2025): `/akn/fi/act/statute-consolidated/2025/823/fin@`
- Laki vuokra-asuntojen korkotukilainalla rahoitetuista osaomistusasunnoista (232/2002): `/akn/fi/act/statute-consolidated/2002/232/fin@20181340`
- Laki asuntolainan valtiontakauksesta (340/2025): `/akn/fi/act/statute-consolidated/2025/340/fin@`
- Laki yhtiöjärjestykseen perustuvasta kunnan lunastusoikeudesta ja osakkeiden enimmäishinnoista (235/1991): `/akn/fi/act/statute-consolidated/1991/235/fin@19931197`
- Laki asunto-osakeyhtiöiden perusparannuslainojen valtiontakauksesta (941/2014): `/akn/fi/act/statute-consolidated/2014/941/fin@20251492`
-/

namespace FinnishLaw.Ministries.Ymparistoministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (107 statutes). -/
def ymparistoministerioStatutes : List StatuteId := [
  Statutes.asuntosaastojarjestelmasta,
  Statutes.ymparistovahinkorahastosta,
  Statutes.rauhoitettujen_elainten_aiheuttamien,
  Statutes.ymparistoasioiden_kasittelysta_lupa,
  Statutes.vuokra_asuntojen_korkotukilainalla,
  Statutes.asuntolainan_valtiontakauksesta,
  Statutes.yhtiojarjestykseen_perustuvasta_kunnan,
  Statutes.asunto_osakeyhtioiden_perusparannuslai,
  Statutes.valtiontakauksesta_aravalainojen_takai,
  Statutes.yhteishallinnosta_tukemissa_vuokratalo,
  Statutes.pilaantuneiden_alueiden_puhdistamisen,
  Statutes.vesihuollon_tukemisesta,
  Statutes.vapaaehtoisesta_osallistumisesta_ympar,
  Statutes.rakentamisen_suunnittelu_tyonjohtoteht,
  Statutes.asunto_osakeyhtiotalolainojen_korkotue,
  Statutes.eu_ymparistomerkista,
  Statutes.ystavyyden_puistosta,
  Statutes.rakennusten_energiatodistustietojarjes,
  Statutes.vuokra_asumisoikeustaloyhteisojen_talo,
  Statutes.perameren_kansallispuistosta,
  Statutes.asumisneuvonnan_tuesta_kunnille,
  Statutes.laajarunkoisten_rakennusten_rakenteell,
  Statutes.kolin_kansallispuistosta,
  Statutes.selkameren_kansallispuistosta,
  Statutes.valkmusan_kansallispuistosta,
  Statutes.nuuksion_kansallispuistosta,
  Statutes.talaskankaan_luonnonsuojelualueesta,
  Statutes.puurijarven_isonsuon_kansallispuistost,
  Statutes.levanevan_luonnonsuojelualueesta,
  Statutes.paijanteen_kansallispuistosta,
  Statutes.martinselkosen_luonnonsuojelualueesta,
  Statutes.valtavaaran_pyhavaaran_luonnonsuojelua,
  Statutes.jonkerinsalon_siikavaaran_mustanrinnan,
  Statutes.punkaharjun_luonnonsuojelualueesta,
  Statutes.torronsuon_kansallispuistosta,
  Statutes.pyha_luoston_kansallispuistosta,
  Statutes.pallas_yllastunturin_kansallispuistost,
  Statutes.repoveden_kansallispuistosta,
  Statutes.kyronjoen_erityissuojelusta,
  Statutes.valtionavustuksen_myontamisesta_ilmast,
  Statutes.koloveden_kansallispuistosta,
  Statutes.sipoonkorven_kansallispuistosta,
  Statutes.leivonmaen_kansallispuistosta,
  Statutes.syotteen_kansallispuistosta,
  Statutes.kurjenrahkan_kansallispuistosta,
  Statutes.kolin_kansallispuiston_laajentamisesta,
  Statutes.lauhanvuoren_kansallispuiston_laajenta,
  Statutes.laki_sisaltava_maarayksia,
  Statutes.tammisaaren_saariston_kansallispuistos,
  Statutes.asunto_olojen_kehittamisesta,
  Statutes.saaristomeren_kansallispuistosta,
  Statutes.valaiden_arktisten_hylkeiden,
  Statutes.omistamien_alueiden_muodostamisesta,
  Statutes.oulangan_kansallispuiston_laajentamise,
  Statutes.vedenalaisten_johtojen_suojelemisesta,
  Statutes.tukeman_asuntorakentamisen_keskuksesta,
  Statutes.hossan_kansallispuistosta,
  Statutes.teijon_kansallispuistosta,
  Statutes.etela_konneveden_kansallispuistosta,
  Statutes.sallan_kansallispuistosta,
  Statutes.liesjarven_kansallispuiston_laajentami,
  Statutes.helvetinjarven_kansallispuiston_laajen,
  Statutes.seitsemisen_kansallispuiston_laajentam,
  Statutes.tiilikkajarven_kansallispuiston_laajen,
  Statutes.ounasjoen_erityissuojelusta,
  Statutes.luonnonvaraisten_tuotteiden_keraamisen,
  Statutes.tiettyjen_uusiutuvaa_energiaa,
  Statutes.oljyn_aiheuttamien_pilaantumisvahinkoj,
  Statutes.maasta_toiseen_ulottuvien,
  Statutes.kansainvalisen_kaupan_kohteina,
  Statutes.ymparistoministerion_asetus_ymparistom,
  Statutes.jatteista,
  Statutes.rakentamisen_suunnittelutehtavien_tyon,
  Statutes.ymparistoministerion_asetus_rakennuste,
  Statutes.ymparistoministerion_asetus_uuden,
  Statutes.ymparistoministerion_asetus_rakennuste_2017,
  Statutes.ymparistoministerion_asetus_uuden_2017,
  Statutes.pakkauksista_pakkausjatteista,
  Statutes.ymparistoministerion_asetus_rakennuste_2017_782,
  Statutes.jatteen_polttamisesta,
  Statutes.ymparistoministerion_asetus_uuden_2017_1009,
  Statutes.ymparistoministerion_asetus_rakennukse,
  Statutes.ymparistoministerion_asetus_rakennukse_2017,
  Statutes.asuntojen_korjausavustusten_jakoperust,
  Statutes.asfalttiasemien_ymparistonsuojeluvaati,
  Statutes.ilmanlaadusta,
  Statutes.suurten_polttolaitosten_paastojen,
  Statutes.keskisuurten_energiantuotantoyksikoide,
  Statutes.kiintean_betoniaseman_betonituotetehta,
  Statutes.betonimurskeen_jatteeksi_luokittelun,
  Statutes.nestemaisten_polttoaineiden_jakeluasem,
  Statutes.vuokratalojen_rakentamislainojen_lyhyt,
  Statutes.ymparistoministerion_asetus_rakentamis,
  Statutes.kaivannaisjatteista,
  Statutes.mekaanisesti_kierratetyn_uusiomuoviraa,
  Statutes.etelamantereen_ymparistonsuojelusta,
  Statutes.ymparistolupamenettelyasetus,
  Statutes.orgaanisia_liuottimia_kayttavien,
  Statutes.ymparistoministerion_asetus_rakentamis_2025,
  Statutes.ymparistoministerion_asetus_rakennuste_2020,
  Statutes.ymparistoministerion_asetus_rakennuste_2019,
  Statutes.ymparistoministerion_asetus_pohjaraken,
  Statutes.ymparistoministerion_asetus_rakennustu,
  Statutes.maastoliikenneasetus,
  Statutes.ymparistoministerion_asetus_rakennukse_2026,
  Statutes.kerayspaperin_erilliskerayksesta_kierr,
  Statutes.muovituotteista
]

/-- Laki asuntosäästöjärjestelmästä (339/2025) 3 §: New 2025 Home Savings System requires
    at least 20 monthly deposits into the home savings account. -/
def homeSavings2025DepositsMet (monthlyDepositsMade : Nat) : Bool :=
  decide (monthlyDepositsMade ≥ 20)

/-- Laki asuntolainan valtiontakauksesta (340/2025) 6 §: State guarantee covers up to 20%
    of remaining mortgage principal within an 85% purchase-price LTV ceiling. -/
def mortgageGuarantee2025MaxPrincipalCents (remainingPrincipalCents purchasePriceCents : NatCents) : NatCents :=
  min ((remainingPrincipalCents * 20) / 100) ((purchasePriceCents * 85) / 100)

/-- Laki asunto-osakeyhtiöiden perusparannuslainojen valtiontakauksesta (941/2014) 6 §:
    Guaranteed housing-company renovation loan may not exceed 70% of reasonable renovation costs. -/
def housingCoRenovationGuaranteeCapCents (reasonableRenovationCostCents : NatCents) : NatCents :=
  (reasonableRenovationCostCents * 70) / 100

/-- Laki vuokra-asuntojen korkotukilainalla rahoitetuista osaomistusasunnoista (232/2002) 4 §:
    Initial minority part-ownership share may be at most 20% (2000 bps). -/
def partOwnershipInitialShareValid (shareBps : Nat) : Bool :=
  decide (shareBps ≤ 2_000)

theorem ym_rules_and_registry :
    ymparistoministerioStatutes.length = 107 ∧
    homeSavings2025DepositsMet 20 = true ∧
    homeSavings2025DepositsMet 19 = false ∧
    mortgageGuarantee2025MaxPrincipalCents 20_000_000 25_000_000 = 4_000_000 ∧
    housingCoRenovationGuaranteeCapCents 10_000_000 = 7_000_000 ∧
    partOwnershipInitialShareValid 2_000 = true := by
  decide

end FinnishLaw.Ministries.Ymparistoministerio
