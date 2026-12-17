import FinnishLaw.Core.ProvenanceExpandedI
import FinnishLaw.Core.ProvenanceExpandedJ
import FinnishLaw.Core.Time

/-!
# Ministry of the Environment Consolidated Index & Conventions Expansion (48 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 48 live consolidated statutes):
- Valtioneuvoston asetus valtiosta toiseen tapahtuvaa ilman epäpuhtauksien kaukokulkeutumista koskevaan vuoden 1979 yleissopimukseen liittyvän raskasmetalleja koskevan vuoden 1998 pöytäkirjan muutoksista (92/2022): `/akn/fi/act/statute-consolidated/2022/92/fin@`
- Valtioneuvoston asetus valtiosta toiseen tapahtuvaa ilman epäpuhtauksien kaukokulkeutumista koskevaan vuoden 1979 yleissopimukseen liittyvän pysyviä orgaanisia yhdisteitä koskevan vuoden 1998 pöytäkirjan muutoksista (25/2022): `/akn/fi/act/statute-consolidated/2022/25/fin@`
- Valtioneuvoston asetus vuoden 1992 Itämeren alueen merellisen ympäristön suojelua koskevan yleissopimuksen III liitteen II osan muutoksista (872/2022): `/akn/fi/act/statute-consolidated/2022/872/fin@`
- Valtioneuvoston asetus Etelämannerta koskevaan sopimukseen liittyvän ympäristönsuojelupöytäkirjan liitteen V alaisista toimenpiteistä (879/2022): `/akn/fi/act/statute-consolidated/2022/879/fin@`
- Ympäristöministeriön asetus Pohjois-Karjalan maakunnan luonnonsuojelualueista (141/2021): `/akn/fi/act/statute-consolidated/2021/141/fin@`
- Valtioneuvoston asetus Etelämannerta koskevaan sopimukseen liittyvän ympäristönsuojelupöytäkirjan liitteen V alaisista toimenpiteistä (879/2021): `/akn/fi/act/statute-consolidated/2021/879/fin@`
- Valtioneuvoston asetus ilmastonmuutosta koskevan Yhdistyneiden kansakuntien puitesopimuksen Kioton pöytäkirjan muutoksista (1009/2020): `/akn/fi/act/statute-consolidated/2020/1009/fin@`
- Valtioneuvoston asetus asuntoalueiden kunnallistekniikan rakentamiseen vuosina 2020–2023 myönnettävistä valtionavustuksista (441/2020): `/akn/fi/act/statute-consolidated/2020/441/fin@`
-/

namespace FinnishLaw.Archive.YmparistoministerioArkisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (48 statutes). -/
def ymparistoministerioArkistoStatutes : List StatuteId := [
  Statutes.valtiosta_toiseen_tapahtuvaa_2022,
  Statutes.valtiosta_toiseen_tapahtuvaa_2022_25,
  Statutes.vuoden_itameren_alueen_2022,
  Statutes.etelamannerta_koskevaan_sopimukseen_2022,
  Statutes.pohjois_karjalan_maakunnan_2021,
  Statutes.etelamannerta_koskevaan_sopimukseen_2021,
  Statutes.ilmastonmuutosta_koskevan_yhdistynei_2020,
  Statutes.asuntoalueiden_kunnallistekniikan_ra,
  Statutes.etela_savon_maakunnan_2019,
  Statutes.etela_karjalan_maakunnan_2019,
  Statutes.valtiosta_toiseen_tapahtuvaa_2019,
  Statutes.etelamannerta_koskevaan_sopimukseen_2019,
  Statutes.islannin_osallistumisesta_sen,
  Statutes.cartagenan_bioturvallisuuspoytakirja,
  Statutes.otsonikerrosta_heikentavista_aineist,
  Statutes.etelamannerta_koskevaan_sopimukseen_2018,
  Statutes.jatteen_muun_aineen_2017_636,
  Statutes.pohjois_pohjanmaan_maakunnan_2017,
  Statutes.ita_lapin_luonnonsuojelualueista_2017,
  Statutes.etelamannerta_koskevaan_sopimukseen_2017,
  Statutes.elohopeaa_koskevan_minamatan,
  Statutes.jatteen_muun_aineen_2017_637,
  Statutes.biologista_monimuotoisuutta_koskevaa_2016,
  Statutes.etelamannerta_koskevaan_sopimukseen_2016,
  Statutes.pariisin_sopimuksen_voimaansaattamis,
  Statutes.biologista_monimuotoisuutta_koskevaa_2016_393,
  Statutes.pariisin_sopimuksen_lainsaadannon,
  Statutes.asuntoalueiden_kunnallistekniikan_ra_2016,
  Statutes.yhteistyosta_merella_tapahtuvien,
  Statutes.etelamannerta_koskevaan_sopimukseen_2016_848,
  Statutes.vaarallisista_haitallisista_aineista,
  Statutes.valtioiden_rajat_ylittavien,
  Statutes.vaarallisista_haitallisista_aineista_2015,
  Statutes.ilmastonmuutosta_koskevan_yhdistynei_2015,
  Statutes.islannin_osallistumisesta_sen_2015,
  Statutes.vuoden_itameren_alueen_2015,
  Statutes.etelamannerta_koskevaan_sopimukseen_2015,
  Statutes.luonnonsuojelualueiden_perustamisest,
  Statutes.valtioiden_rajat_ylittavien_2014,
  Statutes.suomalais_norjalaisesta_vesienhoitoa,
  Statutes.etelamannerta_koskevaan_sopimukseen_2014,
  Statutes.maasta_toiseen_ulottuvien_2013,
  Statutes.villielaimiston_kasviston_uhanalaist,
  Statutes.etelamannerta_koskevaan_sopimukseen_2013,
  Statutes.etelamannerta_koskevaan_sopimukseen_2013_681,
  Statutes.koillis_atlantin_merellisen_2012,
  Statutes.koillis_atlantin_merellisen_2012_419,
  Statutes.uusien_asuntoalueiden_kunnallistekni
]

/-- Authoritative Finlex entry-into-force dates for flagship YM international environmental decrees:
    - LRTAP Heavy Metals Protocol Amendments (92/2022): 8.2.2022
    - LRTAP Persistent Organic Pollutants (POPs) Protocol Amendments (25/2022): 20.1.2022
    - Helsinki Convention (HELCOM Baltic Sea) Annex III Amendments (872/2022): 1.11.2022
    - Antarctic Treaty Environmental Protocol Annex V Measures (879/2022): 8.11.2022
    - North Karelia Nature Reserves Decree (141/2021): 1.5.2021 -/
inductive YMArchiveInstrument where
  | lrtapHeavyMetals2022
  | lrtapPOPs2022
  | helcomAnnexIII2022
  | antarcticAnnexV2022
  | northKareliaReserves2021
  deriving DecidableEq, Repr

def ymArchiveStatute : YMArchiveInstrument → StatuteId
  | .lrtapHeavyMetals2022 => Statutes.valtiosta_toiseen_tapahtuvaa_2022
  | .lrtapPOPs2022 => Statutes.valtiosta_toiseen_tapahtuvaa_2022_25
  | .helcomAnnexIII2022 => Statutes.vuoden_itameren_alueen_2022
  | .antarcticAnnexV2022 => Statutes.etelamannerta_koskevaan_sopimukseen_2022
  | .northKareliaReserves2021 => Statutes.pohjois_karjalan_maakunnan_2021

def ymArchiveEntryDate : YMArchiveInstrument → Date
  | .lrtapHeavyMetals2022 => { year := 2022, month := 2, day := 8 }
  | .lrtapPOPs2022 => { year := 2022, month := 1, day := 20 }
  | .helcomAnnexIII2022 => { year := 2022, month := 11, day := 1 }
  | .antarcticAnnexV2022 => { year := 2022, month := 11, day := 8 }
  | .northKareliaReserves2021 => { year := 2021, month := 5, day := 1 }

def isYMArchiveInForceOn (inst : YMArchiveInstrument) (d : Date) : Bool :=
  decide (ymArchiveEntryDate inst ≤ d)

theorem ym_arkisto_rules_and_registry :
    ymparistoministerioArkistoStatutes.length = 48 ∧
    (ymArchiveStatute .helcomAnnexIII2022).sdkNumber = "872" ∧
    isYMArchiveInForceOn .lrtapHeavyMetals2022 { year := 2022, month := 2, day := 8 } = true ∧
    isYMArchiveInForceOn .helcomAnnexIII2022 { year := 2022, month := 10, day := 31 } = false ∧
    isYMArchiveInForceOn .northKareliaReserves2021 { year := 2021, month := 5, day := 1 } = true := by
  exact ⟨rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Archive.YmparistoministerioArkisto
