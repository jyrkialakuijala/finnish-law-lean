import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of Economic Affairs & Employment Consolidated Index Expansion (44 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 44 live consolidated statutes):
- Valtioneuvoston asetus yhdistetystä patenttituomioistuimesta tehdystä sopimuksesta (631/2023): `/akn/fi/act/statute-consolidated/2023/631/fin@`
- Valtioneuvoston asetus yhteisvastuutoimenpiteistä kaasun toimitusvarmuuden turvaamiseksi Viron kanssa tehdystä sopimuksesta (1003/2023): `/akn/fi/act/statute-consolidated/2023/1003/fin@`
- Valtioneuvoston asetus työlomajärjestelyä koskevasta Japanin kanssa tehdystä sopimuksesta (906/2023): `/akn/fi/act/statute-consolidated/2023/906/fin@`
- Työ- ja elinkeinoministeriön asetus sähkökaupassa ja sähköntoimitusten selvityksessä noudatettavasta tiedonvaihdosta (839/2021): `/akn/fi/act/statute-consolidated/2021/839/fin@20260748`
- Valtioneuvoston asetus vahingonkorvausvastuusta ydinvoiman alalla Pariisissa 29 päivänä heinäkuuta 1960 tehtyä yleissopimusta täydentävää, Brysselissä 31 päivänä tammikuuta 1963 tehtyä lisäyleissopimusta muuttavasta, Pariisissa 12 päivänä helmikuuta 2004 tehdystä pöytäkirjasta (1323/2021): `/akn/fi/act/statute-consolidated/2021/1323/fin@`
- Valtioneuvoston asetus ulkomaalaisten työntekijöiden ja yrittäjien työehto- ja lupavalvonta-asioiden neuvottelukunnasta (862/2021): `/akn/fi/act/statute-consolidated/2021/862/fin@`
- Valtioneuvoston asetus vahingonkorvausvastuusta ydinvoiman alalla Pariisissa 29 päivänä heinäkuuta 1960 tehtyä yleissopimusta muuttavasta, Pariisissa 12 päivänä helmikuuta 2004 tehdystä pöytäkirjasta (1322/2021): `/akn/fi/act/statute-consolidated/2021/1322/fin@`
- Valtioneuvoston asetus kirjanpitolautakunnan hyvinvointialue- ja kuntajaostosta (1186/2021): `/akn/fi/act/statute-consolidated/2021/1186/fin@`
-/

namespace FinnishLaw.Archive.TyoJaElinkeinoministerioArkisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (44 statutes). -/
def tyoJaElinkeinoministerioArkistoStatutes : List StatuteId := [
  Statutes.yhdistetysta_patenttituomioistuimest,
  Statutes.yhteisvastuutoimenpiteista_kaasun_to_2023,
  Statutes.tyolomajarjestelya_japanin_kanssa_2023,
  Statutes.sahkokaupassa_sahkontoimitusten_selv_2021,
  Statutes.vahingonkorvausvastuusta_ydinvoiman,
  Statutes.ulkomaalaisten_tyontekijoiden_yritta,
  Statutes.vahingonkorvausvastuusta_ydinvoiman_2021,
  Statutes.kirjanpitolautakunnan_hyvinvointialu,
  Statutes.merityota_koskevan_yleissopimuksen_2020,
  Statutes.merityota_koskevan_yleissopimuksen_2020_434,
  Statutes.alueellisesta_kuljetustuesta_vuosina_2020,
  Statutes.yhdistyneiden_kansakuntien_hankepalv_2019,
  Statutes.tavaramerkkioikeudesta_tehdysta_sing,
  Statutes.tavaramerkkioikeudesta_tehdysta_sing_2019,
  Statutes.alueellisesta_kuljetustuesta_vuosina_2018,
  Statutes.merityota_koskevan_yleissopimuksen_2018,
  Statutes.avaruuteen_lahetettyjen_esineiden_2018,
  Statutes.merityota_koskevan_yleissopimuksen_2018_447,
  Statutes.jalometallituotteiden_tarkastuksesta_2018,
  Statutes.yhteistyosta_ydinenergian_rauhanomai_2017,
  Statutes.merityota_koskevan_vuoden_2017,
  Statutes.pakollista_tyota_koskevaan,
  Statutes.yhteistyosta_ydinenergian_rauhanomai_2017_216,
  Statutes.ulkoasiainministerion_etelaisen_afri,
  Statutes.tyontekijoiden_lahettamisesta_lain,
  Statutes.yhdistetysta_patenttituomioistuimest_2016,
  Statutes.merityota_koskevan_vuoden_2016,
  Statutes.pakollista_tyota_koskevaan_2016,
  Statutes.pohjoiskalotin_koulutussaatiosta_nor_2016,
  Statutes.kohdekatselmusten_raportoinnista,
  Statutes.kotitaloustyontekijoiden_ihmisarvois,
  Statutes.kansainvalisen_tyojarjeston_perussaa,
  Statutes.matkailun_edistamiskeskuksen_toiminn,
  Statutes.kotitaloustyontekijoiden_ihmisarvois_2014,
  Statutes.yhteistyosta_ydinenergian_rauhanomai_2014,
  Statutes.alueellisesta_kuljetustuesta_vuosina_2014,
  Statutes.yhteistyosta_ydinenergian_rauhanomai_2014_934,
  Statutes.kuluttajatutkimuskeskuksen_toiminnan,
  Statutes.kantaverkonhaltijan_jarjestelmavastu,
  Statutes.venajan_valilla_tasavallan,
  Statutes.yhteisesta_hankintamenettelysta_yhte,
  Statutes.yhteisesta_hankintamenettelysta_huut,
  Statutes.yhteisesta_hankintamenettelysta_yhte_2012,
  Statutes.yhteisesta_hankintamenettelysta_huut_2012
]

/-- Authoritative Finlex entry-into-force dates for flagship TEM instruments in this module:
    - Unified Patent Court (UPC) Agreement Decree (631/2023): 1.6.2023
    - Finland–Estonia Gas Supply Solidarity Decree (1003/2023): 9.11.2023
    - Finland–Japan Working Holiday Decree (906/2023): 1.8.2023
    - Electricity Market Data Exchange Decree (839/2021): 21.2.2022
    - Paris/Brussels Nuclear Liability Protocol Decree (1323/2021): 1.1.2022 -/
inductive TEMArchiveInstrument where
  | unifiedPatentCourt2023
  | estoniaGasSolidarity2023
  | japanWorkingHoliday2023
  | electricityDataExchange2021
  | parisNuclearProtocol2021
  deriving DecidableEq, Repr

def temArchiveStatute : TEMArchiveInstrument → StatuteId
  | .unifiedPatentCourt2023 => Statutes.yhdistetysta_patenttituomioistuimest
  | .estoniaGasSolidarity2023 => Statutes.yhteisvastuutoimenpiteista_kaasun_to_2023
  | .japanWorkingHoliday2023 => Statutes.tyolomajarjestelya_japanin_kanssa_2023
  | .electricityDataExchange2021 => Statutes.sahkokaupassa_sahkontoimitusten_selv_2021
  | .parisNuclearProtocol2021 => Statutes.vahingonkorvausvastuusta_ydinvoiman

def temArchiveEntryDate : TEMArchiveInstrument → Date
  | .unifiedPatentCourt2023 => { year := 2023, month := 6, day := 1 }
  | .estoniaGasSolidarity2023 => { year := 2023, month := 11, day := 9 }
  | .japanWorkingHoliday2023 => { year := 2023, month := 8, day := 1 }
  | .electricityDataExchange2021 => { year := 2022, month := 2, day := 21 }
  | .parisNuclearProtocol2021 => { year := 2022, month := 1, day := 1 }

def isTEMArchiveInForceOn (inst : TEMArchiveInstrument) (d : Date) : Bool :=
  decide (temArchiveEntryDate inst ≤ d)

theorem tem_arkisto_rules_and_registry :
    tyoJaElinkeinoministerioArkistoStatutes.length = 44 ∧
    (temArchiveStatute .unifiedPatentCourt2023).sdkNumber = "631" ∧
    isTEMArchiveInForceOn .unifiedPatentCourt2023 { year := 2023, month := 6, day := 1 } = true ∧
    isTEMArchiveInForceOn .unifiedPatentCourt2023 { year := 2023, month := 5, day := 31 } = false ∧
    isTEMArchiveInForceOn .estoniaGasSolidarity2023 { year := 2023, month := 11, day := 9 } = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Archive.TyoJaElinkeinoministerioArkisto
