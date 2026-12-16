import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of the Interior Consolidated Expansion (54 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 54 live consolidated statutes):
- Rahapelilaki (10/2026): `/akn/fi/act/statute-consolidated/2026/10/fin@20261096`
- Laki sisäasioiden rahastoista ohjelmakaudella 2021–2027 (1125/2021): `/akn/fi/act/statute-consolidated/2021/1125/fin@20260822`
- Laki yhteiskunnan kriittisen infrastruktuurin suojaamisesta ja häiriönsietokyvyn parantamisesta (310/2025): `/akn/fi/act/statute-consolidated/2025/310/fin@20250820`
- Laki Euroopan unionin jäsenvaltioiden lainvalvontaviranomaisten välisestä tietojenvaihdosta (806/2024): `/akn/fi/act/statute-consolidated/2024/806/fin@`
- Ampumaratalaki (763/2015): `/akn/fi/act/statute-consolidated/2015/763/fin@20200091`
- Laki turvatoimista Maahanmuuttovirastossa (717/2018): `/akn/fi/act/statute-consolidated/2018/717/fin@20260491`
- Laki Suomen tasavallan hallituksen ja Ruotsin kuningaskunnan hallituksen välillä raja-alueen poliisiyhteistyöstä tehdystä sopimuksesta (260/2024): `/akn/fi/act/statute-consolidated/2024/260/fin@`
- Laki automaattisesta tietojen hausta ja tietojenvaihdosta eurooppalaisessa poliisiyhteistyössä (874/2026): `/akn/fi/act/statute-consolidated/2026/874/fin@`
-/

namespace FinnishLaw.Ministries.Sisaministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (54 statutes). -/
def sisaministerioStatutes : List StatuteId := [
  Statutes.rahapelilaki,
  Statutes.sisaasioiden_rahastoista_ohjelmakaudel,
  Statutes.yhteiskunnan_kriittisen_infrastruktuur,
  Statutes.jasenvaltioiden_lainvalvontaviranomais,
  Statutes.ampumaratalaki,
  Statutes.turvatoimista_maahanmuuttovirastossa,
  Statutes.tasavallan_hallituksen_ruotsin,
  Statutes.automaattisesta_tietojen_hausta,
  Statutes.verkossa_tapahtuvaan_terroristisen,
  Statutes.vaaratiedotteesta,
  Statutes.pienten_erillisten_alueiden,
  Statutes.patruunoiden_komponenttien_viennin,
  Statutes.valiaikaisista_toimenpiteista_valineel,
  Statutes.uskontokuntien_jasenrekistereista,
  Statutes.punaisesta_ristista,
  Statutes.tietojarjestelmien_yhteentoimivuudesta,
  Statutes.maahanmuuttovirastosta,
  Statutes.kuntien_yhdistymiskorvauksista_avustuk,
  Statutes.paihtyneiden_kasittelysta,
  Statutes.kunnan_viranhaltijain_neuvotteluoikeud,
  Statutes.kansainvalisesti_suojattujen_tunnusten,
  Statutes.jarjestyksen_pitamisesta_joukkoliikent,
  Statutes.turvallisuutta_turvatoimia_palveluja,
  Statutes.kunnan_hyvinvointialueen_tyoehtosopimu,
  Statutes.ison_britannian_pohjois,
  Statutes.punaisesta_ristista_2017,
  Statutes.vaestonsuojan_laitteista_varusteista,
  Statutes.sisaasioiden_rahastoista_ohjelmakaudel_2022,
  Statutes.poliisiammattikorkeakoulusta,
  Statutes.siviilitiedustelusta,
  Statutes.sisaasiainministerion_asetus_s1,
  Statutes.sisaasiainministerion_asetus_rajavarti,
  Statutes.sisaasiainministerion_asetus_rajavarti_2003,
  Statutes.sisaasiainministerion_asetus_kulkuneuv,
  Statutes.arpajaisista,
  Statutes.pelastustoimiasetus,
  Statutes.poliisin_sailyttamien_henkiloiden,
  Statutes.sisaasiainministerion_asetus_vaestonsu,
  Statutes.sisaasiainministerion_asetus_poliisin,
  Statutes.sisaasiainministerion_asetus_rajavarti_2008,
  Statutes.sisaministerion_asetus_vartijan,
  Statutes.sisaasiainministerion_asetus_s1_2006,
  Statutes.alueiden_kehittamistoimenpiteiden_raho,
  Statutes.hatakeskuslaitoksesta,
  Statutes.saamelaisvaltuuskunnasta,
  Statutes.yksityisista_turvallisuuspalveluista,
  Statutes.sisaministerion_asetus_pelastustoimen,
  Statutes.meripelastuksesta,
  Statutes.rajavartiolaitoksen_sotilaskaskyasiois,
  Statutes.sisaministerion_asetus_poliisin,
  Statutes.sisaministerion_asetus_poliisin_2013,
  Statutes.sisaasiainministerion_asetus_poliisin_2002,
  Statutes.poliisista,
  Statutes.rajavartiolaitoksen_sotilaskaskyasiois_2005
]

/-- Ampumaratalaki (763/2015) 3 §: A multi-discipline shooting range authorized for
    strictly more than 300,000 shots per year is classified as a shooting sports centre. -/
def isShootingSportsCentre (annualAuthorizedShots : Nat) (multiDiscipline : Bool) : Bool :=
  multiDiscipline && decide (annualAuthorizedShots > 300_000)

/-- Laki pienten erillisten alueiden siirtämisestä kunnasta toiseen kuntaan (1197/1997) 2 §:
    A municipal enclave may be transferred under the simplified Act only if its area is ≤ 50 ha. -/
def municipalEnclaveTransferEligible (areaHectares : Nat) (hasDisqualifyingBuildings : Bool) : Bool :=
  decide (areaHectares ≤ 50) && !hasDisqualifyingBuildings

/-- Laki patruunoiden komponenttien viennin luvanvaraisuudesta (248/2025) 2 §: Exporting
    ammunition components outside the EU customs territory requires an export licence. -/
def ammoComponentsExportLawful (destinationOutsideEu hasExportPermit : Bool) : Bool :=
  !destinationOutsideEu || hasExportPermit

theorem sm_rules_and_registry :
    sisaministerioStatutes.length = 54 ∧
    isShootingSportsCentre 300_001 true = true ∧
    isShootingSportsCentre 300_000 true = false ∧
    municipalEnclaveTransferEligible 50 false = true ∧
    municipalEnclaveTransferEligible 51 false = false ∧
    ammoComponentsExportLawful true false = false ∧
    ammoComponentsExportLawful true true = true := by
  decide

end FinnishLaw.Ministries.Sisaministerio
