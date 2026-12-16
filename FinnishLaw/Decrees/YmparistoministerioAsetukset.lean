import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of the Environment Decree Expansion (91 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 91 live consolidated decrees):
- Ympäristöministeriön asetus rakennusten jätevesilaitteistoihin tarkoitettujen lattiakaivojen olennaisista teknisistä vaatimuksista (483/2019): `/akn/fi/act/statute-consolidated/2019/483/fin@`
- Ympäristöministeriön asetus rakennusten vesilaitteistoihin tarkoitettujen monikerrosputkien ja niiden liittimien olennaisista teknisistä vaatimuksista (500/2019): `/akn/fi/act/statute-consolidated/2019/500/fin@`
- Valtioneuvoston asetus rakennuksen esteettömyydestä (241/2017): `/akn/fi/act/statute-consolidated/2017/241/fin@20240683`
- Valtioneuvoston asetus kivenlouhimojen, muun kivenlouhinnan ja kivenmurskaamojen ympäristönsuojelusta (800/2010): `/akn/fi/act/statute-consolidated/2010/800/fin@20170314`
- Valtioneuvoston asetus muovia sisältävistä kalastusvälineistä (1319/2022): `/akn/fi/act/statute-consolidated/2022/1319/fin@20251316`
- Valtioneuvoston asetus moottoribensiinin, dieselöljyn ja eräiden muiden nestemäisten polttoaineiden laatuvaatimuksista (883/2022): `/akn/fi/act/statute-consolidated/2022/883/fin@20251196`
- Ympäristöministeriön asetus rakennusten jätevesilaitteistoihin tarkoitettujen vesilukkojen olennaisista teknisistä vaatimuksista (478/2019): `/akn/fi/act/statute-consolidated/2019/478/fin@`
- Ympäristöministeriön asetus rakennusten jätevesilaitteistoihin tarkoitettujen polypropeenista valmistettujen viemäriputkien ja putkiyhteiden olennaisista teknisistä vaatimuksista (498/2019): `/akn/fi/act/statute-consolidated/2019/498/fin@`
-/

namespace FinnishLaw.Decrees.YmparistoministerioAsetukset

open FinnishLaw.Core

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (91 decrees). -/
def ymparistoministerioAsetuksetStatutes : List StatuteId := [
  Statutes.rakennusten_jatevesilaitteistoihin_t,
  Statutes.rakennusten_vesilaitteistoihin_tarko,
  Statutes.rakennuksen_esteettomyydesta,
  Statutes.kivenlouhimojen_muun_kivenlouhinnan,
  Statutes.muovia_sisaltavista_kalastusvalineis,
  Statutes.moottoribensiinin_dieseloljyn_muiden,
  Statutes.rakennusten_jatevesilaitteistoihin_t_2019,
  Statutes.rakennusten_jatevesilaitteistoihin_t_2019_498,
  Statutes.kantavista_rakenteista,
  Statutes.kaytosta_poistettujen_renkaiden,
  Statutes.fluorattuja_kasvihuonekaasuja_otsoni,
  Statutes.maatalouden_vesiensuojelun_tuesta,
  Statutes.luonnonsuojelusta,
  Statutes.orgaanisten_liuottimien_kaytosta,
  Statutes.rakennuksen_teknisten_jarjestelmien,
  Statutes.rakennusten_vesi_viemarilaitteistoih,
  Statutes.ilmassa_olevasta_arseenista,
  Statutes.asuin_majoitus_tyotiloista,
  Statutes.savupiippujen_rakenteista_paloturval,
  Statutes.hitsattavien_betoniterasten_betonite,
  Statutes.ulkona_kaytettavien_laitteiden,
  Statutes.pohjaveden_suojeluun_myonnettavasta,
  Statutes.asuin_majoitus_tyotiloista_2024,
  Statutes.meluselvityksista_meluntorjunnan_toi,
  Statutes.maatalousmaan_kipsikasittelyyn_vuosi,
  Statutes.ilmoituksenvaraisista_elainsuojista,
  Statutes.rakennusten_vesilaitteistoihin_tarko_2019,
  Statutes.rakennusten_vesilaitteistoihin_tarko_2019_481,
  Statutes.maa_ainesten_ottamisesta,
  Statutes.kaupunkien_vesien_hallintaa,
  Statutes.rakennusten_vesilaitteistoihin_tarko_2019_482,
  Statutes.rakennusten_vesilaitteistoihin_tarko_2019_480,
  Statutes.rakennusten_vesilaitteistoihin_tarko_2019_477,
  Statutes.rakennusten_vesilaitteistoihin_tarko_2018,
  Statutes.rakennuksen_energiatodistuksesta,
  Statutes.hitsattavien_betoniterasten_betonite_2016,
  Statutes.juomapakkausten_palautusjarjestelmas,
  Statutes.asukkaiden_valinnasta_arava,
  Statutes.alueellisista_ymparistokeskuksista,
  Statutes.asuinrakennusten_energia_avustuksist,
  Statutes.perinnebiotooppien_kunnostukseen_hoi,
  Statutes.rauhoitettujen_elainten_aiheuttamien_2023,
  Statutes.vapaaehtoisesta_ekologisesta_kompens,
  Statutes.avustuksista_asuinrakennusten_kaukol,
  Statutes.asuinrakennusten_energia_avustuksist_2022,
  Statutes.elinymparistojen_kunnostus_hoito,
  Statutes.ravinteiden_kierratyksen_jatevesihuo,
  Statutes.rakennusten_vesilaitteistoihin_tarko_2019_455,
  Statutes.asuinrakennusten_energia_avustuksist_2019,
  Statutes.rakennusten_vesilaitteistoihin_tarko_2018_476,
  Statutes.aiemmin_myonnettyja_omistusasuntolai,
  Statutes.viranomaisten_suunnitelmien_ohjelmie,
  Statutes.raskaan_kevyen_polttooljyn,
  Statutes.avustuksista_oljy_maakaasulammitykse,
  Statutes.talousjatevesien_kasittelysta_viemar,
  Statutes.rakennuksen_aaniymparistosta,
  Statutes.pcb_laitteistojen_kayton,
  Statutes.ymparistokeskuksesta,
  Statutes.ymparistolle_aiheutuneiden_vahinkoje,
  Statutes.yhteistoteutushankkeista,
  Statutes.yhdyskuntajatevesista,
  Statutes.tiettyjen_vaarallisten_kemikaalien,
  Statutes.saamelaisesta_ilmastoneuvostosta,
  Statutes.puustoisten_elinymparistojen_ennalli,
  Statutes.valtionavustuksesta_oljyjatteen_kera,
  Statutes.jatteiden_hyodyntamisesta_maarakenta,
  Statutes.arava_korkotukilainansaajien_tuoton,
  Statutes.luonnonsuojelualueen_merkitsemisesta,
  Statutes.asuinrakennusten_asuntojen_korjausav,
  Statutes.biosidivalmisteita_niiden_tehoaineit,
  Statutes.bensiinihoyryjen_talteenotosta_jakel,
  Statutes.vesienhoitoalueista,
  Statutes.asuntolainojen_enimmaiskorosta,
  Statutes.avustusten_myontamisesta_ymparistoha,
  Statutes.uuden_rakennuksen_hiilijalanjaljen,
  Statutes.purkumateriaali_rakennusjateselvityk,
  Statutes.luontopaneelista,
  Statutes.ilmastopaneelista,
  Statutes.pilaantuneiden_alueiden_puhdistamise,
  Statutes.ymparistovaikutusten_arviointimenett,
  Statutes.raskaiden_aseiden_rajaytysten,
  Statutes.tuulivoimaloiden_ulkomelutason_ohjea,
  Statutes.titaanidioksidia_tuottavien_laitoste,
  Statutes.maaperan_pilaantuneisuuden_puhdistus,
  Statutes.asumisoikeus_vuokratalotuotannon_kun,
  Statutes.asuntosaastojarjestelmasta_2026,
  Statutes.rauhoitettujen_elainten_kasvien,
  Statutes.uudenmaan_maakunnan_luonnonsuojelual,
  Statutes.uudenmaan_maakunnan_luonnonsuojelual_2021,
  Statutes.jatteen_muun_aineen_2017,
  Statutes.rakennuksen_energiatodistuksen_laati
]

/-- Valtioneuvoston asetus rakennuksen esteettömyydestä (241/2017) 2–3 §:
    Accessible entrance pathway width ≥ 1,200 mm; horizontal landing outside entrance ≥ 1,500 mm;
    free space on the opening side of the door ≥ 400 mm. -/
def accessibleEntranceCompliant (pathwayWidthMm landingMm doorSideClearanceMm : Nat) : Bool :=
  decide (pathwayWidthMm ≥ 1200 ∧ landingMm ≥ 1500 ∧ doorSideClearanceMm ≥ 400)

/-- Valtioneuvoston asetus kivenlouhimojen, muun kivenlouhinnan ja kivenmurskaamojen
    ympäristönsuojelusta (800/2010) 3 §: Minimum buffer distance of 400 m from sensitive sites
    (hospitals, daycares, schools) for rock quarrying and crushing operations. -/
def quarrySensitiveSiteBufferCompliant (distanceMeters : Nat) : Bool :=
  decide (distanceMeters ≥ 400)

/-- Valtioneuvoston asetus muovia sisältävistä kalastusvälineistä (1319/2022) 2 §:
    Annual separate collection target for waste plastic fishing gear is at least 10 % by weight. -/
def fishingGearCollectionTargetMet (collectedKg placedOnMarketKg : Nat) : Bool :=
  decide (collectedKg * 10 ≥ placedOnMarketKg)

/-- Valtioneuvoston asetus moottoribensiinin, dieselöljyn ja eräiden muiden nestemäisten
    polttoaineiden laatuvaatimuksista (883/2022) 6 §: Light fuel oil sulphur content ≤ 10 mg/kg. -/
def lightFuelOilSulphurCompliant (sulphurMgPerKg : Nat) : Bool :=
  decide (sulphurMgPerKg ≤ 10)

/-- Valtioneuvoston asetus käytöstä poistettujen renkaiden erilliskeräyksestä ja hyödyntämisestä
    (527/2013) 2 §: Producer responsibility recovery target for end-of-life tyres is ≥ 95 %. -/
def wasteTyreRecoveryTargetMet (recoveredTonnes collectedTonnes : Nat) : Bool :=
  decide (recoveredTonnes * 100 ≥ collectedTonnes * 95)

theorem ym_asetukset_rules_and_registry :
    ymparistoministerioAsetuksetStatutes.length = 91 ∧
    accessibleEntranceCompliant 1200 1500 400 = true ∧
    accessibleEntranceCompliant 1100 1500 400 = false ∧
    quarrySensitiveSiteBufferCompliant 400 = true ∧
    quarrySensitiveSiteBufferCompliant 399 = false ∧
    fishingGearCollectionTargetMet 10 100 = true ∧
    lightFuelOilSulphurCompliant 10 = true ∧
    lightFuelOilSulphurCompliant 11 = false ∧
    wasteTyreRecoveryTargetMet 95 100 = true ∧
    wasteTyreRecoveryTargetMet 94 100 = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Decrees.YmparistoministerioAsetukset
