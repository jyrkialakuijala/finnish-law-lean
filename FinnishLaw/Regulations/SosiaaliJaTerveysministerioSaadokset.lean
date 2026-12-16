import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of Social Affairs and Health Regulations Expansion (158 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 158 live consolidated statutes):
- Sosiaali- ja terveysministeriön asetus ravintolan ja muun ravitsemisliikkeen tupakointitilasta (964/2006): `/akn/fi/act/statute-consolidated/2006/964/fin@`
- Valtioneuvoston asetus merimieseläkelain täytäntöönpanosta (1408/2006): `/akn/fi/act/statute-consolidated/2006/1408/fin@20260898`
- Valtioneuvoston asetus sosiaaliturvan muutoksenhakulautakunnasta (1418/2006): `/akn/fi/act/statute-consolidated/2006/1418/fin@`
- Sosiaali- ja terveysministeriön asetus muuntogeenisten organismien tarkoitukselliseen levittämiseen liittyvästä eriytetystä menettelystä (90/2005): `/akn/fi/act/statute-consolidated/2005/90/fin@`
- Valtioneuvoston asetus sosiaalivakuutuslautakunnasta (243/2005): `/akn/fi/act/statute-consolidated/2005/243/fin@`
- Sosiaali- ja terveysministeriön asetus ajokorttiterveystodistuslomakkeista (849/2004): `/akn/fi/act/statute-consolidated/2004/849/fin@20050089`
- Sosiaali- ja terveysministeriön asetus sairausvakuutuslain 4 luvun 5 §:ssä tarkoitetun erityisajoneuvon käytöstä aiheutuneiden matkakustannusten korvaamista koskevasta taksasta (1337/2004): `/akn/fi/act/statute-consolidated/2004/1337/fin@20220395`
- Asetus kehitysvammaisten erityishuollosta (988/1977): `/akn/fi/act/statute-consolidated/1977/988/fin@19970173`
-/

namespace FinnishLaw.Regulations.SosiaaliJaTerveysministerioSaadokset

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioSaadoksetStatutesPartA : List StatuteId := [
  Statutes.ravintolan_muun_ravitsemisliikkeen,
  Statutes.merimieselakelain,
  Statutes.sosiaaliturvan_muutoksenhakulautakun,
  Statutes.muuntogeenisten_organismien_tarkoitu,
  Statutes.sosiaalivakuutuslautakunnasta,
  Statutes.ajokorttiterveystodistuslomakkeista,
  Statutes.sairausvakuutuslain_luvun_ssa_2004,
  Statutes.kehitysvammaisten_erityishuollosta,
  Statutes.ampuma_aseiden_tarvikkeiden,
  Statutes.sotilasvammalain,
  Statutes.paihdehuoltoasetus,
  Statutes.raskauden_keskeyttamisesta,
  Statutes.steriloimisasetus,
  Statutes.mielenterveysasetus,
  Statutes.ihmisen_elimien_kudoksien_1985,
  Statutes.perhe_elakeasetus,
  Statutes.rintamatunnuksesta,
  Statutes.rintamaveteraanien_kuntoutuksesta,
  Statutes.sairausvakuutuslain_mukaisen_omavast,
  Statutes.vakuutusyhdistysasetus,
  Statutes.sairausvakuutusmaksujen_maksuprosent,
  Statutes.vakuutusyhtiolain_luvun_mukaisessa,
  Statutes.maailman_terveysjarjeston_kansainval,
  Statutes.sairausvakuutusmaksujen_maksuprosent_2025,
  Statutes.laakealan_turvallisuus_kehittamiskes_2025,
  Statutes.sosiaali_terveydenhuollon_henkilosto,
  Statutes.toimeentulotuen_tarpeellisen_suuruis,
  Statutes.sosiaali_terveysalan_ammattikorkeako,
  Statutes.valtakunnallisesta_toimeentulotukias,
  Statutes.alueellisista_toimeentulotukiasioide,
  Statutes.teknisista_vaatimuksista_ampuma,
  Statutes.lievasti_denaturoidun_vakiviinan,
  Statutes.vakuutusyhtiolain_luvun_mukaisessa_2015,
  Statutes.tyotapaturma_ammattitautilain_mukais_2015_1467,
  Statutes.kuntoutuspsykoterapian_korvaustasost,
  Statutes.laivavaelta_vaadittavasta_nako,
  Statutes.kemikaalien_vahittaismyynnista,
  Statutes.rakennustyota_tekevan_sukeltajan,
  Statutes.tyosuojelulautakunnista,
  Statutes.tahdosta_riippumattomaan_paihdehoito,
  Statutes.koulutarvikekustannuksista,
  Statutes.sairausvakuutuslain_luvun_n,
  Statutes.laaketieteellisin_perustein_vaikeiks,
  Statutes.tyoelakkeen_laskemisesta_eraissa,
  Statutes.tyontekijain_elakelain_ssa,
  Statutes.maahanmuuttajan_erityistuesta,
  Statutes.aitiysavustuksesta_adoptiotuesta,
  Statutes.elakkeiden_ikarajoista_elinaikakerto,
  Statutes.sosiaalihuollon_ammattihenkiloiden_y,
  Statutes.toimeentulotuesta_lain_a,
  Statutes.valtakunnallisen_laaketieteellisen_t,
  Statutes.korkeakouluopiskelijoiden_opiskelute_2026,
  Statutes.sosiaalihuollon_ammattihenkiloiden_y_2025,
  Statutes.sairausvakuutuslain_a_luvussa,
  Statutes.korkeakouluopiskelijoiden_opiskelute_2025,
  Statutes.maatalousyrittajien_varhaisen_tuen,
  Statutes.sosiaalihuollon_ammattihenkiloiden_y_2024,
  Statutes.biopankin_suostumus_hyvaksyntaasiaki,
  Statutes.sosiaalihuollon_ammattihenkiloiden_y_2023,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2022_375,
  Statutes.huumausainerikoksista_epaillyille_hu,
  Statutes.sosiaalihuollon_ammattihenkiloiden_y_2022,
  Statutes.rekisterinpitajan_tietolupaviranomai,
  Statutes.kiireellisessa_tapauksessa_annettuje,
  Statutes.yhteisesti_kustannettavien_kulujen,
  Statutes.kunnanelainlaakarin_elaketta_kartutt,
  Statutes.tyotapaturma_ammattitautilaissa_tark,
  Statutes.turvakotipalvelujen_tuottamiselle_as,
  Statutes.elakelaitoksen_vakavaraisuuslaskenna,
  Statutes.elakelaitoksen_vakavaraisuuslaskenna_2015,
  Statutes.kemikaalineuvottelukunnasta,
  Statutes.vaikeiden_pitkaaikaisten_sairauksien,
  Statutes.kliinisten_ravintovalmisteiden_kusta,
  Statutes.biopankin_tiedonannosta,
  Statutes.laakinnallisen_kuntoutuksen_apuvalin,
  Statutes.sairausvakuutuslain_luvun_n_2009,
  Statutes.tapaturmavakuutuslaissa_tarkoitetust,
  Statutes.maatalousyrittajien_elakelaitoksen_v,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p
]

private def sosiaaliJaTerveysministerioSaadoksetStatutesPartB : List StatuteId := [
  Statutes.savukkeiden_paloturvallisuudesta,
  Statutes.henki_vahinkovakuutusyhtion_vastuuve,
  Statutes.tyottomyysvakuutusrahastolle_omavast,
  Statutes.tyontekijain_elakelain_n,
  Statutes.tyontekijain_elakemaksun_palkansaaja,
  Statutes.yksityisten_sosiaalipalvelujen_valvo,
  Statutes.perusteista_joiden_mukaan_2004,
  Statutes.merimieselakelain_mukaisen_elakkeen,
  Statutes.tyontekijain_elakelain_saannoksista,
  Statutes.sotilasvammalain_mukaisten_korvauste,
  Statutes.merimieselakekassan_vastuuvelkaa_kat,
  Statutes.terveydensuojelulaissa_tarkoitetuist,
  Statutes.esiintyvien_taiteilijoiden_erityisry,
  Statutes.alkoholijuomien_anniskelupaikan_vast,
  Statutes.korvausedustajien_nimeamisesta,
  Statutes.lyhytaikaisissa_tyosuhteissa_olevien,
  Statutes.sosiaali_terveysministerion_paatos,
  Statutes.sosiaali_terveysministerion_paatos_1998,
  Statutes.raha_automaattiyhdistyksen_tuotosta,
  Statutes.ympariston_tupakansavusta_siihen,
  Statutes.sosiaali_terveysministerion_paatos_1993,
  Statutes.sosiaali_terveysministerion_paatos_1993_1708,
  Statutes.tyontekijoille_aiheutuvan_suuronnett,
  Statutes.sosiaali_terveysministerion_paatos_1999,
  Statutes.sosiaali_terveysministerion_paatos_1997,
  Statutes.sosiaali_terveysministerion_paatos_1997_274,
  Statutes.sosiaali_terveysministerion_paatos_1995,
  Statutes.sosiaali_terveysministerion_paatos_1999_1070,
  Statutes.sosiaali_terveysministerion_paatos_1996,
  Statutes.sosiaali_terveysministerion_paatos_1995_1608,
  Statutes.sosiaali_terveysministerion_paatos_1991,
  Statutes.sosiaali_terveysministerion_paatos_1996_22,
  Statutes.sosiaali_terveysministerion_paatos_1996_112,
  Statutes.sosiaali_terveysministerion_paatos_1995_1304,
  Statutes.elakesaatioiden_valvontaa_koskevien,
  Statutes.sosiaali_terveysministerion_paatos_1988,
  Statutes.sosiaali_terveysministerion_paatos_1998_1085,
  Statutes.sosiaali_terveysministerion_paatos_1995_1588,
  Statutes.sosiaali_terveysministerion_paatos_1995_893,
  Statutes.sosiaali_terveysministerion_paatos_1993_1231,
  Statutes.sosiaali_terveysministerion_paatos_1991_580,
  Statutes.sosiaali_terveysministerion_paatos_1999_1321,
  Statutes.sosiaali_terveysministerion_paatos_1999_1158,
  Statutes.sosiaali_terveysministerion_paatos_1996_1320,
  Statutes.sosiaali_terveysministerion_paatos_1995_892,
  Statutes.sosiaali_terveysministerion_paatos_1993_1709,
  Statutes.pienyrittajan_vuosilomarahasta_annet,
  Statutes.sosiaali_terveysministerion_paatos_1991_434,
  Statutes.palkkakertoimesta_vuodelle,
  Statutes.lastensuojelulaitoksen_henkiloston_k,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose,
  Statutes.tyoelakeindeksista_vuodelle,
  Statutes.sairaanhoitajan_rajatun_laakkeenmaar,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro,
  Statutes.hengityslaitteen_varassa_elavan,
  Statutes.turkistuottajille_jarjestettavien_lo,
  Statutes.lapsiin_liittyvien_rikosepailyjen_2026,
  Statutes.poronhoitajien_sijaisavun_enimmaisma,
  Statutes.julkisten_alojen_elakelain_2026,
  Statutes.tyontekijan_elakelain_ssa,
  Statutes.palkkakertoimesta_vuodelle_2025,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2025,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2025,
  Statutes.poronhoitajien_sijaisavun_enimmaisma_2025,
  Statutes.turkistuottajille_jarjestettavien_lo_2025,
  Statutes.tyoelakeindeksista_vuodelle_2025,
  Statutes.sairaanhoitajan_rajatun_laakkeenmaar_2025,
  Statutes.haitallisiksi_tunnetuista_pitoisuuks,
  Statutes.tyontekijan_tyoelakevakuutusmaksupro_2024,
  Statutes.palkkakertoimesta_vuodelle_2024,
  Statutes.naisten_miesten_valisesta,
  Statutes.tyoelakeindeksista_vuodelle_2024,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2024,
  Statutes.tyontekijan_elakelain_ssa_2024,
  Statutes.sairaanhoitajan_rajatun_laakkeenmaar_2024,
  Statutes.sairaanhoitajan_rajatun_laakkeenmaar_2023,
  Statutes.yrittajan_tyoelakevakuutusmaksuprose_2023,
  Statutes.tyontekijan_elakelain_ssa_2023,
  Statutes.pakkauskokojen_vastaavuudesta
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (158 statutes). -/
def sosiaaliJaTerveysministerioSaadoksetStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioSaadoksetStatutesPartA ++ sosiaaliJaTerveysministerioSaadoksetStatutesPartB

/-- Sosiaali- ja terveysministeriön asetus ravintolan ja muun ravitsemisliikkeen tupakointitilasta
    (964/2006) 1–2 §: Door-top-to-ceiling gap ≥ 400 mm, negative air pressure required, and
    exhaust airflow ≥ 30 dm³/s per m² of smoking-room floor area. -/
def restaurantSmokingRoomCompliant (doorToCeilingMm : Nat) (negativePressure : Bool)
    (exhaustDm3PerSec floorAreaSqm : Nat) : Bool :=
  negativePressure &&
  decide (doorToCeilingMm ≥ 400 ∧ exhaustDm3PerSec ≥ floorAreaSqm * 30)

/-- Sosiaali- ja terveysministeriön asetus sairausvakuutuslain 4 luvun 5 §:ssä tarkoitetun
    erityisajoneuvon matkakustannusten korvaamisesta (1337/2004) 2–3 §:
    Per-km reimbursement rates (car/boat 0.33 €, snowmobile 0.28 €, motorcycle 0.08 €) and
    helicopter medical transport cap (1,262 € first hour + 315.50 € per additional 15-min block). -/
inductive SpecialMedicalVehicle where
  | car | motorboat | snowmobile | motorcycle
  deriving DecidableEq, Repr

def specialVehicleRateCentsPerKm : SpecialMedicalVehicle → NatCents
  | .car => 33
  | .motorboat => 33
  | .snowmobile => 28
  | .motorcycle => 8

def helicopterMedicalTransportMaxCents (extraQuarterHoursAfterFirstHour : Nat) : NatCents :=
  euros 1262 + extraQuarterHoursAfterFirstHour * 31550

/-- Valtioneuvoston asetus sosiaaliturvan muutoksenhakulautakunnasta (1418/2006) 3 §:
    Leave of absence strictly exceeding 2 years for Chair/Vice-Chair is decided by the Government. -/
def socialAppealBoardChairLeaveRequiresGov (leaveYears : Nat) : Bool :=
  decide (leaveYears > 2)

theorem stm_saadokset_rules_and_registry (q : Nat) :
    sosiaaliJaTerveysministerioSaadoksetStatutes.length = 158 ∧
    helicopterMedicalTransportMaxCents q ≥ euros 1262 ∧
    restaurantSmokingRoomCompliant 400 true 300 10 = true ∧
    restaurantSmokingRoomCompliant 399 true 300 10 = false ∧
    restaurantSmokingRoomCompliant 400 false 300 10 = false ∧
    specialVehicleRateCentsPerKm .car = 33 ∧
    specialVehicleRateCentsPerKm .snowmobile = 28 ∧
    helicopterMedicalTransportMaxCents 2 = euros 1893 ∧
    socialAppealBoardChairLeaveRequiresGov 3 = true ∧
    socialAppealBoardChairLeaveRequiresGov 2 = false := by
  refine ⟨?_, ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · simp only [sosiaaliJaTerveysministerioSaadoksetStatutes, List.length_append]
    rfl
  · dsimp only [helicopterMedicalTransportMaxCents, euros, NatCents]
    omega

end FinnishLaw.Regulations.SosiaaliJaTerveysministerioSaadokset
