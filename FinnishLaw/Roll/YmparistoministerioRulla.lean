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
# Ministry of the Environment Statutory Roll Catalogue & Housing-Agency Repeals (90 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (90 catalogued statutes):
- Laki valtion asuntorahastosta annetun lain kumoamisesta (1480/2025): `/akn/fi/act/statute-consolidated/2025/1480/fin@`
- Laki vuokra-asuntojen korkotukilainalla rahoitettujen asuntojen vapautumisesta käyttörajoituksista annetun lain kumoamisesta (1500/2025): `/akn/fi/act/statute-consolidated/2025/1500/fin@`
- Laki omistusasuntolainojen korkotuesta annetun lain kumoamisesta (1501/2025): `/akn/fi/act/statute-consolidated/2025/1501/fin@`
- Laki Asumisen rahoitus- ja kehittämiskeskuksesta annetun lain kumoamisesta (1017/2024): `/akn/fi/act/statute-consolidated/2024/1017/fin@`
- Laki Punkaharjun luonnonsuojelualueen rajauksen muuttamisesta (1160/2021): `/akn/fi/act/statute-consolidated/2021/1160/fin@`
- Laki Urho Kekkosen kansallispuiston rajauksen muuttamisesta (879/2018): `/akn/fi/act/statute-consolidated/2018/879/fin@`
-/

namespace FinnishLaw.Roll.YmparistoministerioRulla

open FinnishLaw.Core

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (90 statutes). -/
def ymparistoministerioRullaStatutes : List StatuteId := [
  Statutes.paristoista_akuista_valtioneuvoston,
  Statutes.merten_biologisen_monimuotoisuuden_2025,
  Statutes.asuntorahastosta_lain_kumoamisesta,
  Statutes.vuokra_asuntojen_korkotukilainalla_2025,
  Statutes.omistusasuntolainojen_korkotuesta_la,
  Statutes.ymparistoministerion_tyojarjestykses,
  Statutes.asumisen_rahoitus_kehittamiskeskukse,
  Statutes.punkaharjun_luonnonsuojelualueen_raj,
  Statutes.eurooppalaisen_maisemayleissopimukse_2021,
  Statutes.ymparistoministerion_ilmoitus_asetuk,
  Statutes.oljyjatemaksuina_kertyvien_varojen,
  Statutes.ymparistoministerion_ilmoitus_asetuk_2019,
  Statutes.polttomoottoreiden_pakokaasu_hiukkas,
  Statutes.hammashoidon_amalgaamipitoisista_jat,
  Statutes.urho_kekkosen_kansallispuiston,
  Statutes.ymparistoministerion_ilmoitus_asetuk_2018,
  Statutes.jatteen_muun_aineen_2017_635,
  Statutes.juomaveden_valmistamiseen_tarkoitetu,
  Statutes.pohjoismaiden_ymparistorahoitusyhtio_2017,
  Statutes.valtioiden_rajat_ylittavien_2017,
  Statutes.ymparistoministerion_ilmoitus_ympari,
  Statutes.ymparistonsuojelun_edistamiseen_myon,
  Statutes.julkisen_valvonnan_alaisista,
  Statutes.ymparistoministerion_ilmoitus_asetuk_2016,
  Statutes.ymparistoministerion_ilmoitus_ympari_2015,
  Statutes.ymparistoministerion_ilmoitus_ympari_2015_218,
  Statutes.suojelua_parantamista_edellyttavien,
  Statutes.kaavoitusmittausasetuksen_kumoamises,
  Statutes.ymparistoministerion_ilmoitus_ympari_2014,
  Statutes.rakennuksen_ilmastointijarjestelman,
  Statutes.ymparistoministerion_ilmoitus_ympari_2013,
  Statutes.ymparistoministerion_ilmoitus_ympari_2013_181,
  Statutes.liikennevaylien_yleisten_alueiden,
  Statutes.kotitalouksien_ilmastointilaitteiden,
  Statutes.pohjoismaiden_ymparistorahoitusyhtio_2011,
  Statutes.ymparistoministerion_ilmoitus_ympari_2011,
  Statutes.tukemaa_asuntorakentamista_maarayksi,
  Statutes.pysyvista_orgaanisista_aineista,
  Statutes.pesu_puhdistusaineiden_markkinoille,
  Statutes.pesuaineasetuksen_kumoamisesta,
  Statutes.vuokratalolainojen_lainaehtojen_ilmo,
  Statutes.yleisista_ohjeista_voimalaitosten,
  Statutes.aluksista_aiheutuvan_vesien_2004,
  Statutes.kemikaalilain_n_muuttamisesta,
  Statutes.rikoslain_luvun_n_2004,
  Statutes.asuntoneuvostosta_kumoamisesta,
  Statutes.saaristomeren_neuvottelukunnasta_kum,
  Statutes.aravalainojen_lainaehtojen_muuttamis,
  Statutes.rakennussementeista_valtioneuvoston,
  Statutes.valtioneuvoston_paatosten_kumoamises,
  Statutes.alueellisten_ymparistokeskusten_teht,
  Statutes.metsahallituksen_ilmoitus_metsahalli_2001,
  Statutes.iso_syotteen_retkeilyalueen,
  Statutes.ymparistoministerion_ilmoitus_ympari_2000,
  Statutes.ulkomailla_asuvien_ulkomaisten,
  Statutes.asuntotuotantoasetuksen_n_mukaisten,
  Statutes.asuntotuotantoasetuksen_n_mukaisten_1997,
  Statutes.eta_sopimuksen_poytakirjan_1997,
  Statutes.vuokra_asuntojen_omaksilunastamisest_1996,
  Statutes.asuntotuotantoasetuksen_n_mukaisten_1996,
  Statutes.rakennussuojeluasetuksen_kumoamisest,
  Statutes.lintulajien_rauhoittamisesta_kumoami,
  Statutes.kemikaalilain_muuttamisesta_lain,
  Statutes.kemikaalilain_muuttamisesta_lain_1994,
  Statutes.luonnonsuojelulain_a_n,
  Statutes.asuntohallituksesta_lain_kumoamisest,
  Statutes.jatelain_ymparistolupamenettelylain,
  Statutes.vesien_suojelua_ennakkotoimenpiteist,
  Statutes.rakennuslain_muuttamisesta_lain,
  Statutes.vuokra_asuntolainojen_korkotuesta,
  Statutes.rakennussuojeluasetuksen_n_kumoamise,
  Statutes.maa_ainesasetuksen_a,
  Statutes.paakaupunkiseudun_rakennusmaamaksust,
  Statutes.jatehuoltoasetuksen_saannosten_kumoa,
  Statutes.urho_kekkosen_kansallispuiston_1991,
  Statutes.maa_ainesasetuksen_n,
  Statutes.vuokratalolainojen_lainaehtojen_muut,
  Statutes.vesi_ymparistohallinnon_virkojen_1990,
  Statutes.kunnalle_suoritettavasta_katumaksust_1990,
  Statutes.asumistukiasetuksen_a_n,
  Statutes.ymparistoministerion_virkojen_nimien,
  Statutes.ymparistoministerion_eraan_viran_1989,
  Statutes.asuntohallituksen_virkojen_nimien,
  Statutes.asuntorahoituksen_neuvottelujarjeste,
  Statutes.asumistukiasetuksen_n_kumoamisesta,
  Statutes.vesi_ymparistohallinnosta_lain,
  Statutes.rakennuslain_n_momentin_1987,
  Statutes.paatos_virkamiesasuntojen_vuokrista_1986,
  Statutes.rakennuslain_b_n,
  Statutes.ymparistoministerion_geologisen_tutk
]

/-- Verbatim Finlex lifecycles for flagship YM acts in this roll:
    - State Housing Fund Repeal Act (1480/2025): issued 30.12.2025, eff. 1.1.2026
    - ARA (Housing Finance & Development Centre) Repeal Act (1017/2024): issued 19.12.2024, eff. 1.3.2025
    - Punkaharju Nature Reserve Boundary Amendment Act (1160/2021): issued 16.12.2021, eff. 1.1.2022 -/
inductive YMRullaInstrument where
  | stateHousingFundRepeal2025
  | araAgencyRepeal2024
  | punkaharjuBoundary2021
  deriving DecidableEq, Repr

def ymRullaStatute : YMRullaInstrument → StatuteId
  | .stateHousingFundRepeal2025 => Statutes.asuntorahastosta_lain_kumoamisesta
  | .araAgencyRepeal2024 => Statutes.asumisen_rahoitus_kehittamiskeskukse
  | .punkaharjuBoundary2021 => Statutes.punkaharjun_luonnonsuojelualueen_raj

def ymRullaLifecycle : YMRullaInstrument → StatuteLifecycle
  | .stateHousingFundRepeal2025 => {
      enactedOn := { year := 2025, month := 12, day := 30 }
      inForce := { validFrom := { year := 2026, month := 1, day := 1 }, validTo := none }
    }
  | .araAgencyRepeal2024 => {
      enactedOn := { year := 2024, month := 12, day := 19 }
      inForce := { validFrom := { year := 2025, month := 3, day := 1 }, validTo := none }
    }
  | .punkaharjuBoundary2021 => {
      enactedOn := { year := 2021, month := 12, day := 16 }
      inForce := { validFrom := { year := 2022, month := 1, day := 1 }, validTo := none }
    }

def isYMRullaInForceOn (inst : YMRullaInstrument) (d : Date) : Bool :=
  (ymRullaLifecycle inst).inForce.contains d

/-- Semantic repeal edge: Act 1017/2024 repeals the ARA Agency Act (71/2007) effective 1.3.2025. -/
def araRepealEdge : RepealEdge := {
  repealingStatute := "1017/2024"
  repealedStatute := "71/2007"
  effectiveOn := { year := 2025, month := 3, day := 1 }
}

theorem ym_rulla_rules_and_registry :
    ymparistoministerioRullaStatutes.length = 90 ∧
    (ymRullaStatute .araAgencyRepeal2024).rank = .actOfParliament ∧
    isYMRullaInForceOn .araAgencyRepeal2024 { year := 2025, month := 3, day := 1 } = true ∧
    isYMRullaInForceOn .stateHousingFundRepeal2025 { year := 2025, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, by decide, by decide⟩

end FinnishLaw.Roll.YmparistoministerioRulla
