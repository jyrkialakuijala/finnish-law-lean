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
# Ministry of Transport & Communications Official Decisions & Annals Expansion (136 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 136 live consolidated statutes):
- Asetus sisältävä Suomen Suuriruhtinaanmaan postilaitoksessa palvelevain virkamiesten ja palvelijain palkkausohjesäännön (11-001/1912): `/akn/fi/act/statute-consolidated/1912/11-001/fin@19120011`
- Asetus uuden vuosimenosäännön vahvistamisesta Suomen Tiede-Seuran ilmatieteelliselle keskuslaitokselle (35-001/1912): `/akn/fi/act/statute-consolidated/1912/35-001/fin@19120035`
- Asetus uusista rautatierakennuksista maassa (56-001/1912): `/akn/fi/act/statute-consolidated/1912/56-001/fin@19120056`
- Asetus normaaliraiteisen rautatien rakentamisesta Pieksämäen asemalta Savon radalta Savonlinnan kaupunkiin sivuratoineen Varkauteen (2-002/1911): `/akn/fi/act/statute-consolidated/1911/2-002/fin@19110002`
- Asetus Suomen sisällisessä hallituksessa palvelevien valtion- ja muiden virkamiesten rankaisemisesta kurinpitotietä (10-005/1911): `/akn/fi/act/statute-consolidated/1911/10-005/fin@19110010`
- Asetus luotsipäällysmiehenviran perustamisesta Päijänteen luotsauspiiriin (37-001/1910): `/akn/fi/act/statute-consolidated/1910/37-001/fin@19100037`
- Asetus, joka koskee juutalaisille myönnetystä luvasta, teurastaa kotieläimiä juutalaisten uskonnollisten menojen mukaisesti 13 päivänä elokuuta 1903 annetun Armollisen Asetuksen kumoamista (19-004/1909): `/akn/fi/act/statute-consolidated/1909/19-004/fin@19090019`
- Asetus sisältävä muutetut määräykset luotsilaitoksen upseerien oikeudesta eläkkeen saantiin määrättyjen vuosien palveluksesta (45-002/1909): `/akn/fi/act/statute-consolidated/1909/45-002/fin@19090045`
-/

namespace FinnishLaw.Annals.LiikenneJaViestintaministerioVuosikirja

open FinnishLaw.Core

private def liikenneJaViestintaministerioVuosikirjaStatutesPart1 : List StatuteId := [
  Statutes.sisaltava_suuriruhtinaanmaan_postila,
  Statutes.uuden_vuosimenosaannon_vahvistamises,
  Statutes.uusista_rautatierakennuksista_maassa,
  Statutes.normaaliraiteisen_rautatien_rakentam,
  Statutes.sisallisessa_hallituksessa_palvelevi,
  Statutes.luotsipaallysmiehenviran_perustamise,
  Statutes.joka_koskee_juutalaisille,
  Statutes.sisaltava_muutetut_maaraykset,
  Statutes.elakkeen_myontamisesta_naispuolisill,
  Statutes.siita_etta_helsingin,
  Statutes.maararahoista_rautatierakennuksia_va,
  Statutes.muutoksista_tiedeseuran_meteorologis,
  Statutes.elakkeen_myontamisesta_ammattientark,
  Statutes.jolla_kumotaan_paivana_1906,
  Statutes.joka_koskee_muutoksia,
  Statutes.luotsilaitoksen_palkka_menosaannon,
  Statutes.postilaitoksen_postiljoonien_palkkae,
  Statutes.uusista_rautatierakennuksista,
  Statutes.s_sopimus_postiyhdistyksista,
  Statutes.kruununvoutien_kruununnimismiesten_v,
  Statutes.laivanisannan_vastuunalaisuudesta_me,
  Statutes.uusista_rautatierakennuksista_1901,
  Statutes.televisiomaksuista_1999,
  Statutes.liikenneministerion_paatos_teleyrity,
  Statutes.liikenneministerion_paatos_yhteisoje_1997,
  Statutes.liikenneministerion_paatos_linja_1996,
  Statutes.ulkomaanliikenteessa_kaytettavalle_k,
  Statutes.ilmailulaitoksen_viranomaissuorittei,
  Statutes.autorekisterikeskuksen_toimitusjohta,
  Statutes.televisiolupamaksuista,
  Statutes.autorekisterikeskuksen_suoritteiden,
  Statutes.ilmailulaitoksen_virkajarjestelyista,
  Statutes.julkisen_liikenteen_neuvottelukunnas,
  Statutes.lehtien_postimaksuista_1990,
  Statutes.posti_telelaitoksen_hinnoista,
  Statutes.valtionrautateiden_posti_telelaitoks,
  Statutes.pientonniston_korkomenojen_alentamis_1989,
  Statutes.liikenneministerion_paatos_radiolain_1988,
  Statutes.linja_autojen_linjaliikenteen,
  Statutes.kuntien_yleisen_kalleusluokituksen_1987,
  Statutes.sisaasiainministerion_paatos_kuntien_1987,
  Statutes.linja_autojen_linjaliikenteen_1987,
  Statutes.liikenneministerion_paatos_katsastus,
  Statutes.paatos_rajan_maaraamisesta,
  Statutes.paatos_rajan_maaraamisesta_1986_454,
  Statutes.paatos_kuntien_ymparistonsuojelun,
  Statutes.paatos_rajan_maaraamisesta_1986_515,
  Statutes.paatos_kuntien_kantokykyluokituksen,
  Statutes.paatos_kilpa_autoista,
  Statutes.paatos_kuntien_maaraamisesta,
  Statutes.paatos_vuosien_sotien,
  Statutes.paatos_helsingin_tampereen,
  Statutes.paatos_teollisuuden_energiahuollon,
  Statutes.paatos_yhdyskuntain_vesiensuojeluinv,
  Statutes.paatos_rajan_maaraamisesta_1985,
  Statutes.paatos_kuntien_maaraamisesta_1985,
  Statutes.paatos_kuntien_kantokykyluokituksen_1985,
  Statutes.paatos_kuntien_suhdannetalletuksista,
  Statutes.paatos_metodistikirkon_ruotsalainen,
  Statutes.sisaasiainministerion_paatos_kuntien_1984,
  Statutes.paatos_kuntien_kunnanosan,
  Statutes.paatos_krishna_liike,
  Statutes.paatos_kuntien_kantokykyluokituksen_1983,
  Statutes.paatos_rajan_maaraamisesta_1983,
  Statutes.paatos_kuntien_yleisen,
  Statutes.paatos_rajan_maaraamisesta_1983_252,
  Statutes.paatos_rajan_maaraamisesta_1983_253,
  Statutes.paatos_rajan_maaraamisesta_1983_254,
  Statutes.paatos_kuntien_kunnanosien,
  Statutes.paatos_luterilainen_sanan,
  Statutes.paatos_esse_baptistforsamling,
  Statutes.paatos_kuntien_kantokykyluokituksen_1982,
  Statutes.paatos_rajojen_maaraamisesta_1982,
  Statutes.paatos_osuuskuntien_saastokassatoimi,
  Statutes.paatos_vesikulkuvaylien_liikennemerk,
  Statutes.paatos_harjuksen_pyynnista,
  Statutes.paatos_kuntien_kantokykyluokituksen_1981,
  Statutes.radiorahaston_varojen_kaytosta,
  Statutes.paatos_alueellisesta_kuljetustuesta,
  Statutes.paatos_ennakkoperintaasetuksen_ssa
]

private def liikenneJaViestintaministerioVuosikirjaStatutesPart2 : List StatuteId := [
  Statutes.paatos_perusteista_kuntien,
  Statutes.paatos_posti_lennatinhallituksen,
  Statutes.paatos_keikyan_kiikan,
  Statutes.paatos_kuntien_kantokykyluokituksen_1980,
  Statutes.paatos_merenkulkulaitoksen_virkojen,
  Statutes.paatos_kuntien_yleisen_1980,
  Statutes.paatos_finlands_svenska,
  Statutes.paatos_lasten_paivakotien,
  Statutes.paatos_kokemaen_tyrvaan,
  Statutes.paatos_kokemaen_tyrvaan_1980,
  Statutes.paatos_kunnalliskotien_kunnallisten,
  Statutes.paatos_kuntien_kuntainliittojen,
  Statutes.paatos_perusteista_kuntien_1979,
  Statutes.paatos_kuntajaon_muutoksesta,
  Statutes.paatos_rajan_maaraamisesta_1979,
  Statutes.paatos_kuntien_yleisen_1979,
  Statutes.paatos_rajan_maaraamisesta_1978,
  Statutes.paatos_satamalainojen_yleisista,
  Statutes.paatos_kuntien_kantokykyluokituksen_1978,
  Statutes.paatos_kuntajaon_muutoksesta_1978,
  Statutes.paatos_kuntien_kuntainliittojen_1978,
  Statutes.paatos_perusteista_kuntien_1978,
  Statutes.paatos_kuntajaon_muutoksesta_1978_165,
  Statutes.paatos_sateilya_synnyttavien,
  Statutes.paatos_liikenneministerion_virkojen,
  Statutes.paatos_kuntien_kantokykyluokituksen_1977,
  Statutes.paatos_kuntien_kuntainliittojen_1977,
  Statutes.paatos_ohjeiksi_kuntien,
  Statutes.paatos_rajan_sijainnin,
  Statutes.paatos_kuntajaon_muutoksesta_1977,
  Statutes.paatos_kuntien_kantokykyluokituksen_1977_274,
  Statutes.paatos_kuntien_yleisen_1977,
  Statutes.paatos_valtionosuuden_avustuksen,
  Statutes.paatos_kunnallisten_lasten,
  Statutes.paatos_rajan_maaraamisesta_1976,
  Statutes.paatos_henkilovuokra_autoliikenteen,
  Statutes.paatos_vapaamerkin_kayttamisesta,
  Statutes.paatos_kuntien_yleisen_1976,
  Statutes.paatos_tie_vesirakennuspiirien,
  Statutes.paatos_ajoneuvojen_siirtamisesta,
  Statutes.paatos_purmon_ahtavan,
  Statutes.paatos_kuntien_kantokykyluokituksen_1975,
  Statutes.paatos_kuntien_yleisen_1975,
  Statutes.paatos_hintojen_myyntiehtojen,
  Statutes.paatos_hintojen_myyntiehtojen_1974,
  Statutes.paatos_rajojen_maaraamisesta_1974,
  Statutes.paatos_postipankin_varoista,
  Statutes.paatos_kuntien_kantokykyluokituksen_1974,
  Statutes.paatos_henkiloautojen_moottoripyorie,
  Statutes.paatos_alueellisten_arvioimislautaku,
  Statutes.paatos_iitin_kymin,
  Statutes.paatos_uudenkaarlepyyn_maalaiskunnan,
  Statutes.paatos_vaeston_keskusrekisterin,
  Statutes.paatos_kuntien_kantokykyluokituksen_1973,
  Statutes.paatos_kuntien_yleisen_1973,
  Statutes.paatos_moottoriajoneuvojen_nopeuden
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (136 statutes). -/
def liikenneJaViestintaministerioVuosikirjaStatutes : List StatuteId :=
  liikenneJaViestintaministerioVuosikirjaStatutesPart1 ++ liikenneJaViestintaministerioVuosikirjaStatutesPart2

private theorem liikenneJaViestintaministerioVuosikirjaStatutes_length : liikenneJaViestintaministerioVuosikirjaStatutes.length = 136 := by
  simp only [liikenneJaViestintaministerioVuosikirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force dates for flagship LVM telecom & aviation decisions:
    - Television Licence Fees Decision (1091/1999): 1.7.2000
    - Telecom Network Interconnection Decision (1393/1997): 1.1.1998
    - Civil Aviation Authority Fees Decision (243/1993): 15.3.1993 -/
inductive LVMVuosikirjaInstrument where
  | televisionFees1999
  | telecomInterconnection1997
  | aviationAuthorityFees1993
  deriving DecidableEq, Repr

def lvmVuosikirjaStatute : LVMVuosikirjaInstrument → StatuteId
  | .televisionFees1999 => Statutes.televisiomaksuista_1999
  | .telecomInterconnection1997 => Statutes.liikenneministerion_paatos_teleyrity
  | .aviationAuthorityFees1993 => Statutes.ilmailulaitoksen_viranomaissuorittei

def lvmVuosikirjaEntryDate : LVMVuosikirjaInstrument → Date
  | .televisionFees1999 => { year := 2000, month := 7, day := 1 }
  | .telecomInterconnection1997 => { year := 1998, month := 1, day := 1 }
  | .aviationAuthorityFees1993 => { year := 1993, month := 3, day := 15 }

def isLVMVuosikirjaInForceOn (inst : LVMVuosikirjaInstrument) (d : Date) : Bool :=
  decide (lvmVuosikirjaEntryDate inst ≤ d)

theorem lvm_vuosikirja_rules_and_registry :
    liikenneJaViestintaministerioVuosikirjaStatutes.length = 136 ∧
    (lvmVuosikirjaStatute .telecomInterconnection1997).rank = .ministryDecree ∧
    isLVMVuosikirjaInForceOn .telecomInterconnection1997 { year := 1998, month := 1, day := 1 } = true ∧
    isLVMVuosikirjaInForceOn .televisionFees1999 { year := 2000, month := 6, day := 30 } = false := by
  exact ⟨liikenneJaViestintaministerioVuosikirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Annals.LiikenneJaViestintaministerioVuosikirja
