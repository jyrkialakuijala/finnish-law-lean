import FinnishLaw.Core.ProvenanceExpandedAM
import FinnishLaw.Core.ProvenanceExpandedAN
import FinnishLaw.Core.ProvenanceExpandedAO
import FinnishLaw.Core.ProvenanceExpandedAP
import FinnishLaw.Core.ProvenanceExpandedAQ
import FinnishLaw.Core.ProvenanceExpandedAR
import FinnishLaw.Core.ProvenanceExpandedAS
import FinnishLaw.Core.ProvenanceExpandedAT
import FinnishLaw.Core.Time

/-!
# Ministry of the Environment Official Decisions & Annals Expansion (153 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 153 live consolidated statutes):
- Asetus koneinsinöörinviran perustamisesta Yleisten rakennusten ylihallitukseen (4-002/1907): `/akn/fi/act/statute-consolidated/1907/4-002/fin@19070004`
- Asetus koskeva Yleisten rakennusten Ylihallituksessa palveleville arkkitehdeille suotua oikeutta eläkkeeseen (28-002/1902): `/akn/fi/act/statute-consolidated/1902/28-002/fin@19020028`
- Asetus koskeva niiden huonetilain hoitoa ja ylläpitoa, jotka kruunun rakennuksissa ovat annetut siviili- ja kirkollisvirastoihin kuuluviksi virka-asunnoiksi (4-001/1872): `/akn/fi/act/statute-consolidated/1872/4-001/fin@18720004`
- Valtioneuvoston päätös asumistuen määräytymisperusteista (1247/1999): `/akn/fi/act/statute-consolidated/1999/1247/fin@`
- Ympäristöministeriön päätös maakotkien porotaloudelle aiheuttamien vahinkojen korvaamisesta (374/1999): `/akn/fi/act/statute-consolidated/1999/374/fin@`
- Valtioneuvoston päätös jätteiden kansainvälisiä siirtoja koskevasta valtakunnallisen jätesuunnitelman osasta (495/1998): `/akn/fi/act/statute-consolidated/1998/495/fin@20000014`
- Valtioneuvoston päätös asumistuen määräytymisperusteista (1080/1998): `/akn/fi/act/statute-consolidated/1998/1080/fin@`
- Valtioneuvoston päätös avustuksista taloudellisissa vaikeuksissa oleville vuokrataloille (84/1998): `/akn/fi/act/statute-consolidated/1998/84/fin@`
-/

namespace FinnishLaw.Annals.YmparistoministerioVuosikirja

open FinnishLaw.Core

private def ymparistoministerioVuosikirjaStatutesPart1 : List StatuteId := [
  Statutes.koneinsinoorinviran_perustamisesta_y,
  Statutes.yleisten_rakennusten_ylihallituksess,
  Statutes.niiden_huonetilain_hoitoa,
  Statutes.asumistuen_maaraytymisperusteista,
  Statutes.ymparistoministerion_paatos_maakotki,
  Statutes.jatteiden_kansainvalisia_siirtoja,
  Statutes.asumistuen_maaraytymisperusteista_1998,
  Statutes.avustuksista_taloudellisissa_vaikeuk_1998,
  Statutes.asuinrakennusten_asuntojen_korjausto_1997,
  Statutes.ampumaratojen_aiheuttaman_melutason,
  Statutes.asumistuen_maaraytymisperusteista_1997,
  Statutes.ymparistoministerion_paatos_toimival,
  Statutes.avustuksista_taloudellisissa_vaikeuk_1997,
  Statutes.ilmanlaadun_ohjearvoista_rikkilaskeu,
  Statutes.asumistuen_maaraytymisperusteista_1996,
  Statutes.ymparistoministerion_paatos_toimival_1996,
  Statutes.ymparistoministerion_paatos_alueiden,
  Statutes.asuinrakennusten_asuntojen_korjausto_1996,
  Statutes.avustuksista_taloudellisissa_vaikeuk_1996,
  Statutes.ymparistoministerion_paatos_asuntoka,
  Statutes.asuinrakennusten_asuntojen_korjausto_1995,
  Statutes.asumistuen_maaraytymisperusteista_1995,
  Statutes.ymparistoministerion_paatos_alueiden_1995,
  Statutes.ymparistoministerion_paatos_alueiden_1995_384,
  Statutes.avustuksista_taloudellisissa_vaikeuk_1995,
  Statutes.aravalainojen_lainoitusperusteista,
  Statutes.vuokratalolainojen_asumisoikeustaloj_1994,
  Statutes.ymparistoministerion_paatos_eta,
  Statutes.asumistuen_maaraytymisperusteista_1994,
  Statutes.ymparistoministerion_paatos_yhteison,
  Statutes.yleisohjeeksi_asuinhuoneistojen_vuok,
  Statutes.yhteistyosta_muilla_kuin,
  Statutes.ymparistoministerion_paatos_asuinrak,
  Statutes.ymparistoministerion_paatos_avustuks,
  Statutes.ymparistoministerion_paatos_ymparist,
  Statutes.arvonlisaveroavustuksen_myontamisper,
  Statutes.vesi_ymparistohallituksen_paatos,
  Statutes.ymparistoministerion_paatos_asuinrak_1993,
  Statutes.tasoyleisohjeeksi_asuinhuoneistojen,
  Statutes.ymparistoministerion_paatos_avustuks_1993,
  Statutes.ymparistoministerion_paatos_kansainv,
  Statutes.ymparistoministerion_hallinnonalan_v_1993,
  Statutes.ymparistoministerion_virkojen_perust,
  Statutes.ymparistoministerion_paatos_nuorille,
  Statutes.liikenneministerion_paatos_joukkolii_1992,
  Statutes.ymparistoministerion_paatos_korkotuk,
  Statutes.ymparistoministerion_paatos_alueiden_1992,
  Statutes.ymparistoministerion_paatos_alueiden_1992_1063,
  Statutes.ymparistoministerion_paatos_alueiden_1992_1064,
  Statutes.asumistuen_maaraytymisperusteista_1992,
  Statutes.ymparistoministerion_paatos_alueiden_1992_1065,
  Statutes.asuinhuoneistojen_vuokrien_korotusyl_1992,
  Statutes.ymparistoministerion_paatos_asuinrak_1992,
  Statutes.ymparistoministerion_paatos_avustuks_1992,
  Statutes.ymparistoministerion_paatos_nuorille_1992,
  Statutes.lainaehdoiltaan_muutettujen_vuokrata,
  Statutes.asumistuen_maaraytymisperusteista_1991,
  Statutes.asuinhuoneistojen_vuokrien_korotusyl_1991,
  Statutes.ymparistoministerion_paatos_avustuks_1991,
  Statutes.ymparistoministerion_paatos_asuinrak_1991,
  Statutes.asuntolainan_vuosimaksusta,
  Statutes.asumistuen_maaraytymisperusteista_1990,
  Statutes.ymparistoministerion_paatos_toimival_1990,
  Statutes.asuinhuoneistojen_vuokrien_korotusyl_1990,
  Statutes.ymparistoministerion_paatos_yhdyskun,
  Statutes.asuinhuoneistojen_vuokrien_korotusyl_1990_1081,
  Statutes.ymparistoministerion_paatos_vuokra,
  Statutes.ymparistoministerion_paatos_asuinrak_1990,
  Statutes.ymparistoministerion_paatos_avustuks_1990,
  Statutes.ymparistoministerion_paatos_kunnan,
  Statutes.avustuksista_taloudellisissa_vaikeuk_1989,
  Statutes.ymparistoministerion_paatos_rakentam,
  Statutes.ymparistoministerion_paatos_laaninha,
  Statutes.ymparistoministerion_paatos_rakennus,
  Statutes.vuokra_asuntojen_jalleenvuokrauksest,
  Statutes.asuinrakennusten_asuntojen_korjausto_1989,
  Statutes.y_saatiolle_kunnille,
  Statutes.asuinrakennusten_asuntojen_korjausto_1988,
  Statutes.asumistuen_maaraytymisperusteista_1988,
  Statutes.yleisohjeeksi_asuinhuoneistojen_vuok_1988
]

private def ymparistoministerioVuosikirjaStatutesPart2 : List StatuteId := [
  Statutes.vuokra_asuntojen_jalleenvuokrauksest_1988,
  Statutes.avustuksista_taloudellisissa_vaikeuk_1988,
  Statutes.vesi_ymparistopiirien_rajoista,
  Statutes.kivihiilen_rikkipitoisuudesta,
  Statutes.asumistuen_maaraytymisperusteista_1987,
  Statutes.ymparistoministerion_paatos_alueen,
  Statutes.ymparistoministerion_paatos_alueen_1987,
  Statutes.ymparistoministerion_paatos_korjausn,
  Statutes.paatos_asuntolainojen_perusparannusl,
  Statutes.paatos_asuntolainojen_perusparannusl_1986,
  Statutes.paatos_maankayttolain_muiden,
  Statutes.paatos_kunnan_tuotantorakennusten,
  Statutes.paatos_vuokra_asuntojen,
  Statutes.paatos_vuokra_asuntojen_1986,
  Statutes.paatos_asuntoaluehankinnan_korkotuki,
  Statutes.paatos_asuntoaluehankinnan_korkotuki_1986,
  Statutes.paatos_kunnan_tuotantorakennusten_1986,
  Statutes.paatos_asuntoaluehankinnan_korkotuki_1986_129,
  Statutes.paatos_asuntolainojen_koron,
  Statutes.paatos_alueen_liittamisesta,
  Statutes.paatos_rakennusten_jalleenhankinta,
  Statutes.paatos_rakennusurakkasopimuksissa_ka,
  Statutes.paatos_asuntotuotantolain_ssa,
  Statutes.paatos_asuntolainojen_koron_1985,
  Statutes.paatos_rakennusten_jalleenhankinta_1985,
  Statutes.paatos_alueiden_maaraamisesta,
  Statutes.paatos_asuntotuotantolain_ssa_1984,
  Statutes.paatos_rakennusten_jalleenhankinta_1984,
  Statutes.paatos_asuntolainojen_koron_1984,
  Statutes.paatos_rakennustoiden_teettamisesta,
  Statutes.paatos_asuntotuotantolain_ssa_1983,
  Statutes.paatos_rakennusten_jalleenhankinta_1983,
  Statutes.paatos_asuntolainojen_koron_1983,
  Statutes.paatos_asuntolainojen_koron_1983_340,
  Statutes.paatos_asuntotuotantolain_ssa_1982,
  Statutes.paatos_asuntojen_energiataloudellise,
  Statutes.paatos_asuntolainojen_koron_1982,
  Statutes.paatos_rakennusten_jalleenhankinta_1982,
  Statutes.paatos_luonnonsuojelualueen_muodosta,
  Statutes.paatos_asuntolainojen_korosta,
  Statutes.paatos_niiden_virkamiesasuntojen,
  Statutes.paatos_asuntotuotantolain_ssa_1981,
  Statutes.paatos_rakennusten_jalleenhankinta_1981,
  Statutes.paatos_asuntolainojen_koron_1981,
  Statutes.paatos_ulosmittaamatta_jatettavien,
  Statutes.paatos_luonnonsuojelualueen_muodosta_1980,
  Statutes.paatos_asuntotuotantolain_ssa_1980,
  Statutes.paatos_asuntolainojen_koron_1980,
  Statutes.paatos_asuntojen_energiataloudellise_1980,
  Statutes.paatos_asuntolainojen_korosta_1980,
  Statutes.paatos_ulosmittaamatta_jatettavien_1979,
  Statutes.paatos_asuntoaluehankinnan_korkotuki_1979,
  Statutes.paatos_asuntolainojen_koron_1979,
  Statutes.paatos_asuntolainojen_korosta_1979,
  Statutes.paatos_asuntolainojen_korosta_1978,
  Statutes.paatos_rakennusurakkasopimuksissa_ka_1978,
  Statutes.paatos_ulosmittaamatta_jatettavien_1978,
  Statutes.paatos_asuntoaluehankinnan_korkotuki_1978,
  Statutes.paatos_asuntolainojen_koron_1978,
  Statutes.paatos_asuntolainojen_korosta_1977,
  Statutes.paatos_ulosmittaamatta_jatettavien_1977,
  Statutes.paatos_asuntoaluehankinnan_korkotuki_1977,
  Statutes.paatos_asuntolainojen_koron_1977,
  Statutes.paatos_niiden_virkamiesasuntojen_1976,
  Statutes.paatos_ulosmittaamatta_jatettavien_1976,
  Statutes.paatos_norjan_ruotsin,
  Statutes.paatos_asuntolainojen_koron_1975,
  Statutes.paatos_ulosmittaamatta_jatettavien_1974,
  Statutes.paatos_asuntolainojen_koron_1974,
  Statutes.paatos_asuntolainojen_koron_1974_922,
  Statutes.paatos_asuntolainojen_koron_1973,
  Statutes.paatos_vesiensuojeluavustuksen_myont,
  Statutes.paatos_asuntoaluehankinnan_korkotuki_1973
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (153 statutes). -/
def ymparistoministerioVuosikirjaStatutes : List StatuteId :=
  ymparistoministerioVuosikirjaStatutesPart1 ++ ymparistoministerioVuosikirjaStatutesPart2

private theorem ymparistoministerioVuosikirjaStatutes_length : ymparistoministerioVuosikirjaStatutes.length = 153 := by
  simp only [ymparistoministerioVuosikirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force dates for flagship YM housing & environment decisions:
    - Housing Allowance Determination Bases Decision (1247/1999): 1.1.2000
    - Golden Eagle Reindeer-Damage Compensation Decision (374/1999): 1.4.1999
    - International Waste Shipments National Plan Decision (495/1998): 1.8.1998
    - Shooting Range Noise Guidelines Decision (53/1997): 1.3.1997 -/
inductive YMVuosikirjaInstrument where
  | housingAllowanceBases1999
  | goldenEagleDamage1999
  | wasteShipmentsPlan1998
  | shootingRangeNoise1997
  deriving DecidableEq, Repr

def ymVuosikirjaStatute : YMVuosikirjaInstrument → StatuteId
  | .housingAllowanceBases1999 => Statutes.asumistuen_maaraytymisperusteista
  | .goldenEagleDamage1999 => Statutes.ymparistoministerion_paatos_maakotki
  | .wasteShipmentsPlan1998 => Statutes.jatteiden_kansainvalisia_siirtoja
  | .shootingRangeNoise1997 => Statutes.ampumaratojen_aiheuttaman_melutason

def ymVuosikirjaEntryDate : YMVuosikirjaInstrument → Date
  | .housingAllowanceBases1999 => { year := 2000, month := 1, day := 1 }
  | .goldenEagleDamage1999 => { year := 1999, month := 4, day := 1 }
  | .wasteShipmentsPlan1998 => { year := 1998, month := 8, day := 1 }
  | .shootingRangeNoise1997 => { year := 1997, month := 3, day := 1 }

def isYMVuosikirjaInForceOn (inst : YMVuosikirjaInstrument) (d : Date) : Bool :=
  decide (ymVuosikirjaEntryDate inst ≤ d)

theorem ym_vuosikirja_rules_and_registry :
    ymparistoministerioVuosikirjaStatutes.length = 153 ∧
    (ymVuosikirjaStatute .goldenEagleDamage1999).rank = .ministryDecree ∧
    isYMVuosikirjaInForceOn .shootingRangeNoise1997 { year := 1997, month := 3, day := 1 } = true ∧
    isYMVuosikirjaInForceOn .housingAllowanceBases1999 { year := 1999, month := 12, day := 31 } = false := by
  exact ⟨ymparistoministerioVuosikirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Annals.YmparistoministerioVuosikirja
