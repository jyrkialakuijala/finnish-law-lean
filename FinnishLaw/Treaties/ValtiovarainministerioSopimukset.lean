import FinnishLaw.Core.ProvenanceExpandedG
import FinnishLaw.Core.ProvenanceExpandedH
import FinnishLaw.Core.Money

/-!
# Ministry of Finance Base Rates, Tax Decisions & Treaties Expansion (138 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 138 live consolidated statutes):
- Verohallinnon päätös diplomaattisten edustustojen, toisen jäsenvaltion puolustusvoimien tai Pohjois-Atlantin sopimukseen kuuluvan toisen valtion puolustusvoimien arvonlisäveron palautushakemukseen sisällytettävistä tiedoista ja hakemukseen liitettävistä asiakirjoista (879/2023): `/akn/fi/act/statute-consolidated/2023/879/fin@`
- Verohallinnon päätös yksityisten apteekkien liikevaihdon keskiarvosta vuonna 2021 (66/2023): `/akn/fi/act/statute-consolidated/2023/66/fin@`
- Valtiovarainministeriön asetus peruskoron vahvistamisesta (864/2023): `/akn/fi/act/statute-consolidated/2023/864/fin@`
- Verohallinnon päätös sääntöjen vastaisesti tai muuta kuin kaupallista myyntiä varten maahantuotujen tupakkatuotteiden verotusarvoista (143/2022): `/akn/fi/act/statute-consolidated/2022/143/fin@`
- Verohallinnon päätös yksityisten apteekkien liikevaihdon keskiarvosta vuonna 2020 (95/2022): `/akn/fi/act/statute-consolidated/2022/95/fin@`
- Valtiovarainministeriön asetus peruskoron vahvistamisesta (1009/2022): `/akn/fi/act/statute-consolidated/2022/1009/fin@`
- Valtioneuvoston asetus porotaloudesta saatujen tulojen vuoden 2022 verotuksessa noudatettavista tuottoperusteista (1006/2022): `/akn/fi/act/statute-consolidated/2022/1006/fin@`
- Valtiovarainministeriön asetus peruskoron vahvistamisesta (453/2022): `/akn/fi/act/statute-consolidated/2022/453/fin@`
-/

namespace FinnishLaw.Treaties.ValtiovarainministerioSopimukset

open FinnishLaw.Core

private def valtiovarainministerioSopimuksetStatutesPartA : List StatuteId := [
  Statutes.verohallinnon_paatos_diplomaattisten,
  Statutes.verohallinnon_paatos_yksityisten_2023,
  Statutes.peruskoron_vahvistamisesta_2023_864,
  Statutes.verohallinnon_paatos_saantojen,
  Statutes.verohallinnon_paatos_yksityisten_2022,
  Statutes.peruskoron_vahvistamisesta_2022,
  Statutes.porotaloudesta_saatujen_tulojen_2022,
  Statutes.peruskoron_vahvistamisesta_2022_453,
  Statutes.verohallinnon_paatos_metsan_2022,
  Statutes.omia_varoja_hyvaksyttavia,
  Statutes.verohallinnon_paatos_metsan_2021,
  Statutes.peruskoron_vahvistamisesta_2021,
  Statutes.verohallinnon_paatos_saantojen_2021,
  Statutes.verohallinnon_paatos_metsan_2020,
  Statutes.verohallinnon_paatos_kunnallisveron_2020,
  Statutes.verohallinnon_paatos_saantojen_2020,
  Statutes.talous_henkilostohallinnon_palveluke,
  Statutes.verohallinnon_paatos_takaisin,
  Statutes.verohallinnon_paatos_takaisin_2019,
  Statutes.verohallinnon_paatos_tulorekisteriyk,
  Statutes.elakemaksun_perusteista,
  Statutes.verohallinnon_paatos_pidennettyjen_2018,
  Statutes.arvopaperikeskuksen_toimiluvasta,
  Statutes.verohallinnon_paatos_yhteisojen,
  Statutes.vuoden_tuloveroasteikkolaki,
  Statutes.verohallinnon_paatos_rekisteroityjen_2016,
  Statutes.verohallinnon_maaraamisesta_ratkaise,
  Statutes.vuoden_tuloveroasteikkolaki_2014,
  Statutes.vuoden_tuloveroasteikkolaki_2012,
  Statutes.valmisteverotuslaissa_saadetyn_valvo,
  Statutes.keskinaisesta_avunannosta_veroihin_2012,
  Statutes.veronumerosta_rakennusalan_veronumer,
  Statutes.rahoitussopimuksiin_liittyvasta_yksi,
  Statutes.vuoden_tuloveroasteikkolaki_2011,
  Statutes.vuoden_tuloveroasteikkolaki_2010,
  Statutes.vuoden_tuloveroasteikkolaki_2009,
  Statutes.verohallinnon_paatos_sahkoisten,
  Statutes.tuotannollisten_investointien_valiai,
  Statutes.osoitepalvelutehtavan_hoitamiseen_os,
  Statutes.porotaloudesta_saatujen_tulojen_2008,
  Statutes.vuoden_tuloveroasteikkolaki_2008,
  Statutes.verovirastoista,
  Statutes.vuoden_tuloveroasteikkolaki_2007,
  Statutes.pientyonantajan_maksu_ilmoituspalvel,
  Statutes.bulgarian_tasavallasta_romaniasta,
  Statutes.hyvityssakkojen_enimmaismaarien_tark,
  Statutes.kuntien_yleisesta_kalleusluokitukses,
  Statutes.tonnistoverolain_voimaantulosta,
  Statutes.porotaloudesta_saatujen_tulojen_1999,
  Statutes.metsataloudesta_saatujen_tulojen,
  Statutes.tullilaitoksen_toimivallasta_maatalo,
  Statutes.matkustajaveroasetus,
  Statutes.teollisuustulli_tuontimaksuetujen_my,
  Statutes.suhdannetalletusten_palauttamisesta,
  Statutes.sokeriveron_korottamisesta,
  Statutes.raakasokerin_tullista,
  Statutes.tullihallintojen_keskinaisesta_avuna,
  Statutes.vakausmekanismin_perustamisesta_belg,
  Statutes.pohjoismaiden_investointipankin_kans,
  Statutes.tietotekniikan_kaytosta_tullialalla_2005,
  Statutes.keskinaisesta_avunannosta_yhteistyos,
  Statutes.alankomaiden_kanssa_alankomaiden,
  Statutes.alankomaiden_kanssa_aruban,
  Statutes.caymansaarten_kanssa_tehtyjen,
  Statutes.belgian_kuningaskunnan_saksan_2010,
  Statutes.gibraltarin_kanssa_veroasioita,
  Statutes.puolan_kanssa_tuloveroja_2010,
  Statutes.san_marinon_kanssa,
  Statutes.monacon_kanssa_veroasioita
]

private def valtiovarainministerioSopimuksetStatutesPartB : List StatuteId := [
  Statutes.intian_kanssa_tuloveroja,
  Statutes.kazakstanin_kanssa_tuloveroja,
  Statutes.kiinan_kanssa_tuloveroja,
  Statutes.jerseyn_kanssa_tehtyjen,
  Statutes.bermudan_kanssa_tehtyjen,
  Statutes.uzbekistanin_kanssa_keskinaisesta,
  Statutes.guernseyn_alueen_kanssa,
  Statutes.tuottoon_liittyvan_rahanpesun,
  Statutes.moldovan_kanssa_tuloveroja,
  Statutes.georgian_kanssa_tuloveroja,
  Statutes.hongkongin_kanssa_ilma,
  Statutes.mansaaren_kanssa_tehtyjen,
  Statutes.valko_venajan_kanssa_2008_517,
  Statutes.australian_kanssa_tuloveroja,
  Statutes.kanadan_kanssa_tuloveroja,
  Statutes.makedonian_kanssa_yhteistyosta,
  Statutes.kiinan_kanssa_kansainvalisen,
  Statutes.tsekin_tasavallan_viron,
  Statutes.brittilaisten_neitsytsaarten_kanssa,
  Statutes.mansaaren_kanssa_saastotulojen,
  Statutes.jerseyn_kanssa_saastotulojen,
  Statutes.caymansaarten_kanssa_saastotulojen,
  Statutes.caymansaarten_kanssa_saastotulojen_2005,
  Statutes.guernseyn_kanssa_saastotulojen,
  Statutes.pohjoismaiden_investointipankkia_kos,
  Statutes.slovenian_kanssa_tuloveroja,
  Statutes.kaksinkertaisen_verotuksen_poistamis,
  Statutes.kirgistanin_kanssa_tuloveroja,
  Statutes.singaporen_kanssa_tuloveroja,
  Statutes.makedonian_kanssa_tuloveroja,
  Statutes.vietnamin_kanssa_tuloveroja_2002,
  Statutes.itavallan_kanssa_tulo,
  Statutes.slovakian_kanssa_yhteistyosta,
  Statutes.maltan_kanssa_tuloveroja,
  Statutes.slovakian_kanssa_tuloveroja,
  Statutes.tietotekniikan_kayttoa_tullialalla,
  Statutes.australian_kanssa_tuloveroja_2000,
  Statutes.kansainvalista_valuuttarahastoa_kosk,
  Statutes.kansainvalisen_investointitakauslait,
  Statutes.kontteja_koskevan_vuoden,
  Statutes.tavaroiden_rajatarkastusten_yhdenmuk,
  Statutes.amerikan_yhdysvaltojen_kanssa_2008,
  Statutes.pohjoismaiden_investointipankin_kans_2010,
  Statutes.digi_vaestotietoviraston_suoritteide,
  Statutes.valtiovarainministerion_maksullisist,
  Statutes.taloudellisen_tutkimuskeskuksen_maks,
  Statutes.valtiokonttorin_maksullisista_suorit,
  Statutes.julkisen_notaarin_suoritteiden,
  Statutes.taloudellisen_tutkimuskeskuksen_maks_2023,
  Statutes.valtiovarainministerion_paatos_raken_1993,
  Statutes.vuoden_ii_lisatalousarvio,
  Statutes.vuoden_iii_lisatalousarvio,
  Statutes.vuoden_lisatalousarvio,
  Statutes.luettelo_kuntien_seurakuntien,
  Statutes.hyvinvointialueiden_tehtavia_valtaku,
  Statutes.luettelo_kuntien_seurakuntien_2025,
  Statutes.talousarvio_vuodelle,
  Statutes.vuoden_iii_lisatalousarvio_2025,
  Statutes.vuoden_ii_lisatalousarvio_2025,
  Statutes.vuoden_lisatalousarvio_2025,
  Statutes.luettelo_kuntien_seurakuntien_2024,
  Statutes.pertunmaan_kunnan_mantyharjun,
  Statutes.vuoden_ii_lisatalousarvio_2024,
  Statutes.vuoden_lisatalousarvio_2024,
  Statutes.talousarvio_vuodelle_2024,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2024,
  Statutes.vuoden_iii_lisatalousarvio_2024,
  Statutes.tuloveroja_koskevan_kaksinkertaisen_2023,
  Statutes.tuloverotusta_koskevien_mansaaren
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (138 statutes). -/
def valtiovarainministerioSopimuksetStatutes : List StatuteId :=
  valtiovarainministerioSopimuksetStatutesPartA ++ valtiovarainministerioSopimuksetStatutesPartB

/-- Valtiovarainministeriön asetukset peruskoron vahvistamisesta (507/2021, 453/2022, 1009/2022,
    864/2023): Official Finnish Ministry of Finance semi-annual base rate (peruskorko, in signed bps). -/
inductive BaseRateHalfYear where
  | h2_2021
  | h2_2022
  | h1_2023
  | h2_2023
  deriving DecidableEq, Repr

def officialBaseRateSignedBps : BaseRateHalfYear → Int
  | .h2_2021 => -50
  | .h2_2022 => 0
  | .h1_2023 => 250
  | .h2_2023 => 375

/-- Verohallinnon päätökset yksityisten apteekkien liikevaihdon keskiarvosta (95/2022 & 66/2023):
    Average private pharmacy annual turnover benchmark (3.9 M€ for 2020; 4.0 M€ for 2021). -/
def averagePrivatePharmacyTurnoverBenchmarkCents (year : Nat) : Option NatCents :=
  match year with
  | 2020 => some (euros 3_900_000)
  | 2021 => some (euros 4_000_000)
  | _ => none

/-- Verohallinnon päätös tupakkatuotteiden verotusarvoista (143/2022) 1 §:
    Taxable value per 1,000 pcs for irregular/non-commercial imports: cigarettes 444.95 €, cigars 821.20 €. -/
def irregularCigarettesTaxValuePer1000Cents : NatCents := 44495
def irregularCigarsTaxValuePer1000Cents : NatCents := 82120

theorem vm_sopimukset_rules_and_registry :
    valtiovarainministerioSopimuksetStatutes.length = 138 ∧
    officialBaseRateSignedBps .h2_2021 = -50 ∧
    officialBaseRateSignedBps .h2_2022 = 0 ∧
    officialBaseRateSignedBps .h1_2023 = 250 ∧
    officialBaseRateSignedBps .h2_2023 = 375 ∧
    averagePrivatePharmacyTurnoverBenchmarkCents 2021 = some (euros 4_000_000) ∧
    irregularCigarettesTaxValuePer1000Cents = 44495 ∧
    irregularCigarsTaxValuePer1000Cents = 82120 := by
  refine ⟨?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  simp only [valtiovarainministerioSopimuksetStatutes, List.length_append]
  rfl

end FinnishLaw.Treaties.ValtiovarainministerioSopimukset
