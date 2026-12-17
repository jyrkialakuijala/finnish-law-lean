import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of the Environment Statute-Book Expansion (32 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 32 live consolidated statutes):
- Asetus yhdyskuntien vesihuoltotoimenpiteiden avustamisesta (97/1995): `/akn/fi/act/statute-consolidated/1995/97/fin@`
- Asetus maksuvaikeuksissa oleville asuntovelallisille myönnettävästä korkotuesta (762/1993): `/akn/fi/act/statute-consolidated/1993/762/fin@`
- Asetus eräiden tehtävien siirtämisestä asuntohallitukselta valtiokonttorille (468/1993): `/akn/fi/act/statute-consolidated/1993/468/fin@`
- Laki eräistä poikkeuksista kuntien valtionosuuslain 8 §:n säännöksiin vuonna 1994 (1313/1993): `/akn/fi/act/statute-consolidated/1993/1313/fin@`
- Asetus taloudellisissa vaikeuksissa oleville asuntovelallisille myönnettävästä korkotuesta (409/1992): `/akn/fi/act/statute-consolidated/1992/409/fin@`
- Asetus asuntotuotantolain mukaisten hankintalainojen myöntämisestä eräissä tapauksissa (413/1992): `/akn/fi/act/statute-consolidated/1992/413/fin@`
- Laki alueen luovuttamisesta Savukosken kunnalle (442/1992): `/akn/fi/act/statute-consolidated/1992/442/fin@`
- Asetus Haapasuon ja Syysniemen sekä Ruunaan luonnonsuojelualueista (132/1991): `/akn/fi/act/statute-consolidated/1991/132/fin@`
-/

namespace FinnishLaw.StatuteBook.YmparistoministerioLakikirja

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (32 statutes). -/
def ymparistoministerioLakikirjaStatutes : List StatuteId := [
  Statutes.yhdyskuntien_vesihuoltotoimenpiteide,
  Statutes.maksuvaikeuksissa_oleville_asuntovel_1993,
  Statutes.tehtavien_siirtamisesta_asuntohallit,
  Statutes.poikkeuksista_kuntien_valtionosuusla_1993,
  Statutes.taloudellisissa_vaikeuksissa_olevill,
  Statutes.asuntotuotantolain_mukaisten_hankint,
  Statutes.alueen_luovuttamisesta_savukosken,
  Statutes.haapasuon_syysniemen_ruunaan,
  Statutes.vesi_ymparistohallinnon_suoritteista,
  Statutes.lammin_biologisen_aseman,
  Statutes.ymparistoministerion_hallinnonalan_v,
  Statutes.vesi_ymparistohallinnon_virkajarjest,
  Statutes.vesi_ymparistohallinnon_virkajarjest_1991,
  Statutes.maastoliikenneasetus_1991,
  Statutes.aluevaihdosta_pelkosenniemen_kunnan,
  Statutes.ymparistoministerion_sen_hallinnonal,
  Statutes.koskiensuojelulain_mukaisten_tehtavi,
  Statutes.asuntohallituksesta,
  Statutes.telkkamaen_luonnonsuojelualueesta,
  Statutes.ymparistoministerion_sen_hallinnonal_1989,
  Statutes.ymparistoministerion_hallinnonalaan,
  Statutes.asuntolainojen_lyhennysten_korkojen,
  Statutes.vesi_ymparistohallinnon_virkojen,
  Statutes.ymparistoministerion_eraan_viran,
  Statutes.jatehuoltotoista,
  Statutes.seitsemisen_kansallispuiston_laajent,
  Statutes.ymparistoministerion_sen_hallinnonal_1988,
  Statutes.ymparistoministerion_sen_hallinnonal_1988_79,
  Statutes.ymparistoministerion_hallinnonalaan_1988,
  Statutes.vesiasiain_neuvottelukunnasta,
  Statutes.oljysuojarahastosta,
  Statutes.patoturvallisuusasetus
]

/-- Verbatim Finlex entry-into-force dates for flagship YM water & housing-support decrees:
    - Municipal Water-Supply Assistance Decree (97/1995): 1.3.1995
    - Distressed Mortgage Borrowers Interest-Subsidy Decree (762/1993): 25.8.1993
    - Housing Board to State Treasury Transfer Decree (468/1993): 1.9.1993 -/
inductive YMLakikirjaInstrument where
  | waterSupplyAid1995
  | distressedMortgageSubsidy1993
  | housingBoardTransfer1993
  deriving DecidableEq, Repr

def ymLakikirjaStatute : YMLakikirjaInstrument → StatuteId
  | .waterSupplyAid1995 => Statutes.yhdyskuntien_vesihuoltotoimenpiteide
  | .distressedMortgageSubsidy1993 => Statutes.maksuvaikeuksissa_oleville_asuntovel_1993
  | .housingBoardTransfer1993 => Statutes.tehtavien_siirtamisesta_asuntohallit

def ymLakikirjaEntryDate : YMLakikirjaInstrument → Date
  | .waterSupplyAid1995 => { year := 1995, month := 3, day := 1 }
  | .distressedMortgageSubsidy1993 => { year := 1993, month := 8, day := 25 }
  | .housingBoardTransfer1993 => { year := 1993, month := 9, day := 1 }

def isYMLakikirjaInForceOn (inst : YMLakikirjaInstrument) (d : Date) : Bool :=
  decide (ymLakikirjaEntryDate inst ≤ d)

theorem ym_lakikirja_rules_and_registry :
    ymparistoministerioLakikirjaStatutes.length = 32 ∧
    (ymLakikirjaStatute .waterSupplyAid1995).sdkNumber = "97" ∧
    isYMLakikirjaInForceOn .waterSupplyAid1995 { year := 1995, month := 3, day := 1 } = true ∧
    isYMLakikirjaInForceOn .distressedMortgageSubsidy1993 { year := 1993, month := 8, day := 24 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.StatuteBook.YmparistoministerioLakikirja
