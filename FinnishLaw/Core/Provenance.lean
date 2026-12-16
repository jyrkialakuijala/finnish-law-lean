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
