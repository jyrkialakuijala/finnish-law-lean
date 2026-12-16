import FinnishLaw.Core.ProvenanceExpandedC
import FinnishLaw.Core.ProvenanceExpandedD
import FinnishLaw.Core.Money

/-!
# Ministry of Economic Affairs and Employment Decree Expansion (90 Decrees)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force decrees).
Representative decrees in this ministry module (out of 90 live consolidated decrees):
- Valtioneuvoston asetus kiertotalouden investointi- ja kehittämishankkeisiin myönnettävästä avustuksesta (604/2020): `/akn/fi/act/statute-consolidated/2020/604/fin@`
- Valtioneuvoston asetus yksinkertaisista painesäiliöistä (1550/2016): `/akn/fi/act/statute-consolidated/2016/1550/fin@`
- Valtioneuvoston asetus kulutushyödykkeen hinnan ilmoittamisesta markkinoinnissa (553/2013): `/akn/fi/act/statute-consolidated/2013/553/fin@`
- Valtioneuvoston asetus työ- ja elinkeinokeskuksista sekä työ- ja elinkeinotoimistoista (832/2008): `/akn/fi/act/statute-consolidated/2008/832/fin@`
- Valtioneuvoston asetus mittayksiköistä (1015/2014): `/akn/fi/act/statute-consolidated/2014/1015/fin@20200431`
- Valtioneuvoston asetus avustuksesta kestävää kasvupolitiikkaa ja yritysten kansainvälistymistä edistäville yhteisöille (104/2021): `/akn/fi/act/statute-consolidated/2021/104/fin@`
- Valtioneuvoston asetus ydinjätehuollon kustannuksiin varautumisesta (991/2017): `/akn/fi/act/statute-consolidated/2017/991/fin@20210364`
- Valtioneuvoston asetus räjähteiden vaatimustenmukaisuudesta (1440/2016): `/akn/fi/act/statute-consolidated/2016/1440/fin@`
-/

namespace FinnishLaw.Decrees.TyoJaElinkeinoministerioAsetukset

open FinnishLaw.Core

/-- Complete Finlex-grounded decree registry for this Finnish ministry expansion (90 decrees). -/
def tyoJaElinkeinoministerioAsetuksetStatutes : List StatuteId := [
  Statutes.kiertotalouden_investointi_kehittami,
  Statutes.yksinkertaisista_painesailioista,
  Statutes.kulutushyodykkeen_hinnan_ilmoittamis,
  Statutes.tyo_elinkeinokeskuksista_tyo,
  Statutes.mittayksikoista,
  Statutes.avustuksesta_kestavaa_kasvupolitiikk,
  Statutes.ydinjatehuollon_kustannuksiin_varaut,
  Statutes.rajahteiden_vaatimustenmukaisuudesta,
  Statutes.sahkolaitteistoista,
  Statutes.pyroteknisten_tuotteiden_vaatimusten,
  Statutes.merituulivoimasta_talousvyohykkeella_2026,
  Statutes.metsityksen_maaraaikaisesta_tukemise,
  Statutes.maakaasu_nestekaasu_oljylammityslait,
  Statutes.turvallisuus_kemikaalivirastosta,
  Statutes.polttoturpeen_turvavarastoista_2007,
  Statutes.siviilipalveluksesta,
  Statutes.valtionavustuksesta_tyovoimaviranoma,
  Statutes.ydinmateriaalien_valvonnasta,
  Statutes.erityisavustuksesta_kestavaa_kasvupo,
  Statutes.innovaatiorahoituskeskus_business_fi,
  Statutes.sahkotyosta_kayttotyosta,
  Statutes.rajahdysvaarallisissa_tiloissa_kayte,
  Statutes.merimiesten_palkkaturvasta,
  Statutes.palkkaturvasta,
  Statutes.entisen_neuvostoliiton_alueelta,
  Statutes.muuntogeenisista_elintarvikkeista_re,
  Statutes.kuluttajatutkimuskeskuksesta,
  Statutes.valtionavustuksesta_eraille_tyovoima,
  Statutes.valtionavustuksesta_tyovoimaviranoma_2025,
  Statutes.yrityksille_myonnettavasta_kansainva,
  Statutes.maksuhyvityksesta_audiovisuaalisiin,
  Statutes.energian_alkuperatakuista,
  Statutes.polttoaineiden_kestavyyskriteereista,
  Statutes.sahkoliiketoimintojen_eriyttamisesta,
  Statutes.avaruustoiminnasta,
  Statutes.hissien_turvallisuudesta,
  Statutes.sahkolaitteiden_turvallisuudesta,
  Statutes.ydinjatehuoltorahaston_varoista_anne,
  Statutes.valtiontukien_ilmoittamisesta_tietoj,
  Statutes.tyovoimapalveluiden_ohjauksesta,
  Statutes.ilman_huoltajaa_olevan,
  Statutes.tuloverokertomuksen_sisallosta,
  Statutes.energiamarkkinariitalautakunnasta_2023,
  Statutes.lammityksen_jaahdytyksen_veden,
  Statutes.kasvihuonekaasupaastojen_tarkkailust,
  Statutes.maakaasuliiketoimintojen_eriyttamise,
  Statutes.sahkolaitteiden_laitteistojen_sahkom,
  Statutes.ydinturvallisuusneuvottelukunnasta,
  Statutes.ei_automaattisista_vaaoista,
  Statutes.patentti_rekisterihallituksesta,
  Statutes.kilpailu_kuluttajavirastosta,
  Statutes.yrityskaupan_osapuolen_liikevaihdon,
  Statutes.valtiontukien_ilmoittamisessa_komiss,
  Statutes.teknologian_tutkimuskeskus_vtt,
  Statutes.sahkomarkkinoista,
  Statutes.tyoneuvostosta,
  Statutes.saaristokuljetusten_tukemisesta,
  Statutes.yritys_yhteisotietojarjestelmasta,
  Statutes.elinvoimakeskusten_tyollisyys_kehitt,
  Statutes.mittauslaitteiden_olennaisista_vaati,
  Statutes.ydinalan_turvajarjestelyjen_neuvotte,
  Statutes.tilintarkastuksesta,
  Statutes.energiakatselmuksista,
  Statutes.energiavirastosta,
  Statutes.geologian_tutkimuskeskuksesta_2011,
  Statutes.tyo_koulutus_elinkeinoasiain,
  Statutes.kauppa_teollisuusministerion_sokerei,
  Statutes.yksityisia_tyovoimapalveluja_tietoje,
  Statutes.tyonhakuvalmennukseen_osallistuvien,
  Statutes.tyovoimapoliittisen_lausunnon_antami,
  Statutes.tyollisyys_kehittamis_hallintokeskuk,
  Statutes.tyoriitojen_sovittelusta,
  Statutes.varautumissuunnitelmaan_sisallytetta,
  Statutes.tavaramerkeista,
  Statutes.kaasulaitteiden_kayttotarvikkeista_k,
  Statutes.auktorisoiduista_teollisoikeusasiami,
  Statutes.asian_kasittelysta_syrjintalautakunn,
  Statutes.kotoutumisen_edistamiseen_liittyvien,
  Statutes.geologian_tutkimuskeskuksen_suoritte,
  Statutes.osaamisen_kotoutumisen_palvelutarpee,
  Statutes.tyollistymista_edistavan_monialaisen,
  Statutes.valtakunnalliseen_kotoutumisen_tieto,
  Statutes.kotoutumisen_edistamiseen_liittyvien_2024,
  Statutes.vakiomuotoisen_yksinkertaistetun_paa,
  Statutes.aerosolien_vaatimustenmukaisuudesta_2020,
  Statutes.avaruusasiain_neuvottelukunnasta,
  Statutes.suoran_lisaelakejarjestelyn_turvaami,
  Statutes.varoista_korvattavista_merimiesten_2013,
  Statutes.merimiesasiain_neuvottelukunnasta,
  Statutes.tyo_elinkeinoministerion_koulutus
]

/-- Valtioneuvoston asetus kiertotalouden investointi- ja kehittämishankkeisiin myönnettävästä
    avustuksesta (604/2020) 6 §: Grant cap is 25 % for investment projects and 50 % for other
    (development/feasibility) projects. -/
def maxCircularEconomyGrantCents (isInvestmentProject : Bool) (eligibleCosts : NatCents) : NatCents :=
  if isInvestmentProject then eligibleCosts * 25 / 100 else eligibleCosts * 50 / 100

/-- Valtioneuvoston asetus yksinkertaisista painesäiliöistä (1550/2016) 3 §:
    Essential safety requirements apply to simple pressure vessels whose product of maximum
    working pressure and capacity (PS × V) strictly exceeds 50 bar·L. -/
def simplePressureVesselEssentialSafetyApplies (psTimesVBarLiters : Nat) : Bool :=
  decide (psTimesVBarLiters > 50)

/-- Valtioneuvoston asetus kulutushyödykkeen hinnan ilmoittamisesta markkinoinnissa (553/2013) 9 §:
    Pre-packaged food items weighing less than 50 g or having volume less than 50 ml are exempt
    from unit-price labelling. -/
def foodUnitPriceLabelExempt (gramsOrMl : Nat) : Bool :=
  decide (gramsOrMl < 50)

/-- Valtioneuvoston asetus avustuksesta kestävää kasvupolitiikkaa edistäviin hankkeisiin (104/2021) 6 §:
    Aid may cover at most 75 % of eligible project costs. -/
def maxSustainableGrowthGrantCents (eligibleCosts : NatCents) : NatCents :=
  eligibleCosts * 75 / 100

/-- Valtioneuvoston asetus mittayksiköistä (1015/2014) 2 §: The 7 SI base units in Finnish law. -/
inductive SIBaseUnit where
  | metre | kilogram | second | ampere | kelvin | mole | candela
  deriving DecidableEq, Repr

def finnishSIBaseUnitsCount : Nat := 7

theorem tem_asetukset_rules_and_registry (costs : NatCents) :
    tyoJaElinkeinoministerioAsetuksetStatutes.length = 90 ∧
    maxCircularEconomyGrantCents true costs ≤ maxCircularEconomyGrantCents false costs ∧
    maxCircularEconomyGrantCents true (euros 100000) = euros 25000 ∧
    maxCircularEconomyGrantCents false (euros 100000) = euros 50000 ∧
    simplePressureVesselEssentialSafetyApplies 51 = true ∧
    simplePressureVesselEssentialSafetyApplies 50 = false ∧
    foodUnitPriceLabelExempt 49 = true ∧
    foodUnitPriceLabelExempt 50 = false ∧
    maxSustainableGrowthGrantCents (euros 100000) = euros 75000 ∧
    finnishSIBaseUnitsCount = 7 := by
  refine ⟨rfl, ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  simp only [maxCircularEconomyGrantCents, ite_true, ite_false, Bool.false_eq_true]
  dsimp only [NatCents]
  omega

end FinnishLaw.Decrees.TyoJaElinkeinoministerioAsetukset
