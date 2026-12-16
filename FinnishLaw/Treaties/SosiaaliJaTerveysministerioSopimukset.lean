import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of Social Affairs & Health Rates & Treaties Expansion (134 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 134 live consolidated statutes):
- Sosiaali- ja terveysministeriön asetus palkkakertoimesta vuodelle 2024 (981/2023): `/akn/fi/act/statute-consolidated/2023/981/fin@`
- Sosiaali- ja terveysministeriön asetus työntekijän työeläkevakuutusmaksuprosenteista vuonna 2024 (1008/2023): `/akn/fi/act/statute-consolidated/2023/1008/fin@`
- Sosiaali- ja terveysministeriön asetus työeläkeindeksistä vuodelle 2024 (982/2023): `/akn/fi/act/statute-consolidated/2023/982/fin@`
- Sosiaali- ja terveysministeriön asetus sairaanhoitajan rajatun lääkkeenmääräämisoikeuden edellytyksenä olevan koulutuksen korvauksen suuruudesta vuonna 2022 (422/2022): `/akn/fi/act/statute-consolidated/2022/422/fin@`
- Sosiaali- ja terveysministeriön asetus Terveyden ja hyvinvoinnin laitoksen laaturekistereistä (801/2022): `/akn/fi/act/statute-consolidated/2022/801/fin@`
- Sosiaali- ja terveysministeriön asetus sotilasvammalain 18 §:n 2 momentissa tarkoitetun tulorajan tarkistamisesta (1074/2022): `/akn/fi/act/statute-consolidated/2022/1074/fin@`
- Sosiaali- ja terveysministeriön asetus työntekijän eläkelain mukaisen työnantajakohtaisen vakuutuskannan luovuttamisessa siirrettävästä vakavaraisuuspääomasta (174/2022): `/akn/fi/act/statute-consolidated/2022/174/fin@`
- Sosiaali- ja terveysministeriön asetus työeläkeindeksistä vuodelle 2023 (866/2022): `/akn/fi/act/statute-consolidated/2022/866/fin@`
-/

namespace FinnishLaw.Treaties.SosiaaliJaTerveysministerioSopimukset

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioSopimuksetStatutesPartA : List StatuteId := [
  Statutes.palkkakertoimesta_vuodelle_2023,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2023,
  Statutes.tyoelakeindeksista_vuodelle_2023,
  Statutes.sairaanhoitajan_rajatun_laakkeenmaar_2022,
  Statutes.terveyden_hyvinvoinnin_laitoksen_2022,
  Statutes.sotilasvammalain_n_momentissa,
  Statutes.tyontekijan_elakelain_mukaisen,
  Statutes.tyoelakeindeksista_vuodelle_2022,
  Statutes.sosiaali_terveydenhuollon_yhteistyoa,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2022,
  Statutes.tyontekijan_elakelain_ssa_2022,
  Statutes.elakesaation_vastuuvelan_laskuperust,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2022,
  Statutes.palkkakertoimesta_vuodelle_2022,
  Statutes.elakekassan_laskuperusteista_yhteise,
  Statutes.tyontekijan_elakelain_ssa_2021,
  Statutes.sairaanhoitajan_rajatun_laakkeenmaar_2021,
  Statutes.tyoelakeindeksista_vuodelle_2021,
  Statutes.tyontekijan_elakelain_mukaisen_2021,
  Statutes.tyontekijan_elakelain_mukaisen_2021_484,
  Statutes.sairaanhoitajan_rajatun_laakkeenmaar_2020,
  Statutes.tyoelakeindeksista_vuodelle_2020,
  Statutes.tyoelakeindeksista_vuodelle_2019,
  Statutes.osakesijoitusten_vuosituottoprosenti,
  Statutes.sairaanhoitajan_rajatun_laakkeenmaar_2019,
  Statutes.tyontekijan_elakelain_mukaisen_2018,
  Statutes.vakuutettujen_tyoansioiden_huomioon,
  Statutes.tyoelakeindeksista_vuodelle_2018,
  Statutes.tyottomyysvakuutusmaksujen_eraantymi,
  Statutes.veikkaus_oy_lta,
  Statutes.tyoelakeindeksista_vuodelle_2017,
  Statutes.koulutusrahastosta_annetussa_laissa,
  Statutes.tyoelakeindeksista_vuodelle_2016,
  Statutes.tyosuojelun_edistamiseen_kaytettavan,
  Statutes.ammattitautiluettelosta,
  Statutes.tapaturma_asiain_korvauslautakunnan,
  Statutes.poikkeavan_laakekohtaisen_omavastuun,
  Statutes.palkkakertoimesta_vuodelle_2015,
  Statutes.tyoelakeindeksista_vuodelle_2015,
  Statutes.tyontekijan_elakelain_ssa_2014,
  Statutes.tyontekijan_elakelain_ssa_2014_945,
  Statutes.tyontekijan_elakelain_ssa_2014_929,
  Statutes.laivavaen_tyo_asuinymparistosta,
  Statutes.tyontekijan_elakelain_ssa_2013,
  Statutes.leikkuulaitteiden_markkinoille_saatt,
  Statutes.nuorille_tyontekijoille_vaarallisten,
  Statutes.nuorille_tyontekijoille_sopivien,
  Statutes.tyontekijan_elakelain_voimaanpanolai,
  Statutes.tyontekijan_elakelain_mukaisen_2012,
  Statutes.yrittajan_elakelain_ssa,
  Statutes.turkistuottajien_lomituspalveluista,
  Statutes.suurten_yleisotilaisuuksien_hygieeni,
  Statutes.vaarallisten_aineiden_seosten,
  Statutes.lakisaateista_elakevakuutustoimintaa,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p_2008,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p_2008_1027,
  Statutes.elakesaation_tyontekijan_elakelain,
  Statutes.tapaturmavakuutuslain_ssa_saadetyn,
  Statutes.tyontekijain_elakelain_mukaisen,
  Statutes.taiteilijoiden_erityisryhmiin_kuuluv,
  Statutes.tyontekijain_elakelain_ssa_2005,
  Statutes.tyontekijain_elakelain_b,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2005,
  Statutes.merimieselakekassan_perusteista_meri,
  Statutes.maatalousyrittajien_elakelain_ssa,
  Statutes.tyontekijain_elakelain_b_2005,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2005_1048
]

private def sosiaaliJaTerveysministerioSopimuksetStatutesPartB : List StatuteId := [
  Statutes.erityisperustein_korvattavista_laakk,
  Statutes.lyhytaikaisissa_tyosuhteissa_olevien_2005,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2004,
  Statutes.lapsilisan_maksupaivasta,
  Statutes.tyontekijain_elakelain_a,
  Statutes.asioista_joista_vakuutuslaitoksen,
  Statutes.sosiaali_terveysministerion_paatos_1999_977,
  Statutes.sosiaali_terveysministerion_paatos_1999_1287,
  Statutes.sosiaali_terveysministerion_paatos_1999_1161,
  Statutes.sosiaali_terveysministerion_paatos_1999_1320,
  Statutes.sosiaali_terveysministerion_paatos_1999_1286,
  Statutes.sosiaali_terveysministerion_paatos_1999_1319,
  Statutes.sosiaali_terveysministerion_paatos_1998_951,
  Statutes.sosiaali_terveysministerion_paatos_1996_1319,
  Statutes.sosiaali_terveysministerion_paatos_1996_1328,
  Statutes.sosiaali_terveysministerion_paatos_1993_889,
  Statutes.maatalousyrittajan_vuosiloman_pituud,
  Statutes.sosiaali_terveysministerion_paatos_1987,
  Statutes.tyoturvallisuudesta_kemikaaleja_kayt,
  Statutes.suuronnettomuuksien_torjunnasta_teol,
  Statutes.australian_kanssa_sosiaaliturvasta,
  Statutes.kansainvalisen_tyokonferenssin_hyvak,
  Statutes.maailman_terveysjarjeston_kansainval_2007,
  Statutes.viron_kanssa_tehdyn,
  Statutes.maasta_toiseen_ulottuvien_2005,
  Statutes.tupakoinnin_torjuntaa_koskevan_2005,
  Statutes.pohjoismaisesta_sosiaaliturvasta_teh,
  Statutes.luxemburgin_kanssa_sosiaaliturvasta_2002,
  Statutes.liettuan_kanssa_sosiaaliturvasta,
  Statutes.latvian_kanssa_sosiaaliturvasta,
  Statutes.pohjoismaisen_terveydenhuollon_puite,
  Statutes.suuronnettomuuksien_torjunnasta_teol_2012,
  Statutes.sateilyturvakeskuksen_suoritteista_p,
  Statutes.laakealan_turvallisuus_kehittamiskes_2025_1344,
  Statutes.kliinisia_laaketutkimuksia_maksullis,
  Statutes.terveyden_hyvinvoinnin_laitoksen_2025,
  Statutes.laakkeiden_hintalautakunnan_maksulli,
  Statutes.sosiaali_terveysministerion_maksulli,
  Statutes.vankiterveydenhuollon_yksikon_maksul,
  Statutes.sosiaali_terveysalan_tutkimus,
  Statutes.mielisairaaloiden_maksullisista_suor,
  Statutes.terveyden_hyvinvoinnin_laitoksen_2014,
  Statutes.tyontekijan_elakelain_mukaisen_2026,
  Statutes.tyontekijan_elakelain_mukaisen_2026_477,
  Statutes.tyontekijan_elakelain_mukaisen_2026_156,
  Statutes.tyontekijan_elakelain_mukaisen_2025,
  Statutes.tyontekijan_elakelain_mukaisen_2025_878,
  Statutes.tyontekijan_elakelain_mukaisen_2025_74,
  Statutes.tyontekijan_elakelain_mukaisen_2025_367,
  Statutes.tyontekijan_elakelain_mukaisen_2024,
  Statutes.tyontekijan_elakelain_mukaisen_2024_310,
  Statutes.tyontekijan_elakelain_mukaisen_2024_532,
  Statutes.tyontekijan_elakelain_mukaisen_2024_137,
  Statutes.tyontekijan_elakelain_mukaisen_2023,
  Statutes.tyontekijan_elakelain_mukaisen_2023_855,
  Statutes.tyontekijan_elakelain_mukaisen_2023_1105,
  Statutes.tyontekijan_elakelain_mukaisen_2023_352,
  Statutes.tyontekijan_elakelain_mukaisen_2022,
  Statutes.tyontekijan_elakelain_mukaisen_2022_909,
  Statutes.tyontekijan_elakelain_mukaisen_2022_385,
  Statutes.joukkovelkakirjalainojen_arvostamise,
  Statutes.maatalousyrittajien_tapaturmavakuutu,
  Statutes.sosiaali_terveysministerion_ilmoitus,
  Statutes.sosiaali_terveysministerion_ilmoitus_2026,
  Statutes.sosiaali_terveysministerion_ilmoitus_2025,
  Statutes.vakivallan_hairinnan_poistamisesta,
  Statutes.vakivallan_hairinnan_poistamisesta_2024
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (134 statutes). -/
def sosiaaliJaTerveysministerioSopimuksetStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioSopimuksetStatutesPartA ++ sosiaaliJaTerveysministerioSopimuksetStatutesPartB

/-- Sosiaali- ja terveysministeriön asetus työntekijän työeläkevakuutusmaksuprosenteista
    vuonna 2024 (1008/2023) 1 §: Employee TyEL contribution rate is 7.15 % (715 bps) standard
    and 8.65 % (865 bps) elevated (ages 53–62). -/
def employeeTyELRate2024Bps (isAge53To62 : Bool) : Nat :=
  if isAge53To62 then 865 else 715

/-- Sosiaali- ja terveysministeriön asetus yrittäjän työeläkevakuutusmaksuprosenteista vuonna 2023
    (882/2022) 1 §: YEL entrepreneur contribution rate is 24.10 % (2,410 bps) standard and
    25.60 % (2,560 bps) elevated (ages 53–62). -/
def entrepreneurYELRate2023Bps (isAge53To62 : Bool) : Nat :=
  if isAge53To62 then 2560 else 2410

/-- Sosiaali- ja terveysministeriön asetus sotilasvammalain 18 §:n 2 momentissa tarkoitetun
    tulorajan tarkistamisesta (1074/2022) 1 §: Full supplementary-annuity income cap is 6,675 €. -/
def militaryInjuryFullAnnuityIncomeCapCents : NatCents := euros 6675

/-- Sosiaali- ja terveysministeriön asetus vakavaraisuuspääomasta (174/2022) 1 §:
    Transferred solvency capital ratio on employer pension portfolio transfer is 35.6 % (3,560 bps). -/
def pensionPortfolioTransferSolvencyBps : Nat := 3560

/-- Sosiaali- ja terveysministeriön asetus sairaanhoitajan rajatun lääkkeenmääräämisoikeuden
    koulutuksen korvauksesta (422/2022) 1 §: Training reimbursement is 4,900 €. -/
def nursePrescribingTrainingReimbursementCents : NatCents := euros 4900

theorem stm_sopimukset_rules_and_registry :
    sosiaaliJaTerveysministerioSopimuksetStatutes.length = 134 ∧
    employeeTyELRate2024Bps false = 715 ∧
    employeeTyELRate2024Bps true = 865 ∧
    entrepreneurYELRate2023Bps false = 2410 ∧
    entrepreneurYELRate2023Bps true = 2560 ∧
    militaryInjuryFullAnnuityIncomeCapCents = euros 6675 ∧
    pensionPortfolioTransferSolvencyBps = 3560 ∧
    nursePrescribingTrainingReimbursementCents = euros 4900 := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  simp only [sosiaaliJaTerveysministerioSopimuksetStatutes, List.length_append]
  rfl

end FinnishLaw.Treaties.SosiaaliJaTerveysministerioSopimukset
