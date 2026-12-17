/-!
# Core Provenance and Finnish Legal Hierarchy

Exact traceability to official Finnish legal sources:
- Finlex Open Data API v1 (Akoma Ntoso 3.0 XML & ELI URIs)
- Suomen säädöskokoelma (SDK — Statutes of Finland)
- Bank of Finland (Suomen Pankki) official reference interest rates
- Finnish Tax Administration (Verohallinto) statutory parameters
-/

namespace FinnishLaw.Core

/-- Hierarchical rank of legal norms in the Finnish legal order
    (Suomen perustuslaki 731/1999, §§ 80, 106, 107; EU Treaty primacy). -/
inductive NormRank where
  | constitution        -- Perustuslaki (PL 106 §)
  | euPrimaryOrDirect   -- Directly applicable EU law (primacy over ordinary domestic law)
  | actOfParliament     -- Eduskunnan säätämä laki (PL 72 §)
  | governmentDecree    -- Tasavallan presidentin tai valtioneuvoston asetus (PL 80 §)
  | ministryDecree      -- Ministeriön asetus (PL 80 §)
  | authorityRegulation -- Viranomaisen oikeussääntö (PL 80 § 2 mom.)
  deriving DecidableEq, Repr, BEq

/-- Numeric authority precedence (higher number = higher norm rank). -/
def NormRank.precedence : NormRank → Nat
  | .constitution        => 60
  | .euPrimaryOrDirect   => 50
  | .actOfParliament     => 40
  | .governmentDecree    => 30
  | .ministryDecree      => 20
  | .authorityRegulation => 10

/-- Whether norm rank `a` strictly outranks `b` (*lex superior derogat legi inferiori*). -/
def NormRank.outranks (a b : NormRank) : Bool :=
  a.precedence > b.precedence

/-- An official identifier for a Finnish statute in Suomen säädöskokoelma (SDK)
    and Finlex Open Data (Akoma Ntoso / ELI). -/
structure StatuteId where
  /-- SDK statute number (e.g. `"731"`, `"39-001"`). -/
  sdkNumber : String
  /-- Year of enactment (e.g. `1999`). -/
  year : Nat
  /-- Official Finnish title. -/
  finnishTitle : String
  /-- English translation of title. -/
  englishTitle : String
  /-- Normative rank in the Finnish legal hierarchy. -/
  rank : NormRank
  /-- European Legislation Identifier (ELI) URI on Finlex. -/
  eliUri : String
  /-- Consolidated Finlex Akoma Ntoso expression URI verified against. -/
  finlexExpressionUri : String
  deriving DecidableEq, Repr, BEq

/-- A pinpointed statutory citation (statute, optional chapter, section, optional subsection). -/
structure SectionRef where
  statute : StatuteId
  chapter : Option String := none
  sectionNum : String
  subsection : Option Nat := none
  deriving DecidableEq, Repr, BEq

/-- Human-readable Finnish legal citation format, e.g. `"Perustuslaki (731/1999) 73 §"`. -/
def SectionRef.format (r : SectionRef) : String :=
  let base := s!"{r.statute.finnishTitle} ({r.statute.sdkNumber}/{r.statute.year})"
  let ch := match r.chapter with
    | some c => s!" {c}"
    | none => ""
  let sub := match r.subsection with
    | some m => s!" {m} mom."
    | none => ""
  s!"{base}{ch} {r.sectionNum}{sub}"

/-- External non-Finlex official Finnish legal authority citation
    (e.g. Suomen Pankki, Verohallinto, KKO precedent). -/
structure ExternalSourceRef where
  authority : String
  identifier : String
  description : String
  url : String
  deriving DecidableEq, Repr, BEq

/-! ## Formalization Depth Tiers, Archive Status, and Proof-Carrying Legal Judgments -/

/-- Explicit depth tier distinguishing substantively formalized rules from provenance metadata. -/
inductive FormalizationTier where
  /-- Substantive statutory rules, domain models, and machine-checked legal theorems. -/
  | substantiveFormalized
  /-- Partial statutory rules (selected thresholds, deadlines, or predicates) plus metadata. -/
  | partialRules
  /-- Finlex ELI/Akoma Ntoso provenance and ministry classification catalogue entry only. -/
  | provenanceCatalogue
  deriving DecidableEq, Repr, BEq

/-- Legal lifecycle status of a statute entry (distinguishing live consolidated acts from
    historical archive decrees or repealed acts). -/
inductive ArchiveStatus where
  | consolidatedInForce
  | repealedOrSuperseded
  | historicalArchive
  deriving DecidableEq, Repr, BEq

/-- Epistemic status of a factual or legal premise underlying a `LegalJudgment`. -/
inductive PremiseStatus where
  /-- Computed deterministically from statutory parameters and objective inputs. -/
  | deterministic
  /-- Requires judicial evaluation of an open-textured legal standard (e.g. good faith,
      reasonableness, weighty reasons). -/
  | judicialOpenTexture
  deriving DecidableEq, Repr, BEq

/-- A proof-carrying legal judgment pairing a typed outcome `value : α` with its exact
    statutory citations (`SectionRef`), human-readable rationale, and explicit separation
    of deterministic vs. open-textured judicial premises. -/
structure LegalJudgment (α : Type) where
  value : α
  provisions : List SectionRef
  rationale : String
  premises : List (String × PremiseStatus) := []
  deriving Repr

/-- Format a `LegalJudgment`'s citations using `SectionRef.format`. -/
def LegalJudgment.formatCitations {α : Type} (j : LegalJudgment α) : String :=
  String.intercalate "; " (j.provisions.map SectionRef.format)

/-- Whether a `LegalJudgment` depends on any open-textured judicial determination. -/
def LegalJudgment.requiresJudicialAssessment {α : Type} (j : LegalJudgment α) : Bool :=
  j.premises.any (fun p => p.2 == .judicialOpenTexture)

/-- Structured catalogue descriptor binding a `StatuteId` to its honest formalization depth
    and archive status. -/
structure CatalogEntry where
  statute : StatuteId
  tier : FormalizationTier
  archiveStatus : ArchiveStatus
  deriving DecidableEq, Repr, BEq

/-! ## Registry of Official Finlex Consolidated Statutes Formalized in this Library -/

namespace Statutes

def perustuslaki : StatuteId := {
  sdkNumber := "731", year := 1999
  finnishTitle := "Suomen perustuslaki"
  englishTitle := "Constitution of Finland"
  rank := .constitution
  eliUri := "http://data.finlex.fi/eli/sd/1999/731/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/731/fin@20180817"
}

def maaraaikalaki : StatuteId := {
  sdkNumber := "150", year := 1930
  finnishTitle := "Laki säädettyjen määräaikain laskemisesta"
  englishTitle := "Act on the Calculation of Statutory Time Limits"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1930/150/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1930/150/fin@20050128"
}

def hallintolaki : StatuteId := {
  sdkNumber := "434", year := 2003
  finnishTitle := "Hallintolaki"
  englishTitle := "Administrative Procedure Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/434/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/434/fin@20250541"
}

def oikeustoimilaki : StatuteId := {
  sdkNumber := "228", year := 1929
  finnishTitle := "Laki varallisuusoikeudellisista oikeustoimista"
  englishTitle := "Contracts Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1929/228/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1929/228/fin@20040128"
}

def kauppalaki : StatuteId := {
  sdkNumber := "355", year := 1987
  finnishTitle := "Kauppalaki"
  englishTitle := "Sale of Goods Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1987/355/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1987/355/fin@19940017"
}

def kuluttajansuojalaki : StatuteId := {
  sdkNumber := "38", year := 1978
  finnishTitle := "Kuluttajansuojalaki"
  englishTitle := "Consumer Protection Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1978/38/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1978/38/fin@20261108"
}

def maksuehtolaki : StatuteId := {
  sdkNumber := "30", year := 2013
  finnishTitle := "Laki kaupallisten sopimusten maksuehdoista"
  englishTitle := "Act on Payment Terms in Commercial Contracts"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/30/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/30/fin@20220302"
}

def vanhentumislaki : StatuteId := {
  sdkNumber := "728", year := 2003
  finnishTitle := "Laki velan vanhentumisesta"
  englishTitle := "Act on the Limitation of Debts"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/728/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/728/fin@20160324"
}

def vahingonkorvauslaki : StatuteId := {
  sdkNumber := "412", year := 1974
  finnishTitle := "Vahingonkorvauslaki"
  englishTitle := "Tort Liability Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1974/412/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1974/412/fin@20101051"
}

def takauslaki : StatuteId := {
  sdkNumber := "361", year := 1999
  finnishTitle := "Laki takauksesta ja vierasvelkapanttauksesta"
  englishTitle := "Act on Guarantees and Third-Party Pledges"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/361/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/361/fin@20191133"
}

def velkakirjalaki : StatuteId := {
  sdkNumber := "622", year := 1947
  finnishTitle := "Velkakirjalaki"
  englishTitle := "Promissory Notes Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1947/622/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1947/622/fin@20100889"
}

def ahuoneistovuokralaki : StatuteId := {
  sdkNumber := "481", year := 1995
  finnishTitle := "Laki asuinhuoneiston vuokrauksesta"
  englishTitle := "Act on Residential Leases"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/481/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/481/fin@20260531"
}

def maakaari : StatuteId := {
  sdkNumber := "540", year := 1995
  finnishTitle := "Maakaari"
  englishTitle := "Code of Real Estate"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/540/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/540/fin@20260819"
}

def valimiesmenettelylaki : StatuteId := {
  sdkNumber := "967", year := 1992
  finnishTitle := "Laki välimiesmenettelystä"
  englishTitle := "Arbitration Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/967/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/967/fin@20150754"
}

def osakeyhtiolaki : StatuteId := {
  sdkNumber := "624", year := 2006
  finnishTitle := "Osakeyhtiölaki"
  englishTitle := "Limited Liability Companies Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/624/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/624/fin@20260558"
}

def konkurssilaki : StatuteId := {
  sdkNumber := "120", year := 2004
  finnishTitle := "Konkurssilaki"
  englishTitle := "Bankruptcy Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/120/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/120/fin@20230481"
}

def takaisinsaantilaki : StatuteId := {
  sdkNumber := "758", year := 1991
  finnishTitle := "Laki takaisinsaannista konkurssipesään"
  englishTitle := "Act on Recovery to a Bankruptcy Estate"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1991/758/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1991/758/fin@20191131"
}

def vakuutussopimuslaki : StatuteId := {
  sdkNumber := "543", year := 1994
  finnishTitle := "Vakuutussopimuslaki"
  englishTitle := "Insurance Contracts Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/543/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/543/fin@20260037"
}

def perintalaki : StatuteId := {
  sdkNumber := "513", year := 1999
  finnishTitle := "Laki saatavien perinnästä"
  englishTitle := "Debt Collection Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/513/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/513/fin@20220299"
}

def asuntoosakeyhtiolaki : StatuteId := {
  sdkNumber := "1599", year := 2009
  finnishTitle := "Asunto-osakeyhtiölaki"
  englishTitle := "Housing Companies Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/1599/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/1599/fin@20260535"
}

def tekijanoikeuslaki : StatuteId := {
  sdkNumber := "404", year := 1961
  finnishTitle := "Tekijänoikeuslaki"
  englishTitle := "Copyright Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1961/404/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1961/404/fin@20250625"
}

def tietosuojalaki : StatuteId := {
  sdkNumber := "1050", year := 2018
  finnishTitle := "Tietosuojalaki"
  englishTitle := "Data Protection Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/1050/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/1050/fin@20260380"
}

def avioliittolaki : StatuteId := {
  sdkNumber := "234", year := 1929
  finnishTitle := "Avioliittolaki"
  englishTitle := "Marriage Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1929/234/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1929/234/fin@20260451"
}

def tyoaikalaki : StatuteId := {
  sdkNumber := "872", year := 2019
  finnishTitle := "Työaikalaki"
  englishTitle := "Working Time Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/872/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/872/fin@20260960"
}

def vuosilomalaki : StatuteId := {
  sdkNumber := "162", year := 2005
  finnishTitle := "Vuosilomalaki"
  englishTitle := "Annual Holidays Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/162/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/162/fin@20260962"
}

def arvonlisaverolaki : StatuteId := {
  sdkNumber := "1501", year := 1993
  finnishTitle := "Arvonlisäverolaki"
  englishTitle := "Value Added Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/1501/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/1501/fin@20260989"
}

def hankintalaki : StatuteId := {
  sdkNumber := "1397", year := 2016
  finnishTitle := "Laki julkisista hankinnoista ja käyttöoikeussopimuksista"
  englishTitle := "Public Procurement Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1397/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1397/fin@20260798"
}

def kilpailulaki : StatuteId := {
  sdkNumber := "948", year := 2011
  finnishTitle := "Kilpailulaki"
  englishTitle := "Competition Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/948/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/948/fin@20260839"
}

def ulosottokaari : StatuteId := {
  sdkNumber := "705", year := 2007
  finnishTitle := "Ulosottokaari"
  englishTitle := "Enforcement Code"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/705/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/705/fin@20261062"
}

def julkisuuslaki : StatuteId := {
  sdkNumber := "621", year := 1999
  finnishTitle := "Laki viranomaisten toiminnan julkisuudesta"
  englishTitle := "Act on the Openness of Government Activities"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/621/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/621/fin@20251079"
}

def oikeudenkaymiskaari : StatuteId := {
  sdkNumber := "4", year := 1734
  finnishTitle := "Oikeudenkäymiskaari"
  englishTitle := "Code of Judicial Procedure"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1734/4/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1734/4-000/fin@20261177"
}

def hallintoprosessilaki : StatuteId := {
  sdkNumber := "808", year := 2019
  finnishTitle := "Laki oikeudenkäynnistä hallintoasioissa"
  englishTitle := "Administrative Judicial Procedure Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/808/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/808/fin@20260213"
}

def yhdistyslaki : StatuteId := {
  sdkNumber := "503", year := 1989
  finnishTitle := "Yhdistyslaki"
  englishTitle := "Associations Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1989/503/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1989/503/fin@20260389"
}

def kirjanpitolaki : StatuteId := {
  sdkNumber := "1336", year := 1997
  finnishTitle := "Kirjanpitolaki"
  englishTitle := "Accounting Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1997/1336/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1997/1336/fin@20261111"
}

def tilintarkastuslaki : StatuteId := {
  sdkNumber := "1141", year := 2015
  finnishTitle := "Tilintarkastuslaki"
  englishTitle := "Auditing Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/1141/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/1141/fin@20261113"
}

def patenttilaki : StatuteId := {
  sdkNumber := "550", year := 1967
  finnishTitle := "Patenttilaki"
  englishTitle := "Patents Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1967/550/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1967/550/fin@20160717"
}

def liikesalaisuuslaki : StatuteId := {
  sdkNumber := "595", year := 2018
  finnishTitle := "Liikesalaisuuslaki"
  englishTitle := "Trade Secrets Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/595/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/595/fin@20221172"
}

def kansalaisuuslaki : StatuteId := {
  sdkNumber := "359", year := 2003
  finnishTitle := "Kansalaisuuslaki"
  englishTitle := "Nationality Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/359/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/359/fin@20260552"
}

def tieliikennelaki : StatuteId := {
  sdkNumber := "729", year := 2018
  finnishTitle := "Tieliikennelaki"
  englishTitle := "Road Traffic Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/729/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/729/fin@20261079"
}

def perintojalahjaverolaki : StatuteId := {
  sdkNumber := "378", year := 1940
  finnishTitle := "Perintö- ja lahjaverolaki"
  englishTitle := "Inheritance and Gift Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1940/378/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1940/378/fin@20261003"
}

def varainsiirtoverolaki : StatuteId := {
  sdkNumber := "931", year := 1996
  finnishTitle := "Varainsiirtoverolaki"
  englishTitle := "Transfer Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1996/931/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/931/fin@20261010"
}

def asuntokauppalaki : StatuteId := {
  sdkNumber := "843", year := 1994
  finnishTitle := "Asuntokauppalaki"
  englishTitle := "Housing Transactions Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/843/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/843/fin@20251493"
}

def liikehuoneistovuokralaki : StatuteId := {
  sdkNumber := "482", year := 1995
  finnishTitle := "Laki liikehuoneiston vuokrauksesta"
  englishTitle := "Act on Commercial Leases"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/482/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/482/fin@20260532"
}

def yhdenvertaisuuslaki : StatuteId := {
  sdkNumber := "1325", year := 2014
  finnishTitle := "Yhdenvertaisuuslaki"
  englishTitle := "Non-Discrimination Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/1325/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1325/fin@20260804"
}

def tasaarvolaki : StatuteId := {
  sdkNumber := "609", year := 1986
  finnishTitle := "Laki naisten ja miesten välisestä tasa-arvosta"
  englishTitle := "Act on Equality between Women and Men"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1986/609/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1986/609/fin@20261165"
}

def kuntalaki : StatuteId := {
  sdkNumber := "410", year := 2015
  finnishTitle := "Kuntalaki"
  englishTitle := "Local Government Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/410/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/410/fin@20260939"
}

def maksupalvelulaki : StatuteId := {
  sdkNumber := "290", year := 2010
  finnishTitle := "Maksupalvelulaki"
  englishTitle := "Payment Services Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/290/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/290/fin@20260044"
}

def velkajarjestelylaki : StatuteId := {
  sdkNumber := "57", year := 1993
  finnishTitle := "Laki yksityishenkilön velkajärjestelystä"
  englishTitle := "Act on the Adjustment of the Debts of a Private Individual"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/57/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/57/fin@20250422"
}

def pakkokeinolaki : StatuteId := {
  sdkNumber := "806", year := 2011
  finnishTitle := "Pakkokeinolaki"
  englishTitle := "Coercive Measures Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/806/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/806/fin@20261061"
}

def yrityssaneerauslaki : StatuteId := {
  sdkNumber := "47", year := 1993
  finnishTitle := "Laki yrityksen saneerauksesta"
  englishTitle := "Restructuring of Enterprises Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/47/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/47/fin@20251422"
}

def holhoustoimilaki : StatuteId := {
  sdkNumber := "442", year := 1999
  finnishTitle := "Laki holhoustoimesta"
  englishTitle := "Guardianship Services Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/442/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/442/fin@20260114"
}

def osuuskuntalaki : StatuteId := {
  sdkNumber := "421", year := 2013
  finnishTitle := "Osuuskuntalaki"
  englishTitle := "Cooperatives Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/421/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/421/fin@20260559"
}

def saatiolaki : StatuteId := {
  sdkNumber := "487", year := 2015
  finnishTitle := "Säätiölaki"
  englishTitle := "Foundations Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/487/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/487/fin@20260388"
}

def rakentamislaki : StatuteId := {
  sdkNumber := "751", year := 2023
  finnishTitle := "Rakentamislaki"
  englishTitle := "Building Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/751/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/751/fin@20260787"
}

def ymparistonsuojelulaki : StatuteId := {
  sdkNumber := "527", year := 2014
  finnishTitle := "Ympäristönsuojelulaki"
  englishTitle := "Environmental Protection Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/527/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/527/fin@20261027"
}

def potilaslaki : StatuteId := {
  sdkNumber := "785", year := 1992
  finnishTitle := "Laki potilaan asemasta ja oikeuksista"
  englishTitle := "Act on the Status and Rights of Patients"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/785/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/785/fin@20230739"
}

def oppivelvollisuuslaki : StatuteId := {
  sdkNumber := "1214", year := 2020
  finnishTitle := "Oppivelvollisuuslaki"
  englishTitle := "Compulsory Education Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2020/1214/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/1214/fin@20260711"
}

def sairausvakuutuslaki : StatuteId := {
  sdkNumber := "1224", year := 2004
  finnishTitle := "Sairausvakuutuslaki"
  englishTitle := "Health Insurance Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/1224/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/1224/fin@20260985"
}

def viestintapalvelulaki : StatuteId := {
  sdkNumber := "917", year := 2014
  finnishTitle := "Laki sähköisen viestinnän palveluista"
  englishTitle := "Act on Electronic Communications Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/917/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/917/fin@20260527"
}

def tuotevastuulaki : StatuteId := {
  sdkNumber := "694", year := 1990
  finnishTitle := "Tuotevastuulaki"
  englishTitle := "Product Liability Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1990/694/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1990/694/fin@20261107"
}

def tavaramerkkilaki : StatuteId := {
  sdkNumber := "544", year := 2019
  finnishTitle := "Tavaramerkkilaki"
  englishTitle := "Trademarks Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/544/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/544/fin@"
}

def rahanpesulaki : StatuteId := {
  sdkNumber := "444", year := 2017
  finnishTitle := "Laki rahanpesun ja terrorismin rahoittamisen estämisestä"
  englishTitle := "Anti-Money Laundering Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/444/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/444/fin@20260818"
}

def arvopaperimarkkinalaki : StatuteId := {
  sdkNumber := "746", year := 2012
  finnishTitle := "Arvopaperimarkkinalaki"
  englishTitle := "Securities Markets Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2012/746/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/746/fin@20260557"
}

def verotusmenettelylaki : StatuteId := {
  sdkNumber := "1558", year := 1995
  finnishTitle := "Laki verotusmenettelystä"
  englishTitle := "Act on Assessment Procedure"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/1558/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/1558/fin@20260990"
}

def alkoholilaki : StatuteId := {
  sdkNumber := "1102", year := 2017
  finnishTitle := "Alkoholilaki"
  englishTitle := "Alcohol Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/1102/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/1102/fin@20260589"
}

def vanhemmuuslaki : StatuteId := {
  sdkNumber := "775", year := 2022
  finnishTitle := "Vanhemmuuslaki"
  englishTitle := "Parentage Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2022/775/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/775/fin@20231231"
}

def elatuslaki : StatuteId := {
  sdkNumber := "704", year := 1975
  finnishTitle := "Laki lapsen elatuksesta"
  englishTitle := "Child Maintenance Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1975/704/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1975/704/fin@20251055"
}

def asevelvollisuuslaki : StatuteId := {
  sdkNumber := "1438", year := 2007
  finnishTitle := "Asevelvollisuuslaki"
  englishTitle := "Conscription Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/1438/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1438/fin@20260464"
}

def vaalilaki : StatuteId := {
  sdkNumber := "714", year := 1998
  finnishTitle := "Vaalilaki"
  englishTitle := "Election Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/714/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/714/fin@20260226"
}

def yhteistoimintalaki : StatuteId := {
  sdkNumber := "1333", year := 2021
  finnishTitle := "Yhteistoimintalaki"
  englishTitle := "Co-operation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/1333/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/1333/fin@20260953"
}

def tyoturvallisuuslaki : StatuteId := {
  sdkNumber := "738", year := 2002
  finnishTitle := "Työturvallisuuslaki"
  englishTitle := "Occupational Safety and Health Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2002/738/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/738/fin@20260964"
}

def tyottomyysturvalaki : StatuteId := {
  sdkNumber := "1290", year := 2002
  finnishTitle := "Työttömyysturvalaki"
  englishTitle := "Unemployment Security Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2002/1290/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/1290/fin@20260709"
}

def tyontekijanelakelaki : StatuteId := {
  sdkNumber := "395", year := 2006
  finnishTitle := "Työntekijän eläkelaki"
  englishTitle := "Employees Pensions Act (TyEL)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/395/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/395/fin@20260560"
}

def ulkomaalaislaki : StatuteId := {
  sdkNumber := "301", year := 2004
  finnishTitle := "Ulkomaalaislaki"
  englishTitle := "Aliens Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/301/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/301/fin@20260912"
}

def kokoontumislaki : StatuteId := {
  sdkNumber := "530", year := 1999
  finnishTitle := "Kokoontumislaki"
  englishTitle := "Assembly Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/530/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/530/fin@20211159"
}

def liikennevakuutuslaki : StatuteId := {
  sdkNumber := "460", year := 2016
  finnishTitle := "Liikennevakuutuslaki"
  englishTitle := "Motor Liability Insurance Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/460/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/460/fin@20260047"
}

def elaintenhyvinvointilaki : StatuteId := {
  sdkNumber := "693", year := 2023
  finnishTitle := "Laki eläinten hyvinvoinnista"
  englishTitle := "Animal Welfare Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/693/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/693/fin@20260545"
}

def kalastuslaki : StatuteId := {
  sdkNumber := "379", year := 2015
  finnishTitle := "Kalastuslaki"
  englishTitle := "Fishing Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/379/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/379/fin@20250632"
}

def tunnistuslaki : StatuteId := {
  sdkNumber := "617", year := 2009
  finnishTitle := "Laki vahvasta sähköisestä tunnistamisesta ja sähköisistä luottamuspalveluista"
  englishTitle := "Act on Strong Electronic Identification and Electronic Trust Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/617/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/617/fin@20260811"
}

def rikosprosessilaki : StatuteId := {
  sdkNumber := "689", year := 1997
  finnishTitle := "Laki oikeudenkäynnistä rikosasioissa"
  englishTitle := "Criminal Procedure Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1997/689/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1997/689/fin@20261176"
}

def esitutkintalaki : StatuteId := {
  sdkNumber := "805", year := 2011
  finnishTitle := "Esitutkintalaki"
  englishTitle := "Criminal Investigation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/805/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/805/fin@20261175"
}

def poliisilaki : StatuteId := {
  sdkNumber := "872", year := 2011
  finnishTitle := "Poliisilaki"
  englishTitle := "Police Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/872/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/872/fin@20260978"
}

def lastensuojelulaki : StatuteId := {
  sdkNumber := "417", year := 2007
  finnishTitle := "Lastensuojelulaki"
  englishTitle := "Child Welfare Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/417/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/417/fin@20260523"
}

def toimeentulotukilaki : StatuteId := {
  sdkNumber := "1412", year := 1997
  finnishTitle := "Laki toimeentulotuesta"
  englishTitle := "Act on Social Assistance"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1997/1412/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1997/1412/fin@20260984"
}

def asumistukilaki : StatuteId := {
  sdkNumber := "938", year := 2014
  finnishTitle := "Laki yleisestä asumistuesta"
  englishTitle := "Act on General Housing Allowance"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/938/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/938/fin@20260632"
}

def kansanelakelaki : StatuteId := {
  sdkNumber := "568", year := 2007
  finnishTitle := "Kansaneläkelaki"
  englishTitle := "National Pensions Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/568/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/568/fin@20260624"
}

def metsalaki : StatuteId := {
  sdkNumber := "1093", year := 1996
  finnishTitle := "Metsälaki"
  englishTitle := "Forest Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1996/1093/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/1093/fin@20260448"
}

def luonnonsuojelulaki : StatuteId := {
  sdkNumber := "9", year := 2023
  finnishTitle := "Luonnonsuojelulaki"
  englishTitle := "Nature Conservation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/9/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/9/fin@20260737"
}

def tupakkalaki : StatuteId := {
  sdkNumber := "549", year := 2016
  finnishTitle := "Tupakkalaki"
  englishTitle := "Tobacco Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/549/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/549/fin@20250791"
}

def ampumaaselaki : StatuteId := {
  sdkNumber := "1", year := 1998
  finnishTitle := "Ampuma-aselaki"
  englishTitle := "Firearms Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/1/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/1/fin@20260837"
}

def verotaytantoonpanolaki : StatuteId := {
  sdkNumber := "706", year := 2007
  finnishTitle := "Laki verojen ja maksujen täytäntöönpanosta"
  englishTitle := "Act on the Enforcement of Taxes and Public Payments"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/706/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/706/fin@20241040"
}

def tiekuljetussopimuslaki : StatuteId := {
  sdkNumber := "345", year := 1979
  finnishTitle := "Tiekuljetussopimuslaki"
  englishTitle := "Road Transport Contracts Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1979/345/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1979/345/fin@20181124"
}

def merilaki : StatuteId := {
  sdkNumber := "674", year := 1994
  finnishTitle := "Merilaki"
  englishTitle := "Maritime Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/674/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/674/fin@20250270"
}

def ilmailulaki : StatuteId := {
  sdkNumber := "864", year := 2014
  finnishTitle := "Ilmailulaki"
  englishTitle := "Aviation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/864/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/864/fin@20250697"
}

def tartuntatautilaki : StatuteId := {
  sdkNumber := "1227", year := 2016
  finnishTitle := "Tartuntatautilaki"
  englishTitle := "Communicable Diseases Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1227/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1227/fin@20250788"
}

def pelastuslaki : StatuteId := {
  sdkNumber := "379", year := 2011
  finnishTitle := "Pelastuslaki"
  englishTitle := "Rescue Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/379/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/379/fin@20260784"
}

def laakelaki : StatuteId := {
  sdkNumber := "395", year := 1987
  finnishTitle := "Lääkelaki"
  englishTitle := "Medicines Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1987/395/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1987/395/fin@20251426"
}

def opintotukilaki : StatuteId := {
  sdkNumber := "65", year := 1994
  finnishTitle := "Opintotukilaki"
  englishTitle := "Student Financial Aid Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/65/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/65/fin@20260635"
}

def varhaiskasvatuslaki : StatuteId := {
  sdkNumber := "540", year := 2018
  finnishTitle := "Varhaiskasvatuslaki"
  englishTitle := "Act on Early Childhood Education and Care"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/540/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/540/fin@20251452"
}

def yliopistolaki : StatuteId := {
  sdkNumber := "558", year := 2009
  finnishTitle := "Yliopistolaki"
  englishTitle := "Universities Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/558/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/558/fin@20260595"
}

def luottolaitoslaki : StatuteId := {
  sdkNumber := "610", year := 2014
  finnishTitle := "Laki luottolaitostoiminnasta"
  englishTitle := "Act on Credit Institutions"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/610/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/610/fin@20260714"
}

def sahkomarkkinalaki : StatuteId := {
  sdkNumber := "588", year := 2013
  finnishTitle := "Sähkömarkkinalaki"
  englishTitle := "Electricity Market Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/588/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/588/fin@20260548"
}

def arpajaislaki : StatuteId := {
  sdkNumber := "1047", year := 2001
  finnishTitle := "Arpajaislaki"
  englishTitle := "Lotteries Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/1047/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/1047/fin@20261095"
}

def lapsenhuoltolaki : StatuteId := {
  sdkNumber := "361", year := 1983
  finnishTitle := "Laki lapsen huollosta ja tapaamisoikeudesta"
  englishTitle := "Child Custody and Right of Access Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1983/361/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1983/361/fin@20250552"
}

def adoptiolaki : StatuteId := {
  sdkNumber := "22", year := 2012
  finnishTitle := "Adoptiolaki"
  englishTitle := "Adoption Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2012/22/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/22/fin@20250535"
}

def nimilaki : StatuteId := {
  sdkNumber := "946", year := 2017
  finnishTitle := "Etu- ja sukunimilaki"
  englishTitle := "Forenames and Surnames Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/946/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/946/fin@20220630"
}

def avopuolisolaki : StatuteId := {
  sdkNumber := "26", year := 2011
  finnishTitle := "Laki avopuolisoiden yhteistalouden purkamisesta"
  englishTitle := "Act on the Dissolution of the Household of Cohabiting Partners"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/26/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/26/fin@20191147"
}

def edunvalvontavaltuutuslaki : StatuteId := {
  sdkNumber := "648", year := 2007
  finnishTitle := "Laki edunvalvontavaltuutuksesta"
  englishTitle := "Act on Continuing Powers of Attorney"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/648/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/648/fin@20260113"
}

def passilaki : StatuteId := {
  sdkNumber := "671", year := 2006
  finnishTitle := "Passilaki"
  englishTitle := "Passport Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/671/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/671/fin@20260826"
}

def ajokorttilaki : StatuteId := {
  sdkNumber := "386", year := 2011
  finnishTitle := "Ajokorttilaki"
  englishTitle := "Driving Licence Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/386/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/386/fin@20260405"
}

def rajavartiolaki : StatuteId := {
  sdkNumber := "578", year := 2005
  finnishTitle := "Rajavartiolaki"
  englishTitle := "Border Guard Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/578/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/578/fin@20260421"
}

def turvallisuuspalvelulaki : StatuteId := {
  sdkNumber := "1085", year := 2015
  finnishTitle := "Laki yksityisistä turvallisuuspalveluista"
  englishTitle := "Private Security Services Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/1085/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/1085/fin@20260492"
}

def meripelastuslaki : StatuteId := {
  sdkNumber := "1145", year := 2001
  finnishTitle := "Meripelastuslaki"
  englishTitle := "Maritime Search and Rescue Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/1145/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/1145/fin@20220618"
}

def alueidenkayttolaki : StatuteId := {
  sdkNumber := "132", year := 1999
  finnishTitle := "Alueidenkäyttölaki"
  englishTitle := "Land Use Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/132/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/132/fin@20250524"
}

def vesilaki : StatuteId := {
  sdkNumber := "587", year := 2011
  finnishTitle := "Vesilaki"
  englishTitle := "Water Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/587/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/587/fin@20261171"
}

def kaivoslaki : StatuteId := {
  sdkNumber := "621", year := 2011
  finnishTitle := "Kaivoslaki"
  englishTitle := "Mining Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/621/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/621/fin@20260780"
}

def metsastyslaki : StatuteId := {
  sdkNumber := "615", year := 1993
  finnishTitle := "Metsästyslaki"
  englishTitle := "Hunting Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/615/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/615/fin@20260693"
}

def jatelaki : StatuteId := {
  sdkNumber := "646", year := 2011
  finnishTitle := "Jätelaki"
  englishTitle := "Waste Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/646/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/646/fin@20260648"
}

def tyoehtosopimuslaki : StatuteId := {
  sdkNumber := "436", year := 1946
  finnishTitle := "Työehtosopimuslaki"
  englishTitle := "Collective Agreements Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1946/436/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1946/436/fin@20240950"
}

def valtionvirkamieslaki : StatuteId := {
  sdkNumber := "750", year := 1994
  finnishTitle := "Valtion virkamieslaki"
  englishTitle := "State Civil Servants Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/750/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/750/fin@20260906"
}

def tyotapaturmalaki : StatuteId := {
  sdkNumber := "459", year := 2015
  finnishTitle := "Työtapaturma- ja ammattitautilaki"
  englishTitle := "Workers' Compensation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/459/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/459/fin@20260461"
}

def nuortentyontekijainlaki : StatuteId := {
  sdkNumber := "998", year := 1993
  finnishTitle := "Laki nuorista työntekijöistä"
  englishTitle := "Young Workers' Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/998/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/998/fin@20260961"
}

def tyoelamantietosuojalaki : StatuteId := {
  sdkNumber := "759", year := 2004
  finnishTitle := "Laki yksityisyyden suojasta työelämässä"
  englishTitle := "Act on the Protection of Privacy in Working Life"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/759/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/759/fin@20250945"
}

def kiinteistoverolaki : StatuteId := {
  sdkNumber := "654", year := 1992
  finnishTitle := "Kiinteistöverolaki"
  englishTitle := "Real Estate Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/654/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/654/fin@20261008"
}

def autoverolaki : StatuteId := {
  sdkNumber := "777", year := 2020
  finnishTitle := "Autoverolaki"
  englishTitle := "Car Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2020/777/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/777/fin@20261081"
}

def ajoneuvoverolaki : StatuteId := {
  sdkNumber := "1281", year := 2003
  finnishTitle := "Ajoneuvoverolaki"
  englishTitle := "Vehicle Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/1281/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/1281/fin@20261082"
}

def valmisteverotuslaki : StatuteId := {
  sdkNumber := "182", year := 2010
  finnishTitle := "Valmisteverotuslaki"
  englishTitle := "Excise Taxation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/182/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/182/fin@20260586"
}

def ennakkoperintalaki : StatuteId := {
  sdkNumber := "1118", year := 1996
  finnishTitle := "Ennakkoperintälaki"
  englishTitle := "Tax Prepayment Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1996/1118/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/1118/fin@20261174"
}

def kaupparekisterilaki : StatuteId := {
  sdkNumber := "564", year := 2023
  finnishTitle := "Kaupparekisterilaki"
  englishTitle := "Trade Register Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/564/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/564/fin@20261112"
}

def toiminimilaki : StatuteId := {
  sdkNumber := "128", year := 1979
  finnishTitle := "Toiminimilaki"
  englishTitle := "Business Names Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1979/128/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1979/128/fin@20190546"
}

def finanssivalvontalaki : StatuteId := {
  sdkNumber := "878", year := 2008
  finnishTitle := "Laki Finanssivalvonnasta"
  englishTitle := "Act on the Financial Supervisory Authority"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2008/878/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/878/fin@20260935"
}

def elintarvikelaki : StatuteId := {
  sdkNumber := "297", year := 2021
  finnishTitle := "Elintarvikelaki"
  englishTitle := "Food Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/297/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/297/fin@20250628"
}

def asiakasmaksulaki : StatuteId := {
  sdkNumber := "734", year := 1992
  finnishTitle := "Laki sosiaali- ja terveydenhuollon asiakasmaksuista"
  englishTitle := "Act on Client Fees in Healthcare and Social Welfare"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/734/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/734/fin@20260704"
}

def perusopetuslaki : StatuteId := {
  sdkNumber := "628", year := 1998
  finnishTitle := "Perusopetuslaki"
  englishTitle := "Basic Education Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/628/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/628/fin@20260619"
}

def lukiolaki : StatuteId := {
  sdkNumber := "714", year := 2018
  finnishTitle := "Lukiolaki"
  englishTitle := "Act on General Upper Secondary Education"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/714/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/714/fin@20251363"
}

def kielilaki : StatuteId := {
  sdkNumber := "423", year := 2003
  finnishTitle := "Kielilaki"
  englishTitle := "Language Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/423/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/423/fin@20241030"
}

def kirjastolaki : StatuteId := {
  sdkNumber := "1492", year := 2016
  finnishTitle := "Laki yleisistä kirjastoista"
  englishTitle := "Public Libraries Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1492/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1492/fin@20250616"
}

def sananvapauslaki : StatuteId := {
  sdkNumber := "460", year := 2003
  finnishTitle := "Laki sananvapauden käyttämisestä joukkoviestinnässä"
  englishTitle := "Act on the Exercise of Freedom of Expression in Mass Media"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/460/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/460/fin@20250432"
}

def kauppaedustajalaki : StatuteId := {
  sdkNumber := "417", year := 1992
  finnishTitle := "Laki kauppaedustajista ja myyntimiehistä"
  englishTitle := "Act on Commercial Representatives and Salesmen"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/417/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/417/fin@20180646"
}

def avoinyhtiolaki : StatuteId := {
  sdkNumber := "389", year := 1988
  finnishTitle := "Laki avoimesta yhtiöstä ja kommandiittiyhtiöstä"
  englishTitle := "Partnerships Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1988/389/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1988/389/fin@20250545"
}

def sopmenlaki : StatuteId := {
  sdkNumber := "1061", year := 1978
  finnishTitle := "Laki sopimattomasta menettelystä elinkeinotoiminnassa"
  englishTitle := "Unfair Business Practices Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1978/1061/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1978/1061/fin@20180596"
}

def kuluttajariitalautakuntalaki : StatuteId := {
  sdkNumber := "8", year := 2007
  finnishTitle := "Laki kuluttajariitalautakunnasta"
  englishTitle := "Act on the Consumer Disputes Board"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/8/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/8/fin@20251495"
}

def rahoitusvakuuslaki : StatuteId := {
  sdkNumber := "11", year := 2004
  finnishTitle := "Rahoitusvakuuslaki"
  englishTitle := "Financial Collateral Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/11/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/11/fin@20210245"
}

def sijoituspalvelulaki : StatuteId := {
  sdkNumber := "747", year := 2012
  finnishTitle := "Sijoituspalvelulaki"
  englishTitle := "Investment Services Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2012/747/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/747/fin@20260715"
}

def rahoitusvakauslaki : StatuteId := {
  sdkNumber := "1195", year := 2014
  finnishTitle := "Laki rahoitusvakausviranomaisesta"
  englishTitle := "Act on the Financial Stability Authority"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/1195/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1195/fin@20250598"
}

def sijoitusrahastolaki : StatuteId := {
  sdkNumber := "213", year := 2019
  finnishTitle := "Sijoitusrahastolaki"
  englishTitle := "Act on Common Funds"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/213/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/213/fin@20260719"
}

def vakuutusyhtiolaki : StatuteId := {
  sdkNumber := "521", year := 2008
  finnishTitle := "Vakuutusyhtiölaki"
  englishTitle := "Insurance Companies Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2008/521/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/521/fin@20260600"
}

def arvoosuuslaki : StatuteId := {
  sdkNumber := "348", year := 2017
  finnishTitle := "Laki arvo-osuusjärjestelmästä ja selvitystoiminnasta"
  englishTitle := "Act on the Book-Entry System and Clearing Operations"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/348/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/348/fin@20260182"
}

def digipalvelulaki : StatuteId := {
  sdkNumber := "306", year := 2019
  finnishTitle := "Laki digitaalisten palvelujen tarjoamisesta"
  englishTitle := "Act on the Provision of Digital Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/306/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/306/fin@20261198"
}

def asiointilaki : StatuteId := {
  sdkNumber := "13", year := 2003
  finnishTitle := "Laki sähköisestä asioinnista viranomaistoiminnassa"
  englishTitle := "Act on Electronic Services and Communication in the Public Sector"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/13/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/13/fin@20260211"
}

def tiedonhallintalaki : StatuteId := {
  sdkNumber := "906", year := 2019
  finnishTitle := "Laki julkisen hallinnon tiedonhallinnasta"
  englishTitle := "Act on Information Management in Public Administration"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/906/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/906/fin@20260530"
}

def yvalaki : StatuteId := {
  sdkNumber := "252", year := 2017
  finnishTitle := "Laki ympäristövaikutusten arviointimenettelystä"
  englishTitle := "Act on Environmental Impact Assessment Procedure"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/252/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/252/fin@20260786"
}

def hyvinvointialuelaki : StatuteId := {
  sdkNumber := "611", year := 2021
  finnishTitle := "Laki hyvinvointialueesta"
  englishTitle := "Act on Wellbeing Services Counties"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/611/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/611/fin@20260940"
}

def takuuelakelaki : StatuteId := {
  sdkNumber := "703", year := 2010
  finnishTitle := "Laki takuueläkkeestä"
  englishTitle := "Act on Guarantee Pension"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/703/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/703/fin@20260628"
}

def lapsilisalaki : StatuteId := {
  sdkNumber := "796", year := 1992
  finnishTitle := "Lapsilisälaki"
  englishTitle := "Child Benefit Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/796/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/796/fin@20260625"
}

def sosiaalihuoltolaki : StatuteId := {
  sdkNumber := "1301", year := 2014
  finnishTitle := "Sosiaalihuoltolaki"
  englishTitle := "Social Welfare Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/1301/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1301/fin@20250785"
}

def vammaispalvelulaki : StatuteId := {
  sdkNumber := "675", year := 2023
  finnishTitle := "Vammaispalvelulaki"
  englishTitle := "Disability Services Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/675/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/675/fin@20251399"
}

def vanhuspalvelulaki : StatuteId := {
  sdkNumber := "980", year := 2012
  finnishTitle := "Laki ikääntyneen väestön toimintakyvyn tukemisesta sekä iäkkäiden sosiaali- ja terveyspalveluista"
  englishTitle := "Act on Supporting the Functional Capacity of the Older Population"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2012/980/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/980/fin@20240742"
}

def vankeuslaki : StatuteId := {
  sdkNumber := "767", year := 2005
  finnishTitle := "Vankeuslaki"
  englishTitle := "Imprisonment Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/767/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/767/fin@20260914"
}

def lahestymiskiellolaki : StatuteId := {
  sdkNumber := "898", year := 1998
  finnishTitle := "Laki lähestymiskiellosta"
  englishTitle := "Act on Restraining Orders"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/898/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/898/fin@20230202"
}

def rikosvahinkolaki : StatuteId := {
  sdkNumber := "1204", year := 2005
  finnishTitle := "Rikosvahinkolaki"
  englishTitle := "Act on Compensation for Crime Damage"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/1204/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/1204/fin@20250418"
}

def huumausainelaki : StatuteId := {
  sdkNumber := "373", year := 2008
  finnishTitle := "Huumausainelaki"
  englishTitle := "Narcotics Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2008/373/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/373/fin@20250744"
}

def viivastyshyvityslaki : StatuteId := {
  sdkNumber := "362", year := 2009
  finnishTitle := "Laki oikeudenkäynnin viivästymisen hyvittämisestä"
  englishTitle := "Act on Compensation for Excessive Duration of Judicial Proceedings"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/362/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/362/fin@20210648"
}

def matkapalvelulaki : StatuteId := {
  sdkNumber := "901", year := 2017
  finnishTitle := "Laki matkapalveluyhdistelmistä"
  englishTitle := "Act on Travel Service Combinations"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/901/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/901/fin@20200577"
}

def valitysliikelaki : StatuteId := {
  sdkNumber := "1075", year := 2000
  finnishTitle := "Laki kiinteistönvälitysliikkeistä ja vuokrahuoneiston välitysliikkeistä"
  englishTitle := "Act on Real Estate Agencies and Letting Agencies"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/1075/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/1075/fin@20250719"
}

def valityslaki : StatuteId := {
  sdkNumber := "1074", year := 2000
  finnishTitle := "Laki kiinteistöjen ja vuokrahuoneistojen välityksestä"
  englishTitle := "Act on Brokerage of Real Estate and Rental Apartments"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/1074/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/1074/fin@20110229"
}

def panttilainauslaki : StatuteId := {
  sdkNumber := "1353", year := 1992
  finnishTitle := "Laki panttilainauslaitoksista"
  englishTitle := "Pawnshops Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/1353/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/1353/fin@20250595"
}

def majoitusravitsemislaki : StatuteId := {
  sdkNumber := "308", year := 2006
  finnishTitle := "Laki majoitus- ja ravitsemistoiminnasta"
  englishTitle := "Act on Accommodation and Food Service Operations"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/308/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/308/fin@20240361"
}

def liikennepalvelulaki : StatuteId := {
  sdkNumber := "320", year := 2017
  finnishTitle := "Laki liikenteen palveluista"
  englishTitle := "Act on Transport Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/320/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/320/fin@20260646"
}

def vesiliikennelaki : StatuteId := {
  sdkNumber := "782", year := 2019
  finnishTitle := "Vesiliikennelaki"
  englishTitle := "Water Traffic Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/782/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/782/fin@20250709"
}

def raideliikennelaki : StatuteId := {
  sdkNumber := "1302", year := 2018
  finnishTitle := "Raideliikennelaki"
  englishTitle := "Rail Traffic Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/1302/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/1302/fin@20251002"
}

def postilaki : StatuteId := {
  sdkNumber := "415", year := 2011
  finnishTitle := "Postilaki"
  englishTitle := "Postal Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/415/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/415/fin@20230178"
}

def maantielaki : StatuteId := {
  sdkNumber := "503", year := 2005
  finnishTitle := "Laki liikennejärjestelmästä ja maanteistä"
  englishTitle := "Act on the Transport System and Highways"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/503/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/503/fin@20250701"
}

def maakaasumarkkinalaki : StatuteId := {
  sdkNumber := "587", year := 2017
  finnishTitle := "Maakaasumarkkinalaki"
  englishTitle := "Natural Gas Market Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/587/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/587/fin@20251384"
}

def aifmlaki : StatuteId := {
  sdkNumber := "162", year := 2014
  finnishTitle := "Laki vaihtoehtorahastojen hoitajista"
  englishTitle := "Act on Alternative Investment Fund Managers"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/162/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/162/fin@20260261"
}

def joukkorahoituslaki : StatuteId := {
  sdkNumber := "203", year := 2022
  finnishTitle := "Laki joukkorahoituspalvelun tarjoamisesta"
  englishTitle := "Act on Crowdfunding Service Providers"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2022/203/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/203/fin@20260262"
}

def kryptovaralaki : StatuteId := {
  sdkNumber := "402", year := 2024
  finnishTitle := "Laki kryptovarapalvelun tarjoajista ja kryptovaramarkkinoista"
  englishTitle := "Act on Crypto-Asset Service Providers and Markets"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2024/402/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2024/402/fin@"
}

def yrityskiinnityslaki : StatuteId := {
  sdkNumber := "634", year := 1984
  finnishTitle := "Yrityskiinnityslaki"
  englishTitle := "Enterprise Mortgage Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1984/634/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1984/634/fin@20260390"
}

def maksunsaantijarjestyslaki : StatuteId := {
  sdkNumber := "1578", year := 1992
  finnishTitle := "Laki velkojien maksunsaantijärjestyksestä"
  englishTitle := "Act on the Order of Priority of Claims"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/1578/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/1578/fin@20150672"
}

def oikeusapulaki : StatuteId := {
  sdkNumber := "257", year := 2002
  finnishTitle := "Oikeusapulaki"
  englishTitle := "Legal Aid Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2002/257/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/257/fin@20260399"
}

def tuomioistuinsovittelulaki : StatuteId := {
  sdkNumber := "394", year := 2011
  finnishTitle := "Laki riita-asioiden sovittelusta ja sovinnon vahvistamisesta yleisissä tuomioistuimissa"
  englishTitle := "Act on Mediation in Civil Matters"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/394/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/394/fin@20260404"
}

def ryhmakannelaki : StatuteId := {
  sdkNumber := "444", year := 2007
  finnishTitle := "Ryhmäkannelaki"
  englishTitle := "Act on Class Actions"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/444/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/444/fin@20260403"
}

def tuomioistuinmaksulaki : StatuteId := {
  sdkNumber := "1455", year := 2015
  finnishTitle := "Tuomioistuinmaksulaki"
  englishTitle := "Act on Court Fees"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/1455/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/1455/fin@20260967"
}

def yrittajanelakelaki : StatuteId := {
  sdkNumber := "1272", year := 2006
  finnishTitle := "Yrittäjän eläkelaki"
  englishTitle := "Self-Employed Persons' Pensions Act (YEL)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/1272/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1272/fin@20260890"
}

def terveydenhuoltolaki : StatuteId := {
  sdkNumber := "1326", year := 2010
  finnishTitle := "Terveydenhuoltolaki"
  englishTitle := "Health Care Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/1326/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1326/fin@20260913"
}

def mielenterveyslaki : StatuteId := {
  sdkNumber := "1116", year := 1990
  finnishTitle := "Mielenterveyslaki"
  englishTitle := "Mental Health Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1990/1116/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1990/1116/fin@20250781"
}

def varhaiskasvatusmaksulaki : StatuteId := {
  sdkNumber := "1503", year := 2016
  finnishTitle := "Laki varhaiskasvatuksen asiakasmaksuista"
  englishTitle := "Act on Client Fees in Early Childhood Education and Care"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1503/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1503/fin@20251050"
}

def kotihoidontukilaki : StatuteId := {
  sdkNumber := "1128", year := 1996
  finnishTitle := "Laki lasten kotihoidon ja yksityisen hoidon tuesta"
  englishTitle := "Act on Child Home Care and Private Care Allowance"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1996/1128/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/1128/fin@20261120"
}

def mallioikeuslaki : StatuteId := {
  sdkNumber := "221", year := 1971
  finnishTitle := "Mallioikeuslaki"
  englishTitle := "Registered Designs Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1971/221/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1971/221/fin@20190551"
}

def hyodyllisyysmallilaki : StatuteId := {
  sdkNumber := "800", year := 1991
  finnishTitle := "Laki hyödyllisyysmallioikeudesta"
  englishTitle := "Utility Models Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1991/800/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1991/800/fin@20261104"
}

def kasvinjalostajanoikeuslaki : StatuteId := {
  sdkNumber := "1279", year := 2009
  finnishTitle := "Laki kasvinjalostajanoikeudesta"
  englishTitle := "Plant Breeders' Rights Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/1279/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/1279/fin@20210563"
}

def kansalaisaloitelaki : StatuteId := {
  sdkNumber := "12", year := 2012
  finnishTitle := "Kansalaisaloitelaki"
  englishTitle := "Citizens' Initiative Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2012/12/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/12/fin@20260820"
}

def sakkomenettelylaki : StatuteId := {
  sdkNumber := "754", year := 2010
  finnishTitle := "Laki sakon ja rikesakon määräämisestä"
  englishTitle := "Act on the Imposition of a Fine and a Fixed Petty Fine"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/754/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/754/fin@20260695"
}

def valmiuslaki : StatuteId := {
  sdkNumber := "1552", year := 2011
  finnishTitle := "Valmiuslaki"
  englishTitle := "Emergency Powers Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/1552/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/1552/fin@20250571"
}

def puolustustilalaki : StatuteId := {
  sdkNumber := "1083", year := 1991
  finnishTitle := "Puolustustilalaki"
  englishTitle := "State of Defence Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1991/1083/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1991/1083/fin@20260117"
}

def sotilastiedustelulaki : StatuteId := {
  sdkNumber := "590", year := 2019
  finnishTitle := "Laki sotilastiedustelusta"
  englishTitle := "Act on Military Intelligence"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/590/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/590/fin@20260169"
}

def hatakeskuslaki : StatuteId := {
  sdkNumber := "692", year := 2010
  finnishTitle := "Laki hätäkeskustoiminnasta"
  englishTitle := "Act on Emergency Response Centre Operations"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/692/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/692/fin@20260528"
}

def kirkkolaki : StatuteId := {
  sdkNumber := "652", year := 2023
  finnishTitle := "Kirkkolaki"
  englishTitle := "Church Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/652/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/652/fin@20240216"
}

def asumisoikeuslaki : StatuteId := {
  sdkNumber := "393", year := 2021
  finnishTitle := "Laki asumisoikeusasunnoista"
  englishTitle := "Act on Right-of-Occupancy Housing"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/393/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/393/fin@20251488"
}

def lunastuslaki : StatuteId := {
  sdkNumber := "603", year := 1977
  finnishTitle := "Laki kiinteän omaisuuden ja erityisten oikeuksien lunastuksesta"
  englishTitle := "Expropriation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1977/603/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1977/603/fin@20250550"
}

def yksityistielaki : StatuteId := {
  sdkNumber := "560", year := 2018
  finnishTitle := "Yksityistielaki"
  englishTitle := "Private Roads Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/560/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/560/fin@20261121"
}

def naapuruussuhdelaki : StatuteId := {
  sdkNumber := "26", year := 1920
  finnishTitle := "Laki eräistä naapuruussuhteista"
  englishTitle := "Adjoining Properties Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1920/26/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1920/26/fin@20230773"
}

def yhteisomistuslaki : StatuteId := {
  sdkNumber := "180", year := 1958
  finnishTitle := "Laki eräistä yhteisomistussuhteista"
  englishTitle := "Co-ownership Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1958/180/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1958/180/fin@20090138"
}

def elinkeinoverolaki : StatuteId := {
  sdkNumber := "360", year := 1968
  finnishTitle := "Laki elinkeinotulon verottamisesta"
  englishTitle := "Business Income Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1968/360/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1968/360/fin@20261005"
}

def maatilaverolaki : StatuteId := {
  sdkNumber := "543", year := 1967
  finnishTitle := "Maatilatalouden tuloverolaki"
  englishTitle := "Agricultural Income Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1967/543/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1967/543/fin@20261004"
}

def lahdeverolaki : StatuteId := {
  sdkNumber := "627", year := 1978
  finnishTitle := "Laki rajoitetusti verovelvollisen tulon verottamisesta"
  englishTitle := "Act on the Taxation of Nonresidents' Income"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1978/627/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1978/627/fin@20261173"
}

def tullilaki : StatuteId := {
  sdkNumber := "304", year := 2016
  finnishTitle := "Tullilaki"
  englishTitle := "Customs Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/304/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/304/fin@20260640"
}

def polttoaineverolaki : StatuteId := {
  sdkNumber := "1472", year := 1994
  finnishTitle := "Laki nestemäisten polttoaineiden valmisteverosta"
  englishTitle := "Act on Excise Duty on Liquid Fuels"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/1472/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/1472/fin@20260185"
}

def palkkaturvalaki : StatuteId := {
  sdkNumber := "866", year := 1998
  finnishTitle := "Palkkaturvalaki"
  englishTitle := "Pay Security Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/866/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/866/fin@20260945"
}

def kunnallinenviranhaltijalaki : StatuteId := {
  sdkNumber := "304", year := 2003
  finnishTitle := "Laki kunnan ja hyvinvointialueen viranhaltijasta"
  englishTitle := "Act on Municipal and Wellbeing County Officeholders"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/304/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/304/fin@20260074"
}

def opintovapaalaki : StatuteId := {
  sdkNumber := "273", year := 1979
  finnishTitle := "Opintovapaalaki"
  englishTitle := "Study Leave Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1979/273/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1979/273/fin@20260944"
}

def tyoterveyshuoltolaki : StatuteId := {
  sdkNumber := "1383", year := 2001
  finnishTitle := "Työterveyshuoltolaki"
  englishTitle := "Occupational Health Care Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/1383/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/1383/fin@20250944"
}

def tyosuojeluvalvontalaki : StatuteId := {
  sdkNumber := "44", year := 2006
  finnishTitle := "Laki työsuojelun valvonnasta ja työpaikan työsuojeluyhteistoiminnasta"
  englishTitle := "Act on Occupational Safety and Health Enforcement"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/44/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/44/fin@20261116"
}

def biopankkilaki : StatuteId := {
  sdkNumber := "688", year := 2012
  finnishTitle := "Biopankkilaki"
  englishTitle := "Biobank Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2012/688/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/688/fin@20230671"
}

def sateilylaki : StatuteId := {
  sdkNumber := "859", year := 2018
  finnishTitle := "Säteilylaki"
  englishTitle := "Radiation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/859/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/859/fin@20260776"
}

def kemikaalilaki : StatuteId := {
  sdkNumber := "599", year := 2013
  finnishTitle := "Kemikaalilaki"
  englishTitle := "Chemicals Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/599/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/599/fin@20250981"
}

def asiakastietolaki : StatuteId := {
  sdkNumber := "703", year := 2023
  finnishTitle := "Laki sosiaali- ja terveydenhuollon asiakastietojen käsittelystä"
  englishTitle := "Act on Processing of Client Data in Social and Health Care"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/703/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/703/fin@20261118"
}

def ammattihenkilolaki : StatuteId := {
  sdkNumber := "559", year := 1994
  finnishTitle := "Laki terveydenhuollon ammattihenkilöistä"
  englishTitle := "Health Care Professionals Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/559/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/559/fin@20260373"
}

def rikosrekisterilaki : StatuteId := {
  sdkNumber := "770", year := 1993
  finnishTitle := "Rikosrekisterilaki"
  englishTitle := "Criminal Records Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/770/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/770/fin@20261179"
}

def yhdyskuntaseuraamuslaki : StatuteId := {
  sdkNumber := "400", year := 2015
  finnishTitle := "Laki yhdyskuntaseuraamusten täytäntöönpanosta"
  englishTitle := "Act on the Enforcement of Community Sanctions"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/400/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/400/fin@20260880"
}

def syyttajalaitoslaki : StatuteId := {
  sdkNumber := "32", year := 2019
  finnishTitle := "Laki Syyttäjälaitoksesta"
  englishTitle := "Act on the National Prosecution Authority"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/32/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/32/fin@20260908"
}

def luovuttamislaki : StatuteId := {
  sdkNumber := "456", year := 1970
  finnishTitle := "Laki rikoksen johdosta tapahtuvasta luovuttamisesta"
  englishTitle := "Extradition Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1970/456/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1970/456/fin@20150660"
}

def sakontaytantoonpanolaki : StatuteId := {
  sdkNumber := "672", year := 2002
  finnishTitle := "Laki sakon täytäntöönpanosta"
  englishTitle := "Act on the Enforcement of a Fine"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2002/672/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/672/fin@20261169"
}

def oikeusasiamieslaki : StatuteId := {
  sdkNumber := "197", year := 2002
  finnishTitle := "Laki eduskunnan oikeusasiamiehestä"
  englishTitle := "Parliamentary Ombudsman Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2002/197/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/197/fin@20150374"
}

def oikeuskanslerilaki : StatuteId := {
  sdkNumber := "193", year := 2000
  finnishTitle := "Laki valtioneuvoston oikeuskanslerista"
  englishTitle := "Chancellor of Justice Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/193/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/193/fin@20221173"
}

def puoluelaki : StatuteId := {
  sdkNumber := "10", year := 1969
  finnishTitle := "Puoluelaki"
  englishTitle := "Act on Political Parties"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1969/10/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1969/10/fin@20260824"
}

def vaalirahoituslaki : StatuteId := {
  sdkNumber := "273", year := 2009
  finnishTitle := "Laki ehdokkaan vaalirahoituksesta"
  englishTitle := "Act on a Candidate's Election Funding"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/273/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/273/fin@20251076"
}

def ahvenanmaanitsehallintolaki : StatuteId := {
  sdkNumber := "1144", year := 1991
  finnishTitle := "Ahvenanmaan itsehallintolaki"
  englishTitle := "Act on the Autonomy of Åland"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1991/1144/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1991/1144/fin@20200911"
}

def siviilipalveluslaki : StatuteId := {
  sdkNumber := "1446", year := 2007
  finnishTitle := "Siviilipalveluslaki"
  englishTitle := "Non-Military Service Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/1446/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1446/fin@20261180"
}

def uskonnonvapauslaki : StatuteId := {
  sdkNumber := "453", year := 2003
  finnishTitle := "Uskonnonvapauslaki"
  englishTitle := "Freedom of Religion Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/453/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/453/fin@20191182"
}

def lippulaki : StatuteId := {
  sdkNumber := "380", year := 1978
  finnishTitle := "Laki Suomen lipusta"
  englishTitle := "Act on the Flag of Finland"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1978/380/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1978/380/fin@20250578"
}

def arkistolaki : StatuteId := {
  sdkNumber := "831", year := 1994
  finnishTitle := "Arkistolaki"
  englishTitle := "Archives Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/831/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/831/fin@20210658"
}

def vaestotietolaki : StatuteId := {
  sdkNumber := "661", year := 2009
  finnishTitle := "Laki väestötietojärjestelmästä ja Digi- ja väestötietoviraston varmennepalveluista"
  englishTitle := "Act on the Population Information System"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/661/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/661/fin@20260816"
}

def potilasvakuutuslaki : StatuteId := {
  sdkNumber := "948", year := 2019
  finnishTitle := "Potilasvakuutuslaki"
  englishTitle := "Patient Insurance Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/948/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/948/fin@20250783"
}

def ymparistovahinkolaki : StatuteId := {
  sdkNumber := "737", year := 1994
  finnishTitle := "Laki ympäristövahinkojen korvaamisesta"
  englishTitle := "Environmental Damages Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/737/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/737/fin@20180566"
}

def ydinvastuulaki : StatuteId := {
  sdkNumber := "484", year := 1972
  finnishTitle := "Ydinvastuulaki"
  englishTitle := "Nuclear Liability Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1972/484/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1972/484/fin@20211061"
}

def loytotavaralaki : StatuteId := {
  sdkNumber := "778", year := 1988
  finnishTitle := "Löytötavaralaki"
  englishTitle := "Lost Property Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1988/778/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1988/778/fin@20250559"
}

def hautaustoimilaki : StatuteId := {
  sdkNumber := "457", year := 2003
  finnishTitle := "Hautaustoimilaki"
  englishTitle := "Burial Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/457/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/457/fin@20250605"
}

def suomenpankkilaki : StatuteId := {
  sdkNumber := "214", year := 1998
  finnishTitle := "Laki Suomen Pankista"
  englishTitle := "Act on the Bank of Finland"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/214/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/214/fin@20220435"
}

def kiinnitysluottopankkilaki : StatuteId := {
  sdkNumber := "151", year := 2022
  finnishTitle := "Laki kiinnitysluottopankeista ja katetuista joukkolainoista"
  englishTitle := "Act on Mortgage Credit Banks and Covered Bonds"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2022/151/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/151/fin@20240995"
}

def luottotietolaki : StatuteId := {
  sdkNumber := "527", year := 2007
  finnishTitle := "Luottotietolaki"
  englishTitle := "Credit Information Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/527/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/527/fin@20260041"
}

def positiivinenluottorekisterilaki : StatuteId := {
  sdkNumber := "739", year := 2022
  finnishTitle := "Laki positiivisesta luottotietorekisteristä"
  englishTitle := "Act on the Positive Credit Register"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2022/739/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/739/fin@20260290"
}

def erityisalojenhankintalaki : StatuteId := {
  sdkNumber := "1398", year := 2016
  finnishTitle := "Laki vesi- ja energiahuollon, liikenteen ja postipalvelujen alalla toimivien yksiköiden hankinnoista ja käyttöoikeussopimuksista"
  englishTitle := "Utilities Procurement Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1398/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1398/fin@20260799"
}

def ammattikorkeakoululaki : StatuteId := {
  sdkNumber := "932", year := 2014
  finnishTitle := "Ammattikorkeakoululaki"
  englishTitle := "Universities of Applied Sciences Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/932/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/932/fin@20260596"
}

def ammatillinenkoulutuslaki : StatuteId := {
  sdkNumber := "531", year := 2017
  finnishTitle := "Laki ammatillisesta koulutuksesta"
  englishTitle := "Act on Vocational Education and Training"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/531/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/531/fin@20251453"
}

def kelakuntoutuslaki : StatuteId := {
  sdkNumber := "566", year := 2005
  finnishTitle := "Laki Kansaneläkelaitoksen kuntoutusetuuksista ja kuntoutusrahaetuuksista"
  englishTitle := "Kela Rehabilitation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/566/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/566/fin@20260620"
}

def nuorisolaki : StatuteId := {
  sdkNumber := "1285", year := 2016
  finnishTitle := "Nuorisolaki"
  englishTitle := "Youth Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1285/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1285/fin@20250621"
}

def liikuntalaki : StatuteId := {
  sdkNumber := "390", year := 2015
  finnishTitle := "Liikuntalaki"
  englishTitle := "Act on the Promotion of Sports and Physical Activity"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/390/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/390/fin@20260452"
}

def maanvuokralaki : StatuteId := {
  sdkNumber := "258", year := 1966
  finnishTitle := "Maanvuokralaki"
  englishTitle := "Land Lease Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1966/258/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1966/258/fin@20241051"
}

def muinaismuistolaki : StatuteId := {
  sdkNumber := "295", year := 1963
  finnishTitle := "Muinaismuistolaki"
  englishTitle := "Antiquities Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1963/295/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1963/295/fin@20250620"
}

def energiatodistuslaki : StatuteId := {
  sdkNumber := "50", year := 2013
  finnishTitle := "Laki rakennuksen energiatodistuksesta"
  englishTitle := "Act on Energy Performance Certificates for Buildings"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/50/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/50/fin@20241010"
}

def kiinteistonmuodostamislaki : StatuteId := {
  sdkNumber := "554", year := 1995
  finnishTitle := "Kiinteistönmuodostamislaki"
  englishTitle := "Real Estate Formation Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/554/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/554/fin@20261109"
}

def huoneistotietolaki : StatuteId := {
  sdkNumber := "1328", year := 2018
  finnishTitle := "Laki huoneistotietojärjestelmästä"
  englishTitle := "Act on the Residential and Commercial Property Information System"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/1328/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/1328/fin@20260645"
}

def tuomioistuinlaki : StatuteId := {
  sdkNumber := "673", year := 2016
  finnishTitle := "Tuomioistuinlaki"
  englishTitle := "Courts Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/673/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/673/fin@20260966"
}

def asianajajalaki : StatuteId := {
  sdkNumber := "496", year := 1958
  finnishTitle := "Laki asianajajista"
  englishTitle := "Advocates Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1958/496/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1958/496/fin@20250543"
}

def lupalakimieslaki : StatuteId := {
  sdkNumber := "715", year := 2011
  finnishTitle := "Laki luvan saaneista oikeudenkäyntiavustajista"
  englishTitle := "Licensed Legal Counsel Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/715/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/715/fin@20241039"
}

def ytjulkisuuslaki : StatuteId := {
  sdkNumber := "370", year := 2007
  finnishTitle := "Laki oikeudenkäynnin julkisuudesta yleisissä tuomioistuimissa"
  englishTitle := "Act on the Publicity of Court Proceedings in General Courts"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/370/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/370/fin@20261178"
}

def htjulkisuuslaki : StatuteId := {
  sdkNumber := "381", year := 2007
  finnishTitle := "Laki oikeudenkäynnin julkisuudesta hallintotuomioistuimissa"
  englishTitle := "Act on the Publicity of Administrative Court Proceedings"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/381/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/381/fin@20230237"
}

def kkolaki : StatuteId := {
  sdkNumber := "665", year := 2005
  finnishTitle := "Laki korkeimmasta oikeudesta"
  englishTitle := "Supreme Court Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/665/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/665/fin@20180886"
}

def kholaki : StatuteId := {
  sdkNumber := "1265", year := 2006
  finnishTitle := "Laki korkeimmasta hallinto-oikeudesta"
  englishTitle := "Supreme Administrative Court Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/1265/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1265/fin@20260496"
}

def markkinaoikeuslaki : StatuteId := {
  sdkNumber := "100", year := 2013
  finnishTitle := "Laki oikeudenkäynnistä markkinaoikeudessa"
  englishTitle := "Market Court Proceedings Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/100/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/100/fin@20260510"
}

def tyotuomioistuinlaki : StatuteId := {
  sdkNumber := "646", year := 1974
  finnishTitle := "Laki oikeudenkäynnistä työtuomioistuimessa"
  englishTitle := "Labour Court Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1974/646/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1974/646/fin@20260965"
}

def vakuutusoikeuslaki : StatuteId := {
  sdkNumber := "677", year := 2016
  finnishTitle := "Laki oikeudenkäynnistä vakuutusoikeudessa"
  englishTitle := "Insurance Court Proceedings Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/677/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/677/fin@20260081"
}

def valtioneuvostolaki : StatuteId := {
  sdkNumber := "175", year := 2003
  finnishTitle := "Laki valtioneuvostosta"
  englishTitle := "Government Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/175/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/175/fin@20260150"
}

def talousarviolaki : StatuteId := {
  sdkNumber := "423", year := 1988
  finnishTitle := "Laki valtion talousarviosta"
  englishTitle := "State Budget Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1988/423/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1988/423/fin@20261183"
}

def maksuperustelaki : StatuteId := {
  sdkNumber := "150", year := 1992
  finnishTitle := "Valtion maksuperustelaki"
  englishTitle := "Act on Criteria for Charges Payable to the State"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/150/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/150/fin@20220427"
}

def valtionavustuslaki : StatuteId := {
  sdkNumber := "688", year := 2001
  finnishTitle := "Valtionavustuslaki"
  englishTitle := "Act on Discretionary Government Transfers"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/688/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/688/fin@20260938"
}

def vtvlaki : StatuteId := {
  sdkNumber := "676", year := 2000
  finnishTitle := "Laki valtiontalouden tarkastusvirastosta"
  englishTitle := "Act on the National Audit Office"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/676/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/676/fin@20251442"
}

def kotikuntalaki : StatuteId := {
  sdkNumber := "201", year := 1994
  finnishTitle := "Kotikuntalaki"
  englishTitle := "Municipality of Residence Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/201/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/201/fin@20231218"
}

def henkilokorttilaki : StatuteId := {
  sdkNumber := "663", year := 2016
  finnishTitle := "Henkilökorttilaki"
  englishTitle := "Identity Card Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/663/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/663/fin@20260823"
}

def kuntajakolaki : StatuteId := {
  sdkNumber := "1698", year := 2009
  finnishTitle := "Kuntarakennelaki"
  englishTitle := "Act on Municipal Structure"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/1698/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/1698/fin@20241072"
}

def liikelaitoslaki : StatuteId := {
  sdkNumber := "1062", year := 2010
  finnishTitle := "Laki valtion liikelaitoksista"
  englishTitle := "State Enterprises Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/1062/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1062/fin@20261186"
}

def uhkasakkolaki : StatuteId := {
  sdkNumber := "1113", year := 1990
  finnishTitle := "Uhkasakkolaki"
  englishTitle := "Act on Conditional Fines"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1990/1113/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1990/1113/fin@20250431"
}

def tutkintavankeuslaki : StatuteId := {
  sdkNumber := "768", year := 2005
  finnishTitle := "Tutkintavankeuslaki"
  englishTitle := "Remand Imprisonment Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/768/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/768/fin@20260915"
}

def euluovuttamislaki : StatuteId := {
  sdkNumber := "1286", year := 2003
  finnishTitle := "Laki rikoksen johdosta tapahtuvasta luovuttamisesta Suomen ja muiden Euroopan unionin jäsenvaltioiden välillä"
  englishTitle := "EU Extradition Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/1286/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/1286/fin@20250371"
}

def pohjoismainenluovuttamislaki : StatuteId := {
  sdkNumber := "1383", year := 2007
  finnishTitle := "Laki rikoksen johdosta tapahtuvasta luovuttamisesta Suomen ja muiden Pohjoismaiden välillä"
  englishTitle := "Nordic Extradition Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/1383/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1383/fin@20250372"
}

def kvrikosoikeusapulaki : StatuteId := {
  sdkNumber := "4", year := 1994
  finnishTitle := "Laki kansainvälisestä oikeusavusta rikosasioissa"
  englishTitle := "International Legal Assistance in Criminal Matters Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/4/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/4/fin@20210471"
}

def jarjestyslaki : StatuteId := {
  sdkNumber := "612", year := 2003
  finnishTitle := "Järjestyslaki"
  englishTitle := "Public Order Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/612/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/612/fin@20250518"
}

def rahankerayslaki : StatuteId := {
  sdkNumber := "863", year := 2019
  finnishTitle := "Rahankeräyslaki"
  englishTitle := "Money Collection Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/863/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/863/fin@20240412"
}

def kemikaaliturvallisuuslaki : StatuteId := {
  sdkNumber := "390", year := 2005
  finnishTitle := "Laki vaarallisten kemikaalien ja räjähteiden käsittelyn turvallisuudesta"
  englishTitle := "Act on Safe Handling of Dangerous Chemicals and Explosives"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/390/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/390/fin@20260781"
}

def poliisisailolaki : StatuteId := {
  sdkNumber := "841", year := 2006
  finnishTitle := "Laki poliisin säilyttämien henkilöiden kohtelusta"
  englishTitle := "Act on the Treatment of Persons in Police Custody"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/841/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/841/fin@20240927"
}

def tietoliikennetiedustelulaki : StatuteId := {
  sdkNumber := "582", year := 2019
  finnishTitle := "Laki tietoliikennetiedustelusta siviilitiedustelussa"
  englishTitle := "Act on Civilian Signals Intelligence"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/582/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/582/fin@20260168"
}

def rikossovittelulaki : StatuteId := {
  sdkNumber := "1015", year := 2005
  finnishTitle := "Laki rikosasioiden ja eräiden riita-asioiden sovittelusta"
  englishTitle := "Act on Mediation in Criminal and Certain Civil Cases"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/1015/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/1015/fin@20260315"
}

def ilmastolaki : StatuteId := {
  sdkNumber := "423", year := 2022
  finnishTitle := "Ilmastolaki"
  englishTitle := "Climate Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2022/423/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/423/fin@20240896"
}

def paastokauppalaki : StatuteId := {
  sdkNumber := "1270", year := 2023
  finnishTitle := "Päästökauppalaki"
  englishTitle := "Emissions Trading Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/1270/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/1270/fin@20260550"
}

def ydinenergialaki : StatuteId := {
  sdkNumber := "990", year := 1987
  finnishTitle := "Ydinenergialaki"
  englishTitle := "Nuclear Energy Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1987/990/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1987/990/fin@20260590"
}

def energiamarkkinavalvontalaki : StatuteId := {
  sdkNumber := "590", year := 2013
  finnishTitle := "Laki sähkö- ja maakaasumarkkinoiden valvonnasta"
  englishTitle := "Act on Supervision of Electricity and Natural Gas Markets"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/590/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/590/fin@20251385"
}

def uusiutuvatuotantotukilaki : StatuteId := {
  sdkNumber := "1396", year := 2010
  finnishTitle := "Laki uusiutuvilla energialähteillä tuotetun sähkön tuotantotuesta"
  englishTitle := "Act on Production Subsidy for Electricity from Renewable Energy Sources"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/1396/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1396/fin@20250079"
}

def jakeluvelvoitelaki : StatuteId := {
  sdkNumber := "446", year := 2007
  finnishTitle := "Laki uusiutuvien polttoaineiden käytön edistämisestä liikenteessä"
  englishTitle := "Act on Promoting the Use of Biofuels for Transport"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/446/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/446/fin@20250928"
}

def patoturvallisuuslaki : StatuteId := {
  sdkNumber := "494", year := 2009
  finnishTitle := "Patoturvallisuuslaki"
  englishTitle := "Dam Safety Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/494/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/494/fin@20250687"
}

def vesihuoltolaki : StatuteId := {
  sdkNumber := "119", year := 2001
  finnishTitle := "Vesihuoltolaki"
  englishTitle := "Water Services Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/119/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/119/fin@20260522"
}

def energiatehokkuuslaki : StatuteId := {
  sdkNumber := "1429", year := 2014
  finnishTitle := "Energiatehokkuuslaki"
  englishTitle := "Energy Efficiency Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/1429/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1429/fin@20251497"
}

def kaivosmineraaliverolaki : StatuteId := {
  sdkNumber := "314", year := 2023
  finnishTitle := "Kaivosmineraaliverolaki"
  englishTitle := "Mining Mineral Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/314/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/314/fin@20251361"
}

def ovmlaki : StatuteId := {
  sdkNumber := "768", year := 2016
  finnishTitle := "Laki oma-aloitteisten verojen verotusmenettelystä"
  englishTitle := "Act on Assessment Procedure for Self-Assessed Taxes"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/768/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/768/fin@20260283"
}

def veronkantolaki : StatuteId := {
  sdkNumber := "11", year := 2018
  finnishTitle := "Veronkantolaki"
  englishTitle := "Tax Collection Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/11/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/11/fin@20260284"
}

def verojulkisuuslaki : StatuteId := {
  sdkNumber := "1346", year := 1999
  finnishTitle := "Laki verotustietojen julkisuudesta ja salassapidosta"
  englishTitle := "Act on Public Disclosure and Confidentiality of Tax Information"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/1346/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/1346/fin@20261012"
}

def viivekorkolaki : StatuteId := {
  sdkNumber := "1556", year := 1995
  finnishTitle := "Laki veronlisäyksestä ja viivekorosta"
  englishTitle := "Act on Tax Surtax and Late-Payment Interest"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/1556/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/1556/fin@20260291"
}

def alkoholiverolaki : StatuteId := {
  sdkNumber := "1471", year := 1994
  finnishTitle := "Laki alkoholi- ja alkoholijuomaverosta"
  englishTitle := "Act on Excise Duty on Alcohol and Alcoholic Beverages"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/1471/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/1471/fin@20261097"
}

def tupakkaverolaki : StatuteId := {
  sdkNumber := "1470", year := 1994
  finnishTitle := "Laki tupakkaverosta"
  englishTitle := "Act on Tobacco Tax"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/1470/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/1470/fin@20261098"
}

def virvoitusjuomaverolaki : StatuteId := {
  sdkNumber := "1127", year := 2010
  finnishTitle := "Laki virvoitusjuomaverosta"
  englishTitle := "Act on Excise Duty on Soft Drinks"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/1127/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1127/fin@20251466"
}

def sahkoverolaki : StatuteId := {
  sdkNumber := "1260", year := 1996
  finnishTitle := "Laki sähkön ja eräiden polttoaineiden valmisteverosta"
  englishTitle := "Act on Excise Duty on Electricity and Certain Fuels"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1996/1260/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/1260/fin@20260186"
}

def jateverolaki : StatuteId := {
  sdkNumber := "1126", year := 2010
  finnishTitle := "Jäteverolaki"
  englishTitle := "Waste Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/1126/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1126/fin@20220962"
}

def arpajaisverolaki : StatuteId := {
  sdkNumber := "552", year := 1992
  finnishTitle := "Arpajaisverolaki"
  englishTitle := "Lottery Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/552/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/552/fin@20261007"
}

def maksulaitoslaki : StatuteId := {
  sdkNumber := "297", year := 2010
  finnishTitle := "Maksulaitoslaki"
  englishTitle := "Payment Institutions Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/297/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/297/fin@20250082"
}

def joukkolainaedustajalaki : StatuteId := {
  sdkNumber := "574", year := 2017
  finnishTitle := "Laki joukkolainanhaltijoiden edustajasta"
  englishTitle := "Act on Bondholders' Representatives"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/574/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/574/fin@20220210"
}

def rahoitusvalinekauppalaki : StatuteId := {
  sdkNumber := "1070", year := 2017
  finnishTitle := "Laki kaupankäynnistä rahoitusvälineillä"
  englishTitle := "Act on Trading in Financial Instruments"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/1070/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/1070/fin@20260258"
}

def vakuutustentarjoamislaki : StatuteId := {
  sdkNumber := "234", year := 2018
  finnishTitle := "Laki vakuutusten tarjoamisesta"
  englishTitle := "Act on Insurance Distribution"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/234/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/234/fin@20260038"
}

def tyottomyyskassalaki : StatuteId := {
  sdkNumber := "603", year := 1984
  finnishTitle := "Työttömyyskassalaki"
  englishTitle := "Unemployment Funds Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1984/603/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1984/603/fin@20260636"
}

def tyoelakeyhtiolaki : StatuteId := {
  sdkNumber := "354", year := 1997
  finnishTitle := "Laki työeläkevakuutusyhtiöistä"
  englishTitle := "Act on Earnings-Related Pension Insurance Companies"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1997/354/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1997/354/fin@20260603"
}

def elakesaatiolaki : StatuteId := {
  sdkNumber := "946", year := 2021
  finnishTitle := "Laki eläkesäätiöistä ja eläkekassoista"
  englishTitle := "Act on Pension Foundations and Pension Funds"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/946/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/946/fin@20260564"
}

def tilaajavastuulaki : StatuteId := {
  sdkNumber := "1233", year := 2006
  finnishTitle := "Laki tilaajan selvitysvelvollisuudesta ja vastuusta ulkopuolista työvoimaa käytettäessä"
  englishTitle := "Act on the Contractor's Obligations and Liability"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/1233/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1233/fin@20250729"
}

def kriisinratkaisulaki : StatuteId := {
  sdkNumber := "1194", year := 2014
  finnishTitle := "Laki luottolaitosten ja sijoituspalveluyritysten kriisinratkaisusta"
  englishTitle := "Act on Resolution of Credit Institutions and Investment Firms"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/1194/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1194/fin@20260722"
}

def eurooppayhtiolaki : StatuteId := {
  sdkNumber := "742", year := 2004
  finnishTitle := "Eurooppayhtiölaki"
  englishTitle := "European Company Act (SE)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/742/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/742/fin@20250540"
}

def maatalousyrittajanelakelaki : StatuteId := {
  sdkNumber := "1280", year := 2006
  finnishTitle := "Maatalousyrittäjän eläkelaki"
  englishTitle := "Farmers' Pensions Act (MYEL)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/1280/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1280/fin@20260892"
}

def merimieselakelaki : StatuteId := {
  sdkNumber := "1290", year := 2006
  finnishTitle := "Merimieseläkelaki"
  englishTitle := "Seafarers' Pensions Act (MEL)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/1290/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1290/fin@20260889"
}

def juelaki : StatuteId := {
  sdkNumber := "81", year := 2016
  finnishTitle := "Julkisten alojen eläkelaki"
  englishTitle := "Public Sector Pensions Act (JuEL)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/81/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/81/fin@20260063"
}

def merityosopimuslaki : StatuteId := {
  sdkNumber := "756", year := 2011
  finnishTitle := "Merityösopimuslaki"
  englishTitle := "Seafarers' Employment Contracts Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/756/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/756/fin@20260413"
}

def merityoaikalaki : StatuteId := {
  sdkNumber := "296", year := 1976
  finnishTitle := "Merityöaikalaki"
  englishTitle := "Seafarers' Working Hours Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1976/296/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1976/296/fin@20240945"
}

def tyoriitasovittelulaki : StatuteId := {
  sdkNumber := "420", year := 1962
  finnishTitle := "Laki työriitojen sovittelusta ja eräiden työtaistelutoimenpiteiden edellytyksistä"
  englishTitle := "Act on Mediation in Labour Disputes"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1962/420/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1962/420/fin@20250307"
}

def tyosuojeluhallintolaki : StatuteId := {
  sdkNumber := "16", year := 1993
  finnishTitle := "Laki työsuojeluhallinnosta"
  englishTitle := "Act on Occupational Safety and Health Administration"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/16/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/16/fin@20250775"
}

def lahetettytyontekijalaki : StatuteId := {
  sdkNumber := "447", year := 2016
  finnishTitle := "Laki työntekijöiden lähettämisestä"
  englishTitle := "Act on Posting Workers"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/447/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/447/fin@20260947"
}

def henkilostorahastolaki : StatuteId := {
  sdkNumber := "934", year := 2010
  finnishTitle := "Henkilöstörahastolaki"
  englishTitle := "Act on Personnel Funds"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/934/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/934/fin@20260956"
}

def tyottomyysetuusrahoituslaki : StatuteId := {
  sdkNumber := "555", year := 1998
  finnishTitle := "Laki työttömyysetuuksien rahoituksesta"
  englishTitle := "Act on the Financing of Unemployment Benefits"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/555/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/555/fin@20260051"
}

def laaketieteellinentutkimuslaki : StatuteId := {
  sdkNumber := "488", year := 1999
  finnishTitle := "Laki lääketieteellisestä tutkimuksesta"
  englishTitle := "Medical Research Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/488/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/488/fin@20251162"
}

def kudoslaki : StatuteId := {
  sdkNumber := "101", year := 2001
  finnishTitle := "Laki ihmisen elimien, kudoksien ja solujen lääketieteellisestä käytöstä"
  englishTitle := "Act on the Medical Use of Human Organs, Tissues and Cells"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/101/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/101/fin@20221363"
}

def raskaudenkeskeyttamislaki : StatuteId := {
  sdkNumber := "239", year := 1970
  finnishTitle := "Laki raskauden keskeyttämisestä"
  englishTitle := "Act on Termination of Pregnancy"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1970/239/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1970/239/fin@20250762"
}

def hedelmoityshoitolaki : StatuteId := {
  sdkNumber := "1237", year := 2006
  finnishTitle := "Laki hedelmöityshoidoista"
  englishTitle := "Act on Assisted Fertility Treatments"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/1237/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1237/fin@20250547"
}

def terveydensuojelulaki : StatuteId := {
  sdkNumber := "763", year := 1994
  finnishTitle := "Terveydensuojelulaki"
  englishTitle := "Health Protection Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/763/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/763/fin@20250790"
}

def sosiaalihuollonasiakaslaki : StatuteId := {
  sdkNumber := "812", year := 2000
  finnishTitle := "Laki sosiaalihuollon asiakkaan asemasta ja oikeuksista"
  englishTitle := "Act on the Status and Rights of Social Welfare Clients"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/812/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/812/fin@20230739"
}

def elatustukilaki : StatuteId := {
  sdkNumber := "580", year := 2008
  finnishTitle := "Elatustukilaki"
  englishTitle := "Child Maintenance Allowance Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2008/580/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/580/fin@20260622"
}

def vammaisetuuslaki : StatuteId := {
  sdkNumber := "570", year := 2007
  finnishTitle := "Laki vammaisetuuksista"
  englishTitle := "Act on Disability Benefits"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/570/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/570/fin@20260983"
}

def elakkeensaajanasumistukilaki : StatuteId := {
  sdkNumber := "571", year := 2007
  finnishTitle := "Laki eläkkeensaajan asumistuesta"
  englishTitle := "Act on Housing Allowance for Pensioners"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/571/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/571/fin@20260623"
}

def omaishoidontukilaki : StatuteId := {
  sdkNumber := "937", year := 2005
  finnishTitle := "Laki omaishoidon tuesta"
  englishTitle := "Act on Support for Informal Care"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/937/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/937/fin@20251392"
}

def kuluttajaturvallisuuslaki : StatuteId := {
  sdkNumber := "920", year := 2011
  finnishTitle := "Kuluttajaturvallisuuslaki"
  englishTitle := "Consumer Safety Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/920/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/920/fin@20230225"
}

def kuluttajatoimivaltuuslaki : StatuteId := {
  sdkNumber := "566", year := 2020
  finnishTitle := "Laki kuluttajansuojaviranomaisten eräistä toimivaltuuksista"
  englishTitle := "Act on Certain Powers of Consumer Protection Authorities"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2020/566/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/566/fin@20260575"
}

def markkinavalvontalaki : StatuteId := {
  sdkNumber := "1137", year := 2016
  finnishTitle := "Laki eräiden tuotteiden markkinavalvonnasta"
  englishTitle := "Act on Market Surveillance of Certain Products"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1137/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1137/fin@20261025"
}

def sahkoturvallisuuslaki : StatuteId := {
  sdkNumber := "1135", year := 2016
  finnishTitle := "Sähköturvallisuuslaki"
  englishTitle := "Electrical Safety Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1135/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1135/fin@20260190"
}

def mittauslaitelaki : StatuteId := {
  sdkNumber := "707", year := 2011
  finnishTitle := "Mittauslaitelaki"
  englishTitle := "Measuring Instruments Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/707/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/707/fin@20250738"
}

def kuvaohjelmalaki : StatuteId := {
  sdkNumber := "710", year := 2011
  finnishTitle := "Kuvaohjelmalaki"
  englishTitle := "Act on Audiovisual Programmes"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/710/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/710/fin@20230244"
}

def yleisradiolaki : StatuteId := {
  sdkNumber := "1380", year := 1993
  finnishTitle := "Laki Yleisradio Oy:stä"
  englishTitle := "Act on Yleisradio Oy"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/1380/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/1380/fin@20250412"
}

def vaklaki : StatuteId := {
  sdkNumber := "541", year := 2023
  finnishTitle := "Laki vaarallisten aineiden kuljetuksesta"
  englishTitle := "Act on Transport of Dangerous Goods"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/541/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/541/fin@20250704"
}

def vekselilaki : StatuteId := {
  sdkNumber := "242", year := 1932
  finnishTitle := "Vekselilaki"
  englishTitle := "Bills of Exchange Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1932/242/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1932/242/fin@20191126"
}

def shekkilaki : StatuteId := {
  sdkNumber := "244", year := 1932
  finnishTitle := "Shekkilaki"
  englishTitle := "Cheques Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1932/244/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1932/244/fin@20191127"
}

def elaintautilaki : StatuteId := {
  sdkNumber := "76", year := 2021
  finnishTitle := "Eläintautilaki"
  englishTitle := "Animal Diseases Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/76/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/76/fin@20260266"
}

def elainlaakarilaki : StatuteId := {
  sdkNumber := "29", year := 2000
  finnishTitle := "Laki eläinlääkärinammatin harjoittamisesta"
  englishTitle := "Veterinary Practice Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/29/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/29/fin@20250638"
}

def elaintunnistuslaki : StatuteId := {
  sdkNumber := "1069", year := 2021
  finnishTitle := "Laki eläinten tunnistamisesta ja rekisteröinnistä"
  englishTitle := "Act on Identification and Registration of Animals"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/1069/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/1069/fin@20260544"
}

def rehulaki : StatuteId := {
  sdkNumber := "1263", year := 2020
  finnishTitle := "Rehulaki"
  englishTitle := "Feed Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2020/1263/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/1263/fin@20250689"
}

def lannoitelaki : StatuteId := {
  sdkNumber := "711", year := 2022
  finnishTitle := "Lannoitelaki"
  englishTitle := "Fertiliser Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2022/711/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/711/fin@20260193"
}

def kasvinterveyslaki : StatuteId := {
  sdkNumber := "1110", year := 2019
  finnishTitle := "Kasvinterveyslaki"
  englishTitle := "Plant Health Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/1110/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/1110/fin@20250633"
}

def merensuojelulaki : StatuteId := {
  sdkNumber := "1415", year := 1994
  finnishTitle := "Merensuojelulaki"
  englishTitle := "Act on the Protection of the Sea"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/1415/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/1415/fin@20250805"
}

def vesienhoitolaki : StatuteId := {
  sdkNumber := "1299", year := 2004
  finnishTitle := "Laki vesienhoidon ja merenhoidon järjestämisestä"
  englishTitle := "Act on the Organisation of River Basin Management and Marine Strategy"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/1299/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/1299/fin@20250816"
}

def poronhoitolaki : StatuteId := {
  sdkNumber := "848", year := 1990
  finnishTitle := "Poronhoitolaki"
  englishTitle := "Reindeer Husbandry Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1990/848/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1990/848/fin@20260444"
}

def riistavahinkolaki : StatuteId := {
  sdkNumber := "105", year := 2009
  finnishTitle := "Riistavahinkolaki"
  englishTitle := "Game Animal Damages Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/105/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/105/fin@20250691"
}

def ylioppilastutkintolaki : StatuteId := {
  sdkNumber := "502", year := 2019
  finnishTitle := "Laki ylioppilastutkinnosta"
  englishTitle := "Act on the Matriculation Examination"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/502/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/502/fin@20250617"
}

def vapaasivistystyolaki : StatuteId := {
  sdkNumber := "632", year := 1998
  finnishTitle := "Laki vapaasta sivistystyöstä"
  englishTitle := "Liberal Adult Education Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/632/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/632/fin@20260707"
}

def taiteenperusopetuslaki : StatuteId := {
  sdkNumber := "633", year := 1998
  finnishTitle := "Laki taiteen perusopetuksesta"
  englishTitle := "Act on Basic Education in the Arts"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/633/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/633/fin@20251457"
}

def museolaki : StatuteId := {
  sdkNumber := "314", year := 2019
  finnishTitle := "Museolaki"
  englishTitle := "Museums Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/314/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/314/fin@"
}

def rakennusperintolaki : StatuteId := {
  sdkNumber := "498", year := 2010
  finnishTitle := "Laki rakennusperinnön suojelemisesta"
  englishTitle := "Act on the Protection of the Built Heritage"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/498/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/498/fin@20250808"
}

def kulttuuriesinemaastavientilaki : StatuteId := {
  sdkNumber := "933", year := 2016
  finnishTitle := "Laki kulttuuriesineiden maastaviennin rajoittamisesta"
  englishTitle := "Act on Restricting the Export of Cultural Objects"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/933/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/933/fin@"
}

def suomenakatemialaki : StatuteId := {
  sdkNumber := "922", year := 2009
  finnishTitle := "Laki Suomen Akatemiasta"
  englishTitle := "Act on the Academy of Finland"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/922/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/922/fin@20250513"
}

def opetushallituslaki : StatuteId := {
  sdkNumber := "564", year := 2016
  finnishTitle := "Laki Opetushallituksesta"
  englishTitle := "Act on the Finnish National Agency for Education"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/564/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/564/fin@20210683"
}

def kansallisgallerialaki : StatuteId := {
  sdkNumber := "889", year := 2013
  finnishTitle := "Laki Kansallisgalleriasta"
  englishTitle := "Finnish National Gallery Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/889/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/889/fin@20220943"
}

def okmrahoituslaki : StatuteId := {
  sdkNumber := "1705", year := 2009
  finnishTitle := "Laki opetus- ja kulttuuritoimen rahoituksesta"
  englishTitle := "Act on the Financing of Educational and Cultural Provision"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/1705/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/1705/fin@20251371"
}

def ajoneuvolaki : StatuteId := {
  sdkNumber := "82", year := 2021
  finnishTitle := "Ajoneuvolaki"
  englishTitle := "Vehicles Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/82/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/82/fin@20261078"
}

def pysakoinninvalvontalaki : StatuteId := {
  sdkNumber := "727", year := 2011
  finnishTitle := "Laki pysäköinninvalvonnasta"
  englishTitle := "Act on Parking Enforcement"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/727/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/727/fin@20250555"
}

def ratalaki : StatuteId := {
  sdkNumber := "110", year := 2007
  finnishTitle := "Ratalaki"
  englishTitle := "Railways Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/110/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/110/fin@20250707"
}

def merenkulunymparistolaki : StatuteId := {
  sdkNumber := "1672", year := 2009
  finnishTitle := "Merenkulun ympäristönsuojelulaki"
  englishTitle := "Act on Environmental Protection in Maritime Transport"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/1672/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/1672/fin@20250706"
}

def alusturvallisuuslaki : StatuteId := {
  sdkNumber := "370", year := 1995
  finnishTitle := "Laki alusturvallisuuden valvonnasta"
  englishTitle := "Act on the Supervision of Ship Safety"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/370/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/370/fin@20241119"
}

def luotsauslaki : StatuteId := {
  sdkNumber := "561", year := 2023
  finnishTitle := "Luotsauslaki"
  englishTitle := "Pilotage Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/561/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/561/fin@20250478"
}

def avaruustoimintalaki : StatuteId := {
  sdkNumber := "63", year := 2018
  finnishTitle := "Laki avaruustoiminnasta"
  englishTitle := "Act on Space Activities"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/63/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/63/fin@20250475"
}

def satamaturvatoimilaki : StatuteId := {
  sdkNumber := "485", year := 2004
  finnishTitle := "Laki eräiden alusten ja niitä palvelevien satamien turvatoimista ja turvatoimien valvonnasta"
  englishTitle := "Act on Security Measures on Certain Ships and in Ports"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/485/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/485/fin@20250314"
}

def traficomlaki : StatuteId := {
  sdkNumber := "935", year := 2018
  finnishTitle := "Laki Liikenne- ja viestintävirastosta"
  englishTitle := "Act on the Finnish Transport and Communications Agency"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/935/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/935/fin@20251003"
}

def aluevalvontalaki : StatuteId := {
  sdkNumber := "755", year := 2000
  finnishTitle := "Aluevalvontalaki"
  englishTitle := "Territorial Surveillance Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/755/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/755/fin@20250085"
}

def kotoutumislaki : StatuteId := {
  sdkNumber := "681", year := 2023
  finnishTitle := "Laki kotoutumisen edistämisestä"
  englishTitle := "Act on the Promotion of Immigrant Integration"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/681/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/681/fin@20260706"
}

def vastaanottolaki : StatuteId := {
  sdkNumber := "746", year := 2011
  finnishTitle := "Laki kansainvälistä suojelua hakevan vastaanotosta sekä ihmiskaupan uhrin tunnistamisesta ja auttamisesta"
  englishTitle := "Act on the Reception of Persons Applying for International Protection"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/746/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/746/fin@20260982"
}

def saamelaiskarajalaki : StatuteId := {
  sdkNumber := "974", year := 1995
  finnishTitle := "Laki saamelaiskäräjistä"
  englishTitle := "Act on the Sámi Parliament"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/974/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/974/fin@20250414"
}

def saamenkielilaki : StatuteId := {
  sdkNumber := "1086", year := 2003
  finnishTitle := "Saamen kielilaki"
  englishTitle := "Sámi Language Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/1086/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/1086/fin@20251417"
}

def puolustusvoimalaki : StatuteId := {
  sdkNumber := "551", year := 2007
  finnishTitle := "Laki puolustusvoimista"
  englishTitle := "Act on the Defence Forces"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/551/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/551/fin@20260734"
}

def vapaaehtoinenmaanpuolustuslaki : StatuteId := {
  sdkNumber := "556", year := 2007
  finnishTitle := "Laki vapaaehtoisesta maanpuolustuksesta"
  englishTitle := "Act on Voluntary National Defence"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/556/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/556/fin@20251347"
}

def kriisinhallintalaki : StatuteId := {
  sdkNumber := "211", year := 2006
  finnishTitle := "Laki sotilaallisesta kriisinhallinnasta"
  englishTitle := "Act on Military Crisis Management"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/211/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/211/fin@20260584"
}

def kuntienvaltionosuuslaki : StatuteId := {
  sdkNumber := "618", year := 2021
  finnishTitle := "Laki kunnan peruspalvelujen valtionosuudesta"
  englishTitle := "Act on Central Government Transfers to Local Government for Basic Public Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/618/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/618/fin@20260712"
}

def hyvinvointialuerahoituslaki : StatuteId := {
  sdkNumber := "617", year := 2021
  finnishTitle := "Laki hyvinvointialueiden rahoituksesta"
  englishTitle := "Act on the Financing of Wellbeing Services Counties"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/617/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/617/fin@20260690"
}

def pelastustoimenjarjestamislaki : StatuteId := {
  sdkNumber := "613", year := 2021
  finnishTitle := "Laki pelastustoimen järjestämisestä"
  englishTitle := "Act on Organising Rescue Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/613/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/613/fin@20251425"
}

def eduskunnantyojarjestys : StatuteId := {
  sdkNumber := "40", year := 2000
  finnishTitle := "Eduskunnan työjärjestys"
  englishTitle := "Parliament's Rules of Procedure"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/40/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/40/fin@20230256"
}

def valtakunnanoikeuslaki : StatuteId := {
  sdkNumber := "196", year := 2000
  finnishTitle := "Laki valtakunnanoikeudesta ja ministerivastuuasioiden käsittelystä"
  englishTitle := "Act on the High Court of Impeachment"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/196/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/196/fin@20110814"
}

def eduskunnanvirkamieslaki : StatuteId := {
  sdkNumber := "1197", year := 2003
  finnishTitle := "Laki eduskunnan virkamiehistä"
  englishTitle := "Act on Parliamentary Civil Servants"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/1197/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/1197/fin@20250112"
}

def kansanedustajanpalkkiolaki : StatuteId := {
  sdkNumber := "328", year := 1947
  finnishTitle := "Laki edustajanpalkkiosta"
  englishTitle := "Act on Representatives' Remuneration"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1947/328/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1947/328/fin@20150480"
}

def ministeripalkkiolaki : StatuteId := {
  sdkNumber := "1096", year := 2006
  finnishTitle := "Laki valtioneuvoston jäsenille maksettavista palkkioista ja korvauksista"
  englishTitle := "Act on Ministerial Remuneration"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/1096/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1096/fin@20251066"
}

def presidentinpalkkiolaki : StatuteId := {
  sdkNumber := "1032", year := 1999
  finnishTitle := "Laki tasavallan presidentin palkkiosta"
  englishTitle := "Act on the Remuneration of the President of the Republic"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/1032/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/1032/fin@20060359"
}

def vaakunalaki : StatuteId := {
  sdkNumber := "381", year := 1978
  finnishTitle := "Laki Suomen vaakunasta"
  englishTitle := "Act on the Coat of Arms of Finland"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1978/381/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1978/381/fin@"
}

def kansanaanestyslaki : StatuteId := {
  sdkNumber := "571", year := 1987
  finnishTitle := "Laki menettelystä neuvoa-antavissa kansanäänestyksissä"
  englishTitle := "Act on Procedure in Consultative Referendums"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1987/571/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1987/571/fin@19980715"
}

def konsulipalvelulaki : StatuteId := {
  sdkNumber := "498", year := 1999
  finnishTitle := "Konsulipalvelulaki"
  englishTitle := "Consular Services Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1999/498/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/498/fin@20240003"
}

def saadoskokoelmalaki : StatuteId := {
  sdkNumber := "188", year := 2000
  finnishTitle := "Laki Suomen säädöskokoelmasta"
  englishTitle := "Act on the Statute Book of Finland"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/188/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/188/fin@20241033"
}

def yleverolaki : StatuteId := {
  sdkNumber := "484", year := 2012
  finnishTitle := "Laki yleisradioverosta"
  englishTitle := "Public Broadcasting Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2012/484/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/484/fin@20240920"
}

def vakuutusmaksuverolaki : StatuteId := {
  sdkNumber := "664", year := 1966
  finnishTitle := "Laki eräistä vakuutusmaksuista suoritettavasta verosta"
  englishTitle := "Insurance Premium Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1966/664/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1966/664/fin@20240463"
}

def tonnistoverolaki : StatuteId := {
  sdkNumber := "476", year := 2002
  finnishTitle := "Tonnistoverolaki"
  englishTitle := "Tonnage Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2002/476/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/476/fin@20260299"
}

def korkotulonlahdeverolaki : StatuteId := {
  sdkNumber := "1341", year := 1990
  finnishTitle := "Laki korkotulon lähdeverosta"
  englishTitle := "Act on Tax at Source on Interest Income"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1990/1341/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1990/1341/fin@20260988"
}

def konserniavustuslaki : StatuteId := {
  sdkNumber := "825", year := 1986
  finnishTitle := "Laki konserniavustuksesta verotuksessa"
  englishTitle := "Act on Group Contributions in Taxation"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1986/825/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1986/825/fin@20201190"
}

def valiyhteisolaki : StatuteId := {
  sdkNumber := "1217", year := 1994
  finnishTitle := "Laki ulkomaisten väliyhteisöjen osakkaiden verotuksesta"
  englishTitle := "Act on Taxation of Shareholders of Controlled Foreign Companies"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/1217/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/1217/fin@20231310"
}

def menetelmalaki : StatuteId := {
  sdkNumber := "1552", year := 1995
  finnishTitle := "Laki kansainvälisen kaksinkertaisen verotuksen poistamisesta"
  englishTitle := "Act on Elimination of International Double Taxation"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/1552/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/1552/fin@20261009"
}

def verohallintolaki : StatuteId := {
  sdkNumber := "503", year := 2010
  finnishTitle := "Laki Verohallinnosta"
  englishTitle := "Act on the Tax Administration"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/503/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/503/fin@20250385"
}

def veronumerolaki : StatuteId := {
  sdkNumber := "473", year := 2021
  finnishTitle := "Laki veronumerosta ja veronumerorekisteristä"
  englishTitle := "Act on the Tax Number and Tax Number Register"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/473/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/473/fin@"
}

def harmaantalouslaki : StatuteId := {
  sdkNumber := "1207", year := 2010
  finnishTitle := "Laki Harmaan talouden selvitysyksiköstä"
  englishTitle := "Act on the Grey Economy Information Unit"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/1207/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1207/fin@20260615"
}

def ytjlaki : StatuteId := {
  sdkNumber := "244", year := 2001
  finnishTitle := "Yritys- ja yhteisötietolaki"
  englishTitle := "Business Information Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/244/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/244/fin@20260935"
}

def eurooppaosuuskuntalaki : StatuteId := {
  sdkNumber := "906", year := 2006
  finnishTitle := "Eurooppaosuuskuntalaki"
  englishTitle := "European Cooperative Society Act (SCE)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/906/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/906/fin@20250539"
}

def tyosuhdekeksintolaki : StatuteId := {
  sdkNumber := "656", year := 1967
  finnishTitle := "Laki oikeudesta työntekijän tekemiin keksintöihin"
  englishTitle := "Act on the Right in Employee Inventions"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1967/656/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1967/656/fin@20180618"
}

def korkeakoulukeksintolaki : StatuteId := {
  sdkNumber := "369", year := 2006
  finnishTitle := "Laki oikeudesta korkeakouluissa tehtäviin keksintöihin"
  englishTitle := "Act on the Right in Inventions made at Higher Education Institutions"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/369/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/369/fin@20130103"
}

def piirimallilaki : StatuteId := {
  sdkNumber := "32", year := 1991
  finnishTitle := "Laki yksinoikeudesta integroidun piirin piirimalliin"
  englishTitle := "Act on the Exclusive Right in the Layout-Design of an Integrated Circuit"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1991/32/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1991/32/fin@20160722"
}

def yhteishallinnointilaki : StatuteId := {
  sdkNumber := "1494", year := 2016
  finnishTitle := "Laki tekijänoikeuden yhteishallinnoinnista"
  englishTitle := "Act on Collective Management of Copyright"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1494/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1494/fin@"
}

def kaupanvahvistajalaki : StatuteId := {
  sdkNumber := "573", year := 2009
  finnishTitle := "Laki kaupanvahvistajista"
  englishTitle := "Public Purchase Witnesses Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/573/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/573/fin@20251375"
}

def saastopankkilaki : StatuteId := {
  sdkNumber := "1502", year := 2001
  finnishTitle := "Säästöpankkilaki"
  englishTitle := "Savings Banks Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/1502/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/1502/fin@20260718"
}

def osuuspankkilaki : StatuteId := {
  sdkNumber := "423", year := 2013
  finnishTitle := "Laki osuuspankeista ja muista osuuskuntamuotoisista luottolaitoksista"
  englishTitle := "Act on Cooperative Banks"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/423/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/423/fin@20260717"
}

def liikepankkilaki : StatuteId := {
  sdkNumber := "1501", year := 2001
  finnishTitle := "Laki liikepankeista ja muista osakeyhtiömuotoisista luottolaitoksista"
  englishTitle := "Act on Commercial Banks"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/1501/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/1501/fin@20260716"
}

def huoltotaantoonpanolaki : StatuteId := {
  sdkNumber := "619", year := 1996
  finnishTitle := "Laki lapsen huoltoa ja tapaamisoikeutta koskevan päätöksen täytäntöönpanosta"
  englishTitle := "Act on Enforcement of Decisions on Child Custody and Right of Access"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1996/619/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/619/fin@20250423"
}

def kuolleeksijulistamislaki : StatuteId := {
  sdkNumber := "127", year := 2005
  finnishTitle := "Laki kuolleeksi julistamisesta"
  englishTitle := "Act on Declaration of Death"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/127/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/127/fin@20191138"
}

def maksutalletuslaki : StatuteId := {
  sdkNumber := "281", year := 1931
  finnishTitle := "Laki rahan, arvo-osuuksien, arvopaperien tai asiakirjain tallettamisesta velan maksuna tai vapautumiseksi muusta suoritusvelvollisuudesta"
  englishTitle := "Act on Deposit of Money, Securities or Documents in Payment of Debt"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1931/281/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1931/281/fin@20250556"
}

def noutamattajattolaki : StatuteId := {
  sdkNumber := "688", year := 1988
  finnishTitle := "Laki elinkeinonharjoittajan oikeudesta myydä noutamatta jätetty esine"
  englishTitle := "Act on a Trader's Right to Sell an Uncollected Item"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1988/688/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1988/688/fin@20040131"
}

def kuittilaki : StatuteId := {
  sdkNumber := "658", year := 2013
  finnishTitle := "Laki kuitintarjoamisvelvollisuudesta käteiskaupassa"
  englishTitle := "Act on the Obligation to Offer a Receipt in Cash Sales"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/658/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/658/fin@20250722"
}

def luotonantajarekisterilaki : StatuteId := {
  sdkNumber := "186", year := 2023
  finnishTitle := "Laki eräiden luotonantajien ja luotonvälittäjien rekisteröinnistä"
  englishTitle := "Act on Registration of Certain Credit Providers and Credit Intermediaries"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/186/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/186/fin@20260353"
}

def konkurssiasiamieslaki : StatuteId := {
  sdkNumber := "109", year := 1995
  finnishTitle := "Laki konkurssipesien hallinnon valvonnasta"
  englishTitle := "Act on Supervision of the Administration of Bankruptcy Estates"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/109/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/109/fin@20240551"
}

def haastemieslaki : StatuteId := {
  sdkNumber := "505", year := 1986
  finnishTitle := "Haastemieslaki"
  englishTitle := "Process Servers Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1986/505/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1986/505/fin@20260382"
}

def oikeusapupiirilaki : StatuteId := {
  sdkNumber := "477", year := 2016
  finnishTitle := "Laki valtion oikeusapu- ja edunvalvontapiireistä"
  englishTitle := "Act on State Legal Aid and Public Guardianship Districts"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/477/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/477/fin@20200850"
}

def oikeustulkkirekisterilaki : StatuteId := {
  sdkNumber := "1590", year := 2015
  finnishTitle := "Laki oikeustulkkirekisteristä"
  englishTitle := "Act on the Register of Legal Interpreters"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/1590/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/1590/fin@20170544"
}

def rikosuhrimaksulaki : StatuteId := {
  sdkNumber := "669", year := 2015
  finnishTitle := "Laki rikosuhrimaksusta"
  englishTitle := "Act on Victim Surcharge"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/669/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/669/fin@20250430"
}

def koppikorvauslaki : StatuteId := {
  sdkNumber := "422", year := 1974
  finnishTitle := "Laki syyttömästi vangitulle tai tuomitulle valtion varoista vapauden menetyksen johdosta maksettavasta korvauksesta"
  englishTitle := "Act on Compensation from State Funds for Arrest or Conviction of an Innocent Person"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1974/422/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1974/422/fin@20250557"
}

def rikostietosuojalaki : StatuteId := {
  sdkNumber := "1054", year := 2018
  finnishTitle := "Laki henkilötietojen käsittelystä rikosasioissa ja kansallisen turvallisuuden ylläpitämisen yhteydessä"
  englishTitle := "Act on the Processing of Personal Data in Criminal Matters"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/1054/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/1054/fin@20250337"
}

def poliisitietosuojalaki : StatuteId := {
  sdkNumber := "616", year := 2019
  finnishTitle := "Laki henkilötietojen käsittelystä poliisitoimessa"
  englishTitle := "Act on the Processing of Personal Data by the Police"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/616/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/616/fin@20261065"
}

def rajatietosuojalaki : StatuteId := {
  sdkNumber := "639", year := 2019
  finnishTitle := "Laki henkilötietojen käsittelystä Rajavartiolaitoksessa"
  englishTitle := "Act on the Processing of Personal Data by the Border Guard"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/639/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/639/fin@20261066"
}

def tullitietosuojalaki : StatuteId := {
  sdkNumber := "650", year := 2019
  finnishTitle := "Laki henkilötietojen käsittelystä Tullissa"
  englishTitle := "Act on the Processing of Personal Data by Customs"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/650/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/650/fin@20261067"
}

def tullirikostorjuntalaki : StatuteId := {
  sdkNumber := "623", year := 2015
  finnishTitle := "Laki rikostorjunnasta Tullissa"
  englishTitle := "Act on Crime Prevention by Customs"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/623/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/623/fin@20260731"
}

def rajarikostorjuntalaki : StatuteId := {
  sdkNumber := "108", year := 2018
  finnishTitle := "Laki rikostorjunnasta Rajavartiolaitoksessa"
  englishTitle := "Act on Crime Prevention by the Border Guard"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2018/108/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/108/fin@20260979"
}

def tiedusteluvalvontalaki : StatuteId := {
  sdkNumber := "121", year := 2019
  finnishTitle := "Laki tiedustelutoiminnan valvonnasta"
  englishTitle := "Act on Oversight of Intelligence Gathering"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/121/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/121/fin@20250096"
}

def pakotelaki : StatuteId := {
  sdkNumber := "659", year := 1967
  finnishTitle := "Laki eräiden Suomelle Yhdistyneiden Kansakuntien ja Euroopan unionin jäsenenä kuuluvien velvoitusten täyttämisestä"
  englishTitle := "Act on Enforcement of Certain Obligations of Finland as a Member of the UN and EU"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1967/659/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1967/659/fin@20250182"
}

def tyoelakemuutoksenhakulaki : StatuteId := {
  sdkNumber := "677", year := 2005
  finnishTitle := "Laki työeläkeasioiden muutoksenhakulautakunnasta"
  englishTitle := "Act on the Pension Appeal Board"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/677/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/677/fin@20230508"
}

def sosiaaliturvamuutoksenhakulaki : StatuteId := {
  sdkNumber := "1299", year := 2006
  finnishTitle := "Laki sosiaaliturva-asioiden muutoksenhakulautakunnasta"
  englishTitle := "Act on the Social Security Appeal Board"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2006/1299/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1299/fin@20251152"
}

def tapaturmamuutoksenhakulaki : StatuteId := {
  sdkNumber := "1316", year := 2010
  finnishTitle := "Laki tapaturma-asioiden muutoksenhakulautakunnasta"
  englishTitle := "Act on the Accident Appeal Board"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/1316/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1316/fin@20230510"
}

def tyovoimapalvelulaki : StatuteId := {
  sdkNumber := "380", year := 2023
  finnishTitle := "Laki työvoimapalveluiden järjestämisestä"
  englishTitle := "Act on Organising Employment Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/380/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/380/fin@20260887"
}

def hallintoedustuslaki : StatuteId := {
  sdkNumber := "725", year := 1990
  finnishTitle := "Laki henkilöstön edustuksesta yritysten hallinnossa"
  englishTitle := "Act on Personnel Representation in the Administration of Undertakings"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1990/725/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1990/725/fin@20180614"
}

def valtionytlaki : StatuteId := {
  sdkNumber := "1233", year := 2013
  finnishTitle := "Laki yhteistoiminnasta valtion virastoissa ja laitoksissa"
  englishTitle := "Act on Co-operation within Government Agencies and Institutions"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/1233/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/1233/fin@20230409"
}

def kunnan_ytlaki : StatuteId := {
  sdkNumber := "449", year := 2007
  finnishTitle := "Laki työnantajan ja henkilöstön välisestä yhteistoiminnasta kunnassa ja hyvinvointialueella"
  englishTitle := "Act on Co-operation between Employer and Employees in Municipalities and Wellbeing Counties"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/449/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/449/fin@20230408"
}

def myel_tapaturmalaki : StatuteId := {
  sdkNumber := "873", year := 2015
  finnishTitle := "Maatalousyrittäjän työtapaturma- ja ammattitautilaki"
  englishTitle := "Farmers' Occupational Accidents and Diseases Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/873/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/873/fin@20260893"
}

def urheilijanturvalaki : StatuteId := {
  sdkNumber := "276", year := 2009
  finnishTitle := "Laki urheilijan tapaturma- ja eläketurvasta"
  englishTitle := "Act on Accident and Pension Coverage for Athletes"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/276/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/276/fin@20260594"
}

def merimiesvuosilomalaki : StatuteId := {
  sdkNumber := "433", year := 1984
  finnishTitle := "Merimiesten vuosilomalaki"
  englishTitle := "Seafarers' Annual Holidays Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1984/433/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1984/433/fin@20240947"
}

def sotejarjestamislaki : StatuteId := {
  sdkNumber := "612", year := 2021
  finnishTitle := "Laki sosiaali- ja terveydenhuollon järjestämisestä"
  englishTitle := "Act on Organising Healthcare and Social Welfare Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/612/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/612/fin@20251424"
}

def sotevalvontalaki : StatuteId := {
  sdkNumber := "741", year := 2023
  finnishTitle := "Laki sosiaali- ja terveydenhuollon valvonnasta"
  englishTitle := "Act on Supervision of Social Welfare and Healthcare"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2023/741/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/741/fin@20260525"
}

def laakemaarayslaki : StatuteId := {
  sdkNumber := "61", year := 2007
  finnishTitle := "Laki sähköisestä lääkemääräyksestä"
  englishTitle := "Act on Electronic Prescriptions"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/61/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/61/fin@20251428"
}

def laakinnallinenlaitelaki : StatuteId := {
  sdkNumber := "719", year := 2021
  finnishTitle := "Laki lääkinnällisistä laitteista"
  englishTitle := "Medical Devices Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2021/719/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/719/fin@20251161"
}

def rajatylittavaterveyslaki : StatuteId := {
  sdkNumber := "1201", year := 2013
  finnishTitle := "Laki rajat ylittävästä terveydenhuollosta"
  englishTitle := "Act on Cross-Border Health Care"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/1201/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/1201/fin@20251109"
}

def veripalvelulaki : StatuteId := {
  sdkNumber := "197", year := 2005
  finnishTitle := "Veripalvelulaki"
  englishTitle := "Blood Service Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/197/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/197/fin@20220543"
}

def aitiysavustuslaki : StatuteId := {
  sdkNumber := "477", year := 1993
  finnishTitle := "Äitiysavustuslaki"
  englishTitle := "Maternity Grant Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/477/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/477/fin@20260634"
}

def asumisperusteinenlaki : StatuteId := {
  sdkNumber := "16", year := 2019
  finnishTitle := "Laki asumisperusteisesta sosiaaliturvasta rajat ylittävissä tilanteissa"
  englishTitle := "Act on Residence-Based Social Security in Cross-Border Cases"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/16/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/16/fin@20260066"
}

def sosiaalinenluototuslaki : StatuteId := {
  sdkNumber := "1133", year := 2002
  finnishTitle := "Laki sosiaalisesta luototuksesta"
  englishTitle := "Act on Social Lending"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2002/1133/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/1133/fin@20220956"
}

def perhehoitolaki : StatuteId := {
  sdkNumber := "263", year := 2015
  finnishTitle := "Perhehoitolaki"
  englishTitle := "Family Care Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/263/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/263/fin@20251393"
}

def koulumatkatukilaki : StatuteId := {
  sdkNumber := "48", year := 1997
  finnishTitle := "Koulumatkatukilaki"
  englishTitle := "School Transport Subsidy Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1997/48/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1997/48/fin@20251155"
}

def tutkintoviitekehyslaki : StatuteId := {
  sdkNumber := "93", year := 2017
  finnishTitle := "Laki tutkintojen ja muiden osaamiskokonaisuuksien viitekehyksestä"
  englishTitle := "Act on the National Framework for Qualifications"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/93/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/93/fin@20201230"
}

def ulkomaantutkintolaki : StatuteId := {
  sdkNumber := "1385", year := 2015
  finnishTitle := "Laki ulkomailla suoritettujen korkeakouluopintojen tuottamasta virkakelpoisuudesta"
  englishTitle := "Act on Eligibility for Public Posts Provided by Foreign Higher Education"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/1385/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/1385/fin@20211148"
}

def ammattipatevyyslaki : StatuteId := {
  sdkNumber := "1384", year := 2015
  finnishTitle := "Laki ammattipätevyyden tunnustamisesta"
  englishTitle := "Act on Recognition of Professional Qualifications"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/1384/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/1384/fin@20261102"
}

def opintorekisterilaki : StatuteId := {
  sdkNumber := "884", year := 2017
  finnishTitle := "Laki valtakunnallisista opinto-, koulutus- ja tutkintorekistereistä"
  englishTitle := "Act on National Registers of Education Records"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2017/884/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/884/fin@20260710"
}

def ythslaki : StatuteId := {
  sdkNumber := "695", year := 2019
  finnishTitle := "Laki korkeakouluopiskelijoiden opiskeluterveydenhuollosta"
  englishTitle := "Act on Healthcare for Students in Higher Education (FSHS)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/695/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/695/fin@20250752"
}

def vapaakappalelaki : StatuteId := {
  sdkNumber := "1433", year := 2007
  finnishTitle := "Laki kulttuuriaineistojen tallettamisesta ja säilyttämisestä"
  englishTitle := "Act on Collecting and Preserving Cultural Materials"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/1433/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1433/fin@20250608"
}

def kavilaki : StatuteId := {
  sdkNumber := "1434", year := 2007
  finnishTitle := "Laki Kansallisesta audiovisuaalisesta instituutista"
  englishTitle := "Act on the National Audiovisual Institute"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/1434/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1434/fin@20130671"
}

def auktorisoitukaantajalaki : StatuteId := {
  sdkNumber := "1231", year := 2007
  finnishTitle := "Laki auktorisoiduista kääntäjistä"
  englishTitle := "Act on Authorised Translators"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/1231/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1231/fin@20150961"
}

def ykilaki : StatuteId := {
  sdkNumber := "964", year := 2004
  finnishTitle := "Laki yleisistä kielitutkinnoista"
  englishTitle := "Act on National Certificates of Language Proficiency (YKI)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/964/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/964/fin@20251106"
}

def korkotukilaki : StatuteId := {
  sdkNumber := "604", year := 2001
  finnishTitle := "Laki vuokra-asuntolainojen ja asumisoikeustalolainojen korkotuesta"
  englishTitle := "Act on Interest Subsidy for Rental Housing Loans and Right-of-Occupancy Loans"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/604/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/604/fin@20260009"
}

def aravarajoituslaki : StatuteId := {
  sdkNumber := "1190", year := 1993
  finnishTitle := "Aravarajoituslaki"
  englishTitle := "Act on Restrictions on the Use, Assignment and Redemption of Arava Rental Dwellings"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/1190/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/1190/fin@20251486"
}

def kiinteistorekisterilaki : StatuteId := {
  sdkNumber := "392", year := 1985
  finnishTitle := "Kiinteistörekisterilaki"
  englishTitle := "Real Estate Register Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1985/392/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1985/392/fin@20230762"
}

def kiinteistotoimitusmaksulaki : StatuteId := {
  sdkNumber := "558", year := 1995
  finnishTitle := "Laki kiinteistötoimitusmaksusta"
  englishTitle := "Act on Cadastral Survey Fees"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/558/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/558/fin@20210996"
}

def ulkomaalaiskiinteistolaki : StatuteId := {
  sdkNumber := "470", year := 2019
  finnishTitle := "Laki eräiden kiinteistönhankintojen luvanvaraisuudesta"
  englishTitle := "Act on Transfers of Real Estate Requiring Special Permission"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/470/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/470/fin@20250328"
}

def valtionetuostolaki : StatuteId := {
  sdkNumber := "469", year := 2019
  finnishTitle := "Laki valtion etuosto-oikeudesta eräillä alueilla"
  englishTitle := "Act on the State's Right of Pre-emption in Certain Areas"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/469/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/469/fin@20221099"
}

def etuostolaki : StatuteId := {
  sdkNumber := "608", year := 1977
  finnishTitle := "Etuostolaki"
  englishTitle := "Pre-emption Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1977/608/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1977/608/fin@20230808"
}

def rakennustuotelaki : StatuteId := {
  sdkNumber := "954", year := 2012
  finnishTitle := "Laki eräiden rakennustuotteiden tuotehyväksynnästä"
  englishTitle := "Act on the Type Approval of Certain Construction Products"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2012/954/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/954/fin@20260788"
}

def latauspistelaki : StatuteId := {
  sdkNumber := "733", year := 2020
  finnishTitle := "Laki rakennusten varustamisesta sähköajoneuvojen latauspisteillä ja latauspistevalmiuksilla sekä automaatio- ja ohjausjärjestelmillä"
  englishTitle := "Act on Equipping Buildings with Electric Vehicle Charging Points"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2020/733/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/733/fin@20240476"
}

def hissiturvallisuuslaki : StatuteId := {
  sdkNumber := "1134", year := 2016
  finnishTitle := "Hissiturvallisuuslaki"
  englishTitle := "Lift Safety Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1134/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1134/fin@20250194"
}

def maastoliikennelaki : StatuteId := {
  sdkNumber := "1710", year := 1995
  finnishTitle := "Maastoliikennelaki"
  englishTitle := "Off-Road Traffic Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/1710/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/1710/fin@20250804"
}

def kolttalaki : StatuteId := {
  sdkNumber := "253", year := 1995
  finnishTitle := "Kolttalaki"
  englishTitle := "Skolt Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1995/253/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/253/fin@20250635"
}

def metsatuholaki : StatuteId := {
  sdkNumber := "1087", year := 2013
  finnishTitle := "Laki metsätuhojen torjunnasta"
  englishTitle := "Act on the Prevention of Forest Damages"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/1087/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/1087/fin@20240912"
}

def metsanhoitoyhdistyslaki : StatuteId := {
  sdkNumber := "534", year := 1998
  finnishTitle := "Laki metsänhoitoyhdistyksistä"
  englishTitle := "Forest Management Associations Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1998/534/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/534/fin@20190090"
}

def yhteismetsalaki : StatuteId := {
  sdkNumber := "109", year := 2003
  finnishTitle := "Yhteismetsälaki"
  englishTitle := "Act on Jointly Owned Forests"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2003/109/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/109/fin@20250696"
}

def metsakeskuslaki : StatuteId := {
  sdkNumber := "418", year := 2011
  finnishTitle := "Laki Suomen metsäkeskuksesta"
  englishTitle := "Act on the Finnish Forest Centre"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/418/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/418/fin@20250673"
}

def metsahallituslaki : StatuteId := {
  sdkNumber := "234", year := 2016
  finnishTitle := "Laki Metsähallituksesta"
  englishTitle := "Act on Metsähallitus"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/234/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/234/fin@20261187"
}

def riistahallintolaki : StatuteId := {
  sdkNumber := "158", year := 2011
  finnishTitle := "Riistahallintolaki"
  englishTitle := "Wildlife Administration Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/158/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/158/fin@20250690"
}

def vieraslajilaki : StatuteId := {
  sdkNumber := "1709", year := 2015
  finnishTitle := "Laki vieraslajeista aiheutuvien riskien hallinnasta"
  englishTitle := "Act on Managing the Risk Caused by Invasive Alien Species"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/1709/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/1709/fin@20250680"
}

def tulvariskilaki : StatuteId := {
  sdkNumber := "620", year := 2010
  finnishTitle := "Laki tulvariskien hallinnasta"
  englishTitle := "Flood Risk Management Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2010/620/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/620/fin@20250676"
}

def alusrekisterilaki : StatuteId := {
  sdkNumber := "512", year := 1993
  finnishTitle := "Alusrekisterilaki"
  englishTitle := "Ship Register Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1993/512/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/512/fin@20260644"
}

def alustekninenturvalaki : StatuteId := {
  sdkNumber := "1686", year := 2009
  finnishTitle := "Laki aluksen teknisestä turvallisuudesta ja turvallisesta käytöstä"
  englishTitle := "Act on the Technical Safety and Safe Operation of Ships"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/1686/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/1686/fin@20241117"
}

def laivavaki_laki : StatuteId := {
  sdkNumber := "1687", year := 2009
  finnishTitle := "Laki laivaväestä ja aluksen turvallisuusjohtamisesta"
  englishTitle := "Act on Ships' Crews and the Safety Management of Ships"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/1687/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/1687/fin@20230156"
}

def meriliikennetukilaki : StatuteId := {
  sdkNumber := "1277", year := 2007
  finnishTitle := "Laki meriliikenteessä käytettävien alusten kilpailukyvyn parantamisesta"
  englishTitle := "Act on Improving the Competitiveness of Ships Used for Sea Transport"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/1277/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1277/fin@20211357"
}

def alusliikennepalvelulaki : StatuteId := {
  sdkNumber := "623", year := 2005
  finnishTitle := "Alusliikennepalvelulaki"
  englishTitle := "Vessel Traffic Service Act (VTS)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/623/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/623/fin@20250482"
}

def pnrlaki : StatuteId := {
  sdkNumber := "657", year := 2019
  finnishTitle := "Laki lentoliikenteen matkustajarekisteritietojen käytöstä terrorismirikosten ja vakavan rikollisuuden torjunnassa"
  englishTitle := "Act on the Use of Air Passenger Name Record Data"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/657/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/657/fin@20260424"
}

def lentoasemaverkkolaki : StatuteId := {
  sdkNumber := "210", year := 2011
  finnishTitle := "Laki lentoasemaverkosta ja -maksuista"
  englishTitle := "Act on the Airport Network and Airport Charges"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/210/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/210/fin@20240494"
}

def ajoneuvonsiirtolaki : StatuteId := {
  sdkNumber := "1508", year := 2019
  finnishTitle := "Laki ajoneuvojen siirtämisestä"
  englishTitle := "Act on the Removal of Vehicles"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2019/1508/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/1508/fin@20250699"
}

def kadunkunnossapitolaki : StatuteId := {
  sdkNumber := "669", year := 1978
  finnishTitle := "Laki kadun ja eräiden yleisten alueiden kunnossa- ja puhtaanapidosta"
  englishTitle := "Act on the Maintenance and Sanitation of Streets and Certain Public Areas"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1978/669/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1978/669/fin@20250800"
}

def tarkastusmaksulaki : StatuteId := {
  sdkNumber := "469", year := 1979
  finnishTitle := "Laki joukkoliikenteen tarkastusmaksusta"
  englishTitle := "Act on Penalty Fares in Public Transport"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1979/469/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1979/469/fin@20190622"
}

def tilastolaki : StatuteId := {
  sdkNumber := "280", year := 2004
  finnishTitle := "Tilastolaki"
  englishTitle := "Statistics Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/280/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/280/fin@20230146"
}

def yhteispalvelulaki : StatuteId := {
  sdkNumber := "223", year := 2007
  finnishTitle := "Laki julkisen hallinnon yhteispalvelusta"
  englishTitle := "Act on Joint Service in Public Administration"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2007/223/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/223/fin@20251356"
}

def tuvelaki : StatuteId := {
  sdkNumber := "10", year := 2015
  finnishTitle := "Laki julkisen hallinnon turvallisuusverkkotoiminnasta"
  englishTitle := "Act on Public Administration Security Network Operations"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2015/10/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/10/fin@20240259"
}

def suomifilaki : StatuteId := {
  sdkNumber := "571", year := 2016
  finnishTitle := "Laki hallinnon yhteisistä sähköisen asioinnin tukipalveluista"
  englishTitle := "Act on Common e-Service Support Services for Public Administration"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/571/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/571/fin@20260814"
}

def sovalaki : StatuteId := {
  sdkNumber := "200", year := 2005
  finnishTitle := "Laki viranomaisten suunnitelmien ja ohjelmien ympäristövaikutusten arvioinnista"
  englishTitle := "Act on the Assessment of the Effects of Certain Plans and Programmes on the Environment"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/200/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/200/fin@20240901"
}

def kyberturvallisuuslaki : StatuteId := {
  sdkNumber := "124", year := 2025
  finnishTitle := "Kyberturvallisuuslaki"
  englishTitle := "Cybersecurity Act (NIS2)"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2025/124/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2025/124/fin@20261115"
}

def valtorilaki : StatuteId := {
  sdkNumber := "1226", year := 2013
  finnishTitle := "Laki valtion yhteisten tieto- ja viestintäteknisten palvelujen järjestämisestä"
  englishTitle := "Act on the Provision of Shared Government ICT Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/1226/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/1226/fin@20200113"
}

def paikkatietolaki : StatuteId := {
  sdkNumber := "421", year := 2009
  finnishTitle := "Laki paikkatietoinfrastruktuurista"
  englishTitle := "Act on Spatial Data Infrastructure"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2009/421/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/421/fin@20151502"
}

def akkreditointilaki : StatuteId := {
  sdkNumber := "920", year := 2005
  finnishTitle := "Laki vaatimustenmukaisuuden arviointipalvelujen pätevyyden toteamisesta"
  englishTitle := "Act on Verification of Competence of Conformity Assessment Services"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2005/920/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/920/fin@20240362"
}

def puolustushankintalaki : StatuteId := {
  sdkNumber := "1531", year := 2011
  finnishTitle := "Laki julkisista puolustus- ja turvallisuushankinnoista"
  englishTitle := "Act on Public Defence and Security Contracts"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2011/1531/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/1531/fin@20260800"
}

def kaksikayttovientilaki : StatuteId := {
  sdkNumber := "500", year := 2024
  finnishTitle := "Laki kaksikäyttötuotteiden vientivalvonnasta"
  englishTitle := "Act on the Control of Exports of Dual-Use Items"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2024/500/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2024/500/fin@"
}

def puolustustarvikevientilaki : StatuteId := {
  sdkNumber := "282", year := 2012
  finnishTitle := "Laki puolustustarvikkeiden viennistä"
  englishTitle := "Act on the Export of Defence Materiel"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2012/282/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/282/fin@20250087"
}

def huoltovarmuuslaki : StatuteId := {
  sdkNumber := "1390", year := 1992
  finnishTitle := "Laki huoltovarmuuden turvaamisesta"
  englishTitle := "Act on the Measures Necessary to Secure Security of Supply"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/1390/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/1390/fin@20240768"
}

def velvoitevarastointilaki : StatuteId := {
  sdkNumber := "1070", year := 1994
  finnishTitle := "Laki tuontipolttoaineiden velvoitevarastoinnista"
  englishTitle := "Act on Compulsory Stockholding of Imported Fuels"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1994/1070/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/1070/fin@20260205"
}

def laakevarastointilaki : StatuteId := {
  sdkNumber := "979", year := 2008
  finnishTitle := "Laki lääkkeiden velvoitevarastoinnista"
  englishTitle := "Act on Mandatory Reserve Supplies of Medicines"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2008/979/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/979/fin@20200554"
}

def biopolttoainelaki : StatuteId := {
  sdkNumber := "393", year := 2013
  finnishTitle := "Laki eräiden polttoaineiden kestävyyskriteereistä"
  englishTitle := "Act on Biofuels, Bioliquids and Biomass Fuels"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2013/393/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/393/fin@20260549"
}

def jalometallilaki : StatuteId := {
  sdkNumber := "1029", year := 2000
  finnishTitle := "Laki jalometallituotteista"
  englishTitle := "Act on Articles of Precious Metals"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2000/1029/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/1029/fin@20260303"
}

def painelaitelaki : StatuteId := {
  sdkNumber := "1144", year := 2016
  finnishTitle := "Painelaitelaki"
  englishTitle := "Pressure Equipment Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2016/1144/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1144/fin@20260779"
}

def turvallisuusselvityslaki : StatuteId := {
  sdkNumber := "726", year := 2014
  finnishTitle := "Turvallisuusselvityslaki"
  englishTitle := "Security Clearance Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2014/726/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/726/fin@20260951"
}

def siviilikriisinhallintalaki : StatuteId := {
  sdkNumber := "1287", year := 2004
  finnishTitle := "Laki siviilihenkilöiden osallistumisesta kriisinhallintaan"
  englishTitle := "Act on the Participation of Civilian Personnel in Crisis Management"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2004/1287/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/1287/fin@20221313"
}

def korkolaki : StatuteId := {
  sdkNumber := "633", year := 1982
  finnishTitle := "Korkolaki"
  englishTitle := "Interest Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1982/633/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1982/633/fin@20200576"
}

def perintokaari : StatuteId := {
  sdkNumber := "40", year := 1965
  finnishTitle := "Perintökaari"
  englishTitle := "Code of Inheritance"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1965/40/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1965/40/fin@20250983"
}

def tyosopimuslaki : StatuteId := {
  sdkNumber := "55", year := 2001
  finnishTitle := "Työsopimuslaki"
  englishTitle := "Employment Contracts Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2001/55/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/55/fin@20260412"
}

def rikoslaki : StatuteId := {
  sdkNumber := "39", year := 1889
  finnishTitle := "Rikoslaki"
  englishTitle := "Criminal Code of Finland"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1889/39/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1889/39-001/fin@20261070"
}

def paivasakkoasetus : StatuteId := {
  sdkNumber := "609", year := 1999
  finnishTitle := "Asetus päiväsakon rahamäärästä"
  englishTitle := "Government Decree on the Calculation of Day-Fines"
  rank := .governmentDecree
  eliUri := "http://data.finlex.fi/eli/sd/1999/609/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/609/fin@20210865"
}

def tuloverolaki : StatuteId := {
  sdkNumber := "1535", year := 1992
  finnishTitle := "Tuloverolaki"
  englishTitle := "Income Tax Act"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/1992/1535/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/1535/fin@20261195"
}

def tuloveroasteikko2026 : StatuteId := {
  sdkNumber := "1140", year := 2025
  finnishTitle := "Laki vuoden 2026 tuloveroasteikosta"
  englishTitle := "Act on the Income Tax Scale for 2026"
  rank := .actOfParliament
  eliUri := "http://data.finlex.fi/eli/sd/2025/1140/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2025/1140/fin@"
}

def ilmoittajansuojelulaki : StatuteId := {
  sdkNumber := "1171", year := 2022
  finnishTitle := "Laki Euroopan unionin ja kansallisen oikeuden rikkomisesta ilmoittavien henkilöiden suojelusta"
  englishTitle := "Act on the Protection of Persons Reporting Breaches of EU and National Law"
  eliUri := "http://data.finlex.fi/eli/sd/2022/1171/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/1171/fin@20250181"
  rank := .actOfParliament
}

def avoimuusrekisterilaki : StatuteId := {
  sdkNumber := "430", year := 2023
  finnishTitle := "Avoimuusrekisterilaki"
  englishTitle := "Transparency Register Act"
  eliUri := "http://data.finlex.fi/eli/sd/2023/430/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/430/fin@"
  rank := .actOfParliament
}

def laillisuusvalvontajakolaki : StatuteId := {
  sdkNumber := "330", year := 2022
  finnishTitle := "Laki valtioneuvoston oikeuskanslerin ja eduskunnan oikeusasiamiehen tehtävien jaosta"
  englishTitle := "Act on Division of Duties between Chancellor of Justice and Ombudsman"
  eliUri := "http://data.finlex.fi/eli/sd/2022/330/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/330/fin@"
  rank := .actOfParliament
}

def ulkoasiainhallintolaki : StatuteId := {
  sdkNumber := "204", year := 2000
  finnishTitle := "Ulkoasiainhallintolaki"
  englishTitle := "Foreign Service Act"
  eliUri := "http://data.finlex.fi/eli/sd/2000/204/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/204/fin@20150258"
  rank := .actOfParliament
}

def kunnallinenkansanaanestyslaki : StatuteId := {
  sdkNumber := "656", year := 1990
  finnishTitle := "Laki hyvinvointialueilla ja kunnissa toimitettavissa neuvoa-antavissa kansanäänestyksissä noudatettavasta menettelystä"
  englishTitle := "Act on Procedure in Consultative Municipal Referendums"
  eliUri := "http://data.finlex.fi/eli/sd/1990/656/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1990/656/fin@20260821"
  rank := .actOfParliament
}

def valtionlainanantolaki : StatuteId := {
  sdkNumber := "449", year := 1988
  finnishTitle := "Laki valtion lainanannosta sekä valtiontakauksesta ja valtiontakuusta"
  englishTitle := "Act on State Lending and State Guarantees"
  eliUri := "http://data.finlex.fi/eli/sd/1988/449/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1988/449/fin@20260997"
  rank := .actOfParliament
}

def valtionyhtioomistuslaki : StatuteId := {
  sdkNumber := "1368", year := 2007
  finnishTitle := "Laki valtion yhtiöomistuksesta ja omistajaohjauksesta"
  englishTitle := "State Shareholdings and Ownership Steering Act"
  eliUri := "http://data.finlex.fi/eli/sd/2007/1368/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1368/fin@20161315"
  rank := .actOfParliament
}

def valtiokonttorilaki : StatuteId := {
  sdkNumber := "305", year := 1991
  finnishTitle := "Laki Valtiokonttorista"
  englishTitle := "Act on the State Treasury"
  eliUri := "http://data.finlex.fi/eli/sd/1991/305/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1991/305/fin@20261189"
  rank := .actOfParliament
}

def upilaki : StatuteId := {
  sdkNumber := "544", year := 2006
  finnishTitle := "Laki kansainvälisten suhteiden ja Euroopan unionin asioiden tutkimuslaitoksesta"
  englishTitle := "Act on the Finnish Institute of International Affairs"
  eliUri := "http://data.finlex.fi/eli/sd/2006/544/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/544/fin@"
  rank := .actOfParliament
}

def valtionkiinteistovarallisuuslaki : StatuteId := {
  sdkNumber := "973", year := 2002
  finnishTitle := "Laki oikeudesta luovuttaa valtion kiinteistövarallisuutta"
  englishTitle := "Act on the Right to Assign State Real Estate Assets"
  eliUri := "http://data.finlex.fi/eli/sd/2002/973/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/973/fin@20260996"
  rank := .actOfParliament
}

def avainhenkilolaki : StatuteId := {
  sdkNumber := "1551", year := 1995
  finnishTitle := "Laki ulkomailta tulevan palkansaajan lähdeverosta"
  englishTitle := "Act on Tax at Source for Foreign Key Employees"
  eliUri := "http://data.finlex.fi/eli/sd/1995/1551/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/1551/fin@20261001"
  rank := .actOfParliament
}

def juomapakkausverolaki : StatuteId := {
  sdkNumber := "1037", year := 2004
  finnishTitle := "Laki eräiden juomapakkausten valmisteverosta"
  englishTitle := "Act on Excise Duty on Certain Beverage Containers"
  eliUri := "http://data.finlex.fi/eli/sd/2004/1037/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/1037/fin@20251467"
  rank := .actOfParliament
}

def vahimmaisverolaki : StatuteId := {
  sdkNumber := "1308", year := 2023
  finnishTitle := "Laki suurten konsernien vähimmäisverosta"
  englishTitle := "Act on Minimum Tax for Large Multinational and Domestic Groups (Pillar Two)"
  eliUri := "http://data.finlex.fi/eli/sd/2023/1308/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/1308/fin@20260187"
  rank := .actOfParliament
}

def tulotietojarjestelmalaki : StatuteId := {
  sdkNumber := "53", year := 2018
  finnishTitle := "Laki tulotietojärjestelmästä"
  englishTitle := "Act on the Incomes Information System"
  eliUri := "http://data.finlex.fi/eli/sd/2018/53/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/53/fin@20261190"
  rank := .actOfParliament
}

def arvostamislaki : StatuteId := {
  sdkNumber := "1142", year := 2005
  finnishTitle := "Laki varojen arvostamisesta verotuksessa"
  englishTitle := "Act on Valuation of Assets in Taxation"
  eliUri := "http://data.finlex.fi/eli/sd/2005/1142/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/1142/fin@20260725"
  rank := .actOfParliament
}

def apteekkiverolaki : StatuteId := {
  sdkNumber := "770", year := 2016
  finnishTitle := "Apteekkiverolaki"
  englishTitle := "Pharmacy Tax Act"
  eliUri := "http://data.finlex.fi/eli/sd/2016/770/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/770/fin@20251427"
  rank := .actOfParliament
}

def konsernivahennyslaki : StatuteId := {
  sdkNumber := "1198", year := 2020
  finnishTitle := "Laki Euroopan talousalueella sijaitsevan tytäryhtiön lopullisen tappion konsernivähennyksestä"
  englishTitle := "Act on Group Deduction for Final Losses of EEA Subsidiaries"
  eliUri := "http://data.finlex.fi/eli/sd/2020/1198/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/1198/fin@20211145"
  rank := .actOfParliament
}

def raportoitavatjarjestelytlaki : StatuteId := {
  sdkNumber := "1559", year := 2019
  finnishTitle := "Laki raportoitavista järjestelyistä verotuksen alalla"
  englishTitle := "Act on Reportable Cross-Border Tax Arrangements (DAC6)"
  eliUri := "http://data.finlex.fi/eli/sd/2019/1559/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/1559/fin@20251045"
  rank := .actOfParliament
}

def maatalousenergiaveropalautuslaki : StatuteId := {
  sdkNumber := "603", year := 2006
  finnishTitle := "Laki maataloudessa käytettyjen eräiden energiatuotteiden valmisteveron palautuksesta"
  englishTitle := "Act on Refund of Excise Duty on Certain Energy Products Used in Agriculture"
  eliUri := "http://data.finlex.fi/eli/sd/2006/603/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/603/fin@20260701"
  rank := .actOfParliament
}

def osakesaastotililaki : StatuteId := {
  sdkNumber := "680", year := 2019
  finnishTitle := "Laki osakesäästötilistä"
  englishTitle := "Act on Equity Savings Accounts"
  eliUri := "http://data.finlex.fi/eli/sd/2019/680/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/680/fin@20231181"
  rank := .actOfParliament
}

def yritysostoseurantalaki : StatuteId := {
  sdkNumber := "172", year := 2012
  finnishTitle := "Laki ulkomaalaisten yritysostojen seurannasta"
  englishTitle := "Act on the Screening of Foreign Corporate Acquisitions"
  eliUri := "http://data.finlex.fi/eli/sd/2012/172/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/172/fin@20200682"
  rank := .actOfParliament
}

def kiinteistorahastolaki : StatuteId := {
  sdkNumber := "1173", year := 1997
  finnishTitle := "Kiinteistörahastolaki"
  englishTitle := "Real Estate Funds Act"
  eliUri := "http://data.finlex.fi/eli/sd/1997/1173/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1997/1173/fin@20230600"
  rank := .actOfParliament
}

def vakuutusyhdistyslaki : StatuteId := {
  sdkNumber := "1250", year := 1987
  finnishTitle := "Vakuutusyhdistyslaki"
  englishTitle := "Insurance Associations Act"
  eliUri := "http://data.finlex.fi/eli/sd/1987/1250/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1987/1250/fin@20230604"
  rank := .actOfParliament
}

def ulkomaisenvakuutusyhtionlaki : StatuteId := {
  sdkNumber := "398", year := 1995
  finnishTitle := "Laki ulkomaisista vakuutusyhtiöistä"
  englishTitle := "Act on Foreign Insurance Companies"
  eliUri := "http://data.finlex.fi/eli/sd/1995/398/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/398/fin@20260602"
  rank := .actOfParliament
}

def finnveralaki : StatuteId := {
  sdkNumber := "443", year := 1998
  finnishTitle := "Laki valtion erityisrahoitusyhtiöstä"
  englishTitle := "Act on the State-Owned Specialised Financing Company (Finnvera)"
  eliUri := "http://data.finlex.fi/eli/sd/1998/443/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/443/fin@20240620"
  rank := .actOfParliament
}

def vientitakuulaki : StatuteId := {
  sdkNumber := "422", year := 2001
  finnishTitle := "Laki valtion vientitakuista"
  englishTitle := "Act on the State's Export Credit Guarantees"
  eliUri := "http://data.finlex.fi/eli/sd/2001/422/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/422/fin@20250246"
  rank := .actOfParliament
}

def businessfinlandlaki : StatuteId := {
  sdkNumber := "1146", year := 2017
  finnishTitle := "Laki Innovaatiorahoituskeskus Business Finlandista ja Business Finland -nimisestä osakeyhtiöstä"
  englishTitle := "Act on the Innovation Funding Agency Business Finland"
  eliUri := "http://data.finlex.fi/eli/sd/2017/1146/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/1146/fin@20250149"
  rank := .actOfParliament
}

def arvoosuustililaki : StatuteId := {
  sdkNumber := "827", year := 1991
  finnishTitle := "Laki arvo-osuustileistä"
  englishTitle := "Act on Book-Entry Accounts"
  eliUri := "http://data.finlex.fi/eli/sd/1991/827/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1991/827/fin@20241047"
  rank := .actOfParliament
}

def rahoitusryhmittymalaki : StatuteId := {
  sdkNumber := "699", year := 2004
  finnishTitle := "Laki rahoitus- ja vakuutusryhmittymien valvonnasta"
  englishTitle := "Act on the Supervision of Financial and Insurance Conglomerates"
  eliUri := "http://data.finlex.fi/eli/sd/2004/699/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/699/fin@20260183"
  rank := .actOfParliament
}

def etuylaki : StatuteId := {
  sdkNumber := "1299", year := 1994
  finnishTitle := "Laki eurooppalaisesta taloudellisesta etuyhtymästä"
  englishTitle := "Act on European Economic Interest Groupings (EEIG)"
  eliUri := "http://data.finlex.fi/eli/sd/1994/1299/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1994/1299/fin@20230580"
  rank := .actOfParliament
}

def todistajansuojelulaki : StatuteId := {
  sdkNumber := "88", year := 2015
  finnishTitle := "Laki todistajansuojeluohjelmasta"
  englishTitle := "Witness Protection Programme Act"
  eliUri := "http://data.finlex.fi/eli/sd/2015/88/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/88/fin@20190633"
  rank := .actOfParliament
}

def kkvlaki : StatuteId := {
  sdkNumber := "661", year := 2012
  finnishTitle := "Laki Kilpailu- ja kuluttajavirastosta"
  englishTitle := "Act on the Finnish Competition and Consumer Authority"
  eliUri := "http://data.finlex.fi/eli/sd/2012/661/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/661/fin@20260036"
  rank := .actOfParliament
}

def edustajakannelaki : StatuteId := {
  sdkNumber := "1101", year := 2022
  finnishTitle := "Laki kieltotoimenpiteitä koskevista edustajakanteista"
  englishTitle := "Act on Representative Actions"
  eliUri := "http://data.finlex.fi/eli/sd/2022/1101/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/1101/fin@20260220"
  rank := .actOfParliament
}

def pohjoismainentuomiolaki : StatuteId := {
  sdkNumber := "588", year := 1977
  finnishTitle := "Laki yksityisoikeudellista vaatimusta koskevien pohjoismaisten tuomioiden tunnustamisesta ja täytäntöönpanosta"
  englishTitle := "Act on Recognition and Enforcement of Nordic Civil Judgments"
  eliUri := "http://data.finlex.fi/eli/sd/1977/588/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1977/588/fin@20220458"
  rank := .actOfParliament
}

def eurooppalainenmaksumaarayslaki : StatuteId := {
  sdkNumber := "754", year := 2008
  finnishTitle := "Laki eurooppalaisesta maksamismääräysmenettelystä"
  englishTitle := "Act on the European Order for Payment Procedure"
  eliUri := "http://data.finlex.fi/eli/sd/2008/754/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/754/fin@20170302"
  rank := .actOfParliament
}

def eurooppalainenvahaisetvaatimuksetlaki : StatuteId := {
  sdkNumber := "753", year := 2008
  finnishTitle := "Laki eurooppalaisesta vähäisiin vaatimuksiin sovellettavasta menettelystä"
  englishTitle := "Act on the European Small Claims Procedure"
  eliUri := "http://data.finlex.fi/eli/sd/2008/753/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/753/fin@20170301"
  rank := .actOfParliament
}

def julkinennotaarilaki : StatuteId := {
  sdkNumber := "420", year := 2014
  finnishTitle := "Laki julkisesta notaarista"
  englishTitle := "Notary Public Act"
  eliUri := "http://data.finlex.fi/eli/sd/2014/420/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/420/fin@20191150"
  rank := .actOfParliament
}

def oikeusrekisterikeskuslaki : StatuteId := {
  sdkNumber := "625", year := 2012
  finnishTitle := "Laki Oikeusrekisterikeskuksesta"
  englishTitle := "Act on the Legal Register Centre"
  eliUri := "http://data.finlex.fi/eli/sd/2012/625/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/625/fin@20241035"
  rank := .actOfParliament
}

def edunvalvontapalvelulaki : StatuteId := {
  sdkNumber := "443", year := 1999
  finnishTitle := "Laki holhoustoimen edunvalvontapalveluiden järjestämisestä"
  englishTitle := "Act on Organising Public Guardianship Services"
  eliUri := "http://data.finlex.fi/eli/sd/1999/443/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/443/fin@20071014"
  rank := .actOfParliament
}

def matkapalveluvakuuslaki : StatuteId := {
  sdkNumber := "921", year := 2017
  finnishTitle := "Laki matkapalveluyhdistelmien tarjoajista"
  englishTitle := "Act on Providers of Combined Travel Services (Insolvency Protection)"
  eliUri := "http://data.finlex.fi/eli/sd/2017/921/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/921/fin@20250725"
  rank := .actOfParliament
}

def varojenjaadytyslaki : StatuteId := {
  sdkNumber := "325", year := 2013
  finnishTitle := "Laki varojen jäädyttämisestä terrorismin torjumiseksi"
  englishTitle := "Act on the Freezing of Funds with a View to Combating Terrorism"
  eliUri := "http://data.finlex.fi/eli/sd/2013/325/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/325/fin@20170456"
  rank := .actOfParliament
}

def rajahdelahtoainelaki : StatuteId := {
  sdkNumber := "73", year := 2021
  finnishTitle := "Laki räjähteiden lähtöaineiden markkinoille saattamisesta ja käytöstä"
  englishTitle := "Act on Marketing and Use of Explosives Precursors"
  eliUri := "http://data.finlex.fi/eli/sd/2021/73/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/73/fin@"
  rank := .actOfParliament
}

def rikosseuraamuslaitoslaki : StatuteId := {
  sdkNumber := "221", year := 2022
  finnishTitle := "Laki Rikosseuraamuslaitoksesta"
  englishTitle := "Act on the Prison and Probation Service of Finland"
  eliUri := "http://data.finlex.fi/eli/sd/2022/221/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/221/fin@20260876"
  rank := .actOfParliament
}

def poliisiammattikorkeakoululaki : StatuteId := {
  sdkNumber := "1164", year := 2013
  finnishTitle := "Laki Poliisiammattikorkeakoulusta"
  englishTitle := "Act on the Police University College"
  eliUri := "http://data.finlex.fi/eli/sd/2013/1164/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/1164/fin@20260378"
  rank := .actOfParliament
}

def kuolemansyynselvittamislaki : StatuteId := {
  sdkNumber := "459", year := 1973
  finnishTitle := "Laki kuolemansyyn selvittämisestä"
  englishTitle := "Act on the Investigation of the Cause of Death"
  eliUri := "http://data.finlex.fi/eli/sd/1973/459/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1973/459/fin@20220356"
  rank := .actOfParliament
}

def sotilaskurinpitolaki : StatuteId := {
  sdkNumber := "255", year := 2014
  finnishTitle := "Laki sotilaskurinpidosta ja rikostorjunnasta puolustusvoimissa"
  englishTitle := "Act on Military Discipline and Crime Prevention in the Defence Forces"
  eliUri := "http://data.finlex.fi/eli/sd/2014/255/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/255/fin@20220999"
  rank := .actOfParliament
}

def rajavartiohallintolaki : StatuteId := {
  sdkNumber := "577", year := 2005
  finnishTitle := "Laki rajavartiolaitoksen hallinnosta"
  englishTitle := "Act on the Administration of the Border Guard"
  eliUri := "http://data.finlex.fi/eli/sd/2005/577/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/577/fin@20260730"
  rank := .actOfParliament
}

def eiolaki : StatuteId := {
  sdkNumber := "430", year := 2017
  finnishTitle := "Laki rikosasioita koskevaa eurooppalaista tutkintamääräystä koskevan direktiivin täytäntöönpanosta"
  englishTitle := "Act on Implementation of the Directive on the European Investigation Order"
  eliUri := "http://data.finlex.fi/eli/sd/2017/430/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/430/fin@20240892"
  rank := .actOfParliament
}

def rahanpesunselvittelykeskuslaki : StatuteId := {
  sdkNumber := "445", year := 2017
  finnishTitle := "Laki rahanpesun selvittelykeskuksesta"
  englishTitle := "Act on the Financial Intelligence Unit"
  eliUri := "http://data.finlex.fi/eli/sd/2017/445/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/445/fin@20250274"
  rank := .actOfParliament
}

def eujaadytysmenettelylaki : StatuteId := {
  sdkNumber := "895", year := 2020
  finnishTitle := "Laki jäädyttämistä ja menetetyksi tuomitsemista koskevien päätösten vastavuoroista tunnustamista Euroopan unionissa koskevan asetuksen soveltamisesta"
  englishTitle := "Act on Mutual Recognition of Freezing and Confiscation Orders"
  eliUri := "http://data.finlex.fi/eli/sd/2020/895/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/895/fin@20261064"
  rank := .actOfParliament
}

def valtionvirkaehtosopimuslaki : StatuteId := {
  sdkNumber := "664", year := 1970
  finnishTitle := "Valtion virkaehtosopimuslaki"
  englishTitle := "Act on Collective Agreements for State Civil Servants"
  eliUri := "http://data.finlex.fi/eli/sd/1970/664/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1970/664/fin@20260994"
  rank := .actOfParliament
}

def kunnanvirkaehtosopimuslaki : StatuteId := {
  sdkNumber := "669", year := 1970
  finnishTitle := "Laki kunnan ja hyvinvointialueen virkaehtosopimuksista"
  englishTitle := "Act on Collective Agreements for Municipal and County Officeholders"
  eliUri := "http://data.finlex.fi/eli/sd/1970/669/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1970/669/fin@20260986"
  rank := .actOfParliament
}

def elaketurvakeskuslaki : StatuteId := {
  sdkNumber := "397", year := 2006
  finnishTitle := "Laki Eläketurvakeskuksesta"
  englishTitle := "Act on the Finnish Centre for Pensions"
  eliUri := "http://data.finlex.fi/eli/sd/2006/397/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/397/fin@20250214"
  rank := .actOfParliament
}

def kevalaki : StatuteId := {
  sdkNumber := "66", year := 2016
  finnishTitle := "Laki Kevasta"
  englishTitle := "Act on Keva"
  eliUri := "http://data.finlex.fi/eli/sd/2016/66/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/66/fin@20240555"
  rank := .actOfParliament
}

def vakuutuskassalaki : StatuteId := {
  sdkNumber := "948", year := 2021
  finnishTitle := "Vakuutuskassalaki"
  englishTitle := "Insurance Funds Act"
  eliUri := "http://data.finlex.fi/eli/sd/2021/948/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/948/fin@"
  rank := .actOfParliament
}

def tyoneuvostolaki : StatuteId := {
  sdkNumber := "400", year := 2004
  finnishTitle := "Laki työneuvostosta ja eräistä työsuojelun poikkeusluvista"
  englishTitle := "Act on the Labour Council and Certain Derogation Permits"
  eliUri := "http://data.finlex.fi/eli/sd/2004/400/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/400/fin@20250731"
  rank := .actOfParliament
}

def merimiespalkkaturvalaki : StatuteId := {
  sdkNumber := "1108", year := 2000
  finnishTitle := "Merimiesten palkkaturvalaki"
  englishTitle := "Seafarers' Pay Security Act"
  eliUri := "http://data.finlex.fi/eli/sd/2000/1108/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/1108/fin@20260946"
  rank := .actOfParliament
}

def kausityolaki : StatuteId := {
  sdkNumber := "907", year := 2017
  finnishTitle := "Laki kolmansien maiden kansalaisten maahantulon ja oleskelun edellytyksistä kausityöntekijöinä työskentelyä varten"
  englishTitle := "Seasonal Workers Act"
  eliUri := "http://data.finlex.fi/eli/sd/2017/907/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/907/fin@20250258"
  rank := .actOfParliament
}

def kotitaloustyontekijalaki : StatuteId := {
  sdkNumber := "951", year := 1977
  finnishTitle := "Laki kotitaloustyöntekijän työsuhteesta"
  englishTitle := "Act on the Employment of Household Workers"
  eliUri := "http://data.finlex.fi/eli/sd/1977/951/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1977/951/fin@20110480"
  rank := .actOfParliament
}

def tyoterveyslaitoslaki : StatuteId := {
  sdkNumber := "159", year := 1978
  finnishTitle := "Laki työterveyslaitoksen toiminnasta ja rahoituksesta"
  englishTitle := "Act on the Finnish Institute of Occupational Health"
  eliUri := "http://data.finlex.fi/eli/sd/1978/159/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1978/159/fin@20261117"
  rank := .actOfParliament
}

def kelalaki : StatuteId := {
  sdkNumber := "731", year := 2001
  finnishTitle := "Laki Kansaneläkelaitoksesta"
  englishTitle := "Act on the Social Insurance Institution of Finland (Kela)"
  eliUri := "http://data.finlex.fi/eli/sd/2001/731/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/731/fin@20251057"
  rank := .actOfParliament
}

def thllaki : StatuteId := {
  sdkNumber := "668", year := 2008
  finnishTitle := "Laki Terveyden ja hyvinvoinnin laitoksesta"
  englishTitle := "Act on the Finnish Institute for Health and Welfare (THL)"
  eliUri := "http://data.finlex.fi/eli/sd/2008/668/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/668/fin@20251163"
  rank := .actOfParliament
}

def fimealaki : StatuteId := {
  sdkNumber := "593", year := 2009
  finnishTitle := "Laki Lääkealan turvallisuus- ja kehittämiskeskuksesta"
  englishTitle := "Act on the Finnish Medicines Agency (Fimea)"
  eliUri := "http://data.finlex.fi/eli/sd/2009/593/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/593/fin@20250757"
  rank := .actOfParliament
}

def sosiaalihuollonammattihenkilolaki : StatuteId := {
  sdkNumber := "817", year := 2015
  finnishTitle := "Laki sosiaalihuollon ammattihenkilöistä"
  englishTitle := "Act on Social Welfare Professionals"
  eliUri := "http://data.finlex.fi/eli/sd/2015/817/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/817/fin@20260374"
  rank := .actOfParliament
}

def translaki : StatuteId := {
  sdkNumber := "295", year := 2023
  finnishTitle := "Laki sukupuolen vahvistamisesta"
  englishTitle := "Act on Legal Recognition of Gender"
  eliUri := "http://data.finlex.fi/eli/sd/2023/295/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/295/fin@20231234"
  rank := .actOfParliament
}

def potilasasiavastaavalaki : StatuteId := {
  sdkNumber := "739", year := 2023
  finnishTitle := "Laki potilasasiavastaavista ja sosiaaliasiavastaavista"
  englishTitle := "Act on Patient Ombudspersons and Social Services Ombudspersons"
  eliUri := "http://data.finlex.fi/eli/sd/2023/739/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/739/fin@20250760"
  rank := .actOfParliament
}

def toisiolaki : StatuteId := {
  sdkNumber := "552", year := 2019
  finnishTitle := "Laki sosiaali- ja terveystietojen toissijaisesta käytöstä"
  englishTitle := "Act on the Secondary Use of Health and Social Data"
  eliUri := "http://data.finlex.fi/eli/sd/2019/552/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/552/fin@20251159"
  rank := .actOfParliament
}

def steriloimislaki : StatuteId := {
  sdkNumber := "283", year := 1970
  finnishTitle := "Steriloimislaki"
  englishTitle := "Sterilisation Act"
  eliUri := "http://data.finlex.fi/eli/sd/1970/283/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1970/283/fin@20250786"
  rank := .actOfParliament
}

def geenitekniikkalaki : StatuteId := {
  sdkNumber := "377", year := 1995
  finnishTitle := "Geenitekniikkalaki"
  englishTitle := "Gene Technology Act"
  eliUri := "http://data.finlex.fi/eli/sd/1995/377/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/377/fin@20230039"
  rank := .actOfParliament
}

def kosmetiikkalaki : StatuteId := {
  sdkNumber := "492", year := 2013
  finnishTitle := "Laki kosmeettisista valmisteista"
  englishTitle := "Act on Cosmetic Products"
  eliUri := "http://data.finlex.fi/eli/sd/2013/492/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/492/fin@20250190"
  rank := .actOfParliament
}

def elokuvarahoituslaki : StatuteId := {
  sdkNumber := "1174", year := 2018
  finnishTitle := "Laki valtion rahoituksesta elokuvakulttuurin edistämiseen"
  englishTitle := "Act on State Funding for Promoting Film Culture"
  eliUri := "http://data.finlex.fi/eli/sd/2018/1174/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/1174/fin@"
  rank := .actOfParliament
}

def taikelaki : StatuteId := {
  sdkNumber := "657", year := 2012
  finnishTitle := "Laki Taiteen edistämiskeskuksesta"
  englishTitle := "Act on the Arts Promotion Centre Finland"
  eliUri := "http://data.finlex.fi/eli/sd/2012/657/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/657/fin@20230321"
  rank := .actOfParliament
}

def karvilaki : StatuteId := {
  sdkNumber := "1295", year := 2013
  finnishTitle := "Laki Kansallisesta koulutuksen arviointikeskuksesta"
  englishTitle := "Act on the Finnish Education Evaluation Centre"
  eliUri := "http://data.finlex.fi/eli/sd/2013/1295/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/1295/fin@20220946"
  rank := .actOfParliament
}

def museovirastolaki : StatuteId := {
  sdkNumber := "282", year := 2004
  finnishTitle := "Laki Museovirastosta"
  englishTitle := "Act on the Finnish Heritage Agency"
  eliUri := "http://data.finlex.fi/eli/sd/2004/282/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/282/fin@20250141"
  rank := .actOfParliament
}

def kansallisarkistolaki : StatuteId := {
  sdkNumber := "1145", year := 2016
  finnishTitle := "Laki Kansallisarkistosta"
  englishTitle := "Act on the National Archives of Finland"
  eliUri := "http://data.finlex.fi/eli/sd/2016/1145/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1145/fin@"
  rank := .actOfParliament
}

def kotuslaki : StatuteId := {
  sdkNumber := "1403", year := 2011
  finnishTitle := "Laki Kotimaisten kielten keskuksesta"
  englishTitle := "Act on the Institute for the Languages of Finland"
  eliUri := "http://data.finlex.fi/eli/sd/2011/1403/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/1403/fin@20230324"
  rank := .actOfParliament
}

def viittomakielilaki : StatuteId := {
  sdkNumber := "359", year := 2015
  finnishTitle := "Viittomakielilaki"
  englishTitle := "Sign Language Act"
  eliUri := "http://data.finlex.fi/eli/sd/2015/359/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/359/fin@20210646"
  rank := .actOfParliament
}

def lukelaki : StatuteId := {
  sdkNumber := "561", year := 2014
  finnishTitle := "Laki Luonnonvarakeskuksesta"
  englishTitle := "Act on the Natural Resources Institute Finland (Luke)"
  eliUri := "http://data.finlex.fi/eli/sd/2014/561/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/561/fin@20260391"
  rank := .actOfParliament
}

def ilmatieteenlaitoslaki : StatuteId := {
  sdkNumber := "212", year := 2018
  finnishTitle := "Laki Ilmatieteen laitoksesta"
  englishTitle := "Act on the Finnish Meteorological Institute"
  eliUri := "http://data.finlex.fi/eli/sd/2018/212/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/212/fin@20240663"
  rank := .actOfParliament
}

def vttlaki : StatuteId := {
  sdkNumber := "761", year := 2014
  finnishTitle := "Laki Teknologian tutkimuskeskus VTT Oy -nimisestä osakeyhtiöstä"
  englishTitle := "Act on VTT Technical Research Centre of Finland Ltd"
  eliUri := "http://data.finlex.fi/eli/sd/2014/761/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/761/fin@"
  rank := .actOfParliament
}

def mmllaki : StatuteId := {
  sdkNumber := "1025", year := 2018
  finnishTitle := "Laki Maanmittauslaitoksesta"
  englishTitle := "Act on the National Land Survey of Finland"
  eliUri := "http://data.finlex.fi/eli/sd/2018/1025/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/1025/fin@"
  rank := .actOfParliament
}

def asplaki : StatuteId := {
  sdkNumber := "1634", year := 1992
  finnishTitle := "Asuntosäästöpalkkiolaki"
  englishTitle := "Act on Bonus for Home Savers (ASP)"
  eliUri := "http://data.finlex.fi/eli/sd/1992/1634/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/1634/fin@20220751"
  rank := .actOfParliament
}

def asuntolainavaltiontakauslaki : StatuteId := {
  sdkNumber := "204", year := 1996
  finnishTitle := "Laki omistusasuntolainojen valtiontakauksesta"
  englishTitle := "Act on State Guarantees for Owner-Occupied Housing Loans"
  eliUri := "http://data.finlex.fi/eli/sd/1996/204/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/204/fin@20251490"
  rank := .actOfParliament
}

def korjausavustuslaki : StatuteId := {
  sdkNumber := "1087", year := 2016
  finnishTitle := "Laki asuinrakennusten ja asuntojen korjausavustuksista"
  englishTitle := "Act on Grants for Repairing Residential Buildings and Dwellings"
  eliUri := "http://data.finlex.fi/eli/sd/2016/1087/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1087/fin@20241012"
  rank := .actOfParliament
}

def aluskiinnityslaki : StatuteId := {
  sdkNumber := "211", year := 1927
  finnishTitle := "Aluskiinnityslaki"
  englishTitle := "Ship Mortgage Act"
  eliUri := "http://data.finlex.fi/eli/sd/1927/211/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1927/211/fin@20190375"
  rank := .actOfParliament
}

def autokiinnityslaki : StatuteId := {
  sdkNumber := "810", year := 1972
  finnishTitle := "Autokiinnityslaki"
  englishTitle := "Vehicle Mortgage Act"
  eliUri := "http://data.finlex.fi/eli/sd/1972/810/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1972/810/fin@20260643"
  rank := .actOfParliament
}

def pelastustoimenlaitelaki : StatuteId := {
  sdkNumber := "191", year := 2024
  finnishTitle := "Laki eräistä paloturvallisuuslaitteista"
  englishTitle := "Act on Certain Fire Safety Equipment"
  eliUri := "http://data.finlex.fi/eli/sd/2024/191/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2024/191/fin@20250196"
  rank := .actOfParliament
}

def aspkorkotukilaki : StatuteId := {
  sdkNumber := "639", year := 1982
  finnishTitle := "Laki oman asunnon hankintaan myönnettävien lainojen korkotuesta"
  englishTitle := "Act on Interest Subsidy for Owner-Occupied Housing Loans (ASP)"
  eliUri := "http://data.finlex.fi/eli/sd/1982/639/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1982/639/fin@20220752"
  rank := .actOfParliament
}

def aravalaki : StatuteId := {
  sdkNumber := "1189", year := 1993
  finnishTitle := "Aravalaki"
  englishTitle := "Arava Act"
  eliUri := "http://data.finlex.fi/eli/sd/1993/1189/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/1189/fin@20251489"
  rank := .actOfParliament
}

def valtionasuntorahastolaki : StatuteId := {
  sdkNumber := "1144", year := 1989
  finnishTitle := "Laki valtion asuntorahastosta"
  englishTitle := "Act on the Housing Fund of Finland"
  eliUri := "http://data.finlex.fi/eli/sd/1989/1144/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1989/1144/fin@20240769"
  rank := .actOfParliament
}

def eramaalaki : StatuteId := {
  sdkNumber := "62", year := 1991
  finnishTitle := "Erämaalaki"
  englishTitle := "Wilderness Act"
  eliUri := "http://data.finlex.fi/eli/sd/1991/62/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1991/62/fin@20230017"
  rank := .actOfParliament
}

def koskiensuojelulaki : StatuteId := {
  sdkNumber := "35", year := 1987
  finnishTitle := "Koskiensuojelulaki"
  englishTitle := "Rapids Protection Act"
  eliUri := "http://data.finlex.fi/eli/sd/1987/35/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1987/35/fin@"
  rank := .actOfParliament
}

def ymparistovahinkojenkorjaamislaki : StatuteId := {
  sdkNumber := "383", year := 2009
  finnishTitle := "Laki eräiden ympäristölle aiheutuneiden vahinkojen korjaamisesta"
  englishTitle := "Act on the Remediation of Certain Environmental Damages"
  eliUri := "http://data.finlex.fi/eli/sd/2009/383/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/383/fin@20250852"
  rank := .actOfParliament
}

def puutavaranmittauslaki : StatuteId := {
  sdkNumber := "414", year := 2013
  finnishTitle := "Laki puutavaran mittauksesta"
  englishTitle := "Act on Measurement of Timber"
  eliUri := "http://data.finlex.fi/eli/sd/2013/414/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/414/fin@20210048"
  rank := .actOfParliament
}

def metkalaki : StatuteId := {
  sdkNumber := "71", year := 2023
  finnishTitle := "Laki metsätalouden määräaikaisesta kannustejärjestelmästä"
  englishTitle := "Forestry Incentive Scheme Act (Metka)"
  eliUri := "http://data.finlex.fi/eli/sd/2023/71/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/71/fin@20251373"
  rank := .actOfParliament
}

def viljelijatukilaki : StatuteId := {
  sdkNumber := "1332", year := 2022
  finnishTitle := "Laki Euroopan unionin suorista viljelijätuista"
  englishTitle := "Act on European Union Direct Farmer Support"
  eliUri := "http://data.finlex.fi/eli/sd/2022/1332/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/1332/fin@20260309"
  rank := .actOfParliament
}

def lomituspalvelulaki : StatuteId := {
  sdkNumber := "1231", year := 1996
  finnishTitle := "Maatalousyrittäjien lomituspalvelulaki"
  englishTitle := "Act on Agricultural Entrepreneurs' Relief Services"
  eliUri := "http://data.finlex.fi/eli/sd/1996/1231/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/1231/fin@20260068"
  rank := .actOfParliament
}

def luomulaki : StatuteId := {
  sdkNumber := "1330", year := 2021
  finnishTitle := "Laki luonnonmukaisesta tuotannosta"
  englishTitle := "Organic Production Act"
  eliUri := "http://data.finlex.fi/eli/sd/2021/1330/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/1330/fin@20260317"
  rank := .actOfParliament
}

def siemenlaki : StatuteId := {
  sdkNumber := "600", year := 2019
  finnishTitle := "Siemenlaki"
  englishTitle := "Seed Act"
  eliUri := "http://data.finlex.fi/eli/sd/2019/600/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/600/fin@20250692"
  rank := .actOfParliament
}

def kasvinsuojeluainelaki : StatuteId := {
  sdkNumber := "1563", year := 2011
  finnishTitle := "Laki kasvinsuojeluaineista"
  englishTitle := "Act on Plant Protection Products"
  eliUri := "http://data.finlex.fi/eli/sd/2011/1563/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/1563/fin@20250650"
  rank := .actOfParliament
}

def vaylamaksulaki : StatuteId := {
  sdkNumber := "1122", year := 2005
  finnishTitle := "Väylämaksulaki"
  englishTitle := "Fairway Dues Act"
  eliUri := "http://data.finlex.fi/eli/sd/2005/1122/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/1122/fin@20250271"
  rank := .actOfParliament
}

def turvallisuustutkintalaki : StatuteId := {
  sdkNumber := "525", year := 2011
  finnishTitle := "Turvallisuustutkintalaki"
  englishTitle := "Safety Investigation Act (SIAF / OTKES)"
  eliUri := "http://data.finlex.fi/eli/sd/2011/525/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/525/fin@20261114"
  rank := .actOfParliament
}

def vaylavirastolaki : StatuteId := {
  sdkNumber := "862", year := 2009
  finnishTitle := "Laki Väylävirastosta"
  englishTitle := "Act on the Finnish Transport Infrastructure Agency"
  eliUri := "http://data.finlex.fi/eli/sd/2009/862/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/862/fin@20250705"
  rank := .actOfParliament
}

def merimiespalvelulaki : StatuteId := {
  sdkNumber := "447", year := 2007
  finnishTitle := "Merimiespalvelulaki"
  englishTitle := "Seamen's Service Act"
  eliUri := "http://data.finlex.fi/eli/sd/2007/447/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/447/fin@20240725"
  rank := .actOfParliament
}

def huvivenelaki : StatuteId := {
  sdkNumber := "1712", year := 2015
  finnishTitle := "Laki huviveneiden turvallisuudesta ja päästövaatimuksista"
  englishTitle := "Act on the Safety and Emissions of Recreational Craft"
  eliUri := "http://data.finlex.fi/eli/sd/2015/1712/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/1712/fin@20220257"
  rank := .actOfParliament
}

def liikenneonnettomuustutkintalaki : StatuteId := {
  sdkNumber := "1512", year := 2016
  finnishTitle := "Laki tie- ja maastoliikenneonnettomuuksien tutkinnasta"
  englishTitle := "Act on Investigation of Road and Cross-Country Traffic Accidents"
  eliUri := "http://data.finlex.fi/eli/sd/2016/1512/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1512/fin@20180350"
  rank := .actOfParliament
}

def polttoainemaksulaki : StatuteId := {
  sdkNumber := "1280", year := 2003
  finnishTitle := "Laki polttoainemaksusta"
  englishTitle := "Fuel Fee Act"
  eliUri := "http://data.finlex.fi/eli/sd/2003/1280/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/1280/fin@20220445"
  rank := .actOfParliament
}

def raideliikennevastuulaki : StatuteId := {
  sdkNumber := "113", year := 1999
  finnishTitle := "Raideliikennevastuulaki"
  englishTitle := "Rail Transport Liability Act"
  eliUri := "http://data.finlex.fi/eli/sd/1999/113/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/113/fin@20160465"
  rank := .actOfParliament
}

def rautatiekuljetuslaki : StatuteId := {
  sdkNumber := "1119", year := 2000
  finnishTitle := "Rautatiekuljetuslaki"
  englishTitle := "Railway Transport Act"
  eliUri := "http://data.finlex.fi/eli/sd/2000/1119/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2000/1119/fin@20230552"
  rank := .actOfParliament
}

def katsastustoimintalaki : StatuteId := {
  sdkNumber := "957", year := 2013
  finnishTitle := "Laki ajoneuvojen katsastustoiminnasta"
  englishTitle := "Act on Vehicle Inspection Activities"
  eliUri := "http://data.finlex.fi/eli/sd/2013/957/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/957/fin@20250173"
  rank := .actOfParliament
}

def verkkolaskulaki : StatuteId := {
  sdkNumber := "241", year := 2019
  finnishTitle := "Laki hankintayksiköiden ja elinkeinonharjoittajien sähköisestä laskutuksesta"
  englishTitle := "Act on Electronic Invoicing of Contracting Entities and Traders"
  eliUri := "http://data.finlex.fi/eli/sd/2019/241/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/241/fin@"
  rank := .actOfParliament
}

def dvvlaki : StatuteId := {
  sdkNumber := "304", year := 2019
  finnishTitle := "Laki Digi- ja väestötietovirastosta"
  englishTitle := "Act on the Digital and Population Data Services Agency (DVV)"
  eliUri := "http://data.finlex.fi/eli/sd/2019/304/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/304/fin@20251116"
  rank := .actOfParliament
}

def dsavalvontalaki : StatuteId := {
  sdkNumber := "18", year := 2024
  finnishTitle := "Laki verkon välityspalvelujen valvonnasta"
  englishTitle := "Act on Supervision of Online Intermediary Services (DSA)"
  eliUri := "http://data.finlex.fi/eli/sd/2024/18/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2024/18/fin@20260649"
  rank := .actOfParliament
}

def kielitaitolaki : StatuteId := {
  sdkNumber := "424", year := 2003
  finnishTitle := "Laki julkisyhteisöjen henkilöstöltä vaadittavasta kielitaidosta"
  englishTitle := "Act on the Knowledge of Languages Required of Personnel in Public Bodies"
  eliUri := "http://data.finlex.fi/eli/sd/2003/424/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2003/424/fin@20251107"
  rank := .actOfParliament
}

def tukeslaki : StatuteId := {
  sdkNumber := "1261", year := 2010
  finnishTitle := "Laki Turvallisuus- ja kemikaalivirastosta"
  englishTitle := "Act on the Finnish Safety and Chemicals Agency (Tukes)"
  eliUri := "http://data.finlex.fi/eli/sd/2010/1261/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1261/fin@20140763"
  rank := .actOfParliament
}

def sykelaki : StatuteId := {
  sdkNumber := "1069", year := 2009
  finnishTitle := "Laki Suomen ympäristökeskuksesta"
  englishTitle := "Act on the Finnish Environment Institute (SYKE)"
  eliUri := "http://data.finlex.fi/eli/sd/2009/1069/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/1069/fin@20250811"
  rank := .actOfParliament
}

def yhdenvertaisuusvaltuutettulaki : StatuteId := {
  sdkNumber := "1326", year := 2014
  finnishTitle := "Laki yhdenvertaisuusvaltuutetusta"
  englishTitle := "Act on the Non-Discrimination Ombudsman"
  eliUri := "http://data.finlex.fi/eli/sd/2014/1326/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1326/fin@20260514"
  rank := .actOfParliament
}

def tasaarvovaltuutettulaki : StatuteId := {
  sdkNumber := "1328", year := 2014
  finnishTitle := "Laki tasa-arvovaltuutetusta"
  englishTitle := "Act on the Ombudsman for Equality"
  eliUri := "http://data.finlex.fi/eli/sd/2014/1328/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1328/fin@20261166"
  rank := .actOfParliament
}

def lapsiasiavaltuutettulaki : StatuteId := {
  sdkNumber := "1221", year := 2004
  finnishTitle := "Laki lapsiasiavaltuutetusta"
  englishTitle := "Act on the Ombudsman for Children"
  eliUri := "http://data.finlex.fi/eli/sd/2004/1221/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/1221/fin@20241052"
  rank := .actOfParliament
}

def prhlaki : StatuteId := {
  sdkNumber := "578", year := 2013
  finnishTitle := "Laki Patentti- ja rekisterihallituksesta"
  englishTitle := "Act on the Finnish Patent and Registration Office"
  eliUri := "http://data.finlex.fi/eli/sd/2013/578/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/578/fin@20261191"
  rank := .actOfParliament
}

def naistenasepalveluslaki : StatuteId := {
  sdkNumber := "285", year := 2022
  finnishTitle := "Laki naisten vapaaehtoisesta asepalveluksesta"
  englishTitle := "Act on Voluntary Military Service for Women"
  eliUri := "http://data.finlex.fi/eli/sd/2022/285/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/285/fin@20260465"
  rank := .actOfParliament
}

def atexlaki : StatuteId := {
  sdkNumber := "1139", year := 2016
  finnishTitle := "Laki räjähdysvaarallisissa tiloissa käytettäväksi tarkoitettujen laitteiden ja suojausjärjestelmien vaatimustenmukaisuudesta"
  englishTitle := "Act on Conformity of Equipment for Potentially Explosive Atmospheres (ATEX)"
  eliUri := "http://data.finlex.fi/eli/sd/2016/1139/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1139/fin@20220249"
  rank := .actOfParliament
}

def pyrotekniikkalaki : StatuteId := {
  sdkNumber := "180", year := 2015
  finnishTitle := "Laki pyroteknisten tuotteiden vaatimustenmukaisuudesta"
  englishTitle := "Act on Conformity of Pyrotechnic Articles"
  eliUri := "http://data.finlex.fi/eli/sd/2015/180/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/180/fin@20230551"
  rank := .actOfParliament
}

def energiavirastolaki : StatuteId := {
  sdkNumber := "870", year := 2013
  finnishTitle := "Laki Energiavirastosta"
  englishTitle := "Act on the Energy Authority"
  eliUri := "http://data.finlex.fi/eli/sd/2013/870/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/870/fin@20251381"
  rank := .actOfParliament
}

def alkuperatakuulaki : StatuteId := {
  sdkNumber := "1050", year := 2021
  finnishTitle := "Laki energian alkuperätakuista"
  englishTitle := "Act on Guarantees of Origin for Energy"
  eliUri := "http://data.finlex.fi/eli/sd/2021/1050/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/1050/fin@"
  rank := .actOfParliament
}

def sotilasavustuslaki : StatuteId := {
  sdkNumber := "781", year := 1993
  finnishTitle := "Sotilasavustuslaki"
  englishTitle := "Military Assistance Act"
  eliUri := "http://data.finlex.fi/eli/sd/1993/781/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1993/781/fin@20261182"
  rank := .actOfParliament
}

def sotilastapaturmalaki : StatuteId := {
  sdkNumber := "1521", year := 2016
  finnishTitle := "Laki sotilastapaturman ja palvelussairauden korvaamisesta"
  englishTitle := "Act on Compensation for Accidents and Service-Related Illnesses in Military Service"
  eliUri := "http://data.finlex.fi/eli/sd/2016/1521/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1521/fin@20200237"
  rank := .actOfParliament
}

def leluturvallisuuslaki : StatuteId := {
  sdkNumber := "1154", year := 2011
  finnishTitle := "Laki lelujen turvallisuudesta"
  englishTitle := "Toy Safety Act"
  eliUri := "http://data.finlex.fi/eli/sd/2011/1154/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/1154/fin@20230224"
  rank := .actOfParliament
}

def maanpuolustuskorkeakoululaki : StatuteId := {
  sdkNumber := "1121", year := 2008
  finnishTitle := "Laki Maanpuolustuskorkeakoulusta"
  englishTitle := "Act on the National Defence University"
  eliUri := "http://data.finlex.fi/eli/sd/2008/1121/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/1121/fin@20240745"
  rank := .actOfParliament
}

def rajahdevaatimustenmukaisuuslaki : StatuteId := {
  sdkNumber := "1140", year := 2016
  finnishTitle := "Laki räjähteiden vaatimustenmukaisuudesta"
  englishTitle := "Act on Conformity of Explosives"
  eliUri := "http://data.finlex.fi/eli/sd/2016/1140/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1140/fin@20220253"
  rank := .actOfParliament
}

def ortodoksinenkirkkolaki : StatuteId := {
  sdkNumber := "985", year := 2006
  finnishTitle := "Laki ortodoksisesta kirkosta"
  englishTitle := "Act on the Orthodox Church of Finland"
  eliUri := "http://data.finlex.fi/eli/sd/2006/985/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/985/fin@20251368"
  rank := .actOfParliament
}

def suomenpankinvirkamieslaki : StatuteId := {
  sdkNumber := "1166", year := 1998
  finnishTitle := "Laki Suomen Pankin virkamiehistä"
  englishTitle := "Act on Officials of the Bank of Finland"
  eliUri := "http://data.finlex.fi/eli/sd/1998/1166/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/1166/fin@20260720"
  rank := .actOfParliament
}

def valtionelakerahastolaki : StatuteId := {
  sdkNumber := "1297", year := 2006
  finnishTitle := "Laki valtion eläkerahastosta"
  englishTitle := "Act on the State Pension Fund (VER)"
  eliUri := "http://data.finlex.fi/eli/sd/2006/1297/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1297/fin@20251067"
  rank := .actOfParliament
}

def valtiontakuurahastolaki : StatuteId := {
  sdkNumber := "444", year := 1998
  finnishTitle := "Laki valtiontakuurahastosta"
  englishTitle := "Act on the State Guarantee Fund"
  eliUri := "http://data.finlex.fi/eli/sd/1998/444/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/444/fin@20240767"
  rank := .actOfParliament
}

def kuntientakauskeskuslaki : StatuteId := {
  sdkNumber := "487", year := 1996
  finnishTitle := "Laki Kuntien takauskeskuksesta"
  englishTitle := "Act on the Municipal Guarantee Board"
  eliUri := "http://data.finlex.fi/eli/sd/1996/487/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/487/fin@20220428"
  rank := .actOfParliament
}

def maakuntajakolaki : StatuteId := {
  sdkNumber := "1159", year := 1997
  finnishTitle := "Maakuntajakolaki"
  englishTitle := "Regional Division Act"
  eliUri := "http://data.finlex.fi/eli/sd/1997/1159/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1997/1159/fin@"
  rank := .actOfParliament
}

def pelastusopistolaki : StatuteId := {
  sdkNumber := "607", year := 2006
  finnishTitle := "Laki Pelastusopistosta"
  englishTitle := "Act on the Emergency Services Academy Finland"
  eliUri := "http://data.finlex.fi/eli/sd/2006/607/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/607/fin@20230437"
  rank := .actOfParliament
}

def poliisihallintolaki : StatuteId := {
  sdkNumber := "110", year := 1992
  finnishTitle := "Laki poliisin hallinnosta"
  englishTitle := "Police Administration Act"
  eliUri := "http://data.finlex.fi/eli/sd/1992/110/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/110/fin@20260377"
  rank := .actOfParliament
}

def syrjintalautakuntalaki : StatuteId := {
  sdkNumber := "1327", year := 2014
  finnishTitle := "Laki yhdenvertaisuus- ja tasa-arvolautakunnasta"
  englishTitle := "Act on the National Non-Discrimination and Equality Tribunal"
  eliUri := "http://data.finlex.fi/eli/sd/2014/1327/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1327/fin@20260518"
  rank := .actOfParliament
}

def tilastokeskuslaki : StatuteId := {
  sdkNumber := "48", year := 1992
  finnishTitle := "Laki tilastokeskuksesta"
  englishTitle := "Act on Statistics Finland"
  eliUri := "http://data.finlex.fi/eli/sd/1992/48/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1992/48/fin@20261168"
  rank := .actOfParliament
}

def verontilityslaki : StatuteId := {
  sdkNumber := "532", year := 1998
  finnishTitle := "Verontilityslaki"
  englishTitle := "Tax Accounting Act"
  eliUri := "http://data.finlex.fi/eli/sd/1998/532/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1998/532/fin@20260992"
  rank := .actOfParliament
}

def tullihallintolaki : StatuteId := {
  sdkNumber := "960", year := 2012
  finnishTitle := "Laki Tullin hallinnosta"
  englishTitle := "Act on the Administration of Customs"
  eliUri := "http://data.finlex.fi/eli/sd/2012/960/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/960/fin@20251505"
  rank := .actOfParliament
}

def verohallintoyhteistyolaki : StatuteId := {
  sdkNumber := "185", year := 2013
  finnishTitle := "Laki hallinnollisesta yhteistyöstä verotuksen alalla ja direktiivin 77/799/ETY kumoamisesta annetun neuvoston direktiivin lainsäädännön alaan kuuluvien säännösten kansallisesta täytäntöönpanosta ja direktiivin soveltamisesta"
  englishTitle := "Act on Administrative Cooperation in the Field of Taxation (DAC)"
  eliUri := "http://data.finlex.fi/eli/sd/2013/185/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/185/fin@20261013"
  rank := .actOfParliament
}

def alustatalousraportointilaki : StatuteId := {
  sdkNumber := "1267", year := 2022
  finnishTitle := "Laki digitaalisen alustatalouden toimijoiden tiedonantovelvollisuudesta verotuksen alalla"
  englishTitle := "Act on the Reporting Obligation of Digital Platform Operators in Taxation (DAC7)"
  eliUri := "http://data.finlex.fi/eli/sd/2022/1267/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/1267/fin@20251280"
  rank := .actOfParliament
}

def cesopmaksupalvelulaki : StatuteId := {
  sdkNumber := "659", year := 2023
  finnishTitle := "Laki rajat ylittäviä maksuja koskevasta maksupalveluntarjoajien tiedonantovelvollisuudesta"
  englishTitle := "Act on the Reporting Obligation of Payment Service Providers for Cross-Border Payments (CESOP)"
  eliUri := "http://data.finlex.fi/eli/sd/2023/659/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/659/fin@"
  rank := .actOfParliament
}

def yleishyodyllinenveronhuojennuslaki : StatuteId := {
  sdkNumber := "680", year := 1976
  finnishTitle := "Laki eräiden yleishyödyllisten yhteisöjen veronhuojennuksista"
  englishTitle := "Act on Tax Reliefs for Certain Non-Profit Communities"
  eliUri := "http://data.finlex.fi/eli/sd/1976/680/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1976/680/fin@20260987"
  rank := .actOfParliament
}

def ahvenanmaanverorajalaki : StatuteId := {
  sdkNumber := "1266", year := 1996
  finnishTitle := "Laki Ahvenanmaan maakuntaa koskevista poikkeuksista arvonlisävero- ja valmisteverolainsäädäntöön"
  englishTitle := "Act on Exceptions for the Province of Åland in Value Added Tax and Excise Duty Legislation"
  eliUri := "http://data.finlex.fi/eli/sd/1996/1266/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/1266/fin@20260991"
  rank := .actOfParliament
}

def oljyjatemaksulaki : StatuteId := {
  sdkNumber := "894", year := 1986
  finnishTitle := "Laki öljyjätemaksusta"
  englishTitle := "Oil Waste Duty Act"
  eliUri := "http://data.finlex.fi/eli/sd/1986/894/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1986/894/fin@20110666"
  rank := .actOfParliament
}

def oljysuojarahastolaki : StatuteId := {
  sdkNumber := "1406", year := 2004
  finnishTitle := "Laki öljysuojarahastosta"
  englishTitle := "Oil Pollution Compensation Fund Act"
  eliUri := "http://data.finlex.fi/eli/sd/2004/1406/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/1406/fin@20200776"
  rank := .actOfParliament
}

def veroriitojenratkaisulaki : StatuteId := {
  sdkNumber := "530", year := 2019
  finnishTitle := "Laki kansainvälisten veroriitojen ratkaisumenettelystä"
  englishTitle := "Act on Procedure for Resolving International Tax Disputes"
  eliUri := "http://data.finlex.fi/eli/sd/2019/530/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/530/fin@20220438"
  rank := .actOfParliament
}

def kauppakamarilaki : StatuteId := {
  sdkNumber := "878", year := 2002
  finnishTitle := "Kauppakamarilaki"
  englishTitle := "Chambers of Commerce Act"
  eliUri := "http://data.finlex.fi/eli/sd/2002/878/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/878/fin@20240653"
  rank := .actOfParliament
}

def liikennevakuutuskeskuslaki : StatuteId := {
  sdkNumber := "461", year := 2016
  finnishTitle := "Laki Liikennevakuutuskeskuksesta"
  englishTitle := "Act on the Finnish Motor Insurers' Centre"
  eliUri := "http://data.finlex.fi/eli/sd/2016/461/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/461/fin@20240956"
  rank := .actOfParliament
}

def potilasvakuutuskeskuslaki : StatuteId := {
  sdkNumber := "949", year := 2019
  finnishTitle := "Laki Potilasvakuutuskeskuksesta"
  englishTitle := "Act on the Patient Insurance Centre"
  eliUri := "http://data.finlex.fi/eli/sd/2019/949/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/949/fin@20260604"
  rank := .actOfParliament
}

def liikennejapotilasvahinkolautakuntalaki : StatuteId := {
  sdkNumber := "959", year := 2019
  finnishTitle := "Laki liikenne- ja potilasvahinkolautakunnasta"
  englishTitle := "Act on the Traffic and Patient Injury Board"
  eliUri := "http://data.finlex.fi/eli/sd/2019/959/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/959/fin@20250756"
  rank := .actOfParliament
}

def hypoteekkiyhdistyslaki : StatuteId := {
  sdkNumber := "936", year := 1978
  finnishTitle := "Laki hypoteekkiyhdistyksistä"
  englishTitle := "Mortgage Societies Act"
  eliUri := "http://data.finlex.fi/eli/sd/1978/936/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1978/936/fin@20220665"
  rank := .actOfParliament
}

def luotonhallinnoijalaki : StatuteId := {
  sdkNumber := "161", year := 2025
  finnishTitle := "Laki luotonostajista ja luotonhallinnoijista"
  englishTitle := "Act on Credit Servicers and Credit Purchasers"
  eliUri := "http://data.finlex.fi/eli/sd/2025/161/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2025/161/fin@"
  rank := .actOfParliament
}

def yrityspalveluasiakastietolaki : StatuteId := {
  sdkNumber := "293", year := 2017
  finnishTitle := "Laki yrityspalvelujen asiakastietojärjestelmästä"
  englishTitle := "Act on the Enterprise Services Client Information System"
  eliUri := "http://data.finlex.fi/eli/sd/2017/293/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/293/fin@20251463"
  rank := .actOfParliament
}

def asuntoluottovalittajalaki : StatuteId := {
  sdkNumber := "852", year := 2016
  finnishTitle := "Laki asunto-omaisuuteen liittyvien kuluttajaluottojen välittäjistä"
  englishTitle := "Act on Mortgage Credit Intermediaries"
  eliUri := "http://data.finlex.fi/eli/sd/2016/852/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/852/fin@20260034"
  rank := .actOfParliament
}

def pankkitilivalvontajarjestelmalaki : StatuteId := {
  sdkNumber := "571", year := 2019
  finnishTitle := "Laki pankki- ja maksutilien valvontajärjestelmästä"
  englishTitle := "Act on the Bank and Payment Accounts Monitoring System"
  eliUri := "http://data.finlex.fi/eli/sd/2019/571/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/571/fin@20261068"
  rank := .actOfParliament
}

def teollisuussijoituslaki : StatuteId := {
  sdkNumber := "1352", year := 1999
  finnishTitle := "Laki Suomen Teollisuussijoitus Oy -nimisestä valtionyhtiöstä"
  englishTitle := "Act on Finnish Industry Investment Ltd (Tesi)"
  eliUri := "http://data.finlex.fi/eli/sd/1999/1352/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1999/1352/fin@20250012"
  rank := .actOfParliament
}

def euperintoasetuslaki : StatuteId := {
  sdkNumber := "682", year := 2015
  finnishTitle := "Laki perintöasioista annetun Euroopan parlamentin ja neuvoston asetuksen soveltamisesta"
  englishTitle := "Act on Application of the EU Succession Regulation"
  eliUri := "http://data.finlex.fi/eli/sd/2015/682/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/682/fin@20191152"
  rank := .actOfParliament
}

def kuluttajaneuvontalaki : StatuteId := {
  sdkNumber := "800", year := 2008
  finnishTitle := "Laki kuluttajaneuvonnasta"
  englishTitle := "Act on Consumer Advisory Services"
  eliUri := "http://data.finlex.fi/eli/sd/2008/800/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/800/fin@20120676"
  rank := .actOfParliament
}

def oikeushallinnontietojarjestelmalaki : StatuteId := {
  sdkNumber := "372", year := 2010
  finnishTitle := "Laki oikeushallinnon valtakunnallisesta tietojärjestelmästä"
  englishTitle := "Act on the National Information System of the Judicial Administration"
  eliUri := "http://data.finlex.fi/eli/sd/2010/372/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/372/fin@20190035"
  rank := .actOfParliament
}

def lautamieslaki : StatuteId := {
  sdkNumber := "675", year := 2016
  finnishTitle := "Laki käräjäoikeuden lautamiehistä"
  englishTitle := "Act on Lay Judges of District Courts"
  eliUri := "http://data.finlex.fi/eli/sd/2016/675/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/675/fin@20200848"
  rank := .actOfParliament
}

def konkurssijasaneerausrekisterilaki : StatuteId := {
  sdkNumber := "137", year := 2004
  finnishTitle := "Laki konkurssi- ja yrityssaneerausrekisteristä"
  englishTitle := "Act on the Register of Bankruptcies and Restructurings"
  eliUri := "http://data.finlex.fi/eli/sd/2004/137/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/137/fin@20260384"
  rank := .actOfParliament
}

def velkajarjestelyrekisterilaki : StatuteId := {
  sdkNumber := "368", year := 2017
  finnishTitle := "Laki velkajärjestelyrekisteristä"
  englishTitle := "Act on the Register of Debt Adjustments"
  eliUri := "http://data.finlex.fi/eli/sd/2017/368/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/368/fin@20260386"
  rank := .actOfParliament
}

def liiketoimintakieltolaki : StatuteId := {
  sdkNumber := "1059", year := 1985
  finnishTitle := "Laki liiketoimintakiellosta"
  englishTitle := "Act on Business Prohibitions"
  eliUri := "http://data.finlex.fi/eli/sd/1985/1059/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1985/1059/fin@20260796"
  rank := .actOfParliament
}

def tuomioistuinharjoittelulaki : StatuteId := {
  sdkNumber := "674", year := 2016
  finnishTitle := "Laki tuomioistuinharjoittelusta"
  englishTitle := "Act on Court Training"
  eliUri := "http://data.finlex.fi/eli/sd/2016/674/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/674/fin@20260401"
  rank := .actOfParliament
}

def eutaytantoonpanoperustelaki : StatuteId := {
  sdkNumber := "825", year := 2005
  finnishTitle := "Laki riitauttamattomia vaatimuksia koskevasta eurooppalaisesta täytäntöönpanoperusteesta"
  englishTitle := "Act on the European Enforcement Order for Uncontested Claims"
  eliUri := "http://data.finlex.fi/eli/sd/2005/825/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2005/825/fin@"
  rank := .actOfParliament
}

def euelatusapuasetuslaki : StatuteId := {
  sdkNumber := "1077", year := 2010
  finnishTitle := "Laki elatusvelvoitteita koskevan neuvoston asetuksen ja elatusavun kansainvälisestä perinnästä tehdyn yleissopimuksen soveltamisesta"
  englishTitle := "Act on Application of the EU Maintenance Regulation"
  eliUri := "http://data.finlex.fi/eli/sd/2010/1077/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1077/fin@20130298"
  rank := .actOfParliament
}

def kemiallisetaseetlaki : StatuteId := {
  sdkNumber := "346", year := 1997
  finnishTitle := "Laki kemiallisten aseiden kehittämisen, tuotannon, varastoinnin ja käytön kieltämistä sekä niiden hävittämistä koskevan yleissopimuksen eräiden määräysten hyväksymisestä ja sen soveltamisesta"
  englishTitle := "Act on Implementation of the Chemical Weapons Convention"
  eliUri := "http://data.finlex.fi/eli/sd/1997/346/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1997/346/fin@20250533"
  rank := .actOfParliament
}

def eusuojelumaarayslaki : StatuteId := {
  sdkNumber := "227", year := 2015
  finnishTitle := "Laki yksityisoikeuden alalla määrättyjen suojelutoimenpiteiden vastavuoroisesta tunnustamisesta annetun Euroopan parlamentin ja neuvoston asetuksen soveltamisesta"
  englishTitle := "Act on Implementation of the European Protection Order Directive"
  eliUri := "http://data.finlex.fi/eli/sd/2015/227/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/227/fin@20190637"
  rank := .actOfParliament
}

def puolustusvoimienvirkaapulaki : StatuteId := {
  sdkNumber := "342", year := 2022
  finnishTitle := "Laki Puolustusvoimien virka-avusta poliisille"
  englishTitle := "Act on Executive Assistance by the Defence Forces to the Police"
  eliUri := "http://data.finlex.fi/eli/sd/2022/342/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2022/342/fin@20260423"
  rank := .actOfParliament
}

def eppolaki : StatuteId := {
  sdkNumber := "66", year := 2021
  finnishTitle := "Laki Suomen osallistumisesta Euroopan syyttäjänviraston (EPPO) toimintaan"
  englishTitle := "Act on Finland's Participation in the European Public Prosecutor's Office (EPPO)"
  eliUri := "http://data.finlex.fi/eli/sd/2021/66/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/66/fin@20220492"
  rank := .actOfParliament
}

def europollaki : StatuteId := {
  sdkNumber := "214", year := 2017
  finnishTitle := "Laki Euroopan unionin lainvalvontayhteistyövirastosta"
  englishTitle := "Act on the European Union Agency for Law Enforcement Cooperation (Europol)"
  eliUri := "http://data.finlex.fi/eli/sd/2017/214/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/214/fin@"
  rank := .actOfParliament
}

def eucrislaki : StatuteId := {
  sdkNumber := "214", year := 2012
  finnishTitle := "Laki rikosrekisteritietojen säilyttämisestä ja luovuttamisesta Suomen ja muiden Euroopan unionin jäsenvaltioiden välillä"
  englishTitle := "Act on Storage and Transfer of Criminal Records Data Between Finland and Other EU Member States"
  eliUri := "http://data.finlex.fi/eli/sd/2012/214/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/214/fin@20250312"
  rank := .actOfParliament
}

def valvottukoevapaustalaki : StatuteId := {
  sdkNumber := "629", year := 2013
  finnishTitle := "Laki valvotusta koevapaudesta"
  englishTitle := "Act on Supervised Probationary Freedom"
  eliUri := "http://data.finlex.fi/eli/sd/2013/629/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/629/fin@20260881"
  rank := .actOfParliament
}

def pohjoismainenrangaistuslaki : StatuteId := {
  sdkNumber := "326", year := 1963
  finnishTitle := "Laki Suomen ja muiden pohjoismaiden välisestä yhteistoiminnasta rikosasioissa annettujen tuomioiden täytäntöönpanossa"
  englishTitle := "Act on Cooperation Between Finland and Other Nordic Countries in Enforcement of Criminal Judgments"
  eliUri := "http://data.finlex.fi/eli/sd/1963/326/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1963/326/fin@20250484"
  rank := .actOfParliament
}

def kvrangaistustaytantoonpanolaki : StatuteId := {
  sdkNumber := "21", year := 1987
  finnishTitle := "Laki kansainvälisestä yhteistoiminnasta eräiden rikosoikeudellisten seuraamusten täytäntöönpanossa"
  englishTitle := "Act on International Cooperation in the Enforcement of Certain Penal Sanctions"
  eliUri := "http://data.finlex.fi/eli/sd/1987/21/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1987/21/fin@20250548"
  rank := .actOfParliament
}

def eusakkotunnustamislaki : StatuteId := {
  sdkNumber := "231", year := 2007
  finnishTitle := "Laki vastavuoroisen tunnustamisen periaatteen soveltamisesta taloudellisiin seuraamuksiin tehdyn puitepäätöksen lainsäädännön alaan kuuluvien säännösten kansallisesta täytäntöönpanosta ja puitepäätöksen soveltamisesta"
  englishTitle := "Act on Implementation of EU Framework Decision on Mutual Recognition of Financial Penalties"
  eliUri := "http://data.finlex.fi/eli/sd/2007/231/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/231/fin@20250486"
  rank := .actOfParliament
}

def yritysryhmaytlaki : StatuteId := {
  sdkNumber := "335", year := 2007
  finnishTitle := "Laki yhteistoiminnasta suomalaisissa ja yhteisönlaajuisissa yritysryhmissä"
  englishTitle := "Act on Co-operation within Finnish and Community-Scale Groups of Undertakings (EWC)"
  eliUri := "http://data.finlex.fi/eli/sd/2007/335/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/335/fin@20260954"
  rank := .actOfParliament
}

def se_henkilostoedustuslaki : StatuteId := {
  sdkNumber := "758", year := 2004
  finnishTitle := "Laki henkilöstöedustuksesta eurooppayhtiössä ja eurooppaosuuskunnassa sekä työnantajavelvoitteista ja henkilöstöedustuksesta rajat ylittävissä yritysjärjestelyissä"
  englishTitle := "Act on Employee Involvement in European Companies (SE)"
  eliUri := "http://data.finlex.fi/eli/sd/2004/758/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2004/758/fin@20260955"
  rank := .actOfParliament
}

def lisaelakesaatiolaki : StatuteId := {
  sdkNumber := "947", year := 2021
  finnishTitle := "Laki lisäeläkesäätiöistä ja lisäeläkekassoista"
  englishTitle := "Supplementary Pension Foundations and Supplementary Pension Funds Act"
  eliUri := "http://data.finlex.fi/eli/sd/2021/947/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/947/fin@20240990"
  rank := .actOfParliament
}

def tyosuojelurahastolaki : StatuteId := {
  sdkNumber := "407", year := 1979
  finnishTitle := "Työsuojelurahastolaki"
  englishTitle := "Act on the Finnish Work Environment Fund"
  eliUri := "http://data.finlex.fi/eli/sd/1979/407/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1979/407/fin@20191417"
  rank := .actOfParliament
}

def asbestipurkutyolaki : StatuteId := {
  sdkNumber := "684", year := 2015
  finnishTitle := "Laki eräistä asbestipurkutyötä koskevista vaatimuksista"
  englishTitle := "Act on Certain Requirements Concerning Asbestos Removal Work"
  eliUri := "http://data.finlex.fi/eli/sd/2015/684/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/684/fin@20250985"
  rank := .actOfParliament
}

def laivavaentyoelinolotlaki : StatuteId := {
  sdkNumber := "395", year := 2012
  finnishTitle := "Laki laivaväen työ- ja asuinympäristöstä sekä ruokahuollosta aluksella"
  englishTitle := "Act on the Working and Living Environment and Catering for Seafarers on Board Ships"
  eliUri := "http://data.finlex.fi/eli/sd/2012/395/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/395/fin@20191222"
  rank := .actOfParliament
}

def tutkijajaopiskelijalaki : StatuteId := {
  sdkNumber := "719", year := 2018
  finnishTitle := "Laki kolmansien maiden kansalaisten maahantulon ja oleskelun edellytyksistä tutkimuksen, opiskelun, työharjoittelun ja vapaaehtoistoiminnan perusteella"
  englishTitle := "Act on the Conditions of Entry and Residence of Third-Country Nationals for Research, Studies and Training"
  eliUri := "http://data.finlex.fi/eli/sd/2018/719/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/719/fin@20261106"
  rank := .actOfParliament
}

def ict_siirtolaki : StatuteId := {
  sdkNumber := "908", year := 2017
  finnishTitle := "Laki kolmansien maiden kansalaisten maahantulon ja oleskelun edellytyksistä yrityksen sisäisen siirron yhteydessä"
  englishTitle := "Act on Conditions of Entry and Residence of Third-Country Nationals in the Framework of an Intra-Corporate Transfer (ICT)"
  eliUri := "http://data.finlex.fi/eli/sd/2017/908/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/908/fin@20250257"
  rank := .actOfParliament
}

def tapaturmakuntoutuslaki : StatuteId := {
  sdkNumber := "625", year := 1991
  finnishTitle := "Laki tapaturmavakuutuslain perusteella korvattavasta kuntoutuksesta"
  englishTitle := "Act on Rehabilitation Compensated under Accident Insurance"
  eliUri := "http://data.finlex.fi/eli/sd/1991/625/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1991/625/fin@20141223"
  rank := .actOfParliament
}

def kotimaanliikennemerityoaikalaki : StatuteId := {
  sdkNumber := "248", year := 1982
  finnishTitle := "Laki työajasta kotimaanliikenteen aluksissa"
  englishTitle := "Act on Working Hours on Vessels in Domestic Traffic"
  eliUri := "http://data.finlex.fi/eli/sd/1982/248/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1982/248/fin@20220676"
  rank := .actOfParliament
}

def ehkaisevapaihdetyolaki : StatuteId := {
  sdkNumber := "523", year := 2015
  finnishTitle := "Laki ehkäisevän päihdetyön järjestämisestä"
  englishTitle := "Act on Organising Preventive Substance Abuse Work"
  eliUri := "http://data.finlex.fi/eli/sd/2015/523/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2015/523/fin@20250746"
  rank := .actOfParliament
}

def paihdehuoltolaki : StatuteId := {
  sdkNumber := "41", year := 1986
  finnishTitle := "Päihdehuoltolaki"
  englishTitle := "Act on Welfare for Substance Abusers"
  eliUri := "http://data.finlex.fi/eli/sd/1986/41/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1986/41/fin@20221284"
  rank := .actOfParliament
}

def kehitysvammalaki : StatuteId := {
  sdkNumber := "519", year := 1977
  finnishTitle := "Laki kehitysvammaisten erityishuollosta"
  englishTitle := "Act on Special Care for People with Intellectual Disabilities"
  eliUri := "http://data.finlex.fi/eli/sd/1977/519/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1977/519/fin@20250750"
  rank := .actOfParliament
}

def kuntouttavatyotoimintalaki : StatuteId := {
  sdkNumber := "189", year := 2001
  finnishTitle := "Laki kuntouttavasta työtoiminnasta"
  englishTitle := "Act on Rehabilitative Work Experience"
  eliUri := "http://data.finlex.fi/eli/sd/2001/189/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/189/fin@20260067"
  rank := .actOfParliament
}

def kliininenlaaketutkimuslaki : StatuteId := {
  sdkNumber := "983", year := 2021
  finnishTitle := "Laki kliinisestä lääketutkimuksesta"
  englishTitle := "Clinical Trials Act"
  eliUri := "http://data.finlex.fi/eli/sd/2021/983/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/983/fin@20251160"
  rank := .actOfParliament
}

def sotilasvammalaki : StatuteId := {
  sdkNumber := "404", year := 1948
  finnishTitle := "Sotilasvammalaki"
  englishTitle := "Military Injuries Act"
  eliUri := "http://data.finlex.fi/eli/sd/1948/404/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1948/404/fin@20240118"
  rank := .actOfParliament
}

def rintamasotilaselakelaki : StatuteId := {
  sdkNumber := "119", year := 1977
  finnishTitle := "Rintamasotilaseläkelaki"
  englishTitle := "Front-Veterans' Pension Act"
  eliUri := "http://data.finlex.fi/eli/sd/1977/119/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1977/119/fin@20240012"
  rank := .actOfParliament
}

def terveyshenkilorekisterilaki : StatuteId := {
  sdkNumber := "556", year := 1989
  finnishTitle := "Laki terveydenhuollon valtakunnallisista henkilörekistereistä"
  englishTitle := "Act on National Personal Registers for Health Care"
  eliUri := "http://data.finlex.fi/eli/sd/1989/556/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1989/556/fin@19930038"
  rank := .actOfParliament
}

def turvakotilaki : StatuteId := {
  sdkNumber := "1354", year := 2014
  finnishTitle := "Laki valtion varoista maksettavasta korvauksesta turvakotipalvelun tuottajalle"
  englishTitle := "Act on State Compensation for Providers of Shelter Services"
  eliUri := "http://data.finlex.fi/eli/sd/2014/1354/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1354/fin@20250777"
  rank := .actOfParliament
}

def vammaistentulkkauspalvelulaki : StatuteId := {
  sdkNumber := "133", year := 2010
  finnishTitle := "Laki vammaisten henkilöiden tulkkauspalvelusta"
  englishTitle := "Act on Interpretation Services for Persons with Disabilities"
  eliUri := "http://data.finlex.fi/eli/sd/2010/133/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/133/fin@20260630"
  rank := .actOfParliament
}

def tuvalaki : StatuteId := {
  sdkNumber := "1215", year := 2020
  finnishTitle := "Laki tutkintokoulutukseen valmentavasta koulutuksesta"
  englishTitle := "Act on Preparatory Education for Programmes Leading to an Upper Secondary Qualification (TUVA)"
  eliUri := "http://data.finlex.fi/eli/sd/2020/1215/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/1215/fin@20250613"
  rank := .actOfParliament
}

def opiskelijahuoltolaki : StatuteId := {
  sdkNumber := "1287", year := 2013
  finnishTitle := "Oppilas- ja opiskelijahuoltolaki"
  englishTitle := "Pupil and Student Welfare Act"
  eliUri := "http://data.finlex.fi/eli/sd/2013/1287/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/1287/fin@20251398"
  rank := .actOfParliament
}

def taiteilijaapurahalaki : StatuteId := {
  sdkNumber := "734", year := 1969
  finnishTitle := "Laki valtion taiteilija-apurahoista"
  englishTitle := "Act on State Artist Grants"
  eliUri := "http://data.finlex.fi/eli/sd/1969/734/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1969/734/fin@20160936"
  rank := .actOfParliament
}

def eurooppalainenkoulu_helsinkilaki : StatuteId := {
  sdkNumber := "1463", year := 2007
  finnishTitle := "Laki Helsingin eurooppalaisesta koulusta"
  englishTitle := "Act on the European School of Helsinki"
  eliUri := "http://data.finlex.fi/eli/sd/2007/1463/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1463/fin@20210688"
  rank := .actOfParliament
}

def saamelaiskoulutuskeskuslaki : StatuteId := {
  sdkNumber := "252", year := 2010
  finnishTitle := "Laki Saamelaisalueen koulutuskeskuksesta"
  englishTitle := "Act on the Sámi Education Institute"
  eliUri := "http://data.finlex.fi/eli/sd/2010/252/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/252/fin@20201227"
  rank := .actOfParliament
}

def esittavantaiteenedistamislaki : StatuteId := {
  sdkNumber := "1082", year := 2020
  finnishTitle := "Laki esittävän taiteen edistämisestä"
  englishTitle := "Act on State Funding for the Promotion of Performing Arts"
  eliUri := "http://data.finlex.fi/eli/sd/2020/1082/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/1082/fin@20230322"
  rank := .actOfParliament
}

def celialaki : StatuteId := {
  sdkNumber := "638", year := 1996
  finnishTitle := "Laki näkövammaisten kirjastosta"
  englishTitle := "Act on the Library for the Visually Impaired (Celia)"
  eliUri := "http://data.finlex.fi/eli/sd/1996/638/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1996/638/fin@20161291"
  rank := .actOfParliament
}

def jotpalaki : StatuteId := {
  sdkNumber := "682", year := 2021
  finnishTitle := "Laki Jatkuvan oppimisen ja työllisyyden palvelukeskuksesta"
  englishTitle := "Act on the Service Centre for Continuous Learning and Employment (JOTPA)"
  eliUri := "http://data.finlex.fi/eli/sd/2021/682/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/682/fin@20250607"
  rank := .actOfParliament
}

def yliopistolainvoimaantulolaki : StatuteId := {
  sdkNumber := "559", year := 2009
  finnishTitle := "Laki yliopistolain voimaanpanosta"
  englishTitle := "Act on Implementing the Universities Act"
  eliUri := "http://data.finlex.fi/eli/sd/2009/559/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/559/fin@"
  rank := .actOfParliament
}

def ylimaarainentaiteilijaelakelaki : StatuteId := {
  sdkNumber := "194", year := 2016
  finnishTitle := "Laki ylimääräisistä taiteilijaeläkkeistä"
  englishTitle := "Act on Supplementary State Artist Pensions"
  eliUri := "http://data.finlex.fi/eli/sd/2016/194/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/194/fin@"
  rank := .actOfParliament
}

def yhteisaluelaki : StatuteId := {
  sdkNumber := "758", year := 1989
  finnishTitle := "Yhteisaluelaki"
  englishTitle := "Jointly Owned Areas Act"
  eliUri := "http://data.finlex.fi/eli/sd/1989/758/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1989/758/fin@20260466"
  rank := .actOfParliament
}

def maaaineslaki : StatuteId := {
  sdkNumber := "555", year := 1981
  finnishTitle := "Maa-aineslaki"
  englishTitle := "Land Extraction Act"
  eliUri := "http://data.finlex.fi/eli/sd/1981/555/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1981/555/fin@20261028"
  rank := .actOfParliament
}

def ulkoilulaki : StatuteId := {
  sdkNumber := "606", year := 1973
  finnishTitle := "Ulkoilulaki"
  englishTitle := "Outdoor Recreation Act"
  eliUri := "http://data.finlex.fi/eli/sd/1973/606/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1973/606/fin@20250813"
  rank := .actOfParliament
}

def tilusjarjestelytukilaki : StatuteId := {
  sdkNumber := "1425", year := 2014
  finnishTitle := "Laki FLEGT-lupajärjestelmästä"
  englishTitle := "Act on Support for Land Consolidation"
  eliUri := "http://data.finlex.fi/eli/sd/2014/1425/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2014/1425/fin@20210492"
  rank := .actOfParliament
}

def vuokraasuntovaltiontakauslaki : StatuteId := {
  sdkNumber := "856", year := 2008
  finnishTitle := "Laki vuokra-asuntojen rakentamislainojen valtiontakauksesta"
  englishTitle := "Act on State Guarantees for Rental Housing Construction Loans"
  eliUri := "http://data.finlex.fi/eli/sd/2008/856/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/856/fin@20251485"
  rank := .actOfParliament
}

def lyhytaikainenkorkotukilaki : StatuteId := {
  sdkNumber := "574", year := 2016
  finnishTitle := "Laki vuokratalojen rakentamislainojen lyhytaikaisesta korkotuesta"
  englishTitle := "Act on Short-Term Interest Subsidy for Rental Housing Construction Loans"
  eliUri := "http://data.finlex.fi/eli/sd/2016/574/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/574/fin@20251482"
  rank := .actOfParliament
}

def kiinteistotietojarjestelmalaki : StatuteId := {
  sdkNumber := "453", year := 2002
  finnishTitle := "Laki kiinteistötietojärjestelmästä ja siitä tuotettavasta tietopalvelusta"
  englishTitle := "Act on the Land Information System and Related Information Service (KTJ)"
  eliUri := "http://data.finlex.fi/eli/sd/2002/453/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/453/fin@20250654"
  rank := .actOfParliament
}

def ryhtilaki : StatuteId := {
  sdkNumber := "431", year := 2023
  finnishTitle := "Laki rakennetun ympäristön tietojärjestelmästä"
  englishTitle := "Act on the Built Environment Information System (Ryhti)"
  eliUri := "http://data.finlex.fi/eli/sd/2023/431/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/431/fin@20250807"
  rank := .actOfParliament
}

def verkkoinfrayhteisrakentamislaki : StatuteId := {
  sdkNumber := "276", year := 2016
  finnishTitle := "Laki verkkoinfrastruktuurin yhteisrakentamisesta ja -käytöstä"
  englishTitle := "Act on Joint Construction and Use of Network Infrastructure"
  eliUri := "http://data.finlex.fi/eli/sd/2016/276/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/276/fin@20191543"
  rank := .actOfParliament
}

def maakaarenvoimaanpanolaki : StatuteId := {
  sdkNumber := "541", year := 1995
  finnishTitle := "Laki maakaaren voimaanpanosta"
  englishTitle := "Act on Implementing the Code of Real Estate"
  eliUri := "http://data.finlex.fi/eli/sd/1995/541/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1995/541/fin@20241046"
  rank := .actOfParliament
}

def ruokavirastolaki : StatuteId := {
  sdkNumber := "371", year := 2018
  finnishTitle := "Laki Ruokavirastosta"
  englishTitle := "Act on the Finnish Food Authority (Ruokavirasto)"
  eliUri := "http://data.finlex.fi/eli/sd/2018/371/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/371/fin@20250670"
  rank := .actOfParliament
}

def maataloudenrakennetukilaki : StatuteId := {
  sdkNumber := "1476", year := 2007
  finnishTitle := "Laki maatalouden rakennetuista"
  englishTitle := "Act on Structural Support for Agriculture"
  eliUri := "http://data.finlex.fi/eli/sd/2007/1476/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2007/1476/fin@20260832"
  rank := .actOfParliament
}

def maataloudenmarkkinajarjestelylaki : StatuteId := {
  sdkNumber := "999", year := 2012
  finnishTitle := "Laki maataloustuotteiden markkinajärjestelystä"
  englishTitle := "Act on Common Organisation of Agricultural Markets"
  eliUri := "http://data.finlex.fi/eli/sd/2012/999/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/999/fin@20260834"
  rank := .actOfParliament
}

def elaintenkuljetuslaki : StatuteId := {
  sdkNumber := "1429", year := 2006
  finnishTitle := "Laki eläinten kuljetuksesta"
  englishTitle := "Act on the Transport of Animals"
  eliUri := "http://data.finlex.fi/eli/sd/2006/1429/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2006/1429/fin@20250640"
  rank := .actOfParliament
}

def elainlaakintahuoltolaki : StatuteId := {
  sdkNumber := "285", year := 2023
  finnishTitle := "Eläinlääkintähuoltolaki"
  englishTitle := "Veterinary Care Act"
  eliUri := "http://data.finlex.fi/eli/sd/2023/285/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2023/285/fin@20250630"
  rank := .actOfParliament
}

def elintarvikemarkkinalaki : StatuteId := {
  sdkNumber := "1121", year := 2018
  finnishTitle := "Elintarvikemarkkinalaki"
  englishTitle := "Food Market Act"
  eliUri := "http://data.finlex.fi/eli/sd/2018/1121/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/1121/fin@20260509"
  rank := .actOfParliament
}

def metsanviljelyaineistolaki : StatuteId := {
  sdkNumber := "241", year := 2002
  finnishTitle := "Laki metsänviljelyaineiston kaupasta"
  englishTitle := "Act on Trade in Forest Reproductive Material"
  eliUri := "http://data.finlex.fi/eli/sd/2002/241/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2002/241/fin@20210031"
  rank := .actOfParliament
}

def puutavaranmarkkinoillesaattamislaki : StatuteId := {
  sdkNumber := "897", year := 2013
  finnishTitle := "Laki puutavaran ja puutuotteiden markkinoille saattamisesta"
  englishTitle := "Act on Placing Timber and Timber Products on the Market"
  eliUri := "http://data.finlex.fi/eli/sd/2013/897/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/897/fin@20260642"
  rank := .actOfParliament
}

def porotalousrahoituslaki : StatuteId := {
  sdkNumber := "986", year := 2011
  finnishTitle := "Laki porotalouden ja luontaiselinkeinojen rakennetuista"
  englishTitle := "Act on Financing of Reindeer Husbandry and Natural Livelihoods"
  eliUri := "http://data.finlex.fi/eli/sd/2011/986/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/986/fin@20260836"
  rank := .actOfParliament
}

def maataloustukientoimeenpanolaki : StatuteId := {
  sdkNumber := "192", year := 2013
  finnishTitle := "Laki maatalouden tukien toimeenpanosta"
  englishTitle := "Act on Implementation of Agricultural Support"
  eliUri := "http://data.finlex.fi/eli/sd/2013/192/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/192/fin@20211072"
  rank := .actOfParliament
}

def laivavaenlaakarintarkastuslaki : StatuteId := {
  sdkNumber := "1171", year := 2010
  finnishTitle := "Laki laivaväen lääkärintarkastuksista"
  englishTitle := "Act on Medical Examinations of Seafarers"
  eliUri := "http://data.finlex.fi/eli/sd/2010/1171/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/1171/fin@20220613"
  rank := .actOfParliament
}

def saaristolaki : StatuteId := {
  sdkNumber := "494", year := 1981
  finnishTitle := "Laki saariston kehityksen edistämisestä"
  englishTitle := "Act on Promoting the Development of the Archipelago"
  eliUri := "http://data.finlex.fi/eli/sd/1981/494/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1981/494/fin@20260691"
  rank := .actOfParliament
}

def yksittaishyvaksyntalaki : StatuteId := {
  sdkNumber := "958", year := 2013
  finnishTitle := "Laki ajoneuvojen yksittäishyväksynnän järjestämisestä"
  englishTitle := "Act on Single-Vehicle Approval Activities"
  eliUri := "http://data.finlex.fi/eli/sd/2013/958/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/958/fin@20250174"
  rank := .actOfParliament
}

def puhtaat_ajoneuvot_hankintalaki : StatuteId := {
  sdkNumber := "740", year := 2021
  finnishTitle := "Laki ajoneuvo- ja liikennepalveluhankintojen ympäristö- ja energiatehokkuusvaatimuksista"
  englishTitle := "Act on Environmental and Energy Efficiency Requirements for Vehicles in Public Procurement"
  eliUri := "http://data.finlex.fi/eli/sd/2021/740/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2021/740/fin@20240477"
  rank := .actOfParliament
}

def jakeluinfralaki : StatuteId := {
  sdkNumber := "478", year := 2017
  finnishTitle := "Laki liikenteessä käytettävien vaihtoehtoisten polttoaineiden jakelusta"
  englishTitle := "Act on Distribution of Alternative Fuels Infrastructure"
  eliUri := "http://data.finlex.fi/eli/sd/2017/478/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/478/fin@20191533"
  rank := .actOfParliament
}

def fintrafficlaki : StatuteId := {
  sdkNumber := "574", year := 2018
  finnishTitle := "Laki Liikenneviraston liikenteenohjaus- ja hallintapalveluiden muuttamisesta osakeyhtiöksi"
  englishTitle := "Act on Traffic Management Company"
  eliUri := "http://data.finlex.fi/eli/sd/2018/574/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/574/fin@"
  rank := .actOfParliament
}

def oljyvahinkojentorjuntalaki : StatuteId := {
  sdkNumber := "1673", year := 2009
  finnishTitle := "Öljyvahinkojen torjuntalaki"
  englishTitle := "Act on Combating Oil Pollution"
  eliUri := "http://data.finlex.fi/eli/sd/2009/1673/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/1673/fin@20180359"
  rank := .actOfParliament
}

def laivavarustelaki : StatuteId := {
  sdkNumber := "1503", year := 2011
  finnishTitle := "Laivavarustelaki"
  englishTitle := "Act on Marine Equipment"
  eliUri := "http://data.finlex.fi/eli/sd/2011/1503/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/1503/fin@20220259"
  rank := .actOfParliament
}

def lentoliikenteenpaastokauppalaki : StatuteId := {
  sdkNumber := "34", year := 2010
  finnishTitle := "Laki lentoliikenteen päästökaupasta"
  englishTitle := "Act on Emissions Trading in Aviation"
  eliUri := "http://data.finlex.fi/eli/sd/2010/34/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/34/fin@20191530"
  rank := .actOfParliament
}

def merimieskatselmuslaki : StatuteId := {
  sdkNumber := "1005", year := 1986
  finnishTitle := "Merimieskatselmuslaki"
  englishTitle := "Seamen's Signing-on Act"
  eliUri := "http://data.finlex.fi/eli/sd/1986/1005/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/1986/1005/fin@19990644"
  rank := .actOfParliament
}

def cemerkintalaki : StatuteId := {
  sdkNumber := "187", year := 2010
  finnishTitle := "Laki CE-merkintärikkomuksesta"
  englishTitle := "Act on CE Marking Infringement"
  eliUri := "http://data.finlex.fi/eli/sd/2010/187/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2010/187/fin@"
  rank := .actOfParliament
}

def kuluttajatuoteturvallisuuslaki : StatuteId := {
  sdkNumber := "184", year := 2025
  finnishTitle := "Laki kuluttajatuotteiden turvallisuudesta"
  englishTitle := "Product Safety Act (GPSR)"
  eliUri := "http://data.finlex.fi/eli/sd/2025/184/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2025/184/fin@20250495"
  rank := .actOfParliament
}

def kuluttajapalveluturvallisuuslaki : StatuteId := {
  sdkNumber := "185", year := 2025
  finnishTitle := "Laki kulutuspalvelujen turvallisuudesta"
  englishTitle := "Consumer Services Safety Act"
  eliUri := "http://data.finlex.fi/eli/sd/2025/185/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2025/185/fin@20250496"
  rank := .actOfParliament
}

def hansellaki : StatuteId := {
  sdkNumber := "1096", year := 2008
  finnishTitle := "Laki Hansel Oy -nimisestä osakeyhtiöstä"
  englishTitle := "Act on Hansel Ltd (Central Purchasing Body)"
  eliUri := "http://data.finlex.fi/eli/sd/2008/1096/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/1096/fin@20220645"
  rank := .actOfParliament
}

def koeelainlaki : StatuteId := {
  sdkNumber := "497", year := 2013
  finnishTitle := "Laki tieteellisiin tai opetustarkoituksiin käytettävien eläinten suojelusta"
  englishTitle := "Act on the Protection of Animals Used for Scientific or Educational Purposes"
  eliUri := "http://data.finlex.fi/eli/sd/2013/497/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/497/fin@20250674"
  rank := .actOfParliament
}

def geenivaralaki : StatuteId := {
  sdkNumber := "394", year := 2016
  finnishTitle := "Laki biologista monimuotoisuutta koskevaan yleissopimukseen liittyvän Nagoyan pöytäkirjan täytäntöönpanosta"
  englishTitle := "Act on Implementation of the Nagoya Protocol on Genetic Resources"
  eliUri := "http://data.finlex.fi/eli/sd/2016/394/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/394/fin@"
  rank := .actOfParliament
}

def palvelusetelilaki : StatuteId := {
  sdkNumber := "569", year := 2009
  finnishTitle := "Laki sosiaali- ja terveydenhuollon palvelusetelistä"
  englishTitle := "Act on Service Vouchers in Social Welfare and Health Care"
  eliUri := "http://data.finlex.fi/eli/sd/2009/569/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2009/569/fin@20220601"
  rank := .actOfParliament
}

def lupajavalvontavirastolaki : StatuteId := {
  sdkNumber := "530", year := 2025
  finnishTitle := "Laki Lupa- ja valvontavirastosta"
  englishTitle := "Act on the Finnish Supervisory Agency (Lupa- ja valvontavirasto)"
  eliUri := "http://data.finlex.fi/eli/sd/2025/530/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2025/530/fin@"
  rank := .actOfParliament
}

def elinvoimakeskuslaki : StatuteId := {
  sdkNumber := "531", year := 2025
  finnishTitle := "Laki elinvoimakeskuksista sekä Työllisyys-, kehittämis- ja hallintokeskuksesta"
  englishTitle := "Act on Vitality Centres (Elinvoimakeskukset)"
  eliUri := "http://data.finlex.fi/eli/sd/2025/531/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2025/531/fin@20261201"
  rank := .actOfParliament
}

def parisuhdelaki : StatuteId := {
  sdkNumber := "950", year := 2001
  finnishTitle := "Laki rekisteröidystä parisuhteesta"
  englishTitle := "Act on Registered Partnerships"
  eliUri := "http://data.finlex.fi/eli/sd/2001/950/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2001/950/fin@20220779"
  rank := .actOfParliament
}

def kaasulaitelaki : StatuteId := {
  sdkNumber := "502", year := 2018
  finnishTitle := "Kaasulaitelaki"
  englishTitle := "Gas Appliances Act"
  eliUri := "http://data.finlex.fi/eli/sd/2018/502/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/502/fin@20230228"
  rank := .actOfParliament
}

def henkilonsuojainlaki : StatuteId := {
  sdkNumber := "218", year := 2018
  finnishTitle := "Laki kuluttajien käyttöön tarkoitetuista henkilönsuojaimista"
  englishTitle := "Act on Personal Protective Equipment"
  eliUri := "http://data.finlex.fi/eli/sd/2018/218/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2018/218/fin@20220255"
  rank := .actOfParliament
}

def kriisinhallintatapaturmalaki : StatuteId := {
  sdkNumber := "1522", year := 2016
  finnishTitle := "Laki tapaturman ja palvelussairauden korvaamisesta kriisinhallintatehtävässä"
  englishTitle := "Act on Compensation for Accidents in Crisis Management Duties"
  eliUri := "http://data.finlex.fi/eli/sd/2016/1522/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2016/1522/fin@20251401"
  rank := .actOfParliament
}

def tuulivoimakompensaatiolaki : StatuteId := {
  sdkNumber := "490", year := 2013
  finnishTitle := "Laki tuulivoiman kompensaatioalueista"
  englishTitle := "Act on Wind Power Compensation Areas"
  eliUri := "http://data.finlex.fi/eli/sd/2013/490/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2013/490/fin@20240367"
  rank := .actOfParliament
}

def tehoreservilaki : StatuteId := {
  sdkNumber := "117", year := 2011
  finnishTitle := "Laki sähköntuotannon ja -kulutuksen välistä tasapainoa varmistavasta tehoreservistä"
  englishTitle := "Act on a Power Reserve Ensuring Balance between Electricity Production and Consumption"
  eliUri := "http://data.finlex.fi/eli/sd/2011/117/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2011/117/fin@20211239"
  rank := .actOfParliament
}

def ccslaki : StatuteId := {
  sdkNumber := "416", year := 2012
  finnishTitle := "Laki hiilidioksidin talteenottamisesta ja varastoinnista"
  englishTitle := "Act on Capture and Storage of Carbon Dioxide (CCS)"
  eliUri := "http://data.finlex.fi/eli/sd/2012/416/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2012/416/fin@20250798"
  rank := .actOfParliament
}

def ekosuunnittelulaki : StatuteId := {
  sdkNumber := "1005", year := 2008
  finnishTitle := "Laki tuotteiden ekologiselle suunnittelulle ja energiamerkinnälle asetettavista vaatimuksista"
  englishTitle := "Ecodesign Act"
  eliUri := "http://data.finlex.fi/eli/sd/2008/1005/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2008/1005/fin@20220256"
  rank := .actOfParliament
}

def puolustusvoimienhenkilotietolaki : StatuteId := {
  sdkNumber := "332", year := 2019
  finnishTitle := "Laki henkilötietojen käsittelystä Puolustusvoimissa"
  englishTitle := "Act on the Processing of Personal Data in the Defence Forces"
  eliUri := "http://data.finlex.fi/eli/sd/2019/332/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2019/332/fin@20260735"
  rank := .actOfParliament
}

def kansainvalinenapulaki : StatuteId := {
  sdkNumber := "418", year := 2017
  finnishTitle := "Laki kansainvälistä apua, yhteistoimintaa tai muuta kansainvälistä toimintaa koskevasta päätöksenteosta"
  englishTitle := "Act on Decision-Making Concerning the Provision of and Request for International Assistance"
  eliUri := "http://data.finlex.fi/eli/sd/2017/418/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2017/418/fin@20221303"
  rank := .actOfParliament
}

def uusiutuvaenergialupamenettelylaki : StatuteId := {
  sdkNumber := "1145", year := 2020
  finnishTitle := "Laki uusiutuvan energian tuotantolaitosten lupamenettelyistä ja eräistä muista hallinnollisista menettelyistä"
  englishTitle := "Act on Permit Procedures and Certain Other Administrative Procedures for Renewable Energy Production Plants"
  eliUri := "http://data.finlex.fi/eli/sd/2020/1145/ajantasa"
  finlexExpressionUri := "/akn/fi/act/statute-consolidated/2020/1145/fin@20250837"
  rank := .actOfParliament
}

end Statutes

/-- The Constitution strictly outranks every other domestic legal norm rank. -/
theorem constitution_outranks_all_other (r : NormRank) (h : r ≠ .constitution) :
    NormRank.outranks .constitution r = true := by
  cases r <;> simp [NormRank.outranks, NormRank.precedence] at h ⊢

/-- Acts of Parliament strictly outrank Government Decrees, Ministry Decrees, and Authority Regulations. -/
theorem act_outranks_decree :
    NormRank.outranks .actOfParliament .governmentDecree = true ∧
    NormRank.outranks .governmentDecree .ministryDecree = true ∧
    NormRank.outranks .ministryDecree .authorityRegulation = true := by
  decide

end FinnishLaw.Core
