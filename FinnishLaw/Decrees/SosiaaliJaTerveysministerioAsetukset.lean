import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of Social Affairs and Health Decree Expansion (167 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 167 live consolidated decrees):
- Valtioneuvoston asetus huumausaineiden valvonnasta (548/2008): `/akn/fi/act/statute-consolidated/2008/548/fin@`
- Sosiaali- ja terveysministeriön asetus yleisten uimarantojen uimaveden laatuvaatimuksista ja valvonnasta (177/2008): `/akn/fi/act/statute-consolidated/2008/177/fin@20140711`
- Valtioneuvoston asetus koneiden turvallisuudesta (400/2008): `/akn/fi/act/statute-consolidated/2008/400/fin@20110574`
- Valtioneuvoston asetus Maatalousyrittäjien eläkelaitoksen ohjesäännöstä (1404/2006): `/akn/fi/act/statute-consolidated/2006/1404/fin@20230611`
- Sosiaali- ja terveysministeriön asetus muuntogeenisten mikro-organismien suljetun käytön riskinarvioinnin periaatteista, suljetun käytön luokituksesta sekä eristämis- ja muista suojatoimenpiteistä (1053/2005): `/akn/fi/act/statute-consolidated/2005/1053/fin@`
- Valtioneuvoston asetus maanpuolustusta koskevista poikkeuksista kemikaalilainsäädännön soveltamisessa (217/2022): `/akn/fi/act/statute-consolidated/2022/217/fin@`
- Valtioneuvoston asetus työntekijöiden suojelemiseksi sähkömagneettisista kentistä aiheutuvilta vaaroilta (388/2016): `/akn/fi/act/statute-consolidated/2016/388/fin@`
- Valtioneuvoston asetus rikosasioiden ja eräiden riita-asioiden sovittelusta (267/2006): `/akn/fi/act/statute-consolidated/2006/267/fin@20260861`
-/

namespace FinnishLaw.Decrees.SosiaaliJaTerveysministerioAsetukset

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioAsetuksetStatutesPartA : List StatuteId := [
  Statutes.huumausaineiden_valvonnasta,
  Statutes.yleisten_uimarantojen_uimaveden,
  Statutes.koneiden_turvallisuudesta,
  Statutes.maatalousyrittajien_elakelaitoksen_o,
  Statutes.muuntogeenisten_mikro_organismien,
  Statutes.maanpuolustusta_poikkeuksista_kemika,
  Statutes.tyontekijoiden_suojelemiseksi_sahkom,
  Statutes.rikosasioiden_riita_asioiden,
  Statutes.muuntogeenisten_organismien_suljettu,
  Statutes.veripalvelusta,
  Statutes.pienten_yksikoiden_talousveden,
  Statutes.avohoidon_laitoshoidon_maarittelyn,
  Statutes.panostajien_patevyyskirjoista,
  Statutes.vakuutusyhtion_toimintasuunnitelmast,
  Statutes.sosiaali_terveydenhuollon_kunnallist,
  Statutes.seulonnoista,
  Statutes.geenitekniikkalain_mukaisesta_tarkas,
  Statutes.tyottomyysturvalautakunnasta,
  Statutes.uimahallien_kylpyloiden_allasvesien,
  Statutes.liikenne_potilasvahinkolautakunnasta,
  Statutes.alkoholilain_valvonnasta,
  Statutes.ensihoitopalvelusta,
  Statutes.vakuutusyhdistyksen_oikaistun_vakava,
  Statutes.elintarvikkeiden_veden_valityksella,
  Statutes.laakkeen_maaraamisen_edellyttamasta,
  Statutes.elaketurvakeskuksesta,
  Statutes.huumausainetestien_tekemisesta,
  Statutes.tarkastuslautakunnasta,
  Statutes.rajahdyskelpoisten_ilmaseosten_tyont,
  Statutes.elintarvikkeiden_kuljetuslampotilois,
  Statutes.yleistuesta,
  Statutes.ruoka_aputoimintaan_myonnettavista,
  Statutes.koysiratalaitteistojen_kaytosta_tark,
  Statutes.tupakkatuotteita_vastaavia_tuotteita,
  Statutes.laakealan_turvallisuus_kehittamiskes,
  Statutes.rahoitusvalineiden_sijoituskiinteist,
  Statutes.oikeuslaakeopillisista_tutkimuksista,
  Statutes.huumeiden_kayttajien_hoitoon,
  Statutes.syrjaytymisuhan_alaisten_lasten,
  Statutes.laakevalmisteiden_henkilokohtaisesta,
  Statutes.huumeiden_kayttajien_hoitoon_2002,
  Statutes.veri_muita_periytyvia,
  Statutes.elintarvikehuoneistossa_tyoskentelev,
  Statutes.valtionavustuksista_pelihaittojen_eh,
  Statutes.tyoterveyshuollon_erikoislaakarikoul,
  Statutes.geenitekniikkalaissa_tarkoitettujen,
  Statutes.talousveden_tuotantoketjun_riskienha,
  Statutes.henkilonsuojainten_valinnasta_kaytos,
  Statutes.kansanelakerahastosta_maksettavien_e,
  Statutes.toimivaltaisesta_elakelaitoksesta,
  Statutes.erikoissairaanhoidon_tyonjaosta_teht,
  Statutes.merimieselakekassan_maatalousyrittaj,
  Statutes.tupakkatuotteiden_vastaavien_tuottei,
  Statutes.naisiin_kohdistuvan_vakivallan,
  Statutes.sosiaalihuollon_ammattihenkiloista,
  Statutes.tyotapaturma_ammattitautilain_mukais,
  Statutes.erikoislaakari_erikoishammaslaakarik,
  Statutes.tyotapaturma_ammattitautilain_mukais_2015,
  Statutes.laaketaksasta,
  Statutes.sahkoisesta_laakemaarayksesta,
  Statutes.nuorille_tyontekijoille_erityisen,
  Statutes.lapsiasiavaltuutetusta,
  Statutes.geenitekniikasta,
  Statutes.laakehoidon_kehittamiskeskuksesta,
  Statutes.erityiselakelaitosten_tilinpaatokses,
  Statutes.terveystarkastuksista_erityista_sair,
  Statutes.neuvolapalveluista_koulu_opiskeluter,
  Statutes.vapaaehtoisen_paluun_avustuksesta,
  Statutes.hyvinvointialueiden_yhteistyosopimuk,
  Statutes.tupakkatuotteiden_vahittaismyyntipak,
  Statutes.sairaankuljetuksen_kustannusten_korv,
  Statutes.ionisoimattoman_sateilyn_vaestolle,
  Statutes.vahinkovakuutusyhtion_tasoitusmaaran,
  Statutes.tapaturmavakuutuslain_a_ssa,
  Statutes.laakkeiden_hintalautakunnalle_tehtav,
  Statutes.pienten_yleisten_uimarantojen,
  Statutes.talousvetta_toimittavassa_laitoksess,
  Statutes.uimahallissa_kylpylassa_vastaavassa,
  Statutes.tyottomyysturvan_muutoksenhakulautak,
  Statutes.kuoleman_toteamisesta,
  Statutes.valtakunnallisesta_romaniasiain_neuv,
  Statutes.tutkimus_hoitojonojen_purkamiseen,
  Statutes.riskien_luokittelusta_vakuutusmaksun
]

private def sosiaaliJaTerveysministerioAsetuksetStatutesPartB : List StatuteId := [
  Statutes.vakuutusyritysryhman_mukautetusta_va,
  Statutes.terveydenhuollon_laitteista_tarvikke,
  Statutes.sairausvakuutuksesta_korvattavan_tak,
  Statutes.laakari_hammaslaakarikoulutuksen_kor,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2025,
  Statutes.sairausvakuutuksesta_korvattavan_tak_2025,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2024,
  Statutes.yliopistotasoisesta_terveyden_tutkim,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2023,
  Statutes.sateilyturvakeskuksesta_2022,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2022,
  Statutes.tyoymparistotyon_erityisansiomitalis,
  Statutes.tupakointitiloista_tupakointikiellon,
  Statutes.mielenterveyslain_mukaista_tahdosta,
  Statutes.elakelaitoksen_vakavaraisuusrajan_la,
  Statutes.tyossa_kaytettavien_ajoneuvojen,
  Statutes.laakkeiden_velvoitevarastoinnista,
  Statutes.paihdepalvelujen_kehittamiseen_vuosi,
  Statutes.varoista_suoritettavasta_elakkeen,
  Statutes.tyoturvallisuussaannoksia_valmistele,
  Statutes.sukupuolen_muuttamiseen_tahtaavan,
  Statutes.terveydenhuollossa_kaytettavista_mui,
  Statutes.elakkeen_kertasuorituskertoimista,
  Statutes.sotainvalidien_puolisoiden_leskien,
  Statutes.sosiaali_terveysalan_tietolupavirano,
  Statutes.talousveden_lampiman_kayttoveden,
  Statutes.sotainvalidien_puolisoiden_leskien_2025,
  Statutes.imevaisten_pikkulasten_ruokintaa,
  Statutes.yliopistotasoisesta_sosiaalityon_tut,
  Statutes.opioidiriippuvuuden_vieroitus_korvau,
  Statutes.korkeakouluopiskelijoiden_opiskelute,
  Statutes.potilasvakuutuksen_henkilovahingon_j,
  Statutes.kemikaali_ilmoituksen_maaratietojen,
  Statutes.laaketieteellisista_asiantuntijalaus,
  Statutes.potilasvakuutuslain_ssa_tarkoitetun,
  Statutes.liikennevakuutuksen_henkilovahingon,
  Statutes.vakuutuksesta_annettavien_tietojen,
  Statutes.liikennevakuutuslain_ssa_tarkoitetun,
  Statutes.tyotapaturma_ammattitautilain_ssa,
  Statutes.vammaisten_henkiloiden_oikeuksien,
  Statutes.elakkeen_vahentamisesta_muuntamisest,
  Statutes.vankiterveydenhuollon_yksikosta,
  Statutes.tapaturma_asiain_korvauslautakunnast,
  Statutes.vaarallisen_kemikaalin_paallyksen,
  Statutes.terveyden_edistamisen_maararahasta_2009,
  Statutes.valtakunnallisesta_sosiaali_terveysa,
  Statutes.laakkeiden_hintalautakunnasta,
  Statutes.vakuutusyhtion_omaisuuden_luovutusta,
  Statutes.hedelmoityshoidoista,
  Statutes.tapaturmavakuutuslain_b_ssa,
  Statutes.tyontekijoiden_tyoterveyskortista_ra,
  Statutes.tyontekijan_elakelain,
  Statutes.helposti_pilaantuvien_elintarvikkeid,
  Statutes.viranomaisradioverkon_paatelaitteide,
  Statutes.kansanelakelaitoksen_kuntoutusetuuks,
  Statutes.perusteista_joiden_mukaan,
  Statutes.vakuutusyhtion_omaisuuden_luovutusta_2004,
  Statutes.kuntoutusasiain_neuvottelukunnasta,
  Statutes.sosiaalityon_neuvottelukunnasta,
  Statutes.sosiaalialan_osaamiskeskustoiminnast,
  Statutes.kayttoturvallisuustiedotteesta,
  Statutes.lasten_nuorten_psykiatrian,
  Statutes.kansanelakelaitoksesta,
  Statutes.vanhus_elakelaisasioiden_neuvotteluk,
  Statutes.leikkauksista_laaketieteellisista_to,
  Statutes.sosiaali_terveydenhuollon_valtakunna,
  Statutes.raskaana_olevien_askettain,
  Statutes.tyotapaturma_ammattitautilain_n,
  Statutes.hyvinvointialueiden_varautumisesta_s,
  Statutes.tyotapaturma_ammattitautilain_n_2022,
  Statutes.valtiontakuusta_covid_rokotteen_2020,
  Statutes.tyotapaturma_ammattitautilain_n_2019,
  Statutes.vahinkovakuutustietoja_sisaltavan_as,
  Statutes.vakuutuksentarjoajien_vakuutuksen_ta,
  Statutes.tartuntatautien_neuvottelukunnasta,
  Statutes.rajat_ylittavan_terveydenhuollon,
  Statutes.terveydenhuollon_palveluvalikoimaneu,
  Statutes.tyottomyysetuuksien_rahoituksesta,
  Statutes.rajat_ylittavan_terveydenhuollon_2014,
  Statutes.valtakunnallisesta_laaketieteellises,
  Statutes.tyosuojeluneuvottelukunnasta,
  Statutes.raskauden_keskeyttamista_steriloimis,
  Statutes.yksityisten_sosiaali_terveyspalveluj,
  Statutes.yrittajan_elakelain
]

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (167 decrees). -/
def sosiaaliJaTerveysministerioAsetuksetStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioAsetuksetStatutesPartA ++ sosiaaliJaTerveysministerioAsetuksetStatutesPartB

/-- Valtioneuvoston asetus työntekijöiden suojelemiseksi sähkömagneettisista kentistä
    aiheutuvilta vaaroilta (388/2016) 2 §: Scope covers electromagnetic fields from 0 Hz up to
    300 GHz. -/
def emfDecreeScopeApplies (frequencyGHz : Nat) : Bool :=
  decide (frequencyGHz ≤ 300)

/-- Valtioneuvoston asetus rikosasioiden ja eräiden riita-asioiden sovittelusta (267/2006) 2 §:
    The Advisory Board on Mediation consists of a Chair, Vice-Chair, and at most 14 other members. -/
def mediationAdvisoryBoardSizeValid (otherMembers : Nat) : Bool :=
  decide (otherMembers ≤ 14)

/-- Sosiaali- ja terveysministeriön asetus Maatalousyrittäjien eläkelaitoksen ohjesäännöstä
    (1404/2006) 1 §: At least half of Mela's delegation and board members must reside in the EEA. -/
def melaBoardEEAResidenceCompliant (totalMembers eeaResidentMembers : Nat) : Bool :=
  decide (eeaResidentMembers * 2 ≥ totalMembers)

theorem stm_asetukset_rules_and_registry :
    sosiaaliJaTerveysministerioAsetuksetStatutes.length = 167 ∧
    emfDecreeScopeApplies 300 = true ∧
    emfDecreeScopeApplies 301 = false ∧
    mediationAdvisoryBoardSizeValid 14 = true ∧
    mediationAdvisoryBoardSizeValid 15 = false ∧
    melaBoardEEAResidenceCompliant 10 5 = true ∧
    melaBoardEEAResidenceCompliant 10 4 = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
  simp only [sosiaaliJaTerveysministerioAsetuksetStatutes, List.length_append]
  rfl

end FinnishLaw.Decrees.SosiaaliJaTerveysministerioAsetukset
