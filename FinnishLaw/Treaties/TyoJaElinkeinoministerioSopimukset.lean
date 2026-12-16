import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of Economic Affairs & Employment Orders & Treaties Expansion (56 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 56 live consolidated statutes):
- Valtioneuvoston asetus turvavarastointiohjelmasta vuosina 2023–2028 (938/2023): `/akn/fi/act/statute-consolidated/2023/938/fin@20260125`
- Valtioneuvoston asetus tehoreservin tarpeen määrittämisestä ja hankinnasta (146/2022): `/akn/fi/act/statute-consolidated/2022/146/fin@`
- Valtioneuvoston asetus valtionavustuksesta yritystoiminnan kehittämiseksi vuosina 2021–2028 annetun lain voimaantulosta (821/2021): `/akn/fi/act/statute-consolidated/2021/821/fin@`
- Valtioneuvoston asetus ravitsemisyritysten uudelleentyöllistämisen tukemisesta ja toiminnan rajoitusten hyvittämisestä annetun lain voimaantulosta (418/2020): `/akn/fi/act/statute-consolidated/2020/418/fin@`
- Valtioneuvoston asetus päästökaupan vakiintuneille laitoksille maksutta jaettavien päästöoikeuksien hakemisesta päästökauppakaudelle 2021–2030 (359/2019): `/akn/fi/act/statute-consolidated/2019/359/fin@`
- Valtioneuvoston asetus sähkökaupan keskitetyn tiedonvaihdon palvelujen käyttöönotosta (1073/2019): `/akn/fi/act/statute-consolidated/2019/1073/fin@`
- Valtioneuvoston asetus maa- ja metsätalouden sekä matkailun alaan kuuluvista kausiluonteista toimintaa sisältävistä toimialoista (966/2017): `/akn/fi/act/statute-consolidated/2017/966/fin@20250047`
- Työ- ja elinkeinoministeriön asetus yhdenvertaisuuslaissa tarkoitetun hyvityksen enimmäismäärän tarkistamisesta (161/2013): `/akn/fi/act/statute-consolidated/2013/161/fin@`
-/

namespace FinnishLaw.Treaties.TyoJaElinkeinoministerioSopimukset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (56 statutes). -/
def tyoJaElinkeinoministerioSopimuksetStatutes : List StatuteId := [
  Statutes.turvavarastointiohjelmasta_vuosina,
  Statutes.tehoreservin_tarpeen_maarittamisesta,
  Statutes.valtionavustuksesta_yritystoiminnan,
  Statutes.ravitsemisyritysten_uudelleentyollis,
  Statutes.paastokaupan_vakiintuneille_laitoksi,
  Statutes.sahkokaupan_keskitetyn_tiedonvaihdon,
  Statutes.maa_metsatalouden_matkailun,
  Statutes.yhdenvertaisuuslaissa_tarkoitetun_hy,
  Statutes.tilaajan_selvitysvelvollisuudesta_va_2013,
  Statutes.yrityskauppojen_ilmoitusvelvollisuud,
  Statutes.uusiutuvilla_energialahteilla_tuotet,
  Statutes.paastokauppalain_saannosten_voimaant,
  Statutes.tsekin_viron_latvian_2004,
  Statutes.yritystoiminnan_tukemisesta_lain,
  Statutes.energiamarkkinavirastosta_lain_voima,
  Statutes.yrityksiin_sovellettavien_kilpailusa,
  Statutes.kansainvalisen_tyojarjeston_hyvaksym,
  Statutes.merityota_koskevan_vuoden,
  Statutes.yhteistyosta_ydinenergian_rauhanomai,
  Statutes.teollismallien_kansainvalista_rekist,
  Statutes.latvian_valilla_raakaoljyn,
  Statutes.ariane_vega_sojuz,
  Statutes.eurooppapatenttien_myontamisesta_teh,
  Statutes.tanskan_valilla_raakaoljyn,
  Statutes.viron_valilla_raakaoljyn,
  Statutes.patenttilakisopimuksen_voimaansaatta,
  Statutes.norjan_valilla_tavaroiden_2006,
  Statutes.kansainvalisen_tyokonferenssin_hyvak_2004,
  Statutes.itavallan_belgian_tanskan,
  Statutes.kansainvalisen_tyokonferenssin_hyvak_2003,
  Statutes.kansainvalisen_tyokonferenssin_hyvak_2002,
  Statutes.jalometallituotteiden_tarkastuksesta,
  Statutes.norjan_ruotsin_valisen,
  Statutes.norjan_ruotsin_valilla,
  Statutes.venajan_federaation_valisen,
  Statutes.teollismallien_kansainvalista_rekist_2010,
  Statutes.tanskan_valilla_raakaoljyn_2007,
  Statutes.eurooppapatenttien_myontamisesta_teh_2005,
  Statutes.kansainvalisen_tyojarjeston_tyoturva,
  Statutes.energiaviraston_maksullisista_suorit,
  Statutes.patentti_rekisterihallituksen_maksul,
  Statutes.turvallisuus_kemikaaliviraston_maksu,
  Statutes.tyo_elinkeinoministerion_maksullisis,
  Statutes.ydinenergian_kayttoa_tyo,
  Statutes.ydinenergian_kayttoa_valtioneuvoston,
  Statutes.ydinlaitosten_ymparistovaikutusten_a,
  Statutes.ydinlaitosten_ymparistovaikutusten_a_2025,
  Statutes.ydinenergian_kayton_valvontaan_2025,
  Statutes.kilpailu_kuluttajaviraston_maksullis,
  Statutes.tyo_elinkeinoministerion_ilmoitus,
  Statutes.merityota_koskevan_yleissopimuksen,
  Statutes.nuorten_liikkuvuudesta_kanadan,
  Statutes.merityota_koskevan_yleissopimuksen_2024,
  Statutes.nuorten_liikkuvuudesta_kanadan_2024,
  Statutes.huoltovarmuuden_tavoitteista,
  Statutes.yhteisvastuutoimenpiteista_kaasun_to
]

/-- Valtioneuvoston asetus tehoreservin tarpeen määrittämisestä ja hankinnasta (146/2022) 2 §:
    Total-cost criterion carries an 85 % weight in power-reserve procurement tenders. -/
def powerReserveTenderCostWeightPct : Nat := 85

/-- Valtioneuvoston asetus tilaajan selvitysvelvollisuudesta annetun lain 9 §:ssä säädetyn
    laiminlyöntimaksun rahamäärän tarkistamisesta (951/2013) 1 §:
    Adjusted statutory contractor-liability negligence fee bounds: 1,702 € to 17,024 €. -/
def adjustedContractorNegligenceFeeInBounds (feeCents : NatCents) : Bool :=
  decide (euros 1702 ≤ feeCents ∧ feeCents ≤ euros 17024)

/-- Työ- ja elinkeinoministeriön asetus yhdenvertaisuuslaissa tarkoitetun hyvityksen
    enimmäismäärän tarkistamisesta (161/2013) 1 §: Adjusted compensation cap is 17,800 €. -/
def adjustedEqualityCompensationCapCents : NatCents := euros 17800

/-- Valtioneuvoston asetus turvavarastointiohjelmasta vuosina 2023–2028 (938/2023) 2 §:
    Programme is in force through 31 December 2028. -/
def securityStockpileProgramme2023Active (year : Nat) : Bool :=
  decide (2023 ≤ year ∧ year ≤ 2028)

theorem tem_sopimukset_rules_and_registry :
    tyoJaElinkeinoministerioSopimuksetStatutes.length = 56 ∧
    powerReserveTenderCostWeightPct = 85 ∧
    adjustedContractorNegligenceFeeInBounds (euros 1702) = true ∧
    adjustedContractorNegligenceFeeInBounds (euros 17024) = true ∧
    adjustedContractorNegligenceFeeInBounds (euros 1701) = false ∧
    adjustedEqualityCompensationCapCents = euros 17800 ∧
    securityStockpileProgramme2023Active 2026 = true ∧
    securityStockpileProgramme2023Active 2029 = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Treaties.TyoJaElinkeinoministerioSopimukset
