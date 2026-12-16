import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of the Interior Decree Expansion (60 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 60 live consolidated decrees):
- Sisäministeriön asetus ulkoisista pelastussuunnitelmista (1286/2019): `/akn/fi/act/statute-consolidated/2019/1286/fin@20251208`
- Sisäministeriön asetus poliisin suoritteiden ja virka-avun maksullisuudesta vuonna 2026 (1335/2025): `/akn/fi/act/statute-consolidated/2025/1335/fin@20260096`
- Sisäasiainministeriön asetus rahanpesun estämisestä ja selvittämisestä (890/2003): `/akn/fi/act/statute-consolidated/2003/890/fin@`
- Sisäministeriön asetus hyvinvointialueen seuranta- ja arviointivelvollisuudesta sekä Lupa- ja valvontaviraston asiantuntija-arviosta (1213/2022): `/akn/fi/act/statute-consolidated/2022/1213/fin@20251204`
- Valtioneuvoston asetus menettelyistä asiakkaan tuntemiseksi ja riskitekijöistä rahanpesun ja terrorismin rahoittamisen estämisessä (929/2021): `/akn/fi/act/statute-consolidated/2021/929/fin@`
- Tasavallan presidentin asetus poliisihallinnosta Ahvenanmaan maakunnassa (56/2020): `/akn/fi/act/statute-consolidated/2020/56/fin@`
- Sisäministeriön asetus säilöönottoyksikön virkasuhteisen henkilöstön voimankäyttövälineiden käyttöä koskevan koulutuksen toteuttamisesta (1560/2015): `/akn/fi/act/statute-consolidated/2015/1560/fin@`
- Valtioneuvoston asetus väestönsuojista (408/2011): `/akn/fi/act/statute-consolidated/2011/408/fin@20181378`
-/

namespace FinnishLaw.Decrees.SisaministerioAsetukset

open FinnishLaw.Core

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (60 decrees). -/
def sisaministerioAsetuksetStatutes : List StatuteId := [
  Statutes.ulkoisista_pelastussuunnitelmista,
  Statutes.poliisin_suoritteiden_virka,
  Statutes.rahanpesun_estamisesta_selvittamises,
  Statutes.hyvinvointialueen_seuranta_arviointi,
  Statutes.menettelyista_asiakkaan_tuntemiseksi,
  Statutes.poliisihallinnosta_ahvenanmaan_maaku,
  Statutes.sailoonottoyksikon_virkasuhteisen_he,
  Statutes.vaestonsuojista,
  Statutes.pelastustoimesta,
  Statutes.paloilmoittimista_automaattisista_sa,
  Statutes.pelastustoimen_palvelutasopaatoksest,
  Statutes.passiin_henkilokorttiin_liitettavast,
  Statutes.voimankaytto_ase_jarjestyksenvalvoja,
  Statutes.rajavartiolaitoksen_virkapuvusta_raj,
  Statutes.poliisikoulutuksesta,
  Statutes.poliisin_tullin_rajavartiolaitoksen,
  Statutes.poliisin_voimakeinojen_kayttamisesta,
  Statutes.tilapaisesti_vartijan_tehtavaa,
  Statutes.hatakeskustoiminnasta,
  Statutes.omistukseen_siirtyneiden_ampuma,
  Statutes.rahaliikenteen_valvontalaitteista,
  Statutes.poliisin_ansioristista_ansiomitalist,
  Statutes.suojelupoliisin_suoritteiden_maksull,
  Statutes.maahanmuuttoviraston_suoritteiden_ma,
  Statutes.suojelupoliisin_suoritteiden_maksull_2025,
  Statutes.rakennusten_poistumisreittien_merkit,
  Statutes.passeista_henkilokorteista,
  Statutes.rajavartiolaitoksen_virkamiesten_kou,
  Statutes.rajavyohykkeesta_rajavyohykkeen_taka,
  Statutes.palosuojelurahastosta,
  Statutes.pelastustoimen_tilannekuvatoiminnast,
  Statutes.pelastustoimen_suunnitelmista,
  Statutes.rahapeliasioiden_neuvottelukunnasta,
  Statutes.jarjestyksenvalvojan_suorittamasta_t,
  Statutes.kansalaisuudesta,
  Statutes.tiedottamisesta_sateilyvaaratilantee,
  Statutes.hengenpelastusmitalista,
  Statutes.terveydenhuollon_ammattihenkilon_amp,
  Statutes.poliisin_sailyttamien_henkiloiden_2008,
  Statutes.ilmanvaihtokanavien_laitteistojen_pu,
  Statutes.yhteistoiminnasta_vaestonsuojeluun_v,
  Statutes.siviilivalmiusneuvottelukunnasta,
  Statutes.turvallisuusalan_neuvottelukunnasta,
  Statutes.vartijan_jarjestyksenvalvojan_asusta,
  Statutes.kunnallisen_pysakoinninvalvojan_pysa,
  Statutes.pelastusautoista,
  Statutes.pelastusopistosta,
  Statutes.rajavartiolaitoksen_turvamiehen_koul,
  Statutes.rajavartiolaitoksen_menettelysta_hal,
  Statutes.nuohouksesta,
  Statutes.ryhmatunnistuksesta,
  Statutes.turvallisuusselvitysten_hakemismenet,
  Statutes.palovaroittimista,
  Statutes.sisaministerion_suoritteiden_maksull,
  Statutes.veikkaus_oy_n,
  Statutes.varoista_ryhmatunnistamistilaisuutee,
  Statutes.vastaanotto_jarjestelykeskusten_virk,
  Statutes.pysakoinninvalvonnassa_kaytettavista,
  Statutes.poliisiammattikorkeakoulun_opiskelij,
  Statutes.rajavartiolaitoksen_turvatarkastajan
]

/-- Valtioneuvoston asetus väestönsuojista (408/2011) 2–3 §:
    A civil defence shelter's actual shelter floor area must be at least 2 % of the building's
    gross floor area, and a shared/detached shelter may lie at most 500 m from the building. -/
def civilDefenceShelterCompliant (shelterSqm buildingGrossSqm distanceMeters : Nat) : Bool :=
  decide (shelterSqm * 100 ≥ buildingGrossSqm * 2 ∧ distanceMeters ≤ 500)

/-- Valtioneuvoston asetus pelastustoimesta (407/2011) 1 & 3 §:
    A residential building with at least 3 apartments requires a rescue plan; a public event
    with at least 200 simultaneous attendees requires an event rescue plan. -/
def buildingRescuePlanRequired (residentialApartments : Nat) : Bool :=
  decide (residentialApartments ≥ 3)

def publicEventRescuePlanRequired (simultaneousAttendees : Nat) : Bool :=
  decide (simultaneousAttendees ≥ 200)

/-- Sisäministeriön asetus säilöönottoyksikön virkasuhteisen henkilöstön voimakeinojen
    käyttökoulutuksesta (1560/2015) 3 §: Minimum 6 lessons of physical force training and
    5 lessons of pepper-spray/baton training. -/
def detentionForceTrainingMet (physicalLessons toolLessons : Nat) : Bool :=
  decide (physicalLessons ≥ 6 ∧ toolLessons ≥ 5)

/-- Sisäministeriön asetus ulkoisista pelastussuunnitelmista (1286/2019) 5 §:
    External rescue plan for a major-accident site must be drafted within 12 months (1 year). -/
def externalRescuePlanDraftTimely (monthsElapsed : Nat) : Bool :=
  decide (monthsElapsed ≤ 12)

theorem sm_asetukset_rules_and_registry :
    sisaministerioAsetuksetStatutes.length = 60 ∧
    civilDefenceShelterCompliant 30 1500 500 = true ∧
    civilDefenceShelterCompliant 29 1500 500 = false ∧
    civilDefenceShelterCompliant 30 1500 501 = false ∧
    buildingRescuePlanRequired 3 = true ∧
    buildingRescuePlanRequired 2 = false ∧
    publicEventRescuePlanRequired 200 = true ∧
    publicEventRescuePlanRequired 199 = false ∧
    detentionForceTrainingMet 6 5 = true ∧
    externalRescuePlanDraftTimely 12 = true ∧
    externalRescuePlanDraftTimely 13 = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Decrees.SisaministerioAsetukset
