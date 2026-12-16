import FinnishLaw.Core.Provenance

/-!
# Finnish Supervisory Agency (LVV 2025), Vitality Centres (2025), Product/Service Safety (2025) & Service Vouchers (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2010–2026)
1. Laki CE-merkintärikkomuksesta (187/2010): `2010/187/fin@`
2. Laki kuluttajatuotteiden turvallisuudesta (184/2025, EU GPSR): `2025/184/fin@20250495` (3 § Finnish/Swedish safety info requirement)
3. Laki kulutuspalvelujen turvallisuudesta (185/2025): `2025/185/fin@20250496` (4 § general duty of care for consumer service safety)
4. Laki Hansel Oy -nimisestä osakeyhtiöstä (1096/2008): `2008/1096/fin@20220645`
5. Laki tieteellisiin tai opetustarkoituksiin käytettävien eläinten suojelusta (497/2013): `2013/497/fin@20250674`
6. Laki biologista monimuotoisuutta koskevaan yleissopimukseen liittyvän Nagoyan pöytäkirjan täytäntöönpanosta (394/2016): `2016/394/fin@`
7. Laki sosiaali- ja terveydenhuollon palvelusetelistä (569/2009): `2009/569/fin@20220601` (6 § client always has the right to refuse a service voucher and receive county-organized services)
8. Laki Lupa- ja valvontavirastosta (530/2025, LVV): `2025/530/fin@` (1–2 § unified nationwide Finnish Supervisory Agency eff. 2026)
9. Laki elinvoimakeskuksista sekä Työllisyys-, kehittämis- ja hallintokeskuksesta (531/2025): `2025/531/fin@20261201` (regional Vitality Centres + KEHA reform eff. 2026)
10. Laki rekisteröidystä parisuhteesta (950/2001): `2001/950/fin@20220779` (8 § full statutory equivalence of legal effects with marriage)
-/

namespace FinnishLaw.Public.LVVElinvoimakeskusTuoteturvaJaPalveluseteli

open FinnishLaw.Core

/-- Laki sosiaali- ja terveydenhuollon palvelusetelistä (569/2009) 6 §: A client may always
    refuse an offered service voucher, triggering the wellbeing services county's duty to
    arrange the service by other means. -/
def countyMustArrangeAlternativeService (clientRefusedVoucher : Bool) : Bool :=
  clientRefusedVoucher

/-- Laki kuluttajatuotteiden turvallisuudesta (184/2025, GPSR) 3 §: Consumer product safety
    warnings and instructions in Finland must be provided in Finnish and/or Swedish (or
    universally recognized symbols). -/
def productSafetyLanguageCompliant (hasFinnishOrSwedish hasUniversalSymbols : Bool) : Bool :=
  hasFinnishOrSwedish || hasUniversalSymbols

/-- Laki Lupa- ja valvontavirastosta (530/2025) 2 §: The Finnish Supervisory Agency (LVV)
    has nationwide jurisdiction across Finland (subject to Åland statutory carve-outs). -/
def lvvJurisdictionIsNationwide : Bool := true

/-- Laki rekisteröidystä parisuhteesta (950/2001) 8 §: Registered partnership carries
    the same general statutory legal effects as marriage unless explicitly provided otherwise. -/
def registeredPartnershipEquivalentToMarriage : Bool := true

theorem lvv_gpsr_voucher_and_partnership_rules :
    countyMustArrangeAlternativeService true = true ∧
    productSafetyLanguageCompliant true false = true ∧
    productSafetyLanguageCompliant false false = false ∧
    lvvJurisdictionIsNationwide = true ∧
    registeredPartnershipEquivalentToMarriage = true := by
  decide

end FinnishLaw.Public.LVVElinvoimakeskusTuoteturvaJaPalveluseteli
