import FinnishLaw.Core.Provenance

/-!
# Finnish Food Authority, Animal Transport, Veterinary Care, Food Market & Timber Due Diligence (10 Statutes)

Sources: Finlex Open Data consolidated statutes (2021–2026)
1. Laki Ruokavirastosta (371/2018): `2018/371/fin@20250670`
2. Laki maatalouden rakennetuista (1476/2007): `2007/1476/fin@20260832`
3. Laki maataloustuotteiden markkinajärjestelystä (999/2012): `2012/999/fin@20260834`
4. Laki eläinten kuljetuksesta (1429/2006): `2006/1429/fin@20250640` (14–15 § loading space, natural standing posture, ventilation, upright containers)
5. Eläinlääkintähuoltolaki (285/2023): `2023/285/fin@20250630`
6. Elintarvikemarkkinalaki (1121/2018): `2018/1121/fin@20260509` (Food Market Ombudsman & B2B agri-food payment caps: **30 days** perishable / **60 days** non-perishable)
7. Laki metsänviljelyaineiston kaupasta (241/2002): `2002/241/fin@20210031`
8. Laki puutavaran ja puutuotteiden markkinoille saattamisesta (897/2013, EUTR): `2013/897/fin@20260642`
9. Laki porotalouden ja luontaiselinkeinojen rakennetuista (986/2011): `2011/986/fin@20260836`
10. Laki maatalouden tukien toimeenpanosta (192/2013): `2013/192/fin@20211072`
-/

namespace FinnishLaw.Property.RuokavirastoElainkuljetusJaElintarvikemarkkina

open FinnishLaw.Core

/-- Elintarvikemarkkinalaki (1121/2018) 2 a § (UTP Directive): Maximum lawful payment term
    for agricultural and food products bought from smaller suppliers: 30 days for perishable
    products, 60 days for other agri-food products. -/
def maxFoodMarketPaymentDays (isPerishableFood : Bool) : Nat :=
  if isPerishableFood then 30 else 60

/-- Laki eläinten kuljetuksesta (1429/2006) 14 §: Live animal loading complies only when
    animals have adequate floor area, standing headroom, and ventilation without crushing. -/
def animalTransportLoadingCompliant (adequateFloorAndHeadroom adequateVentilation noCrushing : Bool) : Bool :=
  adequateFloorAndHeadroom && adequateVentilation && noCrushing

theorem food_market_payment_caps_and_animal_transport :
    maxFoodMarketPaymentDays true = 30 ∧
    maxFoodMarketPaymentDays false = 60 ∧
    animalTransportLoadingCompliant true true true = true ∧
    animalTransportLoadingCompliant true false true = false := by
  decide

end FinnishLaw.Property.RuokavirastoElainkuljetusJaElintarvikemarkkina
