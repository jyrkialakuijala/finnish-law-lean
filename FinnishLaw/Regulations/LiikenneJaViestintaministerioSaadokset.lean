import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of Transport and Communications Regulations Expansion (82 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 82 live consolidated statutes):
- Valtioneuvoston asetus Varustamoliikelaitoksesta (979/2003): `/akn/fi/act/statute-consolidated/2003/979/fin@`
- Valtioneuvoston asetus Luotsausliikelaitoksesta (980/2003): `/akn/fi/act/statute-consolidated/2003/980/fin@`
- Konttiasetus (1145/1998): `/akn/fi/act/statute-consolidated/1998/1145/fin@`
- Radioasetus (869/1992): `/akn/fi/act/statute-consolidated/1992/869/fin@`
- Asetus joukkoliikenteen tarkastusmaksusta (498/1979): `/akn/fi/act/statute-consolidated/1979/498/fin@19950906`
- Alusrekisteriasetus (874/1993): `/akn/fi/act/statute-consolidated/1993/874/fin@19940960`
- Valtioneuvoston asetus liikennemerkkejä ja -opasteita koskevaa yleissopimusta täydentävään eurooppalaiseen sopimukseen liitettävään tiemerkintöjä käsittelevään pöytäkirjaan tehdyistä muutoksista (918/2026): `/akn/fi/act/statute-consolidated/2026/918/fin@`
- Valtioneuvoston asetus lentoliikenteestä Seychellien kanssa tehdystä sopimuksesta (1047/2026): `/akn/fi/act/statute-consolidated/2026/1047/fin@`
-/

namespace FinnishLaw.Regulations.LiikenneJaViestintaministerioSaadokset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (82 statutes). -/
def liikenneJaViestintaministerioSaadoksetStatutes : List StatuteId := [
  Statutes.varustamoliikelaitoksesta,
  Statutes.luotsausliikelaitoksesta,
  Statutes.konttiasetus,
  Statutes.radioasetus,
  Statutes.joukkoliikenteen_tarkastusmaksusta,
  Statutes.alusrekisteriasetus,
  Statutes.liikennemerkkeja_opasteita_koskevaa_2026_918,
  Statutes.lentoliikenteesta_seychellien_kanssa,
  Statutes.ihmishengen_turvallisuudesta_merella_2026,
  Statutes.lentoliikenteesta_ruandan_kanssa_2026,
  Statutes.alusten_aiheuttaman_meren_2025,
  Statutes.alusten_painolastivesien_sedimenttie,
  Statutes.lentoliikenteesta_chilen_kanssa,
  Statutes.ihmishengen_turvallisuudesta_merella_2025,
  Statutes.alusten_aiheuttaman_meren_2025_891,
  Statutes.alusten_aiheuttaman_meren_2025_893,
  Statutes.jatteen_muun_aineen_2025,
  Statutes.turvallisesta_ympariston_kannalta_2025,
  Statutes.kansainvalisesta_taksiliikenteesta_t,
  Statutes.ennen_viestintapalvelusopimuksen_tek,
  Statutes.lentoliikenteesta_meksikon_kanssa,
  Statutes.lentoliikenteesta_vietnamin_kanssa,
  Statutes.tasapainoisesta_lahestymistavasta_le,
  Statutes.vahvan_sahkoisen_tunnistuspalvelun,
  Statutes.vaarallisten_ymparistoa_pilaavien,
  Statutes.vaarallisten_tavaroiden_kansainvalis,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2026,
  Statutes.kansainvalisista_paaliikennevaylista,
  Statutes.ihmishengen_turvallisuudesta_merella_2026_1138,
  Statutes.ihmishengen_turvallisuudesta_merella_2026_320,
  Statutes.maailman_postiliiton_yleisohjesaanno,
  Statutes.sen_jasenvaltioiden_sveitsin,
  Statutes.maailman_postiliiton_yleissopimuksen,
  Statutes.vaarallisten_tavaroiden_kansainvalis_2025,
  Statutes.ihmishengen_turvallisuudesta_merella_2025_1025,
  Statutes.radiolaitteiden_vaatimustenmukaisuud,
  Statutes.sahkoisen_viestinnan_palvelujen,
  Statutes.rajat_ylittavasta_toiminnasta,
  Statutes.kunnan_maksuosuudesta_nopean,
  Statutes.huomattavan_markkinavoiman_yrityksen,
  Statutes.kansainvalisen_tieliikenteen_kuljetu,
  Statutes.katsastustoiminnan_koulutustoimikunn,
  Statutes.merityota_koskevaan_vuoden,
  Statutes.saimaan_kanavavaltuutetun_kelpoisuus,
  Statutes.postin_toimipisteiden_sijoittamisest,
  Statutes.pelastuspalkkion_jakamisessa_noudate,
  Statutes.liikenneministerion_paatos_aluksen,
  Statutes.tuen_myontamisesta_ulkomaanliikentee,
  Statutes.liikenneministerion_paatos_telepalve,
  Statutes.tuen_myontamisesta_ulkomaanliikentee_1991,
  Statutes.liikenneministerion_paatos_vesikulje,
  Statutes.liikenneministerion_paatos_kiinteide,
  Statutes.pientonniston_korkomenojen_alentamis,
  Statutes.liikenneministerion_paatos_postipalv,
  Statutes.liikenneministerion_paatos_luvanvara,
  Statutes.liikenneministerion_paatos_sahkosano,
  Statutes.liikenneministerion_paatos_aluksen_1999,
  Statutes.liikenneministerion_paatos_ulkomaanl,
  Statutes.liikenneministerion_paatos_aluksen_1990,
  Statutes.liikenneministerion_paatos_valtionav,
  Statutes.liikenneministerion_paatos_radiolain,
  Statutes.liikenneministerion_paatos_kaapelika,
  Statutes.liikenneministerion_paatos_etuoikeus,
  Statutes.liikenneministerion_paatos_linja,
  Statutes.liikenneministerion_paatos_mainonnas,
  Statutes.liikenneministerion_paatos_tilaajalu,
  Statutes.liikenneministerion_paatos_yhteisoje,
  Statutes.liikenneministerion_paatos_rajoitetu,
  Statutes.liikenneministerion_paatos_palveluve,
  Statutes.liikenneministerion_paatos_maanteide,
  Statutes.liikenneministerion_paatos_tavaranku,
  Statutes.liikenneministerion_paatos_teletoimi,
  Statutes.liikenneministerion_paatos_sahkosano_1990,
  Statutes.liikenneministerion_paatos_ajoneuvoj,
  Statutes.liikenneministerion_paatos_henkiloli,
  Statutes.liikenneministerion_paatos_yksityisy,
  Statutes.liikenneministerion_paatos_toimiluvi,
  Statutes.liikenneministerion_paatos_vaarallis,
  Statutes.liikenneministerion_paatos_joukkolii,
  Statutes.liikenneministerion_paatos_vaarallis_1995,
  Statutes.liikenneministerion_paatos_vahaisest,
  Statutes.liikenneministerion_paatos_tarkentav
]

/-- Valtioneuvoston asetukset Varustamoliikelaitoksesta (979/2003) 1 § &
    Luotsausliikelaitoksesta (980/2003) 1 §: State maritime enterprise board consists of a Chair
    plus 4 to 7 other members. -/
def stateMaritimeEnterpriseBoardValid (otherMembers : Nat) : Bool :=
  decide (4 ≤ otherMembers ∧ otherMembers ≤ 7)

/-- Konttiasetus (1145/1998) 9 §:
    CSC shipping-container safety approval plate must measure at least 100 × 200 mm and be made
    of corrosion-resistant, fireproof material. -/
def containerSafetyPlateCompliant (heightMm widthMm : Nat) (stainlessAndFireproof : Bool) : Bool :=
  stainlessAndFireproof && decide (heightMm ≥ 100 ∧ widthMm ≥ 200)

theorem lvm_saadokset_rules_and_registry :
    liikenneJaViestintaministerioSaadoksetStatutes.length = 82 ∧
    stateMaritimeEnterpriseBoardValid 4 = true ∧
    stateMaritimeEnterpriseBoardValid 7 = true ∧
    stateMaritimeEnterpriseBoardValid 8 = false ∧
    containerSafetyPlateCompliant 100 200 true = true ∧
    containerSafetyPlateCompliant 99 200 true = false ∧
    containerSafetyPlateCompliant 100 200 false = false := by
  exact ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩

end FinnishLaw.Regulations.LiikenneJaViestintaministerioSaadokset
