import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of Economic Affairs & Employment Historical Registry Expansion (174 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 174 live consolidated statutes):
- Asetus Anjalankosken kauppalan perustamisesta (316/1974): `/akn/fi/act/statute-consolidated/1974/316/fin@`
- Asetus työvoima-asiain piiri- ja paikallishallinnosta (80/1973): `/akn/fi/act/statute-consolidated/1973/80/fin@19950871`
- Asetus työvoimaopistosta (930/1973): `/akn/fi/act/statute-consolidated/1973/930/fin@19900235`
- Asetus taloudellisen kilpailun edistämisestä (479/1973): `/akn/fi/act/statute-consolidated/1973/479/fin@19850147`
- Asetus kilpailuasiamiehestä (475/1973): `/akn/fi/act/statute-consolidated/1973/475/fin@19850148`
- Asetus eräiden kauppa- ja teollisuusministeriön ja sen hallinnonalan virkojen perustamisesta ja lakkauttamisesta (441/1973): `/akn/fi/act/statute-consolidated/1973/441/fin@`
- Laki kehitysalueiden tuotannollisen toiminnan työvoimapoliittisesta rahoituksesta (524/1973): `/akn/fi/act/statute-consolidated/1973/524/fin@19750643`
- Asetus eräiden työvoimaministeriön alaisen piiri- ja paikallishallinnon virkojen ja toimien perustamisesta ja lakkauttamisesta (83/1973): `/akn/fi/act/statute-consolidated/1973/83/fin@`
-/

namespace FinnishLaw.Registry.TyoJaElinkeinoministerioRekisteri

open FinnishLaw.Core

private def tyoJaElinkeinoministerioRekisteriStatutesPart1 : List StatuteId := [
  Statutes.anjalankosken_kauppalan_perustamises,
  Statutes.tyovoima_asiain_piiri_1973,
  Statutes.tyovoimaopistosta,
  Statutes.taloudellisen_kilpailun_edistamisest,
  Statutes.kilpailuasiamiehesta,
  Statutes.kauppa_teollisuusministerion_sen_1973,
  Statutes.kehitysalueiden_tuotannollisen_toimi,
  Statutes.tyovoimaministerion_alaisen_piiri,
  Statutes.kauppa_teollisuusministerion_sen_1973_129,
  Statutes.vapaakauppaliiton_perustamista_koske_1973,
  Statutes.aluevaihdon_toimittamisesta_imatran,
  Statutes.romanian_valiseen_pitkaaikaiseen,
  Statutes.keskinaisen_taloudellisen_avun,
  Statutes.kiinan_valilla_tehdyn,
  Statutes.erikoistutkijan_viran_perustamisesta,
  Statutes.tyosuojeluneuvottelukunnasta_tyosuoj,
  Statutes.merimiesten_palvelu_opintotoiminnast,
  Statutes.kahden_tutkijan_viran,
  Statutes.teollisuussihteereista,
  Statutes.vapaakauppaliiton_perustamista_koske_1972_521,
  Statutes.vapaakauppaliiton_perustamista_koske_1972_520,
  Statutes.kauppa_teollisuusministerion_sen_1972,
  Statutes.vankeinhoitolaitoksen_apulaisvartiop,
  Statutes.jugoslavian_kanssa_taloudellisesta,
  Statutes.vapaakauppaliiton_perustamista_koske_1972_316,
  Statutes.vapaakauppaliiton_perustamista_koske_1972_522,
  Statutes.kauppa_teollisuusministerion_hallinn_1972,
  Statutes.alavuden_kauppalan_perustamisesta,
  Statutes.virtain_kauppalan_perustamisesta,
  Statutes.kehitysalueiden_kunnille_yritystoimi,
  Statutes.kauppa_teollisuusministerion_sen_1971,
  Statutes.sosialististen_neuvostotasavaltain_l_1971,
  Statutes.norjan_ruotsin_tanskan_1971_718,
  Statutes.vapaakauppaliiton_perustamista_koske_1971,
  Statutes.vapaakauppaliiton_perustamista_koske_1971_353,
  Statutes.vapaakauppaliiton_perustamista_koske_1971_478,
  Statutes.vientiluotto_oy_finlands_1971,
  Statutes.pohjoismaiden_yhteistyosopimuksen_mu_1971,
  Statutes.kauppa_teollisuusministerion_hallinn_1971,
  Statutes.tyoajasta_virastoissa_laitoksissa,
  Statutes.nuoremman_hallitussihteerin_viran_1971,
  Statutes.ikaalisten_kauppalan_perustamisesta,
  Statutes.huittisten_kauppalan_perustamisesta,
  Statutes.kokemaen_kauppalan_perustamisesta,
  Statutes.parkanon_kauppalan_perustamisesta,
  Statutes.vantaan_kauppalan_perustamisesta,
  Statutes.kaivostoiminnan_aloittamisen_tukemis,
  Statutes.kotitalouden_tekstiilikasityon_opett,
  Statutes.tyovoimaministerion_virkojen_toimien_1970,
  Statutes.teknisen_kasityon_opettajien,
  Statutes.pienteollisuuden_korkotukiluotoista,
  Statutes.teollisuuden_kehittamislautakunnasta,
  Statutes.kauppa_teollisuusministerion_sen_1970,
  Statutes.islannin_vapaakauppaliiton_jasenvalt,
  Statutes.kauppa_teollisuusministerion_virkoje_1970,
  Statutes.tasavallan_hallituksen_amerikan,
  Statutes.tasavallan_hallituksen_amerikan_1970,
  Statutes.ruotsin_valisen_atomienergian_1970,
  Statutes.ruotsin_valisen_atomienergian_1970_580,
  Statutes.vapaakauppaliiton_perustamista_koske_1970,
  Statutes.vapaakauppaliiton_perustamista_koske_1970_384,
  Statutes.vapaakauppaliiton_perustamista_koske_1970_327,
  Statutes.teknista_yhteistyota_sambian,
  Statutes.kauppa_teollisuusministerion_virkoje_1970_542,
  Statutes.tyoriitojen_valtakunnansovittelijan,
  Statutes.patenttiasiamiehista,
  Statutes.pienteollisuuden_korkotukilaki,
  Statutes.pienteollisuuden_vuoden_korkotukiluo,
  Statutes.taloudellisen_yhteistyon_kehityksen_1969,
  Statutes.kauppa_teollisuusministerion_hallinn_1969,
  Statutes.vientimaksun_kantamisesta,
  Statutes.vientimaksun_alentamisesta,
  Statutes.tasavallan_hallituksen_ison,
  Statutes.tasavallan_sosialististen_neuvostota_1969,
  Statutes.tasavallan_vapaakauppaliiton_jasenva,
  Statutes.tasavallan_tshekkoslovakian_sosialis,
  Statutes.tasavallan_korean_demokraattisen,
  Statutes.vapaakauppaliiton_perustamista_koske_1969,
  Statutes.vapaakauppaliiton_perustamista_koske_1969_524,
  Statutes.vapaakauppaliiton_perustamista_koske_1969_581
]

private def tyoJaElinkeinoministerioRekisteriStatutesPart2 : List StatuteId := [
  Statutes.vapaakauppaliiton_perustamista_koske_1969_905,
  Statutes.tasavallan_unkarin_kansantasavallan,
  Statutes.tasavallan_unkarin_kansantasavallan_1969,
  Statutes.taloudellisen_yhteistyon_kehityksen_1969_90,
  Statutes.vientimaksun_alentamisesta_1968,
  Statutes.vientimaksun_alentamisesta_1968_530,
  Statutes.vientimaksun_alentamisesta_1968_80,
  Statutes.tasavallan_saksan_demokraattisen_1968,
  Statutes.tasavallan_bulgarian_kansantasavalla_1968,
  Statutes.tasavallan_bulgarian_kansantasavalla_1968_255,
  Statutes.vapaakauppaliiton_perustamista_koske_1968,
  Statutes.vapaakauppaliiton_perustamista_koske_1968_256,
  Statutes.jamsan_kauppalan_perustamisesta,
  Statutes.metsa_uittotyontekijain_yhteisasunno,
  Statutes.vientimaksusta,
  Statutes.helsingin_kasityonopettajistosta,
  Statutes.kasityonopettajaosaston_perustamises,
  Statutes.norjan_ruotsin_tanskan_1967,
  Statutes.kiinan_kansantasavallan_valisen,
  Statutes.vapaakauppaliiton_perustamista_koske_1967_429,
  Statutes.vapaakauppaliiton_perustamista_koske_1967_568,
  Statutes.tasavallan_puolan_kansantasavallan,
  Statutes.vapaakauppaliiton_perustamista_koske_1967_43,
  Statutes.vapaakauppaliiton_perustamista_koske_1967_156,
  Statutes.tasavallan_puolan_kansantasavallan_1967,
  Statutes.tasavallan_turkin_tasavallan,
  Statutes.harjavallan_kauppalan_perustamisesta,
  Statutes.outokummun_kauppalan_perustamisesta,
  Statutes.kehitysalueiden_teollisuuden_muiden,
  Statutes.kehitysalueiden_teollisuuden_muiden_1966,
  Statutes.patenttiasioissa_suoritettavista_mak,
  Statutes.vapaakauppaliiton_perustamista_koske_1966_425,
  Statutes.kauppa_teollisuusministerion_siihen,
  Statutes.vapaakauppaliiton_perustamista_koske_1966_56,
  Statutes.tyoriitojen_valtakunnan_sovittelijan,
  Statutes.kankaanpaan_kauppalan_perustamisesta,
  Statutes.haapajarven_kauppalan_perustamisesta,
  Statutes.suonenjoen_kauppalan_perustamisesta,
  Statutes.oulaisten_kauppalan_perustamisesta,
  Statutes.metsa_uittotoissa_suoritettavasta,
  Statutes.kansliapaallikon_viran_perustamisest,
  Statutes.vapaakauppaliiton_perustamista_koske_1965,
  Statutes.tyolaitosrekisterista,
  Statutes.vapaakauppaliiton_perustamista_koske_1965_208,
  Statutes.vapaakauppaliiton_perustamista_koske_1965_570,
  Statutes.vapaakauppaliiton_perustamista_koske_1965_497,
  Statutes.vapaakauppaliiton_perustamista_koske_1965_211,
  Statutes.tasavallan_kuuban_tasavallan,
  Statutes.tunisian_valisen_taloudellista,
  Statutes.perun_valisen_taloudellista,
  Statutes.tasavallan_madagaskarin_tasavallan,
  Statutes.tasavallan_madagaskarin_tasavallan_1965,
  Statutes.tasavallan_kuuban_tasavallan_1965,
  Statutes.albanian_kansantasavallan_valilla,
  Statutes.albanian_kansantasavallan_valilla_1965,
  Statutes.kauppa_teollisuusministerion_virkoje_1965,
  Statutes.tontin_luovuttamisesta_jyvaskylan,
  Statutes.tyoriitojen_valtakunnansovittelijan_1965,
  Statutes.kurikan_kauppalan_perustamisesta,
  Statutes.raision_kauppalan_perustamisesta,
  Statutes.ammatinvalinnanohjauksesta,
  Statutes.kaivosteollisuuden_investointivarauk,
  Statutes.tasavallan_vapaakauppaliiton_jasenva_1964,
  Statutes.vapaakauppaliiton_perustamista_koske_1964,
  Statutes.vapaakauppaliiton_perustamista_koske_1964_204,
  Statutes.vapaakauppaliiton_perustamista_koske_1964_20,
  Statutes.vapaakauppaliiton_perustamista_koske_1964_675,
  Statutes.vapaakauppaliiton_perustamista_koske_1964_525,
  Statutes.vapaakauppaliiton_jasenvaltioiden_va,
  Statutes.valiaikaisista_poikkeuksista_naisten,
  Statutes.ruotsin_valisen_vastavuoroisuudesta,
  Statutes.irakin_kanssa_taloudellisesta,
  Statutes.turkin_kanssa_teknillisesta,
  Statutes.tuontimaksuperuutuksesta_eraassa_tap,
  Statutes.vapaakauppaliiton_oikeudellista_asem,
  Statutes.vuoden_yleisen_liikeyrityslaskennan,
  Statutes.tyoaikaneuvottelukunnasta,
  Statutes.vapaakauppaliiton_perustamista_koske_1963,
  Statutes.tasavallan_vapaakauppaliiton_jasenva_1963,
  Statutes.tasavallan_vapaakauppaliiton_jasenva_1963_654
]

private def tyoJaElinkeinoministerioRekisteriStatutesPart3 : List StatuteId := [
  Statutes.vapaakauppaliiton_perustamista_koske_1963_187,
  Statutes.vapaakauppaliiton_perustamista_koske_1963_652,
  Statutes.vapaakauppaliiton_perustamista_koske_1963_107,
  Statutes.vapaakauppaliiton_perustamista_koske_1963_593,
  Statutes.samanarvoisesta_tyosta_miehille,
  Statutes.pienteollisuuden_keskisuuren_teollis,
  Statutes.ulkomailla_tehtyyn_patenttihakemukse,
  Statutes.ylivieskan_kauppalan_perustamisesta,
  Statutes.lapuan_kauppalan_perustamisesta,
  Statutes.tyttojen_kasityonopettajien_valmistu,
  Statutes.vapaakauppaliiton_perustamista_koske_1962,
  Statutes.tasavallan_vapaakauppaliiton_valilla,
  Statutes.vapaakauppaliiton_perustamista_koske_1962_411,
  Statutes.vapaakauppaliiton_perustamista_koske_1962_565
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (174 statutes). -/
def tyoJaElinkeinoministerioRekisteriStatutes : List StatuteId :=
  tyoJaElinkeinoministerioRekisteriStatutesPart1 ++ tyoJaElinkeinoministerioRekisteriStatutesPart2 ++ tyoJaElinkeinoministerioRekisteriStatutesPart3

/-- Verbatim Finlex entry-into-force dates for flagship TEM instruments:
    - Patent Attorneys Decree (636/1969): consolidated eff. 1.2.1996
    - Occupational Safety Council Decree (692/1972): 1.9.1991
    - Manpower Regional & Local Admin Decree (80/1973): 1.1.1993 -/
inductive TEMRekisteriInstrument where
  | patentAttorneys1969
  | oshCouncil1972
  | manpowerAdmin1973
  deriving DecidableEq, Repr

def temRekisteriStatute : TEMRekisteriInstrument → StatuteId
  | .patentAttorneys1969 => Statutes.patenttiasiamiehista
  | .oshCouncil1972 => Statutes.tyosuojeluneuvottelukunnasta_tyosuoj
  | .manpowerAdmin1973 => Statutes.tyovoima_asiain_piiri_1973

def temRekisteriEntryDate : TEMRekisteriInstrument → Date
  | .patentAttorneys1969 => { year := 1996, month := 2, day := 1 }
  | .oshCouncil1972 => { year := 1991, month := 9, day := 1 }
  | .manpowerAdmin1973 => { year := 1993, month := 1, day := 1 }

def isTEMRekisteriInForceOn (inst : TEMRekisteriInstrument) (d : Date) : Bool :=
  decide (temRekisteriEntryDate inst ≤ d)

theorem tem_rekisteri_rules_and_registry :
    tyoJaElinkeinoministerioRekisteriStatutes.length = 174 ∧
    (temRekisteriStatute .patentAttorneys1969).sdkNumber = "636" ∧
    isTEMRekisteriInForceOn .oshCouncil1972 { year := 1991, month := 9, day := 1 } = true ∧
    isTEMRekisteriInForceOn .manpowerAdmin1973 { year := 1992, month := 12, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [tyoJaElinkeinoministerioRekisteriStatutes, List.length_append]
  rfl

end FinnishLaw.Registry.TyoJaElinkeinoministerioRekisteri
