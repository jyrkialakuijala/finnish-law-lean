import FinnishLaw.Core.Provenance

/-!
# Shelters for Domestic Violence, Disability Interpreting, Clinical Trials & Rehabilitative Work (10 Statutes)

Sources: Finlex Open Data consolidated statutes (1993–2026)
1. Laki ehkäisevän päihdetyön järjestämisestä (523/2015): `2015/523/fin@20250746`
2. Päihdehuoltolaki (41/1986): `1986/41/fin@20221284`
3. Laki kehitysvammaisten erityishuollosta (519/1977): `1977/519/fin@20250750`
4. Laki kuntouttavasta työtoiminnasta (189/2001): `2001/189/fin@20260067`
5. Laki kliinisestä lääketutkimuksesta (983/2021, EU CTR): `2021/983/fin@20251160` (4 § non-EU/EEA sponsor must appoint an EU/EEA legal representative)
6. Sotilasvammalaki (404/1948): `1948/404/fin@20240118`
7. Rintamasotilaseläkelaki (119/1977): `1977/119/fin@20240012`
8. Laki terveydenhuollon valtakunnallisista henkilörekistereistä (556/1989): `1989/556/fin@19930038`
9. Laki valtion varoista maksettavasta korvauksesta turvakotipalvelun tuottajalle (1354/2014): `2014/1354/fin@20250777` (1 & 4 § state-funded 24/7 domestic violence shelter network)
10. Laki vammaisten henkilöiden tulkkauspalvelusta (133/2010): `2010/133/fin@20260630` (5–6 § guaranteed minimum **360 h/yr** interpreting for deafblind persons and **180 h/yr** for hearing- or speech-impaired persons)
-/

namespace FinnishLaw.Social.TurvakotiTulkkauspalveluJaLaaketutkimus

open FinnishLaw.Core

/-- Laki vammaisten henkilöiden tulkkauspalvelusta (133/2010) 6 §: Statutory minimum
    annual interpreting service hours guaranteed by Kela (excluding extra study hours). -/
inductive InterpretingDisabilityCategory
  | deafblind                -- 360 hours / calendar year
  | hearingOrSpeechImpaired  -- 180 hours / calendar year
  deriving DecidableEq, Repr, BEq

def minAnnualDisabilityInterpretingHours (cat : InterpretingDisabilityCategory) : Nat :=
  match cat with
  | .deafblind => 360
  | .hearingOrSpeechImpaired => 180

/-- Laki kliinisestä lääketutkimuksesta (983/2021) 4 §: Sponsor established outside the
    EU/EEA conducting a clinical trial in Finland must designate a legal representative. -/
def clinicalTrialRequiresLegalRep (sponsorEstablishedInEuOrEea : Bool) : Bool :=
  !sponsorEstablishedInEuOrEea

theorem disability_interpreting_and_clinical_trial_rep :
    minAnnualDisabilityInterpretingHours .deafblind = 360 ∧
    minAnnualDisabilityInterpretingHours .hearingOrSpeechImpaired = 180 ∧
    minAnnualDisabilityInterpretingHours .deafblind = 2 * minAnnualDisabilityInterpretingHours .hearingOrSpeechImpaired ∧
    clinicalTrialRequiresLegalRep false = true ∧
    clinicalTrialRequiresLegalRep true = false := by
  decide

end FinnishLaw.Social.TurvakotiTulkkauspalveluJaLaaketutkimus
