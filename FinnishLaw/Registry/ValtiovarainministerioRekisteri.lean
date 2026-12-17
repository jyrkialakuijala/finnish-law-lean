import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of Finance Historical Registry Expansion (226 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 226 live consolidated statutes):
- Laki eräistä talonrakennustöistä eräissä kunnissa vuodelta 1974 suoritettavasta investointiverosta (766/1974): `/akn/fi/act/statute-consolidated/1974/766/fin@`
- Asetus Afrikan kehitysrahaston perustamissopimuksen voimaansaattamisesta (140/1974): `/akn/fi/act/statute-consolidated/1974/140/fin@`
- Asetus valtioneuvoston lainanottovaltuuksista (1006/1974): `/akn/fi/act/statute-consolidated/1974/1006/fin@`
- Laki merimiesveron suorittamisesta vuonna 1974 (375/1974): `/akn/fi/act/statute-consolidated/1974/375/fin@`
- Laki eräiden elintarviketuotteiden valmisteverosta (282/1973): `/akn/fi/act/statute-consolidated/1973/282/fin@19740990`
- Laki eräistä väliaikaisista poikkeussäännöksistä verolakeihin (928/1973): `/akn/fi/act/statute-consolidated/1973/928/fin@19750273`
- Asetus asuntotulon verottamisesta eräissä tapauksissa (994/1973): `/akn/fi/act/statute-consolidated/1973/994/fin@`
- Asetus eräiden valtiovarainministeriön sekä sen alaisten hallinnonalojen virkojen ja toimien perustamisesta ja lakkauttamisesta (56/1973): `/akn/fi/act/statute-consolidated/1973/56/fin@`
-/

namespace FinnishLaw.Registry.ValtiovarainministerioRekisteri

open FinnishLaw.Core

private def valtiovarainministerioRekisteriStatutesPart1 : List StatuteId := [
  Statutes.talonrakennustoista_eraissa_kunnissa,
  Statutes.afrikan_kehitysrahaston_perustamisso_1974,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1974,
  Statutes.merimiesveron_suorittamisesta_vuonna_1974_375,
  Statutes.elintarviketuotteiden_valmisteverost_1973,
  Statutes.valiaikaisista_poikkeussaannoksista_1973,
  Statutes.asuntotulon_verottamisesta_eraissa,
  Statutes.valtiovarainministerion_sen_alaisten_1973,
  Statutes.maa_teollisuuskiinteistopankki_oy_1973,
  Statutes.islannin_norjan_ruotsin_1973_22,
  Statutes.islannin_norjan_ruotsin_1973_23,
  Statutes.takauksen_antamisesta_keskusmetsalau,
  Statutes.ahvenanmaan_maakuntaan_kuuluvien,
  Statutes.valtiovarainministerion_virkojen_toi,
  Statutes.talonrakennustoista_vuodelta_suorite,
  Statutes.talonrakennustoista_vuodelta_suorite_1973,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1973,
  Statutes.tasavallan_ison_britannian,
  Statutes.vapaakauppaliiton_perustamista_koske_1972,
  Statutes.valtiovarainministerion_sen_alaisten_1972,
  Statutes.vapaakauppaliiton_perustamista_koske_1972_190,
  Statutes.valiaikaisista_poikkeussaannoksista_1972,
  Statutes.enontekion_inarin_utsjoen,
  Statutes.japanin_kanssa_tulon,
  Statutes.ceylonin_valilla_sovitun,
  Statutes.sosialististen_neuvostotasavaltojen_1972_951,
  Statutes.sosialististen_neuvostotasavaltojen_1972_950,
  Statutes.teollistamisrahasto_oy_industrializa_1972,
  Statutes.yhden_vanhemman_hallitussihteerin_1972,
  Statutes.teollisuus_hypoteekkipankki_oy_1972,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1972,
  Statutes.tasausverolaki,
  Statutes.elintarviketuotteiden_valmisteverost_1971,
  Statutes.suhdanneveroasetus,
  Statutes.valtiovarainministerion_sen_alaisten_1971,
  Statutes.kehitysalueiden_matkailuyritystoimin,
  Statutes.tavaroista_suoritettavasta_liikevaih,
  Statutes.valiaikaisista_poikkeussaannoksista_1971,
  Statutes.talletusten_veronhuojennuslaki_1971,
  Statutes.kiinteistopankki_oy_n_1971,
  Statutes.puolan_kanssa_tavaroiden,
  Statutes.sosialististen_neuvostotasavaltain_l_1971_904,
  Statutes.yhden_vanhemman_hallitussihteerin_1971,
  Statutes.sosialististen_neuvostotasavaltojen_1971_907,
  Statutes.sosialististen_neuvostotasavaltain_l_1971_905,
  Statutes.sosialististen_neuvostotasavaltojen_1971_906,
  Statutes.teollisuus_hypoteekkipankki_oy_1971,
  Statutes.mortgage_bank_of_1971,
  Statutes.maankuivatuslainan_osaksi_kokonaan,
  Statutes.ulkomaisen_kunnallisobligaatiolainan,
  Statutes.helsingin_v_vi,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1971,
  Statutes.merimiesveroasetus,
  Statutes.valtiovarainministerion_kasiteltavis,
  Statutes.margariinien_valmisteverosta,
  Statutes.suhdanneverolaki,
  Statutes.valiaikaisista_poikkeuksista_verolak_1970,
  Statutes.asuntolainan_saaneen_asunto,
  Statutes.liiketoiminnan_kehittamisrahaston_ka,
  Statutes.kehitysalueiden_matkailuyritystoimin_1970,
  Statutes.kehitysalueiden_tuotannollisen_toimi_1970,
  Statutes.elintarviketuotteiden_valmisteverost_1970,
  Statutes.saastopankkitarkastuksesta,
  Statutes.osuuspankkitarkastuksesta,
  Statutes.islantia_varten_perustettavan,
  Statutes.islantia_varten_perustettavan_1970,
  Statutes.teollistamisrahasto_oy_industrializa_1970,
  Statutes.vientiluotto_oy_finlands_1970,
  Statutes.takauksen_antamisesta_suomi,
  Statutes.yhden_hallitusneuvoksen_viran,
  Statutes.vastuusta_imatran_voima,
  Statutes.merenkulun_edistamiseksi_myonnettavi,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1970,
  Statutes.ulkomaanliikenteessa_olevissa_matkus,
  Statutes.suhdannerahastosta,
  Statutes.virkapukuavustuksesta,
  Statutes.postipankkiasetus,
  Statutes.obligaatiolainojen_veronhuojennuksis,
  Statutes.tutkimusten_rahoittamisesta_maatilat,
  Statutes.keskioluen_vahvan_oluen
]

private def valtiovarainministerioRekisteriStatutesPart2 : List StatuteId := [
  Statutes.kehitysalueiden_tuotannollisen_toimi_1969,
  Statutes.ilmoittamisvelvollisuudesta_liiketoi,
  Statutes.valiaikaisista_poikkeussaannoksista_1969,
  Statutes.valtiovarainministerion_sen_alaisten_1969,
  Statutes.elintarviketuotteiden_valmisteverost_1969,
  Statutes.obligaatioiden_veronhuojennuksista,
  Statutes.suhdannetalletusten_verottamisesta,
  Statutes.ranskan_valisen_maantiekuljetuksia,
  Statutes.teollisuus_hypoteekkipankki_oy_1969,
  Statutes.lykkayksen_myontamisesta_maatilatalo_1969,
  Statutes.valmisteverokonttorin_lakkauttamises,
  Statutes.lisavaltuuksien_antamisesta_valtione_1969,
  Statutes.tyomarkkinajarjestojen_jasenmaksujen,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1969,
  Statutes.verohallinnon_uudistamisen_voimaanpa,
  Statutes.elintarviketuotteiden_valmisteverost_1968,
  Statutes.talletusten_veronhuojennuslaki_1968,
  Statutes.valtiovarainministerion_sen_alaisten_1968,
  Statutes.matkustajaverosta,
  Statutes.ulkomaalaisen_aluksen_poikkeamisesta,
  Statutes.matkustajaverosta_1968,
  Statutes.tanskan_valiseen_maataloustuotteiden,
  Statutes.investointien_edistamiseksi_myonnett,
  Statutes.valiaikaisista_poikkeussaannoksista_1968,
  Statutes.ruotsin_valisen_tiettya,
  Statutes.ruotsin_valisen_tiettya_1968,
  Statutes.intian_valilla_sovitun,
  Statutes.teollistamisrahasto_oy_industrializa_1968,
  Statutes.teollisuus_hypoteekkipankki_oy_1968,
  Statutes.lisavaltuuksien_antamisesta_valtione_1968,
  Statutes.lisavaltuuksien_antamisesta_valtione_1968_672,
  Statutes.lappeenrannan_tullikamarin_perustami,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1968,
  Statutes.degerbyn_tullikamarin_lakkauttamises,
  Statutes.auto_moottoripyoraverosta,
  Statutes.elakeneuvottelukunnasta,
  Statutes.palkkatuloista_verotuksessa_tehtavis,
  Statutes.elintarviketuotteiden_valmisteverost_1967,
  Statutes.valiaikaisista_poikkeuksista_verolak_1967,
  Statutes.valtiovarainministerion_sen_alaisten_1967,
  Statutes.vuonna_liikkeelle_laskettujen,
  Statutes.iso_britannian_pohjois_1967,
  Statutes.iso_britannian_pohjois_1967_74,
  Statutes.tanskan_valiseen_maataloustuotteiden_1967,
  Statutes.tasavallan_vapaakauppaliiton_jasenva_1967,
  Statutes.sosialististen_neuvostotasavaltain_l_1967,
  Statutes.sosialististen_neuvostotasavaltain_l_1967_214,
  Statutes.sosialististen_neuvostotasavaltain_l_1967_213,
  Statutes.vapaakauppaliiton_perustamista_koske_1967,
  Statutes.teollistamisrahasto_oy_n_1967,
  Statutes.vuoden_velkasitoumuslainan_veronhuoj,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1967,
  Statutes.eduskunnan_oikeusasiamiehen_elakkees,
  Statutes.kehitysalueiden_teollisuuden_veronhu,
  Statutes.vientivarausrahastoista,
  Statutes.vuonna_liikkeelle_laskettujen_1966,
  Statutes.valiaikaisista_poikkeussaannoksista_1966_667,
  Statutes.valiaikaisista_poikkeuksista_verolak_1966,
  Statutes.valtiovarainministerion_sen_alaisten_1966,
  Statutes.vapaakauppaliiton_perustamista_koske_1966,
  Statutes.aasian_kehityspankkia_koskevan,
  Statutes.vapaakauppaliiton_perustamista_koske_1966_697,
  Statutes.aasian_kehityspankkia_koskevan_1966,
  Statutes.merenkulun_edistamiseksi_myonnettavi_1966,
  Statutes.kehitysalueiden_teollisuuden_veronhu_1966,
  Statutes.elintarviketuotteiden_valmisteverost_1966,
  Statutes.langnasin_tulliaseman_perustamisesta,
  Statutes.vientivarausrahastoista_1966,
  Statutes.vapaakauppaliiton_perustamista_koske_1966_596,
  Statutes.valtiovarainministerion_hallitusneuv,
  Statutes.vientiluotto_oy_finlands_1966,
  Statutes.lisavaltuuksien_myontamisesta_valtio_1966,
  Statutes.lisavaltuuksien_antamisesta_valtione_1966,
  Statutes.osastopaallikon_viran_perustamisesta_1966,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1966,
  Statutes.makeisvalmisteverosta,
  Statutes.virvoitusjuomaverosta_1965,
  Statutes.nestemaisten_polttoaineiden_valmiste_1965,
  Statutes.moottoriajoneuvoverosta_lain,
  Statutes.leipomotuotteiden_valmisteverosta
]

private def valtiovarainministerioRekisteriStatutesPart3 : List StatuteId := [
  Statutes.veronkuittausasetus,
  Statutes.tanskan_valiseen_maataloustuotteiden_1965,
  Statutes.sosialististen_neuvostotasavaltojen_1965_210,
  Statutes.talletusten_verohuojennuslaki_1965,
  Statutes.sosialististen_neuvostotasavaltojen_1965_209,
  Statutes.moottoripetrolin_valiaikaisesta_vapa,
  Statutes.lisavaltuuksien_antamisesta_valtione_1965,
  Statutes.teollistamisrahasto_oy_n_1965,
  Statutes.lisavaltuuksien_antamisesta_lainanot_1965,
  Statutes.vuoden_obligaatiolainojen_veronhuoje,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1965,
  Statutes.liikevaihtoveron_palautusten_verotta,
  Statutes.moottoriajoneuvoverosta,
  Statutes.elokuvaveroasetus,
  Statutes.virvoitusjuomaverosta_1964,
  Statutes.valiaikaisista_poikkeussaannoksista_1964_651,
  Statutes.valiaikaisista_poikkeussaannoksista_1964_40,
  Statutes.leipomotuotteiden_valmisteverosta_1964,
  Statutes.valtiolle_vuodelta_suoritettavasta_1964,
  Statutes.tulliaseman_perustamisesta_inkooseen,
  Statutes.valtiolle_vuodelta_suoritettavasta_1964_39,
  Statutes.tasavallan_sosialististen_neuvostota_1964,
  Statutes.sosialististen_neuvostotasavaltojen_1964,
  Statutes.sosialististen_neuvostotasavaltojen_1964_528,
  Statutes.sosialististen_neuvostotasavaltojen_1964_676,
  Statutes.sosialististen_neuvostotasavaltojen_1964_205,
  Statutes.sosialistisen_neuvostotasavaltojen_l,
  Statutes.valtuuksien_myontamisesta_valtioneuv,
  Statutes.lisavaltuuksien_antamisesta_valtione_1964,
  Statutes.lisavaltuuksien_antamisesta_valtione_1964_382,
  Statutes.lisavaltuuksien_antamisesta_valtione_1964_61,
  Statutes.korppoon_valiaikaisen_tulliaseman,
  Statutes.vuoden_obligaatiolainojen_veronhuoje_1964,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1964,
  Statutes.liikevaihtoveron_palauttamisesta,
  Statutes.maataloustuotteiden_markkinoimisraha,
  Statutes.vastuusta_teollistamisrahasto_oy,
  Statutes.leipomotuotteiden_valmisteverosta_1963,
  Statutes.valtiovarainministerion_sen_alaisten_1963,
  Statutes.maankuivatuslainan_osaksi_kokonaan_1963,
  Statutes.liikevaihtoveron_palauttamisesta_lai,
  Statutes.valiaikaisista_poikkeussaannoksista_1963,
  Statutes.uuden_liikevaihtoverolain_aiheuttami,
  Statutes.sosialististen_neuvostotasavaltojen_1963,
  Statutes.veron_ennakon_maksuajan,
  Statutes.sosialististen_neuvostotasavaltojen_1963_190,
  Statutes.sosialististen_neuvostotasavaltojen_1963_653,
  Statutes.sosialististen_neuvostotasavaltojen_1963_189,
  Statutes.kahden_vanhemman_hallitussihteerin,
  Statutes.teollisuus_hypoteekkipankki_oy_1963,
  Statutes.lisavaltuuksien_antamisesta_valtione_1963,
  Statutes.lisavaltuuksien_antamisesta_valtione_1963_517,
  Statutes.teollistamisrahasto_oy_nimiselle,
  Statutes.vastuusta_teollistamisrahasto_oy_1963,
  Statutes.imatran_voima_osakeyhtion_1963,
  Statutes.vuoden_obligaatiolainojen_verohuojen,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1963,
  Statutes.tulitikkuverosta,
  Statutes.palkkatuloista_verotuksessa_tehtavis_1962,
  Statutes.asuntotuotannon_veronhuojennuslaki,
  Statutes.talletusten_veronhuojennuksista,
  Statutes.yhteisojen_vuoden_tulojen,
  Statutes.asuntotuotannon_veronhuojennusasetus,
  Statutes.valiaikaisista_poikkeussaannoksista_1962_3,
  Statutes.tullitariffilain_1962,
  Statutes.sosialististen_neuvostotasavaltojen_1962
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (226 statutes). -/
def valtiovarainministerioRekisteriStatutes : List StatuteId :=
  valtiovarainministerioRekisteriStatutesPart1 ++ valtiovarainministerioRekisteriStatutesPart2 ++ valtiovarainministerioRekisteriStatutesPart3

/-- Finlex lifecycle metadata for flagship VM tax & fund statutes, properly separating
    original enactment / in-force validity from later consolidated amendment effective dates:
    - Passenger Ship Duty-Free Taxation Act (397/1969): originally in force from 1.7.1969;
      2027 consolidated amendment effective 1.1.2027.
    - State Counter-Cyclical Fund Act (891/1969): consolidated text verified 31.12.1989.
    - Car & Motorcycle Tax Decree (483/1967): consolidated text verified 23.3.1994. -/
inductive VMRekisteriInstrument where
  | shipDutyFreeTaxAct1969
  | stateCounterCyclicalFund1969
  | carMotorcycleTaxDecree1967
  deriving DecidableEq, Repr

def vmRekisteriStatute : VMRekisteriInstrument → StatuteId
  | .shipDutyFreeTaxAct1969 => Statutes.ulkomaanliikenteessa_olevissa_matkus
  | .stateCounterCyclicalFund1969 => Statutes.suhdannerahastosta
  | .carMotorcycleTaxDecree1967 => Statutes.auto_moottoripyoraverosta

def vmRekisteriLifecycle : VMRekisteriInstrument → StatuteLifecycle
  | .shipDutyFreeTaxAct1969 => {
      enactedOn := { year := 1969, month := 6, day := 13 }
      inForce := { validFrom := { year := 1969, month := 7, day := 1 }, validTo := none }
      lastVerifiedAmendment := some { year := 2027, month := 1, day := 1 }
    }
  | .stateCounterCyclicalFund1969 => {
      enactedOn := { year := 1969, month := 12, day := 30 }
      inForce := { validFrom := { year := 1989, month := 12, day := 31 }, validTo := none }
      lastVerifiedAmendment := some { year := 1989, month := 12, day := 31 }
    }
  | .carMotorcycleTaxDecree1967 => {
      enactedOn := { year := 1967, month := 11, day := 14 }
      inForce := { validFrom := { year := 1994, month := 3, day := 23 }, validTo := none }
      lastVerifiedAmendment := some { year := 1994, month := 3, day := 23 }
    }

def vmRekisteriEntryDate (inst : VMRekisteriInstrument) : Date :=
  (vmRekisteriLifecycle inst).inForce.validFrom

/-- Whether the underlying statute is in force on `d` (using `ValidityInterval.contains`). -/
def isVMRekisteriInForceOn (inst : VMRekisteriInstrument) (d : Date) : Bool :=
  (vmRekisteriLifecycle inst).inForce.contains d

/-- Whether the 2027 consolidated amendment to Act 397/1969 has taken effect on `d`. -/
def isShipDutyFree2027AmendmentEffectiveOn (d : Date) : Bool :=
  match (vmRekisteriLifecycle .shipDutyFreeTaxAct1969).lastVerifiedAmendment with
  | some amendDate => decide (amendDate ≤ d)
  | none => false

theorem vm_rekisteri_rules_and_registry :
    valtiovarainministerioRekisteriStatutes.length = 226 ∧
    (vmRekisteriStatute .shipDutyFreeTaxAct1969).rank = .actOfParliament ∧
    isVMRekisteriInForceOn .shipDutyFreeTaxAct1969 { year := 2026, month := 12, day := 31 } = true ∧
    isVMRekisteriInForceOn .shipDutyFreeTaxAct1969 { year := 2027, month := 1, day := 1 } = true ∧
    isShipDutyFree2027AmendmentEffectiveOn { year := 2026, month := 12, day := 31 } = false ∧
    isShipDutyFree2027AmendmentEffectiveOn { year := 2027, month := 1, day := 1 } = true := by
  refine ⟨?_, rfl, by decide, by decide, by decide, by decide⟩
  simp only [valtiovarainministerioRekisteriStatutes, List.length_append]
  rfl

end FinnishLaw.Registry.ValtiovarainministerioRekisteri
