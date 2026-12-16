import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of Justice Decree Expansion (70 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 70 live consolidated decrees):
- Valtioneuvoston asetus valvotusta koevapaudesta (171/2022): `/akn/fi/act/statute-consolidated/2022/171/fin@`
- Valtioneuvoston asetus valtion varoista maksettavista todistelukustannuksista (619/2013): `/akn/fi/act/statute-consolidated/2013/619/fin@`
- Oikeusministeriön asetus kuluttajariitalautakunnasta (188/2007): `/akn/fi/act/statute-consolidated/2007/188/fin@20260855`
- Valtioneuvoston asetus lapsen huollosta ja tapaamisoikeudesta (1059/2022): `/akn/fi/act/statute-consolidated/2022/1059/fin@`
- Valtioneuvoston asetus luottosopimuksesta kuluttajalle annettavista tiedoista (789/2010): `/akn/fi/act/statute-consolidated/2010/789/fin@20260163`
- Valtioneuvoston asetus kielilain täytäntöönpanosta (433/2004): `/akn/fi/act/statute-consolidated/2004/433/fin@20261083`
- Valtioneuvoston asetus asuntojen markkinoinnissa annettavista tiedoista (130/2001): `/akn/fi/act/statute-consolidated/2001/130/fin@20130175`
- Oikeusministeriön asetus yksityishenkilön velkajärjestelyasiassa määrätyn selvittäjän palkkiosta ja kulukorvauksesta (1212/2001): `/akn/fi/act/statute-consolidated/2001/1212/fin@20151433`
-/

namespace FinnishLaw.Decrees.OikeusministerioAsetukset

open FinnishLaw.Core

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (70 decrees). -/
def oikeusministerioAsetuksetStatutes : List StatuteId := [
  Statutes.valvotusta_koevapaudesta,
  Statutes.varoista_maksettavista_todistelukust,
  Statutes.kuluttajariitalautakunnasta,
  Statutes.lapsen_huollosta_tapaamisoikeudesta,
  Statutes.luottosopimuksesta_kuluttajalle_anne,
  Statutes.kielilain,
  Statutes.asuntojen_markkinoinnissa_annettavis,
  Statutes.yksityishenkilon_velkajarjestelyasia,
  Statutes.rikosseuraamuslaitoksen_virkamiesten,
  Statutes.ahvenanmaan_maakunnan_maakunnanvoudi,
  Statutes.saamelaiskarajien_vaaleissa_noudatet,
  Statutes.vankeinhoitolaitoksen_virkamiesten_v,
  Statutes.oikeuskanslerinvirastosta,
  Statutes.rikoksentorjuntaneuvostosta,
  Statutes.yhdistyneiden_kansakuntien_yhteydess,
  Statutes.yhdistelmarangaistukseen_kuuluvan_va,
  Statutes.vangitsemisasioiden_muiden_kiireelli,
  Statutes.sovittelijan_palkkioista_kulukorvauk,
  Statutes.turva_asiakirjoista_asuntokaupoissa,
  Statutes.maaseudun_kehittamisen_maatalousraha,
  Statutes.ulosottotoimen_hallinnosta,
  Statutes.etu_sukunimista,
  Statutes.osakehuoneistojen_pinta_alan,
  Statutes.ahvenanmaan_maakunnassa_palveluksess,
  Statutes.omaisuuden_todistusaineiston_jaadytt,
  Statutes.poikkeusoloihin_varautumista_koskevi,
  Statutes.meri_kalatalous_vesiviljelyrahaston_2025,
  Statutes.rikosseuraamuskeskuksen_yksikoista_v,
  Statutes.rajavartiolaitoksen_tehtavista_ahven,
  Statutes.edunvalvojan_palkkion_suuruudesta,
  Statutes.konkurssiasioista,
  Statutes.kuulutusrekisterista,
  Statutes.kuntien_kielellisesta_asemasta,
  Statutes.rikosseuraamuslaitoksen_tunnuskuvast,
  Statutes.tietojen_merkitsemisesta_oikeushalli,
  Statutes.vesialueelle_sijoitettavista_johdois,
  Statutes.kansainvalisten_tuomioistuinten_tuom,
  Statutes.sosiaali_terveysalan_ammattikoulutuk,
  Statutes.valtiokonttorin_toisen_jasenvaltion,
  Statutes.vankeinhoitolaitoksen_tunnuskuvasta,
  Statutes.konkurssiasiamiehen_tehtavien_konkur,
  Statutes.siemenia_taimiaineistoja_koskevien,
  Statutes.positiiviseen_luottotietorekisteriin,
  Statutes.yhteisen_kalastuspolitiikan_saantoih,
  Statutes.etnisten_suhteiden_neuvottelukunnast,
  Statutes.hyvinvointialueelle_maksettavasta_ko,
  Statutes.henkilovahinkoasiain_neuvottelukunna,
  Statutes.ministerioiden_muiden_viranomaisten_2000,
  Statutes.kieliasiain_neuvottelukunnasta,
  Statutes.rahanpesun_terrorismin_rahoittamisen_2026,
  Statutes.opinto_tutkintorekistereita_koskevie,
  Statutes.sosiaalihuollon_ammattihenkiloiden_k,
  Statutes.viittausmerkinnoista_saadoskokoelmas,
  Statutes.elainten_tunnistamiseen_rekisteroint,
  Statutes.tuomioistuinten_hakemusmaksuista_vuo,
  Statutes.oikeushallinnon_erityisviranomaiset,
  Statutes.talousosaamisen_neuvottelukunnasta,
  Statutes.kasvihuonekaasujen_paastokauppaa_kos,
  Statutes.kasvinterveytta_koskevien_hallintote,
  Statutes.viittomakieliasioiden_neuvottelukunn,
  Statutes.ulosottolaitoksen_toimipaikoista_nii,
  Statutes.konkurssi_yrityssaneerausasioiden_as,
  Statutes.vaihtoehtoiseksi_riidanratkaisuelime,
  Statutes.ryhmarakennuttamisasiakirjoista,
  Statutes.rajat_ylittavaa_terveydenhuoltoa,
  Statutes.henkivakuutuksesta_annettavista_tied,
  Statutes.maarianhaminan_lentoaseman_yhteistyo,
  Statutes.oikeusapuhakemusten_siirtamisesta,
  Statutes.kansalaisyhteiskuntapolitiikan_neuvo,
  Statutes.verojen_maksujen
]

/-- Oikeusministeriön asetus selvittäjän palkkion ja kustannusten korvaamisen perusteista
    yksityishenkilön velkajärjestelyasiassa (1212/2001) 2 §:
    For an unusually demanding debt-adjustment case, the liquidator's base fee may be raised
    by at most 50 % (i.e. capped at 150 % of the base fee). -/
def maxDebtLiquidatorComplexFeeCents (baseFee : NatCents) : NatCents :=
  baseFee + baseFee * 50 / 100

/-- Valtioneuvoston asetus kielilain täytäntöönpanosta (433/2004) 3–4 §:
    The Language Affairs Advisory Board consists of a Chair, a Vice-Chair, and at most 12 other
    members; it has a quorum when the Chair (or Vice-Chair) and at least half of the other members
    are present. -/
def languageBoardSizeValid (otherMembers : Nat) : Bool :=
  decide (otherMembers ≤ 12)

def languageBoardHasQuorum (chairOrVicePresent : Bool) (otherMembersTotal otherMembersPresent : Nat) : Bool :=
  chairOrVicePresent && decide (otherMembersPresent * 2 ≥ otherMembersTotal)

/-- Valtioneuvoston asetus kuluttajariitalautakunnasta (188/2007) 4 §:
    The Consumer Disputes Board management group comprises the Chair, Vice-Chair, and at least
    3 other members. -/
def consumerBoardMgmtGroupValid (otherMembers : Nat) : Bool :=
  decide (otherMembers ≥ 3)

theorem oikeusministerio_asetukset_rules_and_registry (baseFee : NatCents) :
    oikeusministerioAsetuksetStatutes.length = 70 ∧
    maxDebtLiquidatorComplexFeeCents baseFee ≥ baseFee ∧
    maxDebtLiquidatorComplexFeeCents (euros 1000) = euros 1500 ∧
    languageBoardSizeValid 12 = true ∧
    languageBoardSizeValid 13 = false ∧
    languageBoardHasQuorum true 12 6 = true ∧
    languageBoardHasQuorum true 12 5 = false ∧
    consumerBoardMgmtGroupValid 3 = true ∧
    consumerBoardMgmtGroupValid 2 = false := by
  refine ⟨rfl, ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  dsimp only [maxDebtLiquidatorComplexFeeCents, NatCents]
  omega

end FinnishLaw.Decrees.OikeusministerioAsetukset
