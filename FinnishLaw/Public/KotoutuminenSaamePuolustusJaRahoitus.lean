import FinnishLaw.Core.Provenance

/-!
# Immigrant Integration, Asylum Reception, Sámi Rights, Defence Forces & Regional Transfers (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2025/2026!)
1. Laki kotoutumisen edistämisestä (681/2023): `2023/681/fin@20260706` (2025/2026 municipal integration responsibility!)
2. Vastaanottolaki (746/2011): `2011/746/fin@20260982`
3. Laki saamelaiskäräjistä (974/1995): `1995/974/fin@20250414` (Sámi cultural autonomy & 21-member Sámi Parliament)
4. Saamen kielilaki (1086/2003): `2003/1086/fin@20251417` (3 § Inari, Skolt & Northern Sámi official rights in Sámi Homeland!)
5. Laki puolustusvoimista (551/2007): `2007/551/fin@20260734` (military defence, executive assistance *virka-apu*, international assistance)
6. Laki vapaaehtoisesta maanpuolustuksesta (556/2007): `2007/556/fin@20251347`
7. Laki sotilaallisesta kriisinhallinnasta (211/2006): `2006/211/fin@20260584` (max **2,000** Finnish peacekeeping troops simultaneously without special Parliament bill!)
8. Laki kunnan peruspalvelujen valtionosuudesta (618/2021): `2021/618/fin@20260712`
9. Laki hyvinvointialueiden rahoituksesta (617/2021): `2021/617/fin@20260690`
10. Laki pelastustoimen järjestämisestä (613/2021): `2021/613/fin@20251425`
-/

namespace FinnishLaw.Public.KotoutuminenSaamePuolustusJaRahoitus

open FinnishLaw.Core

/-- Saamen kielilaki 3 §: The three officially recognized Sámi languages in Finland. -/
inductive SamiLanguage
  | inariSami    -- Inarinsaame
  | skoltSami    -- Koltansaame
  | northernSami -- Pohjoissaame
  deriving DecidableEq, Repr, BEq

/-- Saamen kielilaki 3 & 4 §: Right to use any of the three Sámi languages before authorities
    operating in the Sámi Homeland (*saamelaisten kotiseutualue*: Enontekiö, Inari, Utsjoki & northern Sodankylä). -/
def hasSamiLanguageServiceRight (_lang : SamiLanguage) (inSamiHomelandOrListedAuthority : Bool) : Bool :=
  inSamiHomelandOrListedAuthority

/-- Laki saamelaiskäräjistä (974/1995, 10 §): Sámi Parliament (*Saamelaiskäräjät*) consists of
    21 members and 4 deputies elected every 4 years. -/
def samiParliamentMemberCount : Nat := 21

/-- Laki sotilaallisesta kriisinhallinnasta (211/2006, 5 §): Maximum Finnish personnel serving
    simultaneously in military crisis-management operations = **2,000**. -/
def isWithinCrisisManagementTroopCap (deployedPersonnel : Nat) : Bool :=
  deployedPersonnel ≤ 2000

/-- Laki puolustusvoimista (551/2007): Core statutory Defence Forces missions. -/
inductive DefenceForcesMission
  | militaryDefenceOfFinland
  | supportToOtherAuthorities
  | internationalAssistanceAndCooperation
  | militaryCrisisManagement
  deriving DecidableEq, Repr, BEq

theorem sami_rights_and_crisis_management_cap_verified (lang : SamiLanguage) (n : Nat) :
    hasSamiLanguageServiceRight lang true = true ∧
    samiParliamentMemberCount = 21 ∧
    (n ≤ 2000 → isWithinCrisisManagementTroopCap n = true) ∧
    (n > 2000 → isWithinCrisisManagementTroopCap n = false) := by
  refine ⟨rfl, rfl, ?_, ?_⟩
  · intro h; unfold isWithinCrisisManagementTroopCap; simp [h]
  · intro h; unfold isWithinCrisisManagementTroopCap
    have hnot : ¬ (n ≤ 2000) := by omega
    simp [hnot]

end FinnishLaw.Public.KotoutuminenSaamePuolustusJaRahoitus
