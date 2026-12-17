import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of Justice Consolidated Index & Treaties Expansion (16 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 16 live consolidated statutes):
- Laki eräiden tuloverotusta koskevien Guernseyn kanssa tehtyjen sopimusten muuttamista koskevista pöytäkirjoista (219/2022): `/akn/fi/act/statute-consolidated/2022/219/fin@`
- Laki eräiden tuloverotusta koskevien Mansaaren kanssa tehtyjen sopimusten muuttamista koskevista pöytäkirjoista (220/2022): `/akn/fi/act/statute-consolidated/2022/220/fin@`
- Tasavallan presidentin asetus Ahvenanmaalla suoritetuista ammattikorkeakoulututkinnoista (977/2021): `/akn/fi/act/statute-consolidated/2021/977/fin@`
- Laki vuoden 2021 kuntavaalien siirtämisestä (256/2021): `/akn/fi/act/statute-consolidated/2021/256/fin@`
- Valtioneuvoston asetus viranomaisten asiakirjojen julkisuudesta tehdystä Euroopan neuvoston yleissopimuksesta (822/2020): `/akn/fi/act/statute-consolidated/2020/822/fin@`
- Laki viranomaisten asiakirjojen julkisuudesta tehdyn Euroopan neuvoston yleissopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (16/2015): `/akn/fi/act/statute-consolidated/2015/16/fin@`
- Laki keskinäistä oikeusapua rikosasioissa koskevan eurooppalaisen yleissopimuksen toisen lisäpöytäkirjan lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta ja lisäpöytäkirjan soveltamisesta (300/2014): `/akn/fi/act/statute-consolidated/2014/300/fin@20150757`
- Valtioneuvoston asetus kansainvälisen korruptionvastaisen akatemian perustamisesta kansainväliseksi järjestöksi tehdyn sopimuksen voimaansaattamisesta ja sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (665/2014): `/akn/fi/act/statute-consolidated/2014/665/fin@`
-/

namespace FinnishLaw.Archive.OikeusministerioArkisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (16 statutes). -/
def oikeusministerioArkistoStatutes : List StatuteId := [
  Statutes.tuloverotusta_koskevien_guernseyn_2022,
  Statutes.tuloverotusta_koskevien_mansaaren_2022,
  Statutes.ahvenanmaalla_suoritetuista_ammattik,
  Statutes.vuoden_kuntavaalien_siirtamisesta,
  Statutes.viranomaisten_asiakirjojen_julkisuud,
  Statutes.viranomaisten_asiakirjojen_julkisuud_2015,
  Statutes.keskinaista_oikeusapua_rikosasioissa_2014,
  Statutes.kansainvalisen_korruptionvastaisen_a,
  Statutes.keskinaisesta_oikeusavusta_rikosasio_2013,
  Statutes.rikoksen_johdosta_tapahtuvasta_2013,
  Statutes.kansainvalisen_korruptionvastaisen_a_2013,
  Statutes.rikoksen_johdosta_tapahtuvasta_2013_350,
  Statutes.lasten_adoptiosta_tehdyn_2012,
  Statutes.rikoksen_johdosta_tapahtuvaa_2012,
  Statutes.yksiloiden_suojelusta_henkilotietoje,
  Statutes.kiinan_kansantasavallan_hongkongin
]

/-- Authoritative Finlex entry-into-force dates for flagship Ministry of Justice instruments
    in this module:
    - Laki vuoden 2021 kuntavaalien siirtämisestä (256/2021): 29.3.2021
    - Council of Europe Convention on Access to Official Documents Decree (822/2020): 1.12.2020
    - Tasavallan presidentin asetus Ahvenanmaalla suoritetuista AMK-tutkinnoista (977/2021): 1.12.2021
    - Guernsey Tax Protocol Act (219/2022): 27.5.2023 -/
inductive JusticeArchiveInstrument where
  | municipalElectionPostponement2021
  | coeAccessOfficialDocs2020
  | alandPolytechnicDegrees2021
  | guernseyTaxProtocol2022
  deriving DecidableEq, Repr

def justiceArchiveStatute : JusticeArchiveInstrument → StatuteId
  | .municipalElectionPostponement2021 => Statutes.vuoden_kuntavaalien_siirtamisesta
  | .coeAccessOfficialDocs2020 => Statutes.viranomaisten_asiakirjojen_julkisuud
  | .alandPolytechnicDegrees2021 => Statutes.ahvenanmaalla_suoritetuista_ammattik
  | .guernseyTaxProtocol2022 => Statutes.tuloverotusta_koskevien_guernseyn_2022

def justiceArchiveEntryDate : JusticeArchiveInstrument → Date
  | .municipalElectionPostponement2021 => { year := 2021, month := 3, day := 29 }
  | .coeAccessOfficialDocs2020 => { year := 2020, month := 12, day := 1 }
  | .alandPolytechnicDegrees2021 => { year := 2021, month := 12, day := 1 }
  | .guernseyTaxProtocol2022 => { year := 2023, month := 5, day := 27 }

def isJusticeArchiveInForceOn (inst : JusticeArchiveInstrument) (d : Date) : Bool :=
  decide (justiceArchiveEntryDate inst ≤ d)

theorem oikeusministerio_arkisto_rules_and_registry :
    oikeusministerioArkistoStatutes.length = 16 ∧
    (justiceArchiveStatute .municipalElectionPostponement2021).rank = .actOfParliament ∧
    isJusticeArchiveInForceOn .municipalElectionPostponement2021 { year := 2021, month := 3, day := 29 } = true ∧
    isJusticeArchiveInForceOn .municipalElectionPostponement2021 { year := 2021, month := 3, day := 28 } = false ∧
    isJusticeArchiveInForceOn .coeAccessOfficialDocs2020 { year := 2021, month := 1, day := 1 } = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Archive.OikeusministerioArkisto
