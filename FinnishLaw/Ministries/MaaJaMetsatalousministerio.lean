import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of Agriculture and Forestry Consolidated Expansion (119 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 119 live consolidated statutes):
- Laki maaseudun kehittämisen tukemisesta rahoituskaudella 2023–2027 (1325/2022): `/akn/fi/act/statute-consolidated/2022/1325/fin@20260827`
- Laki Euroopan meri-, kalatalous- ja vesiviljelyrahastosta (997/2021): `/akn/fi/act/statute-consolidated/2021/997/fin@20250931`
- Laki metsityksen määräaikaisesta tukemisesta (1114/2020): `/akn/fi/act/statute-consolidated/2020/1114/fin@20250663`
- Laki uusjakojen tukemisesta (1423/2014): `/akn/fi/act/statute-consolidated/2014/1423/fin@20240221`
- Laki kaupallisen kalastuksen vakuutustuesta (998/2012): `/akn/fi/act/statute-consolidated/2012/998/fin@20250651`
- Laki viljan vientikustannusmaksusta (976/1990): `/akn/fi/act/statute-consolidated/1990/976/fin@`
- Laki yhteisen maatalouspolitiikan strategiasuunnitelman hallinnoinnista (1324/2022): `/akn/fi/act/statute-consolidated/2022/1324/fin@20250682`
- Laki eläinten sekä eräiden tavaroiden tuontivalvonnasta (1277/2019): `/akn/fi/act/statute-consolidated/2019/1277/fin@20260267`
-/

namespace FinnishLaw.Ministries.MaaJaMetsatalousministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (119 statutes). -/
def maaJaMetsatalousministerioStatutes : List StatuteId := [
  Statutes.maaseudun_kehittamisen_tukemisesta,
  Statutes.meri_kalatalous_vesiviljelyrahastosta,
  Statutes.metsityksen_maaraaikaisesta_tukemisest,
  Statutes.uusjakojen_tukemisesta,
  Statutes.kaupallisen_kalastuksen_vakuutustuesta,
  Statutes.viljan_vientikustannusmaksusta,
  Statutes.yhteisen_maatalouspolitiikan_strategia,
  Statutes.elainten_tavaroiden_tuontivalvonnasta,
  Statutes.porotaloutta_kohdanneiden_vahinkojen,
  Statutes.pienpuun_energiatuesta,
  Statutes.maaseutuhallinnon_kunnissa,
  Statutes.saaristolaki_2026,
  Statutes.muuntogeenisen_organismin_viljelyn,
  Statutes.ruokahallinnon_tietovarannosta,
  Statutes.valtiontakauksista_maatilojen_maksuval,
  Statutes.korkealaatuisen_siemenperunan_tuotanto,
  Statutes.yhteison_yhteisen_maatalouspolitiikan,
  Statutes.elainlaakintavahinkojen_arviolautakunn,
  Statutes.metsatalousosakeyhtiosta,
  Statutes.erillisten_vesijattojen_lakkauttamises,
  Statutes.maa_elintarviketalouden_maaseudun,
  Statutes.hevoskasvatuksen_hevosurheilun_edistam,
  Statutes.kunnan_kiinteistoinsinoorista,
  Statutes.viljavaraston_liiketoiminnoista_muodos,
  Statutes.ruoka_luonnonvaratilastoista,
  Statutes.poikkeuksellisten_tulvien_aiheuttamien,
  Statutes.hyljetuotteiden_kaupasta,
  Statutes.vesistohankkeiden_johdosta_suoritettav,
  Statutes.tilojen_yhteisten_teiden,
  Statutes.oikeudesta_yleisiin_vesialueisiin,
  Statutes.teijon_alueen_kayttamisesta,
  Statutes.kiinteistotoimituksessa_tapahtuvasta_l,
  Statutes.huoneistotietojarjestelmaa_koskevan_la,
  Statutes.kirjaamisasioiden_siirtamista_koskevan,
  Statutes.maaseutuelinkeinoasioiden_muutoksenhak,
  Statutes.poroaitojen_rakentamisesta_kunnossapid,
  Statutes.maa_metsatalousministerion_asetus,
  Statutes.ymparistokorvauksesta,
  Statutes.maa_metsatalousministerion_asetus_2021,
  Statutes.porotalouden_luontaiselinkeinojen_rake,
  Statutes.koltta_asetus,
  Statutes.maatalouden_rakennetuesta,
  Statutes.maaseudun_yritystuesta_rahoituskaudell,
  Statutes.maaseudun_hanketoiminnan_tukemisesta,
  Statutes.metsatalouden_maaraaikaisesta_kannuste,
  Statutes.maa_metsatalousministerion_asetus_2021_326,
  Statutes.rahoittamien_pinta_alaperusteisten,
  Statutes.maa_metsatalousministerion_asetus_2015,
  Statutes.tieteellisiin_opetustarkoituksiin_kayt,
  Statutes.koirien_kissojen_muiden,
  Statutes.elainten_hyvinvointikorvauksesta,
  Statutes.vuodelta_maksettavasta_tuotantosidonna,
  Statutes.vuodelta_maksettavasta_tuotantosidonna_2022,
  Statutes.vuonna_myonnettavan_maatilan,
  Statutes.vuodelta_maksettavasta_tuotantosidonna_2024,
  Statutes.vuodelta_maksettavasta_tuotantosidonna_2023,
  Statutes.biomassojen_ravinteiden_kierratysta,
  Statutes.kestavan_metsatalouden_rahoituksesta,
  Statutes.maa_metsatalousministerion_asetus_2020,
  Statutes.maa_metsatalousministerion_asetus_2023,
  Statutes.maatalouden_pinta_alaperusteisten,
  Statutes.rahoittamien_elaintukien_toimeenpanost,
  Statutes.vuodelta_maksettavien_kansallisten,
  Statutes.vuodelta_maksettavista_lypsylehma,
  Statutes.pinta_alojen_pinta,
  Statutes.kansallisten_kasvintuotannon_tukien,
  Statutes.metsakeskuksen_toiminnasta,
  Statutes.kalastuksesta_tenojoen_vesiston,
  Statutes.poronhoitoasetus,
  Statutes.vuodelta_maksettavasta_pohjoisesta,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2025,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2024,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2023,
  Statutes.meri_kalatalous_vesiviljelyrahaston,
  Statutes.vuodelta_maksettavasta_pohjoisesta_2022,
  Statutes.maa_metsatalousministerion_asetus_2025,
  Statutes.maa_metsatalousministerion_asetus_2021_325,
  Statutes.maatalousyrittajien_lomituspalveluaset,
  Statutes.elainlaakinta_elintarvikelaitoksesta,
  Statutes.vuodelta_maksettavista_maatalouden,
  Statutes.vuodelta_maksettavista_maatalouden_2025,
  Statutes.vuodelta_maksettavista_maatalouden_2024,
  Statutes.vuodelta_maksettavista_maatalouden_2023,
  Statutes.broilereiden_suojelusta,
  Statutes.maa_metsatalousministerion_asetus_2025_1201,
  Statutes.luonnonmukaisen_tuotannon_korvauksesta,
  Statutes.mehilaishoitotuesta,
  Statutes.maatilan_investointituen_kohdentamises,
  Statutes.tuotantokaniinien_hyvinvoinnista,
  Statutes.ei_tuotannollisia_investointeja,
  Statutes.valtionavustuksesta_ruokaketjun_toimin,
  Statutes.metsien_kestavasta_hoidosta,
  Statutes.sikojen_suojelusta,
  Statutes.maataloustuotteiden_markkinoinnin_tuot,
  Statutes.maa_metsatalousministerion_asetus_2021_321,
  Statutes.nautojen_suojelusta,
  Statutes.kanojen_suojelusta,
  Statutes.luonnonmukaisen_maataloustuotannon_val,
  Statutes.hedelma_vihannesalan_tuottajaorganisaa,
  Statutes.maa_metsatalousministerion_asetus_2021_315,
  Statutes.biokaasulaitoksille_kierratyslannoitev,
  Statutes.elaimille_tehtavista_toimenpiteista,
  Statutes.vuosina_maankayttosektorin_ilmastotoim,
  Statutes.maa_metsatalousministerion_asetus_2020_390,
  Statutes.maa_metsatalousministerion_asetus_2020_391,
  Statutes.maa_metsatalousministerion_asetus_2020_393,
  Statutes.maa_metsatalousministerion_asetus_2020_389,
  Statutes.lampaiden_suojelusta,
  Statutes.kiinteistorekisteriasetus,
  Statutes.turkiselainten_hyvinvoinnista,
  Statutes.hevosten_hyvinvoinnista,
  Statutes.huoneistotietojarjestelmasta,
  Statutes.viljelijatukien_ehdollisuuden_lakisaat,
  Statutes.maa_metsatalousministerion_asetus_2022,
  Statutes.maa_metsatalousministerion_asetus_2021_350,
  Statutes.elintarvikelain_rehulain_terveydensuoj,
  Statutes.yksityismetsaasetus,
  Statutes.fosforia_sisaltavien_lannoitevalmistei,
  Statutes.maatalouden_neuvontapalveluiden_muiden
]

/-- Laki uusjakojen tukemisesta (1423/2014) 8 §: The State bears 75% of the cadastral
    survey fee in a supported land consolidation (*uusjako*). -/
def landConsolidationStateShareCents (surveyFeeCents : NatCents) : NatCents :=
  (surveyFeeCents * 75) / 100

/-- Laki porotaloutta kohdanneiden vahinkojen korvaamisesta (987/2011) 9 §: Reindeer
    disaster compensation deducts at least a 20% own-risk deductible (max 80% payout). -/
def maxReindeerDisasterPayoutCents (verifiedLossCents : NatCents) : NatCents :=
  (verifiedLossCents * 80) / 100

/-- Laki pienpuun energiatuesta (101/2011) 7 §: Small-diameter energy-wood grant requires
    a minimum lot of 40 solid cubic metres. -/
def energyWoodGrantLotEligible (solidCubicMeters : Nat) : Bool :=
  decide (solidCubicMeters ≥ 40)

theorem mmm_rules_and_registry (fee loss : Nat) :
    maaJaMetsatalousministerioStatutes.length = 119 ∧
    landConsolidationStateShareCents fee ≤ fee ∧
    maxReindeerDisasterPayoutCents loss ≤ loss ∧
    energyWoodGrantLotEligible 40 = true ∧
    energyWoodGrantLotEligible 39 = false := by
  refine ⟨by decide, ?_, ?_, rfl, rfl⟩
  · unfold landConsolidationStateShareCents; dsimp only [NatCents]; omega
  · unfold maxReindeerDisasterPayoutCents; dsimp only [NatCents]; omega

end FinnishLaw.Ministries.MaaJaMetsatalousministerio
