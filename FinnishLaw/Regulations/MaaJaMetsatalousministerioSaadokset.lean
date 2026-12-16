import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of Agriculture and Forestry Regulations Expansion (173 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 173 live consolidated statutes):
- Valtioneuvoston asetus kasvihuonetuotannon tuen, puutarhatuotteiden varastointituen ja metsämarjojen ja -sienten varastointituen alentamisperusteista (211/2002): `/akn/fi/act/statute-consolidated/2002/211/fin@`
- Valtioneuvoston asetus varastoitujen metsämarjojen ja -sienten määrien muuntamisesta tuoreita marjoja ja sieniä vastaaviksi määriksi (498/2001): `/akn/fi/act/statute-consolidated/2001/498/fin@`
- Valtioneuvoston asetus luonnonmukaisesti tuotettujen tuotteiden menekinedistämiseen tarkoitetusta tuesta vuonna 2000 (306/2001): `/akn/fi/act/statute-consolidated/2001/306/fin@`
- Valtioneuvoston asetus Elintarvikevirastosta (1291/2000): `/akn/fi/act/statute-consolidated/2000/1291/fin@`
- Valtioneuvoston asetus Eläinlääkintä- ja elintarviketutkimuslaitoksesta (1290/2000): `/akn/fi/act/statute-consolidated/2000/1290/fin@`
- Asetus kalatalouden korkotukilainoista (263/1976): `/akn/fi/act/statute-consolidated/1976/263/fin@`
- Asetus metsänhoitoyhdistyksistä (1227/1998): `/akn/fi/act/statute-consolidated/1998/1227/fin@20180391`
- Taimiaineistoasetus (1360/1991): `/akn/fi/act/statute-consolidated/1991/1360/fin@`
-/

namespace FinnishLaw.Regulations.MaaJaMetsatalousministerioSaadokset

open FinnishLaw.Core

private def maaJaMetsatalousministerioSaadoksetStatutesPartA : List StatuteId := [
  Statutes.kasvihuonetuotannon_tuen_puutarhatuo,
  Statutes.varastoitujen_metsamarjojen_sienten,
  Statutes.luonnonmukaisesti_tuotettujen_tuotte,
  Statutes.elintarvikevirastosta,
  Statutes.elainlaakinta_elintarviketutkimuslai,
  Statutes.kalatalouden_korkotukilainoista,
  Statutes.metsanhoitoyhdistyksista,
  Statutes.taimiaineistoasetus,
  Statutes.karhun_suden_ahman,
  Statutes.omistamille_alueille_perustetuista_1981,
  Statutes.maanmittauslaitoksen_tyojarjestys,
  Statutes.maa_metsatalousministerion_paatos,
  Statutes.maa_metsatalousministerion_paatos_2021,
  Statutes.maa_metsatalousministerion_paatos_2000,
  Statutes.maa_metsatalousministerion_paatos_2021_323,
  Statutes.vuodelta_maksettavasta_sokerijuurikk,
  Statutes.maa_puutarhatalouden_kansallisten,
  Statutes.merihanhen_metsastyksen_kieltamisest,
  Statutes.metsahanhen_metsastyksen_kieltamises,
  Statutes.suden_kiintiometsastyksesta,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2025,
  Statutes.maa_puutarhatalouden_kansallisten_2025,
  Statutes.maatalouden_kestavyyden_tietoverkkot,
  Statutes.kalastuksesta_tenojoen_vesistossa_2024,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2024,
  Statutes.napapiirin_retkeilyalueen_perustamis,
  Statutes.maa_puutarhatalouden_kansallisten_2024,
  Statutes.maa_puutarhatalouden_kansallisten_2023,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2023,
  Statutes.maaseudun_kehittamisen_korvauksien,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2022,
  Statutes.varotoimenpiteista_afrikkalaisen_sik,
  Statutes.kalavesien_yleiskalastusoikeuksien_h,
  Statutes.nimisuojatuotteiden_rekisteroimisest,
  Statutes.kalansaaliiden_sallituista_purkamiss,
  Statutes.kaupallisen_kalastuksen_vakuutustues,
  Statutes.teurasruhojen_luokittelusta,
  Statutes.metsastyslaissa_saadetysta_ilmoitusm,
  Statutes.juurikaavan_torjunnasta,
  Statutes.sikatalouden_kriisituesta,
  Statutes.alusryhmakohtaisten_rekisteritilojen,
  Statutes.puutavaranmittauksen_neuvottelukunna,
  Statutes.tieteellisiin_opetustarkoituksiin_ka,
  Statutes.maitoalan_erityisesta_markkinatukito,
  Statutes.tulvavahinkokorvauksista_arviointipe,
  Statutes.toiminnallisesti_taloudellisesti_its,
  Statutes.yhteismetsista,
  Statutes.kolttien_maanjarjestelylain_kumotun,
  Statutes.kiinteistotietojarjestelman_neuvotte,
  Statutes.tuesta_lahi_idan,
  Statutes.alueellisen_kiintion_nojalla,
  Statutes.kalastuksesta_tenojoen_vesistossa_2026,
  Statutes.helposti_pilaantuvien_elintarvikkeid_2026,
  Statutes.alueellisen_kiintion_nojalla_2026,
  Statutes.tornionjoen_kalastusalueen_kalastuss,
  Statutes.kalastuksesta_tenojoen_vesistossa_2025,
  Statutes.tornionjoen_kalastusalueen_kalastuss_2025,
  Statutes.elainten_hyvinvointikorvausta_koskev,
  Statutes.puutavaran_poistamisen_vaihtoehtoisi,
  Statutes.huoneistotietojarjestelmaa_koskevan,
  Statutes.allin_metsastyksen_rajoittamisesta,
  Statutes.tuesta_taloudelliseen_elinkelpoisuut,
  Statutes.sokerijuurikkaan_viljelijoille_vuode,
  Statutes.vasikoiden_kuljetuskuntoisuudesta_ka,
  Statutes.silakan_kilohailin_troolikalastuksen,
  Statutes.uhanalaisten_taantuneiden_kalojen,
  Statutes.ruokavirastosta,
  Statutes.kalastus_vesiviljelytuotteiden_salli,
  Statutes.lohenkalastuksen_ennakkoilmoituksest,
  Statutes.saaristokunnista_muiden_kuntien,
  Statutes.vieraiden_aineiden_enimmaismaarista,
  Statutes.kansallisesti_merkityksellisista_hai,
  Statutes.valiaikaisesta_poikkeuksellisesta_tu,
  Statutes.maanmittauslaitoksen_erailta_kirjaam,
  Statutes.maaseutuvirastolle_annettavista_epai,
  Statutes.interventiovarastointiin_liittyvien,
  Statutes.kalastuksenvalvonnassa_kaytettavan_n,
  Statutes.maatalouden_interventiorahastosta,
  Statutes.metsakeskuksista,
  Statutes.riistanhoitomaksusta_pyyntilupamaksu,
  Statutes.maa_metsatalousministerion_paatos_2000_153,
  Statutes.maaseudun_rakennepoliittisesta_ohjel,
  Statutes.viljelijoille_maksettavasta_maatalou,
  Statutes.maa_metsatalousministerion_paatos_1993,
  Statutes.maatilavarastojen_arvonalennuksen_ko,
  Statutes.maa_metsatalousministerion_paatos_1992
]

private def maaJaMetsatalousministerioSaadoksetStatutesPartB : List StatuteId := [
  Statutes.maa_metsatalousministerion_paatos_1990,
  Statutes.puutarhatalouden_korkotukilainojen_y,
  Statutes.maa_metsatalousministerion_paatos_1995,
  Statutes.teknisen_avun_kaytosta,
  Statutes.sahkoaggregaatin_hankkimiseen_myonne,
  Statutes.maaseudun_kehittamishankkeiden_avust,
  Statutes.pysyvan_luonnonhaitan_korvaamisesta,
  Statutes.tuottajaryhmien_niiden_liittojen,
  Statutes.lohenkalastuksen_rajoittamisen_johdo,
  Statutes.maa_metsatalousministerion_paatos_1989,
  Statutes.lihan_tuotantoavustuksista,
  Statutes.maa_metsatalousministerion_paatos_1997,
  Statutes.maaseudun_rakennepoliittisesta_ohjel_1995,
  Statutes.maa_metsatalousministerion_paatos_1990_95,
  Statutes.maa_metsatalousministerion_paatos_1998,
  Statutes.perunanviljelijalle_maksettavasta_ka,
  Statutes.maa_metsatalousministerion_paatos_1994,
  Statutes.maa_metsatalousministerion_paatos_1994_185,
  Statutes.rehuviljan_tuotantopalkkiosta,
  Statutes.maa_metsatalousministerion_paatos_1988,
  Statutes.maa_metsatalousministerion_paatos_1999,
  Statutes.maa_metsatalousministerion_paatos_1999_31,
  Statutes.maa_metsatalousministerion_paatos_1997_536,
  Statutes.viljansiementuotannon_kansallisesta,
  Statutes.nurmikasvien_siementuotannon_kansall,
  Statutes.maa_metsatalousministerion_paatos_1995_1276,
  Statutes.maa_metsatalousministerion_paatos_1995_1340,
  Statutes.maa_metsatalousministerion_paatos_1994_180,
  Statutes.ruokaperunan_hintatason_vakaannuttam,
  Statutes.maa_metsatalousministerion_paatos_1998_895,
  Statutes.suojametsista,
  Statutes.maidon_kuljetusavustuksista,
  Statutes.tunnustettujen_puutarhatuottajien_ma,
  Statutes.porotalouden_rakennustoiminnan_tukem,
  Statutes.maa_metsatalousministerion_paatos_1997_452,
  Statutes.maa_metsatalousministerion_paatos_1994_183,
  Statutes.maa_metsatalousministerion_paatos_1992_1055,
  Statutes.poronvasakadon_korvaamiseksi_annetta,
  Statutes.poronomistajien_ansionmenetysten_kor,
  Statutes.maa_metsatalousministerion_paatos_1992_1532,
  Statutes.maa_metsatalousministerion_paatos_1999_834,
  Statutes.maa_metsatalousministerion_paatos_1998_270,
  Statutes.maataloustuotannon_lopettamistuesta,
  Statutes.maa_metsatalousministerion_paatos_1995_859,
  Statutes.metsanparannuslainojen_kertasuoritus,
  Statutes.viljan_peruslaadusta_laatuhinnoittel,
  Statutes.maa_metsatalousministerion_paatos_1991,
  Statutes.maa_metsatalousministerion_paatos_1990_96,
  Statutes.maa_metsatalousministerion_paatos_1990_1353,
  Statutes.maa_metsatalousministerion_paatos_1999_214,
  Statutes.maa_metsatalousministerion_paatos_1998_765,
  Statutes.maa_metsatalousministerion_paatos_1997_21,
  Statutes.maa_metsatalousministerion_paatos_1996,
  Statutes.tuontimaksuasetus,
  Statutes.maidon_kananmunien_peruslaadusta,
  Statutes.maa_metsatalousministerion_paatos_1994_87,
  Statutes.maa_metsatalousministerion_paatos_1994_184,
  Statutes.maa_metsatalousministerion_paatos_1993_728,
  Statutes.maa_metsatalousministerion_paatos_1991_1179,
  Statutes.maa_metsatalousministerion_paatos_1991_1397,
  Statutes.maatalouspiireista,
  Statutes.maa_metsatalousministerion_paatos_1997_934,
  Statutes.maa_metsatalousministerion_paatos_1997_537,
  Statutes.maa_metsatalousministerion_paatos_1996_48,
  Statutes.maankayttolain_muiden_lakien,
  Statutes.maa_metsatalousministerion_paatos_1992_477,
  Statutes.maa_metsatalousministerion_paatos_1992_309,
  Statutes.suurimmista_sallituista_poroluvuista,
  Statutes.vesilintujen_hamarametsastyksen_kiel,
  Statutes.sokerijuurikkaan_viljelijoille_vuode_2026,
  Statutes.nokikanan_metsastyksen_kieltamisesta,
  Statutes.ahvenanmaan_maakunnan_kunnille,
  Statutes.metsatalouden_kannustejarjestelman_t,
  Statutes.sokerijuurikkaan_viljelijoille_vuode_2025,
  Statutes.ahvenanmaan_maakunnan_kunnille_2025,
  Statutes.itameren_norpan_metsastyksesta,
  Statutes.haahkan_metsastyksen_rajoittamisesta,
  Statutes.elainlaakintahuoltolakiin_liittyvien,
  Statutes.ahvenanmaan_maakunnan_kunnille_2024,
  Statutes.sokerijuurikkaan_viljelijoille_vuode_2024,
  Statutes.punasotkan_metsastyksen_kieltamisest,
  Statutes.maanmittauslaitoksen_palvelupisteist,
  Statutes.pyyntiluvalla_sallittavasta_euroopan,
  Statutes.hallin_metsastyksesta_alueellisen,
  Statutes.metsatalouden_maaraaikaisesta_kannus,
  Statutes.ahvenanmaan_maakunnan_kunnille_2023,
  Statutes.sokerijuurikkaan_viljelijoille_vuode_2023
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (173 statutes). -/
def maaJaMetsatalousministerioSaadoksetStatutes : List StatuteId :=
  maaJaMetsatalousministerioSaadoksetStatutesPartA ++ maaJaMetsatalousministerioSaadoksetStatutesPartB

/-- Valtioneuvoston asetus kasvihuonetuotannon tuen, puutarhatuotteiden varastointituen ja
    metsämarjojen ja -sienten varastointituen alentamisperusteista (211/2002) 2–3 §:
    No penalty reduction beyond inspected quantity if declared greenhouse area exceeds verified
    area by ≤ 5 %, or if declared horticultural storage exceeds verified storage by ≤ 10 %. -/
def greenhouseAreaOverdeclarationWithinGrace (declaredSqm verifiedSqm : Nat) : Bool :=
  decide (declaredSqm * 100 ≤ verifiedSqm * 105)

def horticulturalStorageOverdeclarationWithinGrace (declaredKg verifiedKg : Nat) : Bool :=
  decide (declaredKg * 100 ≤ verifiedKg * 110)

/-- Asetus kalatalouden korkotukilainoista (263/1976) 1 §:
    Fishery interest-subsidy loan application must be filed within 6 months of asset acquisition. -/
def fisherySubsidisedLoanTimely (monthsAfterAcquisition : Nat) : Bool :=
  decide (monthsAfterAcquisition ≤ 6)

/-- Asetus metsänhoitoyhdistyksistä (1227/1998) 4 §:
    Forest management association voter register must be made available at least 15 weeks before
    the final election day. -/
def forestAssocVoterRegisterTimely (weeksBeforeElection : Nat) : Bool :=
  decide (weeksBeforeElection ≥ 15)

/-- Taimiaineistoasetus (1360/1991) 2 §:
    Written start-of-trade notification for nursery propagating material is due ≥ 1 month prior. -/
def nurseryTradeStartNoticeTimely (monthsBeforeStart : Nat) : Bool :=
  decide (monthsBeforeStart ≥ 1)

theorem mmm_saadokset_rules_and_registry :
    maaJaMetsatalousministerioSaadoksetStatutes.length = 173 ∧
    greenhouseAreaOverdeclarationWithinGrace 1050 1000 = true ∧
    greenhouseAreaOverdeclarationWithinGrace 1051 1000 = false ∧
    horticulturalStorageOverdeclarationWithinGrace 1100 1000 = true ∧
    horticulturalStorageOverdeclarationWithinGrace 1101 1000 = false ∧
    fisherySubsidisedLoanTimely 6 = true ∧
    fisherySubsidisedLoanTimely 7 = false ∧
    forestAssocVoterRegisterTimely 15 = true ∧
    forestAssocVoterRegisterTimely 14 = false ∧
    nurseryTradeStartNoticeTimely 1 = true := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  simp only [maaJaMetsatalousministerioSaadoksetStatutes, List.length_append]
  rfl

end FinnishLaw.Regulations.MaaJaMetsatalousministerioSaadokset
