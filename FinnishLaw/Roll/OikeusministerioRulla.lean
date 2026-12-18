import FinnishLaw.Core.ProvenanceExpandedBK
import FinnishLaw.Core.ProvenanceExpandedBL
import FinnishLaw.Core.ProvenanceExpandedBM
import FinnishLaw.Core.ProvenanceExpandedBN
import FinnishLaw.Core.ProvenanceExpandedBO
import FinnishLaw.Core.ProvenanceExpandedBP
import FinnishLaw.Core.ProvenanceExpandedBQ
import FinnishLaw.Core.ProvenanceExpandedBR
import FinnishLaw.Core.Time

/-!
# Ministry of Justice Statutory Roll Catalogue & Repeal Rules (186 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (186 catalogued statutes):
- Laki Puolan Kansantasavallan kanssa oikeussuojasta ja oikeusavusta siviili-, perhe- ja rikosasioissa tehdyn sopimuksen eräiden määräysten hyväksymisestä annetun lain kumoamisesta (736/2021): `/akn/fi/act/statute-consolidated/2021/736/fin@`
- Laki Eduskunnan kirjastosta annetun lain kumoamisesta (1252/2021): `/akn/fi/act/statute-consolidated/2021/1252/fin@`
- Laki erikoiskasvien markkinoimismaksuista annetun lain kumoamisesta (830/2019): `/akn/fi/act/statute-consolidated/2019/830/fin@`
- Laki julkisista kuulutuksista annetun lain kumoamisesta (433/2019): `/akn/fi/act/statute-consolidated/2019/433/fin@`
- Laki rikoslain 48 luvun 1 §:n muuttamisesta (761/2018): `/akn/fi/act/statute-consolidated/2018/761/fin@`
- Laki todistelun turvaamisesta teollis- ja tekijänoikeuksia koskevissa riita-asioissa annetun lain 7 b §:n muuttamisesta annetun lain kumoamisesta (601/2018): `/akn/fi/act/statute-consolidated/2018/601/fin@`
-/

namespace FinnishLaw.Roll.OikeusministerioRulla

open FinnishLaw.Core

private def oikeusministerioRullaStatutesPart1 : List StatuteId := [
  Statutes.tuomioistuinmaksulain_ssa_saadettyje,
  Statutes.saamelaiskarajista_kumoamisesta,
  Statutes.ehdonalaisen_vapauden_valvonnasta,
  Statutes.rikoksen_johdosta_tapahtuvasta_2021,
  Statutes.rikoksen_johdosta_tapahtuvasta_2021_468,
  Statutes.puolan_kansantasavallan_kanssa,
  Statutes.oikeudenkaynnin_julkisuudesta_yleisi,
  Statutes.oikeudenkaynnista_rikosasioissa_lain,
  Statutes.esitutkintalain_luvun_a,
  Statutes.syyttajalaitoksesta_lain_n,
  Statutes.eduskunnan_kirjastosta_lain,
  Statutes.oikeusministerion_paatos_yleisissa,
  Statutes.yksiloiden_suojelusta_henkilotietoje_2020,
  Statutes.helsingin_vaalipiirilautakunnan_kuul_2020,
  Statutes.oikeusgeneettisesta_isyystutkimukses,
  Statutes.erikoiskasvien_markkinoimismaksuista,
  Statutes.julkisista_kuulutuksista_lain_2019,
  Statutes.helsingin_vaalipiirilautakunnan_kuul_2019,
  Statutes.tietojen_antamisesta_viran,
  Statutes.rikoslain_luvun_n_2018,
  Statutes.todistelun_turvaamisesta_teollis_2018,
  Statutes.oikeudenkaymiskaaren_luvun_n,
  Statutes.valtioneuvoston_kuulutus_tasavallan_2018,
  Statutes.edustajien_valitsemisesta_parlamentt,
  Statutes.eurooppalaisesta_todisteiden_luovutt,
  Statutes.vesien_kayttamista_varten,
  Statutes.helsingin_vaalipiirilautakunnan_vaal_2017,
  Statutes.tuomarin_valtuutetun_esteellisyytta,
  Statutes.sotilasoikeudenkayntiasioita_kasitte,
  Statutes.metsanhoitomaksujen_maaraamisesta_ka,
  Statutes.pohjoismaiden_valilla_tehdyn_2015,
  Statutes.sakon_rikesakon_maaraamisesta,
  Statutes.pohjoismaiden_valilla_tehdyn_2015_681,
  Statutes.oikeuspoliittisesta_tutkimuslaitokse_2015,
  Statutes.ulkomailla_elatusapua_koskevan_2014,
  Statutes.keskusviranomaisesta_eraissa_elatusa,
  Statutes.elatusvelvoitteita_koskevan_lain,
  Statutes.helsingin_vaalipiirilautakunnan_kuul_2014,
  Statutes.vapautensa_menettaneen_henkilon_2013,
  Statutes.patentti_rekisterihallituksen_valitu,
  Statutes.patentti_rekisterihallituksen_valitu_2013,
  Statutes.patentti_rekisterihallituksen_valitu_2013_1130,
  Statutes.tuomioistuimen_ilmoituksista_vaestot,
  Statutes.rikosrekisterilain_a_n,
  Statutes.oikeusministerion_kuulutus_tasavalla_2012,
  Statutes.valtioneuvoston_kuulutus_tasavallan_2012,
  Statutes.kansainvalisluontoisista_perheoikeud_2011,
  Statutes.lapsen_huollosta_tapaamisoikeudesta_2011,
  Statutes.edunvalvontavaltuutuksesta_lain_muut,
  Statutes.holhoustoimesta_lain_muuttamisesta,
  Statutes.lastensuojelulain_n_muuttamisesta,
  Statutes.tiedonanto_presidenttiehdokkaista,
  Statutes.kansainvalisluontoisista_perheoikeud_2010,
  Statutes.elakesaatiolain_n_kumoamisesta,
  Statutes.karajaoikeuksien_tuomiopiireista_osa,
  Statutes.suomesta_parlamenttiin_valitun,
  Statutes.vientitavaran_alkuperaa_koskevan,
  Statutes.laillisesta_tuomioistuimesta_oikeude_2009,
  Statutes.helsingin_vaalipiirilautakunnan_kuul_2009,
  Statutes.amerikan_yhdysvaltojen_valilla_2008_45,
  Statutes.amerikan_yhdysvaltojen_valilla_2008_81,
  Statutes.pohjoismaiden_valilla_tehdyn_2008,
  Statutes.amerikan_yhdysvaltojen_valilla_2008_80,
  Statutes.valtiontilintarkastajain_tarkastus_t,
  Statutes.pohjoismaiden_valilla_tehdyn_2007,
  Statutes.valtakunnanoikeudesta_ministerivastu,
  Statutes.eduskunnan_oikeusasiamiehesta_lain_2007,
  Statutes.oikeudenkaynnin_julkisuudesta_lain,
  Statutes.ulosottoasetuksen_kumoamisesta,
  Statutes.perimiskuitista_kumoamisesta,
  Statutes.ulosottolain_luvun_n,
  Statutes.suojaosuudesta_palkan_ulosmittaukses,
  Statutes.oikeusministerion_kuulutus_tasavalla_2006,
  Statutes.valtioneuvoston_kuulutus_tasavallan_2006,
  Statutes.vaarallisten_rikoksenuusijain_erista,
  Statutes.tiedonanto_presidenttiehdokkaista_2005,
  Statutes.paatoksen_ehty_ety,
  Statutes.kansainvalista_ilmakuljetusta_koskev_2004,
  Statutes.ampuma_aselain_n_2004_373,
  Statutes.helsingin_vaalipiirilautakunnan_kuul_2004,
  Statutes.paatoksen_ehty_ety_2003,
  Statutes.vaalilain_muuttamisesta_lain,
  Statutes.rikoslain_muuttamisesta_lain_2003,
  Statutes.oikeudenkaynnista_huoneenvuokra_asio,
  Statutes.asunto_oikeuksien_perustamisesta,
  Statutes.kilpailuneuvostosta_lain_kumoamisest,
  Statutes.ehdollisesta_rangaistuksesta_lain,
  Statutes.menettamisseuraamussaannosten_kumoam,
  Statutes.oikeusministerion_hallinnonalan_virk_2000,
  Statutes.muutoksenhausta_tuomioistuimen_virka,
  Statutes.rangaistuslaitosten_nimien_muuttamis,
  Statutes.oikeuspaikkaa_koskevien_saannosten,
  Statutes.valtioneuvoston_kuulutus_tasavallan_2000,
  Statutes.valtioneuvoston_kuulutus_tasavallan_2000_23,
  Statutes.rikesakosta_tieliikenteessa_lain,
  Statutes.sotilas_siviiliviranomaisten_valisis,
  Statutes.salassapitosaannosten_kumoamisesta,
  Statutes.salassapitosaannosten_kumoamisesta_1999,
  Statutes.tiedonanto_presidenttiehdokkaista_1999,
  Statutes.helsingin_vaalipiirilautakunnan_kuul_1999
]

private def oikeusministerioRullaStatutesPart2 : List StatuteId := [
  Statutes.oikeusministerion_paatos_vankeinhoit,
  Statutes.yleisesta_oikeusaputoiminnasta_ahven_1998,
  Statutes.epasiveellisten_julkaisujen_levittam_1998,
  Statutes.oikeusministerion_ilmoitus_vankeinho,
  Statutes.lapseksiottamisesta_lain_muuttamises,
  Statutes.vankeinhoitolaitoksen_tyotoiminnassa_1996,
  Statutes.laintarkastuskunnasta_lain_kumoamise,
  Statutes.siviili_ilma_aluksen,
  Statutes.ulosottotoimesta_lain_kumoamisesta,
  Statutes.oikeusministerion_kuulutus_suomesta,
  Statutes.alioikeuksien_velvollisuudesta_antaa,
  Statutes.siita_minkalaisia_tietoja,
  Statutes.lausunto_kokoontumis_yhdistymisvapau,
  Statutes.maksuttomasta_oikeudenkaynnista_lain,
  Statutes.kriminaalihuoltotyon_valtionavusta_n,
  Statutes.avioliittolain_n_momentin,
  Statutes.oikeusministerion_paatos_julkisen_1994,
  Statutes.todistelusta_ulkomaan_viranomaisen,
  Statutes.tyooikeuden_alaa_koskevien,
  Statutes.rikosasian_vastaajan_kutsumisesta_1994,
  Statutes.liikevaihtovero_oikeudesta_lain,
  Statutes.tuomioistuinten_oikeushallintovirano_1994,
  Statutes.tietojen_antamisesta_viran_1994,
  Statutes.poliisin_valtakunnallisista_pysyvist,
  Statutes.lapsen_huollosta_tapaamisoikeudesta_1994,
  Statutes.saatiolain_muuttamisesta_lain,
  Statutes.kansanelakeasetuksen_a_n,
  Statutes.perintokaaren_voimaanpanosta_lain,
  Statutes.alusrekisteriasetuksen_n_kumoamisest,
  Statutes.i_ilmoitus_liittymisesta,
  Statutes.tiedonanto_ehdokkaiden_keskinaisesta,
  Statutes.valtioneuvoston_kuulutus_tasavallan_1994,
  Statutes.valtioneuvoston_kuulutus_tasavallan_1994_41,
  Statutes.neuvoa_antavissa_kunnallisissa,
  Statutes.raastuvanoikeutta_maistraattia_koske,
  Statutes.maksamismaarayslain_kumoamisesta,
  Statutes.asiakirjain_lahettamisesta_tuomioist_1993,
  Statutes.maksuttomasta_oikeudenkaynnista_lain_1993,
  Statutes.valtiopaivajarjestyksen_n_momentin,
  Statutes.edustajanpalkkiosta_lain_n,
  Statutes.tiedonanto_presidenttiehdokkaista_1993,
  Statutes.ulkomaalaisen_oikeudesta_omistaa,
  Statutes.yleisista_talletusmakasiineista_joil,
  Statutes.maistraatista_lain_kumoamisesta,
  Statutes.toimimiesten_asettamisesta_virastoih,
  Statutes.taloudellista_toimintaa_harjoittavan,
  Statutes.vankeusrangaistuksen_n_momentin,
  Statutes.asiakirjojen_lahettamisesta_tuomiois,
  Statutes.asiakirjain_lahettamisesta_n,
  Statutes.nuorista_rikoksentekijoista_n,
  Statutes.vesiasetuksen_n_kumoamisesta,
  Statutes.ulosottovirastojen_virkojen_nimien,
  Statutes.oikeudenkaymiskaaren_muuttamisesta,
  Statutes.nuorista_rikoksentekijoista_lain,
  Statutes.yleisesta_oikeusaputoiminnasta_muutt,
  Statutes.avioliittoasetuksen_n_momentin,
  Statutes.verotusasetuksen_n_muuttamisesta,
  Statutes.avioliittoasetuksen_n_kumoamisesta,
  Statutes.terveyden_sairaanhoidon_hallinnosta_1990,
  Statutes.oikeusministerion_hallinnonalan_virk_1990_177,
  Statutes.oikeusministerion_hallinnonalan_virk_1990_929,
  Statutes.valtuuslakeja_vastaan_tehtyjen,
  Statutes.vankeinhoitolaitoksen_virkojen_nimie,
  Statutes.ulosottotoimesta_saannosten_kumoamis,
  Statutes.saatiolain_a_n,
  Statutes.shekkilain_n_momentin,
  Statutes.taloudellista_toimintaa_harjoittavan_1989,
  Statutes.ystavallisissa_suhteissa_olevan,
  Statutes.atomivastuulain_n_muuttamisesta,
  Statutes.oikeusministerion_hallinnonalan_virk_1989_77,
  Statutes.vankeinhoitolaitoksen_virkojen_nimie_1989,
  Statutes.laaninoikeuslain_muuttamisesta,
  Statutes.haapajarven_tuomiokunnan_karajakunta,
  Statutes.oikeusministerion_paatos_ehdonalaise,
  Statutes.oikeuskanslerinviraston_oikeusminist_1988_755,
  Statutes.vankeinhoitolaitoksen_virkojen_nimie_1988,
  Statutes.oikeusministerion_eraan_viran_1988,
  Statutes.oikeudenkaynnista_huoneenvuokra_asio_1988,
  Statutes.sotilasoikeudenkayntiasetuksen_n_kum,
  Statutes.markkinatuomioistuimesta_lain_n,
  Statutes.valtioneuvoston_kuulutus_tasavallan_1988,
  Statutes.konkurssisaannon_valiaikaisesta_muut,
  Statutes.keskinaista_oikeusapua_rikosasioissa_1985,
  Statutes.pohjoismaiden_valisen_konkurssia,
  Statutes.pohjoismaiden_valisen_konkurssia_1983,
  Statutes.yhdistyneiden_kansakuntien_kanssa_1982_582
]

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (186 statutes). -/
def oikeusministerioRullaStatutes : List StatuteId :=
  oikeusministerioRullaStatutesPart1 ++ oikeusministerioRullaStatutesPart2

private theorem oikeusministerioRullaStatutes_length : oikeusministerioRullaStatutes.length = 186 := by
  simp only [oikeusministerioRullaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex lifecycles for flagship Ministry of Justice acts in this roll:
    - Parliamentary Library Repeal Act (1252/2021): issued 22.12.2021, eff. 1.1.2022
    - Poland Legal Assistance Treaty Act (736/2021): issued 15.7.2021, eff. 16.10.2021
    - Public Announcements Repeal Act (433/2019): issued 29.3.2019, eff. 1.1.2020 -/
inductive JusticeRullaInstrument where
  | parliamentaryLibraryRepeal2021
  | polandLegalAssistance2021
  | publicAnnouncementsRepeal2019
  deriving DecidableEq, Repr

def justiceRullaStatute : JusticeRullaInstrument → StatuteId
  | .parliamentaryLibraryRepeal2021 => Statutes.eduskunnan_kirjastosta_lain
  | .polandLegalAssistance2021 => Statutes.puolan_kansantasavallan_kanssa
  | .publicAnnouncementsRepeal2019 => Statutes.julkisista_kuulutuksista_lain_2019

def justiceRullaLifecycle : JusticeRullaInstrument → StatuteLifecycle
  | .parliamentaryLibraryRepeal2021 => {
      enactedOn := { year := 2021, month := 12, day := 22 }
      inForce := { validFrom := { year := 2022, month := 1, day := 1 }, validTo := none }
    }
  | .polandLegalAssistance2021 => {
      enactedOn := { year := 2021, month := 7, day := 15 }
      inForce := { validFrom := { year := 2021, month := 10, day := 16 }, validTo := none }
    }
  | .publicAnnouncementsRepeal2019 => {
      enactedOn := { year := 2019, month := 3, day := 29 }
      inForce := { validFrom := { year := 2020, month := 1, day := 1 }, validTo := none }
    }

def isJusticeRullaInForceOn (inst : JusticeRullaInstrument) (d : Date) : Bool :=
  (justiceRullaLifecycle inst).inForce.contains d

theorem oikeusministerio_rulla_rules_and_registry :
    oikeusministerioRullaStatutes.length = 186 ∧
    (justiceRullaStatute .parliamentaryLibraryRepeal2021).rank = .actOfParliament ∧
    isJusticeRullaInForceOn .parliamentaryLibraryRepeal2021 { year := 2022, month := 1, day := 1 } = true ∧
    isJusticeRullaInForceOn .parliamentaryLibraryRepeal2021 { year := 2021, month := 12, day := 31 } = false := by
  exact ⟨oikeusministerioRullaStatutes_length, rfl, by decide, by decide⟩

end FinnishLaw.Roll.OikeusministerioRulla
