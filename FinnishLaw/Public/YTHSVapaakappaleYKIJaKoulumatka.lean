import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Money

/-!
# Student Healthcare (YTHS), Legal Deposit, National Language Exams (YKI) & School Transport Subsidy (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2013–2026)
1. Koulumatkatukilaki (48/1997): `1997/48/fin@20251155` (3 §: one-way school commute ≥ **7 km** and ≥ **10** eligible days/month; 5 §: 70% reimbursement for self-arranged travel)
2. Laki tutkintojen ja muiden osaamiskokonaisuuksien viitekehyksestä (93/2017): `2017/93/fin@20201230` (FiNQF 8-level qualifications framework)
3. Laki ulkomailla suoritettujen korkeakouluopintojen tuottamasta virkakelpoisuudesta (1385/2015): `2015/1385/fin@20211148`
4. Laki ammattipätevyyden tunnustamisesta (1384/2015): `2015/1384/fin@20261102`
5. Laki valtakunnallisista opinto-, koulutus- ja tutkintorekistereistä (884/2017): `2017/884/fin@20260710`
6. Laki korkeakouluopiskelijoiden opiskeluterveydenhuollosta (695/2019, YTHS): `2019/695/fin@20250752` (2 §, 24–25 § semester healthcare fee paid to Kela by enrolled degree students)
7. Laki kulttuuriaineistojen tallettamisesta ja säilyttämisestä (1433/2007, Vapaakappalelaki): `2007/1433/fin@20250608` (4 §: **6** copies of books/general print, **2** of ephemera/film recordings, **1** of newspapers/other recordings)
8. Laki Kansallisesta audiovisuaalisesta instituutista (1434/2007, KAVI): `2007/1434/fin@20130671`
9. Laki auktorisoiduista kääntäjistä (1231/2007): `2007/1231/fin@20150961`
10. Laki yleisistä kielitutkinnoista (964/2004, YKI): `2004/964/fin@20251106` (6 §: 6-level proficiency scale: 1–2 basic, 3–4 intermediate, 5–6 advanced)
-/

namespace FinnishLaw.Public.YTHSVapaakappaleYKIJaKoulumatka

open FinnishLaw.Core

/-- Koulumatkatukilaki (48/1997) 3 §: School transport subsidy requires a one-way commute
    of at least 7 km and at least 10 eligible commuting days per calendar month. -/
def schoolTransportSubsidyEligible (oneWayKm eligibleDaysPerMonth : Nat) : Bool :=
  decide (oneWayKm ≥ 7 ∧ eligibleDaysPerMonth ≥ 10)

/-- Vapaakappalelaki (1433/2007) 4 §: Mandatory number of legal-deposit copies of
    Finnish-produced publications and recordings delivered to the National Library / KAVI. -/
inductive CulturalMaterialKind
  | generalPrintPublication  -- 6 copies (books, journals)
  | ephemeraSmallPrint       -- 2 copies (pienpainate)
  | newspaper                -- 1 copy (sanomalehti)
  | filmRecording            -- 2 copies (elokuvatallenne)
  | otherRecording           -- 1 copy (muu tallenne)
  deriving DecidableEq, Repr, BEq

def mandatoryLegalDepositCopies (kind : CulturalMaterialKind) : Nat :=
  match kind with
  | .generalPrintPublication => 6
  | .ephemeraSmallPrint => 2
  | .newspaper => 1
  | .filmRecording => 2
  | .otherRecording => 1

/-- YKI-laki (964/2004) 6 §: National Certificate of Language Proficiency (YKI) maps
    the 6-point proficiency scale to basic (1–2), intermediate (3–4), and advanced (5–6). -/
inductive YkiLevel | basic | intermediate | advanced | invalid
  deriving DecidableEq, Repr, BEq

def ykiSkillTier (grade : Nat) : YkiLevel :=
  if grade == 1 || grade == 2 then .basic
  else if grade == 3 || grade == 4 then .intermediate
  else if grade == 5 || grade == 6 then .advanced
  else .invalid

theorem school_commute_legal_deposit_and_yki :
    schoolTransportSubsidyEligible 7 10 = true ∧
    schoolTransportSubsidyEligible 6 20 = false ∧
    mandatoryLegalDepositCopies .generalPrintPublication = 6 ∧
    mandatoryLegalDepositCopies .newspaper = 1 ∧
    ykiSkillTier 3 = .intermediate ∧
    ykiSkillTier 6 = .advanced := by
  decide

end FinnishLaw.Public.YTHSVapaakappaleYKIJaKoulumatka
