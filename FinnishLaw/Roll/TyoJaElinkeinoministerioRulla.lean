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
# Ministry of Economic Affairs & Employment Statutory Roll Catalogue & Repeal Rules (241 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (241 catalogued statutes):
- Laki koulutuksen korvaamisesta annetun lain kumoamisesta (1388/2025): `/akn/fi/act/statute-consolidated/2025/1388/fin@`
- Laki taloudellisesti tuetusta ammatillisen osaamisen kehittämisestä annetun lain kumoamisesta (1387/2025): `/akn/fi/act/statute-consolidated/2025/1387/fin@`
- Laki eräiden polttoaineiden elinkaarenaikaisten kasvihuonekaasupäästöjen vähentämisestä annetun lain kumoamisesta (844/2024): `/akn/fi/act/statute-consolidated/2024/844/fin@`
- Laki Työkanava Oy -nimisestä osakeyhtiöstä annetun lain kumoamisesta (726/2024): `/akn/fi/act/statute-consolidated/2024/726/fin@`
- Laki sosiaalisista yrityksistä annetun lain kumoamisesta (372/2023): `/akn/fi/act/statute-consolidated/2023/372/fin@`
- Laki kuluttajaneuvonnasta annetun lain kumoamisesta (1081/2018): `/akn/fi/act/statute-consolidated/2018/1081/fin@`
-/

namespace FinnishLaw.Roll.TyoJaElinkeinoministerioRulla

open FinnishLaw.Core

private def tyoJaElinkeinoministerioRullaStatutesPart1 : List StatuteId := [
  Statutes.sahkon_lammon_yhteistuotannon,
  Statutes.atomivastuulain_n_mukaisesta,
  Statutes.koulutuksen_korvaamisesta_lain,
  Statutes.taloudellisesti_tuetusta_ammatillise,
  Statutes.uusiutuvien_polttoaineiden_kayton,
  Statutes.teollisuussijoitus_oy_nimisesta_2025,
  Statutes.polttoaineiden_elinkaarenaikaisten_k,
  Statutes.tyokanava_oy_nimisesta,
  Statutes.merityosopimuslain_luvun_n,
  Statutes.julkisesta_tyovoima_yrityspalvelusta,
  Statutes.yritystukien_tutkimusjaostosta_valti,
  Statutes.sosiaalisista_yrityksista_lain,
  Statutes.yritys_yhteisotietolain_n,
  Statutes.tasavallan_venajan_federaation,
  Statutes.todistelun_turvaamisesta_teollis_2023,
  Statutes.oikeudenkaymiskaaren_muuttamisesta_l,
  Statutes.rikoslain_luvun_n_2023,
  Statutes.ulosottokaaren_luvun_n,
  Statutes.patenttilain_muuttamisesta_lain,
  Statutes.yritysten_maaraaikaisesta_kustannust,
  Statutes.ydinvastuulain_muuttamisesta_lain,
  Statutes.julkisesta_tyovoima_yrityspalvelusta_2020,
  Statutes.merityosopimuslain_luvun_muuttamises,
  Statutes.tulenaran_selluloidin_varastossapido,
  Statutes.kaasulaiteasetuksen_kumoamisesta,
  Statutes.uusiutuvilla_energialahteilla_tuotet_2018,
  Statutes.siirtolaistarkastuksen_yksinkertaist,
  Statutes.tuulivoiman_kompensaatioalueista_lai,
  Statutes.kilpailulain_muuttamisesta_lain,
  Statutes.kuluttajaneuvonnasta_lain_kumoamises,
  Statutes.markkinoille_saatettavien_savukkeens,
  Statutes.sahkontoimitusten_selvityksesta_mitt,
  Statutes.haja_asutusalueiden_vahittaiskaupan,
  Statutes.uusiutuvilla_energialahteilla_tuotet_2016,
  Statutes.tyo_elinkeinoministerion_ilmoitus_2016,
  Statutes.ydinjatteiden_loppusijoituksen_turva,
  Statutes.ydinenergian_kayton_turvajarjestelyi,
  Statutes.ydinvoimalaitoksen_valmiusjarjestely,
  Statutes.ydinvoimalaitoksen_turvallisuudesta,
  Statutes.vahittaiskaupan_parturi_kampaamoliik,
  Statutes.teknologian_tutkimuskeskus_vtt_2014,
  Statutes.tyo_elinkeinoministerion_koulutus_2014,
  Statutes.standardisoimislain_teknisten_maaray,
  Statutes.tieteellis_teknisesta_yhteistyosta,
  Statutes.tasavallan_hallituksen_venajan_2014,
  Statutes.kotitalouksien_sahkouunien_energiame,
  Statutes.uusiutuvilla_energialahteilla_tuotet_2014,
  Statutes.kuluttajatutkimuskeskuksen_maksullis,
  Statutes.kotitaloustyontekijan_tyosuhteesta_l,
  Statutes.tieteellis_teknisesta_yhteistyosta_2013,
  Statutes.kotitalouksien_sahkokayttoisten_kuiv,
  Statutes.kotitalouslamppujen_energiamerkinnas,
  Statutes.tyo_elinkeinoministerion_ilmoitus_2013,
  Statutes.dimetyylifumaraatti_nimista_biosidia,
  Statutes.venajan_federaation_kanssa_2012,
  Statutes.pienten_keskisuurten_yritysten_2012,
  Statutes.kotitalouksien_sahkokayttoisten_jaak,
  Statutes.kotitalouksien_sahkokayttoisten_pyyk,
  Statutes.astianpesukoneiden_energiamerkinnass,
  Statutes.mallioikeuslain_muuttamisesta_lain,
  Statutes.kotitalouksien_sahkokayttoisten_jaak_2010,
  Statutes.loistelamppujen_virranrajoittimien_e,
  Statutes.magneettilelujen_varoitusmerkinnoist,
  Statutes.merityoaikalain_muuttamisesta_lain,
  Statutes.puolustustaloudellisesta_suunnittelu_2008,
  Statutes.kauppa_teollisuusministerion_lisaain,
  Statutes.kauppa_teollisuusministerion_vieraid,
  Statutes.patenttilain_muuttamisesta_lain_2007,
  Statutes.kauppa_teollisuusministerion_lastenr_2006,
  Statutes.kauppa_teollisuusministerion_elintar_2006_389,
  Statutes.kauppa_teollisuusministerion_silliva,
  Statutes.patenttilain_muuttamisesta_lain_2006,
  Statutes.kauppa_teollisuusministerion_kalasta,
  Statutes.kauppa_teollisuusministerion_etikast,
  Statutes.kauppa_teollisuusministerion_elintar_2005_1003,
  Statutes.kauppa_teollisuusministerion_elintar_2005_144,
  Statutes.ammoniumnitraattiasetuksen_kumoamise,
  Statutes.kuljetusten_alueellisesta_tukemisest_2004,
  Statutes.elintarvikkeiden_pakkausmerkinnoista,
  Statutes.patenttiyhteistyosopimuksen_artiklan,
  Statutes.ydinenergialain_muuttamisesta_lain,
  Statutes.erityisvalmisteasetuksen_kumoamisest,
  Statutes.kauppa_teollisuusministerion_elohope,
  Statutes.sahkouunien_energiankulutuksen_osoit,
  Statutes.kuljetusten_alueellisesta_tukemisest_2002,
  Statutes.pitkaaikaistyottomien_omaehtoisen_op_2002,
  Statutes.tyoelaman_tutkimuspolitiikan_neuvott,
  Statutes.kauppa_teollisuusministerion_elintar_2001,
  Statutes.kuljetusten_alueellisesta_tukemisest_2001,
  Statutes.tyottomien_aloitteellisuuden_tukemis,
  Statutes.valtioneuvoston_tyollisyysehtopaatok,
  Statutes.pientyonantajien_palvelukeskuksesta_2000,
  Statutes.elintarvikkeen_kasittelysta_ionisoiv,
  Statutes.kuljetusten_alueellisesta_tukemisest_2000,
  Statutes.tyollisyysperusteisista_kunnallisist,
  Statutes.jalometallituotteista_kumoamisesta,
  Statutes.tyovoima_avustajista_kumoamisesta,
  Statutes.postipankista_lain_kumoamisesta,
  Statutes.energiapolitiikan_neuvostosta_valtio,
  Statutes.hankevientiin_liittyvaan_tarjoustoim
]

private def tyoJaElinkeinoministerioRullaStatutesPart2 : List StatuteId := [
  Statutes.ydinenergialain_n_muuttamisesta_1999,
  Statutes.teollisuusneuvostosta_kumoamisesta,
  Statutes.jaateloasetuksen_kumoamisesta,
  Statutes.kera_oyj_nimisesta,
  Statutes.vapaaehtoisista_huutokaupoista_lahem,
  Statutes.aidinmaidonkorvikkeesta_vierotusvalm,
  Statutes.lastenruoka_kumoamisesta,
  Statutes.kauppa_teollisuusministerion_paatos_1997_88,
  Statutes.valtioneuvoston_oikeudesta_luovuttaa_1997,
  Statutes.teknillisen_tarkastuskeskuksen_muutt,
  Statutes.kauppa_teollisuusministerion_ilmoitu,
  Statutes.lyijyvalkoisen_lyijysulfaatin_kayton,
  Statutes.tyoturvallisuuslain_nestemaisen_type,
  Statutes.tyoministerion_paatos_vaarallisen,
  Statutes.kauppa_teollisuusministerion_paatos_1996_651,
  Statutes.kauppa_teollisuusministerion_ohjeet,
  Statutes.valtioneuvoston_paatoksen_joka,
  Statutes.jarjestysohjeista_tekoainetta_viskoo,
  Statutes.elintarvikkeen_kanssa_kosketukseen_1996,
  Statutes.tyoneuvoston_kasiteltavista_asioista,
  Statutes.elintarvikkeiden_vieraista_aineista,
  Statutes.metsa_uittotyontekijain_yhteisasunno_1996,
  Statutes.sahkotarkastuskeskuksesta_kumoamises,
  Statutes.lihavalmisteasetuksen_kumoamisesta,
  Statutes.liha_kumoamisesta,
  Statutes.tavaramerkkilain_muuttamisesta_lain,
  Statutes.i_kuappa_teollisuusministerion,
  Statutes.tyollisyyspoliittisesta_rakennetuest_1995,
  Statutes.tyoministerion_paatos_tyosuojelun,
  Statutes.marja_hedelma_kasvisvalmisteista,
  Statutes.maitojauheesta_kumoamisesta,
  Statutes.hunajasta_kumoamisesta,
  Statutes.energia_avustuksista_lain,
  Statutes.kananmuna_kumoamisesta,
  Statutes.voiasetuksen_kumoamisesta,
  Statutes.tyoturvallisuuslain_riipputelineisii,
  Statutes.kauppa_teollisuusministerion_paatos_1995_477,
  Statutes.liikkuvasta_kaupasta_lain,
  Statutes.sahkolaitteiden_hyvaksynnasta_valvon,
  Statutes.tavaramerkkilain_a_luvun,
  Statutes.elinkeinon_harjoittamisen_oikeudesta,
  Statutes.elintarvikevirastosta_lain_n,
  Statutes.i_kauppa_teollisuusministerion,
  Statutes.kauppa_teollisuusministerion_paatos_1994_85,
  Statutes.kauppa_teollisuusministerion_paatos_1994_54,
  Statutes.kemijoen_vesistossa_olevan,
  Statutes.ydinvastuulain_muuttamisesta_lain_1994,
  Statutes.kauppa_teollisuusministerion_ilmoitu_1994,
  Statutes.ydinenergialain_muuttamisesta_lain_1994,
  Statutes.patenttilain_muuttamisesta_lain_1994,
  Statutes.pienille_keskisuurille_yrityksille,
  Statutes.kauppa_teollisuusministerion_paatos_1993_434,
  Statutes.julkisista_hankinnoista_lain,
  Statutes.vaarallisten_kemikaalien_luokitukses,
  Statutes.kauppa_teollisuusministerion_virkoje_1993,
  Statutes.viranomaisten_tehtavista_aineiden,
  Statutes.siirtolaisvalityksesta_lain_kumoamis,
  Statutes.patentti_rekisterihallituksen_suorit,
  Statutes.geologian_tutkimuskeskuksen_suoritte_1993,
  Statutes.yhteisantennilaitosten_tarkastuksist,
  Statutes.teknilliselle_tarkastuskeskukselle_s_1993,
  Statutes.kuluttajaneuvonnan_kunnassa_lain,
  Statutes.mittatekniikan_keskukselle_suoritett,
  Statutes.ulkomaisten_investointien_neuvottelu,
  Statutes.lisenssivirastosta_kumoamisesta,
  Statutes.tyovoimapalvelulain_tyosuojelun_valv,
  Statutes.tyoturvallisuuslain_muuttamisesta_la,
  Statutes.yhteistoimintasopimuksia_tekevista_v,
  Statutes.siirtolaisvalityksesta_lain_kumoamis_1993,
  Statutes.valtiontakuukeskuksesta_n_kumoamises,
  Statutes.sahkolain_muuttamisesta_lain,
  Statutes.matkailun_edistamiskeskuksesta_lain,
  Statutes.tyoministerion_virkojen_nimien,
  Statutes.virkojen_lakkauttamisesta_perustamis_1992,
  Statutes.paluumuuton_pohjoismaista_tapahtuvan,
  Statutes.tyoministerion_tehtavista_eraissa,
  Statutes.tyohallinnon_palvelumaksuista_kumoam,
  Statutes.kulutustavaroiden_alkuperamaan_ilmoi_1992,
  Statutes.teollisuussihteereista_lain_kumoamis,
  Statutes.kauppa_teollisuusministerion_paatos_1992_136,
  Statutes.tyosuojeluhallituksen_suoritteista_p_1992,
  Statutes.vitamiinien_muiden_aineiden,
  Statutes.matkailun_edistamiskeskuksesta_n,
  Statutes.teollisuusammateissa_olevain_tyontek,
  Statutes.tyosopimuksen_irtisanomismenettelyst,
  Statutes.hyodyllisyysmallioikeudesta_lain_pat,
  Statutes.kauppa_teollisuusministerion_paatos_1991_1025,
  Statutes.virkojen_lakkauttamisesta_perustamis_1991_998,
  Statutes.kauppa_teollisuusministerion_hallinn_1991,
  Statutes.lain_jolla_kielletaan,
  Statutes.tyosuojeluhallinnon_virkojen_nimien,
  Statutes.atomivastuulain_muuttamisesta_lain,
  Statutes.atomivastuulain_muuttamisesta_lain_1991,
  Statutes.metsa_uittotoissa_suoritettavasta_1991,
  Statutes.raakapuun_mittaus_valvontatoimesta_1991,
  Statutes.makeutusaineasetuksen_kumoamisesta,
  Statutes.elinkeinon_harjoittamisen_oikeudesta_1991,
  Statutes.kaivoslain_n_kumoamisesta_1991,
  Statutes.kauppa_teollisuusministerion_hallinn_1990_128,
  Statutes.kauppa_teollisuusministerion_hallinn_1990_933
]

private def tyoJaElinkeinoministerioRullaStatutesPart3 : List StatuteId := [
  Statutes.tyoministerion_hallinnonalaan_kuuluv_1990,
  Statutes.tyosuojeluhallinnon_virkojen_nimien_1990,
  Statutes.tyoministerion_virkojen_nimien_1990,
  Statutes.elinkeinohallituksen_maksuasetuksen,
  Statutes.kuluttajaneuvonnan_kunnassa_lain_1990,
  Statutes.kauppa_teollisuusministerion_hallinn_1989,
  Statutes.romanian_kanssa_tehdyn_1989,
  Statutes.kauppa_teollisuusministerion_sen_1989_83,
  Statutes.patentti_rekisterihallituksen_virkoj,
  Statutes.atomivastuulain_muuttamisesta_lain_1989,
  Statutes.patentti_rekisterihallituksen_eraan_1989,
  Statutes.kuluttajaneuvonnan_kunnassa_saannost,
  Statutes.tyonvalityslain_n_kumoamisesta,
  Statutes.tyosopimuslain_n_hoitovapaata,
  Statutes.tyollisyyskoulutuksesta_luvun_kumoam,
  Statutes.ammatinvalinnanohjauksesta_lain_n,
  Statutes.tyollisyyskoulutuksesta_lain_n,
  Statutes.ulkomaisen_harjoittelun_tukemiseen,
  Statutes.porin_kotkan_kaupungeissa,
  Statutes.luottoehdoista_tavaroiden_osamaksuka,
  Statutes.merenkulkulaitoksen_virkojen_nimien_1988,
  Statutes.energiapolitiikan_neuvostosta_kumoam,
  Statutes.tyovoima_asiain_piiri_1988_568,
  Statutes.tyovoimaopistosta_lain_n,
  Statutes.elinkeinohallituksen_paatos_kosmeett,
  Statutes.palveluksessa_olevien_konekirjoittaj,
  Statutes.tyosuojeluhallinnosta_lain_saannoste,
  Statutes.paatos_juustojen_tuontimaksujen,
  Statutes.patenttilain_muuttamisesta_lain_1985,
  Statutes.kauppa_teollisuusministerion_paatos_1985_47,
  Statutes.paatos_selluloosasta_suoritettavasta,
  Statutes.paatos_maidon_vientikustannusmaksun,
  Statutes.aluksista_aiheutuvista_oljyvahingois_1984,
  Statutes.paatos_tavaroista_suoritettavasta_1984,
  Statutes.pitkaaikaistyottomien_tyohonsijoitta,
  Statutes.paatos_sianlihan_vientikustannusmaks,
  Statutes.paatos_juustojen_tuontimaksujen_1984,
  Statutes.paatos_juustojen_tuontimaksujen_1984_963,
  Statutes.paatos_hinnanerojen_perimisesta_1983,
  Statutes.sahkovirran_kehittamista_siirtoa,
  Statutes.polttoainekeskuksesta_kumoamisesta
]

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (241 statutes). -/
def tyoJaElinkeinoministerioRullaStatutes : List StatuteId :=
  tyoJaElinkeinoministerioRullaStatutesPart1 ++ tyoJaElinkeinoministerioRullaStatutesPart2 ++ tyoJaElinkeinoministerioRullaStatutesPart3

private theorem tyoJaElinkeinoministerioRullaStatutes_length : tyoJaElinkeinoministerioRullaStatutes.length = 241 := by
  simp only [tyoJaElinkeinoministerioRullaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex lifecycles for flagship TEM repeal acts in this roll:
    - Training Compensation Repeal Act (1388/2025): issued 22.12.2025, eff. 1.1.2026
    - Työkanava Oy Repeal Act (726/2024): issued 5.12.2024, eff. 1.1.2025
    - Social Enterprises Repeal Act (372/2023): issued 23.3.2023, eff. 1.7.2023 -/
inductive TEMRullaInstrument where
  | trainingCompensationRepeal2025
  | tyokanavaOyRepeal2024
  | socialEnterprisesRepeal2023
  deriving DecidableEq, Repr

def temRullaStatute : TEMRullaInstrument → StatuteId
  | .trainingCompensationRepeal2025 => Statutes.koulutuksen_korvaamisesta_lain
  | .tyokanavaOyRepeal2024 => Statutes.tyokanava_oy_nimisesta
  | .socialEnterprisesRepeal2023 => Statutes.sosiaalisista_yrityksista_lain

def temRullaLifecycle : TEMRullaInstrument → StatuteLifecycle
  | .trainingCompensationRepeal2025 => {
      enactedOn := { year := 2025, month := 12, day := 22 }
      inForce := { validFrom := { year := 2026, month := 1, day := 1 }, validTo := none }
    }
  | .tyokanavaOyRepeal2024 => {
      enactedOn := { year := 2024, month := 12, day := 5 }
      inForce := { validFrom := { year := 2025, month := 1, day := 1 }, validTo := none }
    }
  | .socialEnterprisesRepeal2023 => {
      enactedOn := { year := 2023, month := 3, day := 23 }
      inForce := { validFrom := { year := 2023, month := 7, day := 1 }, validTo := none }
    }

def isTEMRullaInForceOn (inst : TEMRullaInstrument) (d : Date) : Bool :=
  (temRullaLifecycle inst).inForce.contains d

/-- Semantic repeal edge: Act 726/2024 repeals the Työkanava Oy Act (242/2022) on 1.1.2025. -/
def tyokanavaRepealEdge : RepealEdge := {
  repealingStatute := "726/2024"
  repealedStatute := "242/2022"
  effectiveOn := { year := 2025, month := 1, day := 1 }
}

theorem tem_rulla_rules_and_registry :
    tyoJaElinkeinoministerioRullaStatutes.length = 241 ∧
    (temRullaStatute .trainingCompensationRepeal2025).rank = .actOfParliament ∧
    isTEMRullaInForceOn .trainingCompensationRepeal2025 { year := 2026, month := 1, day := 1 } = true ∧
    isTEMRullaInForceOn .trainingCompensationRepeal2025 { year := 2025, month := 12, day := 31 } = false := by
  exact ⟨tyoJaElinkeinoministerioRullaStatutes_length, rfl, by decide, by decide⟩

end FinnishLaw.Roll.TyoJaElinkeinoministerioRulla
