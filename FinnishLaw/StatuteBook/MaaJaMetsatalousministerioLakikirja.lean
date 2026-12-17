import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of Agriculture & Forestry Statute-Book Expansion (93 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 93 live consolidated statutes):
- Asetus maa- ja metsätalouden rakennepoliittisista toimenpiteistä (1259/1995): `/akn/fi/act/statute-consolidated/1995/1259/fin@`
- Asetus maidon tuotantokiintiöistä (158/1994): `/akn/fi/act/statute-consolidated/1994/158/fin@`
- Asetus maataloustuotteiden markkinajärjestelmästä (287/1994): `/akn/fi/act/statute-consolidated/1994/287/fin@`
- Asetus kotieläintuotannon ohjaamisesta (26/1994): `/akn/fi/act/statute-consolidated/1994/26/fin@`
- Asetus Kansainvälisen Itämeren kalastuskomission suositusten mukaisten vuoden 1994 saaliskiintiöiden voimaansaattamisesta (274/1994): `/akn/fi/act/statute-consolidated/1994/274/fin@`
- Asetus Valtion viljavaraston liiketoiminnoista muodostettavasta osakeyhtiöstä annetun lain voimaantulosta (1035/1994): `/akn/fi/act/statute-consolidated/1994/1035/fin@`
- Asetus maatalouden markkinointineuvostosta (82/1994): `/akn/fi/act/statute-consolidated/1994/82/fin@`
- Asetus eräiden Suomen liittymisestä Euroopan unioniin tehtyyn sopimukseen liittyvien maa- ja metsätalousministeriön hallinnonalaan kuuluvien lakien voimaantulosta (1580/1994): `/akn/fi/act/statute-consolidated/1994/1580/fin@`
-/

namespace FinnishLaw.StatuteBook.MaaJaMetsatalousministerioLakikirja

open FinnishLaw.Core

private def maaJaMetsatalousministerioLakikirjaStatutesPart1 : List StatuteId := [
  Statutes.maa_metsatalouden_rakennepoliittisis,
  Statutes.maidon_tuotantokiintioista,
  Statutes.maataloustuotteiden_markkinajarjeste,
  Statutes.kotielaintuotannon_ohjaamisesta,
  Statutes.kansainvalisen_itameren_kalastuskomi,
  Statutes.viljavaraston_liiketoiminnoista_muod,
  Statutes.maatalouden_markkinointineuvostosta,
  Statutes.liittymisesta_unioniin_tehtyyn_1994_1580,
  Statutes.liittymisesta_unioniin_tehtyyn_1994_1573,
  Statutes.riista_kalatalouden_tutkimuslaitokse,
  Statutes.kasvinjalostuslaitoksesta,
  Statutes.kansainvalisen_itameren_kalastuskomi_1993,
  Statutes.valtioneuvoston_oikeudesta_luovuttaa_1993,
  Statutes.geodeettisen_laitoksen_suoritteista,
  Statutes.elainlaakintahallinnon_alaan_kuuluvi,
  Statutes.metsahallituksesta_1993,
  Statutes.talousalueesta_tehtyyn_sopimukseen,
  Statutes.rehulain_lannoitelain_siemenkauppala,
  Statutes.maatalousyrittajien_luopumiskorvauks,
  Statutes.kasvintuotannon_tarkastuskeskuksesta,
  Statutes.maaseutuelinkeinopiireista,
  Statutes.kansainvalisen_itameren_kalastuskomi_1992,
  Statutes.metsahallituksesta_1992,
  Statutes.geodeettisesta_laitoksesta,
  Statutes.metsahallituksen_liiketoiminnasta,
  Statutes.maataloustulolain_saannosten_vuonna,
  Statutes.poronlihan_tarkastuksesta,
  Statutes.metsantutkimuslaitoksesta_1991,
  Statutes.oikeudesta_hankkia_maa_1991,
  Statutes.lamminveristen_ravihevosten_maahantu,
  Statutes.kansainvalisen_itameren_kalastuskomi_1991,
  Statutes.maataloustulolain_saannosten_vuonna_1991,
  Statutes.ratsuhevosten_ponien_maahantuonnista,
  Statutes.peltoalan_perusteella_suoritettavast,
  Statutes.maa_metsatalousministerion_hallinnon_1991,
  Statutes.maatilahallinnon_suoritteista_peritt,
  Statutes.metsanparannuslainojen_takaisinperin,
  Statutes.koltta,
  Statutes.maataloustulolain_saannosten_vuonna_1991_1386,
  Statutes.maatalouden_tutkimuskeskuksesta,
  Statutes.maatalousteknologian_tutkimuslaitoks,
  Statutes.maatilahallinnosta,
  Statutes.maa_metsatalousministerion_hallinnon_1990,
  Statutes.maataloushallinnon_maatilarekisteris,
  Statutes.metsahallinnon_virkajarjestelyista,
  Statutes.vuoden_maatalouslaskennasta,
  Statutes.maidon_sianlihan_vientikustannusmaks,
  Statutes.elainlaaketieteellisesta_laitoksesta,
  Statutes.vuoden_maatalouslaskennasta_1989,
  Statutes.viljavarastosta,
  Statutes.karttakeskuksesta,
  Statutes.maatalouslautakunnista,
  Statutes.riista_kalatalouden_tutkimuslaitokse_1989,
  Statutes.kananmunien_kananmunavalmisteiden_ta,
  Statutes.maa_metsatalousministerion_hallinnon_1989,
  Statutes.siementarkastuslaitoksen_siirtamises,
  Statutes.maa_metsatalousministerion_hallinnon_1989_835,
  Statutes.maanmittaushallinnon_virkojen_perust,
  Statutes.metsahallinnon_virkajarjestelyista_1989,
  Statutes.itamerella_harjoitettavaa_kalastusta,
  Statutes.maataloushallinnosta,
  Statutes.rehujen_lannoitteiden_tarkastuksesta,
  Statutes.siipikarjanlihan_tarkastuksesta,
  Statutes.maatalouden_tutkimuskeskuksen_suorit,
  Statutes.maa_metsatalousministerion_hallinnon_1988,
  Statutes.maa_metsatalousministerion_sen,
  Statutes.maanmittaushallinnon_virkojen_perust_1988,
  Statutes.maanmittaushallinnon_virkojen_perust_1988_897,
  Statutes.siemenperunakeskuksen_suojavyohykkee,
  Statutes.metsahallinnon_virkajarjestelyista_1988,
  Statutes.metsahallinnon_virkajarjestelyista_1988_440,
  Statutes.metsahallinnon_virkajarjestelyista_1988_441,
  Statutes.pellonraivausmaksusta,
  Statutes.kotimaisesta_tarkkelystuotannosta,
  Statutes.metsahallinnosta,
  Statutes.sokerilaki,
  Statutes.kasvintarkastuksesta_perittavista_ma,
  Statutes.kotimaisesta_oljykasvituotannosta,
  Statutes.maaseudun_pienimuotoisen_elinkeinoto,
  Statutes.neuvostoliiton_ruotsin_kalastusalust
]

private def maaJaMetsatalousministerioLakikirjaStatutesPart2 : List StatuteId := [
  Statutes.vuoden_satovahinkojen_johdosta,
  Statutes.elainlaaketieteellisen_laitoksen_suo,
  Statutes.rehuasetus,
  Statutes.lannoiteasetus,
  Statutes.maaseudun_pienimuotoisen_elinkeinoto_1986,
  Statutes.siementarkastuslaitoksen_tarkastusma,
  Statutes.kiinteistorekisterin_otteista_tiedoi,
  Statutes.elainlaakarin_erikoistumisesta,
  Statutes.maitovalmisteiden_tarkastuslaitoksen,
  Statutes.kotielaintuotannon_ohjaamisesta_erai,
  Statutes.hevosjalostuksen_suoritteista_peritt,
  Statutes.koltta_1984,
  Statutes.tenojoen_kalastuspiirin_sivuvesistoj_1984
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (93 statutes). -/
def maaJaMetsatalousministerioLakikirjaStatutes : List StatuteId :=
  maaJaMetsatalousministerioLakikirjaStatutesPart1 ++ maaJaMetsatalousministerioLakikirjaStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship MMM agricultural-policy decrees:
    - Agricultural & Forestry Structural Measures Decree (1259/1995): 15.11.1995
    - Milk Production Quotas Decree (158/1994): 1.3.1994
    - Agricultural Market Organisation Decree (287/1994): 27.4.1994 -/
inductive MMMLakikirjaInstrument where
  | agriStructuralMeasures1995
  | milkQuotas1994
  | agriMarketOrg1994
  deriving DecidableEq, Repr

def mmmLakikirjaStatute : MMMLakikirjaInstrument → StatuteId
  | .agriStructuralMeasures1995 => Statutes.maa_metsatalouden_rakennepoliittisis
  | .milkQuotas1994 => Statutes.maidon_tuotantokiintioista
  | .agriMarketOrg1994 => Statutes.maataloustuotteiden_markkinajarjeste

def mmmLakikirjaEntryDate : MMMLakikirjaInstrument → Date
  | .agriStructuralMeasures1995 => { year := 1995, month := 11, day := 15 }
  | .milkQuotas1994 => { year := 1994, month := 3, day := 1 }
  | .agriMarketOrg1994 => { year := 1994, month := 4, day := 27 }

def isMMMLakikirjaInForceOn (inst : MMMLakikirjaInstrument) (d : Date) : Bool :=
  decide (mmmLakikirjaEntryDate inst ≤ d)

theorem mmm_lakikirja_rules_and_registry :
    maaJaMetsatalousministerioLakikirjaStatutes.length = 93 ∧
    (mmmLakikirjaStatute .milkQuotas1994).sdkNumber = "158" ∧
    isMMMLakikirjaInForceOn .agriStructuralMeasures1995 { year := 1995, month := 11, day := 15 } = true ∧
    isMMMLakikirjaInForceOn .milkQuotas1994 { year := 1994, month := 2, day := 28 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [maaJaMetsatalousministerioLakikirjaStatutes, List.length_append]
  rfl

end FinnishLaw.StatuteBook.MaaJaMetsatalousministerioLakikirja
