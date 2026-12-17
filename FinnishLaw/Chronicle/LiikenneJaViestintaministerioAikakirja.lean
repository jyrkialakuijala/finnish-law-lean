import FinnishLaw.Core.ProvenanceExpandedAU
import FinnishLaw.Core.ProvenanceExpandedAV
import FinnishLaw.Core.ProvenanceExpandedAW
import FinnishLaw.Core.ProvenanceExpandedAX
import FinnishLaw.Core.ProvenanceExpandedAY
import FinnishLaw.Core.ProvenanceExpandedAZ
import FinnishLaw.Core.ProvenanceExpandedBA
import FinnishLaw.Core.ProvenanceExpandedBB
import FinnishLaw.Core.Time

/-!
# Ministry of Transport & Communications Chronicle Decisions Expansion (130 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & decisions).
Representative instruments in this ministry module (out of 130 live consolidated statutes):
- Päätös maan jakamisesta luotsipiireihin (853/1972): `/akn/fi/act/statute-consolidated/1972/853/fin@19800809`
- Päätös merenkulkupiireistä (852/1972): `/akn/fi/act/statute-consolidated/1972/852/fin@19790771`
- Päätös Bergön, Maalahden ja Petolahden kuntien yhdistämisestä Maalahti- nimiseksi kunnaksi (516/1972): `/akn/fi/act/statute-consolidated/1972/516/fin@`
- Päätös Alatornion ja Karungin kuntien alueiden siirtämisestä Tornion kaupunkiin (481/1972): `/akn/fi/act/statute-consolidated/1972/481/fin@`
- Päätös Paavolan ja Revonlahden kuntien yhdistämisestä Ruukki-nimiseksi kunnaksi (512/1972): `/akn/fi/act/statute-consolidated/1972/512/fin@`
- Päätös Tyrvään ja Karkun kuntien alueiden siirtämisestä Vammalan kaupunkiin (420/1972): `/akn/fi/act/statute-consolidated/1972/420/fin@`
- Päätös Lapväärtin ja Siipyyn kuntien siirtämisestä Kristiinankaupunkiin (532/1972): `/akn/fi/act/statute-consolidated/1972/532/fin@`
- Päätös kuntien kantokykyluokituksen vahvistamisesta vuodeksi 1973 (965/1972): `/akn/fi/act/statute-consolidated/1972/965/fin@`
-/

namespace FinnishLaw.Chronicle.LiikenneJaViestintaministerioAikakirja

open FinnishLaw.Core

private def liikenneJaViestintaministerioAikakirjaStatutesPart1 : List StatuteId := [
  Statutes.paatos_maan_jakamisesta,
  Statutes.paatos_merenkulkupiireista,
  Statutes.paatos_bergon_maalahden,
  Statutes.paatos_alatornion_karungin,
  Statutes.paatos_paavolan_revonlahden,
  Statutes.paatos_tyrvaan_karkun,
  Statutes.paatos_lapvaartin_siipyyn,
  Statutes.paatos_kuntien_kantokykyluokituksen_1972,
  Statutes.paatos_kerimaen_tuomiokunnan,
  Statutes.paatos_askaisten_lemun,
  Statutes.yleisista_teista_lain,
  Statutes.paatos_vientisatamalainojen_yleisist,
  Statutes.paatos_pakettiauton_tavaratilan,
  Statutes.paatos_vaeston_keskusrekisterin_1971,
  Statutes.paatos_kuntien_kantokykyluokituksen_1971,
  Statutes.paatos_vesihallinnon_tieteellisesta,
  Statutes.paatos_sanomalehtien_kuljetus,
  Statutes.paatos_valantehneiden_kielenkaantaji,
  Statutes.paatos_vaeston_keskusrekisterin_1970,
  Statutes.paatos_kalliinajanlisien_maksamisest,
  Statutes.paatos_toimenpiteista_raputautien,
  Statutes.paatos_sayneisen_muuruveden,
  Statutes.paatos_kuntien_tyohonsijoitusosuuden,
  Statutes.paatos_kuntien_kantokykyluokituksen_1970,
  Statutes.paatos_lastenseimien_paivakotien,
  Statutes.paatos_paavolan_limingan,
  Statutes.paatos_kuntien_tyohonsijoitusosuuden_1969,
  Statutes.paatos_kuntien_kantokykyluokituksen_1969,
  Statutes.paatos_moottoriajoneuvojen_ajonopeud,
  Statutes.paatos_kristiyhteiso_kristet,
  Statutes.paatos_moottoriajoneuvojen_katsastus,
  Statutes.paatos_mehilaistautien_vastustamises,
  Statutes.paatos_kuntien_tyohonsijoitusosuusry,
  Statutes.paatos_kruunupyyn_teerijarven,
  Statutes.paatos_kuntien_kantokykyluokituksen_1968,
  Statutes.paatos_dragsfjardin_hiittisten,
  Statutes.paatos_autorekisterikeskuksen_maaraa,
  Statutes.paatos_moottoriajoneuvojen_ajonopeud_1968,
  Statutes.paatos_sauvon_karunan,
  Statutes.paatos_kuntien_yleisen_1967,
  Statutes.paatos_moottoriajoneuvojen_ajonopeud_1967,
  Statutes.paatos_iitin_imatran,
  Statutes.paatos_jarjestyssaannon_vahvistamise,
  Statutes.paatos_moottoriajoneuvojen_ajonopeud_1966,
  Statutes.paatos_kauppa_alusten,
  Statutes.paatos_moottoriajoneuvojen_ajonopeud_1965,
  Statutes.paatos_moottoriajoneuvorekisteroimis,
  Statutes.paatos_tilapaisen_autorekisterikesku,
  Statutes.paatos_tietokonekeskuksen_valiaikais,
  Statutes.paatos_kokemaen_tyrvaan_1965,
  Statutes.liikenneministerion_paatos_rajavarti,
  Statutes.paatos_tietojen_antamisesta,
  Statutes.paatos_moottoriajoneuvojen_ajonopeud_1964,
  Statutes.paatos_palokuntien_jarjestelysta,
  Statutes.paatos_kuusamon_posion,
  Statutes.paatos_moottoriajoneuvojen_ajonopeud_1963,
  Statutes.paatos_historiallisten_maakuntien,
  Statutes.paatos_tientekotoita_varten,
  Statutes.paatos_moottoriajoneuvojen_ajonopeud_1962,
  Statutes.paatos_moottoriajoneuvojen_katsastus_1962,
  Statutes.paatos_maahan_tuotaviksi,
  Statutes.paatos_paloasemarakennuksia_palokalu,
  Statutes.paatos_tieteellisista_toimikunnista,
  Statutes.paatos_pieksamaen_tuomiokunnan,
  Statutes.paatos_siviili_ilmailun,
  Statutes.paatos_sanoma_aikakauslehtien,
  Statutes.paatos_keski_laanin,
  Statutes.paatos_kuoreen_pyynnista,
  Statutes.paatos_lastenkotien_vuosimenoihin,
  Statutes.paatos_espoon_tuomiokunnan,
  Statutes.paatos_kihlakuntien_nimismiespiirien,
  Statutes.paatos_kuopion_laanin,
  Statutes.paatos_joka_sisaltaa_1958_550,
  Statutes.paatos_lastenkotien_vuosimenoihin_1958,
  Statutes.paatos_autorekisterin_siirtamisesta,
  Statutes.paatos_lastenkotien_vuosimenoihin_1957,
  Statutes.paatos_mynamaen_nousiaisten,
  Statutes.paatos_joka_sisaltaa_1956,
  Statutes.paatos_lastenkotien_vuosimenoihin_1956,
  Statutes.paatos_taivalkosken_tuomiokunnan
]

private def liikenneJaViestintaministerioAikakirjaStatutesPart2 : List StatuteId := [
  Statutes.paatos_lastenkotien_vuosimenoihin_1955,
  Statutes.paatos_kauhavan_tuomiokunnan,
  Statutes.paatos_albergan_haapajarven,
  Statutes.paatos_kuoreen_muikun_1955,
  Statutes.paatos_tyoturvallisuudesta_alusten,
  Statutes.paatos_lastenkotien_vuosimenoihin_1954,
  Statutes.paatos_oulun_piippolan,
  Statutes.paatos_lastenkotien_vuosimenoihin_1953,
  Statutes.paatos_erinaisten_ammattien,
  Statutes.paatos_korvauksen_hakemisesta,
  Statutes.paatos_lastenkotien_vuosimenoihin_1952,
  Statutes.paatos_kokemaen_tuomiokunnan,
  Statutes.paatos_ilmajoen_korsholman,
  Statutes.autovastuulaissa_saadettyjen_korvaus_1951,
  Statutes.paatos_metalli_laivanrakennusteollis,
  Statutes.paatos_autovastuulain_ssa,
  Statutes.paatos_lastenkotien_vuosimenoihin_1951,
  Statutes.paatos_kihlakuntien_nimismiespiirien_1951,
  Statutes.paatos_kihlakuntien_nimismiespiirien_1950,
  Statutes.paatos_postisaastopankin_tehtavien,
  Statutes.paatos_oy_yleisradio,
  Statutes.paatos_ison_britannian_1949,
  Statutes.paatos_tyoturvallisuudesta_alusten_1948,
  Statutes.paatos_iitin_jaalan,
  Statutes.paatos_joka_sisaltaa_1947_617,
  Statutes.paatos_tekstiilitarvikkeiden_jalkine,
  Statutes.paatos_siirtovaen_rintamasotilaiden_1947,
  Statutes.paatos_tervon_kunnan,
  Statutes.paatos_oulun_salon,
  Statutes.paatos_moottoriajoneuvojen_traktorie,
  Statutes.paatos_moottoriajoneuvojen_traktorie_1946,
  Statutes.paatos_saariston_luotsiaseman,
  Statutes.paatos_jarjestyssaannon_vahvistamise_1946,
  Statutes.paatos_moottoriajoneuvojen_traktorie_1946_123,
  Statutes.paatos_moottoriajoneuvojen_kayttoluv,
  Statutes.paatos_hyvinkaan_karkkilan,
  Statutes.paatos_kuusamon_sallan,
  Statutes.paatos_tekstiilitarvikkeiden_jalkine_1945,
  Statutes.paatos_kuntien_kalleusryhmityksesta_1945,
  Statutes.paatos_moottoriajoneuvojen_kumirenka,
  Statutes.paatos_sanoma_aikakauslehtien_1945,
  Statutes.paatos_joka_sisaltaa_1944,
  Statutes.paatos_alusrekisteria_kauppa,
  Statutes.paatos_vuotien_vaihtamisesta,
  Statutes.paatos_huoneenvuokralautakuntien_toi,
  Statutes.paatos_autovajoista_niissa,
  Statutes.paatos_radioputkien_saannostelysta,
  Statutes.paatos_radioputkien_julistamisesta,
  Statutes.paatos_huopalahden_kulosaaren,
  Statutes.paatos_huopalahden_kulosaaren_1944
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (130 statutes). -/
def liikenneJaViestintaministerioAikakirjaStatutes : List StatuteId :=
  liikenneJaViestintaministerioAikakirjaStatutesPart1 ++ liikenneJaViestintaministerioAikakirjaStatutesPart2

private theorem liikenneJaViestintaministerioAikakirjaStatutes_length : liikenneJaViestintaministerioAikakirjaStatutes.length = 130 := by
  simp only [liikenneJaViestintaministerioAikakirjaStatutes, List.length_append]
  rfl

/-- Verbatim Finlex entry-into-force & anchor dates for flagship LVM road & maritime decisions:
    - Public Roads Act Low-Interest Loans Decision (555/1971): 1.7.1971
    - National Pilotage Districts Division Decision (853/1972): Finlex anchor 1.1.1972
    - Maritime Navigation Districts Decision (852/1972): Finlex anchor 1.1.1972 -/
inductive LVMAikakirjaInstrument where
  | publicRoadsLoans1971
  | pilotageDistricts1972
  | maritimeDistricts1972
  deriving DecidableEq, Repr

def lvmAikakirjaStatute : LVMAikakirjaInstrument → StatuteId
  | .publicRoadsLoans1971 => Statutes.yleisista_teista_lain
  | .pilotageDistricts1972 => Statutes.paatos_maan_jakamisesta
  | .maritimeDistricts1972 => Statutes.paatos_merenkulkupiireista

def lvmAikakirjaEntryDate : LVMAikakirjaInstrument → Date
  | .publicRoadsLoans1971 => { year := 1971, month := 7, day := 1 }
  | .pilotageDistricts1972 => { year := 1972, month := 1, day := 1 }
  | .maritimeDistricts1972 => { year := 1972, month := 1, day := 1 }

def isLVMAikakirjaInForceOn (inst : LVMAikakirjaInstrument) (d : Date) : Bool :=
  decide (lvmAikakirjaEntryDate inst ≤ d)

theorem lvm_aikakirja_rules_and_registry :
    liikenneJaViestintaministerioAikakirjaStatutes.length = 130 ∧
    (lvmAikakirjaStatute .publicRoadsLoans1971).sdkNumber = "555" ∧
    isLVMAikakirjaInForceOn .publicRoadsLoans1971 { year := 1971, month := 7, day := 1 } = true ∧
    isLVMAikakirjaInForceOn .publicRoadsLoans1971 { year := 1971, month := 6, day := 30 } = false := by
  exact ⟨liikenneJaViestintaministerioAikakirjaStatutes_length, rfl, rfl, rfl⟩

end FinnishLaw.Chronicle.LiikenneJaViestintaministerioAikakirja
