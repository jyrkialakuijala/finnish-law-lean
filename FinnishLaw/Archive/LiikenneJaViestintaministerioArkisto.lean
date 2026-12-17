import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of Transport & Communications Consolidated Index Expansion (141 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 141 live consolidated statutes):
- Valtioneuvoston asetus ihmishengen turvallisuudesta merellä vuonna 1974 tehdyn kansainvälisen yleissopimuksen liitteeseen ja eräisiin liitteeseen liittyviin säännöstöihin ja yleissopimukseen liittyvään vuoden 1988 lisäpöytäkirjan liitteeseen sekä vuoden 1966 kansainväliseen lastiviivayleissopimukseen liittyvään vuoden 1988 pöytäkirjan liitteeseen tehdyistä muutoksista (1024/2023): `/akn/fi/act/statute-consolidated/2023/1024/fin@`
- Valtioneuvoston asetus alusten aiheuttaman meren pilaantumisen ehkäisemisestä vuonna 1973 tehtyyn kansainväliseen yleissopimukseen liittyvän vuoden 1978 pöytäkirjan II liitteeseen tehtyjen muutosten voimaansaattamisesta (986/2023): `/akn/fi/act/statute-consolidated/2023/986/fin@`
- Valtioneuvoston asetus alusten aiheuttaman meren pilaantumisen ehkäisemisestä vuonna 1973 tehtyyn kansainväliseen yleissopimukseen liittyvän vuoden 1978 pöytäkirjan I liitteeseen tehtyjen muutosten voimaansaattamisesta (987/2023): `/akn/fi/act/statute-consolidated/2023/987/fin@`
- Valtioneuvoston asetus Amerikan yhdysvaltojen sekä Euroopan yhteisön ja sen jäsenvaltioiden välisen lentoliikennesopimuksen muuttamista koskevasta pöytäkirjasta (383/2022): `/akn/fi/act/statute-consolidated/2022/383/fin@`
- Valtioneuvoston asetus pyörillä varustettujen ajoneuvojen määräajoin toistettavien katsastusten yhdenmukaisten ehtojen hyväksymisestä sekä näiden katsastusten vastavuoroisesta tunnustamisesta tehdystä sopimuksesta (10/2022): `/akn/fi/act/statute-consolidated/2022/10/fin@`
- Valtioneuvoston asetus ihmishengen turvallisuudesta merellä vuonna 1974 tehdyn kansainvälisen yleissopimuksen liitteen VII luvun vaarallisten aineiden kuljetusta kappaletavarana aluksessa koskevaan säännöstöön (IMDG-säännöstö) tehdyistä muutoksista (317/2022): `/akn/fi/act/statute-consolidated/2022/317/fin@`
- Valtioneuvoston asetus vaarallisten tavaroiden kansainvälisistä tiekuljetuksista tehdyn sopimuksen (ADR) liitteen A 1.5 luvun 1.5.1 kohdan mukaisesta monenkeskisestä sopimuksesta M347 (873/2022): `/akn/fi/act/statute-consolidated/2022/873/fin@`
- Valtioneuvoston asetus alusten aiheuttaman meren pilaantumisen ehkäisemisestä vuonna 1973 tehtyyn kansainväliseen yleissopimukseen liittyvän vuoden 1978 pöytäkirjan VI liitteeseen tehtyjen muutosten voimaansaattamisesta (196/2022): `/akn/fi/act/statute-consolidated/2022/196/fin@`
-/

namespace FinnishLaw.Archive.LiikenneJaViestintaministerioArkisto

open FinnishLaw.Core

private def liikenneJaViestintaministerioArkistoStatutesPartA : List StatuteId := [
  Statutes.ihmishengen_turvallisuudesta_merella_2023_1024,
  Statutes.alusten_aiheuttaman_meren_2023,
  Statutes.alusten_aiheuttaman_meren_2023_987,
  Statutes.amerikan_yhdysvaltojen_yhteison,
  Statutes.pyorilla_varustettujen_ajoneuvojen_2022,
  Statutes.ihmishengen_turvallisuudesta_merella_2022,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2022,
  Statutes.alusten_aiheuttaman_meren_2022,
  Statutes.painolastivesien_sedimenttien_valvon,
  Statutes.pakattujen_vaarallisten_aineiden_2022,
  Statutes.tieliikennetta_koskevaan_yleissopimu_2022,
  Statutes.lentoliikenteesta_korean_tasavallan,
  Statutes.pyorilla_varustettujen_ajoneuvojen_2021,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2021,
  Statutes.matkalippujen_tarkastajilta_tarkastu,
  Statutes.lentoliikenteesta_korean_tasavallan_2021,
  Statutes.suoraa_kansainvalista_rautatieliiken,
  Statutes.maailman_postiliiton_yleissopimuksen_2021,
  Statutes.sen_jasenvaltioiden_jordanian,
  Statutes.sen_jasenvaltioiden_israelin,
  Statutes.yhteison_sen_jasenvaltioiden_2020,
  Statutes.sen_jasenvaltioiden_moldovan,
  Statutes.sen_jasenvaltioiden_georgian,
  Statutes.amerikan_yhdysvaltojen_sen,
  Statutes.lentoliikenteesta_amerikan_yhdysvalt,
  Statutes.lentoliikenteesta_sri_lankan,
  Statutes.amerikan_yhdysvaltojen_sen_2020,
  Statutes.lentoliikenteesta_bahrainin_kanssa_2020,
  Statutes.ihmishengen_turvallisuudesta_merella_2020,
  Statutes.alusten_aiheuttaman_meren_2020,
  Statutes.kansainvalisia_rautatiekuljetuksia_k_2020,
  Statutes.lentoliikenteesta_amerikan_yhdysvalt_2020,
  Statutes.suoraa_kansainvalista_rautatieliiken_2020,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2020,
  Statutes.lentoliikenteesta_chilen_kanssa_2019,
  Statutes.ihmishengen_turvallisuudesta_merella_2019,
  Statutes.lentoliikenteesta_meksikon_kanssa_2019,
  Statutes.maailman_postiliiton_yleissopimukses_2019,
  Statutes.kanadan_yhteison_sen,
  Statutes.maailman_postiliiton_yleissopimukses_2019_244,
  Statutes.alusten_aiheuttaman_meren_2019,
  Statutes.alusten_painolastivesien_sedimenttie_2019,
  Statutes.alusten_aiheuttaman_meren_2019_485,
  Statutes.maailman_postiliiton_yleissopimuksen_2019,
  Statutes.maailman_postiliiton_yleissopimuksen_2019_895,
  Statutes.meritse_kuljetettavien_vaarallisten,
  Statutes.lentoliikenteesta_kenian_kanssa,
  Statutes.lentoliikenteesta_jamaikan_kanssa,
  Statutes.lentoliikenteesta_bahaman_kanssa,
  Statutes.yhteison_sen_jasenvaltioiden_2018,
  Statutes.yhteisen_ilmailualueen_perustamisest,
  Statutes.alusten_aiheuttaman_meren_2018,
  Statutes.alusten_aiheuttaman_meren_2018_585,
  Statutes.alusten_aiheuttaman_meren_2018_93,
  Statutes.lentoliikenteesta_kuuban_kanssa_2018,
  Statutes.suoraa_kansainvalista_rautatieliiken_2018,
  Statutes.alusten_aiheuttaman_meren_2018_527,
  Statutes.yhteison_sen_jasenvaltioiden_2018_177,
  Statutes.ihmishengen_turvallisuudesta_merella_2018,
  Statutes.lentoliikenteesta_argentiinan_kanssa,
  Statutes.lentoliikenteesta_kazakstanin_kanssa,
  Statutes.lentoliikenteesta_seychellien_tasava,
  Statutes.alusten_aiheuttaman_meren_2017,
  Statutes.alusten_aiheuttaman_meren_2017_271,
  Statutes.alusten_aiheuttaman_meren_2017_273,
  Statutes.alusten_aiheuttaman_meren_2017_270,
  Statutes.kansainvalisen_merenkulkujarjeston_y,
  Statutes.alusten_aiheuttaman_meren_2017_272,
  Statutes.matkustajien_matkatavaroiden_kuljett,
  Statutes.kansainvalisen_merenkulkujarjeston_y_2017
]

private def liikenneJaViestintaministerioArkistoStatutesPartB : List StatuteId := [
  Statutes.lentoliikenteesta_dominikaanisen_tas_2017,
  Statutes.lentoliikenteesta_mauritiuksen_kanss,
  Statutes.lentoliikenteesta_sri_lankan_2017,
  Statutes.ihmishengen_turvallisuudesta_merella_2017,
  Statutes.lentoliikenteesta_mauritiuksen_kanss_2017,
  Statutes.ihmishengen_turvallisuudesta_merella_2017_732,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2017,
  Statutes.pakattujen_vaarallisten_aineiden_2017,
  Statutes.ihmishengen_turvallisuudesta_merella_2017_414,
  Statutes.kansainvalisista_paaliikennevaylista_2017,
  Statutes.suorasta_kansainvalisesta_rautatieli,
  Statutes.sen_jasenvaltioiden_jordanian_2016,
  Statutes.sen_jasenvaltioiden_israelin_2016,
  Statutes.sen_jasenvaltioiden_moldovan_2016,
  Statutes.tasavallan_hallituksen_venajan_2016,
  Statutes.alusten_painolastivesien_sedimenttie_2016,
  Statutes.lentoliikenteesta_uuden_seelannin,
  Statutes.lentoliikenteesta_uuden_seelannin_2016,
  Statutes.hylkyjen_poistamista_koskevan_2016,
  Statutes.tasavallan_hallituksen_venajan_2016_1332,
  Statutes.ihmishengen_turvallisuudesta_merella_2016,
  Statutes.ihmishengen_turvallisuudesta_merella_2016_1010,
  Statutes.maailmanlaajuista_siviilisatelliitti,
  Statutes.sen_jasenvaltioiden_norjan,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2016,
  Statutes.tieliikennetta_koskevan_yleissopimuk_2016,
  Statutes.lentoliikenteesta_gambian_kanssa,
  Statutes.ihmishengen_turvallisuudesta_merella_2015_40,
  Statutes.kanadan_yhteison_sen_2015,
  Statutes.kanadan_yhteison_sen_2015_188,
  Statutes.maailman_postiliiton_yleissopimuksen_2015,
  Statutes.lentoliikenteesta_vietnamin_kanssa_2015,
  Statutes.ihmishengen_turvallisuudesta_merella_2015_114,
  Statutes.ihmishengen_turvallisuudesta_merella_2015_1528,
  Statutes.kansainvalisia_rautatiekuljetuksia_k_2015,
  Statutes.maailmanlaajuista_siviilisatelliitti_2015,
  Statutes.ihmishengen_turvallisuudesta_merella_2015_115,
  Statutes.maailman_postiliiton_yleisohjesaanno_2015,
  Statutes.sen_jasenvaltioiden_georgian_2014,
  Statutes.vaarallisten_aineiden_kuljetuksista,
  Statutes.alusten_aiheuttaman_meren_2014,
  Statutes.vaarallisten_aineiden_kuljetuksista_2014,
  Statutes.ihmishengen_turvallisuudesta_merella_2014,
  Statutes.turvallisista_konteista_vuonna,
  Statutes.lentoliikenteesta_yhdistyneiden_arab_2014,
  Statutes.maailman_postiliiton_yleissopimuksen_2014,
  Statutes.alusten_aiheuttaman_meren_2014_1273,
  Statutes.vaarallisten_aineiden_kuljetuksista_2014_853,
  Statutes.ihmishengen_turvallisuudesta_merella_2014_345,
  Statutes.maailmanlaajuista_siviilisatelliitti_2014,
  Statutes.pyorilla_varustettujen_ajoneuvojen_2014,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2014,
  Statutes.alusten_aiheuttaman_meren_2014_778,
  Statutes.ihmishengen_turvallisuudesta_merella_2014_1450,
  Statutes.amerikan_yhdysvaltojen_yhteison_2013,
  Statutes.ihmishengen_turvallisuudesta_merella_2013,
  Statutes.talvimerenkulun_palvelujen_yhteisest,
  Statutes.ihmishengen_turvallisuudesta_merella_2013_824,
  Statutes.ihmishengen_turvallisuudesta_merella_2013_942,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2013,
  Statutes.alusten_aiheuttaman_meren_2013,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2013_692,
  Statutes.pohjoiseurooppalaisen_toiminnallisen,
  Statutes.lentoliikenteesta_kuwaitin_kanssa,
  Statutes.pohjoiseurooppalaisen_toiminnallisen_2012_597,
  Statutes.talvimerenkulun_palvelujen_yhteisest_2012,
  Statutes.lentoliikenteesta_filippiinien_kanss,
  Statutes.ihmishengen_turvallisuudesta_merella_2012,
  Statutes.lentoliikenteesta_filippiinien_kanss_2012,
  Statutes.saimaan_kanavan_venajalle,
  Statutes.ihmishengen_turvallisuudesta_merella_2012_270
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (141 statutes). -/
def liikenneJaViestintaministerioArkistoStatutes : List StatuteId :=
  liikenneJaViestintaministerioArkistoStatutesPartA ++ liikenneJaViestintaministerioArkistoStatutesPartB

/-- Authoritative Finlex entry-into-force dates for flagship LVM maritime & aviation decrees:
    - SOLAS & Load Lines 1988 Protocol Amendments (1024/2023): 1.12.2023
    - MARPOL Annex II Amendments (986/2023): 1.11.2023
    - MARPOL Annex I Amendments (987/2023): 1.1.2024
    - EU–US Air Transport Protocol (383/2022): 31.5.2022
    - Periodic Technical Inspection Agreement (10/2022): 17.1.2022 -/
inductive LVMArchiveInstrument where
  | solasLoadLines2023
  | marpolAnnexII2023
  | marpolAnnexI2023
  | euUsAirTransport2022
  | periodicVehicleInspection2022
  deriving DecidableEq, Repr

def lvmArchiveStatute : LVMArchiveInstrument → StatuteId
  | .solasLoadLines2023 => Statutes.ihmishengen_turvallisuudesta_merella_2023_1024
  | .marpolAnnexII2023 => Statutes.alusten_aiheuttaman_meren_2023
  | .marpolAnnexI2023 => Statutes.alusten_aiheuttaman_meren_2023_987
  | .euUsAirTransport2022 => Statutes.amerikan_yhdysvaltojen_yhteison
  | .periodicVehicleInspection2022 => Statutes.pyorilla_varustettujen_ajoneuvojen_2022

def lvmArchiveEntryDate : LVMArchiveInstrument → Date
  | .solasLoadLines2023 => { year := 2023, month := 12, day := 1 }
  | .marpolAnnexII2023 => { year := 2023, month := 11, day := 1 }
  | .marpolAnnexI2023 => { year := 2024, month := 1, day := 1 }
  | .euUsAirTransport2022 => { year := 2022, month := 5, day := 31 }
  | .periodicVehicleInspection2022 => { year := 2022, month := 1, day := 17 }

def isLVMArchiveInForceOn (inst : LVMArchiveInstrument) (d : Date) : Bool :=
  decide (lvmArchiveEntryDate inst ≤ d)

theorem lvm_arkisto_rules_and_registry :
    liikenneJaViestintaministerioArkistoStatutes.length = 141 ∧
    (lvmArchiveStatute .solasLoadLines2023).sdkNumber = "1024" ∧
    isLVMArchiveInForceOn .marpolAnnexI2023 { year := 2024, month := 1, day := 1 } = true ∧
    isLVMArchiveInForceOn .marpolAnnexI2023 { year := 2023, month := 12, day := 31 } = false ∧
    isLVMArchiveInForceOn .euUsAirTransport2022 { year := 2022, month := 6, day := 1 } = true := by
  refine ⟨?_, rfl, rfl, rfl, rfl⟩
  simp only [liikenneJaViestintaministerioArkistoStatutes, List.length_append]
  rfl

end FinnishLaw.Archive.LiikenneJaViestintaministerioArkisto
