import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of Transport & Communications Statute-Book Expansion (43 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 43 live consolidated statutes):
- Asetus Valtion Korjaamosta (437/1994): `/akn/fi/act/statute-consolidated/1994/437/fin@`
- Asetus eräiden Suomen liittymisestä Euroopan unioniin tehtyyn sopimukseen liittyvien liikenneministeriön hallinnonalaan kuuluvien lakien voimaantulosta (1588/1994): `/akn/fi/act/statute-consolidated/1994/1588/fin@`
- Asetus liikenneturvallisuusalan ansiomitalista (445/1992): `/akn/fi/act/statute-consolidated/1992/445/fin@20030972`
- Asetus liikenneministeriön eräiden virkojen perustamisesta ja lakkauttamisesta (63/1992): `/akn/fi/act/statute-consolidated/1992/63/fin@`
- Asetus erään viran siirtämisestä liikenneministeriön hallinnonalalla (53/1992): `/akn/fi/act/statute-consolidated/1992/53/fin@`
- Asetus autorekisterikeskuksesta (2/1991): `/akn/fi/act/statute-consolidated/1991/2/fin@`
- Asetus Ilmailulaitoksen palveluksessa olevan henkilön käyttämisestä lentoliikenteen turvaamistoimenpiteiden suorittamiseen (1004/1991): `/akn/fi/act/statute-consolidated/1991/1004/fin@`
- Asetus Ilmailulaitoksesta (1124/1990): `/akn/fi/act/statute-consolidated/1990/1124/fin@20000567`
-/

namespace FinnishLaw.StatuteBook.LiikenneJaViestintaministerioLakikirja

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (43 statutes). -/
def liikenneJaViestintaministerioLakikirjaStatutes : List StatuteId := [
  Statutes.korjaamosta,
  Statutes.liittymisesta_unioniin_tehtyyn_1994_1588,
  Statutes.liikenneturvallisuusalan_ansiomitali,
  Statutes.liikenneministerion_virkojen_perusta,
  Statutes.eraan_viran_siirtamisesta_1992,
  Statutes.autorekisterikeskuksesta,
  Statutes.ilmailulaitoksen_palveluksessa_oleva,
  Statutes.ilmailulaitoksesta_1990,
  Statutes.ilmailuhallinnosta_1990,
  Statutes.virkojen_lakkauttamisesta_perustamis_1990,
  Statutes.liikenneministerion_sen_hallinnonala,
  Statutes.poikkeuksista_tieliikenteen_ajo,
  Statutes.valtionrautateista,
  Statutes.posti_telelaitoksesta,
  Statutes.ilma_alusten_katsastustoiminnasta,
  Statutes.liikennoimismaksuista_lentoasemilla,
  Statutes.liikenneministerion_sen_hallinnonala_1989,
  Statutes.liikenneministerion_sen_hallinnonala_1989_123,
  Statutes.liikenneministerion_hallinnonalan_vi,
  Statutes.posti_telelaitoksen_virkojen,
  Statutes.valtionrautateiden_eraan_peruspalkka,
  Statutes.posti_telelaitoksen_virkojen_1989,
  Statutes.merenkulkulaitoksen_virkojen_perusta,
  Statutes.liikenneministerion_hallinnonalan_vi_1989,
  Statutes.asuinrakennusten_luovuttamisesta_rau,
  Statutes.telemaksuasetus,
  Statutes.maksuista_kotimaan_postiliikenteessa,
  Statutes.tie_vesirakennuslaitoksesta,
  Statutes.lehtien_postimaksuista,
  Statutes.liikenneministerion_sen_hallinnonala_1988,
  Statutes.liikenneministerion_sen_hallinnonala_1988_336,
  Statutes.liikenneministerion_sen_hallinnonala_1988_661,
  Statutes.liikenneministerion_hallinnonalan_vi_1988,
  Statutes.posti_telelaitoksen_virkojen_1988,
  Statutes.valtionrautateiden_virkojen_lakkautt,
  Statutes.virkajarjestelyista_1988_304,
  Statutes.virkajarjestelyista_1988_254,
  Statutes.asuinrakennusten_luovuttamisesta_rau_1988,
  Statutes.merimieskatselmusmiehille_maksettavi,
  Statutes.kaapelilahetystoiminnasta,
  Statutes.telepaatelaitteiden_tyyppihyvaksynta,
  Statutes.toimenpiteista_merenkulun_turvaamise,
  Statutes.alusten_katsastuksiin_tarkastuksiin
]

/-- Verbatim Finlex entry-into-force dates for flagship LVM transport decrees:
    - EU Accession Transport-Branch Implementation Decree (1588/1994): 1.1.1995
    - Road Safety Merit Medal Decree (445/1992): 1.6.1992
    - Vehicle Registration Centre Decree (2/1991): 15.1.1991 -/
inductive LVMLakikirjaInstrument where
  | euAccessionTransport1994
  | roadSafetyMedal1992
  | vehicleRegCentre1991
  deriving DecidableEq, Repr

def lvmLakikirjaStatute : LVMLakikirjaInstrument → StatuteId
  | .euAccessionTransport1994 => Statutes.liittymisesta_unioniin_tehtyyn_1994_1588
  | .roadSafetyMedal1992 => Statutes.liikenneturvallisuusalan_ansiomitali
  | .vehicleRegCentre1991 => Statutes.autorekisterikeskuksesta

def lvmLakikirjaEntryDate : LVMLakikirjaInstrument → Date
  | .euAccessionTransport1994 => { year := 1995, month := 1, day := 1 }
  | .roadSafetyMedal1992 => { year := 1992, month := 6, day := 1 }
  | .vehicleRegCentre1991 => { year := 1991, month := 1, day := 15 }

def isLVMLakikirjaInForceOn (inst : LVMLakikirjaInstrument) (d : Date) : Bool :=
  decide (lvmLakikirjaEntryDate inst ≤ d)

theorem lvm_lakikirja_rules_and_registry :
    liikenneJaViestintaministerioLakikirjaStatutes.length = 43 ∧
    (lvmLakikirjaStatute .euAccessionTransport1994).sdkNumber = "1588" ∧
    isLVMLakikirjaInForceOn .euAccessionTransport1994 { year := 1995, month := 1, day := 1 } = true ∧
    isLVMLakikirjaInForceOn .vehicleRegCentre1991 { year := 1991, month := 1, day := 14 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.StatuteBook.LiikenneJaViestintaministerioLakikirja
