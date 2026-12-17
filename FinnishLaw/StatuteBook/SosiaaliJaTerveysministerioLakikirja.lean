import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of Social Affairs & Health Statute-Book Expansion (103 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 103 live consolidated statutes):
- Asetus maatalousyrittäjän lomituspalveluista (1679/1995): `/akn/fi/act/statute-consolidated/1995/1679/fin@`
- Asetus vuonna 1995 kertyvien sosiaaliturvamaksujen jakautumasta (127/1995): `/akn/fi/act/statute-consolidated/1995/127/fin@`
- Laki työnantajan lapsilisämaksun ja vakuutetun kansaneläkevakuutusmaksun perimättä jättämisestä vuodelta 1996 (1362/1995): `/akn/fi/act/statute-consolidated/1995/1362/fin@`
- Laki tapaturma- ja liikennevakuutuslaitoksilta vuodelta 1996 perittävästä maksusta (1267/1995): `/akn/fi/act/statute-consolidated/1995/1267/fin@`
- Asetus terveydenhuollon laitteista ja tarvikkeista (1506/1994): `/akn/fi/act/statute-consolidated/1994/1506/fin@20090807`
- Laki työntekijäin työeläkemaksun ja työttömyysvakuutusmaksun huomioon ottamisesta eräissä päivärahoissa (761/1994): `/akn/fi/act/statute-consolidated/1994/761/fin@`
- Asetus vakuutusyhdistystarkastuksesta (1141/1994): `/akn/fi/act/statute-consolidated/1994/1141/fin@`
- Laki vuodelta 1995 suoritettavasta sairausvakuutusmaksusta (1401/1994): `/akn/fi/act/statute-consolidated/1994/1401/fin@19941403`
-/

namespace FinnishLaw.StatuteBook.SosiaaliJaTerveysministerioLakikirja

open FinnishLaw.Core

private def sosiaaliJaTerveysministerioLakikirjaStatutesPart1 : List StatuteId := [
  Statutes.maatalousyrittajan_lomituspalveluist,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1995,
  Statutes.tyonantajan_lapsilisamaksun_vakuutet,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_1995,
  Statutes.terveydenhuollon_laitteista_tarvikke_1994,
  Statutes.tyontekijain_tyoelakemaksun_tyottomy,
  Statutes.vakuutusyhdistystarkastuksesta,
  Statutes.vuodelta_suoritettavasta_sairausvaku_1994,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1994,
  Statutes.tyontekijain_elakelain_n_1994,
  Statutes.elaketuloa_saavan_henkilon,
  Statutes.tyottomyysturvaetuuksien_poikkeuksel,
  Statutes.kansanelakelaissa_saadettyjen_elakke,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_1994,
  Statutes.tyonantajan_lapsilisamaksun_perimatt,
  Statutes.tyontekijain_elakelain_lyhytaikaisis,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1993,
  Statutes.tyontekijain_tyoelakemaksun_tyottomy_1993,
  Statutes.elaketuloa_saavan_henkilon_1993,
  Statutes.talousalueesta_tehdyn_sopimuksen_1993,
  Statutes.talousalueesta_tehdyn_sopimuksen_1993_1645,
  Statutes.kansanelakelaissa_saadettyjen_elakke_1993,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_1993,
  Statutes.tyontekijain_elakelain_n_1993,
  Statutes.tyonantajan_lapsilisamaksun_perimatt_1993,
  Statutes.yksityisen_tyonantajan_kansanelakema,
  Statutes.vuodelta_suoritettavasta_sairausvaku_1993,
  Statutes.sosiaaliturvan_tutkimus_kehittamisto,
  Statutes.tapaturmavirastosta,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1992,
  Statutes.eraan_viran_siirtamisesta,
  Statutes.sosiaali_terveysministerion_hallinno,
  Statutes.elaketuloa_saavan_henkilon_1992,
  Statutes.siirtymamaksusta_muutettaessa_virast,
  Statutes.tapaturma_liikennevakuutuslaitoksilt_1992,
  Statutes.tyontekijain_elakelain_n_1992,
  Statutes.tyonantajan_lapsilisamaksun_perimatt_1992,
  Statutes.aikuisten_jarjestelmallisen_hammashu,
  Statutes.vuodelta_suoritettavasta_sairausvaku_1992,
  Statutes.ulkomaalaisen_rintamasotilastunnukse,
  Statutes.kuntoutusraha,
  Statutes.ulkomaalaisvaltuutetusta,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1991,
  Statutes.turvapaikan_hakijoiden_vastaanottoas,
  Statutes.kreikan_kanssa_sosiaaliturvasta,
  Statutes.paihde_raittiusasiain_neuvottelukunn,
  Statutes.tyottomyysturvaetuuksien_korottamise,
  Statutes.virkojen_perustamisesta_lakkauttamis,
  Statutes.kansanelakelain_n_mukaisesta,
  Statutes.sosiaali_terveyshallituksen_virkojen,
  Statutes.sosiaali_terveyshallituksen_virkojen_1991,
  Statutes.sosiaali_terveysministerion_hallinno_1991,
  Statutes.sosiaali_terveyshallituksen_suoritte,
  Statutes.yksityisen_tyonantajan_kansanelakema_1991,
  Statutes.tyonantajan_lapsilisamaksun_perimatt_1991,
  Statutes.vuodelta_suoritettavasta_sairausvaku_1991,
  Statutes.kotipalveluista_perittavia_maksuja,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1990,
  Statutes.vuodelta_suoritettavasta_sairausvaku_1990,
  Statutes.sosiaali_terveysministerion_hallinno_1990,
  Statutes.kansanelakelain_n_mukaisesta_1990,
  Statutes.sosiaali_terveysministerion_hallinno_1990_190,
  Statutes.sosiaali_terveysministerion_hallinno_1990_191,
  Statutes.sosiaali_terveysministerion_virkojen,
  Statutes.niuvanniemen_sairaalan_virkojen,
  Statutes.tapaturmaviraston_virkojen_perustami,
  Statutes.laakintohallituksen_virkojen_perusta,
  Statutes.sosiaalihallituksen_virkojen_lakkaut,
  Statutes.tyontekijain_elakelain_pankin,
  Statutes.tyonantajan_lapsilisamaksun_perimatt_1990,
  Statutes.erikoissairaanhoitolain_voimaanpanos,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1989,
  Statutes.laakintohallituksen_sosiaalihallituk,
  Statutes.sosiaali_terveysministerion_hallinno_1989,
  Statutes.sosiaali_terveysministerion_virkojen_1989,
  Statutes.laakelaboratorion_virkojen_perustami,
  Statutes.tapaturmaviraston_virkojen_perustami_1989,
  Statutes.turvallisuutta_asbestin_kaytossa,
  Statutes.tyonantajan_lapsilisamaksun_perimatt_1989,
  Statutes.kansanterveyslaitoksen_eraan_viran
]

private def sosiaaliJaTerveysministerioLakikirjaStatutesPart2 : List StatuteId := [
  Statutes.vuodelta_suoritettavasta_sairausvaku_1989,
  Statutes.sateilysuojauslaissa_tarkoitettujen,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1988,
  Statutes.tyotilastoja_koskevan_yleissopimukse,
  Statutes.sosiaali_terveysministerion_hallinno_1988,
  Statutes.sosiaali_terveysministerion_hallinno_1988_74,
  Statutes.sosiaali_terveysministerion_hallinno_1988_767,
  Statutes.sosiaali_terveysministerion_hallinno_1988_1136,
  Statutes.tapaturmaviraston_virkojen_perustami_1988,
  Statutes.sosiaali_terveysministerion_virkajar,
  Statutes.vuodelta_suoritettavasta_sairausvaku_1988,
  Statutes.sateilyturvakeskuksen_virkajarjestel,
  Statutes.kotiniemen_koulukodin_virkojen,
  Statutes.sotilasvammalain_n_mukaisen,
  Statutes.tyonantajan_lapsilisamaksun_perimatt_1988,
  Statutes.tyoterveyshuoltoa_koskevan_yleissopi,
  Statutes.valiaikaisesta_poikkeuksesta_raha_1988_250,
  Statutes.sairaanhoitotarvikkeista_tehtavien_i,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1987,
  Statutes.sairaanhoitotoimen_harjoittamisesta,
  Statutes.vuonna_kertyvien_sosiaaliturvamaksuj_1986,
  Statutes.esiintyvien_taiteilijoiden_erityisry_1985,
  Statutes.lasten_kotihoidon_tuesta
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (103 statutes). -/
def sosiaaliJaTerveysministerioLakikirjaStatutes : List StatuteId :=
  sosiaaliJaTerveysministerioLakikirjaStatutesPart1 ++ sosiaaliJaTerveysministerioLakikirjaStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship STM social-security & device statutes:
    - Farmers' Relief Services Decree (1679/1995): 1.1.1996
    - Medical Devices & Equipment Decree (1506/1994): 1.1.1995
    - Pension/Unemployment Contribution Treatment in Allowances Act (761/1994): 1.1.1995 -/
inductive STMLakikirjaInstrument where
  | farmersReliefDecree1995
  | medicalDevicesDecree1994
  | pensionAllowanceAct1994
  deriving DecidableEq, Repr

def stmLakikirjaStatute : STMLakikirjaInstrument → StatuteId
  | .farmersReliefDecree1995 => Statutes.maatalousyrittajan_lomituspalveluist
  | .medicalDevicesDecree1994 => Statutes.terveydenhuollon_laitteista_tarvikke_1994
  | .pensionAllowanceAct1994 => Statutes.tyontekijain_tyoelakemaksun_tyottomy

def stmLakikirjaEntryDate : STMLakikirjaInstrument → Date
  | .farmersReliefDecree1995 => { year := 1996, month := 1, day := 1 }
  | .medicalDevicesDecree1994 => { year := 1995, month := 1, day := 1 }
  | .pensionAllowanceAct1994 => { year := 1995, month := 1, day := 1 }

def isSTMLakikirjaInForceOn (inst : STMLakikirjaInstrument) (d : Date) : Bool :=
  decide (stmLakikirjaEntryDate inst ≤ d)

theorem stm_lakikirja_rules_and_registry :
    sosiaaliJaTerveysministerioLakikirjaStatutes.length = 103 ∧
    (stmLakikirjaStatute .pensionAllowanceAct1994).rank = .actOfParliament ∧
    isSTMLakikirjaInForceOn .medicalDevicesDecree1994 { year := 1995, month := 1, day := 1 } = true ∧
    isSTMLakikirjaInForceOn .farmersReliefDecree1995 { year := 1995, month := 12, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [sosiaaliJaTerveysministerioLakikirjaStatutes, List.length_append]
  rfl

end FinnishLaw.StatuteBook.SosiaaliJaTerveysministerioLakikirja
