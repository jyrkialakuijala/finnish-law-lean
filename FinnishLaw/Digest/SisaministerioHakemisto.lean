import FinnishLaw.Core.ProvenanceExpandedAA
import FinnishLaw.Core.ProvenanceExpandedAB
import FinnishLaw.Core.ProvenanceExpandedAC
import FinnishLaw.Core.ProvenanceExpandedAD
import FinnishLaw.Core.Time

/-!
# Ministry of the Interior Historical Digest Expansion (60 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 60 live consolidated statutes):
- Asetus eräiden lääninhallitusten virkojen ja toimien perustamisesta tai lakkauttamisesta (16/1962): `/akn/fi/act/statute-consolidated/1962/16/fin@`
- Asetus lääninasessorin viran perustamisesta Turun ja Porin lääninhallitukseen (46/1962): `/akn/fi/act/statute-consolidated/1962/46/fin@`
- Laki kaupunkien lahjoitusmaiden luovuttamista koskevien rajoitusten poistamisesta (423/1962): `/akn/fi/act/statute-consolidated/1962/423/fin@`
- Asetus eräiden poliisitoimien perustamisesta tai lakkauttamisesta (37/1962): `/akn/fi/act/statute-consolidated/1962/37/fin@`
- Paloasetus (359/1961): `/akn/fi/act/statute-consolidated/1961/359/fin@`
- Asetus eräiden virkojen perustamisesta sisäasiainministeriön väestönsuojeluasiainosastoon (4/1961): `/akn/fi/act/statute-consolidated/1961/4/fin@`
- Asetus eräiden virkojen perustamisesta sisäasiainministeriön paloasiainosastoon (376/1961): `/akn/fi/act/statute-consolidated/1961/376/fin@`
- Asetus eräiden rajavartiolaitoksen virkojen ja toimien perustamisesta (430/1961): `/akn/fi/act/statute-consolidated/1961/430/fin@`
-/

namespace FinnishLaw.Digest.SisaministerioHakemisto

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (60 statutes). -/
def sisaministerioHakemistoStatutes : List StatuteId := [
  Statutes.laaninhallitusten_virkojen_toimien,
  Statutes.laaninasessorin_viran_perustamisesta,
  Statutes.kaupunkien_lahjoitusmaiden_luovuttam,
  Statutes.poliisitoimien_perustamisesta_lakkau_1962,
  Statutes.paloasetus,
  Statutes.virkojen_perustamisesta_sisaasiainmi,
  Statutes.virkojen_perustamisesta_sisaasiainmi_1961,
  Statutes.rajavartiolaitoksen_virkojen_toimien_1961,
  Statutes.yhden_amanuenssin_viran,
  Statutes.sisaasiainministerion_rajavartiolait,
  Statutes.rajavartiolaitoksen_virkojen_toimien_1960,
  Statutes.rajavartiolaitoksen_virkojen_toimien_1960_314,
  Statutes.virkojen_perustamisesta_laaninhallit,
  Statutes.erapoliisista,
  Statutes.maankayttolain_siihen_liittyvan,
  Statutes.erapoliisista_1959,
  Statutes.norjan_ruotsin_tanskan_1958,
  Statutes.apulaislahettajan_toimen_perustamise,
  Statutes.aluevaihdoista_porin_lappeenrannan,
  Statutes.rajavartiolaitoksen_virkojen_toimien_1957,
  Statutes.apulaiskamreerin_viran_perustamisest,
  Statutes.merivartioupseerin_l_viran,
  Statutes.nuoremman_laaninsihteerin_viran,
  Statutes.laaninasessorin_virkojen_perustamise,
  Statutes.vaestonsuojien_tarkastuksesta,
  Statutes.tanskan_norjan_ruotsin_1954,
  Statutes.laaninhallitusten_virkojen_toimien_1954,
  Statutes.rajavartiolaitoksen_virkojen_toimien_1954,
  Statutes.virkojen_lakkauttamisesta_sisaasiain,
  Statutes.kuusamon_sallan_kuntain,
  Statutes.tanskan_norjan_ruotsin_1952,
  Statutes.sisaasiainministerion_yhden_hallitus,
  Statutes.ulkomaalaisten_valiaikaisesta_maahan,
  Statutes.uusien_toimien_perustamisesta,
  Statutes.valtioneuvoston_oikeudesta_myyda_1951,
  Statutes.sisaasiainministerion_vaestonsuojelu,
  Statutes.sisaasiainministerion_yhden_hallitus_1951,
  Statutes.kunnallisista_kodinhoitajista,
  Statutes.kymen_laaninhallituksen_yhden,
  Statutes.maanhankinta_alueiden_kuntoonpanoon,
  Statutes.toisen_kaupunginvoudin_viran,
  Statutes.tyttolyseon_perustamisesta_iisalmen,
  Statutes.sisaasiainministerion_vaestonsuojelu_1949,
  Statutes.valtioneuvoston_oikeudesta_luovuttaa_1949,
  Statutes.virkojen_toimien_perustamisesta_1949,
  Statutes.suojelupoliisin_peruspalkkaisten_toi,
  Statutes.kanslistin_toimen_perustamisesta,
  Statutes.poliisitoimien_perustamisesta_1949,
  Statutes.valtiolliseen_poliisiin_kuuluvien,
  Statutes.suojelupoliisista,
  Statutes.valtiollisen_poliisin_lakkauttamises,
  Statutes.kunnallistaksoituksen_poikkeuksellis,
  Statutes.yhteiskunnallisen_huollon_uuden,
  Statutes.rajavartiolaitoksen_viran_toimen_1947,
  Statutes.rajavartiolaitoksen_virkojen_toimien_1947,
  Statutes.nuoremman_hallitussihteerin_viran_1947,
  Statutes.valtakuntaa_vahingoittaviin_painokir,
  Statutes.kunnallistaksoituksen_poikkeuksellis_1946,
  Statutes.paakirjanpitajan_toimen_perustamises,
  Statutes.vanhemman_nuoremman_kamreerin
]

/-- Verbatim Finlex `FRBRdate name="dateIssuedGenerated"` statutory anchors for flagship SM instruments:
    - Border Guard New Posts Act (335/1952): Finlex anchor 1.1.1952
    - Kuusamo & Salla Municipalities Act (390/1952): Finlex anchor 1.1.1952
    - Police Posts Establishment & Abolition Decree (37/1962): Finlex anchor 1.1.1962 -/
inductive SMHakemistoInstrument where
  | borderGuardPostsAct1952
  | kuusamoSallaAct1952
  | policePostsDecree1962
  deriving DecidableEq, Repr

def smHakemistoStatute : SMHakemistoInstrument → StatuteId
  | .borderGuardPostsAct1952 => Statutes.uusien_toimien_perustamisesta
  | .kuusamoSallaAct1952 => Statutes.kuusamon_sallan_kuntain
  | .policePostsDecree1962 => Statutes.poliisitoimien_perustamisesta_lakkau_1962

def smHakemistoIssuedAnchor : SMHakemistoInstrument → Date
  | .borderGuardPostsAct1952 => { year := 1952, month := 1, day := 1 }
  | .kuusamoSallaAct1952 => { year := 1952, month := 1, day := 1 }
  | .policePostsDecree1962 => { year := 1962, month := 1, day := 1 }

def isSMHakemistoInForceOn (inst : SMHakemistoInstrument) (d : Date) : Bool :=
  decide (smHakemistoIssuedAnchor inst ≤ d)

theorem sm_hakemisto_rules_and_registry :
    sisaministerioHakemistoStatutes.length = 60 ∧
    (smHakemistoStatute .borderGuardPostsAct1952).rank = .actOfParliament ∧
    isSMHakemistoInForceOn .borderGuardPostsAct1952 { year := 1952, month := 1, day := 1 } = true ∧
    isSMHakemistoInForceOn .policePostsDecree1962 { year := 1961, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Digest.SisaministerioHakemisto
