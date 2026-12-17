import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of the Interior Consolidated Index & Rescue Treaties Expansion (19 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 19 live consolidated statutes):
- Sisäministeriön ilmoitus sisäministeriön asetuksesta Veikkaus Oy:n rahapelien pelisäännöistä (372/2021): `/akn/fi/act/statute-consolidated/2021/372/fin@`
- Sisäministeriön ilmoitus sisäministeriön asetuksesta Veikkaus Oy:n rahapelien pelisäännöistä (1038/2017): `/akn/fi/act/statute-consolidated/2017/1038/fin@`
- Valtioneuvoston asetus yhteistyöstä onnettomuuksien ehkäisemisen, niihin varautumisen ja pelastustoiminnan alalla Viron kanssa tehdyn sopimuksen voimaansaattamisesta sekä sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (436/2015): `/akn/fi/act/statute-consolidated/2015/436/fin@`
- Valtioneuvoston asetus Suomen ja Uuden-Seelannin välisen työlomajärjestelmää koskevan järjestelyn voimaansaattamisesta sekä sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (821/2015): `/akn/fi/act/statute-consolidated/2015/821/fin@`
- Valtioneuvoston asetus Hallinnon tietotekniikkakeskuksen eräiden tehtävien siirtämisestä sisäministeriön hallinnonalan muihin virastoihin (1523/2015): `/akn/fi/act/statute-consolidated/2015/1523/fin@`
- Laki yhteistyöstä onnettomuuksien ehkäisemisen, niihin varautumisen ja pelastustoiminnan alalla Viron kanssa tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (902/2014): `/akn/fi/act/statute-consolidated/2014/902/fin@`
- Laki Suomen ja Uuden-Seelannin välisen työlomajärjestelmää koskevan järjestelyn lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta (995/2014): `/akn/fi/act/statute-consolidated/2014/995/fin@`
- Valtioneuvoston asetus Euroopan yhteisön ja Venäjän federaation välillä tehdyn takaisinottoa koskevan sopimuksen toteuttamismenettelyistä Suomen tasavallan hallituksen ja Venäjän federaation hallituksen välillä tehdyn täytäntöönpanopöytäkirjan voimaansaattamisesta sekä täytäntöönpanopöytäkirjan lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (154/2013): `/akn/fi/act/statute-consolidated/2013/154/fin@`
-/

namespace FinnishLaw.Archive.SisaministerioArkisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (19 statutes). -/
def sisaministerioArkistoStatutes : List StatuteId := [
  Statutes.sisaministerion_ilmoitus_sisaministe_2021,
  Statutes.sisaministerion_ilmoitus_sisaministe_2017,
  Statutes.yhteistyosta_onnettomuuksien_ehkaise,
  Statutes.uuden_seelannin_valisen,
  Statutes.hallinnon_tietotekniikkakeskuksen_te,
  Statutes.yhteistyosta_onnettomuuksien_ehkaise_2014,
  Statutes.uuden_seelannin_valisen_2014,
  Statutes.yhteison_venajan_federaation,
  Statutes.laittomasti_maassa_oleskelevien,
  Statutes.lento_meripelastusyhteistyosta_arkti,
  Statutes.laittomasti_maassa_oleskelevien_2013,
  Statutes.yhteison_venajan_federaation_2012,
  Statutes.yhteistyon_tehostamisesta_rikollisuu,
  Statutes.yhteistyosta_onnettomuuksien_ehkaise_2012,
  Statutes.yhteistyosta_onnettomuuksien_ehkaise_2012_177,
  Statutes.yhteistyon_tehostamisesta_rikollisuu_2012,
  Statutes.pohjoismaisen_kansalaisuussopimuksen,
  Statutes.lento_meripelastusyhteistyosta_arkti_2012,
  Statutes.pohjoismaisen_kansalaisuussopimuksen_2012
]

/-- Authoritative Finlex entry-into-force dates for flagship SM rescue & security decrees:
    - Finland–Estonia Accident Prevention & Rescue Cooperation Decree (436/2015): 10.5.2015
    - Finland–New Zealand Working Holiday Scheme Decree (821/2015): 1.7.2015
    - HALTIK Task Transfer Decree (1523/2015): 1.1.2016 -/
inductive SMArchiveInstrument where
  | estoniaRescueCoop2015
  | newZealandWorkingHoliday2015
  | haltikTaskTransfer2015
  deriving DecidableEq, Repr

def smArchiveStatute : SMArchiveInstrument → StatuteId
  | .estoniaRescueCoop2015 => Statutes.yhteistyosta_onnettomuuksien_ehkaise
  | .newZealandWorkingHoliday2015 => Statutes.uuden_seelannin_valisen
  | .haltikTaskTransfer2015 => Statutes.hallinnon_tietotekniikkakeskuksen_te

def smArchiveEntryDate : SMArchiveInstrument → Date
  | .estoniaRescueCoop2015 => { year := 2015, month := 5, day := 10 }
  | .newZealandWorkingHoliday2015 => { year := 2015, month := 7, day := 1 }
  | .haltikTaskTransfer2015 => { year := 2016, month := 1, day := 1 }

def isSMArchiveInForceOn (inst : SMArchiveInstrument) (d : Date) : Bool :=
  decide (smArchiveEntryDate inst ≤ d)

theorem sm_arkisto_rules_and_registry :
    sisaministerioArkistoStatutes.length = 19 ∧
    (smArchiveStatute .estoniaRescueCoop2015).sdkNumber = "436" ∧
    isSMArchiveInForceOn .estoniaRescueCoop2015 { year := 2015, month := 5, day := 10 } = true ∧
    isSMArchiveInForceOn .newZealandWorkingHoliday2015 { year := 2015, month := 6, day := 30 } = false ∧
    isSMArchiveInForceOn .haltikTaskTransfer2015 { year := 2016, month := 1, day := 1 } = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Archive.SisaministerioArkisto
