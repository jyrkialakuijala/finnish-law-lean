import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry of Agriculture & Forestry Consolidated Corpus Expansion (237 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 237 live consolidated statutes):
- Valtioneuvoston asetus Suomen ja Ruotsin välillä tehdyn rajajokisopimuksen kalastussäännön 16 §:ssä tarkoitetun pöytäkirjan voimaansaattamisesta (204/2012): `/akn/fi/act/statute-consolidated/2012/204/fin@`
- Valtioneuvoston asetus luonnonhaittakorvausten, maatalouden ympäristötuen, eläinten hyvinvoinnin tuen ja ei-tuotannollisten investointien tuen hakemisesta vuonna 2012 (132/2012): `/akn/fi/act/statute-consolidated/2012/132/fin@`
- Maa- ja metsätalousministeriön asetus valmistuksen apuaineista elintarvikkeissa (1020/2011): `/akn/fi/act/statute-consolidated/2011/1020/fin@20240258`
- Valtioneuvoston asetus vuodelta 2011 maksettavista lypsylehmä- ja nautapalkkioista, teuraskaritsan laatupalkkiosta sekä valkuais- ja öljykasvipalkkiosta (48/2011): `/akn/fi/act/statute-consolidated/2011/48/fin@20120160`
- Valtioneuvoston asetus luonnonhaittakorvausten, maatalouden ympäristötuen, eläinten hyvinvoinnin tuen ja ei-tuotannollisten investointien tuen hakemisesta vuonna 2011 (264/2011): `/akn/fi/act/statute-consolidated/2011/264/fin@`
- Maa- ja metsätalousministeriön asetus elintarvikkeen kanssa kosketukseen joutuvista muovisista tarvikkeista (106/2011): `/akn/fi/act/statute-consolidated/2011/106/fin@`
- Valtioneuvoston asetus vuoden 2010 satovahinkojen viljelmäkohtaisista korvausosuuksista (782/2011): `/akn/fi/act/statute-consolidated/2011/782/fin@`
- Maa- ja metsätalousministeriön asetus alkuvuoden 2010 tulvavahinkokorvausten maksamisesta (39/2011): `/akn/fi/act/statute-consolidated/2011/39/fin@`
-/

namespace FinnishLaw.Corpus.MaaJaMetsatalousministerioKokoelma

open FinnishLaw.Core

private def maaJaMetsatalousministerioKokoelmaStatutesPart1 : List StatuteId := [
  Statutes.ruotsin_valilla_tehdyn_2012,
  Statutes.luonnonhaittakorvausten_maatalouden_2012,
  Statutes.valmistuksen_apuaineista_elintarvikk,
  Statutes.vuodelta_maksettavista_lypsylehma_2011,
  Statutes.luonnonhaittakorvausten_maatalouden_2011,
  Statutes.elintarvikkeen_kanssa_kosketukseen,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2011,
  Statutes.alkuvuoden_tulvavahinkokorvausten_ma_2011,
  Statutes.riistanhoitoyhdistyksen_toimihenkilo,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2011,
  Statutes.vuoden_kansainvalisen_trooppista,
  Statutes.tuesta_tilaneuvontaan_vuonna_2011,
  Statutes.ruotsin_valilla_tehdyn_2011,
  Statutes.vuodelta_maksettavista_lypsylehma_2010,
  Statutes.luonnonhaittakorvausten_maatalouden_2010,
  Statutes.maatalouden_interventiorahastosta_ma,
  Statutes.vuonna_myonnettavan_maatilan_2010,
  Statutes.vuodelta_maksettavasta_peltokasvien,
  Statutes.luonnonhaittakorvaukseen_maatalouden,
  Statutes.elavan_riistaelaimen_ohjeellisista,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2010,
  Statutes.ahvenanmaan_maakunnassa_oleville_2010,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2010,
  Statutes.tuesta_tilaneuvontaan_vuonna_2010,
  Statutes.vuonna_myonnettavan_maatilan_2009,
  Statutes.ohjelmakauden_luonnonhaittakorvaukse,
  Statutes.vuodelta_maksettavasta_peltokasvien_2009,
  Statutes.vuoden_tulvavahinkokorvausten_maksam_2009,
  Statutes.maanmittaustoimistojen_lukumaarasta,
  Statutes.tehtavien_siirrosta_tullilaitoksen,
  Statutes.luonnonhaittakorvaukseen_maatalouden_2009,
  Statutes.hirvielainten_petoelainten_aiheuttam,
  Statutes.luonnonhaittakorvausten_maatalouden_2009,
  Statutes.elintarvikkeen_kanssa_kosketukseen_2009,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2009,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2009,
  Statutes.tuesta_tilaneuvontaan_vuonna_2009,
  Statutes.elainten_hyvinvoinnin_tuesta,
  Statutes.maatalouden_investointituen_kohdenta,
  Statutes.ei_tuotannollisten_investointien,
  Statutes.elainten_hyvinvoinnin_tuesta_2008,
  Statutes.naudanlihan_merkitsemisesta,
  Statutes.luonnonhaittakorvaukseen_maatalouden_2008,
  Statutes.hirvielainten_petoelainten_aiheuttam_2008,
  Statutes.luonnonhaittakorvausten_maatalouden_2008,
  Statutes.loppuvuoden_alkuvuoden_tulvavahinkok,
  Statutes.kilohailikiintion_kayttamisesta_vuon,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2008,
  Statutes.maatilojen_lampokeskusten_siipikarja,
  Statutes.maatalouden_rakennetuen_perustana,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2008,
  Statutes.maatalouden_investointituen_kohdenta_2008,
  Statutes.tuesta_tilaneuvontaan_vuonna_2008,
  Statutes.vuoden_kansainvalisen_trooppista_2008,
  Statutes.maa_metsatalousministerion_hallinnon,
  Statutes.maaseutuviraston_maksullisista_suori,
  Statutes.turskan_kalastuksesta_pyydysten,
  Statutes.luonnonhaittakorvausten_maatalouden_2007,
  Statutes.vuodelta_maksettavasta_peltokasvien_2007,
  Statutes.vuoden_turskakiintion_kayttamisesta,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2007,
  Statutes.ahvenanmaan_maakunnassa_oleville_2007,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2007,
  Statutes.tuesta_tilaneuvontaan_vuonna_2007,
  Statutes.vuodelta_maksettavasta_peltokasvien_2006,
  Statutes.vuoden_tulvavahinkokorvausten_maksam_2006,
  Statutes.satovahinkojen_korvaamisessa_kaytett,
  Statutes.maidon_viitemaaran_perusteella,
  Statutes.yhteison_kokonaan_rahoittamien,
  Statutes.yhteison_kokonaan_rahoittamien_2006,
  Statutes.poro_luontaiselinkeinotalouden_aloit,
  Statutes.hirvielainten_petoelainten_aiheuttam_2006,
  Statutes.alkuvuoden_tulvavahinkokorvausten_ma_2006,
  Statutes.vuoden_maatalouden_tulvavahinkokorva,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2006,
  Statutes.ahvenanmaan_maakunnassa_oleville_2006,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2006,
  Statutes.vuodelta_maksettavasta_peltokasvien_2005,
  Statutes.vuoden_tulvavahinkokorvausten_maksam_2005,
  Statutes.vuoden_maatalouden_tulvavahinkokorva_2005
]

private def maaJaMetsatalousministerioKokoelmaStatutesPart2 : List StatuteId := [
  Statutes.satovahinkojen_korvaamisessa_kaytett_2005,
  Statutes.hirvielainten_petoelainten_aiheuttam_2005,
  Statutes.lipun_alla_purjehtivien,
  Statutes.lipun_alla_purjehtivien_2005,
  Statutes.metsahallituksen_eratarkastajan_virk,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2005,
  Statutes.ahvenanmaan_maakunnassa_oleville_2005,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2005,
  Statutes.satovahinkojen_korvaamisessa_kaytett_2004,
  Statutes.alkuvuoden_tulvavahinkokorvausten_ma_2004,
  Statutes.yhteison_kokonaan_rahoittamien_2004,
  Statutes.peltokasvien_tuen_vuoden,
  Statutes.maitopalkkiosta_sen_lisapalkkiosta,
  Statutes.maitopalkkiosta_sen_lisapalkkiosta_2004,
  Statutes.lipun_alla_purjehtivien_2004,
  Statutes.hirvielainten_petoelainten_aiheuttam_2004,
  Statutes.loppuvuonna_asuinrakennuksille_aiheu,
  Statutes.kalastusrajoituksista_saimaalla,
  Statutes.ahvenanmaan_maakunnassa_oleville_2004,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2004,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2004,
  Statutes.metsainstituuttia_koskevan_yleissopi_2004,
  Statutes.talousalueen_ulkopuolisessa_valtioss,
  Statutes.yhteison_kokonaan_rahoittamien_2003,
  Statutes.lipun_alla_purjehtivien_2003,
  Statutes.peltokasvien_tuen_vuoden_2003,
  Statutes.lipun_alla_purjehtivien_2003_906,
  Statutes.hirvielainten_petoelainten_aiheuttam_2003,
  Statutes.satovahinkojen_korvaamisessa_kaytett_2003,
  Statutes.turskakiintion_kayttamisesta_vuonna,
  Statutes.ahvenanmaan_maakunnassa_oleville_2003,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2003,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2003,
  Statutes.elintarvikkeiden_maatalouden_kasvige_2003,
  Statutes.kestavan_metsatalouden_rahoituksesta_2003,
  Statutes.maaseudun_kehittamistoimenpiteita_tu,
  Statutes.silakan_kilohailin_troolikalastuksen_2002,
  Statutes.alkuvuoden_tulvavahinkokorvausten_ma_2002,
  Statutes.puutarhatuotteiden_varastointituesta,
  Statutes.alkuvuoden_tulvavahinkokorvausten_ma_2002_1124,
  Statutes.virallisten_mittaajien_toimintapiire,
  Statutes.peltokasvien_tuen_hakemisesta,
  Statutes.yhteison_kokonaan_rahoittamien_2002,
  Statutes.peltokasvien_tuen_vuoden_2002,
  Statutes.lipun_alla_purjehtivien_2002,
  Statutes.lipun_alla_purjehtivien_2002_1049,
  Statutes.satovahinkojen_korvaamisessa_kaytett_2002,
  Statutes.loppuvuoden_tulvavahinkokorvausten_m_2002,
  Statutes.turskakiintion_jakamisesta_vuonna,
  Statutes.metsanviljelyaineiston_kaupasta,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2002,
  Statutes.nurmi_viljakasvien_siementuotannon,
  Statutes.vuodelta_maksettavasta_perunantuotan,
  Statutes.puutavaran_virallisen_mittauksen,
  Statutes.menekinedistamiseen_tarkoitetusta_tu,
  Statutes.satovahinkojen_korvaamisessa_kaytett_2001,
  Statutes.nurmi_viljakasvien_siementuotannon_2001,
  Statutes.peltokasvien_tuen_hakemisesta_2001,
  Statutes.yhteison_kokonaan_rahoittamien_2001,
  Statutes.vuoden_kansallisten_viljelyalaan,
  Statutes.peltokasvien_tuen_vuoden_2001,
  Statutes.lipun_alla_purjehtivien_2001,
  Statutes.satovahinkojen_korvaamisessa_kaytett_2001_828,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2001,
  Statutes.turskakiintion_jakamisesta_vuonna_2001,
  Statutes.ahvenanmaan_maakunnassa_oleville_2001,
  Statutes.vuodelta_maksettavasta_perunantuotan_2001,
  Statutes.vuodelta_maksettavasta_lihan_2001,
  Statutes.maan_hankkimisesta_myymisesta,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2001_785,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2001,
  Statutes.maatalousyrittajien_opintorahaan_tar,
  Statutes.vuodelta_maksettavasta_emolehmien,
  Statutes.puutarhatuotteiden_varastointituesta_2001,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2001,
  Statutes.maidon_kuljetusavustuksista_vuonna,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2001,
  Statutes.kestavan_metsatalouden_rahoituksesta_2001,
  Statutes.elainproteiineista_niita_sisaltavist,
  Statutes.vuodelta_maksettavasta_etela_2000
]

private def maaJaMetsatalousministerioKokoelmaStatutesPart3 : List StatuteId := [
  Statutes.vuodelta_maksettavasta_kasvinviljely,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2000,
  Statutes.alkuvuoden_tulvavahinkokorvausten_ma_2000,
  Statutes.yhteison_kokonaan_rahoittamien_2000,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2000,
  Statutes.vuodelta_myonnetyille_uuhipalkkioill,
  Statutes.vuoden_maa_puutarhatalouden,
  Statutes.porotalouden_luontaiselinkeinojen_ra_2000,
  Statutes.paikkakunnan_tavanomaisesta_viljelyt,
  Statutes.ahvenanmaan_maakunnassa_oleville_2000,
  Statutes.perunantuotannon_lisakustannusten_ko,
  Statutes.kanojen_elainyksikkoa_kohti,
  Statutes.vuonna_tuotetun_kuitupellavan,
  Statutes.nurmikasvien_siementuotannon_kansall_2000,
  Statutes.mallasohralle_maksettavasta_kansalli,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2000_793,
  Statutes.kasvinviljelyn_kansallisen_tuen,
  Statutes.perunanviljelijalle_maksettavan_kans,
  Statutes.vehnalle_maksettavasta_kansallisesta,
  Statutes.vakiintuneen_elainmaaran_kaytosta,
  Statutes.vuoden_satovahinkojen_viljelmakohtai_2000,
  Statutes.munivaa_kanaa_kohti,
  Statutes.hunajan_menekinedistamiseen_tarkoite,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2000,
  Statutes.maidon_kuljetusavustuksista_vuonna_2000,
  Statutes.rasitteiden_lakkaamisesta,
  Statutes.ruokaviraston_paatos_tartuntavyohykk,
  Statutes.ruokaviraston_paatos_tartuntavyohykk_2023,
  Statutes.ruokaviraston_paatos_tartuntavyohykk_2023_911,
  Statutes.paatos_tartuntavyohykkeen_muutoksest,
  Statutes.ruokaviraston_paatos_rajoitusvyohykk,
  Statutes.ruokaviraston_paatos_kalojen_2022,
  Statutes.ruokaviraston_paatos_rajoitusvyohykk_2021,
  Statutes.ruokaviraston_paatos_korkeapatogeeni,
  Statutes.ruokaviraston_paatos_korkeapatogeeni_2021,
  Statutes.ruokaviraston_paatos_tartuntavyohykk_2021,
  Statutes.ruokaviraston_paatos_korkeapatogeeni_2021_178,
  Statutes.ruokaviraston_paatos_tartuntavyohykk_2021_844,
  Statutes.ruokaviraston_paatos_rajoitusvyohykk_2021_743,
  Statutes.ruokaviraston_paatos_korkeapatogeeni_2021_215,
  Statutes.ruokaviraston_paatos_korkeapatogeeni_2021_190,
  Statutes.ruokaviraston_paatos_rajoitusvyohykk_2021_107,
  Statutes.ruokaviraston_paatos_kalojen_2021,
  Statutes.ruokaviraston_paatos_rajoitusvyohykk_2021_134,
  Statutes.ruokaviraston_paatos_korkeapatogeeni_2021_151,
  Statutes.ruokaviraston_paatos_korkeapatogeeni_2021_928,
  Statutes.ruokaviraston_paatos_korkeapatogeeni_2021_1182,
  Statutes.ruokaviraston_paatos_kalojen_2020,
  Statutes.ruokaviraston_paatos_kalojen_2019,
  Statutes.elintarviketurvallisuusviraston_paat,
  Statutes.elintarviketurvallisuusviraston_paat_2018,
  Statutes.elintarviketurvallisuusviraston_paat_2017,
  Statutes.elintarviketurvallisuusviraston_paat_2017_836,
  Statutes.elintarviketurvallisuusviraston_paat_2017_118,
  Statutes.elintarviketurvallisuusviraston_paat_2017_119,
  Statutes.elintarviketurvallisuusviraston_paat_2017_43,
  Statutes.elintarviketurvallisuusviraston_paat_2017_44,
  Statutes.maa_puutarhataloustuottajille_vuodel,
  Statutes.maa_puutarhataloustuottajille_vuodel_2000,
  Statutes.kasvinviljelyn_kansallisesta_tuesta,
  Statutes.maa_metsatalousministerion_paatos_2000_271,
  Statutes.perunantuotannolle_vuodelta_maksetta,
  Statutes.maa_metsatalousministerion_paatos_2000_62,
  Statutes.maa_metsatalousministerion_paatos_2000_61,
  Statutes.emolehmista_vuodelta_maksettavasta,
  Statutes.metsantutkimuslaitoksesta,
  Statutes.kalastustuotteiden_vierasainevalvonn,
  Statutes.fao_toimikunnasta,
  Statutes.kalastuksesta_tornionjoen_kalastusal,
  Statutes.metsakeskuksista_metsatalouden_kehit,
  Statutes.elaintautien_vastustamisesta_yhteiso,
  Statutes.maa_metsatalousministerion_tietopalv,
  Statutes.maatalouden_taloudellisesta_tutkimus,
  Statutes.torjunta_aineasetus,
  Statutes.maatilatalouden_kehittamisrahastosta,
  Statutes.maaseutuelinkeinojen_valituslautakun,
  Statutes.lapin_vajaatuottoisten_metsien
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (237 statutes). -/
def maaJaMetsatalousministerioKokoelmaStatutes : List StatuteId :=
  maaJaMetsatalousministerioKokoelmaStatutesPart1 ++ maaJaMetsatalousministerioKokoelmaStatutesPart2 ++ maaJaMetsatalousministerioKokoelmaStatutesPart3

/-- Verbatim Finlex entry-into-force dates for flagship MMM food-safety & border-river decrees:
    - Food-Contact Plastics Decree (106/2011): 15.2.2011
    - Food Processing Aids Decree (1020/2011): 15.9.2011
    - Tornio River Fishery Rule Protocol Decree (204/2012): 10.5.2012 -/
inductive MMMKokoelmaInstrument where
  | foodContactPlastics2011
  | foodProcessingAids2011
  | tornioRiverProtocol2012
  deriving DecidableEq, Repr

def mmmKokoelmaStatute : MMMKokoelmaInstrument → StatuteId
  | .foodContactPlastics2011 => Statutes.elintarvikkeen_kanssa_kosketukseen
  | .foodProcessingAids2011 => Statutes.valmistuksen_apuaineista_elintarvikk
  | .tornioRiverProtocol2012 => Statutes.ruotsin_valilla_tehdyn_2012

def mmmKokoelmaEntryDate : MMMKokoelmaInstrument → Date
  | .foodContactPlastics2011 => { year := 2011, month := 2, day := 15 }
  | .foodProcessingAids2011 => { year := 2011, month := 9, day := 15 }
  | .tornioRiverProtocol2012 => { year := 2012, month := 5, day := 10 }

def isMMMKokoelmaInForceOn (inst : MMMKokoelmaInstrument) (d : Date) : Bool :=
  decide (mmmKokoelmaEntryDate inst ≤ d)

theorem mmm_kokoelma_rules_and_registry :
    maaJaMetsatalousministerioKokoelmaStatutes.length = 237 ∧
    (mmmKokoelmaStatute .foodContactPlastics2011).rank = .ministryDecree ∧
    isMMMKokoelmaInForceOn .foodProcessingAids2011 { year := 2011, month := 9, day := 15 } = true ∧
    isMMMKokoelmaInForceOn .tornioRiverProtocol2012 { year := 2012, month := 5, day := 9 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [maaJaMetsatalousministerioKokoelmaStatutes, List.length_append]
  rfl

end FinnishLaw.Corpus.MaaJaMetsatalousministerioKokoelma
