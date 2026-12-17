import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry of Justice Consolidated Corpus Expansion (67 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 67 live consolidated statutes):
- Valtioneuvoston asetus kansainvälisten tuomioistuinten ja Euroopan unionin tuomioistuimen tuomari- ja jäsenehdokkaiden nimeämistä valmistelevasta neuvottelukunnasta (247/2011): `/akn/fi/act/statute-consolidated/2011/247/fin@`
- Tasavallan presidentin asetus Euroopan neuvoston tietoverkkorikollisuutta koskevan yleissopimuksen lisäpöytäkirjan, joka koskee tietojärjestelmien välityksellä tehtyjen luonteeltaan rasististen ja muukalaisvihamielisten tekojen kriminalisointia, voimaansaattamisesta ja lisäpöytäkirjan lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (983/2011): `/akn/fi/act/statute-consolidated/2011/983/fin@`
- Tasavallan presidentin asetus toimivallasta, sovellettavasta laista, toimenpiteiden tunnustamisesta ja täytäntöönpanosta sekä yhteistyöstä vanhempainvastuuseen ja lasten suojeluun liittyvissä asioissa tehdyn yleissopimuksen voimaansaattamisesta ja yleissopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta ja sopimuksen soveltamisesta annetun lain voimaantulosta (61/2011): `/akn/fi/act/statute-consolidated/2011/61/fin@`
- Laki Euroopan neuvoston tietoverkkorikollisuutta koskevan yleissopimuksen lisäpöytäkirjan, joka koskee tietojärjestelmien välityksellä tehtyjen luonteeltaan rasististen ja muukalaisvihamielisten tekojen kriminalisointia, lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (510/2011): `/akn/fi/act/statute-consolidated/2011/510/fin@`
- Laki Suomen ja Kiinan kansantasavallan Hongkongin erityishallintoalueen välillä keskinäisestä oikeusavusta rikosasioissa tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (1312/2011): `/akn/fi/act/statute-consolidated/2011/1312/fin@`
- Tasavallan presidentin asetus aikuisten kansainvälisestä suojelusta tehdyn yleissopimuksen voimaansaattamisesta ja yleissopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta ja sopimuksen soveltamisesta annetun lain voimaantulosta (62/2011): `/akn/fi/act/statute-consolidated/2011/62/fin@`
- Tasavallan presidentin asetus lasten suojelemisesta seksuaalista riistoa ja seksuaalista hyväksikäyttöä vastaan tehdyn Euroopan neuvoston yleissopimuksen voimaansaattamisesta sekä yleissopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (1037/2011): `/akn/fi/act/statute-consolidated/2011/1037/fin@`
- Tasavallan presidentin asetus lasten oikeuksien käyttöä koskevan eurooppalaisen yleissopimuksen voimaansaattamisesta sekä yleissopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (63/2011): `/akn/fi/act/statute-consolidated/2011/63/fin@`
-/

namespace FinnishLaw.Corpus.OikeusministerioKokoelma

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (67 statutes). -/
def oikeusministerioKokoelmaStatutes : List StatuteId := [
  Statutes.kansainvalisten_tuomioistuinten_tuom_2011,
  Statutes.tietoverkkorikollisuutta_koskevan_yl_2011,
  Statutes.toimivallasta_sovellettavasta_laista_2011,
  Statutes.tietoverkkorikollisuutta_koskevan_yl_2011_510,
  Statutes.kiinan_kansantasavallan_hongkongin_2011,
  Statutes.aikuisten_kansainvalisesta_suojelust,
  Statutes.lasten_suojelemisesta_seksuaalista,
  Statutes.lasten_oikeuksien_kayttoa,
  Statutes.lahjontaa_koskevan_rikosoikeudellise_2011,
  Statutes.ihmishengen_turvallisuudesta_merella_2011_527,
  Statutes.lasten_suojelemisesta_seksuaalista_2011,
  Statutes.lahjontaa_koskevan_rikosoikeudellise_2011_636,
  Statutes.aikuisten_kansainvalisesta_suojelust_2010,
  Statutes.lasten_oikeuksien_kayttoa_2010,
  Statutes.yhteisojen_taloudellisten_etujen,
  Statutes.rahoituksen_perusteena_kaytettavista_2008,
  Statutes.amerikan_yhdysvaltojen_valilla_2008,
  Statutes.keskinaisesta_oikeusavusta_amerikan_2008,
  Statutes.amerikan_yhdysvaltojen_valilla_2008_44,
  Statutes.keskinaisesta_oikeusavusta_rikosasio_2007,
  Statutes.oikeusaputoimistojen_niiden_sivutoim,
  Statutes.tietoverkkorikollisuutta_koskevan_yl_2007,
  Statutes.oikeusaputoimistojen_niiden_sivutoim_2006,
  Statutes.kansainvalisen_jarjestaytyneen_rikol_2006_746,
  Statutes.kansainvalisen_jarjestaytyneen_rikol_2006_745,
  Statutes.korruption_vastaisen_yhdistyneiden_2006,
  Statutes.keskinaisesta_oikeusavusta_rikosasio_2005_45,
  Statutes.alle_vuotiaana_vahinkoa_2005,
  Statutes.ranskan_kanssa_turvallisuusluokitell_2005,
  Statutes.keskinaisesta_oikeusavusta_rikosasio_2004,
  Statutes.oikeusaputoimistojen_niiden_sivutoim_2004,
  Statutes.kainuun_maakuntavaaleissa_kaytettavi_2004,
  Statutes.avaruusjarjestoa_koskevan_yleissopim_2004,
  Statutes.saksan_kanssa_turvallisuusluokitellu_2004,
  Statutes.oikeusapuhakemusten_toimittamista_ko_2004,
  Statutes.rahoituksen_perusteena_kaytettavista_2003,
  Statutes.kansainvalisen_jarjestaytyneen_rikol_2003,
  Statutes.vakuutusoikeuden_laamannien_nimittam,
  Statutes.yhteisojen_taloudellisten_etujen_2002,
  Statutes.yhteisojen_taloudellisten_etujen_2002_836,
  Statutes.yhteisojen_taloudellisten_etujen_2002_834,
  Statutes.yhteisojen_taloudellisten_etujen_2002_1191,
  Statutes.yhteisojen_taloudellisten_etujen_2002_837,
  Statutes.yhteisojen_taloudellisten_etujen_2002_835,
  Statutes.lahjontaa_koskevan_rikosoikeudellise_2002,
  Statutes.yhteisojen_taloudellisten_etujen_2002_833,
  Statutes.ahvenanmaalaiselta_opiskelijalta_yli,
  Statutes.oikeusministerion_paatos_puolueen,
  Statutes.korkeimman_hallinto_oikeuden_2010,
  Statutes.oikeusministerion_paatos_ehdokkaan,
  Statutes.korkeimman_hallinto_oikeuden_2007,
  Statutes.valtioneuvoston_oikeuskanslerin_paat,
  Statutes.kestilan_varavankilan_yhdistamisesta,
  Statutes.rikosvahinkolaissa_saadettyjen_korva,
  Statutes.yksinkertaistetusta_menettelysta_jas,
  Statutes.satakunnan_avovankilasta,
  Statutes.asuntokauppalain_saannosten_voimaant,
  Statutes.ahvenanmaan_maakunnan_maakunnansyytt,
  Statutes.rikosvahinkojen_korvaamisesta_varois_1997,
  Statutes.lemstromin_kanavan_luovuttamisesta,
  Statutes.karajaoikeuksien_tuomiopiireista_ulo_1996,
  Statutes.vuonna_toimitettavissa_edustajien,
  Statutes.vuonna_toimitettavissa_edustajien_1996,
  Statutes.oikeusrekisterikeskuksesta,
  Statutes.vuonna_toimitettavissa_edustajien_1996_616,
  Statutes.nimittamisesta_kihlakunnanvirastojen_1996,
  Statutes.ilmailua_onnettomuuksien_tutkintaa
]

/-- Verbatim Finlex entry-into-force dates for flagship Ministry of Justice instruments:
    - CoE Cybercrime Convention Additional Protocol Act (510/2011): 1.9.2011
    - Hague International Protection of Adults Convention Decree (62/2011): 1.3.2011
    - International Courts Judicial Candidates Decree (247/2011): 1.4.2011 -/
inductive JusticeKokoelmaInstrument where
  | coeCybercrimeProtocolAct2011
  | hagueAdultsProtection2011
  | intlCourtCandidates2011
  deriving DecidableEq, Repr

def justiceKokoelmaStatute : JusticeKokoelmaInstrument → StatuteId
  | .coeCybercrimeProtocolAct2011 => Statutes.tietoverkkorikollisuutta_koskevan_yl_2011_510
  | .hagueAdultsProtection2011 => Statutes.aikuisten_kansainvalisesta_suojelust
  | .intlCourtCandidates2011 => Statutes.kansainvalisten_tuomioistuinten_tuom_2011

def justiceKokoelmaEntryDate : JusticeKokoelmaInstrument → Date
  | .coeCybercrimeProtocolAct2011 => { year := 2011, month := 9, day := 1 }
  | .hagueAdultsProtection2011 => { year := 2011, month := 3, day := 1 }
  | .intlCourtCandidates2011 => { year := 2011, month := 4, day := 1 }

def isJusticeKokoelmaInForceOn (inst : JusticeKokoelmaInstrument) (d : Date) : Bool :=
  decide (justiceKokoelmaEntryDate inst ≤ d)

theorem oikeusministerio_kokoelma_rules_and_registry :
    oikeusministerioKokoelmaStatutes.length = 67 ∧
    (justiceKokoelmaStatute .coeCybercrimeProtocolAct2011).rank = .actOfParliament ∧
    isJusticeKokoelmaInForceOn .coeCybercrimeProtocolAct2011 { year := 2011, month := 9, day := 1 } = true ∧
    isJusticeKokoelmaInForceOn .coeCybercrimeProtocolAct2011 { year := 2011, month := 8, day := 31 } = false ∧
    isJusticeKokoelmaInForceOn .hagueAdultsProtection2011 { year := 2011, month := 3, day := 1 } = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Corpus.OikeusministerioKokoelma
