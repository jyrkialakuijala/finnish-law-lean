import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of the Environment Orders & Environmental Treaties Expansion (31 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 31 live consolidated statutes):
- Valtioneuvoston asetus rakennuksissa käytettävien energiamuotojen kertoimien lukuarvoista (788/2017): `/akn/fi/act/statute-consolidated/2017/788/fin@`
- Valtioneuvoston asetus suhdanneluonteisista avustuksista eräiden asuinrakennusten korjauksiin (1072/2009): `/akn/fi/act/statute-consolidated/2009/1072/fin@`
- Valtioneuvoston asetus Pallas-Yllästunturin kansallispuistosta (912/2005): `/akn/fi/act/statute-consolidated/2005/912/fin@`
- Valtioneuvoston asetus vuokra-asuntojen korkotukilainalla rahoitetun osaomistusasunnon vähemmistöosuuden omistajan omistusosuuden suuruudesta (272/2004): `/akn/fi/act/statute-consolidated/2004/272/fin@`
- Valtioneuvoston asetus vuokratalolainojen ja asumisoikeustalojen lainojen vuosimaksun tarkistuksen alentamisesta (1026/2000): `/akn/fi/act/statute-consolidated/2000/1026/fin@`
- Valtioneuvoston päätös vuokratalolainojen ja asumisoikeustalojen lainojen vuosimaksun tarkistuksen alentamisesta (1158/1995): `/akn/fi/act/statute-consolidated/1995/1158/fin@`
- Valtioneuvoston päätös asumisoikeustalojen lainojen vuosimaksun tarkistuksen alentamisesta (1591/1993): `/akn/fi/act/statute-consolidated/1993/1591/fin@`
- Valtioneuvoston päätös vuokratalolainojen vuosimaksun tarkistuksen alentamisesta (969/1993): `/akn/fi/act/statute-consolidated/1993/969/fin@`
-/

namespace FinnishLaw.Treaties.YmparistoministerioSopimukset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (31 statutes). -/
def ymparistoministerioSopimuksetStatutes : List StatuteId := [
  Statutes.rakennuksissa_kaytettavien_energiamu_2017,
  Statutes.suhdanneluonteisista_avustuksista_as,
  Statutes.pallas_yllastunturin_kansallispuisto,
  Statutes.vuokra_asuntojen_korkotukilainalla_2004,
  Statutes.vuokratalolainojen_asumisoikeustaloj,
  Statutes.vuokratalolainojen_asumisoikeustaloj_1995,
  Statutes.asumisoikeustalojen_lainojen_vuosima,
  Statutes.vuokratalolainojen_vuosimaksun_tarki,
  Statutes.ilmastonmuutosta_koskevan_yhdistynei,
  Statutes.strategisesta_ymparistoarvioinnista,
  Statutes.eurooppalaisen_maisemayleissopimukse,
  Statutes.kansainvalisen_kaupan_kohteina_2004,
  Statutes.epapuhtauksien_paastoja_siirtoja,
  Statutes.pohjoismaiden_ymparistorahoitusyhtio,
  Statutes.romanian_valilla_ilmastonmuutosta,
  Statutes.itameren_pohjanmeren_pikkuvalaiden,
  Statutes.pysyvia_orgaanisia_yhdisteita,
  Statutes.etelamannerta_koskevaan_sopimukseen_2007,
  Statutes.kansainvalisen_kaupan_kohteina_2005,
  Statutes.valtiosta_toiseen_tapahtuvaa,
  Statutes.pysyvia_orgaanisia_yhdisteita_2004,
  Statutes.valtiosta_toiseen_tapahtuvaa_2003,
  Statutes.valtiosta_toiseen_tapahtuvaa_2003_880,
  Statutes.tiedon_saannista_yleison_2008,
  Statutes.metsahallituksen_julkisten_hallintot_2026,
  Statutes.ymparistokeskuksen_maksullisista_suo,
  Statutes.ymparistoministerion_maksullisista_s,
  Statutes.ymparistokeskuksen_maksullisista_suo_2025,
  Statutes.arava_korkotukivuokra_asuntojen_2003,
  Statutes.etelamannerta_koskevaan_sopimukseen_2024,
  Statutes.etelamannerta_koskevaan_sopimukseen_2023
]

/-- Valtioneuvoston asetus vuokra-asuntojen korkotukilainalla rahoitetun osaomistusasunnon
    vähemmistöosuuden omistajan omistusosuuden suuruudesta (272/2004) 1 §:
    Initial minority owner share upon establishing interest-subsidised part-ownership is 15 %. -/
def partOwnershipSubsidisedInitialSharePct : Nat := 15

/-- Key multilateral environmental conventions in force in Finland in this module. -/
inductive EnvironmentalTreatyKind where
  | kyotoProtocol2005
  | kievSEAProtocol2010
  | europeanLandscape2006
  | rotterdamPIC2004
  deriving DecidableEq, Repr

def environmentalTreatyDecree : EnvironmentalTreatyKind → StatuteId
  | .kyotoProtocol2005 => Statutes.ilmastonmuutosta_koskevan_yhdistynei
  | .kievSEAProtocol2010 => Statutes.strategisesta_ymparistoarvioinnista
  | .europeanLandscape2006 => Statutes.eurooppalaisen_maisemayleissopimukse
  | .rotterdamPIC2004 => Statutes.kansainvalisen_kaupan_kohteina_2004

theorem ym_sopimukset_rules_and_registry :
    ymparistoministerioSopimuksetStatutes.length = 31 ∧
    partOwnershipSubsidisedInitialSharePct = 15 ∧
    (environmentalTreatyDecree .kyotoProtocol2005).sdkNumber = "55" ∧
    (environmentalTreatyDecree .kievSEAProtocol2010).sdkNumber = "552" ∧
    (environmentalTreatyDecree .rotterdamPIC2004).sdkNumber = "808" := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Treaties.YmparistoministerioSopimukset
