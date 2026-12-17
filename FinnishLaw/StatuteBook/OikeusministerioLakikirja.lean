import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of Justice Statute-Book Expansion (69 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 69 live consolidated statutes):
- Asetus Kastelholman linnan, Vita Björnin, Prästön luotsimökin ja Lemböten kappelin siirtämisestä Ahvenanmaan maakunnalle (1623/1995): `/akn/fi/act/statute-consolidated/1995/1623/fin@`
- Asetus erään kiinteistön luovuttamisesta Ahvenanmaan maakunnalle (769/1995): `/akn/fi/act/statute-consolidated/1995/769/fin@`
- Asetus konkurssiasioista tehtävistä ilmoituksista (959/1994): `/akn/fi/act/statute-consolidated/1994/959/fin@19981005`
- Asetus vuonna 1995 toimitettavissa kansanedustajain vaaleissa ennakkoäänestyspaikkoina olevista Suomen Posti Oy:n toimipaikoista ja sen tilapäisistä ennakkoäänestyspaikoista sekä Ahvenanmaan postin toimipaikoista (1235/1994): `/akn/fi/act/statute-consolidated/1994/1235/fin@19950229`
- Asetus valmismatkasta annettavista tiedoista (1085/1994): `/akn/fi/act/statute-consolidated/1994/1085/fin@19980372`
- Asetus vuonna 1995 toimitettavissa kansanedustajain vaaleissa ennakkoäänestyspaikkoina olevista Suomen edustustoista (1236/1994): `/akn/fi/act/statute-consolidated/1994/1236/fin@19950172`
- Asetus neuvoa-antavassa kansanäänestyksessä Suomen liittymisestä Euroopan unionin jäseneksi ennakkoäänestyspaikkoina olevista Suomen Posti Oy:n toimipaikoista ja sen tilapäisistä ennakkoäänestyspaikoista sekä Ahvenanmaan postin toimipaikoista (687/1994): `/akn/fi/act/statute-consolidated/1994/687/fin@`
- Asetus neuvoa-antavassa kansanäänestyksessä Suomen liittymisestä Euroopan unionin jäseneksi ennakkoäänestyspaikkoina olevista Suomen edustustoista (688/1994): `/akn/fi/act/statute-consolidated/1994/688/fin@`
-/

namespace FinnishLaw.StatuteBook.OikeusministerioLakikirja

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (69 statutes). -/
def oikeusministerioLakikirjaStatutes : List StatuteId := [
  Statutes.kastelholman_linnan_vita,
  Statutes.eraan_kiinteiston_luovuttamisesta,
  Statutes.konkurssiasioista_tehtavista_ilmoitu,
  Statutes.vuonna_toimitettavissa_kansanedustaj,
  Statutes.valmismatkasta_annettavista_tiedoist,
  Statutes.vuonna_toimitettavissa_kansanedustaj_1994,
  Statutes.neuvoa_antavassa_kansanaanestyksessa,
  Statutes.neuvoa_antavassa_kansanaanestyksessa_1994,
  Statutes.eckeron_posti_tullitalokiinteiston,
  Statutes.jasenyyteen_liittyvista_oikeudenhoit,
  Statutes.konkurssi_yrityssaneerausrekisteria,
  Statutes.jarjestelyista_vanajan_koulukodin,
  Statutes.hovioikeudenlaamannien_nimittamisest,
  Statutes.laukaan_varavankilasta,
  Statutes.vuonna_toimitettavassa_tasavallan,
  Statutes.vuonna_toimitettavassa_tasavallan_1993,
  Statutes.valiaikaisesta_poikkeuksesta_edustaj,
  Statutes.talousalueesta_tehtyyn_sopimukseen_1993_1487,
  Statutes.alioikeusuudistuksen_siirtymasaannok,
  Statutes.karajaoikeuden_tuomareiden_nimitysme,
  Statutes.vuoden_ahvenanmaan_itsehallintolain,
  Statutes.vahaisten_jako_osuuksien,
  Statutes.hameenlinnan_keskusvankilasta,
  Statutes.ennakkoaanestyspaikkoina_olevista_po,
  Statutes.maatalousyrittajien_sukupolvenvaihdo,
  Statutes.maatalousyrittajien_luopumiskorvaust,
  Statutes.lapsilisaa_koskevien_tehtavien,
  Statutes.oikeusministerion_hallinnonalan_virk,
  Statutes.alioikeusuudistukseen_liittyvien_lak,
  Statutes.hameen_laaninvankilan_perustamisesta,
  Statutes.uudenmaan_laaninvankilan_perustamise,
  Statutes.oikeuspoliittisesta_tutkimuslaitokse,
  Statutes.turvapaikkalautakunnasta,
  Statutes.vientitakuulain_mukaisten_tehtavien,
  Statutes.puutavaran_mittauksen_hoitamisesta,
  Statutes.alustoimitusten_rahoitukseen_myonnet,
  Statutes.oikeusministerion_tietojarjestelmien,
  Statutes.oikeuskanslerinviraston_oikeusminist,
  Statutes.vankeinhoitolaitoksen_virkojen_perus,
  Statutes.oikeusministerion_hallinnonalan_virk_1991,
  Statutes.ennakkoaanestyspaikkoina_olevista_ed,
  Statutes.kanslianotaarien_notaarien_lukumaara,
  Statutes.ennakkoaanestyspaikkoina_olevista_po_1990,
  Statutes.perintokaaren_luvun_n,
  Statutes.oikeusministerion_hallinnonalan_virk_1990,
  Statutes.vankeinhoitolaitoksen_virkojen_perus_1990,
  Statutes.rikesakosta_tieliikenteessa,
  Statutes.laaninoikeusasetus,
  Statutes.ilmakuljetuslain_voimaantulosta_erai,
  Statutes.sakon_vahimmasta_rahamaarasta,
  Statutes.maksuttoman_oikeudenkaynnin_myontami,
  Statutes.oikeuskanslerinviraston_oikeusminist_1989,
  Statutes.elatusapua_koskevan_paatoksen,
  Statutes.oikeusministerion_hallinnonalan_virk_1989,
  Statutes.vankeinhoitolaitoksen_virkojen_perus_1989,
  Statutes.itavallassa_annettujen_yksityisoikeu,
  Statutes.ennakkoaanestyspaikkoina_olevista_po_1988,
  Statutes.oikeuskanslerinviraston_oikeusminist_1988,
  Statutes.oikeusministerion_hallinnonalan_virk_1988,
  Statutes.vankeinhoitolaitoksen_virkojen_perus_1988,
  Statutes.oikeusministerion_hallinnonalan_virk_1988_798,
  Statutes.tornion_tuomiokunnan_hoidon,
  Statutes.kansainvalisluonteisten_oikeudenkayn_1988,
  Statutes.pohjois_karjalan_laaninvankilan,
  Statutes.vilppulan_varavankilasta,
  Statutes.henkilorekisteriasetus,
  Statutes.yleisen_alioikeuden_maistraatin,
  Statutes.akordilain_voimassaoloajasta,
  Statutes.ulkomaisten_yleisten_asiakirjojen
]

/-- Verbatim Finlex entry-into-force dates for flagship Ministry of Justice instruments:
    - Kastelholm Castle & Historical Sites Transfer to Åland Decree (1623/1995): 1.1.1996
    - Bankruptcy Notifications Decree (959/1994): 1.12.1994
    - Package Travel Information Decree (1085/1994): 1.7.1995 -/
inductive JusticeLakikirjaInstrument where
  | kastelholmTransferAland1995
  | bankruptcyNotifications1994
  | packageTravelInfo1994
  deriving DecidableEq, Repr

def justiceLakikirjaStatute : JusticeLakikirjaInstrument → StatuteId
  | .kastelholmTransferAland1995 => Statutes.kastelholman_linnan_vita
  | .bankruptcyNotifications1994 => Statutes.konkurssiasioista_tehtavista_ilmoitu
  | .packageTravelInfo1994 => Statutes.valmismatkasta_annettavista_tiedoist

def justiceLakikirjaEntryDate : JusticeLakikirjaInstrument → Date
  | .kastelholmTransferAland1995 => { year := 1996, month := 1, day := 1 }
  | .bankruptcyNotifications1994 => { year := 1994, month := 12, day := 1 }
  | .packageTravelInfo1994 => { year := 1995, month := 7, day := 1 }

def isJusticeLakikirjaInForceOn (inst : JusticeLakikirjaInstrument) (d : Date) : Bool :=
  decide (justiceLakikirjaEntryDate inst ≤ d)

theorem oikeusministerio_lakikirja_rules_and_registry :
    oikeusministerioLakikirjaStatutes.length = 69 ∧
    (justiceLakikirjaStatute .kastelholmTransferAland1995).sdkNumber = "1623" ∧
    isJusticeLakikirjaInForceOn .kastelholmTransferAland1995 { year := 1996, month := 1, day := 1 } = true ∧
    isJusticeLakikirjaInForceOn .kastelholmTransferAland1995 { year := 1995, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.StatuteBook.OikeusministerioLakikirja
