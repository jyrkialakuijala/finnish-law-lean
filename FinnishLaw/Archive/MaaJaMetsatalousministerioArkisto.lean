import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of Agriculture & Forestry Consolidated Index Expansion (166 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 166 live consolidated statutes):
- Valtioneuvoston asetus Suomen ja Ruotsin välillä tehdyn rajajokisopimuksen Tornionjoen kalastusalueen kalastussäännön 16 §:ssä tarkoitetusta pöytäkirjasta (821/2023): `/akn/fi/act/statute-consolidated/2023/821/fin@`
- Valtioneuvoston asetus kalastuksesta Tenojoen vesistössä Norjan kanssa tehdyn sopimuksen 6 ja 7 artiklassa tarkoitetusta pöytäkirjasta (645/2023): `/akn/fi/act/statute-consolidated/2023/645/fin@`
- Valtioneuvoston asetus kalastuksesta Tenojoen vesistössä tehdyn sopimuksen 5 artiklan 2 kohdassa tarkoitetun kalastussäännön voimassaoloajan pidentämisestä Norjan kanssa tehdystä sopimuksesta (156/2022): `/akn/fi/act/statute-consolidated/2022/156/fin@`
- Laki kalastuksesta Tenojoen vesistössä tehdyn sopimuksen 5 artiklan 2 kohdassa tarkoitetun kalastussäännön voimassaoloajan pidentämisestä tehdystä sopimuksesta (19/2022): `/akn/fi/act/statute-consolidated/2022/19/fin@`
- Valtioneuvoston asetus kalastuksesta Tenojoen vesistössä tehdyn sopimuksen 7 artiklan 3 kohdassa tarkoitetun poikkeavien määräyksien voimaantulolle asetetun määräajan pidentämisestä noottienvaihdolla Norjan kanssa tehdystä sopimuksesta (292/2022): `/akn/fi/act/statute-consolidated/2022/292/fin@`
- Valtioneuvoston asetus Suomen ja Ruotsin välillä tehdyn rajajokisopimuksen Tornionjoen kalastusalueen kalastussäännön 16 §:ssä tarkoitetusta pöytäkirjasta (321/2022): `/akn/fi/act/statute-consolidated/2022/321/fin@`
- Valtioneuvoston asetus kalastuksesta Tenojoen vesistössä Norjan kanssa tehdyn sopimuksen 6 ja 7 artiklassa tarkoitetusta pöytäkirjasta (314/2022): `/akn/fi/act/statute-consolidated/2022/314/fin@`
- Valtioneuvoston asetus helposti pilaantuvien elintarvikkeiden kansainvälisistä kuljetuksista ja tällaisissa kuljetuksissa käytettävästä erityiskalustosta tehdyn sopimuksen 1 ja 2 liitteen muutoksista (382/2022): `/akn/fi/act/statute-consolidated/2022/382/fin@`
-/

namespace FinnishLaw.Archive.MaaJaMetsatalousministerioArkisto

open FinnishLaw.Core

private def maaJaMetsatalousministerioArkistoStatutesPartA : List StatuteId := [
  Statutes.ruotsin_valilla_tehdyn_2023,
  Statutes.kalastuksesta_tenojoen_vesistossa_2023,
  Statutes.kalastuksesta_tenojoen_vesistossa_2022,
  Statutes.kalastuksesta_tenojoen_vesistossa_2022_19,
  Statutes.kalastuksesta_tenojoen_vesistossa_2022_292,
  Statutes.ruotsin_valilla_tehdyn_2022,
  Statutes.kalastuksesta_tenojoen_vesistossa_2022_314,
  Statutes.helposti_pilaantuvien_elintarvikkeid_2022,
  Statutes.vuodelta_maksettavasta_etela_2021,
  Statutes.kotimaankauppaa_varten_kerattaville,
  Statutes.vuodelta_maksettavista_lypsylehma_2021,
  Statutes.vesialan_osaamisen_kasvun,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2021,
  Statutes.metsitystuen_toteutusilmoituksen_sis,
  Statutes.hukkakauran_torjunnasta,
  Statutes.vuodelta_maksettavien_kansallisten_2021,
  Statutes.puutavaran_poiskuljettamista_aluejao,
  Statutes.maataloustukihakemuksen_siirtamisess_2021,
  Statutes.vuodelta_maksettavasta_lihan_2021,
  Statutes.kalastusrajoituksista_saimaalla_vuos_2021,
  Statutes.ahvenanmaan_maakunnan_kunnille_2021,
  Statutes.vakavaa_elaintautivaaraa_tiedottamis,
  Statutes.sokerijuurikkaan_viljelijoille_vuode_2021,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2021,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2021,
  Statutes.kalastuksesta_tenojoen_vesistossa_2021,
  Statutes.ruotsin_valilla_tehdyn_2021,
  Statutes.kalastuksesta_tenojoen_vesistossa_2021_358,
  Statutes.hedelma_marjakasvien_taimiaineiston,
  Statutes.hedelma_marjakasvien_varmennetusta,
  Statutes.vuodelta_maksettavasta_etela_2020,
  Statutes.vuodelta_maksettavien_kansallisten_2020,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2020,
  Statutes.vuodelta_maksettavista_lypsylehma_2020,
  Statutes.maataloustukihakemuksen_siirtamisess_2020,
  Statutes.vuodelta_maksettavasta_lihan_2020,
  Statutes.ymparistokorvauksen_luonnonhaittakor_2020,
  Statutes.ahvenanmaan_maakunnan_kunnille_2020,
  Statutes.maa_puutarhatalouden_kansallisten_2020,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2020,
  Statutes.sokerijuurikkaan_viljelijoille_vuode_2020,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2020,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2020,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2020,
  Statutes.ruotsin_valilla_tehdyn_2020,
  Statutes.kalastuksesta_tenojoen_vesistossa_2020,
  Statutes.helposti_pilaantuvien_elintarvikkeid_2020,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2019,
  Statutes.vuodelta_maksettavista_lypsylehma_2019,
  Statutes.vuodelta_maksettavasta_etela_2019,
  Statutes.vuodelta_maksettavien_kansallisten_2019,
  Statutes.maataloustukihakemuksen_siirtamisess_2019,
  Statutes.vuodelta_maksettavasta_lihan_2019,
  Statutes.ymparistokorvauksen_luonnonhaittakor_2019,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2019,
  Statutes.ahvenanmaan_maakunnan_kunnille_2019,
  Statutes.metsatalouden_ymparistotuen_laskenna_2019,
  Statutes.elainten_hyvinvointikorvausta_koskev_2019,
  Statutes.maa_puutarhatalouden_kansallisten_2019,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2019,
  Statutes.sokerijuurikkaan_viljelijoille_vuode_2019,
  Statutes.metsatuhojen_torjunnasta_lain,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2019,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2019,
  Statutes.kalastuksesta_tenojoen_vesistossa_2019,
  Statutes.ruotsin_valilla_tehdyn_2019,
  Statutes.vuodelta_maksettavasta_etela_2018,
  Statutes.vuodelta_maksettavista_lypsylehma_2018,
  Statutes.vuodelta_maksettavasta_etela_2018_78,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2018,
  Statutes.tulvien_rankkasateiden_vuoksi,
  Statutes.vuodelta_maksettavien_kansallisten_2018,
  Statutes.maataloustukihakemuksen_siirtamisess_2018,
  Statutes.vuodelta_maksettavasta_lihan_2018,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2018,
  Statutes.ymparistokorvauksen_luonnonhaittakor_2018,
  Statutes.ahvenanmaan_maakunnan_kunnille_2018,
  Statutes.metsatalouden_ymparistotuen_laskenna_2018,
  Statutes.maa_puutarhatalouden_kansallisten_2018,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2018,
  Statutes.elainten_hyvinvointikorvausta_koskev_2018,
  Statutes.sokerijuurikkaan_viljelijoille_vuode_2018,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2018
]

private def maaJaMetsatalousministerioArkistoStatutesPartB : List StatuteId := [
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2018,
  Statutes.ruotsin_valilla_tehdyn_2018,
  Statutes.kalastuksesta_tenojoen_vesistossa_2018,
  Statutes.vuodelta_maksettavasta_etela_2017,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2017,
  Statutes.vuodelta_maksettavista_lypsylehma_2017,
  Statutes.vuodelta_maksettavien_kansallisten_2017,
  Statutes.maataloustukihakemuksen_siirtamisess_2017,
  Statutes.vuodelta_maksettavasta_lihan_2017,
  Statutes.ymparistokorvauksen_luonnonhaittakor_2017,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2017,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2017,
  Statutes.elainten_hyvinvointikorvausta_koskev_2017,
  Statutes.maa_puutarhatalouden_kansallisten_2017,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2017,
  Statutes.sokerijuurikkaan_viljelijoille_vuode_2017,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2017,
  Statutes.ruotsin_valilla_tehdyn_2017,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2016,
  Statutes.vuodelta_maksettavasta_etela_2016,
  Statutes.vuodelta_maksettavista_lypsylehma_2016,
  Statutes.rasvattoman_homogenoidun_maidon,
  Statutes.elintarvikkeena_kaytettavista_kaseii,
  Statutes.vuodelta_maksettavien_kansallisten_2016,
  Statutes.maataloustukihakemuksen_siirtamisess_2016,
  Statutes.vuodelta_maksettavasta_lihan_2016,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2016,
  Statutes.ymparistokorvauksen_luonnonhaittakor_2016,
  Statutes.ahvenanmaan_maakunnassa_sijaitsevill,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2016,
  Statutes.elainten_hyvinvointikorvausta_koskev_2016,
  Statutes.maa_puutarhatalouden_kansallisten_2016,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2016,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2016_42,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2016,
  Statutes.ruotsin_valilla_tehdyn_2016,
  Statutes.maatiloille_vuosina_myonnettavista,
  Statutes.vuodelta_maksettavista_lypsylehma_2015,
  Statutes.vuodelta_maksettavasta_etela_2015,
  Statutes.maa_metsatalousministerio_kestavan,
  Statutes.vuodelta_maksettavasta_maa,
  Statutes.valiaikaisesta_poikkeuksellisesta_tu_2015,
  Statutes.vuodelta_maksettavien_kansallisten_2015,
  Statutes.maataloustukihakemuksen_siirtamisess_2015,
  Statutes.vuodelta_maksettavasta_lihan_2015,
  Statutes.poronhoitovuodelta_maksettavasta_ela_2015,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2015,
  Statutes.maa_puutarhatalouden_kansallisten_2015,
  Statutes.vuodelta_maksettavasta_mehilaistalou_2015,
  Statutes.vuodelta_maksettavasta_sokerijuurikk_2015_24,
  Statutes.kasvihuonetuotannon_tuesta_vuonna_2015,
  Statutes.ruotsin_valilla_tehdyn_2015,
  Statutes.vuodelta_maksettavista_lypsylehma_2014,
  Statutes.luonnonhaittakorvausten_maatalouden,
  Statutes.vuodelta_maksettavasta_luonnonhaitta,
  Statutes.ahvenanmaan_maakunnassa_oleville_2014,
  Statutes.maataloustukihakemuksen_siirtamisess_2014,
  Statutes.alkuvuoden_tulvavahinkokorvausten_ma,
  Statutes.metsastajatutkinnosta,
  Statutes.loppuvuoden_tulvavahinkojen_korvaami,
  Statutes.tuesta_tilaneuvontaan_vuonna,
  Statutes.kansainvalisten_vesistojen_muuhun,
  Statutes.ruotsin_valilla_tehdyn_2014,
  Statutes.menettelyista_muodostettaessa_metsat,
  Statutes.vuodelta_maksettavista_lypsylehma_2013,
  Statutes.metsankayttoilmoituksesta,
  Statutes.luonnonhaittakorvausten_maatalouden_2013,
  Statutes.vuoden_maa_metsatalousalan,
  Statutes.vuoden_tulvavahinkokorvausten_maksam,
  Statutes.vuonna_myonnettavan_maatilan_2013,
  Statutes.ojitussuunnitelman_hankkimisesta_per,
  Statutes.maataloustukihakemuksen_siirtamisess_2013,
  Statutes.vuoden_metsanhoitomaksun_perusteesta,
  Statutes.tuesta_tilaneuvontaan_vuonna_2013,
  Statutes.ruotsin_valilla_tehdyn_2013,
  Statutes.vuodelta_maksettavista_lypsylehma_2012,
  Statutes.vuoden_satovahinkojen_viljelmakohtai,
  Statutes.loppuvuoden_tulvavahinkokorvausten_m,
  Statutes.ahvenanmaan_maakunnassa_oleville_2012,
  Statutes.alkuvuoden_tulvavahinkokorvausten_ma_2012,
  Statutes.vuonna_myonnettavan_maatilan_2012,
  Statutes.vuoden_metsanhoitomaksun_perusteesta_2012,
  Statutes.tuesta_tilaneuvontaan_vuonna_2012
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (166 statutes). -/
def maaJaMetsatalousministerioArkistoStatutes : List StatuteId :=
  maaJaMetsatalousministerioArkistoStatutesPartA ++ maaJaMetsatalousministerioArkistoStatutesPartB

/-- Authoritative Finlex entry-into-force dates for flagship MMM cross-border fishery &
    agricultural instruments:
    - Finland–Sweden Tornio River Fishery Protocol (821/2023): 15.5.2023
    - Finland–Norway Teno River Fishery Protocol (645/2023): 6.4.2023
    - Teno River Fishery Rule Extension Act (19/2022): 14.3.2022 -/
inductive MMMArchiveInstrument where
  | tornioRiverProtocol2023
  | tenoRiverProtocol2023
  | tenoRiverExtensionAct2022
  deriving DecidableEq, Repr

def mmmArchiveStatute : MMMArchiveInstrument → StatuteId
  | .tornioRiverProtocol2023 => Statutes.ruotsin_valilla_tehdyn_2023
  | .tenoRiverProtocol2023 => Statutes.kalastuksesta_tenojoen_vesistossa_2023
  | .tenoRiverExtensionAct2022 => Statutes.kalastuksesta_tenojoen_vesistossa_2022_19

def mmmArchiveEntryDate : MMMArchiveInstrument → Date
  | .tornioRiverProtocol2023 => { year := 2023, month := 5, day := 15 }
  | .tenoRiverProtocol2023 => { year := 2023, month := 4, day := 6 }
  | .tenoRiverExtensionAct2022 => { year := 2022, month := 3, day := 14 }

def isMMMArchiveInForceOn (inst : MMMArchiveInstrument) (d : Date) : Bool :=
  decide (mmmArchiveEntryDate inst ≤ d)

theorem mmm_arkisto_rules_and_registry :
    maaJaMetsatalousministerioArkistoStatutes.length = 166 ∧
    (mmmArchiveStatute .tornioRiverProtocol2023).sdkNumber = "821" ∧
    (mmmArchiveStatute .tenoRiverExtensionAct2022).rank = .actOfParliament ∧
    isMMMArchiveInForceOn .tornioRiverProtocol2023 { year := 2023, month := 5, day := 15 } = true ∧
    isMMMArchiveInForceOn .tenoRiverProtocol2023 { year := 2023, month := 4, day := 5 } = false := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  simp only [maaJaMetsatalousministerioArkistoStatutes, List.length_append]
  rfl

end FinnishLaw.Archive.MaaJaMetsatalousministerioArkisto
