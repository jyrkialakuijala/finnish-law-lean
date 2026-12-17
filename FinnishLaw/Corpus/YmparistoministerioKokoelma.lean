import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry of the Environment Consolidated Corpus Expansion (34 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 34 live consolidated statutes):
- Tasavallan presidentin asetus Etelämannerta koskevaan sopimukseen liittyvän ympäristönsuojelupöytäkirjan liitteen V alaisten toimenpiteiden voimaansaattamisesta (1121/2011): `/akn/fi/act/statute-consolidated/2011/1121/fin@`
- Laki Etelämannerta koskevaan sopimukseen liittyvän ympäristönsuojelupöytäkirjan liitteen II lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (1018/2010): `/akn/fi/act/statute-consolidated/2010/1018/fin@20120370`
- Tasavallan presidentin asetus Etelämannerta koskevaan sopimukseen liittyvän ympäristönsuojelupöytäkirjan liitteen V alaisten toimenpiteiden voimaansaattamisesta (803/2010): `/akn/fi/act/statute-consolidated/2010/803/fin@`
- Laki Etelämannerta koskevan sopimuksen IX artiklan mukaisen sopimuspuolten konsultatiivikokouksen hyväksymän toimenpiteen 4(2004) lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (1019/2010): `/akn/fi/act/statute-consolidated/2010/1019/fin@20120371`
- Laki Etelämannerta koskevaan sopimukseen liittyvän ympäristönsuojelupöytäkirjan liitteen VI lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (1017/2010): `/akn/fi/act/statute-consolidated/2010/1017/fin@20120369`
- Valtioneuvoston asetus uusien asuntoalueiden kunnallistekniikan rakentamiseen vuosina 2010–2012 myönnettävistä valtionavustuksista (965/2009): `/akn/fi/act/statute-consolidated/2009/965/fin@`
- Tasavallan presidentin asetus Etelämannerta koskevaan sopimukseen liittyvän ympäristönsuojelupöytäkirjan liitteen V alaisten toimenpiteiden voimaansaattamisesta (839/2009): `/akn/fi/act/statute-consolidated/2009/839/fin@`
- Tasavallan presidentin asetus Etelämannerta koskevaan sopimukseen liittyvän ympäristönsuojelupöytäkirjan liitteen V alaisten toimenpiteiden voimaansaattamisesta (779/2008): `/akn/fi/act/statute-consolidated/2008/779/fin@`
-/

namespace FinnishLaw.Corpus.YmparistoministerioKokoelma

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (34 statutes). -/
def ymparistoministerioKokoelmaStatutes : List StatuteId := [
  Statutes.etelamannerta_koskevaan_sopimukseen_2011,
  Statutes.etelamannerta_koskevaan_sopimukseen_2010,
  Statutes.etelamannerta_koskevaan_sopimukseen_2010_803,
  Statutes.etelamannerta_koskevan_sopimuksen_2010,
  Statutes.etelamannerta_koskevaan_sopimukseen_2010_1017,
  Statutes.uusien_asuntoalueiden_kunnallistekni_2009,
  Statutes.etelamannerta_koskevaan_sopimukseen_2009,
  Statutes.etelamannerta_koskevaan_sopimukseen_2008,
  Statutes.bulgarian_valilla_ilmastonmuutosta,
  Statutes.etelamannerta_koskevaan_sopimukseen_2007_849,
  Statutes.asumistuen_maaraytymisperusteista_vu_2006,
  Statutes.etelamannerta_koskevaan_sopimukseen_2006,
  Statutes.asuntojen_korjaus_energia,
  Statutes.asumistuen_maaraytymisperusteista_vu_2005,
  Statutes.strategisesta_ymparistoarvioinnista_2005,
  Statutes.eurooppalaisen_maisemayleissopimukse_2005,
  Statutes.etelamannerta_koskevaan_sopimukseen_2005,
  Statutes.uusien_asuntoalueiden_kunnallistekni_2004,
  Statutes.ymparistokeskuksesta_2004,
  Statutes.asumistuen_maaraytymisperusteista_vu_2004,
  Statutes.biologista_monimuotoisuutta_koskevaa_2004,
  Statutes.asumistuen_maaraytymisperusteista_vu_2003,
  Statutes.viron_valilla_kasvihuonekaasupaastoj_2003,
  Statutes.asumistuen_maaraytymisperusteista_vu_2002,
  Statutes.uusien_asuntoalueiden_kunnallistekni_2002,
  Statutes.yhteison_ymparistomerkkia_maksullisi,
  Statutes.yhteison_ymparistomerkkia_maksullisi_2001,
  Statutes.asumistuen_maaraytymisperusteista_vu_2001,
  Statutes.vuosina_myonnettyjen_omistusaravalai,
  Statutes.aluearkkitehtitoimintaan_myonnettava,
  Statutes.laitteiden_energiatehokkuudesta_anne,
  Statutes.asunto_osakeyhtiotalolainojen_korkot,
  Statutes.viranomaisten_tehtavista_yhteistyost,
  Statutes.porkkalan_saariston_luonnonsuojelual
]

/-- Verbatim Finlex entry-into-force dates for flagship YM Antarctic & housing-infrastructure statutes:
    - Antarctic Environmental Protocol Annex II Act (1018/2010): 5.1.2017
    - Antarctic Environmental Protocol Annex V Decree (1121/2011): 10.11.2011
    - Residential Area Municipal Engineering Grants 2010–2012 (965/2009): 1.1.2010 -/
inductive YMKokoelmaInstrument where
  | antarcticAnnexIIAct2010
  | antarcticAnnexV2011
  | residentialInfraGrants2009
  deriving DecidableEq, Repr

def ymKokoelmaStatute : YMKokoelmaInstrument → StatuteId
  | .antarcticAnnexIIAct2010 => Statutes.etelamannerta_koskevaan_sopimukseen_2010
  | .antarcticAnnexV2011 => Statutes.etelamannerta_koskevaan_sopimukseen_2011
  | .residentialInfraGrants2009 => Statutes.uusien_asuntoalueiden_kunnallistekni_2009

def ymKokoelmaEntryDate : YMKokoelmaInstrument → Date
  | .antarcticAnnexIIAct2010 => { year := 2017, month := 1, day := 5 }
  | .antarcticAnnexV2011 => { year := 2011, month := 11, day := 10 }
  | .residentialInfraGrants2009 => { year := 2010, month := 1, day := 1 }

def isYMKokoelmaInForceOn (inst : YMKokoelmaInstrument) (d : Date) : Bool :=
  decide (ymKokoelmaEntryDate inst ≤ d)

theorem ym_kokoelma_rules_and_registry :
    ymparistoministerioKokoelmaStatutes.length = 34 ∧
    (ymKokoelmaStatute .antarcticAnnexIIAct2010).rank = .actOfParliament ∧
    isYMKokoelmaInForceOn .antarcticAnnexIIAct2010 { year := 2017, month := 1, day := 5 } = true ∧
    isYMKokoelmaInForceOn .antarcticAnnexIIAct2010 { year := 2017, month := 1, day := 4 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Corpus.YmparistoministerioKokoelma
