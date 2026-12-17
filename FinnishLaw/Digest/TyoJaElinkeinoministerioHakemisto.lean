import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of Economic Affairs & Employment Historical Digest Expansion (91 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 91 live consolidated statutes):
- Asetus matkailumainosasiakirjojen ja -aineiston maahantuontia koskevan lisäpöytäkirjan voimaansaattamisesta (470/1962): `/akn/fi/act/statute-consolidated/1962/470/fin@`
- Asetus pohjoismaiden yhteistyösopimuksen voimaansaattamisesta (451/1962): `/akn/fi/act/statute-consolidated/1962/451/fin@`
- Laki Suomen tasavallan ja Euroopan vapaakauppaliiton jäsenvaltioiden välisen sopimussuhteen luomista koskevien sopimusten eräiden säännösten hyväksymisestä (336/1961): `/akn/fi/act/statute-consolidated/1961/336/fin@`
- Asetus Euroopan vapaakauppaliiton perustamista koskevan konvention B liitteen I, II ja III luettelossa mainittujen, eräitä valmistusmenetelmiä koskevien aikamäärien pidentämisestä tehdyn yhteisneuvoston päätöksen voimaansaattamisesta (426/1961): `/akn/fi/act/statute-consolidated/1961/426/fin@`
- Asetus Euroopan vapaakauppaliiton perustamista koskevan konvention B liitteen IV luettelon muutosten voimaansaattamisesta (572/1961): `/akn/fi/act/statute-consolidated/1961/572/fin@`
- Asetus Euroopan vapaakauppaliiton perustamista koskevan konvention B liitteen I luettelon muutosten voimaansaattamisesta (483/1961): `/akn/fi/act/statute-consolidated/1961/483/fin@`
- Asetus Espoon kauppalan perustamisesta (479/1961): `/akn/fi/act/statute-consolidated/1961/479/fin@`
- Asetus puolustustaloudellisesta suunnittelukunnasta (239/1960): `/akn/fi/act/statute-consolidated/1960/239/fin@19970444`
-/

namespace FinnishLaw.Digest.TyoJaElinkeinoministerioHakemisto

open FinnishLaw.Core

private def tyoJaElinkeinoministerioHakemistoStatutesPart1 : List StatuteId := [
  Statutes.matkailumainosasiakirjojen_aineiston,
  Statutes.pohjoismaiden_yhteistyosopimuksen_vo,
  Statutes.tasavallan_vapaakauppaliiton_jasenva_1961,
  Statutes.vapaakauppaliiton_perustamista_koske_1961,
  Statutes.vapaakauppaliiton_perustamista_koske_1961_572,
  Statutes.vapaakauppaliiton_perustamista_koske_1961_483,
  Statutes.espoon_kauppalan_perustamisesta,
  Statutes.puolustustaloudellisesta_suunnittelu,
  Statutes.tyontekijain_elakkeista,
  Statutes.tyovoima_asiain_hallinnon,
  Statutes.tyollisyysasetus,
  Statutes.talonmiehen_tyota_tekevan,
  Statutes.ammatinvalinnanohjauksesta_lain_voim,
  Statutes.tyonvalityslain,
  Statutes.valuuttakauppa,
  Statutes.aluevaihdosta_riihimaen_kauppalan,
  Statutes.lainojen_myontamisesta_vientimaksuna,
  Statutes.tuontitavaroiden_pakollisesta_alkupe,
  Statutes.atomienergia,
  Statutes.vientimaksun_suorittamisesta_eraissa,
  Statutes.atomienergianeuvottelukunnasta,
  Statutes.asumiserolisan_maksamisesta_siirtoty,
  Statutes.kahden_rovaniemen_kauppalassa,
  Statutes.aluevaihdosta_rovaniemen_kauppalan,
  Statutes.vientimaksusta_1957,
  Statutes.vientimaksusta_1957_311,
  Statutes.tyollisyysasetus_1957,
  Statutes.tyovaensuojelua_koskevien_maaraysten,
  Statutes.aluevaihdon_toimittamisesta_rovaniem,
  Statutes.kaupan_yhteistyojarjestoa_koskevan,
  Statutes.tyollisyyslaki,
  Statutes.menettelysta_eraissa_hintojen,
  Statutes.ulkomailla_tehtyyn_patenttihakemukse_1956,
  Statutes.tyovaensuojelua_koskevien_maaraysten_1956,
  Statutes.lisaavustuksen_suorittamisesta_vanhu,
  Statutes.tyollisyyden_turvaamista_tarkoittavi,
  Statutes.kemijarven_kauppalan_perustamisesta,
  Statutes.kayttopuun_mittaustoimesta_vientikau,
  Statutes.valiaikaisista_poikkeuksista_naisten_1955,
  Statutes.kayttopuun_mittaustoimesta_vientikau_1955,
  Statutes.ilmajoen_tyolaitoksesta,
  Statutes.tyokyvyttomyysavustuslain,
  Statutes.kotimaisen_kasvioljyn_hintatakuusta,
  Statutes.tyovaensuojelua_koskevien_maaraysten_1955,
  Statutes.argentiinan_valilla_tehdyn,
  Statutes.kuusankosken_kauppalan_perustamisest,
  Statutes.yksityisluontoisten_kotiteollisuusop,
  Statutes.islannin_norjan_ruotsin_1954,
  Statutes.tanskan_norjan_ruotsin_1954_329,
  Statutes.yleisen_liikeyrityslaskennan_toimitt,
  Statutes.yleisen_liikeyrityslaskennan_toimitt_1953,
  Statutes.puutavaroiden_vientimaksuista,
  Statutes.tyovoima_asiain_ylitarkastajan,
  Statutes.kayttopuun_mittaustoimesta_vientikau_1952,
  Statutes.olympiakisojen_aiheuttamista_poikkeu_1952,
  Statutes.kayttopuun_mittaustoimesta_vientikau_1952_474,
  Statutes.puutavaroiden_vientimaksusta,
  Statutes.argentiinan_tasavaltojen_valilla,
  Statutes.valitusoikeuden_kieltamisesta_valtio,
  Statutes.argentiinan_tasavaltojen_valilla_1951,
  Statutes.kauppa_teollisuusministerion_yleisen_1951,
  Statutes.sahkolaitosten_tarkastuksesta_suorit,
  Statutes.sahkolaitosten_sahkolla_toimivien,
  Statutes.jarvenpaan_kauppalan_perustamisesta,
  Statutes.amerikan_yhdysvaltain_kanssa_1950,
  Statutes.ranskan_kauppasopimukseen_tehdyn,
  Statutes.ranskan_kauppasopimukseen_tehdyn_1950,
  Statutes.karhulan_kauppalan_perustamisesta,
  Statutes.tyomaahuollon_ylitarkastajan_viran,
  Statutes.kayttopuun_mittaustoimesta_vientikau_1949,
  Statutes.kayttopuun_mittaustoimesta_vientikau_1949_782,
  Statutes.espanjan_valisen_kauppasopimuksen,
  Statutes.grankullan_kauppalan_suomenkielisest,
  Statutes.saksan_kansalaisille_saksalaisille,
  Statutes.saksan_kansalaisille_saksalaisille_1948,
  Statutes.kiinteistoluovutuksiin_sisaltyneiden,
  Statutes.patenttioikeudellisten_poikkeusmaara,
  Statutes.kiinteistoluovutuksiin_sisaltyneiden_1948,
  Statutes.sahkolaitoskiinteistoista_lain,
  Statutes.valkeakosken_kauppalan_vaakunasta
]

private def tyoJaElinkeinoministerioHakemistoStatutesPart2 : List StatuteId := [
  Statutes.paraisten_kauppalan_perustamisesta,
  Statutes.mantan_kauppalan_perustamisesta,
  Statutes.imatran_kauppalan_perustamisesta,
  Statutes.riihimaen_kauppalan_vaakunasta,
  Statutes.forssan_kauppalan_vaakunasta,
  Statutes.tyotuomioistuimesta,
  Statutes.tyota_vieroksuvien_henkiloiden,
  Statutes.sahkolaitosten_sahkolla_toimivien_1946,
  Statutes.kauppa_teollisuusministerioon_kohdis,
  Statutes.sotakorvausteollisuuden_voimalaitost,
  Statutes.kauppa_teollisuusministerion_tilapai
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (91 statutes). -/
def tyoJaElinkeinoministerioHakemistoStatutes : List StatuteId :=
  tyoJaElinkeinoministerioHakemistoStatutesPart1 ++ tyoJaElinkeinoministerioHakemistoStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship TEM instruments:
    - Economic Defence Planning Board Decree (239/1960): consolidated eff. 26.5.1997
    - Employment Exchange Act Enforcement Decree (247/1959): consolidated eff. 10.6.1991 -/
inductive TEMHakemistoInstrument where
  | economicDefenceBoard1960
  | employmentExchange1959
  deriving DecidableEq, Repr

def temHakemistoStatute : TEMHakemistoInstrument → StatuteId
  | .economicDefenceBoard1960 => Statutes.puolustustaloudellisesta_suunnittelu
  | .employmentExchange1959 => Statutes.tyonvalityslain

def temHakemistoEntryDate : TEMHakemistoInstrument → Date
  | .economicDefenceBoard1960 => { year := 1997, month := 5, day := 26 }
  | .employmentExchange1959 => { year := 1991, month := 6, day := 10 }

def isTEMHakemistoInForceOn (inst : TEMHakemistoInstrument) (d : Date) : Bool :=
  decide (temHakemistoEntryDate inst ≤ d)

theorem tem_hakemisto_rules_and_registry :
    tyoJaElinkeinoministerioHakemistoStatutes.length = 91 ∧
    (temHakemistoStatute .economicDefenceBoard1960).sdkNumber = "239" ∧
    isTEMHakemistoInForceOn .economicDefenceBoard1960 { year := 1997, month := 5, day := 26 } = true ∧
    isTEMHakemistoInForceOn .employmentExchange1959 { year := 1991, month := 6, day := 9 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [tyoJaElinkeinoministerioHakemistoStatutes, List.length_append]
  rfl

end FinnishLaw.Digest.TyoJaElinkeinoministerioHakemisto
