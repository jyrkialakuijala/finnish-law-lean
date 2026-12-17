import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of Economic Affairs & Employment Statute-Book Expansion (107 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 107 live consolidated statutes):
- Asetus sähkölain säännösten soveltamatta jättämisestä terveydenhuollon laitteisiin ja tarvikkeisiin (1326/1995): `/akn/fi/act/statute-consolidated/1995/1326/fin@`
- Asetus geologian tutkimuskeskuksesta (1378/1994): `/akn/fi/act/statute-consolidated/1994/1378/fin@20000457`
- Asetus kodinkoneeseen liitettävästä energiankulutusmerkinnässä annettavista tiedoista (772/1994): `/akn/fi/act/statute-consolidated/1994/772/fin@`
- Asetus mittanormaalijärjestelmästä (972/1994): `/akn/fi/act/statute-consolidated/1994/972/fin@20060497`
- Asetus eräitä julkisia teollisuusyrityksiä koskevasta tiedonantovelvollisuudesta (835/1994): `/akn/fi/act/statute-consolidated/1994/835/fin@`
- Asetus eräiden Suomen liittymisestä Euroopan unioniin tehtyyn sopimukseen liittyvien valtion tukea ja teknisten määräysten ilmoitusmenettelyä koskevien lakien voimaantulosta (1595/1994): `/akn/fi/act/statute-consolidated/1994/1595/fin@`
- Asetus eräiden Suomen liittymisestä Euroopan unioniin tehtyyn sopimukseen liittyvien ulkomaankauppaa ja julkisia hankintoja koskevien lakien voimaantulosta (1572/1994): `/akn/fi/act/statute-consolidated/1994/1572/fin@`
- Asetus työntekijöiden saatavien turvaamista työnantajan maksukyvyttömyystapauksessa koskevan yleissopimuksen voimaansaattamisesta (1160/1994): `/akn/fi/act/statute-consolidated/1994/1160/fin@`
-/

namespace FinnishLaw.StatuteBook.TyoJaElinkeinoministerioLakikirja

open FinnishLaw.Core

private def tyoJaElinkeinoministerioLakikirjaStatutesPart1 : List StatuteId := [
  Statutes.sahkolain_saannosten_soveltamatta,
  Statutes.geologian_tutkimuskeskuksesta_1994,
  Statutes.kodinkoneeseen_liitettavasta_energia,
  Statutes.mittanormaalijarjestelmasta,
  Statutes.julkisia_teollisuusyrityksia_tiedona,
  Statutes.liittymisesta_unioniin_tehtyyn,
  Statutes.liittymisesta_unioniin_tehtyyn_1994,
  Statutes.tyontekijoiden_saatavien_turvaamista,
  Statutes.teknillisesta_tutkimuskeskuksesta,
  Statutes.sahkolaitteiden_hyvaksymisesta_valvo,
  Statutes.kuluttaja_asiamiehesta,
  Statutes.kuluttajansuojalain_luvun_saannosten,
  Statutes.tyovoimapalvelulain_n_mukaisen,
  Statutes.tyovoimapalvelujen_tietojarjestelmas,
  Statutes.talousalueen_perustamiseen_liittyvie,
  Statutes.ulkomaalaisten_yritysostoja_kiinteis,
  Statutes.talousalueesta_tehtyyn_sopimukseen_1993,
  Statutes.pohjois_annettavista_sahkon,
  Statutes.pienten_keskisuurten_yritysten_1992,
  Statutes.pienten_keskisuurten_yritysten_1992_539,
  Statutes.tyovoiman_liikkuvuuden_tukemisesta,
  Statutes.eraan_viran_perustamisesta,
  Statutes.kansainvalisen_tyojarjeston_hyvaksym_1992,
  Statutes.kansainvalisen_tyojarjeston_hyvaksym_1992_632,
  Statutes.laivavaen_asuntoja_aluksessa,
  Statutes.kauppa_teollisuusministerion_hallinn,
  Statutes.eraan_kauppa_teollisuusministerion,
  Statutes.puolustusministerion_puolustusvoimie,
  Statutes.kuluttajaviraston_suoritteista_perit,
  Statutes.elintarvikeviraston_suoritteista_per,
  Statutes.tyosuojeluhallinnon_virkojen_perusta,
  Statutes.tyollisyyden_edistamista_tyottomyyst,
  Statutes.kuluttajavirastosta,
  Statutes.elintarvikevirastosta_1990,
  Statutes.helposti_pilaantuvien_elintarvikkeid_1990,
  Statutes.alustoimitusten_rahoitukseen_myonnet_1990,
  Statutes.kauppa_teollisuusministerion_yritysp,
  Statutes.rajahdysvaarallisten_aineiden_valvon,
  Statutes.kuluttaja_asiain_neuvottelukunnasta,
  Statutes.kauppa_teollisuusministerion_sen,
  Statutes.kauppa_teollisuusministerion_hallinn_1990,
  Statutes.tyovoima_asiain_piiri,
  Statutes.kauppa_teollisuusministerion_hallinn_1990_1352,
  Statutes.tyovoima_asiain_piiri_1990,
  Statutes.geologian_tutkimuskeskuksen_virkojen,
  Statutes.tyovoima_asiain_piiri_1990_120,
  Statutes.teknillisen_tutkimuskeskuksen_virkoj,
  Statutes.kauppa_teollisuusministerion_hallinn_1990_19,
  Statutes.kuluttajatutkimuskeskuksen_suorittei,
  Statutes.vahittaiskaupan_tyoliikkeiden_liikea_1990,
  Statutes.kansainvalisen_tyojarjeston_hyvaksym_1990,
  Statutes.tyoajan_lyhentamista_neljaankymmenee,
  Statutes.palkallisia_vuosilomia_koskevan,
  Statutes.valtiontakuukeskuksesta,
  Statutes.sahkotoiden_valvonnasta_perittavista,
  Statutes.henkilostorahastoasetus,
  Statutes.tyopolitiikan_neuvottelukunnasta,
  Statutes.vientiluotto_oy_n,
  Statutes.yritystoiminnan_aluetuesta,
  Statutes.matkailun_edistamiskeskuksen_suoritt,
  Statutes.saksan_demokraattisen_tasavallan_1989,
  Statutes.tshekkoslovakian_kanssa_kaupan,
  Statutes.bulgarian_kanssa_kaupan,
  Statutes.kiinan_kansantasavallan_kanssa_1989,
  Statutes.tyoministerion_hallinnonalaan_kuuluv,
  Statutes.kauppa_teollisuusministerion_sen_1989,
  Statutes.teknillisen_tutkimuskeskuksen_virkoj_1989,
  Statutes.kauppa_teollisuusministerion_virkoje,
  Statutes.tyovoima_asiain_piiri_1989,
  Statutes.patentti_rekisterihallituksen_eraan,
  Statutes.tyoministerion_virkojen_perustamises,
  Statutes.kauppa_teollisuusministerion_virkoje_1989,
  Statutes.kauppa_teollisuusministerion_eraan,
  Statutes.tyoministerion_virkajarjestelyista,
  Statutes.tyosuojeluhallinnon_virkajarjestelyi,
  Statutes.tyoministerion_virkajarjestelyista_1989,
  Statutes.virkojen_perustamisesta_lakkauttamis_1989,
  Statutes.eraasta_virkajarjestelysta,
  Statutes.virkajarjestelyista,
  Statutes.virkajarjestelyista_1989
]

private def tyoJaElinkeinoministerioLakikirjaStatutesPart2 : List StatuteId := [
  Statutes.eraan_viran_perustamisesta_1989,
  Statutes.matkailun_edistamiskeskuksesta,
  Statutes.alusten_paineastioiden_tarkastuksiin,
  Statutes.sahkolaitteistojen_tarkastuksista_pe,
  Statutes.hissien_tarkastuksista_perittavista,
  Statutes.elinkeinohallituksesta,
  Statutes.tyovoima_asiain_piiri_1988,
  Statutes.kauppa_teollisuusministerion_hallinn_1988,
  Statutes.kauppa_teollisuusministerion_hallinn_1988_908,
  Statutes.kauppa_teollisuusministerion_sen_1988,
  Statutes.tyovoima_asiain_piiri_1988_619,
  Statutes.tyovoima_asiain_piiri_1988_176,
  Statutes.kauppa_teollisuusministerion_sen_1988_18,
  Statutes.tyovoima_asiain_piiri_1988_1332,
  Statutes.kauppa_teollisuusministerion_virkoje_1988,
  Statutes.tyovoimaministerion_virkojen_perusta,
  Statutes.merenkulkulaitoksen_virkajarjestelyi,
  Statutes.virkajarjestelyista_1988,
  Statutes.kilpailunrajoituksista,
  Statutes.kilpailuneuvostosta,
  Statutes.aluksenmittaukseen_liittyvista_palkk,
  Statutes.sahkolaitoksen_huolehdittavista_sahk,
  Statutes.ravinto_laakeaineisiin_myonnettavast,
  Statutes.vuoden_ammatti_elinkeinotutkimuksest,
  Statutes.alustoimitusten_rahoitukseen_myonnet_1985,
  Statutes.teknologian_kehittamiskeskuksen_maks,
  Statutes.vientiluotto_oy_n_1985
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (107 statutes). -/
def tyoJaElinkeinoministerioLakikirjaStatutes : List StatuteId :=
  tyoJaElinkeinoministerioLakikirjaStatutesPart1 ++ tyoJaElinkeinoministerioLakikirjaStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship TEM EU-accession & standards decrees:
    - EU Accession State Aid & Technical Regulations Decree (1595/1994): 1.1.1995
    - Geological Survey of Finland Decree (1378/1994): 1.1.1995
    - Household Appliance Energy Labelling Decree (772/1994): 1.9.1994
    - National Metrology Standards System Decree (972/1994): 20.11.1994 -/
inductive TEMLakikirjaInstrument where
  | euAccessionStateAid1994
  | geologicalSurvey1994
  | applianceEnergyLabel1994
  | metrologyStandards1994
  deriving DecidableEq, Repr

def temLakikirjaStatute : TEMLakikirjaInstrument → StatuteId
  | .euAccessionStateAid1994 => Statutes.liittymisesta_unioniin_tehtyyn
  | .geologicalSurvey1994 => Statutes.geologian_tutkimuskeskuksesta_1994
  | .applianceEnergyLabel1994 => Statutes.kodinkoneeseen_liitettavasta_energia
  | .metrologyStandards1994 => Statutes.mittanormaalijarjestelmasta

def temLakikirjaEntryDate : TEMLakikirjaInstrument → Date
  | .euAccessionStateAid1994 => { year := 1995, month := 1, day := 1 }
  | .geologicalSurvey1994 => { year := 1995, month := 1, day := 1 }
  | .applianceEnergyLabel1994 => { year := 1994, month := 9, day := 1 }
  | .metrologyStandards1994 => { year := 1994, month := 11, day := 20 }

def isTEMLakikirjaInForceOn (inst : TEMLakikirjaInstrument) (d : Date) : Bool :=
  decide (temLakikirjaEntryDate inst ≤ d)

theorem tem_lakikirja_rules_and_registry :
    tyoJaElinkeinoministerioLakikirjaStatutes.length = 107 ∧
    (temLakikirjaStatute .euAccessionStateAid1994).sdkNumber = "1595" ∧
    isTEMLakikirjaInForceOn .euAccessionStateAid1994 { year := 1995, month := 1, day := 1 } = true ∧
    isTEMLakikirjaInForceOn .euAccessionStateAid1994 { year := 1994, month := 12, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [tyoJaElinkeinoministerioLakikirjaStatutes, List.length_append]
  rfl

end FinnishLaw.StatuteBook.TyoJaElinkeinoministerioLakikirja
