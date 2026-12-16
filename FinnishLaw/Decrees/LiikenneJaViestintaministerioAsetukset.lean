import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of Transport and Communications Decree Expansion (52 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 52 live consolidated decrees):
- Valtioneuvoston asetus ulkomaisten alusten tarkastuksesta Suomessa (1241/2010): `/akn/fi/act/statute-consolidated/2010/1241/fin@20191093`
- Valtioneuvoston asetus alusliikennepalvelusta (763/2005): `/akn/fi/act/statute-consolidated/2005/763/fin@20240093`
- Valtioneuvoston asetus radiotaajuuksien käytöstä ja taajuussuunnitelmasta Ahvenanmaan maakunnassa (1244/2014): `/akn/fi/act/statute-consolidated/2014/1244/fin@20260254`
- Valtioneuvoston asetus Ratahallintokeskuksesta (669/2006): `/akn/fi/act/statute-consolidated/2006/669/fin@`
- Liikenneministeriön asetus alushankintalainojen korkotuen myöntämisen yleisistä ehdoista (564/2000): `/akn/fi/act/statute-consolidated/2000/564/fin@`
- Valtioneuvoston asetus Merenkulkulaitoksesta (504/2006): `/akn/fi/act/statute-consolidated/2006/504/fin@`
- Valtioneuvoston asetus rautatiejärjestelmän yhteentoimivuudesta (284/2019): `/akn/fi/act/statute-consolidated/2019/284/fin@20210011`
- Liikenne- ja viestintäministeriön asetus ajoneuvojen yksittäishyväksyjien jatkokoulutuksesta ja kokeista (796/2014): `/akn/fi/act/statute-consolidated/2014/796/fin@20181154`
-/

namespace FinnishLaw.Decrees.LiikenneJaViestintaministerioAsetukset

open FinnishLaw.Core

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (52 decrees). -/
def liikenneJaViestintaministerioAsetuksetStatutes : List StatuteId := [
  Statutes.ulkomaisten_alusten_tarkastuksesta,
  Statutes.alusliikennepalvelusta,
  Statutes.radiotaajuuksien_kaytosta_taajuussuu,
  Statutes.ratahallintokeskuksesta,
  Statutes.liikenneministerion_alushankintalain,
  Statutes.merenkulkulaitoksesta,
  Statutes.rautatiejarjestelman_yhteentoimivuud,
  Statutes.ajoneuvojen_yksittaishyvaksyjien_jat,
  Statutes.rautatievirastosta,
  Statutes.maanteista,
  Statutes.irtolastialusten_turvallisesta_lasta,
  Statutes.tuotteiden_esteettomyysvaatimuksista_2023,
  Statutes.ajoneuvojen_katsastustoiminnan_laadu,
  Statutes.ilmailuhallinnosta,
  Statutes.saaristoliikenteen_tukemiseksi_myonn,
  Statutes.autojen_polttoaineenkulutuksen_hiili,
  Statutes.varustamoiden_taloudellisten_vahinko,
  Statutes.ajopiirturikorttien_myontamisesta_po,
  Statutes.merilain_luvun,
  Statutes.rautatieliikenteen_harjoittajille_ta,
  Statutes.sanomalehdiston_tuesta,
  Statutes.sanomalehtijakeluun_myonnettavasta_v,
  Statutes.yksityisteista,
  Statutes.laajakaistarakentamisen_tuesta,
  Statutes.digitaalisten_palvelujen_saavutettav,
  Statutes.radiotaajuuksien_huutokaupasta_taaju,
  Statutes.liikenteen_palvelujen_valtionavustuk,
  Statutes.radiotaajuuksien_huutokaupasta_taaju_2018,
  Statutes.radiotaajuuksien_huutokaupasta,
  Statutes.nakemaalueista,
  Statutes.nimetyn_katsastajan_aluksenmittaajan,
  Statutes.tieliikenteen_sosiaalilainsaadannon,
  Statutes.liikenne_viestintavirastosta,
  Statutes.merilain_a_luvun,
  Statutes.maanteiden_rautateiden_paavaylista,
  Statutes.vaylavirastosta,
  Statutes.rautatieliikenteen_aikataulukaudesta,
  Statutes.ilmatieteen_laitoksesta,
  Statutes.radio_telepaatelaitteiden_arviointil,
  Statutes.radoista,
  Statutes.moottoriliikenteen_ansiomitalista,
  Statutes.ilmailulaitoksesta,
  Statutes.ajokorttiin_tehtavista_merkinnoista,
  Statutes.liikennemerkkeja_opasteita_koskevaan_2026,
  Statutes.liikennemerkkeja_opasteita_koskevaa_2026_917,
  Statutes.maailman_postiliiton_yleissopimukses,
  Statutes.nimetylle_katsastajalle_aluksenmitta,
  Statutes.tarkoituksenmukaisen_internetyhteyde,
  Statutes.eurooppalaisesta_ajoneuvo_ajokorttit,
  Statutes.tieliikenteen_turvallisuustoiminnan,
  Statutes.saimaan_kanavan_kaytosta,
  Statutes.linjaliikenteen_sarjalipputaksoista
]

/-- Valtioneuvoston asetus radiotaajuuksien käytöstä ja taajuussuunnitelmasta (1244/2014) 4 §:
    Analog FM radio broadcasting band in Finland is 87.5–108.0 MHz (875–1,080 tenths of MHz). -/
def inFinnishAnalogFMBandTenthsMHz (freqTenthsMHz : Nat) : Bool :=
  decide (875 ≤ freqTenthsMHz ∧ freqTenthsMHz ≤ 1080)

/-- Valtioneuvoston asetus ajoneuvojen yksittäishyväksyjien jatkokoulutuksesta (796/2014) 4 §:
    General continuing-education module for single-vehicle approvers must be at least 7 lesson hours. -/
def vehicleApproverGeneralTrainingMet (lessonHours : Nat) : Bool :=
  decide (lessonHours ≥ 7)

/-- Liikenneministeriön asetus alushankintalain nojalla myönnettävästä korkotuesta (564/2000) 3 §:
    Interest-subsidised ship acquisition loan may cover at most 50 % of the vessel acquisition cost. -/
def maxSubsidisedShipLoanCents (vesselAcquisitionCost : NatCents) : NatCents :=
  vesselAcquisitionCost * 50 / 100

theorem lvm_asetukset_rules_and_registry (cost : NatCents) :
    liikenneJaViestintaministerioAsetuksetStatutes.length = 52 ∧
    maxSubsidisedShipLoanCents cost ≤ cost ∧
    inFinnishAnalogFMBandTenthsMHz 940 = true ∧
    inFinnishAnalogFMBandTenthsMHz 874 = false ∧
    inFinnishAnalogFMBandTenthsMHz 1081 = false ∧
    vehicleApproverGeneralTrainingMet 7 = true ∧
    vehicleApproverGeneralTrainingMet 6 = false ∧
    maxSubsidisedShipLoanCents (euros 10_000_000) = euros 5_000_000 := by
  refine ⟨rfl, ?_, rfl, rfl, rfl, rfl, rfl, rfl⟩
  dsimp only [maxSubsidisedShipLoanCents, NatCents]
  omega

end FinnishLaw.Decrees.LiikenneJaViestintaministerioAsetukset
