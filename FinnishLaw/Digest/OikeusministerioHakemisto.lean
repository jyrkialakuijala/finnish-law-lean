import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of Justice Historical Digest Expansion (53 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 53 live consolidated statutes):
- Laki vaalilautakuntien asettamisesta vuonna 1961 (223/1961): `/akn/fi/act/statute-consolidated/1961/223/fin@`
- Asetus lainsäädäntöosaston päällikön viran sekä puhtaaksikirjoittajan toimen perustamisesta oikeusministeriöön (291/1960): `/akn/fi/act/statute-consolidated/1960/291/fin@`
- Asetus kahden oikeusneuvoksen viran perustamisesta korkeimpaan oikeuteen ja yhden hallintoneuvoksen viran perustamisesta korkeimpaan hallinto-oikeuteen (292/1960): `/akn/fi/act/statute-consolidated/1960/292/fin@`
- Asetus yhden uuden nuoremman oikeuskanslerinsihteerin viran perustamisesta oikeuskanslerinvirastoon (530/1960): `/akn/fi/act/statute-consolidated/1960/530/fin@`
- Laki vaaliluetteloista vuonna 1962 toimitettavissa valtiollisissa vaaleissa (495/1960): `/akn/fi/act/statute-consolidated/1960/495/fin@`
- Asetus Karvian varavankilan lakkauttamisesta (552/1960): `/akn/fi/act/statute-consolidated/1960/552/fin@`
- Asetus Merikosken yhteislyseon lakkauttamisesta (83/1960): `/akn/fi/act/statute-consolidated/1960/83/fin@`
- Asetus Konnunsuon keskusvankilan eräiden toimien lakkauttamisesta (438/1959): `/akn/fi/act/statute-consolidated/1959/438/fin@`
-/

namespace FinnishLaw.Digest.OikeusministerioHakemisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (53 statutes). -/
def oikeusministerioHakemistoStatutes : List StatuteId := [
  Statutes.vaalilautakuntien_asettamisesta_vuon,
  Statutes.lainsaadantoosaston_paallikon_viran,
  Statutes.kahden_oikeusneuvoksen_viran,
  Statutes.yhden_uuden_nuoremman,
  Statutes.vaaliluetteloista_vuonna_toimitettav,
  Statutes.karvian_varavankilan_lakkauttamisest,
  Statutes.merikosken_yhteislyseon_lakkauttamis,
  Statutes.konnunsuon_keskusvankilan_toimien,
  Statutes.porvoon_kihlakunnan_henkikirjoittaja,
  Statutes.parikkalan_tulliaseman_toiminnan,
  Statutes.kahden_alemman_palkkausluokan,
  Statutes.epasiveellisten_julkaisujen_valvonta,
  Statutes.kahden_nuoremman_oikeussihteerin,
  Statutes.yhden_ylemman_palkkausluokan,
  Statutes.yhden_uuden_vanhemman,
  Statutes.virkojen_lakkauttamisesta_vaasan,
  Statutes.virkojen_perustamisesta_helsingin_1957,
  Statutes.varapresidentin_viran_lakkauttamises,
  Statutes.kiinnitysrekisterista,
  Statutes.kiinteiston_rasitustodistuksista,
  Statutes.keskusrikospoliisista,
  Statutes.vankivaunuohjesaanto,
  Statutes.maasotavoimiin_kuuluvien_haavoittune,
  Statutes.maasotavoimiin_kuuluvien_haavoittune_1955,
  Statutes.kahden_nuoremman_oikeussihteerin_1955,
  Statutes.virkojen_perustamisesta_helsingin_1955,
  Statutes.virkojen_toimien_lakkauttamisesta_1954,
  Statutes.niiden_henkiloluettelojen_maksusta,
  Statutes.ylivartijan_toimen_perustamisesta,
  Statutes.kansanedustajain_vaalista_vuonna,
  Statutes.helsingin_hovioikeuden_perustamisest,
  Statutes.sisaltava_poikkeuksia_yleisten,
  Statutes.oikeudesta_postitse_saada,
  Statutes.pienoisvaalilipun_kayttamisesta_vuon,
  Statutes.oikeudesta_postitse_saada_1950,
  Statutes.niiden_henkiloluettelojen_maksusta_1950,
  Statutes.kauppakorkeakoulun_kanslerin_vaalin,
  Statutes.kouvolan_kihlakunnan_henkikirjoittaj,
  Statutes.oikeudesta_postitse_saada_1949,
  Statutes.ammattikoulun_rehtorin_kolmen,
  Statutes.jyvaskylan_saarijarven_viitasaaren,
  Statutes.ilma_alusten_vapautuksesta_1949,
  Statutes.pienoisvaalilipun_kayttamisesta_vuon_1949,
  Statutes.rikosilmoitusten_poistamisesta_rikos_1949,
  Statutes.rikosilmoitusten_poistamisesta_rikos_1949_370,
  Statutes.uusien_virkojen_perustamisesta_1949,
  Statutes.oikeudesta_postitse_saada_1948,
  Statutes.helsingin_yliopiston_oikeuslaaketiet,
  Statutes.oikeuskemian_apulaisen_oikeuskemian,
  Statutes.ulosottoviranomaisten_tehtavien_hoit,
  Statutes.niiden_henkilotietojen_maksusta,
  Statutes.poikkeuksellisesta_vaalioikeudesta_v,
  Statutes.tuusulan_kihlakunnan_henkikirjoittaj
]

/-- Verbatim Finlex entry-into-force dates for flagship Ministry of Justice instruments:
    - Mortgage Register Decree (Asetus kiinnitysrekisteristä, 37/1955): 1.1.1956
    - Real Estate Encumbrance Certificates Decree (36/1955): 1.1.1956
    - Public Documents Secrecy Exceptions Decree (650/1951): 1.1.1952 -/
inductive JusticeHakemistoInstrument where
  | mortgageRegister1955
  | encumbranceCerts1955
  | publicDocsSecrecy1951
  deriving DecidableEq, Repr

def justiceHakemistoStatute : JusticeHakemistoInstrument → StatuteId
  | .mortgageRegister1955 => Statutes.kiinnitysrekisterista
  | .encumbranceCerts1955 => Statutes.kiinteiston_rasitustodistuksista
  | .publicDocsSecrecy1951 => Statutes.sisaltava_poikkeuksia_yleisten

def justiceHakemistoEntryDate : JusticeHakemistoInstrument → Date
  | .mortgageRegister1955 => { year := 1956, month := 1, day := 1 }
  | .encumbranceCerts1955 => { year := 1956, month := 1, day := 1 }
  | .publicDocsSecrecy1951 => { year := 1952, month := 1, day := 1 }

def isJusticeHakemistoInForceOn (inst : JusticeHakemistoInstrument) (d : Date) : Bool :=
  decide (justiceHakemistoEntryDate inst ≤ d)

theorem oikeusministerio_hakemisto_rules_and_registry :
    oikeusministerioHakemistoStatutes.length = 53 ∧
    (justiceHakemistoStatute .publicDocsSecrecy1951).sdkNumber = "650" ∧
    isJusticeHakemistoInForceOn .mortgageRegister1955 { year := 1956, month := 1, day := 1 } = true ∧
    isJusticeHakemistoInForceOn .publicDocsSecrecy1951 { year := 1951, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Digest.OikeusministerioHakemisto
