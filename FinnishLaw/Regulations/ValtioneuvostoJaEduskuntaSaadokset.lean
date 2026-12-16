import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Prime Minister's Office, Orders & Parliament Rules Expansion (16 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 16 live consolidated statutes):
- Valtioneuvoston asetus EU-asioiden komiteasta (373/2003): `/akn/fi/act/statute-consolidated/2003/373/fin@`
- Asetus Vapadenristin ritarikunnasta (550/1944): `/akn/fi/act/statute-consolidated/1944/550/fin@`
- Asetus Suomen Leijonan ritarikunnan perustamisesta (747/1942): `/akn/fi/act/statute-consolidated/1942/747/fin@20171019`
- Asetus eräistä kirjailijoille ja kääntäjille suoritettavista apurahoista ja avustuksista (46/1964): `/akn/fi/act/statute-consolidated/1964/46/fin@20060725`
- Asetus grillihiilien sytytysnesteistä (947/1973): `/akn/fi/act/statute-consolidated/1973/947/fin@`
- Eduskunnan kanslian ohjesääntö (1480/2015): `/akn/fi/act/statute-consolidated/2015/1480/fin@20250078`
- Eduskunnan vaalisääntö (250/2000): `/akn/fi/act/statute-consolidated/2000/250/fin@20230257`
- Eduskunnan pankkivaltuutettujen johtosääntö (252/2000): `/akn/fi/act/statute-consolidated/2000/252/fin@20200151`
-/

namespace FinnishLaw.Regulations.ValtioneuvostoJaEduskuntaSaadokset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (16 statutes). -/
def valtioneuvostoJaEduskuntaSaadoksetStatutes : List StatuteId := [
  Statutes.eu_asioiden_komiteasta,
  Statutes.vapadenristin_ritarikunnasta,
  Statutes.leijonan_ritarikunnan_perustamisesta,
  Statutes.kirjailijoille_kaantajille_suoritett,
  Statutes.grillihiilien_sytytysnesteista,
  Statutes.eduskunnan_kanslian_ohjesaanto,
  Statutes.eduskunnan_vaalisaanto,
  Statutes.eduskunnan_pankkivaltuutettujen_joht,
  Statutes.valtioneuvoston_kanslian_valtioneuvo,
  Statutes.hallituksen_vuosikertomuksesta,
  Statutes.kesaajasta,
  Statutes.vajaakuntoisten_tyohonsijoituksen_tu,
  Statutes.viljan_viljatuotteiden_maahantuonnis,
  Statutes.pankin_paatos_setelien,
  Statutes.liikenneministerion_paatos_kuljetusm,
  Statutes.kuntien_kunnanosien_maaraamisesta
]

/-- Valtioneuvoston asetus EU-asioiden komiteasta (373/2003) 3 §:
    The Committee for EU Affairs is appointed for at most 3 years and has at most 17 members. -/
def euAffairsCommitteeValid (termYears members : Nat) : Bool :=
  decide (termYears ≤ 3 ∧ members ≤ 17)

/-- Asetus eräistä kirjailijoille ja kääntäjille suoritettavista apurahoista ja avustuksista
    (46/1964) 3 §: Authors & Translators Grant Board has Chair, Vice-Chair, and 7 other members
    (9 total), appointed for 3 years. -/
def authorsTranslatorsGrantBoardTotalMembers : Nat := 9
def authorsTranslatorsGrantBoardTermYears : Nat := 3

theorem vnk_saadokset_rules_and_registry :
    valtioneuvostoJaEduskuntaSaadoksetStatutes.length = 16 ∧
    euAffairsCommitteeValid 3 17 = true ∧
    euAffairsCommitteeValid 3 18 = false ∧
    euAffairsCommitteeValid 4 17 = false ∧
    authorsTranslatorsGrantBoardTotalMembers = 9 ∧
    authorsTranslatorsGrantBoardTermYears = 3 := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Regulations.ValtioneuvostoJaEduskuntaSaadokset
