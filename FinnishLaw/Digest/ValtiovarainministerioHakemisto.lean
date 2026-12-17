import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of Finance Historical Digest Expansion (209 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 209 live consolidated statutes):
- Laki Sosialististen Neuvostotasavaltojen Liiton kanssa tullikysymyksistä tehdyn sopimuksen eräiden muutosten hyväksymisestä (413/1962): `/akn/fi/act/statute-consolidated/1962/413/fin@`
- Asetus valtuuksien myöntämisestä valtioneuvostolle antaa valtion takuu ulkomaisesta lainasta (388/1962): `/akn/fi/act/statute-consolidated/1962/388/fin@`
- Laki valtion vuoden 1963 obligaatiolainojen veronhuojennuksista (648/1962): `/akn/fi/act/statute-consolidated/1962/648/fin@`
- Asetus tullikamarin perustamisesta Lahden kaupunkiin (258/1962): `/akn/fi/act/statute-consolidated/1962/258/fin@`
- Asetus valtioneuvoston lainanottovaltuuksista (670/1962): `/akn/fi/act/statute-consolidated/1962/670/fin@`
- Laki tulitikkuverosta (598/1962): `/akn/fi/act/statute-consolidated/1962/598/fin@`
- Laki eräistä omaisuuden luovutuksista saadun voiton väliaikaisesta verovapaudesta (342/1961): `/akn/fi/act/statute-consolidated/1961/342/fin@19840779`
- Laki henkilöautoista ja moottoripyöristä suoritettavasta verosta (563/1961): `/akn/fi/act/statute-consolidated/1961/563/fin@`
-/

namespace FinnishLaw.Digest.ValtiovarainministerioHakemisto

open FinnishLaw.Core

private def valtiovarainministerioHakemistoStatutesPart1 : List StatuteId := [
  Statutes.sosialististen_neuvostotasavaltojen_1962_413,
  Statutes.valtuuksien_myontamisesta_valtioneuv_1962,
  Statutes.vuoden_obligaatiolainojen_veronhuoje_1962,
  Statutes.tullikamarin_perustamisesta_lahden,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1962,
  Statutes.tulitikkuverosta_1962,
  Statutes.omaisuuden_luovutuksista_saadun,
  Statutes.henkiloautoista_moottoripyorista_suo,
  Statutes.auto_moottoripyoraverosta_1961,
  Statutes.sosialististen_neuvostotasavaltojen_1961,
  Statutes.pientonniston_veronhuojennuksista,
  Statutes.sosialististen_neuvostotasavaltojen_1961_381,
  Statutes.valtuuksien_myontamisesta_valtioneuv_1961,
  Statutes.asuntotuotannon_veronhuojennuslakien,
  Statutes.vuoden_obligaatiolainojen_veronhuoje_1961,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1961,
  Statutes.tulitikkuverosta_1961,
  Statutes.valiaikaisista_poikkeussaannoksista_1960,
  Statutes.sopimustullien_kantamisesta_eraissa,
  Statutes.verosopimuksissa_tarkoitetuista_tulo,
  Statutes.sopimustullien_kantamisesta_eraissa_1960,
  Statutes.vuoden_obligaatiolainojen_veronhuoje_1960,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1960,
  Statutes.sopimustullien_kantamisesta_eraissa_1960_409,
  Statutes.ravintorasvoista_suoritettavasta_val,
  Statutes.keskusverolautakunnasta,
  Statutes.tullien_kantamisesta_vuonna,
  Statutes.nestemaisten_polttoaineiden_valmiste_1959,
  Statutes.nestemaisten_polttoaineiden_valmiste_1959_138,
  Statutes.talletusten_veronhuojennuksista_1959,
  Statutes.valtiovarainministerion_valittoman_v,
  Statutes.ojittamista_pengertamista_varten,
  Statutes.asuntotuotannon_veronhuojennuslain,
  Statutes.ennakkoperintalain_kirkollisverojen,
  Statutes.verotuslain_kirkollisverojen_maaraam,
  Statutes.polttooljysta_suoritetun_liikevaihto,
  Statutes.valiaikaisen_tulliaseman_perustamise,
  Statutes.verotuslain_ahvenanmaan_maakunnassa,
  Statutes.huviverolautakunnasta,
  Statutes.veronhuojennustilille_tehdyn_talletu,
  Statutes.valiaikaisista_poikkeussaannoksista_1959,
  Statutes.kunnan_lisatalousarviosta,
  Statutes.lisavaltuuksien_antamisesta_valtione_1959,
  Statutes.vuoden_obligaatiolainojen_veronhuoje_1959,
  Statutes.vuoden_obligaatiolainojen_veronhuoje_1959_254,
  Statutes.vuodelta_suoritettavasta_moottoriajo,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1959,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1959_27,
  Statutes.tuontikaupparahastosta,
  Statutes.pohjois_teollisuuden_veronhuojennuks,
  Statutes.auto_moottoripyoraverosta_1958,
  Statutes.asuntotuotannon_veronhuojennuslaki_1958,
  Statutes.pohjois_teollisuuden_veronhuojennuks_1958,
  Statutes.merenkulun_edistamiseksi_myonnettavi_1958,
  Statutes.valiaikaisista_poikkeussaannoksista_1958,
  Statutes.aero_oy_nimisen,
  Statutes.valtuuksien_myontamisesta_valtioneuv_1958,
  Statutes.lisavaltuuksien_antamisesta_valtione_1958,
  Statutes.lisavaltuuksien_antamisesta_valtione_1958_558,
  Statutes.yhden_nuoremman_hallitussihteerin,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1958,
  Statutes.henkiloautoista_moottoripyorista_suo_1957,
  Statutes.nestemaisten_polttoaineiden_valmiste_1957,
  Statutes.tullien_kantamisesta_vuonna_1957,
  Statutes.valiaikaisista_poikkeussaannoksista_1957,
  Statutes.henkiloautojen_moottoripyorien_ylima,
  Statutes.henkiloautojen_moottoripyorien_ylima_1957,
  Statutes.lahjoitusrahastojen_yhdistamisesta,
  Statutes.valtuuden_myontamisesta_valtioneuvos,
  Statutes.lisavaltuuksien_antamisesta_valtione_1957,
  Statutes.vuoden_tulojen_omaisuuden,
  Statutes.brasilialle_tehtyjen_tullimyonnytyst,
  Statutes.kiinalle_tehtyjen_tullimyonnytysten,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1957,
  Statutes.asuinrakennusten_tuotantoon_kaytetty,
  Statutes.tullien_kantamisesta_vuonna_1956,
  Statutes.tasavallan_tanskan_kuningaskunnan_1956,
  Statutes.tasavallan_tanskan_kuningaskunnan_1956_430,
  Statutes.valiaikaisista_poikkeussaannoksista_1956,
  Statutes.valtuuden_myontamisesta_valtioneuvos_1956
]

private def valtiovarainministerioHakemistoStatutesPart2 : List StatuteId := [
  Statutes.kunnan_lisatalousarviosta_1956,
  Statutes.valtuuksien_myontamisesta_valtioneuv_1956,
  Statutes.lisavaltuuksien_antamisesta_valtione_1956,
  Statutes.porkkalan_alueen_palautuksen,
  Statutes.indeksiehtoisten_obligatiolainojen_i,
  Statutes.valiaikaisen_tulliaseman_perustamise_1956,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1956,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1956_88,
  Statutes.merimiesten_avustusrahaston_lakkautt,
  Statutes.tullien_kantamisesta_vuonna_1955,
  Statutes.niista_kursseista_joita,
  Statutes.asuinrakennusten_tuotantoon_kaytetty_1955,
  Statutes.valiaikaisista_poikkeussaannoksista_1955,
  Statutes.tasavallan_norjan_kuningaskunnan_1955_267,
  Statutes.turun_kaupungin_poliisilaitoksen,
  Statutes.helsingin_poliisilaitoksessa_palvell,
  Statutes.lisavaltuuksien_antamisesta_valtione_1955,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1955,
  Statutes.sopimustullien_korottamisesta,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1955_9,
  Statutes.talletusten_obligatioiden_osuustodis,
  Statutes.tullien_kantamisesta_vuonna_1954,
  Statutes.valiaikaisista_poikkeusaannoksista_v,
  Statutes.suhdannevarausten_suorittamisesta_ni,
  Statutes.valtuuksien_myontamisesta_valtioneuv_1954_452,
  Statutes.indeksiehtoisten_obligatiolainojen_i_1954,
  Statutes.valtiovarainministerion_virkojen_toi_1954,
  Statutes.takuun_myontamisesta_oy,
  Statutes.valtuuksien_antamisesta_valtioneuvos,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1954,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1954_104,
  Statutes.laamanninkarajajyvarahaston_lakkautt,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1954_26,
  Statutes.hataapurahaston_lakkauttamisesta,
  Statutes.asuntotuotannon_veronhuojennuslaki_1953,
  Statutes.saastopankkitarkastuksesta_saastopan,
  Statutes.tasavallan_ison_britannian_1953,
  Statutes.palkinto_obligatiolainan_obligatioid,
  Statutes.ison_britannian_pohjois_1953_37,
  Statutes.valiaikaisista_poikkeussaannoksista_1953,
  Statutes.niista_kertoimista_joilla,
  Statutes.lisavaltuuksien_antamisesta_valtione_1953,
  Statutes.lisavaltuuksien_antamisesta_valtione_1953_283,
  Statutes.vuoden_indeksiehtoisen_obligatiolain,
  Statutes.tulo_menoarvion_ulkopuolella,
  Statutes.merenkulun_edistamiseksi_myonnettavi_1953,
  Statutes.yksityiselle_suoritettavan_ralssiver,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1953,
  Statutes.meijerilainarahaston_lakkauttamisest,
  Statutes.tullien_kantamisesta_vuonna_1953,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1953_3,
  Statutes.kunnan_lisatalousarviosta_1953,
  Statutes.tullien_kantamisesta_vuonna_1952,
  Statutes.tasavallan_ison_britannian_1952,
  Statutes.valiaikaisista_poikkeussaannoksista_1952,
  Statutes.olympiakisojen_aiheuttamista_poikkeu_1952_251,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1952,
  Statutes.liikevaihtoveroasetus_1951,
  Statutes.helsingin_olympiakisoihin_tuotavien,
  Statutes.eraille_asuntokiinteistojen_omistaji,
  Statutes.valiaikaisista_poikkeussaannoksista_1951,
  Statutes.tullien_kantamisesta_vuonna_1951,
  Statutes.valiaikaisista_poikkeussaannoksista_1951_2,
  Statutes.kunnan_lisatalousarviosta_1951,
  Statutes.valtuuksien_myontamisesta_valtioneuv_1951,
  Statutes.metsateollisuustuotteiden_viennista,
  Statutes.ruotsin_kanssa_virka,
  Statutes.valtuuksien_antamisesta_valtioneuvos_1951,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1951,
  Statutes.talletusten_obligatioiden_osuustodis_1950,
  Statutes.osanotosta_asuntohypoteekkipankin_la,
  Statutes.nuoremman_saastopankkien_tarkastajan,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1950,
  Statutes.tullien_kantamisesta_vuonna_1950,
  Statutes.verotarkastajista,
  Statutes.valmisteverokonttorista,
  Statutes.vakijuomayhtion_verottamisesta_sen,
  Statutes.veronmaksun_laiminlyomisen_johdosta,
  Statutes.ulkomaalta_lahjaksi_saatujen,
  Statutes.kiinteistopankki_osakeyhtio_nimisen
]

private def valtiovarainministerioHakemistoStatutesPart3 : List StatuteId := [
  Statutes.hameenlinnan_mikkelin_savonlinnan,
  Statutes.osanotosta_asuntohypoteekkipankin_la_1949,
  Statutes.korotettujen_tullien_kantamisesta,
  Statutes.tullilaitoksen_tehtavista,
  Statutes.valiaikaisista_poikkeussaannoksista_1949,
  Statutes.valtuuksien_myontamisesta_valtioneuv_1949,
  Statutes.lisavaltuuksien_antamisesta_valtione_1949,
  Statutes.polttooljyn_valiaikaisesta_liikevaih,
  Statutes.valiaikaisen_tullikamarin_perustamis,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1949,
  Statutes.kahviverosta,
  Statutes.tullikamarien_toiminnan_jarjestelyst,
  Statutes.laitosten_maaraamisesta_verovelvolli,
  Statutes.talletusten_obligatioiden_osuustodis_1948,
  Statutes.polttooljyn_valiaikaisesta_liikevaih_1948,
  Statutes.ensimmaiseen_korvauslainaan_kuuluvie,
  Statutes.korotettujen_tullien_kantamisesta_1948,
  Statutes.valiaikaisesta_poikkeussaannoksista,
  Statutes.valiaikaisista_poikkeussaannoksista_1948,
  Statutes.lisavaltuuksien_antamisesta_valtione_1948,
  Statutes.valtuuksien_myontamisesta_valtioneuv_1948,
  Statutes.valtuuksien_antamisesta_valtioneuvos_1948,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1948,
  Statutes.moottoriajoneuvoverosta_lain_1947,
  Statutes.ilmoittamatta_jatetyn_tulon,
  Statutes.tullirajavartiostossa_palvelevien_tu,
  Statutes.valtiovarainministerion_korvausasiai,
  Statutes.valtioneuvoston_oikeuttamisesta_omis_1947,
  Statutes.vuoden_tapahtumien_yhteydessa,
  Statutes.sotatilan_aiheuttamista_poikkeussaan,
  Statutes.vuodelta_toimitettavaa_tulo,
  Statutes.nuoremman_hallitussihteerin_viran_1947_98,
  Statutes.valtuuksien_antamisesta_valtioneuvos_1947,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1947,
  Statutes.talletusten_obligatioiden_omistajill,
  Statutes.kotimaisten_postilahetysten_tullitar,
  Statutes.valirauhansopimuksen_mukaan_sosialis,
  Statutes.osakeyhtioiden_toisen_omaisuudenluov,
  Statutes.toisen_korvauslain_mukaisten_1946,
  Statutes.vuonna_toimitettavaa_kunnallisverotu,
  Statutes.erailta_yhteisoilta_vuosilta,
  Statutes.korotettujen_tullien_kantamisesta_1946,
  Statutes.luovutuksista_saadun_voiton,
  Statutes.tulo_omaisuusverotuksen_poikkeuksell,
  Statutes.lisavaltuuksien_antamisesta_valtione_1946,
  Statutes.lisavaltuuksien_antamisesta_valtione_1946_734,
  Statutes.valtuuksien_myontamisesta_valtioneuv_1946,
  Statutes.valtuuksien_antamisesta_valtioneuvos_1946,
  Statutes.vuodelta_suoritettavan_tulo
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (209 statutes). -/
def valtiovarainministerioHakemistoStatutes : List StatuteId :=
  valtiovarainministerioHakemistoStatutesPart1 ++ valtiovarainministerioHakemistoStatutesPart2 ++ valtiovarainministerioHakemistoStatutesPart3

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` statutory anchors for flagship VM acts:
    - Match Tax Act (Laki tulitikkuverosta, 598/1962): Finlex anchor 1.1.1962
    - Car & Motorcycle Tax Act (563/1961): Finlex anchor 1.1.1961
    - State 1963 Bond Loans Tax Relief Act (648/1962): Finlex anchor 1.1.1962 -/
inductive VMHakemistoInstrument where
  | matchTaxAct1962
  | carMotorcycleTaxAct1961
  | stateBondTaxRelief1962
  deriving DecidableEq, Repr

def vmHakemistoStatute : VMHakemistoInstrument → StatuteId
  | .matchTaxAct1962 => Statutes.tulitikkuverosta_1962
  | .carMotorcycleTaxAct1961 => Statutes.henkiloautoista_moottoripyorista_suo
  | .stateBondTaxRelief1962 => Statutes.vuoden_obligaatiolainojen_veronhuoje_1962

def vmHakemistoIssuedAnchor : VMHakemistoInstrument → Date
  | .matchTaxAct1962 => { year := 1962, month := 1, day := 1 }
  | .carMotorcycleTaxAct1961 => { year := 1961, month := 1, day := 1 }
  | .stateBondTaxRelief1962 => { year := 1962, month := 1, day := 1 }

def isVMHakemistoInForceOn (inst : VMHakemistoInstrument) (d : Date) : Bool :=
  decide (vmHakemistoIssuedAnchor inst ≤ d)

theorem vm_hakemisto_rules_and_registry :
    valtiovarainministerioHakemistoStatutes.length = 209 ∧
    (vmHakemistoStatute .matchTaxAct1962).rank = .actOfParliament ∧
    isVMHakemistoInForceOn .carMotorcycleTaxAct1961 { year := 1961, month := 1, day := 1 } = true ∧
    isVMHakemistoInForceOn .matchTaxAct1962 { year := 1961, month := 12, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [valtiovarainministerioHakemistoStatutes, List.length_append]
  rfl

end FinnishLaw.Digest.ValtiovarainministerioHakemisto
