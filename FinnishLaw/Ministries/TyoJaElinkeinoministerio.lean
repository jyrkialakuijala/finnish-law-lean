import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of Economic Affairs and Employment Consolidated Expansion (124 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 124 live consolidated statutes):
- Ydinenergialaki (775/2026): `/akn/fi/act/statute-consolidated/2026/775/fin@`
- Patenttilaki (653/2026): `/akn/fi/act/statute-consolidated/2026/653/fin@`
- Laki alueiden kehittämisen ja Euroopan unionin alue- ja rakennepolitiikan hankkeiden rahoittamisesta (757/2021): `/akn/fi/act/statute-consolidated/2021/757/fin@20260825`
- Laki alueiden kehittämisestä ja Euroopan unionin alue- ja rakennepolitiikan toimeenpanosta (756/2021): `/akn/fi/act/statute-consolidated/2021/756/fin@20250715`
- Laki fossiilisen polttoaineen jakelun päästökaupasta (1066/2024): `/akn/fi/act/statute-consolidated/2024/1066/fin@20250491`
- Laki valtionavustuksesta yritystoiminnan kehittämiseksi vuosina 2021–2028 (758/2021): `/akn/fi/act/statute-consolidated/2021/758/fin@20250736`
- Laki merituulivoimasta talousvyöhykkeellä (937/2024): `/akn/fi/act/statute-consolidated/2024/937/fin@20251147`
- Laki Kioton mekanismien käytöstä (109/2007): `/akn/fi/act/statute-consolidated/2007/109/fin@20240370`
-/

namespace FinnishLaw.Ministries.TyoJaElinkeinoministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (124 statutes). -/
def tyoJaElinkeinoministerioStatutes : List StatuteId := [
  Statutes.ydinenergialaki_2026,
  Statutes.patenttilaki_2026,
  Statutes.alueiden_kehittamisen_alue,
  Statutes.alueiden_kehittamisesta_alue,
  Statutes.fossiilisen_polttoaineen_jakelun,
  Statutes.valtionavustuksesta_yritystoiminnan_ke,
  Statutes.merituulivoimasta_talousvyohykkeella,
  Statutes.kioton_mekanismien_kaytosta,
  Statutes.huoltovarmuuden_turvaamisesta_huoltova,
  Statutes.energiaintensiivisen_teollisuuden_sahk,
  Statutes.tekoalyjarjestelmien_valvonnasta,
  Statutes.erityisrahoitustoiminnasta_sen,
  Statutes.auktorisoiduista_teollisoikeusasiamieh,
  Statutes.tuotteiden_saattamisesta_markkinoille,
  Statutes.kolmansien_maiden_kansalaisten,
  Statutes.energiamarkkinariitalautakunnasta,
  Statutes.maa_asemista_tutkista,
  Statutes.palvelujen_tarjoamisesta,
  Statutes.valtiontukea_koskevien_saannosten,
  Statutes.tyollistymisen_monialaisesta_edistamis,
  Statutes.perintatoiminnan_harjoittajien_rekiste,
  Statutes.ravitsemisyritysten_uudelleentyollista,
  Statutes.biopolttooljyn_kayton_edistamisesta,
  Statutes.maakaasun_siirtoverkonhaltijan_eriytta,
  Statutes.tuoteryhmia_ilmoitetuista_laitoksista,
  Statutes.hiilen_energiakayton_kieltamisesta,
  Statutes.tyoehtosopimuksen_yleissitovuuden_vahv,
  Statutes.mittayksikoista_mittanormaalijarjestel,
  Statutes.jalkineiden_tekstiilituotteiden_vaatim,
  Statutes.tilintarkastajan_vuosimaksusta_laadunv,
  Statutes.sahko_maakaasuverkkomaksuista,
  Statutes.vakauttamistakauksista,
  Statutes.brexit_mukautusvarauksen_kansallisesta,
  Statutes.luonnontuotteita_keraavien_ulkomaalais,
  Statutes.konfliktimineraalien_niiden_malmien,
  Statutes.aerosolien_vaatimustenmukaisuudesta,
  Statutes.kilpailuoikeudellisista_vahingonkorvau,
  Statutes.eurooppalaisesta_alueellisen_yhteistyo,
  Statutes.yrityksia_taloudellisen_toiminnan,
  Statutes.julkishallinnon_talouden_tilintarkastu,
  Statutes.yhteistoiminta_asiamiehesta,
  Statutes.ulkomaankaupan_hallinnosta_tarkkailu,
  Statutes.henkilostorahaston_valvontamaksusta,
  Statutes.matkapalveluyhdistelmien_tarjoajan_val,
  Statutes.polttoturpeen_turvavarastoista,
  Statutes.sahkontoimitussopimusten_vertailuvalin,
  Statutes.hiilirajamekanismia_koskevan_toimeenpa,
  Statutes.kaivannaisteollisuutta_puunkorjuuta_aa,
  Statutes.saation_valvontamaksusta,
  Statutes.varoista_korvattavista_merimiesten,
  Statutes.geologian_tutkimuskeskuksesta,
  Statutes.taloudelliseen_toimintaan_myonnettavan,
  Statutes.yhteista_etua_koskevien,
  Statutes.maanpuolustusvelvollisuutta_tayttavan,
  Statutes.teollisuustuki_oy_nimisesta,
  Statutes.suoran_lisaelakejarjestelyn_turvaamise,
  Statutes.tsekin_viron_latvian,
  Statutes.paaomatakuista,
  Statutes.kriittisia_raaka_aineita,
  Statutes.kasityo_teollisuustuotteiden_maantiete,
  Statutes.elinkeinotoimintalaki,
  Statutes.teknillisen_tutkimuskeskuksen_osakkuus,
  Statutes.tukea_koskevien_saannosten,
  Statutes.edellytyksista_osallistua_tietyissa,
  Statutes.teknillisen_tutkimuskeskuksen_asiantun,
  Statutes.geologian_tutkimuskeskuksen_kemian,
  Statutes.elinkeinoalojen_valtiontakauksista,
  Statutes.maanpuolustukselle_merkityksellisista,
  Statutes.tutkimustarkoituksessa_siirrettavan_ka,
  Statutes.energiaperuskirjaa_koskevan_tulkinnast,
  Statutes.tyolomajarjestelya_japanin_kanssa,
  Statutes.yhteistyosta_kilpailuasioissa_tehdysta,
  Statutes.avaruuteen_lahetettyjen_esineiden,
  Statutes.valtioneuvoston_oikeudesta_luovuttaa,
  Statutes.tyovoimapalveluiden_lain_siihen,
  Statutes.kansainvalisesta_energiaohjelmasta_maa,
  Statutes.yksityisten_yritysten_muiden,
  Statutes.yhteistyosta_ydinenergian_rauhanomaise,
  Statutes.norjan_valilla_tavaroiden,
  Statutes.rajahteiden_valmistuksen_varastoinnin,
  Statutes.nestekaasulaitosten_turvallisuusvaatim,
  Statutes.sahkontoimitusten_selvityksesta_mittau,
  Statutes.vaarallisten_kemikaalien_kasittelyn,
  Statutes.tyo_elinkeinoministerion_asetus,
  Statutes.rajahteiden_valmistuksen_kasittelyn,
  Statutes.kaivostoiminnasta,
  Statutes.maakaasun_kasittelyn_turvallisuudesta,
  Statutes.kaupparekisterista,
  Statutes.alueiden_kehittamisen_alue_2021,
  Statutes.ydinlaitoksista,
  Statutes.maakaasun_toimitusten_selvityksesta,
  Statutes.lelujen_turvallisuudesta,
  Statutes.vakausasetus,
  Statutes.rakennerahastoista_osarahoitettavien_k,
  Statutes.alueiden_kehittamisen_rakennerahastoha,
  Statutes.hyodyllisyysmallioikeudesta,
  Statutes.elinvoimakeskuksista_tyollisyys_kehitt,
  Statutes.pien_mikroyrityksen_tilinpaatoksessa,
  Statutes.tyo_elinkeinoministerion_asetus_2015,
  Statutes.valtionavustuksesta_yritystoiminnan_ke_2021,
  Statutes.investointituesta_kehittamistuesta_maa,
  Statutes.ydinjatehuollosta,
  Statutes.alue_rakennepolitiikan_rahastoista,
  Statutes.painelaitteista,
  Statutes.alueiden_kehittamisesta_rakennerahasto,
  Statutes.alueiden_kehittamisesta_alue_2021,
  Statutes.jalometallituotteista,
  Statutes.julkisista_tyovoimapalveluista,
  Statutes.kaivosturvallisuudesta,
  Statutes.yksinoikeudesta_integroidun_piirin,
  Statutes.alueellisesta_kuljetustuesta_vuosina,
  Statutes.energiatuen_myontamisen_yleisista,
  Statutes.alueellisesta_kuljetustuesta_vuosina_2022,
  Statutes.kuorma_linja_auton,
  Statutes.teollisuuden_bioperaisen_hiilidioksidi,
  Statutes.teollisuuden_tuotantoprosessien_vahahi,
  Statutes.laivanrakennuksen_innovaatioihin_myonn,
  Statutes.painelaiteturvallisuudesta,
  Statutes.mittauslaitteista,
  Statutes.energiaintensiivisen_teollisuuden_sahk_2022,
  Statutes.tuontipolttoaineiden_velvoitevarastoin,
  Statutes.jakeluvelvoitteen_joustomekanismista,
  Statutes.uusiutuvan_energian_uuden,
  Statutes.ydinjatehuoltorahastosta
]

/-- Laki huoltovarmuuden turvaamisesta ja Huoltovarmuuskeskuksesta (107/2026) 2 §:
    The Security of Supply Council is appointed by the Government for at most 3 years. -/
def supplyCouncilTermLawful2026 (termYears : Nat) : Bool :=
  decide (1 ≤ termYears ∧ termYears ≤ 3)

/-- Laki eräiden tekoälyjärjestelmien valvonnasta (1377/2025) & Ydinenergialaki (775/2026) &
    Patenttilaki (653/2026): Statutory domain mapping for 2025–2026 TEM flagship reforms. -/
inductive TemFlagship2026 | aiActSupervision | nuclearEnergy2026 | patentAct2026 | offshoreWindEez
  deriving DecidableEq, Repr, BEq

def temFlagshipStatute (f : TemFlagship2026) : StatuteId :=
  match f with
  | .aiActSupervision => Statutes.tekoalyjarjestelmien_valvonnasta
  | .nuclearEnergy2026 => Statutes.ydinenergialaki_2026
  | .patentAct2026 => Statutes.patenttilaki_2026
  | .offshoreWindEez => Statutes.merituulivoimasta_talousvyohykkeella

theorem tem_rules_and_registry :
    tyoJaElinkeinoministerioStatutes.length = 124 ∧
    supplyCouncilTermLawful2026 3 = true ∧
    supplyCouncilTermLawful2026 4 = false ∧
    temFlagshipStatute .aiActSupervision = Statutes.tekoalyjarjestelmien_valvonnasta ∧
    temFlagshipStatute .nuclearEnergy2026 = Statutes.ydinenergialaki_2026 := by
  decide

end FinnishLaw.Ministries.TyoJaElinkeinoministerio
