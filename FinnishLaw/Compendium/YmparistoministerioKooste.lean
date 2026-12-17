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
# Ministry of the Environment Historical Compendium Expansion (24 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 24 live consolidated statutes):
- Asetus poikkeuksellisesta huonekorkeudesta asuntopulan poistamiseksi suoritettavassa rakentamisessa (712/1944): `/akn/fi/act/statute-consolidated/1944/712/fin@`
- Asetus rakennuksen tai huoneiston ottamisesta tai varaamisesta yleiseen siviilitarpeeseen (53/1944): `/akn/fi/act/statute-consolidated/1944/53/fin@`
- Laki eräiden omakotilainojen ja eräiden muiden valtion asuntolainojen vuotuismaksujen kantamisesta (358/1943): `/akn/fi/act/statute-consolidated/1943/358/fin@`
- Asetus asuntotuotannon edistämiseksi myönnettävien takuiden antamisoikeutta koskevan ajan pidentämisestä (4/1943): `/akn/fi/act/statute-consolidated/1943/4/fin@`
- Asetus perheenasuntolainoista ja perheenasuntotakuista sekä perheenasuntoavustuksista (779/1940): `/akn/fi/act/statute-consolidated/1940/779/fin@19430003`
- Laki eräiden luonnonsuojelualueiden perustamisesta valtionmaille (83/1938): `/akn/fi/act/statute-consolidated/1938/83/fin@20230520`
- Asetus toisen konerakennusopin lehtorinviran perustamisesta Tampereen teknilliseen oppilaitokseen (55/1937): `/akn/fi/act/statute-consolidated/1937/55/fin@`
- Laki itsenäiseksi lunastetun mäkitupa-alueen ja asuntotilan aitausvelvollisuudesta (404/1937): `/akn/fi/act/statute-consolidated/1937/404/fin@`
-/

namespace FinnishLaw.Compendium.YmparistoministerioKooste

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (24 statutes). -/
def ymparistoministerioKoosteStatutes : List StatuteId := [
  Statutes.poikkeuksellisesta_huonekorkeudesta_1944,
  Statutes.rakennuksen_huoneiston_ottamisesta,
  Statutes.omakotilainojen_muiden_asuntolainoje,
  Statutes.asuntotuotannon_edistamiseksi_myonne,
  Statutes.perheenasuntolainoista_perheenasunto,
  Statutes.luonnonsuojelualueiden_perustamisest_1938,
  Statutes.toisen_konerakennusopin_lehtorinvira,
  Statutes.itsenaiseksi_lunastetun_makitupa,
  Statutes.pahvin_kartongin_eristys,
  Statutes.rakennushallinnosta_1936,
  Statutes.porin_kaupungin_laheisyydessa,
  Statutes.pahvin_kartongin_eristys_1934,
  Statutes.omistamien_alueiden_rakennusten,
  Statutes.valtiontakuun_myontamisesta_asuntohy,
  Statutes.valtioneuvoston_oikeuttamisesta_myon,
  Statutes.lisamaan_antamisesta_kuusamon,
  Statutes.kulkulaitosten_rakennusopin_lehtorin,
  Statutes.tampereen_teknillisen_oppilaitoksen,
  Statutes.tuen_antamisesta_ehka,
  Statutes.jolla_teiden_teko,
  Statutes.jolla_kyytitoimen_hoito,
  Statutes.siita_mita_on,
  Statutes.joka_koskee_hoyrypannujen,
  Statutes.rakennustoiden_suorittamisesta_meren
]

/-- Verbatim Finlex entry-into-force & anchor dates for flagship YM instruments:
    - 1938 Nature Reserves on State Lands Act (83/1938): consolidated eff. 1.2.2005
    - State Home & Housing Loans Act (358/1943): Finlex anchor 1.1.1943
    - Redeemed Cottager Plot Fencing Duty Act (404/1937): Finlex anchor 1.1.1937 -/
inductive YMKoosteInstrument where
  | natureReservesAct1938
  | stateHousingLoans1943
  | cottagerPlotFencing1937
  deriving DecidableEq, Repr

def ymKoosteStatute : YMKoosteInstrument → StatuteId
  | .natureReservesAct1938 => Statutes.luonnonsuojelualueiden_perustamisest_1938
  | .stateHousingLoans1943 => Statutes.omakotilainojen_muiden_asuntolainoje
  | .cottagerPlotFencing1937 => Statutes.itsenaiseksi_lunastetun_makitupa

def ymKoosteEntryDate : YMKoosteInstrument → Date
  | .natureReservesAct1938 => { year := 2005, month := 2, day := 1 }
  | .stateHousingLoans1943 => { year := 1943, month := 1, day := 1 }
  | .cottagerPlotFencing1937 => { year := 1937, month := 1, day := 1 }

def isYMKoosteInForceOn (inst : YMKoosteInstrument) (d : Date) : Bool :=
  decide (ymKoosteEntryDate inst ≤ d)

theorem ym_kooste_rules_and_registry :
    ymparistoministerioKoosteStatutes.length = 24 ∧
    (ymKoosteStatute .natureReservesAct1938).rank = .actOfParliament ∧
    isYMKoosteInForceOn .natureReservesAct1938 { year := 2005, month := 2, day := 1 } = true ∧
    isYMKoosteInForceOn .natureReservesAct1938 { year := 2005, month := 1, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Compendium.YmparistoministerioKooste
