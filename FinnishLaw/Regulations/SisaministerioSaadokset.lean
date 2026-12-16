import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of the Interior Regulations Expansion (32 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 32 live consolidated statutes):
- Sisäasiainministeriön asetus rajavartiolaitoksen velvollisuudesta ilmoittaa tietoonsa tulleesta epäillystä rikoksesta ja käynnistämästään rikostorjuntatoimenpiteestä (657/2005): `/akn/fi/act/statute-consolidated/2005/657/fin@`
- Sisäasiainministeriön asetus rajavartiolaitoksen menettelystä eläimen kiinniottamisessa, säilyttämisessä ja lopettamisessa (659/2005): `/akn/fi/act/statute-consolidated/2005/659/fin@20140775`
- Sisäasiainministeriön asetus valtion varoista ryhmätunnistamistilaisuuteen osallistuvalle sivulliselle maksettavista korvauksista (55/2004): `/akn/fi/act/statute-consolidated/2004/55/fin@`
- Valtioneuvoston asetus Maahanmuuttovirastosta (193/2002): `/akn/fi/act/statute-consolidated/2002/193/fin@20150792`
- Asetus elokuvanäytännöistä (809/1978): `/akn/fi/act/statute-consolidated/1978/809/fin@`
- Asetus liputuksesta Suomen lipulla (383/1978): `/akn/fi/act/statute-consolidated/1978/383/fin@20251259`
- Sisäministeriön asetus Palosuojelurahaston työjärjestyksestä (947/2010): `/akn/fi/act/statute-consolidated/2010/947/fin@20210817`
- Valtioneuvoston asetus raja-alueen poliisiyhteistyöstä Ruotsin kanssa tehdystä sopimuksesta (8/2025): `/akn/fi/act/statute-consolidated/2025/8/fin@`
-/

namespace FinnishLaw.Regulations.SisaministerioSaadokset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (32 statutes). -/
def sisaministerioSaadoksetStatutes : List StatuteId := [
  Statutes.rajavartiolaitoksen_velvollisuudesta,
  Statutes.rajavartiolaitoksen_menettelysta_ela,
  Statutes.varoista_ryhmatunnistamistilaisuutee_2004,
  Statutes.maahanmuuttovirastosta_2002,
  Statutes.elokuvanaytannoista,
  Statutes.liputuksesta_lipulla,
  Statutes.palosuojelurahaston_tyojarjestyksest,
  Statutes.raja_alueen_poliisiyhteistyosta,
  Statutes.kasisammuttimista,
  Statutes.kootun_tehtavan_kustannuksista,
  Statutes.turvallisuutta_turvatoimia_palveluja_2022,
  Statutes.rahankerayksista,
  Statutes.rajavartiolaitoksen_kieltonauhoista,
  Statutes.ampumaradoista,
  Statutes.poistumisturvallisuusselvityksesta,
  Statutes.kunnallisen_pysakoinninvalvojan_pysa_2011,
  Statutes.turvapaikanhakijoiden_toimeentulotue,
  Statutes.poliisin_rajavartiolaitoksen_ajoneuv,
  Statutes.rajavartiomiehen_virkamerkista,
  Statutes.ampuma_aseiden_sailyttamiseen,
  Statutes.tilanne_johtokeskusjarjestelyiden_ko,
  Statutes.puolustusvoimien_virka_avusta,
  Statutes.poliisilaitosten_toimialueista,
  Statutes.poliisilaitosten_toimipisteiden_sija,
  Statutes.pelastustien_merkitsemisesta,
  Statutes.turvallisuusluokituksen_kayttoon_oto,
  Statutes.lipun_vareista,
  Statutes.saynatsalon_kunnan_liittamisesta,
  Statutes.turvallisten_alkuperamaiden_maaritta,
  Statutes.pysakointivirhemaksusta,
  Statutes.rajanylitystietojarjestelman_perusta,
  Statutes.pelastustoimen_kansainvalisen_avun
]

/-- Asetus liputuksesta Suomen lipulla (383/1978) 2 §:
    Fixed-date statutory official Finnish flag-flying days (month, day):
    Feb 28 (Kalevala Day), May 1 (Vappu), June 4 (Defence Forces Flag Day), Dec 6 (Independence Day). -/
def isFixedOfficialFlagDayFinland (month day : Nat) : Bool :=
  (month == 2 && day == 28) ||
  (month == 5 && day == 1) ||
  (month == 6 && day == 4) ||
  (month == 12 && day == 6)

/-- Sisäministeriön asetus käsisammuttimista (975/2024) 4 §:
    General provisions took effect in 2025; section 2 applies from 1 Jan 2026. -/
def portableExtinguisherDecreeSec2Active (year : Nat) : Bool :=
  decide (year ≥ 2026)

theorem sm_saadokset_rules_and_registry :
    sisaministerioSaadoksetStatutes.length = 32 ∧
    isFixedOfficialFlagDayFinland 2 28 = true ∧
    isFixedOfficialFlagDayFinland 6 4 = true ∧
    isFixedOfficialFlagDayFinland 12 6 = true ∧
    isFixedOfficialFlagDayFinland 7 15 = false ∧
    portableExtinguisherDecreeSec2Active 2026 = true ∧
    portableExtinguisherDecreeSec2Active 2025 = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Regulations.SisaministerioSaadokset
