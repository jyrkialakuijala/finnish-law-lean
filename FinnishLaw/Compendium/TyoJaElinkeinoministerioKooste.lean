import FinnishLaw.Core.ProvenanceExpandedAE
import FinnishLaw.Core.ProvenanceExpandedAF
import FinnishLaw.Core.ProvenanceExpandedAG
import FinnishLaw.Core.ProvenanceExpandedAH
import FinnishLaw.Core.ProvenanceExpandedAI
import FinnishLaw.Core.ProvenanceExpandedAJ
import FinnishLaw.Core.ProvenanceExpandedAK
import FinnishLaw.Core.ProvenanceExpandedAL
import FinnishLaw.Core.Time

/-!
# Ministry of Economic Affairs & Employment Historical Compendium Expansion (132 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 132 live consolidated statutes):
- Laki rahaolojen säännöstelemisestä. (1255/1945): `/akn/fi/act/statute-consolidated/1945/1255/fin@19460569`
- Asetus eräiden omaisuusrikoksista tuomittujen henkilöiden pitämisestä pakkotyössä 18 päivänä lokakuuta 1945 annetun lain soveltamisesta ja toimeenpanosta (1091/1945): `/akn/fi/act/statute-consolidated/1945/1091/fin@`
- Asetus eräiden säännöstelyrikoksista tuomittujen henkilöiden pitämisestä pakkotyössä annetun lain täytäntöönpanosta ja soveltamisesta (1199/1945): `/akn/fi/act/statute-consolidated/1945/1199/fin@`
- Asetus valtionrautateiden konepajojen työnjohtajien ja alityönjohtajien pätevyysvaatimuksista (753/1945): `/akn/fi/act/statute-consolidated/1945/753/fin@19490048`
- Asetus muurahaisten munien viennin säännöstelystä. (1295/1945): `/akn/fi/act/statute-consolidated/1945/1295/fin@`
- Asetus parrujen viennin säännöstelystä. (1296/1945): `/akn/fi/act/statute-consolidated/1945/1296/fin@`
- Asetus jäkälän viennin säännöstelystä (1292/1945): `/akn/fi/act/statute-consolidated/1945/1292/fin@`
- Asetus katukivien viennin säännöstelystä (1293/1945): `/akn/fi/act/statute-consolidated/1945/1293/fin@`
-/

namespace FinnishLaw.Compendium.TyoJaElinkeinoministerioKooste

open FinnishLaw.Core

private def tyoJaElinkeinoministerioKoosteStatutesPart1 : List StatuteId := [
  Statutes.rahaolojen_saannostelemisesta,
  Statutes.omaisuusrikoksista_tuomittujen_henki,
  Statutes.saannostelyrikoksista_tuomittujen_he_1945,
  Statutes.valtionrautateiden_konepajojen_tyonj,
  Statutes.muurahaisten_munien_viennin,
  Statutes.parrujen_viennin_saannostelysta,
  Statutes.jakalan_viennin_saannostelysta,
  Statutes.katukivien_viennin_saannostelysta,
  Statutes.graniitin_viennin_saannostelysta,
  Statutes.ammuslataamon_sahkopajan_peruspalkka,
  Statutes.tyontekijain_vuosilomaetujen_sailytt,
  Statutes.kaivostyon_valvonnasta_erinaisilla,
  Statutes.tyonvalitysasioiden_valiaikaisesta_a,
  Statutes.erikoistyoleireista_lain_soveltamise,
  Statutes.kaivoslain,
  Statutes.tyovelvollisuuslain,
  Statutes.kotimaisten_moottoripolttoaineiden_v,
  Statutes.ulkomailla_tehtyyn_patenttihakemukse_1943,
  Statutes.tyonvalitysasioiden_valiaikaisesta_a_1943,
  Statutes.tyonvalitysasioiden_valiaikaisesta_a_1943_23,
  Statutes.patenttilain_saannosten_voimaantulos,
  Statutes.erikoistyoleireista_lain,
  Statutes.kaivoslain_ennestaan_voimassaoleviin,
  Statutes.viennin_saannostelysta_eraissa,
  Statutes.omaisuusrikoksista_tuomittujen_henki_1942,
  Statutes.yleisesta_tyovelvollisuudesta_sodan,
  Statutes.varustusteollisuutta_harjoittavista,
  Statutes.muurahaistenmunien_viennin_saannoste,
  Statutes.jakalan_viennin_saannostelysta_1942,
  Statutes.parrujen_viennin_saannostelysta_1942,
  Statutes.tyovelvollisuuden_voimaansaattamises,
  Statutes.tyonvalitysasioiden_valiaikaisesta_a_1942,
  Statutes.kauppa_teollisuusministeriosta,
  Statutes.katukivien_viennin_saannostelysta_1942,
  Statutes.graniitin_viennin_saannostelysta_1942,
  Statutes.kaytettyjen_tavaroiden_romujen,
  Statutes.valaistuksen_saannostelya_koskevien,
  Statutes.sodanaikaisessa_palveluksessa_kuolle,
  Statutes.tyonvalitysasioiden_valiaikaisesta_a_1941,
  Statutes.patentti_rekisterihallituksesta_1941,
  Statutes.tyovelvollisten_maaraamisesta_erityi,
  Statutes.tyontekijain_vuosilomaetujen_sailytt_1941,
  Statutes.patenttihakemuksia_myonnettyja_paten,
  Statutes.hallituksen_oikeuttamisesta_antamaan,
  Statutes.viennin_saannostelysta_eraissa_1939,
  Statutes.italian_kanssa_kauppavaihdon,
  Statutes.yleisen_tyovelvollisuuden_voimaansaa,
  Statutes.muurahaisten_munien_viennin_1939,
  Statutes.katukivien_viennin_saannostelysta_1939,
  Statutes.jakalan_viennin_saannostelysta_1939,
  Statutes.graniitin_viennin_saannostelysta_1939,
  Statutes.parrujen_viennin_saannostelysta_1939,
  Statutes.yleisesta_tyovelvollisuudesta_sodan_1939,
  Statutes.vientiluotosta,
  Statutes.tasavallan_unkarin_kuningaskunnan,
  Statutes.tasavallan_viron_tasavallan,
  Statutes.hallituksen_oikeuttamisesta_antamaan_1937,
  Statutes.italian_kanssa_kauppavaihdon_1937,
  Statutes.n_s_oslo_1937,
  Statutes.erinaisten_virkojen_toimien_1937,
  Statutes.ilmajoen_tyolaitoksen_perustamisesta,
  Statutes.viennin_saannostelysta_eraissa_1936,
  Statutes.italian_kanssa_kauppavaihdon_1936,
  Statutes.muurahaistenmunien_viennin_saannoste_1936,
  Statutes.katukivien_viennin_saannostelysta_1936,
  Statutes.jakalan_viennin_saannostelysta_1936,
  Statutes.graniitin_viennin_saannostelysta_1936,
  Statutes.parrujen_viennin_saannostelysta_1936,
  Statutes.parrujen_viennin_saannostelysta_1936_156,
  Statutes.hallituksen_oikeuttamisesta_antamaan_1935,
  Statutes.voin_juuston_vienti,
  Statutes.graniitin_viennin_saannostelysta_1935,
  Statutes.viennin_saannostelysta_eraissa_1934,
  Statutes.hallituksen_oikeuttamisesta_antamaan_1934,
  Statutes.muista_maista_kuin,
  Statutes.vakijuomalakeja_vastaan_tehdyista,
  Statutes.hallituksen_valtuuttamisesta_kivihii,
  Statutes.vakijuomalakeja_vastaan_tehdyista_1934,
  Statutes.muista_maista_kuin_1934,
  Statutes.muurahaisten_munien_viennin_1934
]

private def tyoJaElinkeinoministerioKoosteStatutesPart2 : List StatuteId := [
  Statutes.katukivien_viennin_saannostelysta_1934,
  Statutes.jakalan_viennin_saannostelysta_1934,
  Statutes.hallituksen_oikeuttamisesta_antamaan_1933,
  Statutes.viron_kesken_naiden,
  Statutes.viron_kesken_naiden_1933,
  Statutes.hallituksen_oikeuttamisesta_antamaan_1933_5,
  Statutes.tanskan_islannin_norjan_1931,
  Statutes.muutos_eraan_vuoden,
  Statutes.turkin_liittymisen_johdosta,
  Statutes.unkarin_liittymisen_johdosta,
  Statutes.kananmunain_sianlihan_vientitodistuk,
  Statutes.maan_lunastamisesta_eraissa,
  Statutes.espanjan_liittymisen_johdosta,
  Statutes.kauppa_teollisuusministerion_yhden,
  Statutes.kahden_uuden_tutkijainsinooriviran,
  Statutes.maan_lunastamisesta_eraissa_1928,
  Statutes.nuoremman_hallitussihteerinviran_per,
  Statutes.tasavallan_viron_tasavallan_1926,
  Statutes.irlannin_papuan_uuden,
  Statutes.kauppa_teollisuusministerion_yhden_1926,
  Statutes.merimiehen_tyoajasta_lain,
  Statutes.kauppa_teollisuushallituksen_lakkaut,
  Statutes.islannin_valisen_tehtaan,
  Statutes.kauppa_teollisuushallituksen_kotiteo,
  Statutes.turkin_australian_liittymisen,
  Statutes.kauppa_teollisuusministerion_viroist,
  Statutes.sahkotekniikan_lehtorinviran_perusta,
  Statutes.kreikan_syyrian_libanonin,
  Statutes.viron_tasavallan_liittymisen,
  Statutes.maakauppamaksun_lakkauttamisesta,
  Statutes.tyossa_sattuvien_tapaturmien,
  Statutes.tyossa_sattuvien_tapaturmien_1923,
  Statutes.sen_johdosta_etta_1923,
  Statutes.week_end_nimisten,
  Statutes.vientimaksun_kantamisesta_vuonna,
  Statutes.kuban_tasavallan_luxemburgin,
  Statutes.vientimaksun_kantamisesta_vuonna_1921,
  Statutes.vientimaksun_kantamisesta_v,
  Statutes.huoneenvuokrasaannostelysta,
  Statutes.teollisuusomistusoikeuden_suojelemis,
  Statutes.jolla_kielletaan_valkeaa,
  Statutes.lisenssi_vientimaksujen_kantamisesta,
  Statutes.siita_taksasta_jonka_1920_289,
  Statutes.l_c_langage,
  Statutes.velanannossa_maksettavan_koron,
  Statutes.lisenssi_vientimaksuista_vuodeksi,
  Statutes.niiden_avoimien_kirjeiden,
  Statutes.kahdeksan_tunnin_tyoajasta,
  Statutes.kauppa_teollisuushallituksesta,
  Statutes.poikkeuksellisten_olojen_vaatimasta,
  Statutes.vientivoin_tarkastuksesta_leimaamise,
  Statutes.jolla_hevosten_vienti
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (132 statutes). -/
def tyoJaElinkeinoministerioKoosteStatutes : List StatuteId :=
  tyoJaElinkeinoministerioKoosteStatutesPart1 ++ tyoJaElinkeinoministerioKoosteStatutesPart2

private theorem tyoJaElinkeinoministerioKoosteStatutes_length : tyoJaElinkeinoministerioKoosteStatutes.length = 132 := by
  simp only [tyoJaElinkeinoministerioKoosteStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship TEM instruments:
    - Second-Hand Goods & Scrap Dealers Decree (218/1941): consolidated eff. 1.1.1994
    - Preservation of Workers' Annual Leave Rights Act (349/1945): Finlex anchor 1.1.1945
    - Mining Act Application to Prior Claims Act (274/1943): Finlex anchor 1.1.1943 -/
inductive TEMKoosteInstrument where
  | secondHandGoods1941
  | annualLeavePreservation1945
  | miningActPriorClaims1943
  deriving DecidableEq, Repr

def temKoosteStatute : TEMKoosteInstrument → StatuteId
  | .secondHandGoods1941 => Statutes.kaytettyjen_tavaroiden_romujen
  | .annualLeavePreservation1945 => Statutes.tyontekijain_vuosilomaetujen_sailytt
  | .miningActPriorClaims1943 => Statutes.kaivoslain_ennestaan_voimassaoleviin

def temKoosteEntryDate : TEMKoosteInstrument → Date
  | .secondHandGoods1941 => { year := 1994, month := 1, day := 1 }
  | .annualLeavePreservation1945 => { year := 1945, month := 1, day := 1 }
  | .miningActPriorClaims1943 => { year := 1943, month := 1, day := 1 }

def isTEMKoosteInForceOn (inst : TEMKoosteInstrument) (d : Date) : Bool :=
  decide (temKoosteEntryDate inst ≤ d)

theorem tem_kooste_rules_and_registry :
    tyoJaElinkeinoministerioKoosteStatutes.length = 132 ∧
    (temKoosteStatute .annualLeavePreservation1945).rank = .actOfParliament ∧
    isTEMKoosteInForceOn .secondHandGoods1941 { year := 1994, month := 1, day := 1 } = true ∧
    isTEMKoosteInForceOn .secondHandGoods1941 { year := 1993, month := 12, day := 31 } = false := by
  exact ⟨tyoJaElinkeinoministerioKoosteStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.TyoJaElinkeinoministerioKooste
