import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry of Social Affairs & Health Consolidated Corpus Expansion (214 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 214 live consolidated statutes):
- Valtioneuvoston asetus Pohjoisen ulottuvuuden sosiaali- ja terveyskumppanuuden sihteeristön perustamisesta tehdyn sopimuksen voimaansaattamisesta (1055/2012): `/akn/fi/act/statute-consolidated/2012/1055/fin@`
- Laki eräiden kansaneläkeindeksiin sidottujen etuuksien osittain aikaistetusta indeksikorotuksesta vuonna 2013 (709/2012): `/akn/fi/act/statute-consolidated/2012/709/fin@`
- Sosiaali- ja terveysministeriön asetus työntekijän eläkelain mukaisen työnantajakohtaisen vakuutuskannan, vastuun ja vakuutustoiminnan luovuttamisessa siirrettävästä toimintapääomasta (1230/2011): `/akn/fi/act/statute-consolidated/2011/1230/fin@`
- Sosiaali- ja terveysministeriön asetus työntekijän eläkelain mukaisen työnantajakohtaisen vakuutuskannan, vastuun ja vakuutustoiminnan luovuttamisessa siirrettävästä toimintapääomasta (1016/2011): `/akn/fi/act/statute-consolidated/2011/1016/fin@`
- Sosiaali- ja terveysministeriön asetus työntekijän eläkelain mukaisen työnantajakohtaisen vakuutuskannan, vastuun ja vakuutustoiminnan luovuttamisessa siirrettävästä toimintapääomasta (604/2011): `/akn/fi/act/statute-consolidated/2011/604/fin@`
- Sosiaali- ja terveysministeriön asetus yrittäjän eläkelain 114 §:ssä tarkoitettujen työeläkevakuutusmaksuprosenttien ja maatalousyrittäjän eläkelain 22 §:ssä tarkoitettujen työeläkevakuutusmaksun perusprosenttien antamisesta (1134/2011): `/akn/fi/act/statute-consolidated/2011/1134/fin@`
- Valtioneuvoston asetus kemikaalien vähittäismyynnistä (573/2011): `/akn/fi/act/statute-consolidated/2011/573/fin@`
- Valtioneuvoston asetus asumistuen määräytymisperusteista vuodelle 2012 (1166/2011): `/akn/fi/act/statute-consolidated/2011/1166/fin@`
-/

namespace FinnishLaw.Corpus.SosiaaliJaTerveysministerioKokoelma

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioKokoelmaStatutesPart1 : List StatuteId := [
  Statutes.pohjoisen_ulottuvuuden_sosiaali,
  Statutes.kansanelakeindeksiin_sidottujen_etuu,
  Statutes.tyontekijan_elakelain_mukaisen_2011,
  Statutes.tyontekijan_elakelain_mukaisen_2011_1016,
  Statutes.tyontekijan_elakelain_mukaisen_2011_604,
  Statutes.yrittajan_elakelain_ssa_2011,
  Statutes.kemikaalien_vahittaismyynnista_2011,
  Statutes.asumistuen_maaraytymisperusteista_vu_2011,
  Statutes.tyontekijan_elakelain_ssa_2011,
  Statutes.tyontekijan_elakelain_voimaanpanolai_2011,
  Statutes.turkistuottajille_jarjestettavien_lo_2011,
  Statutes.poronhoitajille_jarjestettavan_sijai,
  Statutes.tyontekijan_elakelain_ssa_2011_1091,
  Statutes.tyontekijan_elakelain_ssa_2011_1164,
  Statutes.koulutusrahastosta_annetussa_laissa_2011,
  Statutes.tyontekijan_elakelain_ssa_2011_1090,
  Statutes.laakari_hammaslaakarikoulutuksen_kor_2011,
  Statutes.tyontekijan_elakelain_mukaisen_2010,
  Statutes.tyontekijan_elakelain_mukaisen_2010_475,
  Statutes.yrittajan_elakelain_ssa_2010,
  Statutes.tapaturmavakuutuslain_e_n,
  Statutes.asumistuen_maaraytymisperusteista_vu_2010,
  Statutes.tyontekijan_elakelain_ssa_2010,
  Statutes.turkistuottajille_jarjestettavien_lo_2010,
  Statutes.tyontekijan_elakelain_voimaanpanolai_2010,
  Statutes.poronhoitajille_jarjestettavan_sijai_2010,
  Statutes.tyontekijan_elakelain_ssa_2010_1023,
  Statutes.tyontekijan_elakelain_ssa_2010_900,
  Statutes.tyontekijan_elakelain_ssa_2010_899,
  Statutes.vuonna_kertyvien_tyonantajan,
  Statutes.tyontekijan_elakelain_mukaisen_2009,
  Statutes.tyontekijan_elakelain_mukaisen_2009_338,
  Statutes.yrittajan_elakelain_ssa_2009,
  Statutes.vuoden_liikenneturvallisuusmaksusta,
  Statutes.tyontekijan_elakelain_ssa_2009,
  Statutes.tyontekijan_elakelain_voimaanpanolai_2009,
  Statutes.tyontekijan_elakelain_ssa_2009_817,
  Statutes.tyontekijan_elakelain_ssa_2009_931,
  Statutes.tyontekijan_elakelain_ssa_2009_816,
  Statutes.tyontekijan_elakelain_mukaisen_2008,
  Statutes.tyontekijan_elakelain_mukaisen_2008_329,
  Statutes.yrittajan_elakelain_ssa_2008,
  Statutes.vuoden_liikenneturvallisuusmaksusta_2008,
  Statutes.vuonna_kertyvien_tyonantajan_2008,
  Statutes.tyontekijan_elakelain_ssa_2008,
  Statutes.lasten_nuorten_oikeuspsykiatristen,
  Statutes.tyontekijan_elakelain_voimaanpanolai_2008,
  Statutes.tyontekijan_elakelain_ssa_2008_660,
  Statutes.tyontekijan_elakelain_ssa_2008_713,
  Statutes.tyontekijan_elakelain_ssa_2008_659,
  Statutes.elatusapujen_sitomisesta_elinkustann,
  Statutes.tyoturvallisuuden_terveyden_edistami,
  Statutes.australian_kanssa_tehdyn,
  Statutes.tyontekijan_elakelain_mukaisen_2007,
  Statutes.tyontekijan_elakelain_mukaisen_2007_686,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p_2007,
  Statutes.yrittajan_elakelain_ssa_2007,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p_2007_1349,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p_2007_1351,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p_2007_1350,
  Statutes.vuoden_liikenneturvallisuusmaksusta_2007,
  Statutes.lasten_nuorten_psykiatriseen,
  Statutes.vuonna_kertyvien_tyonantajan_2007,
  Statutes.tyontekijan_elakelain_ssa_2007,
  Statutes.tyontekijan_elakelain_voimaanpanolai_2007,
  Statutes.koulutusrahastosta_annetussa_laissa_2007,
  Statutes.tyontekijan_elakelain_ssa_2007_917,
  Statutes.tyontekijan_elakelain_ssa_2007_916,
  Statutes.chilen_kanssa_sosiaaliturvasta,
  Statutes.chilen_kanssa_sosiaaliturvasta_2007,
  Statutes.sosiaali_terveydenhuollon_vuoden,
  Statutes.tyontekijan_elakelain_mukaisen_2006,
  Statutes.tyontekijain_elakelain_mukaisen_2006,
  Statutes.yrittajan_elakelain_ssa_2006,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p_2006,
  Statutes.elatusapujen_elatustukien_korottamis,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p_2006_1411,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_p_2006_1410,
  Statutes.vuoden_liikenneturvallisuusmaksusta_2006,
  Statutes.lasten_nuorten_psykiatriseen_2006
]

private def sosiaaliJaTerveysministerioKokoelmaStatutesPart2 : List StatuteId := [
  Statutes.vuonna_kertyvien_tyonantajan_2006,
  Statutes.tyontekijan_elakelain_ssa_2006,
  Statutes.tyontekijan_elakelain_voimaanpanolai_2006,
  Statutes.tyontekijan_elakelain_ssa_2006_926,
  Statutes.tyontekijan_elakelain_ssa_2006_925,
  Statutes.elakkeensaajien_asumistuessa_hyvaksy,
  Statutes.tyontekijain_elakelain_mukaisen_2005,
  Statutes.sosiaali_terveydenhuollon_vuoden_2005,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2005_1000,
  Statutes.ita_laaninhallituksen_toimivallasta,
  Statutes.vuoden_liikenneturvallisuusmaksusta_2005,
  Statutes.vuonna_kertyvien_tyonantajan_2005,
  Statutes.lasten_nuorten_psykiatriseen_2005,
  Statutes.tyonantajan_kansanelakemaksun_suuruu,
  Statutes.sairausvakuutuslaissa_tarkoitettujen,
  Statutes.sosiaali_terveydenhuollon_vuoden_2004,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2004_1241,
  Statutes.maatalousyrittajien_elakelain_ssa_2004,
  Statutes.tyontekijain_elakelain_b_2004,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2004_1341,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2004_1340,
  Statutes.vuoden_liikenneturvallisuusmaksusta_2004,
  Statutes.vuonna_kertyvien_tyonantajan_2004,
  Statutes.lasten_nuorten_psykiatriseen_2004,
  Statutes.tyontekijain_elakelain_ssa_2004,
  Statutes.tyontekijain_elakelain_b_2004_922,
  Statutes.elakevakuutusosakeyhtio_kansan_vakuu,
  Statutes.maatalousyrittajien_elakelaitoksen_v_2003,
  Statutes.sosiaali_terveydenhuollon_vuoden_2003,
  Statutes.tyontekijain_elakelain_mukaisen_2003,
  Statutes.maatalousyrittajien_elakelain_ssa_2003,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2003,
  Statutes.tyontekijain_elakelain_n_2003,
  Statutes.tyontekijain_elakelain_b_2003,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2003_1091,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2003_1090,
  Statutes.vuoden_liikenneturvallisuusmaksusta_2003,
  Statutes.vuonna_kertyvien_tyonantajan_2003,
  Statutes.lasten_nuorten_psykiatrian_2003,
  Statutes.tyontekijain_elakelain_ssa_2003,
  Statutes.sosiaali_terveydenhuollon_vuoden_2002,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2002,
  Statutes.tapaturma_asiain_korvauslautakunnast_2002,
  Statutes.maatalousyrittajien_elakelain_ssa_2002,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2002_1043,
  Statutes.tyontekijain_elakelain_b_2002,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2002_1044,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2002_1045,
  Statutes.vuoden_liikenneturvallisuusmaksusta_2002,
  Statutes.vuonna_kertyvien_tyonantajan_2002,
  Statutes.tyontekijain_elakelain_n_2002,
  Statutes.tyontekijain_elakelain_a_2002,
  Statutes.lasten_nuorten_psykiatrian_2002,
  Statutes.tyontekijain_elakelain_ssa_2002,
  Statutes.alkoholijuomien_anniskeluajan_jatkam,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_2002,
  Statutes.sosiaali_terveydenhuollon_vuoden_2001,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2001,
  Statutes.maatalousyrittajien_elakelain_ssa_2001,
  Statutes.apteekkimaksusta_lain_n,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2001_1453,
  Statutes.elatusapujen_elatustukien_korottamis_2001,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2001_1455,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2001_1454,
  Statutes.vuoden_liikenneturvallisuusmaksusta_2001,
  Statutes.vuonna_kertyvien_tyonantajan_2001,
  Statutes.tyontekijain_elakelain_n_2001,
  Statutes.tyontekijain_elakelain_b_2001,
  Statutes.tyontekijain_elakelain_a_2001,
  Statutes.tyontekijain_elakelain_ssa_2001,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_2001,
  Statutes.in_vitro_diagnostiikkaan,
  Statutes.vuonna_kertyvien_tyonantajan_2000,
  Statutes.sosiaali_terveydenhuollon_vuoden_2000,
  Statutes.maatalousyrittajien_elakelain_ssa_2000,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2000,
  Statutes.vuoden_liikenneturvallisuusmaksusta_2000,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2000_1151,
  Statutes.tyontekijain_elakemaksun_palkansaaja_2000_1152,
  Statutes.tyontekijain_elakelain_n_2000
]

private def sosiaaliJaTerveysministerioKokoelmaStatutesPart3 : List StatuteId := [
  Statutes.tyontekijain_elakelain_b_2000,
  Statutes.tyontekijain_elakelain_a_2000,
  Statutes.tyontekijain_elakelain_ssa_2000,
  Statutes.alkoholiyhtion_toiminnasta,
  Statutes.latvian_kanssa_sosiaaliturvasta_2000,
  Statutes.opintotukilain_nojalla_vuodelta,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_2000,
  Statutes.sosiaali_terveysministerion_paatos_2007,
  Statutes.sosiaali_terveysministerion_paatos_2000,
  Statutes.apteekkimaksusta_lain_n_2000,
  Statutes.vakuutusyhtion_vastuuvelan_laskentap,
  Statutes.laaketieteellisesta_tutkimuksesta,
  Statutes.tyontekijain_elakemaksun_palkansaaja_1999,
  Statutes.vuodelta_suoritettavista_sairausvaku,
  Statutes.merimiehen_laakarintarkastuksista_pi,
  Statutes.vuonna_kertyvien_tyonantajan_1999,
  Statutes.israelin_kanssa_sosiaaliturvasta,
  Statutes.israelin_kanssa_sosiaaliturvasta_1999,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_1999,
  Statutes.tyollisyysrahaston_ohjesaannosta,
  Statutes.valtakunnallisesta_terveydenhuollon,
  Statutes.urheilijoiden_elake_tapaturmaturvan,
  Statutes.tyontekijain_elakemaksun_palkansaaja_1998,
  Statutes.tapaturmavakuutuslain_n_momentissa,
  Statutes.tyosuojelun_edistamiseen_kaytettavan_1998,
  Statutes.vuonna_kertyvien_tyonantajan_1998,
  Statutes.naisten_miesten_valisesta_1998,
  Statutes.saksan_liittotasavallan_kanssa,
  Statutes.saksan_liittotasavallan_kanssa_1998,
  Statutes.quebecin_kanssa_tehdyn,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_1998,
  Statutes.sveitsilaisten_vahinkovakuutusyhtioi,
  Statutes.suomalaisten_vahinkovakuutusyhtioide,
  Statutes.mielisairaaloista_1997,
  Statutes.tyontekijain_elakemaksun_palkansaaja_1997,
  Statutes.vuonna_kertyvien_tyonantajan_1997,
  Statutes.tyontekijain_elakelain_a_1997,
  Statutes.viron_kanssa_sosiaaliturvasta,
  Statutes.vuodelta_suoritettavista_sairausvaku_1997,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_1997,
  Statutes.tyottomyysvakuutusmaksusta_vuonna,
  Statutes.tapaturmavakuutuslaitosten_liiton_sa,
  Statutes.yksityisten_sosiaalipalvelujen_valvo_1996,
  Statutes.tapaturmavakuutuslain_ssa_saadetyn_1996,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj,
  Statutes.tyontekijain_elakelain_a_1996,
  Statutes.pohjoismaisen_sosiaalipalvelusopimuk,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_1996,
  Statutes.vuodelta_suoritettavista_sairausvaku_1996,
  Statutes.ensivakuutusliiketta_harjoittavan_va,
  Statutes.ensivakuutusliiketta_harjoittavan_va_1995,
  Statutes.vakuutusyhtion_vakuutusmatemaatikost,
  Statutes.vakuutusyhdistyksen_vastuuvelan_lask,
  Statutes.tyontekijain_elakelain_n_1995
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (214 statutes). -/
def sosiaaliJaTerveysministerioKokoelmaStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioKokoelmaStatutesPart1 ++ sosiaaliJaTerveysministerioKokoelmaStatutesPart2 ++ sosiaaliJaTerveysministerioKokoelmaStatutesPart3

/-- Verbatim Finlex entry-into-force dates for flagship STM health & pension instruments:
    - Northern Dimension Social & Health Partnership Secretariat (1055/2012): 31.12.2012
    - 2013 Early National Pension Indexation Act (709/2012): 1.1.2013
    - 2012 YEL Entrepreneur Pension Rates Decree (1134/2011): 1.1.2012 -/
inductive STMKokoelmaInstrument where
  | northernDimensionHealth2012
  | earlyPensionIndexAct2012
  | yelRates2012Decree
  deriving DecidableEq, Repr

def stmKokoelmaStatute : STMKokoelmaInstrument → StatuteId
  | .northernDimensionHealth2012 => Statutes.pohjoisen_ulottuvuuden_sosiaali
  | .earlyPensionIndexAct2012 => Statutes.kansanelakeindeksiin_sidottujen_etuu
  | .yelRates2012Decree => Statutes.yrittajan_elakelain_ssa_2011

def stmKokoelmaEntryDate : STMKokoelmaInstrument → Date
  | .northernDimensionHealth2012 => { year := 2012, month := 12, day := 31 }
  | .earlyPensionIndexAct2012 => { year := 2013, month := 1, day := 1 }
  | .yelRates2012Decree => { year := 2012, month := 1, day := 1 }

def isSTMKokoelmaInForceOn (inst : STMKokoelmaInstrument) (d : Date) : Bool :=
  decide (stmKokoelmaEntryDate inst ≤ d)

theorem stm_kokoelma_rules_and_registry :
    sosiaaliJaTerveysministerioKokoelmaStatutes.length = 214 ∧
    (stmKokoelmaStatute .earlyPensionIndexAct2012).rank = .actOfParliament ∧
    isSTMKokoelmaInForceOn .earlyPensionIndexAct2012 { year := 2013, month := 1, day := 1 } = true ∧
    isSTMKokoelmaInForceOn .northernDimensionHealth2012 { year := 2012, month := 12, day := 30 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [sosiaaliJaTerveysministerioKokoelmaStatutes, List.length_append]
  rfl

end FinnishLaw.Corpus.SosiaaliJaTerveysministerioKokoelma
