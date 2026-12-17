import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of Social Affairs & Health Consolidated Index Expansion (108 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 108 live consolidated statutes):
- Valtioneuvoston asetus Maailman terveysjärjestön kansainväliseen terveyssäännöstöön (2005) tehdyistä muutoksista (1039/2023): `/akn/fi/act/statute-consolidated/2023/1039/fin@`
- Valtioneuvoston asetus sosiaaliturvasta Japanin kanssa tehdystä sopimuksesta (26/2022): `/akn/fi/act/statute-consolidated/2022/26/fin@`
- Sosiaali- ja terveysministeriön asetus yrittäjän työeläkevakuutusmaksuprosenteista ja maatalousyrittäjän työeläkevakuutusmaksun perusprosenteista vuonna 2022 (938/2021): `/akn/fi/act/statute-consolidated/2021/938/fin@`
- Sosiaali- ja terveysministeriön asetus työntekijän eläkelain mukaisen työnantajakohtaisen vakuutuskannan, vastuun ja vakuutustoiminnan luovuttamisessa siirrettävästä vakavaraisuuspääomasta (176/2021): `/akn/fi/act/statute-consolidated/2021/176/fin@`
- Sosiaali- ja terveysministeriön asetus eläkelaitoksen, lisäeläkelaitoksen ja vakuutuskassan tilinpäätöksestä (1196/2021): `/akn/fi/act/statute-consolidated/2021/1196/fin@`
- Sosiaali- ja terveysministeriön asetus eläkelaitoksen, lisäeläkelaitoksen ja vakuutuskassan toimintasuunnitelmasta (1195/2021): `/akn/fi/act/statute-consolidated/2021/1195/fin@`
- Sosiaali- ja terveysministeriön asetus työntekijän työeläkevakuutusmaksuprosenteista vuonna 2022 (937/2021): `/akn/fi/act/statute-consolidated/2021/937/fin@`
- Sosiaali- ja terveysministeriön asetus sosiaalihuollon ammattihenkilöiden yliopistollisen erikoistumiskoulutuksen korvauksen perusteista vuonna 2021 (700/2021): `/akn/fi/act/statute-consolidated/2021/700/fin@`
-/

namespace FinnishLaw.Archive.SosiaaliJaTerveysministerioArkisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (108 statutes). -/
def sosiaaliJaTerveysministerioArkistoStatutes : List StatuteId := [
  Statutes.maailman_terveysjarjeston_kansainval_2023,
  Statutes.sosiaaliturvasta_japanin_kanssa,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2021,
  Statutes.tyontekijan_elakelain_mukaisen_2021_176,
  Statutes.elakelaitoksen_lisaelakelaitoksen_va,
  Statutes.elakelaitoksen_lisaelakelaitoksen_va_2021,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2021,
  Statutes.sosiaalihuollon_ammattihenkiloiden_y_2021,
  Statutes.sosiaaliturvasta_japanin_kanssa_2021,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2021,
  Statutes.biologisten_tekijoiden_luokituksesta,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2020,
  Statutes.tyontekijan_elakelain_mukaisen_2020,
  Statutes.tyontekijan_elakelain_mukaisen_2020_656,
  Statutes.tyontekijan_elakelain_mukaisen_2020_426,
  Statutes.tyontekijan_elakelain_mukaisen_2020_941,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2020,
  Statutes.kansainvalisen_rokoteinstituutin_per,
  Statutes.sosiaalihuollon_ammattihenkiloiden_y_2020,
  Statutes.kansainvalisen_rokoteinstituutin_per_2020,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2020,
  Statutes.tyontekijan_elakelain_ssa_2020,
  Statutes.palkkakertoimesta_vuodelle_2020,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2019,
  Statutes.tyontekijan_elakelain_mukaisen_2019,
  Statutes.tyontekijan_elakelain_mukaisen_2019_749,
  Statutes.tyontekijan_elakelain_mukaisen_2019_980,
  Statutes.tyontekijan_elakelain_mukaisen_2019_280,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2019,
  Statutes.sosiaalihuollon_ammattihenkiloiden_y_2019,
  Statutes.tyontekijan_elakelain_ssa_2019,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2019,
  Statutes.palkkakertoimesta_vuodelle_2019,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2018,
  Statutes.tyontekijan_elakelain_mukaisen_2018_1084,
  Statutes.tyontekijan_elakelain_mukaisen_2018_774,
  Statutes.tyontekijan_elakelain_mukaisen_2018_168,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2018,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2018,
  Statutes.tyontekijan_elakelain_ssa_2018,
  Statutes.palkkakertoimesta_vuodelle_2018,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2017,
  Statutes.tyontekijan_elakelain_mukaisen_2017,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2017,
  Statutes.tyontekijan_elakelain_mukaisen_2017_342,
  Statutes.tyontekijan_elakelain_mukaisen_2017_162,
  Statutes.tyontekijan_elakelain_mukaisen_2017_839,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2017,
  Statutes.sosiaaliturvasta_kiinan_kansantasava,
  Statutes.sosiaaliturvasta_korean_tasavallan,
  Statutes.elinaikakertoimesta_vuodelle,
  Statutes.palkkakertoimesta_vuodelle_2017,
  Statutes.kansanelakkeen_muiden_etuuksien_2017,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2016,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2016,
  Statutes.tyontekijan_elakelain_mukaisen_2016,
  Statutes.tyontekijan_elakelain_mukaisen_2016_810,
  Statutes.tyontekijan_elakelain_mukaisen_2016_159,
  Statutes.tyontekijan_elakelain_mukaisen_2016_434,
  Statutes.hyvinvoinnin_terveyden_karkihankkeil,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2016,
  Statutes.tyotapaturma_ammattitautilain_n_2016,
  Statutes.sosiaaliturvasta_korean_tasavallan_2016,
  Statutes.elinaikakertoimesta_vuodelle_2016,
  Statutes.palkkakertoimesta_vuodelle_2016,
  Statutes.tyontekijan_elakelain_mukaisen_2015,
  Statutes.tyontekijan_elakelain_mukaisen_2015_1132,
  Statutes.tyontekijan_elakelain_mukaisen_2015_704,
  Statutes.tyontekijan_elakelain_mukaisen_2015_223,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2015,
  Statutes.sosiaaliturvasta_kiinan_kanssa,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2015,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2015,
  Statutes.elinaikakertoimesta_vuodelle_2015,
  Statutes.tyontekijan_elakelain_mukaisen_2014,
  Statutes.tyontekijan_elakelain_mukaisen_2014_723,
  Statutes.tyontekijan_elakelain_mukaisen_2014_456,
  Statutes.tyontekijan_elakelain_mukaisen_2014_217,
  Statutes.yrittajan_elakelain_ssa_2014,
  Statutes.sosiaaliturvasta_intian_kanssa,
  Statutes.pohjoismaisen_sosiaaliturvasopimukse,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2014,
  Statutes.elakkeiden_muiden_etuuksien,
  Statutes.tyontekijan_elakelain_mukaisen_2013,
  Statutes.tyontekijan_elakelain_mukaisen_2013_405,
  Statutes.tyontekijan_elakelain_mukaisen_2013_205,
  Statutes.tyontekijan_elakelain_mukaisen_2013_664,
  Statutes.pohjoismaisen_sosiaaliturvasopimukse_2013,
  Statutes.yrittajan_elakelain_ssa_2013,
  Statutes.tyoturvallisuutta_kemikaaleja_kaytet,
  Statutes.sosiaaliturvasta_intian_kanssa_2013,
  Statutes.tyontekijan_elakelain_ssa_2013_818,
  Statutes.turkistuottajille_jarjestettavien_lo_2013,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2013,
  Statutes.tyontekijan_elakelain_ssa_2013_796,
  Statutes.tyontekijan_elakelain_ssa_2013_723,
  Statutes.vuoden_laakevahinkokorvausten_ositta,
  Statutes.poronhoitajien_sijaisavusta_vuonna,
  Statutes.tyontekijan_elakelain_mukaisen_2012_738,
  Statutes.tyontekijan_elakelain_mukaisen_2012_136,
  Statutes.tyontekijan_elakelain_mukaisen_2012_331,
  Statutes.asumistuen_maaraytymisperusteista_vu,
  Statutes.tyontekijan_elakelain_ssa_2012,
  Statutes.turkistuottajille_jarjestettavien_lo_2012,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2012,
  Statutes.tyontekijan_elakelain_ssa_2012_583,
  Statutes.tyontekijan_elakelain_ssa_2012_632,
  Statutes.tyontekijan_elakelain_ssa_2012_582
]

/-- Authoritative Finlex entry-into-force dates for flagship STM health & pension decrees:
    - WHO International Health Regulations (2005) Amendments Decree (1039/2023): 31.5.2024
    - Finland–Japan Social Security Agreement Decree (26/2022): 1.2.2022
    - 2022 YEL & MYEL Pension Rates Decree (938/2021): 1.1.2022
    - Pension Institution Financial Statements Decree (1196/2021): 1.1.2022 -/
inductive STMArchiveInstrument where
  | whoIHR2023
  | japanSocialSecurity2022
  | yelMyelRates2022
  | pensionAccounts2021
  deriving DecidableEq, Repr

def stmArchiveStatute : STMArchiveInstrument → StatuteId
  | .whoIHR2023 => Statutes.maailman_terveysjarjeston_kansainval_2023
  | .japanSocialSecurity2022 => Statutes.sosiaaliturvasta_japanin_kanssa
  | .yelMyelRates2022 => Statutes.yrittajan_tyoelakevakuutusmaksuprose_2021
  | .pensionAccounts2021 => Statutes.elakelaitoksen_lisaelakelaitoksen_va

def stmArchiveEntryDate : STMArchiveInstrument → Date
  | .whoIHR2023 => { year := 2024, month := 5, day := 31 }
  | .japanSocialSecurity2022 => { year := 2022, month := 2, day := 1 }
  | .yelMyelRates2022 => { year := 2022, month := 1, day := 1 }
  | .pensionAccounts2021 => { year := 2022, month := 1, day := 1 }

def isSTMArchiveInForceOn (inst : STMArchiveInstrument) (d : Date) : Bool :=
  decide (stmArchiveEntryDate inst ≤ d)

theorem stm_arkisto_rules_and_registry :
    sosiaaliJaTerveysministerioArkistoStatutes.length = 108 ∧
    (stmArchiveStatute .whoIHR2023).sdkNumber = "1039" ∧
    isSTMArchiveInForceOn .whoIHR2023 { year := 2024, month := 5, day := 31 } = true ∧
    isSTMArchiveInForceOn .whoIHR2023 { year := 2024, month := 5, day := 30 } = false ∧
    isSTMArchiveInForceOn .japanSocialSecurity2022 { year := 2022, month := 2, day := 1 } = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Archive.SosiaaliJaTerveysministerioArkisto
