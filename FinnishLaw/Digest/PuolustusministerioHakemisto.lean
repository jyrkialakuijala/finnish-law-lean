import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of Defence Historical Digest Expansion (27 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 27 live consolidated statutes):
- Laki sotilasvammalain soveltamisalan laajentamisesta (390/1956): `/akn/fi/act/statute-consolidated/1956/390/fin@19871013`
- Asetus sotilasvammalain soveltamisalan laajentamisesta annetun lain täytäntöönpanosta (417/1956): `/akn/fi/act/statute-consolidated/1956/417/fin@`
- Laki valtioneuvoston oikeuttamisesta myymään eräs puolustuslaitoksen hallinnassa Helsingin kaupungissa oleva maa-alue (595/1955): `/akn/fi/act/statute-consolidated/1955/595/fin@`
- Laki Puolustusministeriön teollisuussuojelu nimisellä tilillä tulo- ja menoarvion ulkopuolella olevien varojen siirtämisestä valtiovarastoon (416/1954): `/akn/fi/act/statute-consolidated/1954/416/fin@`
- Asetus Suomen ja Norjan välillä vapautumisesta asevelvollisuudesta eräissä tapauksissa 22 päivänä syyskuuta 1953 tehdyn sopimuksen voimaansaattamisesta (485/1953): `/akn/fi/act/statute-consolidated/1953/485/fin@`
- Asetus sotilasvammalain soveltamisesta eräisiin vahingoittuneisiin ja sairastuneisiin sekä heidän omaisiinsa annetun lain täytäntöönpanosta (292/1953): `/akn/fi/act/statute-consolidated/1953/292/fin@`
- Asetus eräiden puolustuslaitoksen viran tai toimen haltijain oikeudesta eläkkeeseen (465/1952): `/akn/fi/act/statute-consolidated/1952/465/fin@`
- Asetus eräiden puolustusministeriön ja sen alaisen hallinnonhaaran viran ja pysyväisen toimen haltijain siirtämisestä toiseen virkaan tai pysyväiseen toimeen (360/1952): `/akn/fi/act/statute-consolidated/1952/360/fin@`
-/

namespace FinnishLaw.Digest.PuolustusministerioHakemisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (27 statutes). -/
def puolustusministerioHakemistoStatutes : List StatuteId := [
  Statutes.sotilasvammalain_soveltamisalan_laaj,
  Statutes.sotilasvammalain_soveltamisalan_laaj_1956,
  Statutes.valtioneuvoston_oikeuttamisesta_myym_1955,
  Statutes.puolustusministerion_teollisuussuoje,
  Statutes.norjan_valilla_vapautumisesta,
  Statutes.sotilasvammalain_vahingoittuneisiin,
  Statutes.puolustuslaitoksen_viran_toimen,
  Statutes.puolustusministerion_sen_alaisen,
  Statutes.yhdysvaltain_yhdistyneen_kuningaskun,
  Statutes.korvausasiain_siirtamisesta_puolustu,
  Statutes.asevelvollisten_vakinaiseen_palveluk,
  Statutes.yhdysvaltain_yhdistyneen_kuningaskun_1949,
  Statutes.puolustusvoimissa_suoritettavista_va,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1949,
  Statutes.asevelvollisille_annettavasta_lomast,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1948,
  Statutes.kiinteistojen_rakennusten_huoneistoj,
  Statutes.asevelvollisten_vapauttamisesta_palv,
  Statutes.asevelvollisille_annettavasta_lomast_1948,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1947,
  Statutes.yhdysvaltain_yhdistyneen_kuningaskun_1947,
  Statutes.neuvostoliiton_saksassa_olevan,
  Statutes.asevelvollisille_annettavasta_lomast_1947,
  Statutes.asevelvollisten_vapauttamisesta_vaki,
  Statutes.puolustuslaitoksen_teollisuuspiirien,
  Statutes.asevelvollisten_vakinaiseen_palveluk_1946,
  Statutes.sotavammaisten_oikeudesta_kayttaa
]

/-- Verbatim Finlex entry-into-force date for flagship PLM military-injuries statute:
    - Military Injuries Act Scope Extension Act (390/1956): 1.7.1956 -/
inductive PLMHakemistoInstrument where
  | militaryInjuriesExtension1956
  deriving DecidableEq, Repr

def plmHakemistoStatute : PLMHakemistoInstrument → StatuteId
  | .militaryInjuriesExtension1956 => Statutes.sotilasvammalain_soveltamisalan_laaj

def plmHakemistoEntryDate : PLMHakemistoInstrument → Date
  | .militaryInjuriesExtension1956 => { year := 1956, month := 7, day := 1 }

def isPLMHakemistoInForceOn (inst : PLMHakemistoInstrument) (d : Date) : Bool :=
  decide (plmHakemistoEntryDate inst ≤ d)

theorem plm_hakemisto_rules_and_registry :
    puolustusministerioHakemistoStatutes.length = 27 ∧
    (plmHakemistoStatute .militaryInjuriesExtension1956).rank = .actOfParliament ∧
    isPLMHakemistoInForceOn .militaryInjuriesExtension1956 { year := 1956, month := 7, day := 1 } = true ∧
    isPLMHakemistoInForceOn .militaryInjuriesExtension1956 { year := 1956, month := 6, day := 30 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Digest.PuolustusministerioHakemisto
