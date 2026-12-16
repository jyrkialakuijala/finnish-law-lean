import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of Transport & Communications Decrees & Treaties Expansion (124 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 124 live consolidated statutes):
- Liikenne- ja viestintäministeriön asetus joukkoliikenteen tarkastusmaksun suuruudesta (1088/2023): `/akn/fi/act/statute-consolidated/2023/1088/fin@`
- Valtioneuvoston asetus liikkumisesteisen pysäköintitunnuksen myöntämisen edellytyksistä (471/2020): `/akn/fi/act/statute-consolidated/2020/471/fin@`
- Valtioneuvoston asetus ilman liikennelupaa sallitusta ammattimaisesta tavarankuljetuksesta tiellä (274/2018): `/akn/fi/act/statute-consolidated/2018/274/fin@20181193`
- Valtioneuvoston asetus terveystarkastuslentoasemista (415/2017): `/akn/fi/act/statute-consolidated/2017/415/fin@`
- Valtioneuvoston asetus televisiomaksuista (1094/2011): `/akn/fi/act/statute-consolidated/2011/1094/fin@`
- Liikenne- ja viestintäministeriön asetus ratamaksun perusmaksusta (1084/2009): `/akn/fi/act/statute-consolidated/2009/1084/fin@`
- Valtioneuvoston asetus meriliikenteessä käytettävien alusten kilpailukyvyn parantamisesta annetun lain voimaantulosta (123/2008): `/akn/fi/act/statute-consolidated/2008/123/fin@`
- Valtioneuvoston asetus eräiden alusten ja niitä palvelevien satamarakenteiden turvatoimista ja turvatoimien valvonnasta annetun lain voimaantulosta (489/2004): `/akn/fi/act/statute-consolidated/2004/489/fin@`
-/

namespace FinnishLaw.Treaties.LiikenneJaViestintaministerioSopimukset

open FinnishLaw.Core

private def liikenneJaViestintaministerioSopimuksetStatutesPartA : List StatuteId := [
  Statutes.joukkoliikenteen_tarkastusmaksun_suu,
  Statutes.liikkumisesteisen_pysakointitunnukse,
  Statutes.ilman_liikennelupaa_sallitusta,
  Statutes.terveystarkastuslentoasemista,
  Statutes.televisiomaksuista,
  Statutes.ratamaksun_perusmaksusta,
  Statutes.meriliikenteessa_kaytettavien_aluste,
  Statutes.alusten_niita_palvelevien,
  Statutes.moottorikayttoisten_ajoneuvojen_jout,
  Statutes.televiestinnan_voimavarojen_antamist,
  Statutes.merenkulkupiirien_lukumaarasta_rajoi,
  Statutes.liikenneministerion_paatos_ulkomaist,
  Statutes.liikenneministerion_paatos_ulkomaill,
  Statutes.liikenneministerion_eraan_viran,
  Statutes.liikenneministerion_paatos_kaapelila,
  Statutes.liikenneministerion_paatos_henkiloau,
  Statutes.liikenneministerion_paatos_luvanvara_1991,
  Statutes.liikenneministerion_paatos_kaupunkim,
  Statutes.liikenneministerion_paatos_merenkulk,
  Statutes.hylkyjen_poistamista_koskevan,
  Statutes.maailman_postiliiton_yleissopimuksen_2007,
  Statutes.vuoden_kansainvalisen_meripelastusyl,
  Statutes.tieliikennetta_koskevan_yleissopimuk,
  Statutes.kansainvalisia_rautatiekuljetuksia_k,
  Statutes.jaanmurtoavustusta_yhteistyosta_vuor,
  Statutes.ihmishengen_turvallisuudesta_merella_2015,
  Statutes.lentoliikenteesta_yhdistyneiden_arab,
  Statutes.kansainvalista_taksiliikennetta_tiel,
  Statutes.radioviestintatoimiston_ero_perustam,
  Statutes.kansainvalisessa_maantieliikenteessa,
  Statutes.kansainvaliseen_merenkulkijoiden_kou,
  Statutes.valko_venajan_kanssa,
  Statutes.venajan_rautatieyhdysliikenteen_matk,
  Statutes.maailman_postiliiton_perussopimuksen,
  Statutes.liikennemerkkeja_opasteita_koskevan,
  Statutes.tieliikennetta_koskevaa_yleissopimus,
  Statutes.televiestinnan_voimavarojen_antamist_2005,
  Statutes.kroatian_kanssa_kansainvalisesta_2005,
  Statutes.liettuan_kanssa_kansainvalisesta,
  Statutes.kansainvalisia_rautatiekuljetuksia_k_2004,
  Statutes.moldovan_kanssa_kansainvalisesta,
  Statutes.slovenian_kanssa_kansainvalisesta,
  Statutes.kansainvalista_tietoliikennetekokuuj,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2004,
  Statutes.uzbekistanin_kanssa_kansainvalisesta,
  Statutes.kazakstanin_kanssa_kansainvalisesta,
  Statutes.ihmishengen_turvallisuudesta_merella_2003,
  Statutes.tietoliikennesatelliittijarjestoa_eu,
  Statutes.eurooppalaista_yleissopimusta_rajat,
  Statutes.venajan_kanssa_kansainvalisesta_2001,
  Statutes.lennonvarmistusalan_yhteistyosta_teh,
  Statutes.ukrainan_kanssa_kansainvalisesta,
  Statutes.maailman_postiliiton_yleisohjesaanno_2000,
  Statutes.maailman_postiliiton_perussopimuksen_2000,
  Statutes.kansainvalisen_meriliikenteen_helpot,
  Statutes.merenkulkijoiden_koulutusta_patevyys,
  Statutes.vuoden_yleissopimukseen_kansainvalis,
  Statutes.kansainvalista_merenkulkujarjestoa_k,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2008,
  Statutes.kansainvaliseen_lastiviivayleissopim,
  Statutes.pyorilla_varustettujen_ajoneuvojen,
  Statutes.maailman_ilmatieteellisen_jarjeston
]

private def liikenneJaViestintaministerioSopimuksetStatutesPartB : List StatuteId := [
  Statutes.pyorilla_varustettujen_ajoneuvojen_2007,
  Statutes.vuoden_kansainvaliseen_lastiviivayle,
  Statutes.kansainvalisen_siviili_ilmailun_2006,
  Statutes.liikennemerkkeja_opasteita_koskevaa_2006,
  Statutes.kansainvalisia_rautatiekuljetuksia_k_2006,
  Statutes.liikennemerkkeja_opasteita_koskevaa_2006_193,
  Statutes.kansainvalisen_siviili_ilmailun_2004,
  Statutes.kansainvalisen_siviili_ilmailun_2004_900,
  Statutes.pyorilla_varustettujen_ajoneuvojen_2004,
  Statutes.yhteisista_saannoista_harjoitettaess,
  Statutes.kiinan_kansantasavallan_kanssa_2003,
  Statutes.ruotsin_kuningaskunnan_kanssa,
  Statutes.singaporen_kanssa_tehdyn,
  Statutes.pyorilla_varustettuihin_ajoneuvoihin,
  Statutes.pyorilla_varustettujen_ajoneuvojen_2001,
  Statutes.amerikan_yhdysvaltain_kanssa,
  Statutes.pyorilla_varustettujen_ajoneuvojen_2001_486,
  Statutes.tieliikennetta_koskevaa_yleissopimus_2001,
  Statutes.merenkulun_tietoliikenteen_kansainva,
  Statutes.mongolian_kanssa_tehdyn,
  Statutes.vuoden_kansainvaliseen_lastiviivayle_2000,
  Statutes.kansainvalisista_paaliikennevaylista_2008,
  Statutes.kansainvalisista_paaliikennevaylista_2008_68,
  Statutes.malesian_kanssa_tehdyn,
  Statutes.radioviestintatoimiston_ero_perustam_2005,
  Statutes.tieliikennetta_koskevaa_yleissopimus_2005,
  Statutes.tieliikennetta_koskevan_yleissopimuk_2005,
  Statutes.eurooppalaista_yleissopimusta_rajat_2002,
  Statutes.kansainvalista_tietoliikennetekokuuj_2001,
  Statutes.viron_kanssa_tehdyn_2000,
  Statutes.liikenneministerion_paatos_eta,
  Statutes.liikenneministerion_paatos_eta_1994,
  Statutes.liikenne_viestintaviraston_liikennet,
  Statutes.liikenne_viestintaviraston_sahkoisee,
  Statutes.vaylaviraston_maksullisista_suoritte,
  Statutes.ilmatieteen_laitoksen_maksullisista,
  Statutes.liikenneturvan_julkisiin_hallintoteh,
  Statutes.liikenne_viestintaministerion_maksul,
  Statutes.liikenneministerion_paatos_autorekis,
  Statutes.liikenneministerion_paatos_merenkulk_1994,
  Statutes.alusten_painolastivesien_sedimenttie_2025,
  Statutes.tieliikennetta_koskevaan_yleissopimu,
  Statutes.pyorilla_varustettujen_ajoneuvojen_2024,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2024,
  Statutes.radioamatoorien_vastavuoroisuusluvis,
  Statutes.ihmishengen_turvallisuudesta_merella_2024,
  Statutes.ihmishengen_turvallisuudesta_merella_2024_265,
  Statutes.yhteisesta_ilmailualueesta_sen_2024,
  Statutes.kansainvalisen_meriliikenteen_helpot_2024,
  Statutes.liikenne_viestintaministerion_ilmoit,
  Statutes.pakattujen_vaarallisten_aineiden,
  Statutes.lentoliikenteesta_sen_jasenvaltioide,
  Statutes.yhteisesta_ilmailualueesta_sen_2024_452,
  Statutes.liikenne_viestintaministerion_ilmoit_2024,
  Statutes.ihmishengen_turvallisuudesta_merella_2024_685,
  Statutes.kansainvalisen_merenkulun_turvalaite,
  Statutes.ihmishengen_turvallisuudesta_merella_2024_271,
  Statutes.tieliikennetta_koskevaan_yleissopimu_2024,
  Statutes.alusten_aiheuttaman_meren_2024_204,
  Statutes.ihmishengen_turvallisuudesta_merella_2023,
  Statutes.kansainvalisen_meriliikenteen_helpot_2023,
  Statutes.lentoliikenteesta_kambodzan_kuningas
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (124 statutes). -/
def liikenneJaViestintaministerioSopimuksetStatutes : List StatuteId :=
  liikenneJaViestintaministerioSopimuksetStatutesPartA ++ liikenneJaViestintaministerioSopimuksetStatutesPartB

/-- Liikenne- ja viestintäministeriön asetus joukkoliikenteen tarkastusmaksun suuruudesta
    (1088/2023, eff. 1.1.2024) 1 §: Public-transit penalty fare is 100 € in HSL (Helsinki region)
    and 80 € in Tampere (Nysse) and passenger rail. -/
inductive PublicTransitPenaltyRegion where
  | hslHelsinki
  | tampereOrRail
  deriving DecidableEq, Repr

def publicTransitPenaltyFare2024Cents : PublicTransitPenaltyRegion → NatCents
  | .hslHelsinki => euros 100
  | .tampereOrRail => euros 80

/-- Valtioneuvoston asetus moottorikäyttöisten ajoneuvojen joutokäynnin rajoittamisesta
    (1266/2002) 1 §: Stationary engine idling off-road is limited to 2 minutes, extended to
    4 minutes when ambient temperature is strictly below -15 °C. -/
def maxMotorVehicleIdlingMinutes (tempCelsius : Int) : Nat :=
  if tempCelsius < -15 then 4 else 2

def motorVehicleIdlingLawful (tempCelsius : Int) (idlingMinutes : Nat) : Bool :=
  decide (idlingMinutes ≤ maxMotorVehicleIdlingMinutes tempCelsius)

/-- Valtioneuvoston asetus televisiomaksuista (1094/2011) 1 §: Annual TV licence fee (252.25 €). -/
def tvLicence12MonthFeeCents : NatCents := 25225

theorem lvm_sopimukset_rules_and_registry :
    liikenneJaViestintaministerioSopimuksetStatutes.length = 124 ∧
    publicTransitPenaltyFare2024Cents .hslHelsinki = euros 100 ∧
    publicTransitPenaltyFare2024Cents .tampereOrRail = euros 80 ∧
    motorVehicleIdlingLawful 0 2 = true ∧
    motorVehicleIdlingLawful 0 3 = false ∧
    motorVehicleIdlingLawful (-16) 4 = true ∧
    motorVehicleIdlingLawful (-15) 3 = false ∧
    tvLicence12MonthFeeCents = 25225 := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  simp only [liikenneJaViestintaministerioSopimuksetStatutes, List.length_append]
  rfl

end FinnishLaw.Treaties.LiikenneJaViestintaministerioSopimukset
