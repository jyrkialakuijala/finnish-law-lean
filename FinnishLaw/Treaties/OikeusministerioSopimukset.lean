import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of Justice Decrees, Court Districts & Treaties Expansion (72 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 72 live consolidated statutes):
- Tasavallan presidentin asetus laajakaistarakentamisen tukeen liittyvien hallintotehtävien hoitamisesta Ahvenanmaan maakunnassa (115/2021): `/akn/fi/act/statute-consolidated/2021/115/fin@`
- Valtioneuvoston asetus Suomen osallistumisesta Euroopan syyttäjänviraston (EPPO) toimintaan annetun lain voimaantulosta (463/2021): `/akn/fi/act/statute-consolidated/2021/463/fin@`
- Oikeusministeriön asetus tuomioistuimen hylättyjä syytteitä koskevan ilmoitusvelvollisuuden alkamisesta (1178/2020): `/akn/fi/act/statute-consolidated/2020/1178/fin@`
- Tasavallan presidentin asetus Ahvenanmaalla annettavan merenkulkuopetuksen arvioinnista ja hyväksymisestä (501/2018): `/akn/fi/act/statute-consolidated/2018/501/fin@`
- Valtioneuvoston asetus käräjäoikeuksien tuomiopiireistä summaarisissa riita-asioissa (789/2018): `/akn/fi/act/statute-consolidated/2018/789/fin@20190354`
- Valtioneuvoston asetus eräistä sähköisessä kiinnitysjärjestelmässä tehtävistä hakemuksista (365/2018): `/akn/fi/act/statute-consolidated/2018/365/fin@`
- Valtioneuvoston asetus puoluelain 9 a §:ssä tarkoitetussa tilityksessä annettavista tiedoista (96/2017): `/akn/fi/act/statute-consolidated/2017/96/fin@`
- Valtioneuvoston asetus käräjäoikeuksien tuomiopiireistä ulosottovalituksia koskevissa asioissa (1023/2017): `/akn/fi/act/statute-consolidated/2017/1023/fin@`
-/

namespace FinnishLaw.Treaties.OikeusministerioSopimukset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (72 statutes). -/
def oikeusministerioSopimuksetStatutes : List StatuteId := [
  Statutes.laajakaistarakentamisen_tukeen_liitt,
  Statutes.osallistumisesta_syyttajanviraston_e,
  Statutes.tuomioistuimen_hylattyja_syytteita,
  Statutes.ahvenanmaalla_annettavan_merenkulkuo,
  Statutes.karajaoikeuksien_tuomiopiireista_sum,
  Statutes.sahkoisessa_kiinnitysjarjestelmassa,
  Statutes.puoluelain_a_ssa,
  Statutes.karajaoikeuksien_tuomiopiireista_ulo,
  Statutes.karajaoikeuksien_tuomiopiireista,
  Statutes.karajaoikeuksien_tuomiopiireista_maa,
  Statutes.karajaoikeuksien_tuomiopiireista_yri,
  Statutes.maaoikeusinsinoorien_yhteistoiminta,
  Statutes.tuomioistuinten_ulkopuolista_rikosas,
  Statutes.hovioikeuksien_istuntopaikoista,
  Statutes.julkisesta_palveluvelvoitteesta_lent,
  Statutes.asunto_osakeyhtiolain_luvun,
  Statutes.kansalaisaloitelaissa_tarkoitetuissa,
  Statutes.vammaisten_henkiloiden_tulkkauspalve,
  Statutes.ulosottoperustetta_koskevan_tuomiois,
  Statutes.elatustukea_koskevien_hallintotehtav,
  Statutes.elakkeita_koskevien_hallintotehtavie,
  Statutes.kainuun_maakuntavaaleissa_kaytettavi,
  Statutes.ulosottopiireista,
  Statutes.kokarin_entisen_luotsiaseman,
  Statutes.rikoslain_luvun_n,
  Statutes.lounais_vankilan_perustamisesta,
  Statutes.osterbo_nimisen_kiinteiston,
  Statutes.rikoslain_luvun_n_2002,
  Statutes.ehdokkaan_vaalirahoituksen_ilmoittam,
  Statutes.oikeusministerion_paatos_aanioikeusr,
  Statutes.oikeusministerion_paatos_aanioikeusr_1996,
  Statutes.asumistukeen_liittyvien_tehtavien,
  Statutes.oikeusministerion_paatos_valitsijayh,
  Statutes.oikeusministerion_paatos_kunnallisva,
  Statutes.oikeusministerion_paatos_kansanedust,
  Statutes.oikeusministerion_paatos_julkisen,
  Statutes.oikeusministerion_paatos_valitsijayh_1988,
  Statutes.pakkokeinojen_kayton_kieltamisesta,
  Statutes.keskinaista_oikeusapua_rikosasioissa,
  Statutes.lasten_adoptiosta_tehdyn,
  Statutes.tietoverkkorikollisuutta_koskevan_yl,
  Statutes.kansainvalisen_jarjestaytyneen_rikol,
  Statutes.korruption_vastaisen_yhdistyneiden,
  Statutes.sellaisen_lahjonnan_jossa,
  Statutes.keskinaisesta_oikeusavusta_rikosasio,
  Statutes.kansainvalisen_jarjestaytyneen_rikol_2004,
  Statutes.lahjontaa_koskevan_rikosoikeudellise,
  Statutes.rikoksen_johdosta_tapahtuvasta_2010,
  Statutes.amerikan_yhdysvaltojen_valilla_2010,
  Statutes.amerikan_yhdysvaltojen_paivana_2010,
  Statutes.keskinaisesta_oikeusavusta_amerikan,
  Statutes.australian_valilla_lentoliikenteenha,
  Statutes.kansainvalisen_jarjestaytyneen_rikol_2006,
  Statutes.keskinaisesta_oikeusavusta_rikosasio_2005,
  Statutes.ranskan_kanssa_turvallisuusluokitell,
  Statutes.saksan_kanssa_turvallisuusluokitellu,
  Statutes.itavallan_ruotsin_liittymisesta,
  Statutes.oikeusapuhakemusten_toimittamista_ko,
  Statutes.avaruusjarjestoa_koskevan_yleissopim,
  Statutes.lahjontaa_koskevan_siviilioikeudelli,
  Statutes.tuomittujen_siirtamisesta_tehdyn,
  Statutes.jasenvaltioiden_liittymisesta_sopimu,
  Statutes.kansainvalista_yksityisoikeutta_kasi,
  Statutes.keskinaisesta_oikeusavusta_rikosasio_2005_789,
  Statutes.rikoksen_johdosta_tapahtuvaa,
  Statutes.tuomioistuinten_oikeushallintovirano,
  Statutes.oikeusministerion_hallinnonalalla_to,
  Statutes.tietosuojavaltuutetun_toimiston_maks,
  Statutes.valtioneuvoston_kuulutus_tasavallan,
  Statutes.oikeusministerion_kuulutus_tasavalla,
  Statutes.helsingin_vaalipiirilautakunnan_kuul,
  Statutes.helsingin_vaalipiirilautakunnan_vaal
]

/-- Valtioneuvoston asetukset käräjäoikeuksien tuomiopiireistä (1021–1024/2017 & 789/2018):
    Governing Finnish District Court districting decree by specialized subject-matter track. -/
inductive DistrictCourtTrack where
  | general
  | landCourt
  | enforcementAppeals
  | corporateRestructuring
  | summaryCivil
  deriving DecidableEq, Repr

def districtCourtDistrictingDecree : DistrictCourtTrack → StatuteId
  | .general => Statutes.karajaoikeuksien_tuomiopiireista
  | .landCourt => Statutes.karajaoikeuksien_tuomiopiireista_maa
  | .enforcementAppeals => Statutes.karajaoikeuksien_tuomiopiireista_ulo
  | .corporateRestructuring => Statutes.karajaoikeuksien_tuomiopiireista_yri
  | .summaryCivil => Statutes.karajaoikeuksien_tuomiopiireista_sum

/-- Valtioneuvoston asetus Suomen osallistumisesta Euroopan syyttäjänviraston (EPPO) toimintaan
    annetun lain voimaantulosta (463/2021) 1 §: EPPO Act (66/2021) entered into force on 10.6.2021. -/
def eppoActEffectiveYear : Nat := 2021

theorem oikeusministerio_sopimukset_rules_and_registry :
    oikeusministerioSopimuksetStatutes.length = 72 ∧
    (districtCourtDistrictingDecree .general).sdkNumber = "1021" ∧
    (districtCourtDistrictingDecree .landCourt).sdkNumber = "1022" ∧
    (districtCourtDistrictingDecree .enforcementAppeals).sdkNumber = "1023" ∧
    (districtCourtDistrictingDecree .corporateRestructuring).sdkNumber = "1024" ∧
    (districtCourtDistrictingDecree .summaryCivil).sdkNumber = "789" ∧
    eppoActEffectiveYear = 2021 := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Treaties.OikeusministerioSopimukset
