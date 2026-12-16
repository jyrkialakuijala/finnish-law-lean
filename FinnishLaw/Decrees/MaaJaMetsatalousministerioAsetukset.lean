import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of Agriculture and Forestry Decree Expansion (182 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 182 live consolidated decrees):
- Valtioneuvoston asetus yhteisen maatalouspolitiikan strategiasuunnitelman hallinnoinnista (1376/2022): `/akn/fi/act/statute-consolidated/2022/1376/fin@20260859`
- Maa- ja metsätalousministeriön asetus tuettavaa rakentamista koskevista paloteknisistä vaatimuksista (265/2019): `/akn/fi/act/statute-consolidated/2019/265/fin@`
- Maa- ja metsätalousministeriön asetus tuettavien hevostalousrakennusten rakennusteknisistä ja toiminnallisista vaatimuksista (588/2015): `/akn/fi/act/statute-consolidated/2015/588/fin@`
- Maa- ja metsätalousministeriön asetus pakasteista (818/2012): `/akn/fi/act/statute-consolidated/2012/818/fin@20160275`
- Valtioneuvoston asetus vuohien suojelusta (589/2010): `/akn/fi/act/statute-consolidated/2010/589/fin@`
- Valtioneuvoston asetus viljeltävien kalojen suojelusta (812/2010): `/akn/fi/act/statute-consolidated/2010/812/fin@`
- Valtioneuvoston asetus tulvariskien hallinnasta (659/2010): `/akn/fi/act/statute-consolidated/2010/659/fin@20251128`
- Valtioneuvoston asetus elintarviketalouden laatujärjestelmien kehittämisen avustamisesta (638/2008): `/akn/fi/act/statute-consolidated/2008/638/fin@20130315`
-/

namespace FinnishLaw.Decrees.MaaJaMetsatalousministerioAsetukset

open FinnishLaw.Core

private def maaJaMetsatalousministerioAsetuksetStatutesPartA : List StatuteId := [
  Statutes.yhteisen_maatalouspolitiikan_strateg,
  Statutes.tuettavaa_rakentamista_paloteknisist,
  Statutes.tuettavien_hevostalousrakennusten_ra,
  Statutes.pakasteista,
  Statutes.vuohien_suojelusta,
  Statutes.viljeltavien_kalojen_suojelusta,
  Statutes.tulvariskien_hallinnasta,
  Statutes.elintarviketalouden_laatujarjestelmi,
  Statutes.bioenergiatuotannon_avustamisesta,
  Statutes.tilatukijarjestelman,
  Statutes.maa_elintarviketalouden_tutkimuskesk,
  Statutes.tuettavaa_rakentamista_lypsykarjarak,
  Statutes.a_luokan_elaintautien,
  Statutes.vapaaehtoisesta_elainten_terveysvalv,
  Statutes.koriste_monikayttokasvien_varmennetu,
  Statutes.rahoittamien_elaintukien_valvonnasta,
  Statutes.vesiston_vesiympariston_kayttoa,
  Statutes.riistahallinnosta,
  Statutes.turkiselainten_suojelusta,
  Statutes.maitotuotteiden_hedelmien_vihanneste,
  Statutes.lannoitevalmisteista,
  Statutes.tuettavaa_rakentamista_sikaloiden,
  Statutes.paivittaistavarakauppapalveluiden_tu,
  Statutes.porotaloutta_kohdanneiden_vahinkojen_2016,
  Statutes.metsahallituksen_kirjanpidosta_tilin,
  Statutes.laakeaineiden_kayton_kieltamisesta,
  Statutes.strutsielainten_suojelusta,
  Statutes.pakatusta_vedesta,
  Statutes.sokerialan_valiaikaisen_monipuolista,
  Statutes.kiinteistotoimitusmaksusta,
  Statutes.tuettavaa_rakentamista_siipikarjatal,
  Statutes.tuettavaa_rakentamista_ymparistonsuo,
  Statutes.elainten_tunnistamisesta_rekisteroin,
  Statutes.valvottaviksi_elaintaudeiksi_nimetty,
  Statutes.lohenkalastuksen_rajoituksista,
  Statutes.maataloustuotteiden_hintaselvityksii,
  Statutes.tuettavaa_rakentamista_lammas,
  Statutes.luonnonvarakeskuksesta,
  Statutes.tuettavaa_rakentamista_turkistuotant,
  Statutes.riistavahingoista,
  Statutes.maa_elintarviketalouden_maaseudun_2012,
  Statutes.kalkkunoiden_suojelusta,
  Statutes.ankkojen_hanhien_suojelusta,
  Statutes.patoturvallisuudesta,
  Statutes.valtakunnallisen_maaseudun_kehittami,
  Statutes.tilakohtaisen_sokerijuurikkaan_lisao,
  Statutes.vesihuollon_patojen_turvallisuuden,
  Statutes.jasenvaltioiden_valisiin_elainten,
  Statutes.maanmittauslaitoksesta,
  Statutes.ampumakokeesta,
  Statutes.metsahallituksesta,
  Statutes.elintarvikkeita_vaatimuksista,
  Statutes.timotein_siementuotannon_tuen,
  Statutes.yhteison_osaksi_rahoittamista,
  Statutes.tilatukioikeuksien_hakumenettelysta,
  Statutes.kaytossa_oleville_kasvinsuojeluainei,
  Statutes.ymparistokorvauksen_luonnonhaittakor,
  Statutes.kasvinsuojeluaineita_testaavien_lait,
  Statutes.maa_metsatalousministeriosta,
  Statutes.ymparistokorvauksen_luonnonhaittakor_2025,
  Statutes.vesihuollosta,
  Statutes.tuettavaa_rakentamista_lihakarjarake,
  Statutes.luonnonhaittakorvauksesta,
  Statutes.turkiselaimissa_esiintyvan_h5,
  Statutes.maatilojen_neuvontapalveluista,
  Statutes.koirien_tunnistamisesta_rekisteroinn,
  Statutes.vihanneskasvien_taimiaineiston_tuott,
  Statutes.koristekasvien_taimiaineiston_tuotta,
  Statutes.ei_tuotannollisia_investointeja_2015,
  Statutes.elaimista_saatavista_sivutuotteista,
  Statutes.metsastyslaissa_saadetyista_poikkeus,
  Statutes.kaupanvahvistajista,
  Statutes.zoonoosikeskuksesta,
  Statutes.kasvihuonetuotannon_tuesta_vuonna,
  Statutes.vuodelta_maksettavasta_etela,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2025,
  Statutes.vuodelta_maksettavasta_etela_2025,
  Statutes.hedelmataysmehuista_tietyista_vastaa,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2024,
  Statutes.vuodelta_maksettavasta_etela_2024,
  Statutes.ymparistokorvauksen_luonnonhaittakor_2023,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2023,
  Statutes.vuodelta_maksettavasta_etela_2023,
  Statutes.hevoskasvatuksen_hevosurheilun_edist,
  Statutes.maatalouden_investointien_hyvaksytta,
  Statutes.vuodelta_maksettavasta_etela_2022,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2022,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2021,
  Statutes.siemenseoksista,
  Statutes.kaupalliselle_kalastukselle_kalankas,
  Statutes.valtionavustuksesta_elaimen_omistaja
]

private def maaJaMetsatalousministerioAsetuksetStatutesPartB : List StatuteId := [
  Statutes.kaupan_pitamisen_vaatimuksista,
  Statutes.ravintolisista,
  Statutes.paikkatietoinfrastruktuurista,
  Statutes.lainojen_saamisten_siirtamisesta,
  Statutes.metsahallituksen_eravalvonnasta,
  Statutes.vuodelta_maksettavasta_mehilaistalou,
  Statutes.maataloustukihakemuksen_siirtamisess,
  Statutes.saaristoisista_hyvinvointialueista,
  Statutes.maataloustukihakemuksen_siirtamisess_2025,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2025,
  Statutes.hedelmahilloista_tietyista_vastaavis,
  Statutes.ymparistokorvauksen_luonnonhaittakor_2024,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2024,
  Statutes.varotoimenpiteista_lintuinfluenssan,
  Statutes.maataloustukihakemuksen_siirtamisess_2024,
  Statutes.saimaannorpan_suojelusta_kaupallisel,
  Statutes.lannoitevalmisteita_toiminnan_harjoi,
  Statutes.elintarvikemarkkinavaltuutetun_toimi,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2023,
  Statutes.maataloustukihakemuksen_siirtamisess_2022,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2022,
  Statutes.mikrobilaakkeiden_kayttoa_koskevien,
  Statutes.varotoimenpiteista_lintuinfluenssan_2021,
  Statutes.eraille_ulkopuolelle_vietaville,
  Statutes.elainperaisten_elintarvikkeiden_vira,
  Statutes.vesiviljelypitopaikkojen_hyvaksymise,
  Statutes.viljelystarkastuksista_naytteenotost,
  Statutes.ymparistokorvauksen_luonnonhaittakor_2015,
  Statutes.tarhattavien_peurojen_suojelusta,
  Statutes.maaseudun_kehittamisohjelman_teknise,
  Statutes.sokerialan_rakenneuudistustuesta_mar,
  Statutes.sokerijuurikkaan_lisaosan_myontamise,
  Statutes.sokerialan_valiaikaisesta_rakenneuud,
  Statutes.tenojoen_naatamojoen_paatsjoen,
  Statutes.eraille_turkistarhaajille_maksettava,
  Statutes.ulkopuolelta_tuotavien_elainten,
  Statutes.hunajasta,
  Statutes.elainlaakarinammatin_harjoittajan_po,
  Statutes.metsakeskuksen_suoritteiden_maksulli,
  Statutes.elainlaakintahuollosta,
  Statutes.tietyista_osittain_kokonaan,
  Statutes.puutavaran_virallisesta_mittauksesta,
  Statutes.uusjakojen_tukemisesta_2024,
  Statutes.kalastonhoitomaksun_keraamisesta,
  Statutes.vapaa_ajankalastuksen_saalisilmoituk,
  Statutes.tuottajaorganisaatioista,
  Statutes.maataloustukihakemuksen_siirtamisess_2023,
  Statutes.poikkeuksellisesta_mukautustuesta_se,
  Statutes.hukkakaurasta_siementuotannossa,
  Statutes.porovahinkolautakunnasta,
  Statutes.vieraslajeista_aiheutuvien_riskien,
  Statutes.poikkeuksellisesta_mukautustuesta_se_2016,
  Statutes.pysyvien_laitumien_ennakkolupamenett,
  Statutes.tiettyjen_hedelmien_vihannesten,
  Statutes.kalastuksenvalvonnasta,
  Statutes.elainten_elaimista_saatavien,
  Statutes.tornionjoen_kalastusalueella_sovelle,
  Statutes.tarhattavien_biisonien_suojelusta,
  Statutes.valtakunnallisten_elainsuojelujarjes,
  Statutes.lihan_kuljetusavustuksesta_vuonna,
  Statutes.metson_teeren_pyyn,
  Statutes.kalastusrajoituksista_saimaalla_vuos,
  Statutes.vuodelta_maksettavasta_lihan,
  Statutes.kalastuksesta_tenojoen_vesistossa,
  Statutes.poronhoitovuodelta_maksettavasta_ela,
  Statutes.kolttalain_mukaisista_enimmaistulora,
  Statutes.vuodelta_maksettavasta_lihan_2025,
  Statutes.riistakeskuksen_riistanhoitoyhdistys,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2025,
  Statutes.kiinteistotietojarjestelman_tulojen,
  Statutes.kiinteistotietojarjestelman_suoritte,
  Statutes.vuodelta_maksettavasta_lihan_2024,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2024,
  Statutes.vuodelta_maksettavasta_lihan_2023,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2023,
  Statutes.erikoiselainlaakarikoulutuksesta,
  Statutes.vuodelta_maksettavasta_lihan_2022,
  Statutes.luonnonmukaisesta_tuotannosta,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2022,
  Statutes.elainyksikoista_eraissa_maaseudun,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2021,
  Statutes.saaristoasiain_neuvottelukunnasta,
  Statutes.metsahallituksen_lainanoton_rajoista,
  Statutes.valiaikaisesta_poikkeuksellisesta_ka,
  Statutes.korvauksen_maksamisesta_kansallisest,
  Statutes.kaupallisista_kalastajista,
  Statutes.elintarvikkeiden_ilmoittamisesta_voi,
  Statutes.kalastuksenvalvojakortista_tunnukses,
  Statutes.seura_harrastuselainten_hyvinvoinnin,
  Statutes.tuotantoelainten_hyvinvoinnin_neuvot,
  Statutes.elintarvikevalvonnan_maksuista
]

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (182 decrees). -/
def maaJaMetsatalousministerioAsetuksetStatutes : List StatuteId :=
  maaJaMetsatalousministerioAsetuksetStatutesPartA ++ maaJaMetsatalousministerioAsetuksetStatutesPartB

/-- Maa- ja metsätalousministeriön asetus tuettavaa rakentamista koskevista paloteknisistä
    vaatimuksista (265/2019) 3 §: Maximum fire compartment floor area for a P3-class supported
    livestock building is 1,000 m². -/
def p3LivestockFireCompartmentCompliant (areaSqm : Nat) : Bool :=
  decide (areaSqm ≤ 1000)

/-- Valtioneuvoston asetus vuohien suojelusta (589/2010) 2 & 4 §:
    A kid (kili) is under 6 months; a young goat (nuori vuohi) is 6–11 months; an individually
    housed adult goat requires at least 1.4 m² (140 dm²) of pen floor area. -/
inductive GoatAgeClass where
  | kid
  | youngGoat
  | adultGoat
  deriving DecidableEq, Repr

def classifyGoatByMonths (ageMonths : Nat) : GoatAgeClass :=
  if ageMonths < 6 then .kid
  else if ageMonths < 12 then .youngGoat
  else .adultGoat

def singleAdultGoatPenCompliant (areaDm2 : Nat) : Bool :=
  decide (areaDm2 ≥ 140)

/-- Valtioneuvoston asetus bioenergiatuotannon avustamisesta (607/2008) 7 §:
    Bioenergy production aid is capped at 45 % base (+10 pp for medium enterprises = 55 %,
    +20 pp for small enterprises = 65 %). -/
inductive BioenergyEnterpriseTier where
  | large
  | medium
  | small
  deriving DecidableEq, Repr

def bioenergyGrantCapPct : BioenergyEnterpriseTier → Nat
  | .large => 45
  | .medium => 55
  | .small => 65

def maxBioenergyGrantCents (tier : BioenergyEnterpriseTier) (eligibleCosts : NatCents) : NatCents :=
  eligibleCosts * bioenergyGrantCapPct tier / 100

theorem mmm_asetukset_rules_and_registry (costs : NatCents) :
    maaJaMetsatalousministerioAsetuksetStatutes.length = 182 ∧
    maxBioenergyGrantCents .large costs ≤ maxBioenergyGrantCents .small costs ∧
    p3LivestockFireCompartmentCompliant 1000 = true ∧
    p3LivestockFireCompartmentCompliant 1001 = false ∧
    classifyGoatByMonths 5 = .kid ∧
    classifyGoatByMonths 8 = .youngGoat ∧
    singleAdultGoatPenCompliant 140 = true ∧
    singleAdultGoatPenCompliant 139 = false ∧
    maxBioenergyGrantCents .medium (euros 100000) = euros 55000 ∧
    maxBioenergyGrantCents .small (euros 100000) = euros 65000 := by
  refine ⟨?_, ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  · simp only [maaJaMetsatalousministerioAsetuksetStatutes, List.length_append]
    rfl
  · dsimp only [maxBioenergyGrantCents, bioenergyGrantCapPct, NatCents]
    omega

end FinnishLaw.Decrees.MaaJaMetsatalousministerioAsetukset
