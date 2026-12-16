import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of Finance Regulations & Decrees Expansion (217 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 217 live consolidated statutes):
- Valtioneuvoston asetus valtion eläkelautakunnasta (817/2004): `/akn/fi/act/statute-consolidated/2004/817/fin@`
- Valtioneuvoston asetus Valtion taloudellisesta tutkimuskeskuksesta (1152/2002): `/akn/fi/act/statute-consolidated/2002/1152/fin@20250298`
- Asetus eräiden valtion rahasaamisten maksuunpanosta, kannosta ja tilittämisestä (559/1967): `/akn/fi/act/statute-consolidated/1967/559/fin@`
- Nimikirja-asetus (1322/1989): `/akn/fi/act/statute-consolidated/1989/1322/fin@20000612`
- Asetus valtion virka-ansiomerkistä (166/1961): `/akn/fi/act/statute-consolidated/1961/166/fin@20200765`
- Metalliraha-asetus (676/1991): `/akn/fi/act/statute-consolidated/1991/676/fin@`
- Valtioneuvoston asetus valtion lainanannosta sekä valtiontakauksesta ja valtiontakuusta (450/1988): `/akn/fi/act/statute-consolidated/1988/450/fin@20011253`
- Asetus eräiden eläkkeiden myöntämisestä ja maksamisesta (415/1971): `/akn/fi/act/statute-consolidated/1971/415/fin@19911428`
-/

namespace FinnishLaw.Regulations.ValtiovarainministerioSaadokset

open FinnishLaw.Core

private def valtiovarainministerioSaadoksetStatutesPartA : List StatuteId := [
  Statutes.elakelautakunnasta,
  Statutes.taloudellisesta_tutkimuskeskuksesta_2002,
  Statutes.rahasaamisten_maksuunpanosta_kannost,
  Statutes.nimikirja,
  Statutes.virka_ansiomerkista,
  Statutes.metalliraha,
  Statutes.lainanannosta_valtiontakauksesta_val,
  Statutes.elakkeiden_myontamisesta_maksamisest,
  Statutes.tuloveroasetus,
  Statutes.maksuperusteasetus,
  Statutes.ahvenanmaan_juhlarahasta,
  Statutes.vuonna_pidettavien_jaakiekkoilun,
  Statutes.kuvataiteen_juhlarahasta,
  Statutes.sotainvalidien_juhlarahasta,
  Statutes.lahdessa_vuonna_pidettavien,
  Statutes.yleishyodyllisten_yhteisojen_veronhu,
  Statutes.oikeudesta_luovuttaa_maaomaisuutta,
  Statutes.verohallinnon_paatos_yleisesta,
  Statutes.verohallinnon_tyojarjestys,
  Statutes.verohallinnon_tyojarjestys_2025,
  Statutes.tullin_tyojarjestys,
  Statutes.lupa_valvontaviraston_tyojarjestys,
  Statutes.verohallinnon_paatos_vuodelta,
  Statutes.verohallinnon_paatos_vuodelta_2025,
  Statutes.verohallinnon_paatos_vuodelta_2024,
  Statutes.verohallinnon_paatos_vuodelta_2023,
  Statutes.verohallinnon_paatos_vuodelta_2022,
  Statutes.verohallinnon_paatos_veroilmoitukses,
  Statutes.verohallinnon_paatos_ennakonpidatyks,
  Statutes.verohallinnon_paatos_ennakonpidatyks_2026,
  Statutes.verohallinnon_paatos_yhteison,
  Statutes.verohallinnon_paatos_verovapaista,
  Statutes.verohallinnon_paatos_verovapaista_2025,
  Statutes.verohallinnon_paatos_verovapaista_2024,
  Statutes.verohallinnon_paatos_verovapaista_2023,
  Statutes.verohallinnon_paatos_verovapaista_2022,
  Statutes.verohallinnon_paatos_verovelvollisen,
  Statutes.verohallinnon_paatos_verovapaista_2020,
  Statutes.verohallinnon_paatos_verovapaista_2019,
  Statutes.verohallinnon_paatos_verovapaista_2017,
  Statutes.verohallinnon_paatos_verovapaista_2015,
  Statutes.verohallinnon_paatos_verovapaista_2012,
  Statutes.verohallinnon_paatos_verovapaista_2009,
  Statutes.verohallinnon_paatos_verovapaista_2008,
  Statutes.verohallinnon_paatos_yhteisoon,
  Statutes.verohallinnon_paatos_veroilmoituksen,
  Statutes.verohallinnon_paatos_verovelvollisen_2021,
  Statutes.verohallinnon_paatos_valittajan,
  Statutes.verohallinnon_paatos_hakemuksessa,
  Statutes.verohallinnon_paatos_valmisteverovel,
  Statutes.verohallinnon_paatos_hakemuksessa_2020,
  Statutes.verohallinnon_paatos_ajoneuvon,
  Statutes.verohallinnon_paatos_muistiinpanovel,
  Statutes.verohallinnon_paatos_tyonantajan,
  Statutes.verohallinnon_paatos_varainsiirtover,
  Statutes.verohallinnon_paatos_maksujarjestely,
  Statutes.verohallinnon_paatos_yhteisokoron,
  Statutes.valtiovarainministerion_paatos_kiinn,
  Statutes.verohallinnon_paatos_sivullisen,
  Statutes.verohallinnon_paatos_rekisteroinniss,
  Statutes.verohallinnon_paatos_rakennusmaan,
  Statutes.verohallinnon_paatos_maksujen,
  Statutes.verohallinnon_paatos_rakennusmaan_2025,
  Statutes.verohallinnon_paatos_rakennusmaan_2024,
  Statutes.verohallinnon_paatos_autoveroilmoitu,
  Statutes.verohallinnon_paatos_hakemuksessa_2023,
  Statutes.verohallinnon_paatos_vientipalautuks,
  Statutes.verohallinnon_paatos_oma,
  Statutes.verohallinnon_paatos_rakennusmaan_2023,
  Statutes.verohallinnon_paatos_luonnollisen,
  Statutes.verohallinnon_paatos_rakennusmaan_2022,
  Statutes.verohallinnon_paatos_ajoneuvon_2020,
  Statutes.verohallinnon_paatos_rakennusmaan_2020,
  Statutes.verohallinnon_paatos_hakemuksessa_2020_981,
  Statutes.verohallinnon_paatos_perinto,
  Statutes.verohallinnon_paatos_yhteison_2018,
  Statutes.verohallinnon_paatos_rakennusmaan_2016,
  Statutes.verohallinnon_paatos_rakentamiseen,
  Statutes.verohallinnon_paatos_ajoneuvon_2020_978,
  Statutes.verohallinnon_paatos_maaraaikaisen,
  Statutes.verohallinnon_paatos_autoveroilmoitu_2020,
  Statutes.verohallinnon_paatos_matkakuluvahenn,
  Statutes.yleishyodyllisten_yhteisojen_verovap,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2026,
  Statutes.asuntoyhteisoluottoja_rajoituksista,
  Statutes.verohallinnon_paatos_kulutukseen,
  Statutes.yhteisesta_asiakaspalvelutoiminnasta,
  Statutes.verohallinnon_paatos_suurten,
  Statutes.verohallinnon_paatos_matkakuluvahenn_2025,
  Statutes.elpymis_palautumistukivalineesta_ann_2025,
  Statutes.verohallinnon_paatos_valmisteverotuk,
  Statutes.verohallinnon_suoritteiden_maksullis,
  Statutes.luottolaitosten_sijoituspalveluyrity_2024,
  Statutes.verohallinnon_paatos_matkakuluvahenn_2024,
  Statutes.verohallinnon_paatos_korkoajan,
  Statutes.verohallinnon_paatos_vuonna,
  Statutes.verohallinnon_paatos_matkakuluvahenn_2023,
  Statutes.verohallinnon_paatos_maatalouden,
  Statutes.verohallinnon_paatos_vuonna_2022,
  Statutes.hyvinvointialueen_taloutta_koskevien,
  Statutes.elpymis_palautumissuunnitelman_toime,
  Statutes.viranomaisten_vahimmaisaukiolosta,
  Statutes.verohallinnon_paatos_matkakuluvahenn_2022,
  Statutes.verohallinnon_paatos_matkakuluvahenn_2021,
  Statutes.verohallinnon_paatos_vuonna_2021,
  Statutes.verohallinnon_paatos_veroilmoitukses_2020,
  Statutes.verohallinnon_paatos_itse,
  Statutes.verohallinnon_paatos_ajoneuvon_2020_1006
]

private def valtiovarainministerioSaadoksetStatutesPartB : List StatuteId := [
  Statutes.kunnan_taloutta_koskevien,
  Statutes.autoverotuksen_verotarkastuksesta,
  Statutes.virkamieseettisesta_neuvottelukunnas,
  Statutes.osakkeen_liikkeeseenlaskijan_palkits,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2018,
  Statutes.luottolaitoksen_sijoituspalveluyrity_2018,
  Statutes.verohallinnon_paatos_veron,
  Statutes.verohallinnon_paatos_myyntitarkoituk,
  Statutes.verovuoden_jaannosveron_erapaivista,
  Statutes.elakkeiden_maksamiseen_tarvittavien,
  Statutes.yhteispalvelun_neuvottelukunnasta,
  Statutes.verohallinnon_paatos_korkotulon,
  Statutes.verohallinnon_paatos_verotuksen,
  Statutes.rahoitus_vakuutusryhmittyman_vakavar,
  Statutes.verohallinnon_paatos_fatca,
  Statutes.verohallinnon_paatos_sijoitustoiminn,
  Statutes.valtiovarainministerion_paatos_yhtei,
  Statutes.verojen_lykkayksen_ehdoista,
  Statutes.senaatti_kiinteistoista_puolustuskii,
  Statutes.verohallinnon_virkamiehilta_vaaditta,
  Statutes.verohallinnon_paatos_verotuksen_2009,
  Statutes.korkotulon_lahdeverosta,
  Statutes.verontilityksesta,
  Statutes.verohallinnon_paatos_pellon,
  Statutes.verohallinnon_paatos_pellon_2025,
  Statutes.verohallinnon_paatos_ennakonpidatysv,
  Statutes.verohallinnon_paatos_pellon_2024,
  Statutes.seikoista_jotka_on,
  Statutes.verohallinnon_paatos_pellon_2023,
  Statutes.verohallinnon_paatos_kansainvalista,
  Statutes.verohallinnon_paatos_ajoneuvon_2022,
  Statutes.yksittaisten_kuntien_verovuoden,
  Statutes.verohallinnon_paatos_pellon_2022,
  Statutes.verohallinnon_paatos_verokauden,
  Statutes.verohallinnon_paatos_autoverotuksen,
  Statutes.verohallinnon_paatos_oma_2020,
  Statutes.verohallinnon_paatos_raportoitavia,
  Statutes.verohallinnon_paatos_pellon_2020,
  Statutes.verohallinnon_paatos_palautuksen,
  Statutes.verohallinnon_paatos_palautusten,
  Statutes.verohallinnon_paatos_arvonlisaverola,
  Statutes.verohallinnon_paatos_verotuksen_2017,
  Statutes.tullin_voimankayttovalineista_tullim,
  Statutes.rahanpesun_terrorismin_rahoittamisen_2017,
  Statutes.verohallinnon_paatos_autoveron,
  Statutes.verohallinnon_paatos_toiseen,
  Statutes.verohallinnon_paatos_yhteison_2016,
  Statutes.verohallinnon_paatos_rekisteroityjen,
  Statutes.verohallinnon_paatos_tiedoista,
  Statutes.luottolaitoksen_sijoituspalveluyrity_2014_1286,
  Statutes.luottolaitoksen_sijoituspalveluyrity_2014_699,
  Statutes.kuntarakenneuudistukseen_liittyvaa_s,
  Statutes.verohallinnon_paatos_pidennettyjen,
  Statutes.toimivaltaisista_viranomaisista_jase,
  Statutes.lainojen_saamisten_hoidon,
  Statutes.toimivaltaisista_viranomaisista_jase_2007,
  Statutes.valtiovarainministerion_paatos_raken,
  Statutes.valtiovarainministerion_paatos_ilmoi,
  Statutes.palvelukseen_tyosopimussuhteeseen_ul,
  Statutes.valtiovarainministerion_paatos_maaha,
  Statutes.postipankki_oy_n,
  Statutes.valtiovarainministerion_paatos_jean,
  Statutes.valtiovarainministerion_paatos_yhdis,
  Statutes.valtiovarainministerion_paatos_vuode,
  Statutes.elakejarjestelman_piiriin_kuuluvien,
  Statutes.suhdannetalletusten_suorittamisesta,
  Statutes.metsalannoitteista_suoritettavan_lan,
  Statutes.maksuvapautusasetus,
  Statutes.toimenpiteista_henkilostovoimavaroje,
  Statutes.rakennushallinnon_rakennuspiireista,
  Statutes.ratkaisuvallan_siirtamisesta_eraissa,
  Statutes.virantoimituksesta_tyotehtavasta_aih,
  Statutes.elakelain_voimaanpanolain,
  Statutes.verohallinnon_paatos_alkoholi,
  Statutes.virkamatkoilla_sattuneiden_vahinkoje,
  Statutes.porotaloudesta_saatujen_tulojen,
  Statutes.verohallinnon_paatos_kunnallisveron,
  Statutes.verohallinnon_paatos_metsan,
  Statutes.peruskoron_vahvistamisesta,
  Statutes.verohallinnon_paatos_yksityisten,
  Statutes.positiivisesta_luottotietorekisteris,
  Statutes.peruskoron_vahvistamisesta_2026,
  Statutes.verohallinnon_paatos_kaivosmineraali,
  Statutes.verohallinnon_paatos_tyohuonevahenny,
  Statutes.verohallinnon_paatos_yksityisten_2025,
  Statutes.peruskoron_vahvistamisesta_2025,
  Statutes.peruskoron_vahvistamisesta_2025_1169,
  Statutes.verohallinnon_paatos_metsan_2025,
  Statutes.verohallinnon_paatos_kaivosmineraali_2025,
  Statutes.porotaloudesta_saatujen_tulojen_2025,
  Statutes.positiivisesta_luottotietorekisteris_2025,
  Statutes.yhteistoiminnasta_virastoissa_laitok,
  Statutes.tyonantajan_henkiloston_valisesta,
  Statutes.yksittaisten_kuntien_verovuoden_2025,
  Statutes.jalleenrakennus_kehityspankin_ebrd,
  Statutes.porotaloudesta_saatujen_tulojen_2024,
  Statutes.yksittaisten_kuntien_verovuoden_2024,
  Statutes.verohallinnon_paatos_metsan_2024,
  Statutes.verohallinnon_paatos_kaivosmineraali_2024,
  Statutes.peruskoron_vahvistamisesta_2024,
  Statutes.verohallinnon_paatos_yksityisten_2024,
  Statutes.peruskoron_vahvistamisesta_2024_296,
  Statutes.yksittaisten_kuntien_verovuoden_2023,
  Statutes.verohallinnon_paatos_kunnallisveron_2023,
  Statutes.peruskoron_vahvistamisesta_2023,
  Statutes.virkamatkoilla_sattuneiden_vahinkoje_2023,
  Statutes.hyvityssakkojen_enimmaismaarista,
  Statutes.porotaloudesta_saatujen_tulojen_2023,
  Statutes.verohallinnon_paatos_metsan_2023
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (217 statutes). -/
def valtiovarainministerioSaadoksetStatutes : List StatuteId :=
  valtiovarainministerioSaadoksetStatutesPartA ++ valtiovarainministerioSaadoksetStatutesPartB

/-- Valtion maksuperusteasetus (211/1992) 3 & 5 §:
    State fee invoice is payable within 14 days of service (postal service deemed on day 7);
    payment extension normally ≤ 12 months with interest equal to Korkolaki 12 § reference rate + 3 pp (300 bps). -/
def stateFeePaymentWindowDays : Nat := 14
def stateFeePostalServiceDeemedDays : Nat := 7

def stateFeeExtensionRateBps (referenceRateBps : Nat) : Nat :=
  referenceRateBps + 300

def stateFeePaymentExtensionNormal (months : Nat) : Bool :=
  decide (months ≤ 12)

/-- Valtioneuvoston asetus valtion lainanannosta sekä valtiontakauksesta ja valtiontakuusta
    (450/1988) 2 & 5 §: Minimum state loan is 1,700 €; recalled loan bears additional interest
    equal to 16 % (1,600 bps) minus the contractual loan rate. -/
def stateLoanMeetsMinimum (loanAmount : NatCents) : Bool :=
  decide (loanAmount ≥ euros 1700)

def stateLoanRecallAdditionalInterestBps (contractRateBps : Nat) : Nat :=
  1600 - contractRateBps

/-- Asetus valtion virka-ansiomerkistä (166/1961) 3–4 §:
    State Civil Service Medal (33 × 30 mm) requires ≥ 30 years of state service, of which at
    most 5 years may be non-civil-servant employment. -/
def stateServiceMedalEligible (totalStateYears nonCivilServantYears : Nat) : Bool :=
  decide (totalStateYears ≥ 30 ∧ nonCivilServantYears ≤ 5)

/-- Tuloveroasetus (1551/1992) 2 & 4 §:
    TVL 57 § donation recipient designation is granted for ≤ 5 years; the Donation Tax Exemption
    Board has 5 members (Chair + 4 other members). -/
def tvl57DonationDesignationTermValid (years : Nat) : Bool :=
  decide (years ≤ 5)

def donationExemptionBoardTotalMembers : Nat := 5

theorem vm_saadokset_rules_and_registry (refBps : Nat) :
    valtiovarainministerioSaadoksetStatutes.length = 217 ∧
    stateFeeExtensionRateBps refBps = refBps + 300 ∧
    stateFeePaymentWindowDays = 14 ∧
    stateFeePostalServiceDeemedDays = 7 ∧
    stateFeePaymentExtensionNormal 12 = true ∧
    stateLoanMeetsMinimum (euros 1700) = true ∧
    stateLoanMeetsMinimum (euros 1699) = false ∧
    stateLoanRecallAdditionalInterestBps 400 = 1200 ∧
    stateServiceMedalEligible 30 5 = true ∧
    stateServiceMedalEligible 30 6 = false ∧
    tvl57DonationDesignationTermValid 5 = true ∧
    donationExemptionBoardTotalMembers = 5 := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  simp only [valtiovarainministerioSaadoksetStatutes, List.length_append]
  rfl

end FinnishLaw.Regulations.ValtiovarainministerioSaadokset
