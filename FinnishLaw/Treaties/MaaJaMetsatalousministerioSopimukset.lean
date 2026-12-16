import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of Agriculture & Forestry Orders & Treaties Expansion (72 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 72 live consolidated statutes):
- Valtioneuvoston asetus kalastonhoitomaksun suuruuden tarkistamisesta vuosina 2023–2027 (904/2022): `/akn/fi/act/statute-consolidated/2022/904/fin@`
- Valtioneuvoston asetus Ahvenanmaan maakunnan kunnille maatalouden tukien toimeenpanotehtävien hoitamisesta vuodelta 2021 suoritettavista korvauksista (138/2022): `/akn/fi/act/statute-consolidated/2022/138/fin@`
- Maa- ja metsätalousministeriön asetus kalatalousalueiden yleisavustuksen jakoperusteista vuosina 2023–2027 (877/2022): `/akn/fi/act/statute-consolidated/2022/877/fin@`
- Maa- ja metsätalousministeriön asetus metsätalouden ympäristötuen laskennassa käytettävästä puukuutiometrin keskikantohinnasta (1068/2022): `/akn/fi/act/statute-consolidated/2022/1068/fin@`
- Maa- ja metsätalousministeriön asetus merkkipiireistä ja suurimmista sallituista poromääristä (414/2020): `/akn/fi/act/statute-consolidated/2020/414/fin@`
- Maa- ja metsätalousministeriön asetus riistanhoitoyhdistysten valtionavustuksen jakoperusteista (1166/2020): `/akn/fi/act/statute-consolidated/2020/1166/fin@`
- Maa- ja metsätalousministeriön asetus biologisessa torjunnassa ja pölytyksessä käytettävien makroeliöiden markkinoinnista, käytöstä ja maahantuonnista (1300/2019): `/akn/fi/act/statute-consolidated/2019/1300/fin@`
- Maa- ja metsätalousministeriön asetus eläinvahinkojen korvaamisessa käytettävistä käyvistä arvoista (834/2018): `/akn/fi/act/statute-consolidated/2018/834/fin@`
-/

namespace FinnishLaw.Treaties.MaaJaMetsatalousministerioSopimukset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (72 statutes). -/
def maaJaMetsatalousministerioSopimuksetStatutes : List StatuteId := [
  Statutes.kalastonhoitomaksun_suuruuden_tarkis,
  Statutes.ahvenanmaan_maakunnan_kunnille_2022,
  Statutes.kalatalousalueiden_yleisavustuksen_j,
  Statutes.metsatalouden_ymparistotuen_laskenna,
  Statutes.merkkipiireista_suurimmista_sallitui,
  Statutes.riistanhoitoyhdistysten_valtionavust,
  Statutes.biologisessa_torjunnassa_polytyksess,
  Statutes.elainvahinkojen_korvaamisessa_kaytet,
  Statutes.teurasruhojen_luokittelusta_2018,
  Statutes.porotalouden_luontaiselinkeinojen_ra,
  Statutes.porotaloutta_kohdanneiden_vahinkojen_2016_655,
  Statutes.kestavan_metsatalouden_maaraaikaisen,
  Statutes.kolttalain_mukaisten_tukien,
  Statutes.maaseudun_kehittamisen_tukemisesta_2014,
  Statutes.yksityista_varastointia_koskevien,
  Statutes.tuettavaa_rakentamista_koskevien,
  Statutes.maaseudun_kehittamiseen_myonnettavis,
  Statutes.maatalouden_harjoittamisesta_luopumi,
  Statutes.satovahinkojen_korvaamisesta_lain,
  Statutes.porotalouden_luontaiselinkeinojen_ra_2001,
  Statutes.maaseutuelinkeinojen_rahoituslainsaa,
  Statutes.maa_metsatalousministerion_paatos_2000_272,
  Statutes.rehunurmelle_maksettavasta_kansallis,
  Statutes.maa_metsatalousministerion_paatos_1999_1365,
  Statutes.maa_metsatalousministerion_paatos_1998_440,
  Statutes.maa_metsatalousministerion_paatos_1997_853,
  Statutes.maa_metsatalousministerion_paatos_1997_1074,
  Statutes.oikeudesta_hankkia_maa,
  Statutes.maa_metsatalousministerion_paatos_1996_1355,
  Statutes.maa_metsatalousministerion_paatos_1996_774,
  Statutes.siemenhuollon_edistamisesta,
  Statutes.tiettyja_tehoaineita_sisaltavien,
  Statutes.maa_metsatalousministerion_paatos_1996_226,
  Statutes.maa_metsatalousministerion_paatos_1996_58,
  Statutes.maa_metsatalousministerion_paatos_1996_661,
  Statutes.maa_metsatalousministerion_paatos_1995_1377,
  Statutes.maa_metsatalousministerion_paatos_1993_804,
  Statutes.maa_metsatalousministerion_paatos_1992_1041,
  Statutes.kasvinjalostajanoikeudesta_annetussa,
  Statutes.ahvenanmaan_maakunnassa_oleville,
  Statutes.maa_metsatalousministerion_paatos_1991_1245,
  Statutes.maa_metsatalousministerion_paatos_1991_553,
  Statutes.maa_metsatalousministerion_paatos_1991_129,
  Statutes.maa_metsatalousministerioo_paatos,
  Statutes.riistanhoitomaksun_korottamisesta,
  Statutes.maa_metsatalousministerion_paatos_1990_266,
  Statutes.maa_metsatalousministerion_paatos_1990_469,
  Statutes.maa_metsatalousministerion_paatos_1988_750,
  Statutes.kalastuksesta_tenojoen_vesistossa_2017,
  Statutes.yhdistyneiden_kansakuntien_elintarvi,
  Statutes.elintarvikkeiden_maatalouden_kasvige,
  Statutes.yhdistyneiden_kansakuntien_elintarvi_2006,
  Statutes.maatalousalan_tyoturvallisuutta_terv,
  Statutes.metsahallituksen_julkisten_hallintot,
  Statutes.ruokaviraston_maksullisista_suoritte,
  Statutes.kunnanelainlaakarin_maksullisista_su,
  Statutes.kunnanelainlaakarin_maksullisista_su_2025,
  Statutes.luonnonvarakeskuksen_maksullisista_s,
  Statutes.maa_metsatalousministerion_maksullis,
  Statutes.elainlaakintavahinkojen_arviolautaku,
  Statutes.porovahinkolautakunnan_maksullisista,
  Statutes.maa_metsatalousministerion_paatos_1994_428,
  Statutes.maa_metsatalousministerion_ilmoitus,
  Statutes.ruokaviraston_paatos_lisarajoitusvyo,
  Statutes.ruokaviraston_paatos_kalojen,
  Statutes.kalastuksesta_tenojoen_vesistossa_2024_241,
  Statutes.ruotsin_valilla_tehdyn,
  Statutes.kalastuksesta_tenojoen_vesistossa_2024_139,
  Statutes.helposti_pilaantuvien_elintarvikkeid_2024,
  Statutes.maa_metsatalousministerion_ilmoitus_2024,
  Statutes.ruokaviraston_paatos_kalojen_2024,
  Statutes.poroaitojen_sijoittamisesta_angelin
]

/-- Valtioneuvoston asetus kalastonhoitomaksun suuruuden tarkistamisesta vuosina 2023–2027
    (904/2022) 1 §: Official Finnish fisheries management fee for 2023–2027:
    47 €/calendar year, 16 €/7 days, 6 €/day. -/
inductive FisheriesFeePeriod where
  | calendarYear
  | sevenDays
  | singleDay
  deriving DecidableEq, Repr

def fisheriesManagementFee2023To2027Cents : FisheriesFeePeriod → NatCents
  | .calendarYear => euros 47
  | .sevenDays => euros 16
  | .singleDay => euros 6

/-- Maa- ja metsätalousministeriön asetus metsätalouden ympäristötuen laskennassa käytettävästä
    puukuutiometrin keskikantohinnasta (1068/2022) 1 §: Regional average stumpage prices (cents/m³). -/
inductive StumpageReferenceRegion where
  | uusimaa | varsinaisSuomi | satakunta | kantaHame | pirkanmaa
  deriving DecidableEq, Repr

def forestryEnvAidStumpagePriceCents : StumpageReferenceRegion → NatCents
  | .uusimaa => 3856
  | .varsinaisSuomi => 4105
  | .satakunta => 4126
  | .kantaHame => 4320
  | .pirkanmaa => 4119

/-- Maa- ja metsätalousministeriön asetus riistanhoitoyhdistysten valtionavustuksen
    jakoperusteista (1166/2020) 1 §: Base allocation share is 35 % of the general grant. -/
def gameAssocGrantBaseSharePct : Nat := 35

theorem mmm_sopimukset_rules_and_registry :
    maaJaMetsatalousministerioSopimuksetStatutes.length = 72 ∧
    fisheriesManagementFee2023To2027Cents .calendarYear = euros 47 ∧
    fisheriesManagementFee2023To2027Cents .sevenDays = euros 16 ∧
    fisheriesManagementFee2023To2027Cents .singleDay = euros 6 ∧
    forestryEnvAidStumpagePriceCents .uusimaa = 3856 ∧
    forestryEnvAidStumpagePriceCents .kantaHame = 4320 ∧
    gameAssocGrantBaseSharePct = 35 := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Treaties.MaaJaMetsatalousministerioSopimukset
