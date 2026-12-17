import FinnishLaw.Core.ProvenanceExpandedAM
import FinnishLaw.Core.ProvenanceExpandedAN
import FinnishLaw.Core.ProvenanceExpandedAO
import FinnishLaw.Core.ProvenanceExpandedAP
import FinnishLaw.Core.ProvenanceExpandedAQ
import FinnishLaw.Core.ProvenanceExpandedAR
import FinnishLaw.Core.ProvenanceExpandedAS
import FinnishLaw.Core.ProvenanceExpandedAT
import FinnishLaw.Core.Time

/-!
# Ministry of Education & Culture Official Decisions & Annals Expansion (297 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 297 live consolidated statutes):
- Asetus niistä määrärahoista kansakoululaitosta varten, jotka ovat suostuntarahastosta suoritettavat vuonna 1912 (6-001/1912): `/akn/fi/act/statute-consolidated/1912/6-001/fin@19120006`
- Asetus erinäisten virkojen perustamisesta Keisarillisen Aleksanterin- yliopiston kotieläinopilliseen, hygieniseen ja maantieteelliseen laitokseen. (24-001/1911): `/akn/fi/act/statute-consolidated/1911/24-001/fin@19110024`
- Asetus niistä määrärahoista kansakoululaitosta ja erinäisiä sivistystarkoituksia varten, jotka ovat suostuntarahastosta suoritettavat vuonna 1911 (2-001/1911): `/akn/fi/act/statute-consolidated/1911/2-001/fin@19110002`
- Asetus niistä määrärahoista kansakoululaitosta ja erinäisiä sivistystarkoituksia varten, jotka suostuntarahastolle 12/25 p:nä toukokuuta 1910 Armossa vahvistetun budjetin mukaan ovat mainitusta rahastosta suoritettavat vuonna 1910 (58-000/1910): `/akn/fi/act/statute-consolidated/1910/58-000/fin@19100058`
- Asetus vahtimestarinviran perustamisesta Keisarillisen Aleksanterin- Yliopiston maantieteelliseen laitokseen sekä lämmittäjäntoimen perustamisesta Yliopiston fysikaaliseen laitokseen (15-001/1910): `/akn/fi/act/statute-consolidated/1910/15-001/fin@19100015`
- Asetus Keisarillisen Aleksanderin-Yliopiston vakinaisten professorien ja Yliopiston yleisen kirjaston kirjastonhoitajan palkkaetujen parantamisesta (43-000/1910): `/akn/fi/act/statute-consolidated/1910/43-000/fin@19100043`
- Asetus Keisarillisen Aleksanderin-Yliopiston kirjaston venäläistä kirjallisuutta varten kirjastonhoitajan palkkauksen korottamisesta (20-001/1910): `/akn/fi/act/statute-consolidated/1910/20-001/fin@19100020`
- Asetus Keisarillisen Aleksanderin-Yliopiston mielentautiopin ylimääräisen professorin eläkkeestä (56-001/1910): `/akn/fi/act/statute-consolidated/1910/56-001/fin@19100056`
-/

namespace FinnishLaw.Annals.OpetusJaKulttuuriministerioVuosikirja

open FinnishLaw.Core

private def opetusJaKulttuuriministerioVuosikirjaStatutesPart1 : List StatuteId := [
  Statutes.niista_maararahoista_kansakoululaito,
  Statutes.erinaisten_virkojen_perustamisesta_1911,
  Statutes.niista_maararahoista_kansakoululaito_1911,
  Statutes.niista_maararahoista_kansakoululaito_1910,
  Statutes.vahtimestarinviran_perustamisesta_ke,
  Statutes.keisarillisen_aleksanderin_yliopisto,
  Statutes.keisarillisen_aleksanderin_yliopisto_1910,
  Statutes.keisarillisen_aleksanderin_yliopisto_1910_56_001,
  Statutes.oulun_kaupungin_merikoulun,
  Statutes.uuden_vahtimestarintoimen_perustamis,
  Statutes.luonnonhistorian_maantiedon_yliopett,
  Statutes.neljannen_kansakouluntarkastajanvira,
  Statutes.erinaisista_muutoksista_annettuun,
  Statutes.keisarillisen_aleksanterin_yliopisto_1909,
  Statutes.sisaltava_muutettuja_maarayksia,
  Statutes.muutettuja_maarayksia_koulutoimen,
  Statutes.virkojen_asettamisesta_vakinaiselle,
  Statutes.carl_fredrik_packalenin,
  Statutes.uuden_amanuensinviran_perustamisesta,
  Statutes.fonetikan_opettajanviran_perustamise,
  Statutes.erinaisista_muutoksista_lisayksista,
  Statutes.suomalaisen_vertailevan_kansanrunoud,
  Statutes.uusien_virkojen_perustamisesta_1908,
  Statutes.germanilaisen_romanilaisen_filologia,
  Statutes.viransijaisen_palkkiosta_avoimen,
  Statutes.keisarillisen_aleksanderin_yliopisto_1908,
  Statutes.muutettuja_maarayksia_keisarillisen,
  Statutes.uuden_suomenkielisen_viisiluokkaisen,
  Statutes.maalaiskansakoulujen_opettajiston_pa,
  Statutes.muutettuja_maarayksia_tutkinnoista,
  Statutes.keisarillisen_aleksanderin_yliopisto_1907,
  Statutes.kahden_assistentinviran_perustamises_1907,
  Statutes.osittaisista_muutoksista_p,
  Statutes.s_muutoksia_turun,
  Statutes.siita_etta_farmaseuttisesta,
  Statutes.keisarillisen_aleksanderin_yliopisto_1907_15_001,
  Statutes.uusien_amanuensivirkojen_uuden,
  Statutes.assistentinviran_perustamisesta_alek,
  Statutes.muutoksista_koulutoimen_ylihallituks,
  Statutes.ylemman_metsanhoito_opetuksen,
  Statutes.kansantaloustieteen_professorinviran,
  Statutes.aleksanderin_yliopiston_filosofisen,
  Statutes.keisarillisen_aleksanderin_yliopisto_1906,
  Statutes.siita_miten_venajan,
  Statutes.niille_tyttokoulun_naispuolisille,
  Statutes.siita_etta_muutamat,
  Statutes.lisayksista_voimassa_oleviin,
  Statutes.suomenmaan_valtiosaatyjen_valtiopaiv,
  Statutes.helsingin_turun_teollisuuskoulujen,
  Statutes.tornion_raahen_loviisan,
  Statutes.suomalaisen_lakikielen_apulaisenvira_1906,
  Statutes.keisarillisen_aleksanderin_yliopisto_1906_66_001,
  Statutes.valiaikaisten_suomenkielisten_tyttok,
  Statutes.kolmannen_kansakouluntarkastajan_vir,
  Statutes.kuuden_uuden_piiritarkastajan_1906,
  Statutes.valiaikaisten_ammattiosastojen_perus,
  Statutes.suuriruhtinaanmaan_tyttokoulujen_joh,
  Statutes.vapaan_asunnon_antamisesta,
  Statutes.muutoksia_erinaisiin_osiin_1905,
  Statutes.palkkauksen_maaraamista_keisarillise,
  Statutes.maararahoja_suostuntavaroista_kansak,
  Statutes.uuden_suomenkielisen_viisiluokkaisen_1905,
  Statutes.elakkeen_antamisesta_maaseutujen,
  Statutes.muutoksesta_koulutoimen_menosaantoih,
  Statutes.oulun_ruotsalaisen_tyttokoulun,
  Statutes.muutoksia_keisarillisen_aleksanderin,
  Statutes.asistentinviran_perustamisesta_keisa,
  Statutes.suomenkielen_ottamisesta_opetuskiele,
  Statutes.ylimaaraisen_korva_nena,
  Statutes.muutoksista_osiin_polyteknilliselle,
  Statutes.siita_etta_keisarillisen,
  Statutes.lisayksesta_olevain_kreikkalais,
  Statutes.assistentinvirkojen_perustamisesta_a,
  Statutes.lukusuunnitelmain_vahvistamisesta_kl,
  Statutes.muutamista_muutoksista_kouluviraston,
  Statutes.kreikkalais_katolisten_pappien,
  Statutes.sisaltava_muutoksen_farmaseuttista,
  Statutes.valtionosuuden_perusteena_kaytettavi_1999,
  Statutes.maksullisena_palvelutoimintana_jarje,
  Statutes.opetusministerion_paatos_adventtikir
]

private def opetusJaKulttuuriministerioVuosikirjaStatutesPart2 : List StatuteId := [
  Statutes.opetusministerion_paatos_kimbangun,
  Statutes.opetusministerion_paatos_bosnialaine,
  Statutes.valtionosuuden_perusteena_kaytettavi_1998,
  Statutes.maksullisena_palvelutoimintana_jarje_1998,
  Statutes.opetusministerion_paatos_tallentamat,
  Statutes.opetusministerion_paatos_vapaakirkko,
  Statutes.opetusministerion_paatos_baptistiyhd,
  Statutes.opetusministerion_paatos_islamin,
  Statutes.opetusministerion_paatos_vietnamilai,
  Statutes.opetusministerion_paatos_vapaa,
  Statutes.opetusministerion_paatos_espoon,
  Statutes.opetusministerion_paatos_islamilaine_1998,
  Statutes.opetusministerion_paatos_buddhalaine,
  Statutes.opetusministerion_paatos_keski,
  Statutes.opetusministerion_paatos_vaasan,
  Statutes.opetusministerion_paatos_islamin_1998,
  Statutes.opetusministerion_paatos_gurdwara,
  Statutes.opetusministerion_paatos_the,
  Statutes.opetusministerion_paatos_islamilaine_1998_659,
  Statutes.opetusministerion_paatos_anglikaanin,
  Statutes.opetusministerion_paatos_islamin_1998_681,
  Statutes.opintotukilaissa_tarkoitettujen_maar,
  Statutes.valtionosuuden_perusteena_olevien,
  Statutes.valtionosuuden_perusteena_olevien_1997,
  Statutes.valtionosuuden_perusteena_olevien_1997_917,
  Statutes.opetusministerion_paatos_tallentamat_1997,
  Statutes.opetusministerion_paatos_tallentamat_1996,
  Statutes.opetusministerion_paatos_vihkimisoik,
  Statutes.opetusministerion_paatos_tallentamat_1995,
  Statutes.valtionosuuden_perusteena_olevien_1995,
  Statutes.opetusministerion_paatos_vora,
  Statutes.opetusministerion_paatos_helsinki,
  Statutes.opetusministerion_paatos_helsingin,
  Statutes.opetusministerion_paatos_opetushalli,
  Statutes.valtionosuuden_perusteena_olevien_1994,
  Statutes.valtionosuutta_saavien_liikunnan,
  Statutes.valtionosuuden_perusteena_olevien_1994_872,
  Statutes.opetusministerion_paatos_tallentamat_1994,
  Statutes.opetusministerion_hallinnonalan_eraa,
  Statutes.opetusministerion_hallinnonalan_eraa_1994,
  Statutes.ammatillisen_koulutuksen_koulutuspit,
  Statutes.kansanopistojen_perustamishankkeista,
  Statutes.opetusministerion_paatos_islam,
  Statutes.opetusministerion_paatos_islam_1994,
  Statutes.opetusministerion_paatos_vihkimisoik_1994,
  Statutes.opetusministerion_paatos_vihkimisoik_1994_798,
  Statutes.opetusministerion_paatos_adventtikir_1994,
  Statutes.opetusministerion_paatos_spaso,
  Statutes.lunastuksesta_joka_suoritetaan,
  Statutes.opetusministerion_paatos_lunastukses,
  Statutes.korkeakouluopiskelijoiden_opintotuen,
  Statutes.opetusministerion_paatos_tallentamat_1993,
  Statutes.korkeakouluopiskelijoille_ulkomailla,
  Statutes.aikuisopintotuesta,
  Statutes.opetusministerion_paatos_venajan,
  Statutes.opetusministerion_paatos_vihkimisoik_1993,
  Statutes.valtionosuuden_perusteena_olevien_1992,
  Statutes.tyonantajalle_maksettavasta_koulutus,
  Statutes.opetusministerion_paatos_tallentamat_1992,
  Statutes.kirjastorakennusten_normaalihinnoist,
  Statutes.opetusministerion_eraan_viran_1992,
  Statutes.opetusministerion_paatos_vihkimisoik_1992,
  Statutes.liikuntaneuvostosta,
  Statutes.ammatillisten_erikoisoppilaitosten_k,
  Statutes.tyonantajalle_maksettavasta_koulutus_1991,
  Statutes.opetusministerion_paatos_tallentamat_1991,
  Statutes.opetusministerion_paatos_seitsemanne,
  Statutes.ammatillisen_aikuiskoulutuskeskuksen,
  Statutes.tyonantajalle_maksettavasta_koulutus_1990,
  Statutes.opetusministerion_paatos_tallentamat_1990,
  Statutes.kirjastorakennusten_normaalihinnoist_1990,
  Statutes.opetusministerion_paatos_virallisten,
  Statutes.opetusministerion_paatos_tallentamat_1989,
  Statutes.tyonantajalle_maksettavasta_koulutus_1989,
  Statutes.ammatillisista_erityisoppilaitoksist_1989,
  Statutes.ammatillisen_koulutuksen_valiaikaise,
  Statutes.kirjastorakennusten_suunnittelun_rak,
  Statutes.peruskoulu_lukiorakennusten_suunnitt,
  Statutes.ammattikasvatushallituksen_hallinnas,
  Statutes.peruskoulun_lukion_yleisen
]

private def opetusJaKulttuuriministerioVuosikirjaStatutesPart3 : List StatuteId := [
  Statutes.opetusministerion_paatos_tallentamat_1988,
  Statutes.tyonantajalle_maksettavasta_koulutus_1988,
  Statutes.peruskoulun_lukion_huonetilojen,
  Statutes.kirjastorakennusten_normaalihinnoist_1988,
  Statutes.opetusministerion_paatos_tekijanoike,
  Statutes.hyvityssakkojen_enimmaismaarien_tark_1988,
  Statutes.peruskoulun_lukion_yleisen_1987,
  Statutes.opetusministerion_paatos_tallentamat_1987,
  Statutes.tyonantajalle_maksettavasta_koulutus_1987,
  Statutes.opetusministerion_paatos_islamilaine_1987,
  Statutes.opetusministerion_paatos_vihkimisoik_1987,
  Statutes.paatos_opintotukilaissa_tarkoitettuj,
  Statutes.paatos_taidekilpailupalkintojen_vero,
  Statutes.paatos_peruskoulun_lukion,
  Statutes.paatos_peruskoulurakennusten_suunnit,
  Statutes.paatos_kirjastorakennusten_suunnitte,
  Statutes.paatos_tyonantajalle_maksettavasta,
  Statutes.paatos_metodistikirkko_metodistkyrka,
  Statutes.paatos_islam_seurakunta,
  Statutes.paatos_myohempien_aikojen,
  Statutes.paatos_pienen_keskisuuren,
  Statutes.paatos_jumalan_seurakunta,
  Statutes.maksuttoman_koulukuljetuksen_kouluma,
  Statutes.paatos_taidekilpailupalkintojen_vero_1985,
  Statutes.tyonantajalle_maksettavasta_koulutus_1985,
  Statutes.paatos_tyollisyyskoulutukseen_osalli,
  Statutes.paatos_lukion_oppilaiden,
  Statutes.paatos_kunnan_peruskoulun,
  Statutes.paatos_peruskoulurakennusten_suunnit_1985,
  Statutes.paatos_kirjastorakennusten_suunnitte_1985,
  Statutes.paatos_ulkomailla_asuvan,
  Statutes.paatos_vapaakirkko_nimisen,
  Statutes.paatos_kunnan_peruskoulun_1984,
  Statutes.paatos_peruskoulurakennusten_suunnit_1984,
  Statutes.paatos_kirjastorakennusten_suunnitte_1984,
  Statutes.paatos_taidekilpailupalkintojen_vero_1984,
  Statutes.paatos_tyonantajalle_maksettavasta_1984,
  Statutes.paatos_helsingin_juutalainen,
  Statutes.paatos_ortodoksisen_pyhan,
  Statutes.paatos_kristillisten_tekojen,
  Statutes.paatos_kunnan_peruskoulun_1983,
  Statutes.paatos_peruskoulurakennusten_suunnit_1983,
  Statutes.paatos_kirjastorakennusten_suunnitte_1983,
  Statutes.paatos_tyonantajalle_maksettavasta_1983,
  Statutes.paatos_vartijan_koulutuksesta,
  Statutes.paatos_kurssiaikana_palkkaa,
  Statutes.paatos_kunnan_peruskoulun_1982,
  Statutes.paatos_kunnan_peruskoulun_1982_94,
  Statutes.paatos_peruskoulurakennusten_suunnit_1982,
  Statutes.paatos_kirjastorakennusten_suunnitte_1982,
  Statutes.paatos_ilmaisen_kouluun,
  Statutes.paatos_kodinhoitajien_ammatillisen,
  Statutes.paatos_peruskoulurakennusten_suunnit_1981,
  Statutes.paatos_kirjastojen_suunnittelun,
  Statutes.paatos_tampereen_juutalainen,
  Statutes.paatos_niista_perusteista_1980,
  Statutes.paatos_kunnan_peruskoulun_1980,
  Statutes.paatos_kunnan_peruskoulun_1980_196,
  Statutes.paatos_ilmaisen_kouluun_1980,
  Statutes.paatos_kirjastorakennusten_huoneisto,
  Statutes.paatos_peruskoulurakennusten_piirust,
  Statutes.paatos_tikkurilan_helluntaiseurakunt,
  Statutes.paatos_uusapostolinen_kirkko,
  Statutes.paatos_niista_perusteista_1979,
  Statutes.paatos_kunnan_peruskoulun_1979,
  Statutes.paatos_vihkimisoikeuden_myontamisest_1979,
  Statutes.paatos_kirjastorakennusten_huoneisto_1979,
  Statutes.paatos_peruskoulurakennusten_piirust_1979,
  Statutes.paatos_peruskoulurakennusten_kunnoss,
  Statutes.paatos_peruskoulurakennuksen_arvon,
  Statutes.paatos_sibelius_akatemian,
  Statutes.paatos_tikkurilan_helluntaiseurakunt_1979,
  Statutes.paatos_kirjastohuoneistojen_lammitys,
  Statutes.paatos_kirjastorakennusten_huoneisto_1979_443,
  Statutes.paatos_peruskoulurakennusten_piirust_1978,
  Statutes.paatos_kulttuuriesineiden_maastavien,
  Statutes.paatos_kansakoulurakennusten_perusko,
  Statutes.paatos_niista_perusteista_1978_813,
  Statutes.paatos_kirjastorakennusten_huoneisto_1978,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1978
]

private def opetusJaKulttuuriministerioVuosikirjaStatutesPart4 : List StatuteId := [
  Statutes.paatos_kirjastorakennusten_huoneisto_1978_221,
  Statutes.paatos_niista_perusteista_1977,
  Statutes.paatos_kansakoulurakennusten_perusko_1977,
  Statutes.paatos_kansakoulurakennusten_perusko_1977_332,
  Statutes.paatos_niista_perusteista_1977_1084,
  Statutes.paatos_niista_perusteista_1977_41,
  Statutes.paatos_kirjastorakennusten_huoneisto_1977,
  Statutes.paatos_opetusministerion_hallinnonal,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1977,
  Statutes.paatos_kirjastorakennusten_huoneisto_1977_345,
  Statutes.paatos_kouluhallituksen_eraan,
  Statutes.paatos_ilmaisen_majoituksen,
  Statutes.paatos_kansakoulurakennusten_perusko_1976,
  Statutes.paatos_kansakoulurakennusten_perusko_1976_451,
  Statutes.paatos_ammatillisen_peruskoulutuksen,
  Statutes.paatos_niista_perusteista_1976_1036,
  Statutes.paatos_islannin_norjan,
  Statutes.paatos_kauppaloille_kansakoululaitok,
  Statutes.paatos_kirjastorakennusten_huoneisto_1976,
  Statutes.paatos_yleisten_ammattikoulujen,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1976,
  Statutes.paatos_kirjastorakennusten_huoneisto_1976_253,
  Statutes.paatos_kehitysalueiden_koulutusavust,
  Statutes.paatos_kansakoulurakennusten_perusko_1975,
  Statutes.paatos_jyvaskylan_yliopiston,
  Statutes.paatos_kirjastorakennusten_huoneisto_1975,
  Statutes.paatos_kansakoulurakennusten_perusko_1975_636,
  Statutes.paatos_niista_perusteista_1975_815,
  Statutes.paatos_niista_perusteista_1975_17,
  Statutes.paatos_niista_perusteista_1975_732,
  Statutes.paatos_kauppaloille_kansakoululaitok_1975,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1975,
  Statutes.paatos_kirjastorakennusten_huoneisto_1975_498,
  Statutes.paatos_joensuun_korkeakoulun,
  Statutes.paatos_joensuun_korkeakoulun_1974,
  Statutes.paatos_kansakoulurakennusten_perusko_1974,
  Statutes.paatos_kansakoulurakennusten_perusko_1974_337,
  Statutes.paatos_kauppaloille_kansakoululaitok_1974,
  Statutes.paatos_niista_perusteista_1974_358,
  Statutes.paatos_vihkimisoikeuden_myontamisest_1974,
  Statutes.paatos_vihkimisoikeuden_myontamisest_1974_409,
  Statutes.paatos_kirjastorakennusten_huoneisto_1974,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1974,
  Statutes.paatos_kirjastorakennusten_huoneisto_1974_460,
  Statutes.paatos_oulun_yliopiston,
  Statutes.paatos_helsingin_yliopiston,
  Statutes.paatos_kirjastorakennusten_huoneisto_1973,
  Statutes.paatos_jyvaskylan_yliopiston_1973,
  Statutes.paatos_joensuun_korkeakoulun_1973,
  Statutes.paatos_maalaiskuntien_kauppaloiden,
  Statutes.paatos_kansakoulurakennusten_perusko_1973,
  Statutes.paatos_niista_perusteista_1973,
  Statutes.paatos_niista_perusteista_1973_319,
  Statutes.paatos_jyvaskylan_yliopistossa,
  Statutes.paatos_kirjastohuoneistojen_lammitys_1973,
  Statutes.paatos_kirjastorakennusten_huoneisto_1973_519,
  Statutes.paatos_ahtavan_baptistiseurakunta
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (297 statutes). -/
def opetusJaKulttuuriministerioVuosikirjaStatutes : List StatuteId :=
  opetusJaKulttuuriministerioVuosikirjaStatutesPart1 ++ opetusJaKulttuuriministerioVuosikirjaStatutesPart2 ++ opetusJaKulttuuriministerioVuosikirjaStatutesPart3 ++ opetusJaKulttuuriministerioVuosikirjaStatutesPart4

private theorem opetusJaKulttuuriministerioVuosikirjaStatutes_length : opetusJaKulttuuriministerioVuosikirjaStatutes.length = 297 := by
  simp only [opetusJaKulttuuriministerioVuosikirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force dates for flagship OKM education & copyright decisions:
    - Education & Library Unit Prices Decision (925/1999): 1.1.2000
    - Blank Audio/Video Media Copyright Levy Decision (1178/1998): 1.1.1999
    - Student Financial Aid Amounts Decision (1122/1997): 1.1.1998 -/
inductive OKMVuosikirjaInstrument where
  | educationUnitPrices1999
  | blankMediaCopyrightLevy1998
  | studentAidAmounts1997
  deriving DecidableEq, Repr

def okmVuosikirjaStatute : OKMVuosikirjaInstrument → StatuteId
  | .educationUnitPrices1999 => Statutes.valtionosuuden_perusteena_kaytettavi_1999
  | .blankMediaCopyrightLevy1998 => Statutes.opetusministerion_paatos_tallentamat
  | .studentAidAmounts1997 => Statutes.opintotukilaissa_tarkoitettujen_maar

def okmVuosikirjaEntryDate : OKMVuosikirjaInstrument → Date
  | .educationUnitPrices1999 => { year := 2000, month := 1, day := 1 }
  | .blankMediaCopyrightLevy1998 => { year := 1999, month := 1, day := 1 }
  | .studentAidAmounts1997 => { year := 1998, month := 1, day := 1 }

def isOKMVuosikirjaInForceOn (inst : OKMVuosikirjaInstrument) (d : Date) : Bool :=
  decide (okmVuosikirjaEntryDate inst ≤ d)

theorem okm_vuosikirja_rules_and_registry :
    opetusJaKulttuuriministerioVuosikirjaStatutes.length = 297 ∧
    (okmVuosikirjaStatute .blankMediaCopyrightLevy1998).rank = .ministryDecree ∧
    isOKMVuosikirjaInForceOn .blankMediaCopyrightLevy1998 { year := 1999, month := 1, day := 1 } = true ∧
    isOKMVuosikirjaInForceOn .educationUnitPrices1999 { year := 1999, month := 12, day := 31 } = false := by
  exact ⟨opetusJaKulttuuriministerioVuosikirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Annals.OpetusJaKulttuuriministerioVuosikirja
