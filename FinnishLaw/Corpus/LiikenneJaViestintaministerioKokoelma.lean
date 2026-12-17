import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry of Transport & Communications Consolidated Corpus Expansion (169 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 169 live consolidated statutes):
- Valtioneuvoston asetus ihmishengen turvallisuudesta merellä vuonna 1974 tehdyn kansainvälisen yleissopimuksen liitteen III lukuun sekä yleissopimukseen liittyvään LSA-säännöstöön tehtyjen muutosten voimaansaattamisesta (731/2012): `/akn/fi/act/statute-consolidated/2012/731/fin@`
- Valtioneuvoston asetus ilmaliikennepalvelun delegoinnista Ruotsin siviili-ilmailuviranomaisen kanssa tehdyn sopimuksen voimaansaattamisesta (587/2012): `/akn/fi/act/statute-consolidated/2012/587/fin@`
- Laki Saimaan kanavan Venäjälle kuuluvan osan ja siihen liittyvän alueen vuokraamisesta Suomen tasavallalle sekä Saimaan kanavan kautta tapahtuvasta alusliikenteestä Venäjän kanssa tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta ja sopimuksen soveltamisesta (104/2011): `/akn/fi/act/statute-consolidated/2011/104/fin@20181000`
- Tasavallan presidentin asetus ihmishengen turvallisuudesta merellä vuonna 1974 tehdyn kansainvälisen yleissopimuksen liitteen VII luvun vaarallisten aineiden kuljetusta kappaletavarana aluksessa koskevan säännöstön (IMDG-säännöstö) muutosten voimaansaattamisesta ja säännöstön 1.3 luvun muutosten lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (1537/2011): `/akn/fi/act/statute-consolidated/2011/1537/fin@`
- Tasavallan presidentin asetus ihmishengen turvallisuudesta merellä vuonna 1974 tehdyn kansainvälisen yleissopimuksen liitteen XI-1 lukuun tehdyn muutoksen voimaansaattamisesta sekä muutoksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (709/2011): `/akn/fi/act/statute-consolidated/2011/709/fin@`
- Tasavallan presidentin asetus valtion rajat ja lentotiedotusalueiden rajat ylittävästä toiminnasta Ruotsin kanssa tehdyn sopimuksen voimaansaattamisesta sekä sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (345/2011): `/akn/fi/act/statute-consolidated/2011/345/fin@`
- Tasavallan presidentin asetus ihmishengen turvallisuudesta merellä vuonna 1974 tehdyn kansainvälisen yleissopimuksen liitteen II-1 ja II-2 lukuun sekä yleissopimukseen liittyvään FSS-säännöstöön tehtyjen muutosten voimaansaattamisesta (1260/2011): `/akn/fi/act/statute-consolidated/2011/1260/fin@`
- Tasavallan presidentin asetus Pohjoisen ulottuvuuden liikenne- ja logistiikkakumppanuuden sihteeristöstä tehdyn sopimuksen voimaansaattamisesta sekä sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (60/2011): `/akn/fi/act/statute-consolidated/2011/60/fin@`
-/

namespace FinnishLaw.Corpus.LiikenneJaViestintaministerioKokoelma

open FinnishLaw.Core

private def liikenneJaViestintaministerioKokoelmaStatutesPart1 : List StatuteId := [
  Statutes.ihmishengen_turvallisuudesta_merella_2012_731,
  Statutes.ilmaliikennepalvelun_delegoinnista_r,
  Statutes.saimaan_kanavan_venajalle_2011,
  Statutes.ihmishengen_turvallisuudesta_merella_2011,
  Statutes.ihmishengen_turvallisuudesta_merella_2011_709,
  Statutes.rajat_lentotiedotusalueiden_rajat,
  Statutes.ihmishengen_turvallisuudesta_merella_2011_1260,
  Statutes.pohjoisen_ulottuvuuden_liikenne,
  Statutes.maailman_postiliiton_yleissopimuksen_2011,
  Statutes.ihmishengen_turvallisuudesta_merella_2011_1261,
  Statutes.ihmishengen_turvallisuudesta_merella_2011_1259,
  Statutes.rajat_lentotiedotusalueiden_rajat_2011,
  Statutes.alusten_aiheuttaman_meren_2011,
  Statutes.maailman_postiliiton_perussopimuksen_2011,
  Statutes.kansainvalisen_televiestintaliiton_p,
  Statutes.maailman_postiliiton_yleissopimuksen_2011_416,
  Statutes.ihmishengen_turvallisuudesta_merella_2011_1401,
  Statutes.liikenneopettajaoppilaiden_opetushar,
  Statutes.alusten_aiheuttaman_meren_2010,
  Statutes.alusten_aiheuttaman_meren_2010_560,
  Statutes.alusten_haitallisten_kiinnittymisene,
  Statutes.ihmishengen_turvallisuudesta_merella_2010,
  Statutes.ihmishengen_turvallisuudesta_merella_2010_1113,
  Statutes.ihmishengen_turvallisuudesta_merella_2010_282,
  Statutes.ihmishengen_turvallisuudesta_merella_2010_283,
  Statutes.ihmishengen_turvallisuudesta_merella_2010_551,
  Statutes.ihmishengen_turvallisuudesta_merella_2010_284,
  Statutes.kansainvalisen_televiestintaliiton_p_2010,
  Statutes.ihmishengen_turvallisuudesta_merella_2010_1114,
  Statutes.pohjoisen_ulottuvuuden_liikenne_2010,
  Statutes.ihmishengen_turvallisuudesta_merella_2009,
  Statutes.kansainvaliseen_merenkulkijoiden_kou_2009,
  Statutes.ihmishengen_turvallisuudesta_merella_2009_1662,
  Statutes.aluksen_polttoaineen_aiheuttamasta,
  Statutes.ihmishengen_turvallisuudesta_merella_2009_438,
  Statutes.ihmishengen_turvallisuudesta_merella_2009_192,
  Statutes.alusten_aiheuttaman_meren_2009,
  Statutes.alusten_aiheuttaman_meren_2009_1669,
  Statutes.ihmishengen_turvallisuudesta_merella_2009_478,
  Statutes.ihmishengen_turvallisuudesta_merella_2009_476,
  Statutes.ihmishengen_turvallisuudesta_merella_2009_477,
  Statutes.alusten_haitallisten_kiinnittymisene_2009,
  Statutes.ihmishengen_turvallisuudesta_merella_2009_994,
  Statutes.alusten_aiheuttaman_meren_2009_1149,
  Statutes.alusten_aiheuttaman_meren_2009_995,
  Statutes.ihmishengen_turvallisuudesta_merella_2009_996,
  Statutes.yhteisen_ilmailualueen_perustamista,
  Statutes.yhteison_sen_jasenvaltioiden_2008,
  Statutes.yhteison_sen_jasenvaltioiden_2008_192,
  Statutes.alusten_aiheuttaman_meren_2008,
  Statutes.yhteison_sen_jasenvaltioiden_2008_122,
  Statutes.alusten_aiheuttaman_meren_2008_73,
  Statutes.ihmishengen_turvallisuudesta_merella_2008,
  Statutes.alusten_aiheuttaman_meren_2008_121,
  Statutes.ihmishengen_turvallisuudesta_merella_2008_934,
  Statutes.ihmishengen_turvallisuudesta_merella_2008_935,
  Statutes.aluksen_polttoaineen_aiheuttamasta_2008,
  Statutes.ihmishengen_turvallisuudesta_merella_2007,
  Statutes.ihmishengen_turvallisuudesta_merella_2007_12,
  Statutes.ihmishengen_turvallisuudesta_merella_2007_1205,
  Statutes.rautatiejarjestelman_turvallisuudest,
  Statutes.rautatieliikenteen_aikataulukaudesta_2006,
  Statutes.ratamaksun_perusmaksusta_2006,
  Statutes.alusten_aiheuttaman_meren_2006,
  Statutes.alusten_aiheuttaman_meren_2006_167,
  Statutes.ihmishengen_turvallisuudesta_merella_2006,
  Statutes.yhteison_sen_jasenvaltioiden_2006,
  Statutes.vuoden_kansainvalisen_meripelastusyl_2006,
  Statutes.ihmishengen_turvallisuudesta_merella_2006_457,
  Statutes.ihmishengen_turvallisuudesta_merella_2006_456,
  Statutes.ihmishengen_turvallisuudesta_merella_2006_374,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2006,
  Statutes.ihmishengen_turvallisuudesta_merella_2006_455,
  Statutes.ihmishengen_turvallisuudesta_merella_2006_451,
  Statutes.ihmishengen_turvallisuudesta_merella_2006_452,
  Statutes.ihmishengen_turvallisuudesta_merella_2006_453,
  Statutes.maailman_postiliiton_yleissopimuksen_2006,
  Statutes.ihmishengen_turvallisuudesta_merella_2006_373,
  Statutes.ihmishengen_turvallisuudesta_merella_2006_371,
  Statutes.merenkulkijoiden_koulutusta_patevyys_2006
]

private def liikenneJaViestintaministerioKokoelmaStatutesPart2 : List StatuteId := [
  Statutes.oljyn_aiheuttamien_pilaantumisvahink,
  Statutes.alusten_aiheuttaman_meren_2005,
  Statutes.alusten_aiheuttaman_meren_2005_236,
  Statutes.ihmishengen_turvallisuudesta_merella_2005,
  Statutes.alusten_aiheuttaman_meren_2005_550,
  Statutes.liikennemerkkeja_opasteita_koskevan_2005,
  Statutes.ihmishengen_turvallisuudesta_merella_2004,
  Statutes.ihmishengen_turvallisuudesta_merella_2004_994,
  Statutes.ihmishengen_turvallisuudesta_merella_2004_484,
  Statutes.uzbekistanin_kanssa_kansainvalisesta_2004,
  Statutes.liettuan_kanssa_kansainvalisesta_2004,
  Statutes.kazakstanin_kanssa_kansainvalisesta_2004,
  Statutes.slovenian_kanssa_kansainvalisesta_2004,
  Statutes.moldovan_kanssa_kansainvalisesta_2004,
  Statutes.ihmishengen_turvallisuudesta_merella_2004_495,
  Statutes.kansainvalisen_televiestintaliiton_p_2004,
  Statutes.vuoden_kansainvaliseen_lastiviivayle_2004,
  Statutes.valko_venajan_kanssa_2004,
  Statutes.ratahallintokeskuksesta_2003,
  Statutes.rautatieliikenteen_aikataulukaudesta_2003,
  Statutes.rautatieliikenteen_harjoittajille_ta_2003,
  Statutes.ratamaksun_perusmaksusta_2003,
  Statutes.ihmishengen_turvallisuudesta_merella_2003_953,
  Statutes.alusten_aiheuttaman_meren_2003,
  Statutes.vuoden_yleissopimukseen_kansainvalis_2003,
  Statutes.ihmishengen_turvallisuudesta_merella_2003_952,
  Statutes.ihmishengen_turvallisuudesta_merella_2003_954,
  Statutes.ihmishengen_turvallisuudesta_merella_2002,
  Statutes.ihmishengen_turvallisuudesta_merella_2002_531,
  Statutes.alusten_aiheuttaman_meren_2002,
  Statutes.alusten_aiheuttaman_meren_2002_533,
  Statutes.alusten_aiheuttaman_meren_2002_120,
  Statutes.ihmishengen_turvallisuudesta_merella_2002_528,
  Statutes.kansainvalista_merenkulkujarjestoa_k_2002,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2002,
  Statutes.ihmishengen_turvallisuudesta_merella_2002_1062,
  Statutes.ihmishengen_turvallisuudesta_merella_2002_530,
  Statutes.ihmishengen_turvallisuudesta_merella_2002_549,
  Statutes.ihmishengen_turvallisuudesta_merella_2002_529,
  Statutes.ihmishengen_turvallisuudesta_merella_2002_527,
  Statutes.alusten_aiheuttaman_meren_2001,
  Statutes.ihmishengen_turvallisuudesta_merella_2001,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2001,
  Statutes.ihmishengen_turvallisuudesta_merella_2001_1552,
  Statutes.tietoliikennesatelliittijarjestoa_eu_2001,
  Statutes.yleisradiotoiminnassa_noudatettavast,
  Statutes.lennonvarmistusalan_yhteistyosta_teh_2000,
  Statutes.alusten_aiheuttaman_meren_2000,
  Statutes.alusten_aiheuttaman_meren_2000_292,
  Statutes.ukrainan_kanssa_kansainvalisesta_2000,
  Statutes.ihmishengen_turvallisuudesta_merella_2000,
  Statutes.ihmishengen_turvallisuudesta_merella_2000_290,
  Statutes.alusten_aiheuttaman_meren_2000_1130,
  Statutes.kiinan_kansantasavallan_hongkongin_2000,
  Statutes.singaporen_kanssa_tehdyn_2000,
  Statutes.ihmishengen_turvallisuudesta_merella_2000_987,
  Statutes.kansainvalisen_meriliikenteen_helpot_2000,
  Statutes.kansainvalisen_televiestintaliiton_p_2000,
  Statutes.aluksen_lastiviivojen_maaraamisesta,
  Statutes.luvanvaraisesta_tavaraliikenteesta_t,
  Statutes.kansainvalisessa_maantieliikenteessa_1999,
  Statutes.kansainvalisessa_maantieliikenteessa_1999_734,
  Statutes.ihmishengen_turvallisuudesta_merella_1999,
  Statutes.turvallisista_konteista_vuonna_1999,
  Statutes.qatarin_kanssa_tehdyn_1999,
  Statutes.ihmishengen_turvallisuudesta_merella_1999_743,
  Statutes.ihmishengen_turvallisuudesta_merella_1999_741,
  Statutes.ihmishengen_turvallisuudesta_merella_1998,
  Statutes.alusten_aiheuttaman_meren_1998,
  Statutes.alusten_aiheuttaman_meren_1998_485,
  Statutes.alusten_aiheuttaman_meren_1998_972,
  Statutes.ihmishengen_turvallisuudesta_merella_1998_458,
  Statutes.ihmishengen_turvallisuudesta_merella_1998_460,
  Statutes.ihmishengen_turvallisuudesta_merella_1998_483,
  Statutes.ihmishengen_turvallisuudesta_merella_1998_484,
  Statutes.ihmishengen_turvallisuudesta_merella_1998_412,
  Statutes.ihmishengen_turvallisuudesta_merella_1998_456,
  Statutes.ihmishengen_turvallisuudesta_merella_1998_413,
  Statutes.ihmishengen_turvallisuudesta_merella_1998_414,
  Statutes.kazakstanin_kanssa_tehdyn_1998_1216
]

private def liikenneJaViestintaministerioKokoelmaStatutesPart3 : List StatuteId := [
  Statutes.israelin_kanssa_tehdyn_1998,
  Statutes.luotsauslain_voimaantulosta,
  Statutes.merenkulkulaitoksesta_1997,
  Statutes.alusten_aiheuttaman_meren_1997,
  Statutes.rautatieyrityksen_toimiluvasta,
  Statutes.venajan_kanssa_venajan_1997,
  Statutes.uzbekistanin_kanssa_tehdyn,
  Statutes.laivanisannan_turvallisuusjohtamisja,
  Statutes.alusturvallisuutta_sen_valvontaa
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (169 statutes). -/
def liikenneJaViestintaministerioKokoelmaStatutes : List StatuteId :=
  liikenneJaViestintaministerioKokoelmaStatutesPart1 ++ liikenneJaViestintaministerioKokoelmaStatutesPart2 ++ liikenneJaViestintaministerioKokoelmaStatutesPart3

/-- Verbatim Finlex entry-into-force dates for flagship LVM canal, maritime & aviation instruments:
    - Saimaa Canal Lease Act (104/2011): 17.2.2012
    - Sweden Air Traffic Service Delegation Decree (587/2012): 4.11.2012
    - SOLAS 1974 Amendments Decree (731/2012): 1.1.2013 -/
inductive LVMKokoelmaInstrument where
  | saimaaCanalLeaseAct2011
  | swedenATSDelegation2012
  | solasAmendments2012
  deriving DecidableEq, Repr

def lvmKokoelmaStatute : LVMKokoelmaInstrument → StatuteId
  | .saimaaCanalLeaseAct2011 => Statutes.saimaan_kanavan_venajalle_2011
  | .swedenATSDelegation2012 => Statutes.ilmaliikennepalvelun_delegoinnista_r
  | .solasAmendments2012 => Statutes.ihmishengen_turvallisuudesta_merella_2012_731

def lvmKokoelmaEntryDate : LVMKokoelmaInstrument → Date
  | .saimaaCanalLeaseAct2011 => { year := 2012, month := 2, day := 17 }
  | .swedenATSDelegation2012 => { year := 2012, month := 11, day := 4 }
  | .solasAmendments2012 => { year := 2013, month := 1, day := 1 }

def isLVMKokoelmaInForceOn (inst : LVMKokoelmaInstrument) (d : Date) : Bool :=
  decide (lvmKokoelmaEntryDate inst ≤ d)

theorem lvm_kokoelma_rules_and_registry :
    liikenneJaViestintaministerioKokoelmaStatutes.length = 169 ∧
    (lvmKokoelmaStatute .saimaaCanalLeaseAct2011).rank = .actOfParliament ∧
    isLVMKokoelmaInForceOn .saimaaCanalLeaseAct2011 { year := 2012, month := 2, day := 17 } = true ∧
    isLVMKokoelmaInForceOn .saimaaCanalLeaseAct2011 { year := 2012, month := 2, day := 16 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [liikenneJaViestintaministerioKokoelmaStatutes, List.length_append]
  rfl

end FinnishLaw.Corpus.LiikenneJaViestintaministerioKokoelma
