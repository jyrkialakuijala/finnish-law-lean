import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry for Foreign Affairs Decree Expansion (4 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 4 live consolidated decrees):
- Valtioneuvoston asetus kehityspoliittisesta toimikunnasta (1071/2019): `/akn/fi/act/statute-consolidated/2019/1071/fin@`
- Valtioneuvoston asetus kehitysmaihin myönnettävistä korkotukiluotoista (1253/2000): `/akn/fi/act/statute-consolidated/2000/1253/fin@`
- Valtioneuvoston asetus virallisten työntekijöiden huollettavien ansiotyöstä Suomen tasavallan hallituksen ja Amerikan yhdysvaltojen hallituksen välillä tehdystä sopimuksesta (98/2026): `/akn/fi/act/statute-consolidated/2026/98/fin@`
- Ulkoministeriön asetus eräistä kaksikäyttötuotteiden vientivalvontaan liittyvistä asiakirjoista (172/2026): `/akn/fi/act/statute-consolidated/2026/172/fin@`
-/

namespace FinnishLaw.Decrees.UlkoministerioAsetukset

open FinnishLaw.Core

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (4 decrees). -/
def ulkoministerioAsetuksetStatutes : List StatuteId := [
  Statutes.kehityspoliittisesta_toimikunnasta,
  Statutes.kehitysmaihin_myonnettavista_korkotu,
  Statutes.virallisten_tyontekijoiden_huolletta,
  Statutes.kaksikayttotuotteiden_vientivalvonta
]

/-- Valtioneuvoston asetus kehityspoliittisesta toimikunnasta (1071/2019) 4 & 6 §:
    The Development Policy Committee has at most 20 other members in addition to the Chair and
    Vice-Chair; quorum requires the Chair (or Vice-Chair) and at least half of the other members. -/
def devPolicyCommitteeSizeValid (otherMembers : Nat) : Bool :=
  decide (otherMembers ≤ 20)

def devPolicyCommitteeHasQuorum (chairOrVicePresent : Bool) (totalOther presentOther : Nat) : Bool :=
  chairOrVicePresent && decide (presentOther * 2 ≥ totalOther)

/-- Ulkoministeriön asetus kaksikäyttötuotteiden vientivalvontaan liittyvistä menettelyistä
    (172/2026) 2 §: Annual report on exports under a global export authorisation must be submitted
    to the Ministry for Foreign Affairs by the end of April (month ≤ 4) of the following year. -/
def dualUseGlobalLicenceReportTimely2026 (submissionMonth : Nat) : Bool :=
  decide (1 ≤ submissionMonth ∧ submissionMonth ≤ 4)

theorem um_asetukset_rules_and_registry :
    ulkoministerioAsetuksetStatutes.length = 4 ∧
    devPolicyCommitteeSizeValid 20 = true ∧
    devPolicyCommitteeSizeValid 21 = false ∧
    devPolicyCommitteeHasQuorum true 20 10 = true ∧
    devPolicyCommitteeHasQuorum true 20 9 = false ∧
    dualUseGlobalLicenceReportTimely2026 4 = true ∧
    dualUseGlobalLicenceReportTimely2026 5 = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Decrees.UlkoministerioAsetukset
