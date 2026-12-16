import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of Justice Consolidated Expansion (141 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 141 live consolidated statutes):
- Laki yhdistelmärangaistuksen täytäntöönpanosta (801/2017): `/akn/fi/act/statute-consolidated/2017/801/fin@20260882`
- Laki Oikeuspalveluvirastosta (1133/2023): `/akn/fi/act/statute-consolidated/2023/1133/fin@20260316`
- Laki kansainvälisestä oikeusavusta sekä tuomioiden tunnustamisesta ja täytäntöönpanosta siviili- ja kauppaoikeuden alalla (426/2015): `/akn/fi/act/statute-consolidated/2015/426/fin@`
- Ryhmärakennuttamislaki (190/2015): `/akn/fi/act/statute-consolidated/2015/190/fin@20251498`
- Laki rikosseuraamusalan tutkinnosta (877/2026): `/akn/fi/act/statute-consolidated/2026/877/fin@`
- Laki omaisuuden tai todistusaineiston jäädyttämistä koskevien päätösten täytäntöönpanosta Euroopan unionissa (540/2005): `/akn/fi/act/statute-consolidated/2005/540/fin@20200897`
- Laki eurooppalaisista esittämismääräyksistä ja eurooppalaisista säilyttämismääräyksistä sähköisten todisteiden hankkimiseksi rikosoikeudellisissa menettelyissä (436/2026): `/akn/fi/act/statute-consolidated/2026/436/fin@`
- Laki varallisuuden takaisin hankinnasta vastaavasta toimistosta ja varallisuudenhoitotoimistoista (1069/2026): `/akn/fi/act/statute-consolidated/2026/1069/fin@`
-/

namespace FinnishLaw.Ministries.Oikeusministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (141 statutes). -/
def oikeusministerioStatutes : List StatuteId := [
  Statutes.yhdistelmarangaistuksen,
  Statutes.oikeuspalveluvirastosta,
  Statutes.kansainvalisesta_oikeusavusta_tuomioid,
  Statutes.ryhmarakennuttamislaki,
  Statutes.rikosseuraamusalan_tutkinnosta,
  Statutes.omaisuuden_todistusaineiston_jaadyttam,
  Statutes.eurooppalaisista_esittamismaarayksista,
  Statutes.varallisuuden_takaisin_hankinnasta,
  Statutes.poliittisen_mainonnan_avoimuutta,
  Statutes.oikeushallinnon_valtakunnallisesta_tie,
  Statutes.kansainvalisista_tietoturvallisuusvelv,
  Statutes.kuluttajaluottojen_valittajista,
  Statutes.tuomittujen_siirtoa_unionissa,
  Statutes.eurooppalaisesta_tilivarojen_turvaamis,
  Statutes.rikosoikeudellisia_menettelyja_koskevi,
  Statutes.julkiseen_keskusteluun_osallistuvien,
  Statutes.vastavuoroisen_tunnustamisen_periaatte,
  Statutes.tuomioistuimen_toimivallasta_paatosten,
  Statutes.digi_vaestotietoviraston_henkilorekist,
  Statutes.muussa_kuin_viranomaisessa,
  Statutes.arvopaperitileista,
  Statutes.valvontatoimenpiteita_vaihtoehtoisia_s,
  Statutes.nuoren_rikoksesta_epaillyn,
  Statutes.konkurssi_yrityssaneerausasioiden_asia,
  Statutes.lasten_kanssa_toimivien,
  Statutes.tutkintavankeuden_vaihtoehtona_maaratt,
  Statutes.entisen_jugoslavian_alueella,
  Statutes.kansainvalisluonteisiin_vakuutussopimu,
  Statutes.talous_velkaneuvonnasta,
  Statutes.eurooppalaisesta_suojelumaarayksesta_l,
  Statutes.sotilasilmailuonnettomuuksien_tutkinna,
  Statutes.kuolemaan_johtaneiden_tapahtumien,
  Statutes.ministerioiden_muiden_viranomaisten,
  Statutes.oikeushallinnon_erityisviranomaiset_vi,
  Statutes.vihkimisoikeudesta,
  Statutes.nimettyjen_toimipaikkojen_nimeamista,
  Statutes.yhdistyneen_kuningaskunnan_valisen,
  Statutes.osallistumisesta_rikosoikeudellisen_yh,
  Statutes.tuomioistuimen_toimivallasta_tuomioide,
  Statutes.elinkautisvankien_vapauttamismenettely,
  Statutes.julkisesta_haasteesta,
  Statutes.ulosoton_viranomaisia_muutoksenhakua,
  Statutes.kuluttajien_yhteisia_etuja,
  Statutes.todistelun_turvaamisesta_teollis,
  Statutes.neuvoa_antavasta_kansanaanestyksesta,
  Statutes.ahvenanmaan_hallintotuomioistuimesta,
  Statutes.kuurojen_viittomakielisten_totuus,
  Statutes.elaintenpitokieltorekisterista,
  Statutes.yhteisista_tutkintaryhmista,
  Statutes.perustuslain_voimaantulojarjestelyista,
  Statutes.ulosottomaksuista,
  Statutes.vanhusasiavaltuutetusta,
  Statutes.kansainvalisten_parien_varallisuussuht,
  Statutes.ehdokkaiden_nimeamisesta_kansainvalist,
  Statutes.kriminologian_oikeuspolitiikan_institu,
  Statutes.tuomioistuimen_toimivallasta_tuomioide_2004,
  Statutes.turvatarkastuksista_tuomioistuimissa,
  Statutes.keskusviranomaisesta_eraissa_elatusapu,
  Statutes.matkustaja_alus_estonian,
  Statutes.jasenyyteen_liittyvista_oikeudenhoitoa,
  Statutes.oikeudenkayntiin_esitutkintaan_osallis,
  Statutes.korvauksesta_eraille_internoiduille,
  Statutes.henkilovahinkoasiain_neuvottelukunnast,
  Statutes.arvonannon_osoituksista,
  Statutes.parlamenttiin_valittavien_edustajien,
  Statutes.oikeusturvavakuutuksen_sopimusehdoista,
  Statutes.osamaksukaupasta,
  Statutes.asiakirjain_kuolettamisesta,
  Statutes.varoista_maksettavista_todistelukustan,
  Statutes.ahvenanmaan_maanhankintalaki,
  Statutes.huoltoa_hoitoa_koskevan,
  Statutes.ulkomailla_elatusapua_koskevan,
  Statutes.velvollisuudesta_saapua_toisen,
  Statutes.oikeudenkaynneista_kunnan_kuntainliito,
  Statutes.asiakirjain_lahettamisesta_tuomioistui,
  Statutes.saadoksissa_viitattavien_standardien,
  Statutes.prokuralaki,
  Statutes.oikeudenkaynneista_palveluksessa_olevi,
  Statutes.lahjanlupauslaki,
  Statutes.itsenaisyyspaivan_viettamisesta_yleise,
  Statutes.valtuuskunnasta,
  Statutes.verojen_maksujen_perimisen,
  Statutes.kansainvalisluontoiseen_irtainten_esin,
  Statutes.luottoehdoista_osamaksukaupassa,
  Statutes.ilma_alusten_vapautuksesta,
  Statutes.kiinnityksesta_ilma_aluksiin,
  Statutes.tutkinnan_toimittamisesta_pakkokeinoje,
  Statutes.virallisesta_lehdesta,
  Statutes.tiettyjen_yleisten_asiakirjojen,
  Statutes.yhdistetyn_patenttituomioistuimen_paik,
  Statutes.poikkeusolojen_sosiaali_terveydenhuoll,
  Statutes.oikeustoimen_toimituksen_todistajan,
  Statutes.toisessa_jasenvaltiossa_alkaneen,
  Statutes.elinkeinonharjoittajien_valisten_sopim,
  Statutes.ulosottokaaren_saannosten_voimaantulos,
  Statutes.saatyjen_erioikeuksien_lakkauttamisest,
  Statutes.pohjoismaisten_isyysratkaisujen_tunnus,
  Statutes.yhden_tuomarin_istunnossa,
  Statutes.eraille_kansainvalisille_elimille,
  Statutes.lisarangaistusten_poistamisesta,
  Statutes.kiintean_omaisuuden_pakkolunastuksesta,
  Statutes.osuuskuntalain_voimaanpanosta,
  Statutes.osakeyhtiolain_voimaanpanosta,
  Statutes.asunto_osakeyhtiolain_voimaanpanosta,
  Statutes.saatiolain_voimaanpanosta,
  Statutes.toimivallasta_sovellettavasta_laista,
  Statutes.vapautensa_menettaneen_henkilon,
  Statutes.yhdenvertaisuutta_koskevan_lainsaadann,
  Statutes.amerikan_yhdysvaltojen_paivana,
  Statutes.avioliittolain_voimaanpanosta,
  Statutes.perintokaaren_voimaanpanosta,
  Statutes.sotilasoikeudenkayntilain_voimaanpanos,
  Statutes.amerikan_yhdysvaltojen_valilla,
  Statutes.kansainvalisen_terrorismin_rahoituksen,
  Statutes.suullisen_todistelun_tallentamista,
  Statutes.tuomareiden_sidonnaisuus_sivutoimireki,
  Statutes.sahkoista_kiinteiston_kauppaa,
  Statutes.rikoksen_johdosta_tapahtuvasta,
  Statutes.sellaisen_lahjonnan_torjumisesta,
  Statutes.yksinkertaistetusta_menettelysta_jasen,
  Statutes.rikoksen_johdosta_tapahtuvasta_1999,
  Statutes.vankeudesta,
  Statutes.oikeusministerion_asetus_oikeusministe,
  Statutes.tutkintavankeudesta,
  Statutes.yhdyskuntaseuraamusten,
  Statutes.lainhuuto_kiinnitysrekisterista,
  Statutes.vesitalousasioista,
  Statutes.sakon,
  Statutes.oikeusavusta,
  Statutes.adoptiosta,
  Statutes.kansainvalisesta_oikeusavusta_rikosasi,
  Statutes.rikosseuraamuslaitoksesta,
  Statutes.ulosottomenettelysta,
  Statutes.syyttajalaitoksesta,
  Statutes.saatiorekisterista,
  Statutes.oikeusavun_palkkioperusteista,
  Statutes.rikosseuraamusalan_koulutuskeskuksesta,
  Statutes.syyttajanvirastosta,
  Statutes.lapsen_huoltoa_tapaamisoikeutta,
  Statutes.oikeuspalveluvirastosta_2024,
  Statutes.mikroyhdistysten_tilinpidosta
]

/-- Laki yhdistelmärangaistuksen täytäntöönpanosta (801/2017) 4 §: Home-curfew duty
    during the 1-year supervision period of a combination sentence is capped at 9 hours/day. -/
def combinationSentenceCurfewLawful (dailyCurfewHours : Nat) : Bool :=
  decide (dailyCurfewHours ≤ 9)

/-- Ryhmärakennuttamislaki (190/2015) 2 §: Group Building Act applies when the project
    builds strictly more than 3 residential dwellings (≤3 dwellings are excluded). -/
def groupBuildingActApplies (plannedDwellings : Nat) : Bool :=
  decide (plannedDwellings > 3)

/-- Laki eräiden kuluttajaluottojen välittäjistä (33/2026) 7 §: Credit intermediary fails
    fit-and-proper trustworthiness if convicted to imprisonment within 5 years or fine within 3 years. -/
def creditIntermediaryTrustworthy2026 (imprisonedWithin5Yrs finedWithin3Yrs : Bool) : Bool :=
  !imprisonedWithin5Yrs && !finedWithin3Yrs

theorem oikeusministerio_rules_and_registry :
    oikeusministerioStatutes.length = 141 ∧
    combinationSentenceCurfewLawful 9 = true ∧
    combinationSentenceCurfewLawful 10 = false ∧
    groupBuildingActApplies 4 = true ∧
    groupBuildingActApplies 3 = false ∧
    creditIntermediaryTrustworthy2026 false false = true ∧
    creditIntermediaryTrustworthy2026 true false = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Ministries.Oikeusministerio
