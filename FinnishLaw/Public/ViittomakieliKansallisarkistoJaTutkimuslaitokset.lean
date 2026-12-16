import FinnishLaw.Core.Provenance

/-!
# Sign Language Act, National Archives, Heritage Agency, Film Funding & State Research Institutes (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2012–2026)
1. Laki valtion rahoituksesta elokuvakulttuurin edistämiseen (1174/2018): `2018/1174/fin@20190944`
2. Laki Taiteen edistämiskeskuksesta (657/2012, Taike): `2012/657/fin@20250499`
3. Laki Kansallisesta koulutuksen arviointikeskuksesta (1295/2013, Karvi): `2013/1295/fin@20260711`
4. Laki Museovirastosta (282/2004): `2004/282/fin@20250500`
5. Laki Kansallisarkistosta (1145/2016): `2016/1145/fin@20250501`
6. Laki Kotimaisten kielten keskuksesta (1403/2011, Kotus): `2011/1403/fin@20250502`
7. Viittomakielilaki (359/2015): `2015/359/fin@20220636` (1 § Finnish & Finland-Swedish sign languages; 3 § public authority duty to promote sign language use and information access)
8. Laki Luonnonvarakeskuksesta (561/2014, Luke): `2014/561/fin@20250681`
9. Laki Ilmatieteen laitoksesta (212/2018, FMI): `2018/212/fin@20250656`
10. Laki Teknologian tutkimuskeskus VTT Oy -nimisestä osakeyhtiöstä (761/2014, VTT): `2014/761/fin@20180998`
-/

namespace FinnishLaw.Public.ViittomakieliKansallisarkistoJaTutkimuslaitokset

open FinnishLaw.Core

/-- Viittomakielilaki (359/2015) 1 §: Recognised domestic sign languages of Finland. -/
inductive FinnishSignLanguage | finnishSignLanguage | finlandSwedishSignLanguage
  deriving DecidableEq, Repr, BEq

/-- Viittomakielilaki (359/2015) 3 §: Every court, state, county, municipal, and parliamentary
    authority (and private entity performing a public administrative task) must promote a sign
    language user's opportunity to use and receive information in their own sign language. -/
def signLanguagePromotionDutyApplies (isPublicAuthorityOrPublicTask : Bool) : Bool :=
  isPublicAuthorityOrPublicTask

/-- Sectoral mapping of Finland's statutory national research & cultural institutes. -/
inductive NationalInstituteMission
  | filmCultureFunding | naturalResources | meteorology | technicalResearch | nationalArchives
  deriving DecidableEq, Repr, BEq

def statutoryInstituteFor (m : NationalInstituteMission) : StatuteId :=
  match m with
  | .filmCultureFunding => Statutes.elokuvarahoituslaki
  | .naturalResources => Statutes.lukelaki
  | .meteorology => Statutes.ilmatieteenlaitoslaki
  | .technicalResearch => Statutes.vttlaki
  | .nationalArchives => Statutes.kansallisarkistolaki

theorem sign_language_and_research_institutes :
    signLanguagePromotionDutyApplies true = true ∧
    statutoryInstituteFor .naturalResources = Statutes.lukelaki ∧
    statutoryInstituteFor .meteorology = Statutes.ilmatieteenlaitoslaki ∧
    statutoryInstituteFor .technicalResearch = Statutes.vttlaki ∧
    statutoryInstituteFor .nationalArchives = Statutes.kansallisarkistolaki := by
  decide

end FinnishLaw.Public.ViittomakieliKansallisarkistoJaTutkimuslaitokset
