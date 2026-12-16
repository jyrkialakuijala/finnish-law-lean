import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of Finance Consolidated Expansion (109 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 109 live consolidated statutes):
- Laki raportoivien finanssilaitosten tiedonantovelvollisuudesta verotuksen alalla (1042/2025): `/akn/fi/act/statute-consolidated/2025/1042/fin@`
- Laki raportoivien kryptovarapalvelun tarjoajien tiedonantovelvollisuudesta verotuksen alalla (1041/2025): `/akn/fi/act/statute-consolidated/2025/1041/fin@`
- Laki eräistä rajat ylittävän sähköisen asioinnin mahdollistavista palveluista (810/2026): `/akn/fi/act/statute-consolidated/2026/810/fin@`
- Laki viranomaisten tietojärjestelmien ja tietoliikennejärjestelyjen tietoturvallisuuden arvioinnista (1406/2011): `/akn/fi/act/statute-consolidated/2011/1406/fin@20260949`
- Laki eräiden suurten ilmastoneutraaliin talouteen tähtäävien investointien verohyvityksestä (148/2025): `/akn/fi/act/statute-consolidated/2025/148/fin@20260302`
- Laki valtion virkamatkoilla sattuneiden vahinkojen korvaamisesta (530/2017): `/akn/fi/act/statute-consolidated/2017/530/fin@20240595`
- Laki tilauslentoverosta (976/1992): `/akn/fi/act/statute-consolidated/1992/976/fin@19941082`
- Laki Suomen itsenäisyyden juhlarahastosta (717/1990): `/akn/fi/act/statute-consolidated/1990/717/fin@20191553`
-/

namespace FinnishLaw.Ministries.Valtiovarainministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (109 statutes). -/
def valtiovarainministerioStatutes : List StatuteId := [
  Statutes.raportoivien_finanssilaitosten_tiedona,
  Statutes.raportoivien_kryptovarapalvelun_tarjoa,
  Statutes.rajat_ylittavan_sahkoisen,
  Statutes.viranomaisten_tietojarjestelmien_tieto,
  Statutes.suurten_ilmastoneutraaliin_talouteen,
  Statutes.virkamatkoilla_sattuneiden_vahinkojen,
  Statutes.tilauslentoverosta,
  Statutes.itsenaisyyden_juhlarahastosta,
  Statutes.sahkoalan_fossiilisten_polttoaineiden,
  Statutes.hyvinvointialuejakolaki,
  Statutes.henkilostolle_etatyosta_johtuvissa,
  Statutes.palveluiden_saatavuuden_toimintojen,
  Statutes.elpymis_palautumistukivalineen_hallinn,
  Statutes.sidotusta_pitkaaikaissaastamisesta,
  Statutes.finanssivalvonnan_valvontamaksuista,
  Statutes.matkustajaverolaki,
  Statutes.unioniin_saapuvien_sielta,
  Statutes.digitaalisesta_henkilollisyystodistuks,
  Statutes.ahvenanmaan_valtionvirastosta,
  Statutes.paaomasijoituksista_talletuspankkeihin,
  Statutes.talousalueelta_saadusta_osingosta,
  Statutes.senaatti_kiinteistoista_puolustuskiint,
  Statutes.ulkomaisen_maksulaitoksen_toiminnasta,
  Statutes.tallettajien_saamisten_turvaamisesta,
  Statutes.huoltovarmuuden_turvaamisen_jarjestely,
  Statutes.matkailijamyynnista_suoritetun_arvonli,
  Statutes.rahoitusvakausviraston_hallintomaksust,
  Statutes.sijoitustoiminnan_veronhuojennuksesta,
  Statutes.maakuntajakolaki_2025,
  Statutes.yleishyodyllisia_palveluita_tuottavien,
  Statutes.talous_henkilostohallinnon_palvelukesk,
  Statutes.tyonantajan_sairausvakuutusmaksusta,
  Statutes.selvitysmenettelysta_yhteistyon_edista,
  Statutes.arvonimista_suoritettavasta_verosta,
  Statutes.talouden_hoitamisesta,
  Statutes.talouspolitiikan_arviointineuvostosta,
  Statutes.rajat_ylittavien_hybridijarjestelyjen,
  Statutes.keskinaisesta_avunannosta_veroihin,
  Statutes.tutkimus_kehittamistoiminnan_menoihin,
  Statutes.erillisella_paatoksella_maarattavasta,
  Statutes.paakaupunkiseudun_kuntien_jatehuoltoa,
  Statutes.julkisin_varoin_tuotettujen,
  Statutes.korkeimman_oikeuden_korkeimman,
  Statutes.tutkimus_kehittamistoiminnan_lisavahen,
  Statutes.elaketurvan_rahoituksesta,
  Statutes.vahingonkorvaustoiminnasta,
  Statutes.tuotannollisten_investointien_korotetu,
  Statutes.valtiontalouden_tarkastusviraston_oike,
  Statutes.taloudellisesta_tutkimuskeskuksesta,
  Statutes.rahoitusvakausvalineelle_annettavista,
  Statutes.suhdannetalletuslaki,
  Statutes.merenkulun_veronhuojennuksista,
  Statutes.maatalouden_investointivarauslaki,
  Statutes.asuintalovarauksesta_verotuksessa,
  Statutes.kuntien_suhdannetalletuksista,
  Statutes.kehitysalueiden_veronhuojennuksista,
  Statutes.virantoimituksesta_tyotehtavasta_aiheu,
  Statutes.poikkeusmenettelysta_palo_pelastustoim,
  Statutes.talletusten_obligaatioiden_veronhuojen,
  Statutes.laivanisannistoyhtion_laivanisannan_ve,
  Statutes.maksuvapautuslaki,
  Statutes.saamisten_perimisesta_kerta,
  Statutes.tutkimus_kehittamistoiminnan_rahoituks,
  Statutes.haus_kehittamiskeskus_oy,
  Statutes.tuloveroja_koskevan_kaksinkertaisen,
  Statutes.euron_vaarentamisen_torjunnan,
  Statutes.euromaaraisten_maksujen_pyoristamisest,
  Statutes.vuoden_tuloveroasteikosta,
  Statutes.vuoden_tuloveroasteikosta_2023,
  Statutes.vuoden_tuloveroasteikosta_2022,
  Statutes.vuoden_tuloveroasteikosta_2021,
  Statutes.vuoden_tuloveroasteikosta_2019,
  Statutes.vuoden_tuloveroasteikosta_2018,
  Statutes.vuoden_tuloveroasteikosta_2017,
  Statutes.yhteisojen_yhtymien_yhteisetuuksien,
  Statutes.virkojen_tayttamisesta_eraissa,
  Statutes.virkatehtavassa_apuna_olleelle,
  Statutes.jasenmaksujen_perimisesta_virkamiesten,
  Statutes.aluehallinnon_uudistamista_koskevan,
  Statutes.velkakirjalain_voimaanpanosta,
  Statutes.turkin_kanssa_tuloveroja,
  Statutes.vanuatun_kanssa_veroasioita,
  Statutes.puolan_kanssa_tuloveroja,
  Statutes.tuottoon_rahanpesun_soveltamisalasta,
  Statutes.vietnamin_kanssa_tuloveroja,
  Statutes.tietotekniikan_kaytosta_tullialalla,
  Statutes.valtiovarainministerion_asetus_rahasto,
  Statutes.valtiovarainministerion_asetus_luottol,
  Statutes.valtiovarainministerion_asetus_vaihtoe,
  Statutes.oma_aloitteisten_verojen,
  Statutes.valtiovarainministerion_asetus_rakennu,
  Statutes.valtiovarainministerion_asetus_rakennu_2025,
  Statutes.valtiovarainministerion_asetus_rakennu_2024,
  Statutes.valtiovarainministerion_asetus_rakennu_2023,
  Statutes.valtiovarainministerion_asetus_rakennu_2022,
  Statutes.kunnan_tilinpaatoksessa_esitettavista,
  Statutes.salaisista_pakkokeinoista_salaisista,
  Statutes.valtiovarainministerion_asetus_rakennu_2015,
  Statutes.valtiovarainministerion_asetus_rakennu_2012,
  Statutes.hyvinvointialueen_tilinpaatoksessa_esi,
  Statutes.valmisteverotusasetus,
  Statutes.valtiovarainministerion_asetus_maksula,
  Statutes.valtiovarainministerion_asetus_veronka,
  Statutes.valtiovarainministerion_asetus_tullin,
  Statutes.valtiovarainministerion_asetus_sijoitu,
  Statutes.valtiovarainministerion_asetus_luottol_2026,
  Statutes.asiakirjojen_turvallisuusluokittelusta,
  Statutes.yhteisten_tieto_viestintateknisten,
  Statutes.valtiovarainministerion_asetus_vaihtoe_2014
]

/-- Laki eräiden suurten ilmastoneutraaliin talouteen tähtäävien investointien
    verohyvityksestä (148/2025) 2 §: Large green-transition investment tax credit requires
    eligible plant investment costs of at least 50,000,000 € (5,000,000,000 cents). -/
def greenTransitionTaxCreditEligible (eligibleInvestmentCents : NatCents) (isUndertakingInDifficulty : Bool) : Bool :=
  decide (eligibleInvestmentCents ≥ 5_000_000_000) && !isUndertakingInDifficulty

/-- Laki sähköalan ja fossiilisten polttoaineiden alan väliaikaisista voittoveroista (363/2023) 5 §:
    Electricity sector windfall profit tax is 30% of profits exceeding a 10% return on adjusted equity. -/
def electricityWindfallTaxCents (electricityProfitCents adjustedEquityCents : NatCents) : NatCents :=
  let threshold := adjustedEquityCents / 10
  if electricityProfitCents > threshold then ((electricityProfitCents - threshold) * 30) / 100 else 0

/-- Laki Suomen itsenäisyyden juhlarahastosta (717/1990, Sitra) 8 §: Sitra's parliamentary
    Supervisory Board has 13 to 17 members. -/
def sitraSupervisoryBoardSizeValid (members : Nat) : Bool :=
  decide (13 ≤ members ∧ members ≤ 17)

/-- Laki tilauslentoverosta (976/1992) 2 §: Charter flight aircraft threshold is ≥ 11 seats. -/
def charterFlightTaxAircraftApplies (passengerSeats : Nat) : Bool :=
  decide (passengerSeats ≥ 11)

theorem vm_rules_and_registry (p e : Nat) :
    valtiovarainministerioStatutes.length = 109 ∧
    greenTransitionTaxCreditEligible 5_000_000_000 false = true ∧
    electricityWindfallTaxCents p e ≤ p ∧
    electricityWindfallTaxCents 2_000_000 10_000_000 = 300_000 ∧
    sitraSupervisoryBoardSizeValid 15 = true ∧
    charterFlightTaxAircraftApplies 11 = true := by
  refine ⟨by decide, rfl, ?_, rfl, rfl, rfl⟩
  unfold electricityWindfallTaxCents
  dsimp only [NatCents]
  split <;> omega

end FinnishLaw.Ministries.Valtiovarainministerio
