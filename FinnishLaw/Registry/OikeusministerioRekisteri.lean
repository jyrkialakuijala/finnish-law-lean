import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of Justice Historical Registry Expansion (30 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 30 live consolidated statutes):
- Asetus yleisestä oikeusaputoiminnasta (651/1973): `/akn/fi/act/statute-consolidated/1973/651/fin@19910377`
- Asetus terveyden- ja sairaanhoidon hallinnosta Ahvenanmaan maakunnassa (375/1973): `/akn/fi/act/statute-consolidated/1973/375/fin@19900395`
- Asetus puolueiden toiminnan tukemiseen myönnettävistä avustuksista (27/1973): `/akn/fi/act/statute-consolidated/1973/27/fin@19891008`
- Asetus oikeuskanslerinviraston sekä oikeusministeriön hallinnonalan eräiden virkojen ja toimien perustamisesta ja lakkauttamisesta (71/1973): `/akn/fi/act/statute-consolidated/1973/71/fin@`
- Asetus sopimuspalkkaisen ylitarkastajan viran perustamisesta oikeusministeriöön (541/1973): `/akn/fi/act/statute-consolidated/1973/541/fin@`
- Asetus valitusoikeuden kieltämisestä vuoden 1918 sodan johdosta vankileirissä tai vankilassa olleille suoritettavaa korvausta koskevista sosiaalihallituksen päätöksistä (185/1973): `/akn/fi/act/statute-consolidated/1973/185/fin@`
- Asetus oikeuskanslerinviraston sekä oikeusministeriön hallinnonalan eräiden virkojen ja toimien perustamisesta (77/1972): `/akn/fi/act/statute-consolidated/1972/77/fin@`
- Asetus eräiden rikosilmoitusten poistamisesta rikosrekisteristä (214/1972): `/akn/fi/act/statute-consolidated/1972/214/fin@`
-/

namespace FinnishLaw.Registry.OikeusministerioRekisteri

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (30 statutes). -/
def oikeusministerioRekisteriStatutes : List StatuteId := [
  Statutes.yleisesta_oikeusaputoiminnasta,
  Statutes.terveyden_sairaanhoidon_hallinnosta,
  Statutes.puolueiden_toiminnan_tukemiseen,
  Statutes.oikeuskanslerinviraston_oikeusminist_1973,
  Statutes.sopimuspalkkaisen_ylitarkastajan_vir,
  Statutes.valitusoikeuden_kieltamisesta_vuoden_1973,
  Statutes.oikeuskanslerinviraston_oikeusminist_1972,
  Statutes.rikosilmoitusten_poistamisesta_rikos,
  Statutes.merilain_ssa_tarkoitettujen,
  Statutes.liikevaihtovero_oikeudesta,
  Statutes.oikeuskanslerinviraston_oikeusminist_1971,
  Statutes.oikeusministerion_hallinnonalan_virk_1971,
  Statutes.vaalien_tuloksen_vahvistamisen,
  Statutes.huoltoa_hoitoa_koskevan_1970_821,
  Statutes.oikeusministerion_hallinnonalan_virk_1969,
  Statutes.valtioneuvoston_oikeuttamisesta_luov_1969,
  Statutes.virkojen_perustamisesta_lakkauttamis_1969,
  Statutes.vanhemman_hallitussihteerin_viran_1969,
  Statutes.kunnallisvaalien_vaaliluettelon_pohj,
  Statutes.valtiottomien_henkiloiden_oikeusasem,
  Statutes.kastelholman_varavankilan_lakkauttam,
  Statutes.vanhemman_oikeuskanslerinsihteerin_v,
  Statutes.virkojen_perustamisesta_helsingin_1966,
  Statutes.espoon_kihlakunnan_henkikirjoittajan,
  Statutes.oikeusministerion_vanhemman_hallitus,
  Statutes.mikkelin_laaninvankilan_alaisen,
  Statutes.muiden_pohjoismaiden_valisesta_1963_600,
  Statutes.yleismaailmallisen_tekijanoikeussopi,
  Statutes.virkojen_toimien_perustamisesta_1963,
  Statutes.ulkomaisten_valitystuomioiden_tunnus
]

/-- Verbatim Finlex entry-into-force dates for flagship Ministry of Justice instruments:
    - General Legal Aid Decree (651/1973): 1.9.1973
    - Maritime Code 252 & 254 § Fees Decree (807/1971): 1.1.1992 -/
inductive JusticeRekisteriInstrument where
  | generalLegalAid1973
  | maritimeCodeFees1971
  deriving DecidableEq, Repr

def justiceRekisteriStatute : JusticeRekisteriInstrument → StatuteId
  | .generalLegalAid1973 => Statutes.yleisesta_oikeusaputoiminnasta
  | .maritimeCodeFees1971 => Statutes.merilain_ssa_tarkoitettujen

def justiceRekisteriEntryDate : JusticeRekisteriInstrument → Date
  | .generalLegalAid1973 => { year := 1973, month := 9, day := 1 }
  | .maritimeCodeFees1971 => { year := 1992, month := 1, day := 1 }

def isJusticeRekisteriInForceOn (inst : JusticeRekisteriInstrument) (d : Date) : Bool :=
  decide (justiceRekisteriEntryDate inst ≤ d)

theorem oikeusministerio_rekisteri_rules_and_registry :
    oikeusministerioRekisteriStatutes.length = 30 ∧
    (justiceRekisteriStatute .generalLegalAid1973).sdkNumber = "651" ∧
    isJusticeRekisteriInForceOn .generalLegalAid1973 { year := 1973, month := 9, day := 1 } = true ∧
    isJusticeRekisteriInForceOn .generalLegalAid1973 { year := 1973, month := 8, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Registry.OikeusministerioRekisteri
