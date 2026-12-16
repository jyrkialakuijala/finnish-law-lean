import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of Social Affairs and Health Consolidated Expansion (114 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 114 live consolidated statutes):
- Yleistukilaki (48/2026): `/akn/fi/act/statute-consolidated/2026/48/fin@20260934`
- Laki eläkelaitoksen vakavaraisuusrajan laskemisesta ja sijoitusten hajauttamisesta (315/2015): `/akn/fi/act/statute-consolidated/2015/315/fin@20260562`
- Panostajalaki (423/2016): `/akn/fi/act/statute-consolidated/2016/423/fin@20260434`
- Eläketukilaki (1531/2016): `/akn/fi/act/statute-consolidated/2016/1531/fin@20240333`
- Julkisten alojen eläkelain voimaanpanolaki (82/2016): `/akn/fi/act/statute-consolidated/2016/82/fin@20161260`
- Laki eräiden pitkäaikaisesti työttöminä olleiden henkilöiden eläketuesta (39/2005): `/akn/fi/act/statute-consolidated/2005/39/fin@20130740`
- Laki poikkeusolojen vakuutustakuusta (408/2007): `/akn/fi/act/statute-consolidated/2007/408/fin@20230473`
- Laki Valtion lastensuojelulaitoksesta ja sen yhteydessä toimivasta koulusta (526/2026): `/akn/fi/act/statute-consolidated/2026/526/fin@20260886`
-/

namespace FinnishLaw.Ministries.SosiaaliJaTerveysministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (114 statutes). -/
def sosiaaliJaTerveysministerioStatutes : List StatuteId := [
  Statutes.yleistukilaki,
  Statutes.elakelaitoksen_vakavaraisuusrajan_lask,
  Statutes.panostajalaki,
  Statutes.elaketukilaki,
  Statutes.julkisten_alojen_elakelain,
  Statutes.pitkaaikaisesti_tyottomina_olleiden,
  Statutes.poikkeusolojen_vakuutustakuusta,
  Statutes.lastensuojelulaitoksesta_sen_yhteydess,
  Statutes.vakuutusluokista,
  Statutes.tuotteiden_esteettomyysvaatimuksista,
  Statutes.tyosuojelun_yhteistoimintahenkiloiden,
  Statutes.liikenneturvallisuusmaksusta,
  Statutes.laiva_apteekista,
  Statutes.poronhoitajien_sijaisapukokeilusta,
  Statutes.tyontekijoiden_ammatinharjoittajien_li,
  Statutes.tyoelakkeiden_tarkistamisesta_tyoelakk,
  Statutes.kuntien_hyvinvointialueiden_tyonantaja,
  Statutes.elakeoikeuden_siirtamisesta_tyoelakeja,
  Statutes.teknisten_laitteiden_vaatimustenmukais,
  Statutes.asevelvollisen_kuoltua_suoritettavasta,
  Statutes.lapsiin_liittyvien_rikosepailyjen,
  Statutes.syopasairauden_vaaraa_aiheuttaville,
  Statutes.vapaaehtoisten_lisaelakejarjestelyjen,
  Statutes.valtiontakuusta_covid_rokotteen,
  Statutes.eraissa_sotiin_liittyneissa,
  Statutes.sosiaali_terveysalan_yhdistysten,
  Statutes.yleiseurooppalaisen_yksilollisen_elake,
  Statutes.ymparistoterveydenhuollon_yhteistoimin,
  Statutes.lapseen_kohdistuneen_seksuaali,
  Statutes.sosiaalialan_osaamiskeskustoiminnasta,
  Statutes.sidonnaisuus_sivutoimirekisterista,
  Statutes.sateilyturvakeskuksesta,
  Statutes.terveyden_hyvinvoinnin_laitoksen,
  Statutes.valtionavusta_urho_kekkosen,
  Statutes.terveyden_edistamisen_maararahasta,
  Statutes.kansanelakeindeksista,
  Statutes.kansanedustajan_perhe_elakkeesta,
  Statutes.taisteluvalineiden_siviilihenkiloille,
  Statutes.ahvenanmaalla_hoidettavien_kuljetusten,
  Statutes.opiskeluun_liittyvissa_tyohon,
  Statutes.osuudesta_terveydenhuollon_valtakunnal,
  Statutes.korvauksesta_eraille_neuvostoliiton,
  Statutes.rintamaveteraanien_hammashuollon_korva,
  Statutes.rintamaveteraanien_varhaiselakkeesta,
  Statutes.tapaturmakorvausten_suorittamisesta_ke,
  Statutes.varoista_suoritettavien_perhe,
  Statutes.mielisairaaloista,
  Statutes.maailman_terveysjarjeston_kansainvalis,
  Statutes.yhdistyneen_kuningaskunnan_valisen_2022,
  Statutes.tyoelakevakuutusyhtion_toimilupamaksus,
  Statutes.sosiaaliturvasta_uruguayn_itaisen,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_pal,
  Statutes.tyontekijan_tyoelakevakuutusmaksun_pal_2006,
  Statutes.tyontekijain_elakemaksun_palkansaajan,
  Statutes.tyontekijain_elakemaksun_palkansaajan_2000,
  Statutes.tyontekijain_tyoelakemaksun_tyottomyys,
  Statutes.tyontekijain_tyoelakemaksun_tyottomyys_1995,
  Statutes.tyontekijain_tyoelakemaksun_huomioon,
  Statutes.kansanelakeindeksiin_elinkustannusinde,
  Statutes.kansanelakeindeksiin_sidottujen_etuuks,
  Statutes.kansanelakkeen_muiden_etuuksien,
  Statutes.kansanelakkeen_muiden_etuuksien_2016,
  Statutes.kansanelakelaitoksen_oikeudesta_saada,
  Statutes.kansanelakeindeksin_vuonna,
  Statutes.vakuutusyhtiolain_voimaanpanosta,
  Statutes.elakesaatioista_elakekassoista_lain,
  Statutes.kansanelakelain_voimaanpanosta,
  Statutes.tyosuojeluun_liittyvien_arviointielimi,
  Statutes.laakarin_hyvaksymisesta_luokkaan,
  Statutes.maailman_terveysjarjeston_kansainvalis_2007,
  Statutes.viron_kanssa_sosiaaliturvasopimuksen,
  Statutes.tupakoinnin_torjuntaa_koskevan,
  Statutes.luxemburgin_kanssa_sosiaaliturvasta,
  Statutes.rakennustyon_turvallisuudesta,
  Statutes.ionisoivasta_sateilysta,
  Statutes.sosiaali_terveysministerion_asetus,
  Statutes.tyoymparistosta_aluksessa,
  Statutes.sosiaali_terveysministerion_asetus_2016,
  Statutes.alusten_lastauksen_purkamisen,
  Statutes.rajaytys_louhintatyon_turvallisuudesta,
  Statutes.sosiaali_terveysministerion_asetus_2008,
  Statutes.sosiaali_terveysministerion_asetus_2024,
  Statutes.sosiaali_terveysministerion_asetus_2018,
  Statutes.hyvan_tyoterveyshuoltokaytannon_periaa,
  Statutes.terveydenhuollon_oikeusturvakeskuksest,
  Statutes.alkoholijuomien_myynnista_sen,
  Statutes.alkoholivalmisteista_denaturoimisesta,
  Statutes.asuinymparistosta_ruokahuollosta_kalas,
  Statutes.kiireellisen_hoidon_perusteista,
  Statutes.tyontekijoiden_suojelemiseksi_biologis,
  Statutes.tyopaikkojen_turvamerkeista_niiden,
  Statutes.sosiaali_terveysministerion_asetus_2015,
  Statutes.sosiaali_terveysministerion_asetus_2014,
  Statutes.sosiaali_terveysministerion_asetus_2007,
  Statutes.tyontekijoiden_suojelemisesta_melusta,
  Statutes.kemiallisista_tekijoista_tyossa,
  Statutes.maatalousyrittajien_sukupolvenvaihdose,
  Statutes.sosiaali_terveysalan_yhdistysten_2023,
  Statutes.tyontekijoiden_suojelemisesta_tarinast,
  Statutes.sairausvakuutuslain_luvun_ssa,
  Statutes.laivavaen_asuinymparistosta_aluksella,
  Statutes.tyopaikkojen_turvallisuus_terveysvaati,
  Statutes.syopasairauden_vaaraa_aiheuttavista,
  Statutes.alkoholilain,
  Statutes.ihmisen_elimien_kudoksien,
  Statutes.laivavaen_ruokahuollosta_aluksella,
  Statutes.terveydenhuollon_jarjestamissuunnitelm,
  Statutes.tyontekijoiden_suojelemiseksi_optisell,
  Statutes.sosiaali_terveysministerion_asetus_2001,
  Statutes.sosiaali_terveysministerion_asetus_2001_807,
  Statutes.laserlaitteista_niiden_tarkastuksesta,
  Statutes.sosiaali_terveysministerion_asetus_2002,
  Statutes.sosiaali_terveysministerion_asetus_2015_589,
  Statutes.alkoholijuomien_vahittaismyynnista_lah
]

/-- Panostajalaki (423/2016) 5–6 §: Blasting competency certificate requires age ≥ 20
    and a medical fitness certificate issued at most 3 months prior to application. -/
def blasterCertificateEligible (ageYears medicalCertAgeMonths : Nat) (goodRepute qualified : Bool) : Bool :=
  decide (ageYears ≥ 20 ∧ medicalCertAgeMonths ≤ 3) && goodRepute && qualified

/-- Laki eläkelaitoksen vakavaraisuusrajan laskemisesta (315/2015) 5 §: At most 5% (500 bps)
    of a pension provider's investments may be concentrated in a single real-estate asset. -/
def pensionSinglePropertyConcentrationOk (shareBps : Nat) : Bool :=
  decide (shareBps ≤ 500)

/-- Laki liikenneturvallisuusmaksusta (471/2016) 4 §: Motor insurers pay a 1.3% (13/1000)
    road-safety levy on gross motor-liability premium income. -/
def roadSafetyLevyCents (grossMotorPremiumsCents : NatCents) : NatCents :=
  (grossMotorPremiumsCents * 13) / 1000

/-- Laki poikkeusolojen vakuutustakuusta (408/2007) 2 §: State emergency insurance guarantee
    ceiling is 10 billion euros (10,000,000,000 €). -/
def emergencyInsuranceStateGuaranteeCapEuros : Nat := 10_000_000_000

theorem stm_rules_and_registry :
    sosiaaliJaTerveysministerioStatutes.length = 114 ∧
    blasterCertificateEligible 20 3 true true = true ∧
    blasterCertificateEligible 19 1 true true = false ∧
    pensionSinglePropertyConcentrationOk 500 = true ∧
    pensionSinglePropertyConcentrationOk 501 = false ∧
    roadSafetyLevyCents 1_000_000 = 13_000 ∧
    emergencyInsuranceStateGuaranteeCapEuros = 10_000_000_000 := by
  decide

end FinnishLaw.Ministries.SosiaaliJaTerveysministerio
