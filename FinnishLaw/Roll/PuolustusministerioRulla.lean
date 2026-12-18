import FinnishLaw.Core.ProvenanceExpandedBK
import FinnishLaw.Core.ProvenanceExpandedBL
import FinnishLaw.Core.ProvenanceExpandedBM
import FinnishLaw.Core.ProvenanceExpandedBO
import FinnishLaw.Core.ProvenanceExpandedBP
import FinnishLaw.Core.ProvenanceExpandedBQ
import FinnishLaw.Core.ProvenanceExpandedBR
import FinnishLaw.Core.Time

/-!
# Ministry of Defence Statutory Roll Catalogue & Repeal Rules (58 Statutes)

Finlex Open Data provenance catalogue & flagship lifecycle/repeal rules (`statute-consolidated.zip`,
Tier 2 provenance classification + selected `StatuteLifecycle` / `RepealEdge` checks).
Representative instruments in this ministry roll (58 catalogued statutes):
- Laki Tanskan, Suomen, Norjan ja Ruotsin välillä puolustusmateriaalialan teollisuuden yhteistyön tukemisesta tehdyn sopimuksen lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain kumoamisesta (102/2022): `/akn/fi/act/statute-consolidated/2022/102/fin@`
- Laki Suomen ja Amerikan Yhdysvaltojen välillä vastavuoroisista puolustushankinnoista tehdyn pöytäkirjan lainsäädännön alaan kuuluvien määräysten voimaansaattamisesta annetun lain kumoamisesta (459/2019): `/akn/fi/act/statute-consolidated/2019/459/fin@`
- Laki Jehovan todistajien vapauttamisesta asevelvollisuuden suorittamisesta eräissä tapauksissa annetun lain kumoamisesta (330/2019): `/akn/fi/act/statute-consolidated/2019/330/fin@`
- Laki sotalaitokselle rauhanaikana annettavista luontaissuorituksista annetun lain kumoamisesta (552/2007): `/akn/fi/act/statute-consolidated/2007/552/fin@`
- Laki valtioneuvoston oikeudesta luovuttaa Lapuan patruunatehtaan hallinnassa olevaa omaisuutta perustettavalle osakeyhtiölle sekä ryhtyä eräisiin muihin yhtiön perustamiseen liittyviin järjestelyihin annetun lain kumoamisesta (919/1996): `/akn/fi/act/statute-consolidated/1996/919/fin@`
- Laki naisten ja miesten välisestä tasa-arvosta annetun lain 2 §:n 3 momentin kumoamisesta (196/1995): `/akn/fi/act/statute-consolidated/1995/196/fin@`
-/

namespace FinnishLaw.Roll.PuolustusministerioRulla

open FinnishLaw.Core

/-- Complete Finlex provenance catalogue for this Finnish ministry roll (58 statutes). -/
def puolustusministerioRullaStatutes : List StatuteId := [
  Statutes.valmisteverotuslain_n_muuttamisesta,
  Statutes.henkilotietojen_kasittelysta_puolust,
  Statutes.maa_asemista_tutkista_2026,
  Statutes.sotilaallisesta_kriisinhallinnasta_l,
  Statutes.liikelaitoksista_lain_n,
  Statutes.puolustusvoimista_lain_muuttamisesta,
  Statutes.autoverolain_n_muuttamisesta,
  Statutes.sotilasajoneuvolain_muuttamisesta_la,
  Statutes.arvonlisaverolain_muuttamisesta_lain,
  Statutes.tullilain_n_muuttamisesta,
  Statutes.ulkomaalaislain_muuttamisesta_lain,
  Statutes.ajoneuvolain_muuttamisesta_lain,
  Statutes.tanskan_norjan_ruotsin_2022,
  Statutes.tanskan_norjan_ruotsin_2022_102,
  Statutes.tanskan_norjan_ruotsin_2022_761,
  Statutes.puolustushallinnon_rakennuslaitoksen,
  Statutes.amerikan_yhdysvaltojen_valilla_2019,
  Statutes.jehovan_todistajien_vapauttamisesta,
  Statutes.puolustusvoimien_sotilaspuvuista_vir,
  Statutes.sotalaitokselle_rauhanaikana_annetta,
  Statutes.sotilasajoneuvoasetuksen_kumoamisest,
  Statutes.maanpuolustusopistosta_kumoamisesta,
  Statutes.puolustusneuvostosta_kumoamisesta,
  Statutes.puolustusministerion_paatos_puolustu_1999,
  Statutes.virkamiesten_maksuttoman_sairaanhoid,
  Statutes.puolustusministerion_ilmoitus_palvel,
  Statutes.puolustusministerion_ilmoitus_minist,
  Statutes.puolustusministerion_ilmoitus_minist_1998,
  Statutes.puolustusministerion_ilmoitus_minist_1998_40,
  Statutes.puolustusministerion_ilmoitus_minist_1997,
  Statutes.valtioneuvoston_oikeudesta_luovuttaa_1996,
  Statutes.puolustusministerion_paatos_ohjustek,
  Statutes.puolustusministerion_paatos_ohjustek_1995,
  Statutes.naisten_miesten_valisesta_1995_196,
  Statutes.puolustusministerion_ilmoitus_minist_1995,
  Statutes.puolustustarvikkeiden_maastaviennist_1994,
  Statutes.puolustusvoimissa_annettavasta_muoni,
  Statutes.hevosten_ajoneuvojen_ottamisesta_1993,
  Statutes.sotavaen_kunniatuomioistuimista_lain,
  Statutes.sotilaskyydityksesta_lain_kumoamises,
  Statutes.sotilasmajoituksesta_lain_kumoamises,
  Statutes.puolustustarvikkeiden_maastaviennist_1992,
  Statutes.sotilasopetuslaitoksista_lain_kumoam,
  Statutes.asevelvollisuuslain_n_momentin,
  Statutes.siviilipalveluslain_n_kumoamisesta,
  Statutes.puolustusvoimien_virkojen_lakkauttam_1991_1140,
  Statutes.puolustusvoimien_virkojen_lakkauttam_1991_910,
  Statutes.asevelvolliselle_suoritettavasta_pai,
  Statutes.puolustusministerion_hallinnonalan_v_1990,
  Statutes.puolustusvoimien_virkojen_nimien,
  Statutes.puolustusvoimien_virkojen_nimien_1990,
  Statutes.puolustusministerion_hallinnonalan_v_1989,
  Statutes.puolustusvoimien_virkojen_nimien_1989,
  Statutes.puolustusministerion_hallinnonalan_v_1988_858,
  Statutes.puolustusministerion_viroista_toimis,
  Statutes.puolustusvoimista_lain_muuttamisesta_1988,
  Statutes.sotilasvalasta_n_muuttamisesta,
  Statutes.asevelvollisuuslain_n_muuttamisesta
]

/-- Verbatim Finlex lifecycles for flagship PLM acts in this roll:
    - Nordic Defence Material Industry Cooperation Act (102/2022): issued 28.1.2022, eff. 30.7.2022
    - Finland–US Reciprocal Defence Procurement Protocol Act (459/2019): issued 29.3.2019, eff. 3.10.2019
    - Jehovah's Witnesses Conscription Exemption Repeal Act (330/2019): issued 15.3.2019, eff. 1.4.2019 -/
inductive PLMRullaInstrument where
  | nordicDefenceMaterial2022
  | usReciprocalDefenceProc2019
  | jehovahWitnessExemptionRepeal2019
  deriving DecidableEq, Repr

def plmRullaStatute : PLMRullaInstrument → StatuteId
  | .nordicDefenceMaterial2022 => Statutes.tanskan_norjan_ruotsin_2022_102
  | .usReciprocalDefenceProc2019 => Statutes.amerikan_yhdysvaltojen_valilla_2019
  | .jehovahWitnessExemptionRepeal2019 => Statutes.jehovan_todistajien_vapauttamisesta

def plmRullaLifecycle : PLMRullaInstrument → StatuteLifecycle
  | .nordicDefenceMaterial2022 => {
      enactedOn := { year := 2022, month := 1, day := 28 }
      inForce := { validFrom := { year := 2022, month := 7, day := 30 }, validTo := none }
    }
  | .usReciprocalDefenceProc2019 => {
      enactedOn := { year := 2019, month := 3, day := 29 }
      inForce := { validFrom := { year := 2019, month := 10, day := 3 }, validTo := none }
    }
  | .jehovahWitnessExemptionRepeal2019 => {
      enactedOn := { year := 2019, month := 3, day := 15 }
      inForce := { validFrom := { year := 2019, month := 4, day := 1 }, validTo := none }
    }

def isPLMRullaInForceOn (inst : PLMRullaInstrument) (d : Date) : Bool :=
  (plmRullaLifecycle inst).inForce.contains d

/-- Semantic repeal edge: Act 330/2019 repeals the Jehovah's Witnesses Conscription Exemption
    Act (645/1985) effective 1.4.2019. -/
def jehovahWitnessExemptionRepealEdge : RepealEdge := {
  repealingStatute := "330/2019"
  repealedStatute := "645/1985"
  effectiveOn := { year := 2019, month := 4, day := 1 }
}

theorem plm_rulla_rules_and_registry :
    puolustusministerioRullaStatutes.length = 58 ∧
    (plmRullaStatute .jehovahWitnessExemptionRepeal2019).rank = .actOfParliament ∧
    isPLMRullaInForceOn .jehovahWitnessExemptionRepeal2019 { year := 2019, month := 4, day := 1 } = true ∧
    isPLMRullaInForceOn .jehovahWitnessExemptionRepeal2019 { year := 2019, month := 3, day := 31 } = false := by
  exact ⟨rfl, rfl, by decide, by decide⟩

end FinnishLaw.Roll.PuolustusministerioRulla
