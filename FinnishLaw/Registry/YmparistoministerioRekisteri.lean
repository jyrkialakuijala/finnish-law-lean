import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of the Environment Historical Registry Expansion (28 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 28 live consolidated statutes):
- Asetus rakennushallituksen erään viran lakkauttamisesta ja perustamisesta (211/1974): `/akn/fi/act/statute-consolidated/1974/211/fin@`
- Laki asuntolainoitettuun vuokrataloon kohdistuvista väliaikaisista rajoituksista (545/1974): `/akn/fi/act/statute-consolidated/1974/545/fin@`
- Asetus eräiden asuntohallituksen toimien lakkauttamisesta (756/1974): `/akn/fi/act/statute-consolidated/1974/756/fin@`
- Asetus asuntohallituksesta (114/1973): `/akn/fi/act/statute-consolidated/1973/114/fin@19770150`
- Asetus asuntohallituksen eräiden sopimuspalkkaisten ja peruspalkkaisten virkojen perustamisesta (115/1973): `/akn/fi/act/statute-consolidated/1973/115/fin@`
- Asetus Euroopan ympäristösuojeluprojektin täytäntöönpanoon liittyvän jätevesipuhdistamojen lietteen käsittelyä koskevan sopimuksen voimaansaattamisesta (576/1973): `/akn/fi/act/statute-consolidated/1973/576/fin@`
- Asetus kaavoitus- ja rakennusasiain neuvottelukunnan toimikauden jatkamisesta (846/1973): `/akn/fi/act/statute-consolidated/1973/846/fin@`
- Asetus kunnille asuntoalueiden hankkimiseksi myönnettävästä korkotuesta (235/1972): `/akn/fi/act/statute-consolidated/1972/235/fin@19741115`
-/

namespace FinnishLaw.Registry.YmparistoministerioRekisteri

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (28 statutes). -/
def ymparistoministerioRekisteriStatutes : List StatuteId := [
  Statutes.rakennushallituksen_eraan_viran_1974,
  Statutes.asuntolainoitettuun_vuokrataloon_koh,
  Statutes.asuntohallituksen_toimien_lakkauttam,
  Statutes.asuntohallituksesta_1973,
  Statutes.asuntohallituksen_sopimuspalkkaisten_1973,
  Statutes.ymparistosuojeluprojektin_taytantoon,
  Statutes.kaavoitus_rakennusasiain_neuvotteluk,
  Statutes.kunnille_asuntoalueiden_hankkimiseks,
  Statutes.kunnille_asuntoalueiden_hankkimiseks_1972,
  Statutes.asuntohallituksen_sopimuspalkkaisten_1972,
  Statutes.asuntohallituksen_sopimuspalkkaisten_1972_97,
  Statutes.keski_kuntoutumislaitoksen_rakennusl,
  Statutes.urakka_hankinta_tavarantoimitussopim,
  Statutes.suhdannetalletusten_kayttamisesta_ta,
  Statutes.pientonniston_rakennuslainoille_anne,
  Statutes.maaraalan_rakennuksineen_luovuttamis,
  Statutes.rakennuslain_n_momentin,
  Statutes.vesirakennustehtavien_hoitamisesta,
  Statutes.erityisten_luonnonsuojelualueiden_mu,
  Statutes.asuntohallituksen_virkojen_toimien_1969,
  Statutes.asuntotuotantoasetus,
  Statutes.asuntohallituksen_sopimuspalkkaisten_1968,
  Statutes.asuntotuotantolain_nojalla_vuonna,
  Statutes.asuntohallituksen_virkojen_toimien_1966,
  Statutes.norjan_ruotsin_kesken,
  Statutes.karkalin_luonnonpuistosta,
  Statutes.pientonniston_rakennuslainoille_anne_1964,
  Statutes.osanotosta_maa_vesirakennustoiden
]

/-- Verbatim Finlex entry-into-force dates for flagship YM nature & housing statutes:
    - Karkali Strict Nature Reserve Act (432/1964): consolidated eff. 1.6.2023
    - Housing Production Decree (88/1968): 1.1.1993
    - Municipal Housing-Land Interest Subsidy Decree (235/1972): 1.4.1972 -/
inductive YMRekisteriInstrument where
  | karkaliReserveAct1964
  | housingProductionDecree1968
  | municipalHousingLandSubsidy1972
  deriving DecidableEq, Repr

def ymRekisteriStatute : YMRekisteriInstrument → StatuteId
  | .karkaliReserveAct1964 => Statutes.karkalin_luonnonpuistosta
  | .housingProductionDecree1968 => Statutes.asuntotuotantoasetus
  | .municipalHousingLandSubsidy1972 => Statutes.kunnille_asuntoalueiden_hankkimiseks

def ymRekisteriEntryDate : YMRekisteriInstrument → Date
  | .karkaliReserveAct1964 => { year := 2023, month := 6, day := 1 }
  | .housingProductionDecree1968 => { year := 1993, month := 1, day := 1 }
  | .municipalHousingLandSubsidy1972 => { year := 1972, month := 4, day := 1 }

def isYMRekisteriInForceOn (inst : YMRekisteriInstrument) (d : Date) : Bool :=
  decide (ymRekisteriEntryDate inst ≤ d)

theorem ym_rekisteri_rules_and_registry :
    ymparistoministerioRekisteriStatutes.length = 28 ∧
    (ymRekisteriStatute .karkaliReserveAct1964).rank = .actOfParliament ∧
    isYMRekisteriInForceOn .municipalHousingLandSubsidy1972 { year := 1972, month := 4, day := 1 } = true ∧
    isYMRekisteriInForceOn .municipalHousingLandSubsidy1972 { year := 1972, month := 3, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Registry.YmparistoministerioRekisteri
