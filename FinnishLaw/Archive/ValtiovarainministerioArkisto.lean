import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of Finance Consolidated Index & Fiscal Treaties Expansion (174 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 174 live consolidated statutes):
- Valtioneuvoston päätös metsätaloudesta saatujen tulojen verotuksessa noudatettavista tuottoperusteista (1067/1997): `/akn/fi/act/statute-consolidated/1997/1067/fin@`
- Valtioneuvoston asetus eräiden tuloverotusta koskevien Guernseyn kanssa tehtyjen sopimusten muuttamista koskevista pöytäkirjoista (824/2023): `/akn/fi/act/statute-consolidated/2023/824/fin@`
- Laki väestön rekisteröinnistä Viron kanssa tehdystä sopimuksesta (1217/2023): `/akn/fi/act/statute-consolidated/2023/1217/fin@`
- Valtioneuvoston asetus Viron jakoperusteeseen Euroopan vakausmekanismin peruspääomasta tehdyn väliaikaisen korjauksen voimassaolon päättymisen seurauksena Euroopan vakausmekanismin perustamisesta tehtyyn sopimukseen johtuvien mukautusten voimaansaattamisesta (168/2023): `/akn/fi/act/statute-consolidated/2023/168/fin@`
- Valtioneuvoston asetus Kroatian liittymisestä Euroopan vakausmekanismin perustamisesta tehtyyn sopimukseen johtuvien mukautusten voimaansaattamisesta (647/2023): `/akn/fi/act/statute-consolidated/2023/647/fin@`
- Valtiovarainministeriön asetus verovuodelta 2021 ennen verotuksen päättymistä maksettujen verojen tilityksissä sovellettavista jako- osuuksista ja työnantajasuoritusten vähimmäismääristä (132/2021): `/akn/fi/act/statute-consolidated/2021/132/fin@20220527`
- Valtiovarainministeriön asetus vaihtoehtorahastojen hoitajien toiminnasta (1040/2021): `/akn/fi/act/statute-consolidated/2021/1040/fin@20260248`
- Valtioneuvoston asetus Suomen elpymis- ja palautumissuunnitelman mukaisia energiainvestointeja vuosina 2022–2026 koskevasta tuesta (1112/2021): `/akn/fi/act/statute-consolidated/2021/1112/fin@20240717`
-/

namespace FinnishLaw.Archive.ValtiovarainministerioArkisto

open FinnishLaw.Core

private def valtiovarainministerioArkistoStatutesPartA : List StatuteId := [
  Statutes.metsataloudesta_saatujen_tulojen_1997,
  Statutes.tuloverotusta_koskevien_guernseyn,
  Statutes.vaeston_rekisteroinnista_viron,
  Statutes.viron_jakoperusteeseen_vakausmekanis,
  Statutes.kroatian_liittymisesta_vakausmekanis,
  Statutes.verovuodelta_ennen_verotuksen_2021,
  Statutes.vaihtoehtorahastojen_hoitajien_toimi,
  Statutes.elpymis_palautumissuunnitelman_mukai,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2021,
  Statutes.kunnan_taloustietojen_toimittamiseen_2021,
  Statutes.yksittaisten_kuntien_verovuoden_2021,
  Statutes.porotaloudesta_saatujen_tulojen_2021,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2021,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2021,
  Statutes.rakennusten_jalleenhankinta_arvon,
  Statutes.peruskoron_vahvistamisesta_2021_1082,
  Statutes.yliopistot_yhteiskunta_turun,
  Statutes.verovuodelta_ennen_verotuksen_2020,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2020,
  Statutes.keskinaisesta_avunannosta_yhteistyos_2020,
  Statutes.porotaloudesta_saatujen_tulojen_2020,
  Statutes.saantojen_vastaisesti_muuta,
  Statutes.yksittaisten_kuntien_verovuoden_2020,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2020,
  Statutes.slovakian_tasavaltaan_sovelletun,
  Statutes.talletussuojarahaston_talletuspankki,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2020,
  Statutes.rakennusten_jalleenhankinta_arvon_2020,
  Statutes.maltaan_sovelletun_vakausmekanismin,
  Statutes.peruskoron_vahvistamisesta_2020,
  Statutes.peruskoron_vahvistamisesta_2020_433,
  Statutes.keskinaisesta_avunannosta_yhteistyos_2020_120,
  Statutes.vuoden_tuloveroasteikosta_2020,
  Statutes.veropohjan_rapautumisen_voitonsiirro,
  Statutes.verontilityslain_ssa_tarkoitettujen,
  Statutes.koneiden_kaluston_muun,
  Statutes.veropohjan_rapautumisen_voitonsiirro_2019,
  Statutes.yksittaisten_kuntien_verovuoden_2019,
  Statutes.porotaloudesta_saatujen_tulojen_2019,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2019,
  Statutes.rakennusten_jalleenhankinta_arvon_2019,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2019,
  Statutes.sloveniaan_sovelletun_vakausmekanism,
  Statutes.peruskoron_vahvistamisesta_2019,
  Statutes.peruskoron_vahvistamisesta_2019_738,
  Statutes.verontilityslain_ssa_tarkoitettujen_2018,
  Statutes.vuoden_kiinteistoveron_erapaivista,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2018_827,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2018_252,
  Statutes.suomalaiset_kansallismaisemat_saaris,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2018_1104,
  Statutes.yksittaisten_kuntien_verovuoden_2018,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2018,
  Statutes.porotaloudesta_saatujen_tulojen_2018,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2018,
  Statutes.rakennusten_jalleenhankinta_arvon_2018,
  Statutes.peruskoron_vahvistamisesta_2018,
  Statutes.peruskoron_vahvistamisesta_2018_429,
  Statutes.verontilityslain_ssa_tarkoitettujen_2017,
  Statutes.keskinaisesta_avunannosta_yhteistyos_2017,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2017,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2017_86,
  Statutes.keskinaisesta_avunannosta_yhteistyos_2017_717,
  Statutes.kunnan_osan_siirtamisesta,
  Statutes.keskinaisesta_avunannosta_yhteistyos_2017_77,
  Statutes.veroasioita_tiedonvaihdosta_yhdistyn,
  Statutes.porotaloudesta_saatujen_tulojen_2017,
  Statutes.keskinaisesta_avunannosta_yhteistyos_2017_980,
  Statutes.yksittaisten_kuntien_verovuoden_2017,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2017,
  Statutes.yksittaisten_kuntien_verovuoden_2017_3,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2017,
  Statutes.rakennusten_jalleenhankinta_arvon_2017,
  Statutes.suomi_vuoden_kuluttua,
  Statutes.presidentit_vuoden_juhlarahoista,
  Statutes.peruskoron_vahvistamisesta_2017,
  Statutes.peruskoron_vahvistamisesta_2017_339,
  Statutes.verontilityslain_ssa_tarkoitettujen_2016,
  Statutes.verovuoden_jaannosveron_erapaivista_2016,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2016,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2016_1163,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2016_283,
  Statutes.aasian_infrastruktuuri_investointipa,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2016_1162,
  Statutes.veroasioita_tiedonvaihdosta_yhdistyn_2016,
  Statutes.porotaloudesta_saatujen_tulojen_2016,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2016
]

private def valtiovarainministerioArkistoStatutesPartB : List StatuteId := [
  Statutes.vuoden_taidekilpailupalkintojen_vero_2016,
  Statutes.rakennusten_jalleenhankinta_arvon_2016,
  Statutes.presidentit_vuoden_juhlarahoista_2016,
  Statutes.peruskoron_vahvistamisesta_2016,
  Statutes.peruskoron_vahvistamisesta_2016_439,
  Statutes.kansainvalista_valuuttarahastoa_kosk_2016,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2016_1216,
  Statutes.verontilityslain_ssa_tarkoitettujen_2015,
  Statutes.verosaannosten_kansainvalisen_noudat,
  Statutes.vakausmaksujen_siirrosta_yhteiseen,
  Statutes.veroasioita_tiedonvaihdosta_brunein,
  Statutes.veroasioita_tiedoista_botswanan,
  Statutes.veroasioita_tiedoista_jamaikan,
  Statutes.verosaannosten_kansainvalisen_noudat_2015,
  Statutes.porotaloudesta_saatujen_tulojen_2015,
  Statutes.aasian_infrastruktuuri_investointipa_2015,
  Statutes.yksittaisten_kuntien_verovuoden_2015,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2015,
  Statutes.talletuspankin_velvollisuudesta_anta,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2015,
  Statutes.suomalainen_urheilu_vuoden,
  Statutes.suomalainen_urheilu_vuoden_2015,
  Statutes.peruskoron_vahvistamisesta_2015,
  Statutes.peruskoron_vahvistamisesta_2015_701,
  Statutes.liettuan_liittymisesta_vakausmekanis,
  Statutes.vuoden_tuloveroasteikkolaki_2015,
  Statutes.verontilityslain_ssa_tarkoitettujen_2014,
  Statutes.vaestotietojarjestelmaan_talletettav,
  Statutes.costa_rican_kanssa,
  Statutes.veroasioita_tiedoista_niuen,
  Statutes.vakausmaksujen_siirrosta_yhteiseen_2014,
  Statutes.keskinaisesta_avunannosta_yhteistyos_2014,
  Statutes.veroasioita_tiedonvaihdosta_panaman,
  Statutes.porotaloudesta_saatujen_tulojen_2014,
  Statutes.yksittaisten_kuntien_evankelis,
  Statutes.vaestotietojarjestelmasta_vaestoreki,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2014,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2014,
  Statutes.rakennusten_jalleenhankinta_arvon_2014,
  Statutes.peruskoron_vahvistamisesta_2014,
  Statutes.peruskoron_vahvistamisesta_2014_439,
  Statutes.latvian_liittymisesta_vakausmekanism,
  Statutes.verontilityslain_ssa_tarkoitettujen_2013,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2013,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2013_275,
  Statutes.tulo_varallisuusveroja_koskevan,
  Statutes.veroasioita_tiedoista_belizen,
  Statutes.veroasioita_tiedoista_dominican,
  Statutes.veroasioita_tiedoista_samoan,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2013_212,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2013_89,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2013_214,
  Statutes.veroasioita_tiedoista_botswanan_2013,
  Statutes.veroasioita_tiedoista_liberian,
  Statutes.veroasioita_tiedonvaihdosta_panaman_2013,
  Statutes.veroasioita_tiedoista_niuen_2013,
  Statutes.veroasioita_tiedoista_jamaikan_2013,
  Statutes.porotaloudesta_saatujen_tulojen_2013,
  Statutes.yksittaisten_kuntien_evankelis_2013,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2013,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2013,
  Statutes.rakennusten_jalleenhankinta_arvon_2013,
  Statutes.monikulttuurisuus_juhlarahasta,
  Statutes.peruskoron_vahvistamisesta_2013,
  Statutes.peruskoron_vahvistamisesta_2013_864,
  Statutes.vuoden_tuloveroasteikkolaki_2013,
  Statutes.tarjousasiakirjan_sisallosta_julkist,
  Statutes.verontilityslain_ssa_tarkoitettujen_2012,
  Statutes.verovuoden_jaannosveron_metsanhoitom,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2012,
  Statutes.vaestorekisteriasiakirjojen_laillist,
  Statutes.veroasioita_tiedonvaihdosta_liechten,
  Statutes.veroasioita_tiedoista_marshallinsaar,
  Statutes.veroasioita_tiedoista_seychellien,
  Statutes.veroasioita_tiedoista_bahrainin,
  Statutes.veroasioita_tiedoista_grenadan,
  Statutes.veroasioita_tiedoista_mauritiuksen,
  Statutes.vaestorekisteriasiakirjojen_laillist_2012,
  Statutes.veroasioita_tiedonvaihdosta_brunein_2012,
  Statutes.tulo_varallisuusveroja_koskevan_2012,
  Statutes.mauritiuksen_kanssa_veroasioita,
  Statutes.porotaloudesta_saatujen_tulojen_2012,
  Statutes.verovuoden_ennakonpalautusten_maksam,
  Statutes.yksittaisten_kuntien_evankelis_2012,
  Statutes.vesivoimalaitoksen_sen_rakenteiden_2012,
  Statutes.vuoden_taidekilpailupalkintojen_vero_2012,
  Statutes.tasa_arvo_suvaitsevaisuus
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (174 statutes). -/
def valtiovarainministerioArkistoStatutes : List StatuteId :=
  valtiovarainministerioArkistoStatutesPartA ++ valtiovarainministerioArkistoStatutesPartB

/-- Authoritative Finlex entry-into-force dates for flagship VM tax, ESM & RRF instruments:
    - Finland–Estonia Population Registration Act (1217/2023): 1.5.2024
    - Guernsey Tax Protocol Decree (824/2023): 27.5.2023
    - Finland RRF Energy Investment Support 2022–2026 Decree (1112/2021): 2022-01-01 / RRF window 2022–2026
    - Forestry Tax Yield Bases Decision (1067/1997): 1.1.1998 -/
inductive VMArchiveInstrument where
  | estoniaPopulationReg2023
  | guernseyTaxProtocolDecree2023
  | forestryYieldBases1997
  deriving DecidableEq, Repr

def vmArchiveStatute : VMArchiveInstrument → StatuteId
  | .estoniaPopulationReg2023 => Statutes.vaeston_rekisteroinnista_viron
  | .guernseyTaxProtocolDecree2023 => Statutes.tuloverotusta_koskevien_guernseyn
  | .forestryYieldBases1997 => Statutes.metsataloudesta_saatujen_tulojen_1997

def vmArchiveEntryDate : VMArchiveInstrument → Date
  | .estoniaPopulationReg2023 => { year := 2024, month := 5, day := 1 }
  | .guernseyTaxProtocolDecree2023 => { year := 2023, month := 5, day := 27 }
  | .forestryYieldBases1997 => { year := 1998, month := 1, day := 1 }

def isVMArchiveInForceOn (inst : VMArchiveInstrument) (d : Date) : Bool :=
  decide (vmArchiveEntryDate inst ≤ d)

theorem vm_arkisto_rules_and_registry :
    valtiovarainministerioArkistoStatutes.length = 174 ∧
    (vmArchiveStatute .estoniaPopulationReg2023).rank = .actOfParliament ∧
    isVMArchiveInForceOn .estoniaPopulationReg2023 { year := 2024, month := 5, day := 1 } = true ∧
    isVMArchiveInForceOn .estoniaPopulationReg2023 { year := 2024, month := 4, day := 30 } = false ∧
    isVMArchiveInForceOn .forestryYieldBases1997 { year := 1998, month := 1, day := 1 } = true := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  simp only [valtiovarainministerioArkistoStatutes, List.length_append]
  rfl

end FinnishLaw.Archive.ValtiovarainministerioArkisto
