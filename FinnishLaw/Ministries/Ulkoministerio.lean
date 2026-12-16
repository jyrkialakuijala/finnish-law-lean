import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry for Foreign Affairs Consolidated Expansion (64 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 64 live consolidated statutes):
- Laki Euroopan unionin tilapäisestä matkustusasiakirjasta (2/2024): `/akn/fi/act/statute-consolidated/2024/2/fin@`
- Laki Pohjois-Atlantin sopimuksen sopimuspuolten välillä niiden joukkojen asemasta tehdystä sopimuksesta (124/2024): `/akn/fi/act/statute-consolidated/2024/124/fin@`
- Laki puolustusyhteistyöstä Suomen tasavallan hallituksen ja Amerikan yhdysvaltojen hallituksen välillä tehdystä sopimuksesta (485/2024): `/akn/fi/act/statute-consolidated/2024/485/fin@`
- Laki kehitysmaihin myönnettävistä korkotukiluotoista (1114/2000): `/akn/fi/act/statute-consolidated/2000/1114/fin@`
- Laki eräiden ympäristön käyttöön vaikuttavien hankkeiden lunastusluvasta (768/2004): `/akn/fi/act/statute-consolidated/2004/768/fin@20250546`
- Laki Pohjois-Atlantin sopimuksen mukaisesti perustettujen kansainvälisten sotilasesikuntien asemasta tehdystä pöytäkirjasta (125/2024): `/akn/fi/act/statute-consolidated/2024/125/fin@`
- Laki kansallisesta vientilupaviranomaisesta (786/2022): `/akn/fi/act/statute-consolidated/2022/786/fin@`
- Laki Euroopan unionin sotilaallisen kriisinhallintaoperaation EUNAVFOR Atalantan yhteydessä merirosvoudesta tai aseellisesta ryöstöstä epäiltyä koskevan rikosasian käsittelystä (1034/2010): `/akn/fi/act/statute-consolidated/2010/1034/fin@`
-/

namespace FinnishLaw.Ministries.Ulkoministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (64 statutes). -/
def ulkoministerioStatutes : List StatuteId := [
  Statutes.tilapaisesta_matkustusasiakirjasta,
  Statutes.pohjois_atlantin_sopimuspuolten,
  Statutes.puolustusyhteistyosta_tasavallan_halli,
  Statutes.kehitysmaihin_myonnettavista_korkotuki,
  Statutes.ympariston_kayttoon_vaikuttavien,
  Statutes.pohjois_atlantin_mukaisesti,
  Statutes.vientilupaviranomaisesta,
  Statutes.sotilaallisen_kriisinhallintaoperaatio,
  Statutes.teollisen_yhteistyon_rahasto,
  Statutes.aluevesien_rajoista,
  Statutes.virastojen_laitosten_osallistumisesta,
  Statutes.kansainvalisen_rikostuomioistuimen_roo,
  Statutes.sen_jasenvaltioiden_chilen,
  Statutes.diplomaattisten_edustustojen_konsulied,
  Statutes.virallisten_tyontekijoiden_huollettavi,
  Statutes.merten_biologisen_monimuotoisuuden,
  Statutes.turvallisuusluokitellun_tiedon_vaihtam,
  Statutes.kokonaisvaltaista_kumppanuutta_yhteist,
  Statutes.pohjois_atlantin_sopimuksesta,
  Statutes.pohjois_atlantin_liiton,
  Statutes.kaikkien_henkiloiden_suojelemiseksi,
  Statutes.terrorismin_ennaltaehkaisya_koskevan,
  Statutes.tietoturvallisuudesta_pohjois_atlantin,
  Statutes.sen_jasenvaltioiden_vietnamin,
  Statutes.sen_jasenvaltioiden_singaporen,
  Statutes.sen_jasenvaltioiden_singaporen_2021,
  Statutes.turvallisuusluokitellun_tiedon_vastavu,
  Statutes.turvallisuusluokitellun_tiedon_vastavu_2018,
  Statutes.varastetuista_laittomasti_maastaviedyi,
  Statutes.kansainvalisen_rikostuomioistuimen_roo_2000,
  Statutes.valvontaviranomaisen_tuomioistuimen_pe,
  Statutes.terrorististen_pommi_iskujen,
  Statutes.turvallisuusalan_tutkimuslaitokselle_s,
  Statutes.viron_kanssa_kauppaa,
  Statutes.pohjoismaisen_sosiaaliturvasopimuksen,
  Statutes.ydinterrorismin_torjumisesta_kansainva,
  Statutes.terrorismin_vastustamista_koskevaan,
  Statutes.ydinfysiikan_tutkimusjarjeston_erioike,
  Statutes.tiettyjen_sellaisten_tavanomaisten,
  Statutes.pohjoismaiden_ymparistorahoitusyhtion,
  Statutes.sateilyvalvonnan_tietojen_vaihdosta,
  Statutes.pohjoismaiden_valilla_kansalaisuutta,
  Statutes.pohjoismaiden_valilla_elatusavun,
  Statutes.pohjoismaiden_valilla_avioliittoa,
  Statutes.pohjoismaiden_valilla_avioliittoa_2001,
  Statutes.lansi_puolustusmateriaaliryhman_kanssa,
  Statutes.ulkomaalaisten_osallistumista_julkisee,
  Statutes.pohjoismaisen_sosiaalipalvelusopimukse,
  Statutes.vietnamin_kanssa_sijoitusten,
  Statutes.puolan_kanssa_tulo,
  Statutes.maailman_kauppajarjeston_perustamissop,
  Statutes.veroasioissa_annettavaa_keskinaista,
  Statutes.viron_kanssa_keskinaisesta,
  Statutes.liittymisesta_unioniin_maaraysten,
  Statutes.venajan_kanssa_yhteistyosta,
  Statutes.viron_kanssa_tulo,
  Statutes.luxemburgin_kanssa_tulo,
  Statutes.tuotevastuuseen_sovellettavaa_lakia,
  Statutes.viron_kanssa_kauppaa_1992,
  Statutes.tanskan_islannin_norjan,
  Statutes.pohjoismaiden_valilla_virka,
  Statutes.luxemburgin_kanssa_sosiaaliturvasta_1991,
  Statutes.pohjoismaiden_valilla_yhteispohjoismai,
  Statutes.vapaakauppaliiton_perustamista_koskeva
]

/-- Laki eräiden ympäristön käyttöön vaikuttavien hankkeiden lunastusluvasta (768/2004) 2 §:
    Act applies to overhead high-voltage power lines of ≥ 220 kV and length strictly > 15 km. -/
def crossBorderPowerLineExpropriationActApplies (voltageKv lengthKm : Nat) : Bool :=
  decide (voltageKv ≥ 220 ∧ lengthKm > 15)

/-- Laki Teollisen yhteistyön rahasto Oy:stä (291/1979, Finnfund) 1 §: The Finnish State
    must always hold at least 51% (5100 bps) of Finnfund's shares. -/
def finnfundStateOwnershipFloorMet (stateShareBps : Nat) : Bool :=
  decide (stateShareBps ≥ 5_100)

/-- Laki Suomen aluevesien rajoista (463/1956) 5 a §: In the Gulf of Finland, the outer
    limit of Finland's territorial sea remains at least 3 nautical miles from the median line. -/
def gulfOfFinlandTerritorialSeaBufferNm : Nat := 3

theorem um_rules_and_registry :
    ulkoministerioStatutes.length = 64 ∧
    crossBorderPowerLineExpropriationActApplies 400 20 = true ∧
    crossBorderPowerLineExpropriationActApplies 110 50 = false ∧
    finnfundStateOwnershipFloorMet 5_100 = true ∧
    finnfundStateOwnershipFloorMet 5_099 = false ∧
    gulfOfFinlandTerritorialSeaBufferNm = 3 := by
  decide

end FinnishLaw.Ministries.Ulkoministerio
