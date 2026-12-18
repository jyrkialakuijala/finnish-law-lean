import FinnishLaw.Core.ProvenanceExpandedBK
import FinnishLaw.Core.ProvenanceExpandedBL
import FinnishLaw.Core.ProvenanceExpandedBM
import FinnishLaw.Core.ProvenanceExpandedBN
import FinnishLaw.Core.ProvenanceExpandedBO
import FinnishLaw.Core.ProvenanceExpandedBP
import FinnishLaw.Core.ProvenanceExpandedBQ
import FinnishLaw.Core.ProvenanceExpandedBR
import FinnishLaw.Core.Time

/-!
# Ministry of Social Affairs & Health Statutory Roll Catalogue & Repeal Rules (173 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (173 catalogued statutes):
- Laki opintotuen muutoksenhakulautakunnasta annetun lain kumoamisesta (1153/2025): `/akn/fi/act/statute-consolidated/2025/1153/fin@`
- Laki aikuiskoulutusetuuksista annetun lain kumoamisesta (274/2024): `/akn/fi/act/statute-consolidated/2024/274/fin@`
- Laki vuorotteluvapaalain kumoamisesta (275/2024): `/akn/fi/act/statute-consolidated/2024/275/fin@`
- Laki kuntien ja kuntayhtymien eräiden oikeustoimien väliaikaisesta rajoittamisesta sosiaali- ja terveydenhuollossa annetun lain kumoamisesta (647/2022): `/akn/fi/act/statute-consolidated/2022/647/fin@`
- Laki eräiden kunta- ja palvelurakenneuudistuksesta annetussa laissa säädettyjen velvoitteiden soveltamisesta annetun lain kumoamisesta (646/2022): `/akn/fi/act/statute-consolidated/2022/646/fin@`
- Laki sosiaali- ja terveysalan tutkimus- ja kehittämiskeskuksen tilastotoimesta annetun lain kumoamisesta (562/2019): `/akn/fi/act/statute-consolidated/2019/562/fin@`
-/

namespace FinnishLaw.Roll.SosiaaliJaTerveysministerioRulla

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioRullaStatutesPart1 : List StatuteId := [
  Statutes.terveyden_hyvinvoinnin_laitoksen_2026,
  Statutes.maatalousyrittajan_tyotapaturma_amma,
  Statutes.opintotuen_muutoksenhakulautakunnast_2025,
  Statutes.rintamaveteraaniasiain_neuvottelukun,
  Statutes.aikuiskoulutusetuuksista_lain_kumoam,
  Statutes.vuorotteluvapaalain_kumoamisesta,
  Statutes.sosiaali_terveysministerion_ilmoitus_2023,
  Statutes.kuntien_kuntayhtymien_oikeustoimien,
  Statutes.kunta_palvelurakenneuudistuksesta_an,
  Statutes.poikkeuksista_velvollisuudesta_esitt,
  Statutes.sosiaali_terveysministerion_ilmoitus_2021,
  Statutes.clp_liitteessa_vi,
  Statutes.terveyden_sairaanhoidon_henkilostory,
  Statutes.sosiaali_terveysalan_tutkimus_2019,
  Statutes.terveydenhuollon_valtakunnallisista,
  Statutes.terveyden_sairaanhoidon_henkilostory_2019,
  Statutes.sosiaali_terveysministerion_ilmoitus_2019,
  Statutes.henkilonsuojaimista_valtioneuvoston,
  Statutes.koulutusrahastosta_lain_kumoamisesta,
  Statutes.sairausvakuutuslain_luvun_valiaikais,
  Statutes.kansanterveyslain_valiaikaisesta_muu,
  Statutes.sosiaali_terveysalan_asiantuntijalai,
  Statutes.sosiaali_terveysministerion_ilmoitus_2017,
  Statutes.sosiaali_terveysministerion_ilmoitus_2017_186,
  Statutes.tyontekijan_elakelain_muuttamisesta,
  Statutes.merimieselakelain_muuttamisesta_lain,
  Statutes.yrittajan_elakelain_muuttamisesta,
  Statutes.maatalousyrittajan_elakelain_muuttam,
  Statutes.sosiaalihuollon_ammatillisen_henkilo,
  Statutes.vakuutusyhtiolain_muuttamisesta_lain,
  Statutes.maatalousyrittajien_lomituspalvelula,
  Statutes.sosiaali_terveysministerion_ilmoitus_2015,
  Statutes.vakevien_alkoholijuomien_mainonnasta,
  Statutes.kuntoutuksen_asiakasyhteistyosta_lai,
  Statutes.sosiaali_terveysministerion_ilmoitus_2013,
  Statutes.sisaasiainministerion_ilmoitus_sisaa,
  Statutes.elakesaation_erinaisista_saannoksist,
  Statutes.tyoturvallisuuslain_torjunta_aineen,
  Statutes.laakarin_perusterveydenhuollon_lisak,
  Statutes.velvollisuudesta_antaa_tietoja,
  Statutes.sosiaali_terveysministerion_ilmoitus_2011,
  Statutes.henkilonostoista_nosturilla_haarukka,
  Statutes.tyonantajan_sosiaaliturvamaksun_suor,
  Statutes.kemikaaleja_kielloista_rajoituksista,
  Statutes.alkoholijuomien_anniskeluluvan_myont,
  Statutes.tilaviini_nimityksen_kayttamisesta,
  Statutes.pohjoismaisen_hammashoitomateriaalie,
  Statutes.sairausvakuutuksen_sairaanhoitomaksu,
  Statutes.sosiaali_terveysministerion_ilmoitus_2009,
  Statutes.maatalousyrittajien_tyoterveyshuollo,
  Statutes.metsaalan_palkkatilastolautakunnasta,
  Statutes.terveydenhuollon_laitteista_tarvikke_2007,
  Statutes.kansanelakelaitoksen_sisainen_kuntou,
  Statutes.viron_kanssa_sosiaaliturvasta_2006,
  Statutes.viron_kanssa_sosiaaliturvasta_2006_413,
  Statutes.liettuan_kanssa_sosiaaliturvasta_2006,
  Statutes.tyontekijain_elakelain_muuttamisesta,
  Statutes.vakuutetun_sairausvakuutusmaksun_tyo,
  Statutes.tapaturmalautakunnasta_kumoamisesta,
  Statutes.tyontekijain_elakelain_muuttamisesta_2004,
  Statutes.kemiallisten_aineiden_terveysvaaran,
  Statutes.sosiaali_terveysministerion_ilmoitus_2004,
  Statutes.tyoelakekassan_muuttamisesta_keskina,
  Statutes.tartuntatautien_ilmoitusmenettelysta,
  Statutes.terveydenhuollon_laitteista_tarvikke_2003,
  Statutes.alkoholijuomien_anniskeluajan_jatkam_2002,
  Statutes.liikennevakuutuslain_muuttamisesta_l,
  Statutes.tupakkatuotteen_haitta_aineiden,
  Statutes.kastroimislain_kumoamisesta,
  Statutes.terveydenhuollon_laitteista_tarvikke_2002,
  Statutes.sosiaali_terveysministerion_ilmoitus_2002,
  Statutes.sosiaali_terveysministerion_ilmoitus_2001,
  Statutes.terveydenhuollon_laitteista_tarvikke_2000,
  Statutes.helsingin_yliopistollisesta_keskussa,
  Statutes.pienyrittajan_vuosilomarahasta_lain,
  Statutes.sosiaali_terveysministerion_ilmoitus_1999,
  Statutes.kaivoslain_n_kumoamisesta,
  Statutes.sosiaali_terveysministerion_ilmoitus_1998,
  Statutes.sosiaali_terveysministerion_ilmoitus_1998_341,
  Statutes.vakuutuspalvelujen_vapaasta_tarjonna,
  Statutes.sosiaali_terveysministerion_paatos_1996_1235,
  Statutes.kanadan_kanssa_sosiaaliturvasopimuks,
  Statutes.sosiaali_terveysministerion_paatos_1995_178,
  Statutes.tapaturmavirastosta_lain_kumoamisest,
  Statutes.naisten_miesten_valisesta_1995,
  Statutes.kansanelakelain_a_ssa,
  Statutes.vakuutuskannan_luovuttamisesta_vasta,
  Statutes.sosiaali_terveysministerion_ilmoitus_1995,
  Statutes.sosiaali_terveysministerion_ilmoitus_1994,
  Statutes.sosiaali_terveysministerion_paatos_1994_1078,
  Statutes.keskioluesta_lain_kumoamisesta,
  Statutes.elakejarjestelman_piiriin_kuuluvien_1994,
  Statutes.sateilylain_muuttamisesta_lain,
  Statutes.huumausainelain_muuttamisesta_lain,
  Statutes.sairausvakuutusasetuksen_n_kumoamise,
  Statutes.sosiaali_terveysministerion_ilmoitus_1994_335,
  Statutes.sosiaali_terveysministerion_ilmoitus_1994_1313,
  Statutes.kemikaalilain_muuttamisesta_lain_1993,
  Statutes.sosiaali_terveysministerion_paatos_1993_43,
  Statutes.kemikaalilain_nojalla_sosiaali
]

private def sosiaaliJaTerveysministerioRullaStatutesPart2 : List StatuteId := [
  Statutes.kansanterveyslaitoksessa_suoritetuis,
  Statutes.sateilyturvakeskuksen_suoritteista_p_1993,
  Statutes.liikennevakuutuslain_perusteella_kor,
  Statutes.sosiaalihuoltoasetuksen_n_momentin,
  Statutes.kansanterveyslain_voimaanpanosta_lai,
  Statutes.vakuutusyhtioasetuksen_a_n,
  Statutes.kansanelakeasetuksen_n_kumoamisesta,
  Statutes.reumatautisten_hoitolaitosten_valtio_1992,
  Statutes.lesken_koulutustuesta_kumoamisesta,
  Statutes.lyhytaikaisissa_tyosuhteissa_olevien_1992,
  Statutes.kuntoutusrahalain_n_valiaikaisesta,
  Statutes.kaatumatautisten_hoitolaitosten_valt_1992,
  Statutes.kotiuttamisrahalain_kumoamisesta,
  Statutes.lapsilisalain_n_momentin,
  Statutes.tartuntatautiasetuksen_n_kumoamisest,
  Statutes.vakuutusyhtiolain_a_luvun,
  Statutes.lastensuojelulain_n_kumoamisesta,
  Statutes.virkojen_siirtamisesta_eraan,
  Statutes.tapaturmaviraston_virkojen_lakkautta,
  Statutes.erikoislaakarin_tutkinnosta_erikoish,
  Statutes.alkoholi_huumeneuvostosta_valtioneuv,
  Statutes.sairaalamaksujen_perimisesta_ulosott,
  Statutes.alkoholilain_ssa_tarkoitettujen,
  Statutes.kasvatus_ynna_muiden,
  Statutes.sosiaali_terveyshallituksen_virkojen_1991_457,
  Statutes.tarkastuslautakunnan_virkojen_nimien,
  Statutes.sosiaali_terveyshallituksen_virkojen_1991_929,
  Statutes.katilontoimen_harjoittamisesta_synny,
  Statutes.tapaturmaviraston_virkojen_nimien,
  Statutes.mielisairaaloiden_virkojen_nimien,
  Statutes.sosiaaliavustajista_kumoamisesta,
  Statutes.kansanelakeasetuksen_n_momentin,
  Statutes.raittiustyoasetuksen_saannosten_kumo,
  Statutes.kansanterveysasetuksen_a_n,
  Statutes.kansanterveyslain_n_momentin,
  Statutes.raittiustyolain_n_momentin,
  Statutes.vuodelta_suoritettavasta_korotuksest,
  Statutes.sosiaali_terveysministerion_hallinno_1990_253,
  Statutes.tapaturmaviraston_virkojen_nimien_1990,
  Statutes.sosiaalihallituksen_virkojen_nimien,
  Statutes.tapaturmaviraston_virkojen_nimien_1990_183,
  Statutes.tapaturmaviraston_virkojen_nimien_1990_687,
  Statutes.kasvatuslaitoksista_n_momentin,
  Statutes.maatalousyrittajien_elakelain_n,
  Statutes.lasten_paivahoidosta_lain,
  Statutes.sosiaali_terveysministerion_paatos_1989_1302,
  Statutes.sosiaali_terveysministerion_hallinno_1989_479,
  Statutes.sosiaali_terveysministerion_hallinno_1989_230,
  Statutes.laakintohallituksen_eraan_viran,
  Statutes.tapaturmaviraston_virkojen_nimien_1989,
  Statutes.pienyrittajan_vuosilomarahasta_lain_1989,
  Statutes.lastensuojeluasetuksen_n_kumoamisest,
  Statutes.terveydenhoitolain_n_momentin,
  Statutes.tyoaikalain_muuttamisesta,
  Statutes.tyoneuvostosta_tyosuojelun_poikkeusl_1987,
  Statutes.valmisteen_laakkeenomaisen_kayttotar,
  Statutes.sosiaaliministerion_vakuutusosastost,
  Statutes.lyhytaikaisissa_tyosuhteissa_olevien_1986,
  Statutes.sosiaali_terveysministerion_paatos_1986_640,
  Statutes.sosiaali_terveysministerion_paatos_1986_745,
  Statutes.paatos_valtionosuuden_suorittamisest,
  Statutes.rintamaveteraanien_varhaiselakelauta,
  Statutes.paatos_tyontekijain_elakelain_1984_364,
  Statutes.tapaturmavakuutuslain_ammattitautila,
  Statutes.lapsen_elatuksen_turvaamisesta_1983,
  Statutes.aluesairaaloiden_sairasmajojen_lakka_1983,
  Statutes.paatos_raittius_alkoholiasiain,
  Statutes.nuorten_tyontekijain_suojelusta,
  Statutes.terveydenhoitoasetuksen_n_momentin,
  Statutes.tyosuojeluhallinnosta_n_kumoamisesta,
  Statutes.invaliidihuoltolaissa_tarkoitetusta_1983,
  Statutes.kansanelakelaissa_saadetyn_apulisan,
  Statutes.keskussairaaloiden_rakentamisesta_la
]

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (173 statutes). -/
def sosiaaliJaTerveysministerioRullaStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioRullaStatutesPart1 ++ sosiaaliJaTerveysministerioRullaStatutesPart2

private theorem sosiaaliJaTerveysministerioRullaStatutes_length : sosiaaliJaTerveysministerioRullaStatutes.length = 173 := by
  simp only [sosiaaliJaTerveysministerioRullaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex lifecycles for flagship STM repeal acts in this roll:
    - Student Aid Appeal Board Repeal Act (1153/2025): issued 5.12.2025, eff. 1.1.2026
    - Adult Education Allowance Repeal Act (274/2024): issued 30.5.2024, eff. 1.6.2024
    - Job Alternation Leave Repeal Act (275/2024): issued 30.5.2024, eff. 1.8.2024 -/
inductive STMRullaInstrument where
  | studentAidAppealBoardRepeal2025
  | adultEducationAllowanceRepeal2024
  | jobAlternationLeaveRepeal2024
  deriving DecidableEq, Repr

def stmRullaStatute : STMRullaInstrument → StatuteId
  | .studentAidAppealBoardRepeal2025 => Statutes.opintotuen_muutoksenhakulautakunnast_2025
  | .adultEducationAllowanceRepeal2024 => Statutes.aikuiskoulutusetuuksista_lain_kumoam
  | .jobAlternationLeaveRepeal2024 => Statutes.vuorotteluvapaalain_kumoamisesta

def stmRullaLifecycle : STMRullaInstrument → StatuteLifecycle
  | .studentAidAppealBoardRepeal2025 => {
      enactedOn := { year := 2025, month := 12, day := 5 }
      inForce := { validFrom := { year := 2026, month := 1, day := 1 }, validTo := none }
    }
  | .adultEducationAllowanceRepeal2024 => {
      enactedOn := { year := 2024, month := 5, day := 30 }
      inForce := { validFrom := { year := 2024, month := 6, day := 1 }, validTo := none }
    }
  | .jobAlternationLeaveRepeal2024 => {
      enactedOn := { year := 2024, month := 5, day := 30 }
      inForce := { validFrom := { year := 2024, month := 8, day := 1 }, validTo := none }
    }

def isSTMRullaInForceOn (inst : STMRullaInstrument) (d : Date) : Bool :=
  (stmRullaLifecycle inst).inForce.contains d

/-- Semantic repeal edges for the 2024 STM social-benefit repeals:
    - Act 274/2024 repeals the Adult Education Allowance Act (1276/2000) effective 1.6.2024.
    - Act 275/2024 repeals the Job Alternation Leave Act (1305/2002) effective 1.8.2024. -/
def stm2024RepealEdges : List RepealEdge := [
  { repealingStatute := "274/2024", repealedStatute := "1276/2000",
    effectiveOn := { year := 2024, month := 6, day := 1 } },
  { repealingStatute := "275/2024", repealedStatute := "1305/2002",
    effectiveOn := { year := 2024, month := 8, day := 1 } }
]

theorem stm_rulla_rules_and_registry :
    sosiaaliJaTerveysministerioRullaStatutes.length = 173 ∧
    (stmRullaStatute .adultEducationAllowanceRepeal2024).rank = .actOfParliament ∧
    isSTMRullaInForceOn .adultEducationAllowanceRepeal2024 { year := 2024, month := 6, day := 1 } = true ∧
    isSTMRullaInForceOn .jobAlternationLeaveRepeal2024 { year := 2024, month := 7, day := 31 } = false := by
  exact ⟨sosiaaliJaTerveysministerioRullaStatutes_length, rfl, by decide, by decide⟩

end FinnishLaw.Roll.SosiaaliJaTerveysministerioRulla
