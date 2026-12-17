import FinnishLaw.Core.ProvenanceExpandedS
import FinnishLaw.Core.ProvenanceExpandedT
import FinnishLaw.Core.ProvenanceExpandedU
import FinnishLaw.Core.ProvenanceExpandedV
import FinnishLaw.Core.Time

/-!
# Ministry of Agriculture & Forestry Historical Code Expansion (16 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 16 live consolidated statutes):
- Asetus metsästäjäin keskusjärjestön jakautumisesta riistanhoitopiireihin (166/1983): `/akn/fi/act/statute-consolidated/1983/166/fin@19921247`
- Asetus kiinteistöjen kauppahintarekisteristä annettavista otteista ja muista tiedoista perittävistä maksuista (833/1983): `/akn/fi/act/statute-consolidated/1983/833/fin@19911259`
- Asetus riistaeläinten metsästysajoista (660/1983): `/akn/fi/act/statute-consolidated/1983/660/fin@19880676`
- Asetus maataloustuotannon ohjaamisesta ja tasapainottamisesta (156/1983): `/akn/fi/act/statute-consolidated/1983/156/fin@19880017`
- Maataloustulolaki (629/1982): `/akn/fi/act/statute-consolidated/1982/629/fin@19881308`
- Asetus valtion viljavarastosta (7/1981): `/akn/fi/act/statute-consolidated/1981/7/fin@19880543`
- Asetus valtion maitovalmisteiden tarkastuslaitoksesta (148/1980): `/akn/fi/act/statute-consolidated/1980/148/fin@19890156`
- Asetus valtion maatalouskemian laitoksesta (153/1980): `/akn/fi/act/statute-consolidated/1980/153/fin@19890154`
-/

namespace FinnishLaw.Code.MaaJaMetsatalousministerioKoodeksi

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (16 statutes). -/
def maaJaMetsatalousministerioKoodeksiStatutes : List StatuteId := [
  Statutes.metsastajain_keskusjarjeston_jakautu,
  Statutes.kiinteistojen_kauppahintarekisterist,
  Statutes.riistaelainten_metsastysajoista,
  Statutes.maataloustuotannon_ohjaamisesta_tasa,
  Statutes.maataloustulolaki,
  Statutes.viljavarastosta_1981,
  Statutes.maitovalmisteiden_tarkastuslaitokses,
  Statutes.maatalouskemian_laitoksesta,
  Statutes.siementarkastuslaitoksesta,
  Statutes.viljakauppa,
  Statutes.yleisten_alueiden_rekisterissa,
  Statutes.kalatalouden_korkotukilainoista_1976,
  Statutes.hukkakauran_torjunnasta_1976,
  Statutes.kylvosiementuotannon_edistamisesta,
  Statutes.hirvielainten_metsastyksesta,
  Statutes.kalastustuloasetus
]

/-- Verbatim Finlex entry-into-force dates for flagship MMM instruments:
    - Fishery Interest-Subsidy Loans Act (1/1976): 1.5.2000
    - Seed Production Promotion Act (13/1975): 1.1.1991
    - Wild Oat Control Decree (541/1976): 7.4.1994 -/
inductive MMMKoodeksiInstrument where
  | fisherySubsidyLoansAct1976
  | seedProductionAct1975
  | wildOatControl1976
  deriving DecidableEq, Repr

def mmmKoodeksiStatute : MMMKoodeksiInstrument → StatuteId
  | .fisherySubsidyLoansAct1976 => Statutes.kalatalouden_korkotukilainoista_1976
  | .seedProductionAct1975 => Statutes.kylvosiementuotannon_edistamisesta
  | .wildOatControl1976 => Statutes.hukkakauran_torjunnasta_1976

def mmmKoodeksiEntryDate : MMMKoodeksiInstrument → Date
  | .fisherySubsidyLoansAct1976 => { year := 2000, month := 5, day := 1 }
  | .seedProductionAct1975 => { year := 1991, month := 1, day := 1 }
  | .wildOatControl1976 => { year := 1994, month := 4, day := 7 }

def isMMMKoodeksiInForceOn (inst : MMMKoodeksiInstrument) (d : Date) : Bool :=
  decide (mmmKoodeksiEntryDate inst ≤ d)

theorem mmm_koodeksi_rules_and_registry :
    maaJaMetsatalousministerioKoodeksiStatutes.length = 16 ∧
    (mmmKoodeksiStatute .fisherySubsidyLoansAct1976).rank = .actOfParliament ∧
    isMMMKoodeksiInForceOn .seedProductionAct1975 { year := 1991, month := 1, day := 1 } = true ∧
    isMMMKoodeksiInForceOn .wildOatControl1976 { year := 1994, month := 4, day := 6 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Code.MaaJaMetsatalousministerioKoodeksi
