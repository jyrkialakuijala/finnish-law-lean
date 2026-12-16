import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of Defence Consolidated Expansion (27 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 27 live consolidated statutes):
- Laki sotilaskurinpidosta ja rikostorjunnasta Puolustusvoimissa (89/2025): `/akn/fi/act/statute-consolidated/2025/89/fin@20260733`
- Laki vaarallisten aineiden kuljetuksesta Puolustusvoimissa ja Rajavartiolaitoksessa (849/2025): `/akn/fi/act/statute-consolidated/2025/849/fin@`
- Sotilasajoneuvolaki (332/2023): `/akn/fi/act/statute-consolidated/2023/332/fin@20260580`
- Laki Pariisin pöytäkirjan täydentämisestä Suomen tasavallan hallituksen sekä Naton operaatiojohtoportaan johtoesikunnan ja Naton transformaatiojohtoportaan johtoesikunnan välillä tehdystä sopimuksesta (576/2026): `/akn/fi/act/statute-consolidated/2026/576/fin@`
- Laki kiinteän omaisuuden ja erityisten oikeuksien lunastuksesta kansallisen turvallisuuden varmistamiseksi (468/2019): `/akn/fi/act/statute-consolidated/2019/468/fin@20250523`
- Laki puolustukseen liittyvien, patentoitavaksi haettujen keksintöjen salassapidon vastavuoroiseksi turvaamiseksi tehdystä sopimuksesta ja sen täytäntöönpanomenettelyistä (121/2024): `/akn/fi/act/statute-consolidated/2024/121/fin@`
- Laki puolustusvoimien ravitsemispalvelujen yhtiöittämisestä (1297/2011): `/akn/fi/act/statute-consolidated/2011/1297/fin@`
- Laki Valtion pukutehtaan yhtiöittämisestä (1525/1994): `/akn/fi/act/statute-consolidated/1994/1525/fin@`
-/

namespace FinnishLaw.Ministries.Puolustusministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (27 statutes). -/
def puolustusministerioStatutes : List StatuteId := [
  Statutes.sotilaskurinpidosta_rikostorjunnasta_p,
  Statutes.vaarallisten_aineiden_kuljetuksesta,
  Statutes.sotilasajoneuvolaki,
  Statutes.pariisin_poytakirjan_taydentamisesta,
  Statutes.kiintean_omaisuuden_erityisten,
  Statutes.puolustukseen_liittyvien_patentoitavak,
  Statutes.puolustusvoimien_ravitsemispalvelujen,
  Statutes.pukutehtaan_yhtioittamisesta,
  Statutes.virka_tyosuhteessa_olevalle,
  Statutes.eraan_helsingin_kaupungissa,
  Statutes.puolustusvirastolle_sen_henkilostoon,
  Statutes.pintataistelualusten_alumiinirakennesu,
  Statutes.amerikan_yhdysvaltojen_australian,
  Statutes.puolustusministerion_asetus_vaarallist,
  Statutes.puolustusministerion_asetus_vaarallist_2017,
  Statutes.sotilastiedustelun_tiedustelumenetelmi,
  Statutes.aluevalvonnasta,
  Statutes.puolustusministerion_asetus_sotilasajo,
  Statutes.puolustusministerion_asetus_sotilasraj,
  Statutes.sotilas_palvelusarvoista_puolustusvoim,
  Statutes.salaisista_tiedonhankintakeinoista_puo,
  Statutes.puolustusministerion_asetus_puolustusv,
  Statutes.maanpuolustuskorkeakoulusta,
  Statutes.puolustusministerion_asetus_sotilasajo_2025,
  Statutes.puolustusministerion_asetus_sotilasajo_2022,
  Statutes.asevelvollisuudesta,
  Statutes.puolustusministerion_asetus_oleskelu
]

/-- Laki kiinteän omaisuuden ja erityisten oikeuksien lunastuksesta kansallisen
    turvallisuuden varmistamiseksi (468/2019) 3 §: Temporary ban on measures harming a
    pending national-security expropriation may last at most 1 year (12 months) at a time. -/
def securityExpropriationTempBanValid (months : Nat) : Bool :=
  decide (1 ≤ months ∧ months ≤ 12)

/-- Laki valtion virka- tai työsuhteessa olevalle asevelvolliselle suoritettavasta
    palkasta (522/1953) 3 §: State employee on reserve refresher training receives civil
    salary minus statutory reservist pay (saturating at 0). -/
def stateEmployeeReservistPayDifferentialCents (civilSalaryCents reservistPayCents : NatCents) : NatCents :=
  civilSalaryCents - reservistPayCents

theorem plm_rules_and_registry (c r : Nat) :
    puolustusministerioStatutes.length = 27 ∧
    securityExpropriationTempBanValid 12 = true ∧
    securityExpropriationTempBanValid 13 = false ∧
    stateEmployeeReservistPayDifferentialCents c r ≤ c ∧
    stateEmployeeReservistPayDifferentialCents 300_000 50_000 = 250_000 := by
  refine ⟨by decide, rfl, rfl, ?_, rfl⟩
  unfold stateEmployeeReservistPayDifferentialCents; dsimp only [NatCents]; omega

end FinnishLaw.Ministries.Puolustusministerio
