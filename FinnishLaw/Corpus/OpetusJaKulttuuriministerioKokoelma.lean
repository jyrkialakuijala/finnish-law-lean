import FinnishLaw.Core.ProvenanceExpandedK
import FinnishLaw.Core.ProvenanceExpandedL
import FinnishLaw.Core.ProvenanceExpandedM
import FinnishLaw.Core.ProvenanceExpandedN
import FinnishLaw.Core.Time

/-!
# Ministry of Education & Culture Consolidated Corpus Expansion (58 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 58 live consolidated statutes):
- Valtioneuvoston asetus valtion rahoituksen perusteena käytettävistä lukiokoulutuksen, ammatillisen koulutuksen, ammattikorkeakoulujen, taiteen perusopetuksen ja kansalaisopistojen keskimääräisistä yksikköhinnoista vuonna 2012 (1067/2011): `/akn/fi/act/statute-consolidated/2011/1067/fin@`
- Tasavallan presidentin asetus Euroopan antiprotoni- ja ionitutkimuslaitoksen rakentamisesta ja käytöstä tehdyn yleissopimuksen väliaikaisesta soveltamisesta (1185/2011): `/akn/fi/act/statute-consolidated/2011/1185/fin@`
- Valtioneuvoston asetus valtion rahoituksen perusteena käytettävistä lukiokoulutuksen, ammatillisen koulutuksen ammattikorkeakoulujen, taiteen perusopetuksen ja kansalaisopistojen keskimääräisistä yksikköhinnoista vuonna 2011 (862/2010): `/akn/fi/act/statute-consolidated/2010/862/fin@`
- Valtioneuvoston asetus ammattikorkeakoulujen toiminnasta perittävistä maksuista (1230/2009): `/akn/fi/act/statute-consolidated/2009/1230/fin@`
- Valtioneuvoston asetus valtion rahoituksen perusteena käytettävistä opetus- ja kulttuuritoimen sekä vapaan sivistystyön keskimääräisistä yksikköhinnoista vuonna 2010 (724/2009): `/akn/fi/act/statute-consolidated/2009/724/fin@`
- Laki eräistä henkilöstön asemaa koskevista eläkejärjestelyistä valtion ammatillisten erityisoppilaitosten ylläpidon siirtyessä yksityiselle yhteisölle ja säätiöille (786/2008): `/akn/fi/act/statute-consolidated/2008/786/fin@`
- Opetusministeriön asetus vieraskielisten sekä saamenkielisten ja romanikielisten oppilaiden täydentävään opetukseen perusopetuksessa ja lukiokoulutuksessa myönnettävän valtionavustuksen perusteista (392/2007): `/akn/fi/act/statute-consolidated/2007/392/fin@`
- Valtioneuvoston asetus valtion rahoituksen perusteena käytettävistä opetus- ja kirjastotoimen keskimääräisistä yksikköhinnoista vuonna 2008 (909/2007): `/akn/fi/act/statute-consolidated/2007/909/fin@`
-/

namespace FinnishLaw.Corpus.OpetusJaKulttuuriministerioKokoelma

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (58 statutes). -/
def opetusJaKulttuuriministerioKokoelmaStatutes : List StatuteId := [
  Statutes.rahoituksen_perusteena_kaytettavista_2011,
  Statutes.antiprotoni_ionitutkimuslaitoksen_ra,
  Statutes.rahoituksen_perusteena_kaytettavista_2010,
  Statutes.ammattikorkeakoulujen_toiminnasta_pe_2009,
  Statutes.rahoituksen_perusteena_kaytettavista_2009,
  Statutes.henkiloston_asemaa_elakejarjestelyis,
  Statutes.opetusministerion_vieraskielisten_sa_2007,
  Statutes.rahoituksen_perusteena_kaytettavista_2007,
  Statutes.ulkomailla_suoritettuja_korkeakouluo_2007,
  Statutes.opetusministerion_ulkomailla_jarjest_2007,
  Statutes.aikuisten_koulutustason_kohottamisee,
  Statutes.nuorisotyosta_politiikasta_2006,
  Statutes.rahoituksen_perusteena_kaytettavista_2006,
  Statutes.kulttuuri_ilmaisujen_moninaisuuden_2006,
  Statutes.kansainvalisen_dopingin_vastaisen_2006,
  Statutes.rahoituksen_perusteena_kaytettavista_2005,
  Statutes.rahoituksen_perusteena_kaytettavista_2005_761,
  Statutes.opintotukilaissa_tarkoitetun_korkotu,
  Statutes.etelaisen_observatorion_eso_2004,
  Statutes.eurooppa_koulujen_perussaannosta_2004,
  Statutes.rahoituksen_perusteena_kaytettavista_2002,
  Statutes.rahoituksen_perusteena_kaytettavista_2002_803,
  Statutes.opetusministerion_ammatillisesta_aik,
  Statutes.opetusministerion_ammatillisesta_aik_2002,
  Statutes.opetusministerion_opetushallituksen_2001,
  Statutes.opetusministerion_ammatillisesta_aik_2001,
  Statutes.kuvaohjelmien_tarkastamisesta,
  Statutes.valtionosuuden_perusteena_kaytettavi,
  Statutes.opetusministerion_paatos_luterilaine,
  Statutes.opetusministerion_paatos_redeemed,
  Statutes.opetusministerion_paatos_etiopian,
  Statutes.opetusministerion_paatos_finlands,
  Statutes.opetusministerion_paatos_helluntaiki,
  Statutes.opetusministerion_paatos_al,
  Statutes.opetusministerion_paatos_islamilaine,
  Statutes.opetusministerion_paatos_pohjois,
  Statutes.opetusministerion_paatos_savon,
  Statutes.kulttuuriesineiden_maastaviennin_raj_1999,
  Statutes.kirkollisten_kiinteistojen_luovuttam,
  Statutes.harjoittelukoulukiinteistojen_vaihdo,
  Statutes.koulutuksen_yliopistoissa_harjoitett,
  Statutes.opetusalan_koulutuskeskuksesta,
  Statutes.oppilaitoskiinteistojen_luovuttamise,
  Statutes.kuvataiteen_tekijoille_suoritettavis,
  Statutes.kuvataiteen_apurahalautakunnasta_1997,
  Statutes.merenkulun_turvallisuuskoulutuskesku,
  Statutes.oppilaitoskiinteistojen_luovuttamise_1997,
  Statutes.henkiloston_asemaa_jarjestelyista,
  Statutes.svenska_handelshogskolanista,
  Statutes.ammatillisen_peruskoulutuksen_koulut,
  Statutes.ammatillisen_lisakoulutuksen_rahoitu,
  Statutes.liikenneopettajankoulutuksesta,
  Statutes.henkiloston_asemaa_jarjestelyista_1996,
  Statutes.ammatillisten_oppilaitosten_kiinteis,
  Statutes.kiinteiston_luovuttamisesta_perustet,
  Statutes.kiinteistojen_luovuttamisesta_helsin_1996,
  Statutes.korkeakoulujen_arviointineuvostosta_1995,
  Statutes.ammatillisten_oppilaitosten_lukioide
]

/-- Verbatim Finlex entry-into-force dates for flagship OKM research & funding decrees:
    - European FAIR Antiproton & Ion Research Facility Decree (1185/2011): 1.12.2011
    - Polytechnic Fees Decree (1230/2009): 1.1.2010
    - 2012 State Education Unit Prices Decree (1067/2011): 1.1.2012 -/
inductive OKMKokoelmaInstrument where
  | fairResearchFacility2011
  | polytechnicFees2009
  | educationUnitPrices2012
  deriving DecidableEq, Repr

def okmKokoelmaStatute : OKMKokoelmaInstrument → StatuteId
  | .fairResearchFacility2011 => Statutes.antiprotoni_ionitutkimuslaitoksen_ra
  | .polytechnicFees2009 => Statutes.ammattikorkeakoulujen_toiminnasta_pe_2009
  | .educationUnitPrices2012 => Statutes.rahoituksen_perusteena_kaytettavista_2011

def okmKokoelmaEntryDate : OKMKokoelmaInstrument → Date
  | .fairResearchFacility2011 => { year := 2011, month := 12, day := 1 }
  | .polytechnicFees2009 => { year := 2010, month := 1, day := 1 }
  | .educationUnitPrices2012 => { year := 2012, month := 1, day := 1 }

def isOKMKokoelmaInForceOn (inst : OKMKokoelmaInstrument) (d : Date) : Bool :=
  decide (okmKokoelmaEntryDate inst ≤ d)

theorem okm_kokoelma_rules_and_registry :
    opetusJaKulttuuriministerioKokoelmaStatutes.length = 58 ∧
    (okmKokoelmaStatute .fairResearchFacility2011).sdkNumber = "1185" ∧
    isOKMKokoelmaInForceOn .fairResearchFacility2011 { year := 2011, month := 12, day := 1 } = true ∧
    isOKMKokoelmaInForceOn .polytechnicFees2009 { year := 2009, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Corpus.OpetusJaKulttuuriministerioKokoelma
