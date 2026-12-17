import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of the Environment Historical Digest Expansion (16 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 16 live consolidated statutes):
- Asetus asuntotuotantolain täytäntöönpanosta ja soveltamisesta (268/1959): `/akn/fi/act/statute-consolidated/1959/268/fin@`
- Asetus Valtioneuvoston oikeuttamisesta antamaan valtion takuita pientonniston rakennusluottojen vakuudeksi (44/1959): `/akn/fi/act/statute-consolidated/1959/44/fin@`
- Laki valtioneuvoston oikeuttamisesta vaihtamaan Seinäjoen tyttölyseon tontti rakennuksineen toiseen tonttiin (206/1957): `/akn/fi/act/statute-consolidated/1957/206/fin@`
- Laki eräiden uusien luonnonsuojelualueiden perustamisesta valtionmaille (634/1956): `/akn/fi/act/statute-consolidated/1956/634/fin@20250795`
- Asetus luonnonvaraisten tuotteiden keräämisen rajoittamisesta eräissä tapauksissa annetun lain täytäntöönpanosta (358/1955): `/akn/fi/act/statute-consolidated/1955/358/fin@`
- Asetus valtion rakennushallinnon viroista ja toimista annetun lain täytäntöönpanosta (129/1954): `/akn/fi/act/statute-consolidated/1954/129/fin@`
- Asetus valtion kiinteästä omaisuudesta ja rakennuksista Ahvenanmaan maakunnassa (47/1954): `/akn/fi/act/statute-consolidated/1954/47/fin@`
- Asetus eräiden virkojen siirtämisestä valtion rakennushallintoon (130/1954): `/akn/fi/act/statute-consolidated/1954/130/fin@`
-/

namespace FinnishLaw.Digest.YmparistoministerioHakemisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (16 statutes). -/
def ymparistoministerioHakemistoStatutes : List StatuteId := [
  Statutes.asuntotuotantolain,
  Statutes.valtioneuvoston_oikeuttamisesta_anta_1959,
  Statutes.valtioneuvoston_oikeuttamisesta_vaih,
  Statutes.uusien_luonnonsuojelualueiden_perust,
  Statutes.luonnonvaraisten_tuotteiden_keraamis,
  Statutes.rakennushallinnon_viroista_toimista,
  Statutes.kiinteasta_omaisuudesta_rakennuksist,
  Statutes.virkojen_siirtamisesta_rakennushalli,
  Statutes.rakennushallinnon_viroista_toimista_1953,
  Statutes.alueiden_luovuttamisesta_rakennuksin,
  Statutes.alueiden_rakennuksineen_luovuttamise,
  Statutes.valtioneuvoston_oikeuttamisesta_myym_1950,
  Statutes.asutuskeskusten_asuntotuotannon_edis,
  Statutes.asutuskeskusten_asuntorakennustuotan,
  Statutes.hameenlinnan_kaupungissa_sijaitsevan,
  Statutes.poikkeuksellisesta_huonekorkeudesta
]

/-- Verbatim Finlex entry-into-force date for flagship YM nature-conservation act:
    - Act on Establishing New Nature Reserves on State Lands (634/1956): consolidated eff. 1.1.2026 -/
inductive YMHakemistoInstrument where
  | stateNatureReservesAct1956
  deriving DecidableEq, Repr

def ymHakemistoStatute : YMHakemistoInstrument → StatuteId
  | .stateNatureReservesAct1956 => Statutes.uusien_luonnonsuojelualueiden_perust

def ymHakemistoEntryDate : YMHakemistoInstrument → Date
  | .stateNatureReservesAct1956 => { year := 2026, month := 1, day := 1 }

def isYMHakemistoInForceOn (inst : YMHakemistoInstrument) (d : Date) : Bool :=
  decide (ymHakemistoEntryDate inst ≤ d)

theorem ym_hakemisto_rules_and_registry :
    ymparistoministerioHakemistoStatutes.length = 16 ∧
    (ymHakemistoStatute .stateNatureReservesAct1956).rank = .actOfParliament ∧
    isYMHakemistoInForceOn .stateNatureReservesAct1956 { year := 2026, month := 1, day := 1 } = true ∧
    isYMHakemistoInForceOn .stateNatureReservesAct1956 { year := 2025, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Digest.YmparistoministerioHakemisto
