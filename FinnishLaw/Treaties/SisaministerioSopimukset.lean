import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of the Interior Security Decrees & Treaties Expansion (29 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 29 live consolidated statutes):
- Valtioneuvoston asetus matkustusoikeuden osoittamisesta eräissä tapauksissa (131/2022): `/akn/fi/act/statute-consolidated/2022/131/fin@`
- Valtioneuvoston asetus Rajavartiolaitoksen vaativasta virka-avusta poliisille (397/2022): `/akn/fi/act/statute-consolidated/2022/397/fin@`
- Sisäministeriön asetus ampuma-aselain 25 §:n 4 momentissa tarkoitetun ilmoituksen tekemisessä käytettävästä lomakkeesta (719/2020): `/akn/fi/act/statute-consolidated/2020/719/fin@`
- Sisäasiainministeriön asetus ihmiskaupan uhrien auttamisessa toimivaltaisesta vastaanottokeskuksesta (984/2011): `/akn/fi/act/statute-consolidated/2011/984/fin@`
- Valtioneuvoston asetus Euroopan unionin jäsenvaltioiden lainvalvontaviranomaisten välisen tietojen ja tiedustelutietojen vaihdon yksinkertaistamisesta tehdyssä neuvoston puitepäätöksessä tarkoitetuista yhteyspisteistä (58/2009): `/akn/fi/act/statute-consolidated/2009/58/fin@`
- Tasavallan presidentin asetus Suomen liittymisestä kansainväliseen COSPAS-SARSAT-ohjelmaan käyttäjävaltiona ja liittymisilmoituksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (145/2010): `/akn/fi/act/statute-consolidated/2010/145/fin@`
- Tasavallan presidentin asetus kansalaisuudesta tehdyn eurooppalaisen yleissopimuksen voimaansaattamisesta ja yleissopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain voimaantulosta (673/2008): `/akn/fi/act/statute-consolidated/2008/673/fin@`
- Valtioneuvoston asetus Belgian kuningaskunnan, Saksan liittotasavallan, Espanjan kuningaskunnan, Ranskan tasavallan, Luxemburgin suurherttuakunnan, Alankomaiden kuningaskunnan ja Itävallan tasavallan välillä rajat ylittävän yhteistyön tehostamisesta erityisesti terrorismin, rajat ylittävän rikollisuuden ja laittoman muuttoliikkeen torjumiseksi tehdyn sopimuksen voimaansaattamisesta sekä sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta sekä sopimuksen soveltamisesta annetun lain voimaantulosta (664/2007): `/akn/fi/act/statute-consolidated/2007/664/fin@`
-/

namespace FinnishLaw.Treaties.SisaministerioSopimukset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (29 statutes). -/
def sisaministerioSopimuksetStatutes : List StatuteId := [
  Statutes.matkustusoikeuden_osoittamisesta_era,
  Statutes.rajavartiolaitoksen_vaativasta_virka,
  Statutes.ampuma_aselain_n,
  Statutes.ihmiskaupan_uhrien_auttamisessa,
  Statutes.jasenvaltioiden_lainvalvontaviranoma,
  Statutes.liittymisesta_kansainvaliseen_cospas,
  Statutes.kansalaisuudesta_tehdyn_eurooppalais,
  Statutes.belgian_kuningaskunnan_saksan,
  Statutes.sveitsin_kanssa_laittomasti,
  Statutes.etsinta_pelastuspalvelua_merella,
  Statutes.kansalaisuudettomuuden_vahentamisest,
  Statutes.tanskan_islannin_norjan_2006,
  Statutes.belgian_kuningaskunnan_saksan_2007,
  Statutes.turkin_kanssa_yhteistyosta,
  Statutes.kansainvalisen_cospas_sarsat,
  Statutes.kansalaisuudesta_tehdyn_eurooppalais_2008,
  Statutes.kansalaisuudettomuuden_vahentamisest_2008,
  Statutes.tanskan_islannin_norjan_2005,
  Statutes.rajavartiolaitoksen_suoritteiden_mak,
  Statutes.pelastusopiston_maksullisista_suorit,
  Statutes.hatakeskuslaitoksen_maksullisista_su,
  Statutes.vastaanottopalveluista_perittavasta,
  Statutes.sisaministerion_ilmoitus_sisaministe,
  Statutes.sitoumuksesta_vuoden_yhteisvastuutar,
  Statutes.sisaministerion_ilmoitus_sisaministe_2026,
  Statutes.sisaministerion_ilmoitus_sisaministe_2025,
  Statutes.sisaministerion_ilmoitus_sisaministe_2025_233,
  Statutes.sisaministerion_ilmoitus_sisaministe_2024,
  Statutes.sisaministerion_ilmoitus_sisaministe_2024_513
]

/-- Valtioneuvoston asetus Rajavartiolaitoksen vaativasta virka-avusta poliisille (397/2022) 1 §:
    Maximum machine-gun calibre authorised for Border Guard demanding police-assistance support
    is 12.7 mm (127 tenths of mm). -/
def borderGuardPoliceAidMachineGunCalibreLawful (calibreTenthsMm : Nat) : Bool :=
  decide (calibreTenthsMm ≤ 127)

/-- Key interior, search-and-rescue, and nationality treaties in this module. -/
inductive InteriorTreatyKind where
  | cospasSarsat2010
  | euroNationality2008
  | prumTreaty2007
  | statelessness1961InForce2008
  | nordicPopulationReg2006
  deriving DecidableEq, Repr

def interiorTreatyDecree : InteriorTreatyKind → StatuteId
  | .cospasSarsat2010 => Statutes.liittymisesta_kansainvaliseen_cospas
  | .euroNationality2008 => Statutes.kansalaisuudesta_tehdyn_eurooppalais
  | .prumTreaty2007 => Statutes.belgian_kuningaskunnan_saksan
  | .statelessness1961InForce2008 => Statutes.kansalaisuudettomuuden_vahentamisest
  | .nordicPopulationReg2006 => Statutes.tanskan_islannin_norjan_2006

theorem sm_sopimukset_rules_and_registry :
    sisaministerioSopimuksetStatutes.length = 29 ∧
    borderGuardPoliceAidMachineGunCalibreLawful 127 = true ∧
    borderGuardPoliceAidMachineGunCalibreLawful 128 = false ∧
    (interiorTreatyDecree .cospasSarsat2010).sdkNumber = "145" ∧
    (interiorTreatyDecree .prumTreaty2007).sdkNumber = "664" := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Treaties.SisaministerioSopimukset
