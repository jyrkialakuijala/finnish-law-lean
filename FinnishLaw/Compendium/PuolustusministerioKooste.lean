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
# Ministry of Defence Historical Compendium Expansion (194 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 194 live consolidated statutes):
- Asetus uuden väliaikaisen osaston perustamisesta sotaylioikeuteen (1126/1945): `/akn/fi/act/statute-consolidated/1945/1126/fin@19460859`
- Asetus vuonna 1925 syntyneiden asevelvollisten kotiuttamisesta ja vuonna 1926 syntyneiden asevelvollisten vakinaiseen palveluksen kutsumisesta (737/1945): `/akn/fi/act/statute-consolidated/1945/737/fin@19451090`
- Laki eräiden asevelvollisten vakinaiseen palvelukseen kutsumisesta ja siitä vapauttamisesta (685/1945): `/akn/fi/act/statute-consolidated/1945/685/fin@`
- Asetus Sosialististen Neuvostotasavaltain Liiton kanssa sotakorvaustoimituksista toisena toimitusvuonna tehdyn sopimuksen voimaansaattamisesta (927/1945): `/akn/fi/act/statute-consolidated/1945/927/fin@`
- Asetus Sosialististen Neuvostotasavaltain Liiton kanssa sotakorvaustoimituksista tehdyn sopimuksen voimaansaattamisesta (51/1945): `/akn/fi/act/statute-consolidated/1945/51/fin@`
- Asetus eräiden välirauhansopimuksessa tarkoitettuja sotarikoksia käsittävien tekojen syytteeseenpanosta (675/1945): `/akn/fi/act/statute-consolidated/1945/675/fin@`
- Asetus sotaväen rikoslain rauhanaikaisten säännösten soveltamisesta eräissä tapauksissa (607/1945): `/akn/fi/act/statute-consolidated/1945/607/fin@`
- Laki verojen ja sotalainan maksamisessa myönnettävistä huojennuksista eräissä tapauksissa (129/1945): `/akn/fi/act/statute-consolidated/1945/129/fin@19480642`
-/

namespace FinnishLaw.Compendium.PuolustusministerioKooste

open FinnishLaw.Core

private def puolustusministerioKoosteStatutesPart1 : List StatuteId := [
  Statutes.uuden_valiaikaisen_osaston,
  Statutes.vuonna_syntyneiden_asevelvollisten,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1945,
  Statutes.sosialististen_neuvostotasavaltain_l_1945,
  Statutes.sosialististen_neuvostotasavaltain_l_1945_51,
  Statutes.valirauhansopimuksessa_tarkoitettuja,
  Statutes.sotavaen_rikoslain_rauhanaikaisten,
  Statutes.verojen_sotalainan_maksamisessa,
  Statutes.lykkayksen_myontamisesta_eraissa,
  Statutes.sotatilan_aiheuttamista_poikkeussaan_1945,
  Statutes.sotatilan_aiheuttamista_poikkeussaan_1945_221,
  Statutes.puolustusvoimain_paaesikunnan_ulkoma,
  Statutes.puolustusvoimain_viran_toimen,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1945_1090,
  Statutes.sotavahinkolain_toimeenpanosta,
  Statutes.sotaan_syyllisten_rankaisemisesta,
  Statutes.sotakorvausteollisuuden,
  Statutes.asevelvollisille_sotatilanaikaisen_p,
  Statutes.maalaiskansakoulunopettajan_valiaika,
  Statutes.asevelvollisille_sotatilanaikaisen_p_1944,
  Statutes.korvauksen_suorittamisesta_sotapalve,
  Statutes.pitkaaikaisesta_nuhteettomasta_sivii,
  Statutes.sotatuomioistuimissa_rangaistukseen,
  Statutes.hevosten_ajoneuvojen_ottamisesta,
  Statutes.koulutoimen_jarjestelyista_sota,
  Statutes.tullihallinnon_sota_aikana,
  Statutes.sotatapaturmalain_toimeenpanosta,
  Statutes.sotatuomioistuimissa_rangaistukseen_1944,
  Statutes.rikosasiain_kasittelemisesta_rangais,
  Statutes.tulon_omaisuuden_perusteella,
  Statutes.avustuksen_suorittamisesta_sotatoimi,
  Statutes.sotatilalain_n_nojalla,
  Statutes.valiaikaisista_maarayksista_sotatila,
  Statutes.laakintohallituksen_valiaikaisesta_s,
  Statutes.tasavallan_presidentin_oikeuttamises,
  Statutes.oppikoulunopettajiksi_valmistuvien_h,
  Statutes.sodan_aikana_puolustusvoimissa,
  Statutes.sotapalveluksesta_vapautetun_asevelv,
  Statutes.sotatilan_aiheuttamista_poikkeussaan_1944,
  Statutes.puolustusvoimissa_sodanaikaisessa_pa,
  Statutes.sotaorpojen_tyohuollosta,
  Statutes.sotaorpojen_sotaleskien_tyohuollosta,
  Statutes.valiaikaisen_kolmannen_osaston,
  Statutes.kiellosta_seurustella_sotavangin,
  Statutes.sodasta_karsimaan_joutuneitten,
  Statutes.valtakunnan_ulkopuolella_olevalla,
  Statutes.valtakunnan_ulkopuolella_olevalla_1943,
  Statutes.korvauksen_suorittamisesta_puolustus,
  Statutes.yksityiselle_tyonantajalle_luovutett,
  Statutes.tulon_omaisuuden_perusteella_1943,
  Statutes.sodasta_sotapalveluksesta_aiheutuvan,
  Statutes.paivana_joulukuuta_sotavahinkolain,
  Statutes.puolustuslaitokselle_kuuluvan_tavara,
  Statutes.sotatilan_aiheuttamista_poikkeussaan_1943,
  Statutes.sotatilasta_lain_nojalla,
  Statutes.sotainvaliidien_tyohuollosta,
  Statutes.sotapalveluksessa_olevien_naiden,
  Statutes.paivana_maaliskuuta_sotavahinkolain,
  Statutes.sotainvaliidien_tyohuoltovirastosta,
  Statutes.sotainvaliidien_tyohuoltovirastosta_1942,
  Statutes.hallinnon_sota_aikana,
  Statutes.sotavahinkolaki,
  Statutes.sotilashallinnon_jatkamisesta_valtak,
  Statutes.viran_toimen_haltijan_1941,
  Statutes.sotatapaturmalain_soveltamisalan_laa,
  Statutes.tarttuvien_elaintautien_vastustamise,
  Statutes.valiaikaisia_poikkeuksia_sotatuomioi_1941,
  Statutes.valtakunnan_ulkopuolella_olevalla_1941,
  Statutes.sotatilalain_nojalla_puolustuslaitok,
  Statutes.sotatapaturmalain_soveltamisalan_laa_1941,
  Statutes.sotilashallintoalueella_tehtyjen_rik,
  Statutes.lisays_vuoden_tulo_1941,
  Statutes.ulkosalla_liikkumisen_rajoittamisest,
  Statutes.uuden_valiaikaisen_osaston_1940,
  Statutes.sotatilan_aiheuttamia_poikkeussaanno,
  Statutes.virkojen_pysyvaisten_tointen,
  Statutes.irtaimiston_sotavahinkolaki,
  Statutes.sen_maaraajan_pidentamisesta,
  Statutes.puolustusvoimain_ylimman_johdon,
  Statutes.korvauksen_suorittamisesta_sotavoima
]

private def puolustusministerioKoosteStatutesPart2 : List StatuteId := [
  Statutes.korvauksen_suorittamisesta_sotapalve_1940,
  Statutes.korvauksen_suorittamisesta_sotapalve_1940_97,
  Statutes.sotaylioikeuteen_perustetun_uuden,
  Statutes.oikeudenkaynnista_sotatuomioistuimis,
  Statutes.lahto_tulokatselmuksen_pitamisesta,
  Statutes.sotaan_osallistuneen_siina,
  Statutes.sotavahinkolain_irtaimiston_sotavahi,
  Statutes.oikeudenkaynnista_sotatuomioistuimis_1940,
  Statutes.puolustusvalmiuden_tehostamisesta_so,
  Statutes.puolustusvalmiuden_tehostamisesta_so_1939,
  Statutes.toimenpiteista_yleisen_jarjestyksen,
  Statutes.kunnallisten_viranomaisten_avustamis,
  Statutes.espanjan_sisallissotaan_osallistunei,
  Statutes.espanjan_sisallissotaan_osallistunei_1939,
  Statutes.sotavakuutuslain_toimeenpanosta,
  Statutes.sotavakuutuslaki,
  Statutes.sotavahinkolaki_1939,
  Statutes.toimenpiteista_puolustusvalmiuden_ja,
  Statutes.valtuuksien_antamisesta_valtioneuvos_1939,
  Statutes.yhden_sotilasasiamiehen_viran,
  Statutes.varojen_osoittamisesta_puolustuslait,
  Statutes.korvauksen_suorittamisesta_asevelvol,
  Statutes.erilliseen_ilmatorjuntapatteristoon,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1938,
  Statutes.sisaltava_erinaisia_maarayksia,
  Statutes.toimenpiteista_espanjan_sisallissota,
  Statutes.puolustusvoimain_ylimman_johdon_1937,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1937,
  Statutes.yhden_insinoorin_toimen,
  Statutes.erinaisten_virkojen_tointen,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1936,
  Statutes.ennen_asevelvollisuuslain_voimaantul,
  Statutes.asevelvollisille_suoritettavasta_pai,
  Statutes.erinaisten_virkojen_tointen_1935,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1935,
  Statutes.sotatarpeiden_viennin_kieltamisesta,
  Statutes.rajavartiostoon_kuuluvien_henkiloitt,
  Statutes.suojeluskuntajarjeston_sotilasohjaaj,
  Statutes.sotatarpeiden_viennin_kieltamisesta_1934,
  Statutes.sotavaen_jarjestyssaannon_suojelusku,
  Statutes.erinaisten_virkojen_tointen_1934,
  Statutes.puolustuslaitoksen_upseerinvirkain_u,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1934,
  Statutes.puolustuslaitoksen_soittorahastoista,
  Statutes.puolustuslaitoksessa_palvelevien_suo,
  Statutes.korvauksen_suorittamisesta_eraille,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1933,
  Statutes.erinaisten_virkojen_tointen_1933,
  Statutes.elinkeinonharjoittajain_kunnallisten,
  Statutes.asevelvollisuuslain_voimaanpanemises,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1932,
  Statutes.erinaisten_virkain_tointen,
  Statutes.asevelvollisista_joita_omantunnonsyy,
  Statutes.yleisina_saapumispaivina_vuonna,
  Statutes.erinaisten_virkain_tointen_1931,
  Statutes.vuonna_vakinaisessa_sotapalveluksess,
  Statutes.elinkeinonharjoittajain_kunnallisten_1930,
  Statutes.merisotakoulusta,
  Statutes.sotakorkeakoulusta,
  Statutes.yleisina_saapumispaivina_vuonna_1930,
  Statutes.yleisina_saapumispaivina_vuonna_1929,
  Statutes.yleisina_saapumispaivina_vuonna_1929_6,
  Statutes.taloudellisen_puolustusneuvoston_vap,
  Statutes.sotasaaliina_haltuun_joutuneiden,
  Statutes.puolustuslaitoksen_palkkaussaannosta,
  Statutes.yleisina_saapumispaivina_vuonna_1927,
  Statutes.laivaston_perustamisesta_rannikkopuo,
  Statutes.korvauksen_suorittamisesta_asevelvol_1926,
  Statutes.puolustuslaitoksen_palkkaussaannosta_1926,
  Statutes.yleisina_saapumispaivina_vuonna_1926,
  Statutes.puolustuslaitoksen_palkkaussaannosta_1925,
  Statutes.yleisina_saapumispaivina_vuonna_1925,
  Statutes.joka_sisaltaa_tarkempia,
  Statutes.yleisina_saapumispaivina_vuonna_1924,
  Statutes.ikalisan_suorittamisesta_puolustusla,
  Statutes.puolustuslaitoksen_palkkaussaannosta_1924,
  Statutes.yleisina_saapumispaivina_vuonna_1923,
  Statutes.yleisina_saapumispaivina_lokakuussa,
  Statutes.yleisina_saapumispaivina_huhtikuussa,
  Statutes.puolustuslaitoksen_palkkaussaannosta_1923
]

private def puolustusministerioKoosteStatutesPart3 : List StatuteId := [
  Statutes.asevelvollisten_vakinaiseen_palveluk_1923,
  Statutes.yleisina_saapumispaivina_lokakuussa_1922,
  Statutes.yleisina_saapumispaivina_huhtikuussa_1922,
  Statutes.merisotasaalisasioista_paivana_helmi,
  Statutes.asevelvollisten_yleisista_palvelukse,
  Statutes.merisotasaalisasioista,
  Statutes.palkkaussaannon_vahvistamisesta_sota,
  Statutes.joka_sisaltaa_tarkempia_1921,
  Statutes.yleisina_saapumispaivina_lokakuussa_1921,
  Statutes.helmikuussa_toimitettavissa_kutsunno,
  Statutes.ennen_elokuun_paivaa,
  Statutes.yleisina_saapumispaivina_lokakuussa_1921_4,
  Statutes.syytteen_sikseen_jattamisesta_1921,
  Statutes.palkkaussaannon_vahvistamisesta_sota_1921,
  Statutes.joka_sisaltaa_lahempia,
  Statutes.vuosina_syntyneitten_ennen,
  Statutes.vuoden_ikaluokkaan_kuuluvien,
  Statutes.vuosina_syntyneitten_huhtikuussa,
  Statutes.ilmiantajanosuuksista_sotatilaan_jul,
  Statutes.palkkaussaannon_vahvistamisesta_sota_1920,
  Statutes.toimenpiteista_joihin_tuonnin,
  Statutes.joka_sisaltaa_tarkempia_1919,
  Statutes.valiaikaisen_asevelvollisuuslain_sov,
  Statutes.vuoden_ikaluokkaan_kuuluvien_1919,
  Statutes.valtakunnan_valiaikaisen_asevelvolli,
  Statutes.valiaikaisen_asevelvollisuuslain_sov_1919,
  Statutes.sotalaitokselle_myonnettya_oikeutta,
  Statutes.sotilas_suojeluskuntarajavartioston,
  Statutes.joka_sisaltaa_tarkempia_1919_92_070,
  Statutes.viipurin_laanista_valiaikaisesti,
  Statutes.sota_asiaintoimituskunnan_perustamis,
  Statutes.jolla_saadetaan_etta,
  Statutes.alkoholipitoisten_aineiden_kaupan,
  Statutes.jolla_muutamia_paivana
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (194 statutes). -/
def puolustusministerioKoosteStatutes : List StatuteId :=
  puolustusministerioKoosteStatutesPart1 ++ puolustusministerioKoosteStatutesPart2 ++ puolustusministerioKoosteStatutesPart3

private theorem puolustusministerioKoosteStatutes_length : puolustusministerioKoosteStatutes.length = 194 := by
  simp only [puolustusministerioKoosteStatutes, List.length_append]
  rfl

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` statutory anchors for flagship PLM acts:
    - Conscripts Regular Service Call-Up & Exemption Act (685/1945): Finlex anchor 1.1.1945
    - Conscription Deferral Act (230/1945): Finlex anchor 1.1.1945
    - Wartime Conscripts Home-Establishment Loans Act (834/1944): Finlex anchor 1.1.1944 -/
inductive PLMKoosteInstrument where
  | conscriptsCallUp1945
  | conscriptionDeferral1945
  | wartimeConscriptLoans1944
  deriving DecidableEq, Repr

def plmKoosteStatute : PLMKoosteInstrument → StatuteId
  | .conscriptsCallUp1945 => Statutes.asevelvollisten_vakinaiseen_palveluk_1945
  | .conscriptionDeferral1945 => Statutes.lykkayksen_myontamisesta_eraissa
  | .wartimeConscriptLoans1944 => Statutes.asevelvollisille_sotatilanaikaisen_p

def plmKoosteEntryDate : PLMKoosteInstrument → Date
  | .conscriptsCallUp1945 => { year := 1945, month := 1, day := 1 }
  | .conscriptionDeferral1945 => { year := 1945, month := 1, day := 1 }
  | .wartimeConscriptLoans1944 => { year := 1944, month := 1, day := 1 }

def isPLMKoosteInForceOn (inst : PLMKoosteInstrument) (d : Date) : Bool :=
  decide (plmKoosteEntryDate inst ≤ d)

theorem plm_kooste_rules_and_registry :
    puolustusministerioKoosteStatutes.length = 194 ∧
    (plmKoosteStatute .conscriptsCallUp1945).rank = .actOfParliament ∧
    isPLMKoosteInForceOn .wartimeConscriptLoans1944 { year := 1944, month := 1, day := 1 } = true ∧
    isPLMKoosteInForceOn .conscriptsCallUp1945 { year := 1944, month := 12, day := 31 } = false := by
  exact ⟨puolustusministerioKoosteStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.PuolustusministerioKooste
