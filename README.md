# finnish-law-lean

Machine-checked Lean 4 formalization of core Finnish legislation grounded directly in official consolidated statutes fetched from the **Finlex Open Data API v1** (Akoma Ntoso 3.0 XML / ELI) and official Finnish statutory parameters (**Suomen Pankki** reference interest rates, **SDK 1140/2025** 2026 income tax scale).

All theorems compile cleanly on **Lean 4.37.0** with **zero `sorry`s** and zero external package dependencies.

## Formalized Finnish Statutes & Provenance

| Domain | Statute (SDK) | Module | Finlex Consolidated Expression |
| :--- | :--- | :--- | :--- |
| Constitutional | **Suomen perustuslaki (731/1999)** — Constitution of Finland | `FinnishLaw/Constitutional/Perustuslaki.lean` | `1999/731/fin@20180817` |
| Constitutional / Elections & Defence | **Vaalilaki (714/1998)** (exact D'Hondt allocation) & **Asevelvollisuuslaki (1438/2007, 2026 age 65)** | `FinnishLaw/Constitutional/AsevelvollisuusJaVaalit.lean` | `1998/714/fin@20260226`, `2007/1438/fin@20260464` |
| Constitutional / Oversight, Parties & Åland | **Oikeusasiamieslaki (197/2002)**, **Oikeuskanslerilaki (193/2000)**, **Puoluelaki (10/1969)**, **Vaalirahoituslaki (273/2009)** & **Ahvenanmaan itsehallintolaki (1144/1991)** | `FinnishLaw/Constitutional/OikeusasiamiesPuolueetJaAhvenanmaa.lean` | `2002/197` .. `1991/1144` (2015–2026) |
| Procedural | **Laki säädettyjen määräaikain laskemisesta (150/1930)** — Statutory Time Limits Act | `FinnishLaw/Procedural/Maaraaikalaki.lean` | `1930/150/fin@20050128` |
| Procedural / ADR | **Laki välimiesmenettelystä (967/1992)** — Arbitration Act (3, 5, 40–41 §) | `FinnishLaw/Procedural/Valimiesmenettelylaki.lean` | `1992/967/fin@20150754` |
| Procedural / Enforcement & FOI | **Ulosottokaari (705/2007)** (15/20 yr, wage garnishment) & **Julkisuuslaki (621/1999)** (FOI & secrecy) | `FinnishLaw/Procedural/UlosottoJaJulkisuus.lean` | `2007/705/fin@20261062`, `1999/621/fin@20251079` |
| Procedural / Courts & Appeals | **Oikeudenkäymiskaari (4/1734)** (7/30/60d appeals, KKO leave) & **HOL (808/2019)** (KHO leave) | `FinnishLaw/Procedural/Oikeudenkaynti.lean` | `1734/4-000/fin@20261177`, `2019/808/fin@20260213` |
| Administrative | **Hallintolaki (434/2003)** — Administrative Procedure Act | `FinnishLaw/Administrative/Hallintolaki.lean` | `2003/434/fin@20250541` |
| Public / Procurement & Competition | **Hankintalaki (1397/2016)** (thresholds, standstill) & **Kilpailulaki (948/2011)** (30% grocery, mergers) | `FinnishLaw/Public/HankintaJaKilpailu.lean` | `2016/1397/fin@20260798`, `2011/948/fin@20260839` |
| Public / Citizenship & Traffic | **Kansalaisuuslaki (359/2003, 2026 8-yr rule)** & **Tieliikennelaki (729/2018, 165 § speeding fees)** | `FinnishLaw/Public/KansalaisuusJaTieliikenne.lean` | `2003/359/fin@20260552`, `2018/729/fin@20261079` |
| Public / Municipal, Equality & Detention | **Kuntalaki (410/2015)**, **Yhdenvertaisuuslaki (1325/2014)**, **Tasa-arvolaki (609/1986)** & **Pakkokeinolaki (806/2011)** | `FinnishLaw/Public/KuntaTasaArvoPakkokeino.lean` | `2015/410`, `2014/1325`, `1986/609`, `2011/806` (2026) |
| Public / Tax Procedure, Alcohol & Family | **Verotusmenettelylaki (1558/1995)**, **Alkoholilaki (1102/2017, 8% reform)**, **Vanhemmuuslaki (775/2022)** & **Elatuslaki (704/1975)** | `FinnishLaw/Public/VeroAlkoholiJaPerhe.lean` | `1995/1558`, `2017/1102`, `2022/775`, `1975/704` |
| Public / Immigration & Assembly | **Ulkomaalaislaki (301/2004, 2026 6-yr permanent residence)** & **Kokoontumislaki (530/1999)** | `FinnishLaw/Public/UlkomaalaisJaKokoontuminen.lean` | `2004/301/fin@20260912`, `1999/530/fin@20211159` |
| Public / Tobacco, Firearms & Tax Enforcement | **Tupakkalaki (549/2016)**, **Ampuma-aselaki (1/1998)** & **Verotäytäntöönpanolaki (706/2007, 5-yr rule)** | `FinnishLaw/Public/TupakkaAseetJaVerotaytantoonpano.lean` | `2016/549`, `1998/1`, `2007/706` (2024–2026) |
| Public / Health, Rescue & Medicines | **Tartuntatautilaki (1227/2016)**, **Pelastuslaki (379/2011, 2026 smoke alarms)** & **Lääkelaki (395/1987, 0.50 € swap)** | `FinnishLaw/Public/TerveysElintarvikeJaPelastus.lean` | `2016/1227`, `2011/379`, `1987/395` (2025/2026) |
| Public / Passports, Licences, Borders & SAR | **Passilaki (671/2006)**, **Ajokorttilaki (386/2011)**, **Rajavartiolaki (578/2005)**, **Turvallisuuspalvelulaki (1085/2015)** & **Meripelastuslaki (1145/2001)** | `FinnishLaw/Public/TurvallisuusRajaJaLiikenneluvat.lean` | `2006/671` .. `2001/1145` (2022–2026) |
| Public / Education, Language, Libraries & Media | **Perusopetuslaki (628/1998)**, **Lukiolaki (714/2018)**, **Kielilaki (423/2003)**, **Kirjastolaki (1492/2016)** & **Sananvapauslaki (460/2003)** | `FinnishLaw/Public/OpetusKulttuuriJaKieli.lean` | `1998/628` .. `2003/460` (2024–2026) |
| Public / E-Gov, Digital Access, EIA & Counties | **Digipalvelulaki (306/2019)**, **Asiointilaki (13/2003)**, **Tiedonhallintalaki (906/2019)**, **YVA-laki (252/2017)** & **Hyvinvointialuelaki (611/2021)** | `FinnishLaw/Public/HallintoDigitaaliJaHyvinvointialue.lean` | `2019/306` .. `2021/611` (2026) |
| Public / Transport, Boating, Rail, Post & Highways | **Liikennepalvelulaki (320/2017)**, **Vesiliikennelaki (782/2019)**, **Raideliikennelaki (1302/2018)**, **Postilaki (415/2011)** & **Maantielaki (503/2005)** | `FinnishLaw/Public/LiikenneVeneilyJaPosti.lean` | `2017/320` .. `2005/503` (2023–2026) |
| Public / Emergency, Defence, Intel, 112 & Church | **Valmiuslaki (1552/2011)**, **Puolustustilalaki (1083/1991)**, **Sotilastiedustelulaki (590/2019)**, **Hätäkeskuslaki (692/2010)** & **Kirkkolaki (652/2023)** | `FinnishLaw/Public/ValmiusTurvallisuusJaKirkko.lean` | `2011/1552` .. `2023/652` (2024–2026) |
| Public / Biobanks, Radiation, Chemicals & Sote Data | **Biopankkilaki (688/2012)**, **Säteilylaki (859/2018)**, **Kemikaalilaki (599/2013)**, **Asiakastietolaki (703/2023)** & **Ammattihenkilölaki (559/1994)** | `FinnishLaw/Public/BiopankkiSateilyKemikaaliJaAsiakastieto.lean` | `2012/688` .. `1994/559` (2023–2026) |
| Public / Civilian Service, Flag, Religion & Hetu | **Siviilipalveluslaki (1446/2007)**, **Uskonnonvapauslaki (453/2003)**, **Lippulaki (380/1978)**, **Arkistolaki (831/1994)** & **Väestötietolaki (661/2009)** | `FinnishLaw/Public/SiviilipalvelusLippuJaVaestotieto.lean` | `2007/1446` .. `2009/661` (2019–2026) |
| Civil / Contracts | **Oikeustoimilaki (228/1929)** — Contracts Act (Ch. 1 Formation, Ch. 2 Agency, Ch. 3 Invalidity & 36 §) | `FinnishLaw/Civil/Oikeustoimilaki.lean` | `1929/228/fin@20040128` |
| Civil / Sale of Goods | **Kauppalaki (355/1987)** — Sale of Goods Act (19, 25, 27, 32–33, 38–40, 67–70 §) | `FinnishLaw/Civil/Kauppalaki.lean` | `1987/355/fin@19940017` |
| Civil / Consumer & B2B | **Kuluttajansuojalaki (38/1978)** (Ch. 4–6) & **Maksuehtolaki (30/2013)** | `FinnishLaw/Civil/Kuluttajansuojalaki.lean` | `1978/38/fin@20261108`, `2013/30/fin@20220302` |
| Civil / Case Law | **Korkein oikeus (KKO) Contract Law Precedents** (10 landmark ECLI precedents, 1991–2025) | `FinnishLaw/Civil/ContractCaseLaw.lean` | `KKO 1991:75` .. `KKO 2025:3` |
| Civil / Limitation | **Laki velan vanhentumisesta (728/2003)** — Debt Limitation Act (4, 7–8, 13, 13 a, 15 §) | `FinnishLaw/Civil/Vanhentumislaki.lean` | `2003/728/fin@20160324` |
| Civil / Tort | **Vahingonkorvauslaki (412/1974)** — Tort Liability Act (Ch. 2–5: fault, employer, employee channeling, pure economic loss) | `FinnishLaw/Civil/Vahingonkorvauslaki.lean` | `1974/412/fin@20101051` |
| Civil / Credit & Security | **Takauslaki (361/1999)** & **Velkakirjalaki (622/1947)** (guarantees, negotiable vs. ordinary notes) | `FinnishLaw/Civil/TakausJaVelkakirja.lean` | `1999/361/fin@20191133`, `1947/622/fin@20100889` |
| Civil / Leases & Real Estate | **Asuinhuoneiston vuokralaki (481/1995, 2026 reform)** & **Maakaari (540/1995, Ch. 2)** | `FinnishLaw/Civil/VuokraJaKiinteisto.lean` | `1995/481/fin@20260531`, `1995/540/fin@20260819` |
| Civil / Insurance & Collection | **Vakuutussopimuslaki (543/1994)** & **Perintälaki (513/1999)** (40 € B2B fee, consumer caps) | `FinnishLaw/Civil/VakuutusJaPerinta.lean` | `1994/543/fin@20260037`, `1999/513/fin@20220299` |
| Civil / Payments & Debt Adjustment | **Maksupalvelulaki (290/2010)** (50 € card cap, 13 mo) & **Velkajärjestelylaki (57/1993)** (3/5 yr program) | `FinnishLaw/Civil/MaksupalveluJaVelkajarjestely.lean` | `2010/290/fin@20260044`, `1993/57/fin@20250422` |
| Civil / Product Liability & Trademarks | **Tuotevastuulaki (694/1990, 2026 data & 25-yr rule)** & **Tavaramerkkilaki (544/2019)** (10 yr, 5-yr use) | `FinnishLaw/Civil/TuotevastuuJaTavaramerkki.lean` | `1990/694/fin@20261107`, `2019/544/fin@` |
| Civil / Motor Insurance, Nature & eID | **Liikennevakuutuslaki (460/2016)** (5M € cap), **Eläinten hyvinvointilaki (693/2023)**, **Kalastuslaki (379/2015)** & **Tunnistuslaki (617/2009)** | `FinnishLaw/Civil/LiikennevakuutusLuontoJaTunnistus.lean` | `2016/460`, `2023/693`, `2015/379`, `2009/617` (2025/2026) |
| Civil / Transport, Maritime & Aviation | **Tiekuljetussopimuslaki (345/1979)** (20 €/kg), **Merilaki (674/1994)** (Hague-Visby SDR) & **Ilmailulaki (864/2014)** | `FinnishLaw/Civil/MerioikeusKuljetusJaTavarankuljetus.lean` | `1979/345`, `1994/674`, `2014/864` |
| Civil / Commercial Agents, Partnerships & Collateral | **Kauppaedustajalaki (417/1992)**, **AKYL (389/1988)**, **SopMenL (1061/1978)**, **Kuluttajariitalautakuntalaki (8/2007)** & **Rahoitusvakuuslaki (11/2004)** | `FinnishLaw/Civil/KauppaedustusYhtioJaVakuus.lean` | `1992/417` .. `2004/11` |
| Civil / Package Travel, Brokerage, Pawn & Hospitality | **Matkapalvelulaki (901/2017)**, **Välitysliikelaki (1075/2000)**, **Välityslaki (1074/2000)**, **Panttilainauslaki (1353/1992)** & **Majoitus- ja ravitsemislaki (308/2006)** | `FinnishLaw/Civil/MatkaValitysJaMajoitus.lean` | `2017/901` .. `2006/308` |
| Civil / Patient, Environment, Nuclear & Lost Property | **Potilasvakuutuslaki (948/2019)**, **Ympäristövahinkolaki (737/1994)**, **Ydinvastuulaki (484/1972)**, **Löytötavaralaki (778/1988)** & **Hautaustoimilaki (457/2003)** | `FinnishLaw/Civil/PotilasYmparistoYdinJaLoyto.lean` | `2019/948` .. `2003/457` (2018–2025) |
| Corporate | **Osakeyhtiölaki (624/2006)** — Limited Liability Companies Act (2/3 votes, solvency, >90% squeeze-out) | `FinnishLaw/Corporate/Osakeyhtiolaki.lean` | `2006/624/fin@20260558` |
| Corporate / Associations & Reporting | **Yhdistyslaki (503/1989)**, **Kirjanpitolaki (1336/1997, 2026 thresholds)** & **Tilintarkastuslaki (1141/2015)** | `FinnishLaw/Corporate/YhdistysKirjanpitoTilintarkastus.lean` | `1989/503/fin@20260389`, `1997/1336/fin@20261111`, `2015/1141/fin@20261113` |
| Corporate / Co-ops & Foundations | **Osuuskuntalaki (421/2013)** & **Säätiölaki (487/2015)** (50k € capital, insider ban) | `FinnishLaw/Corporate/OsuuskuntaJaSaatio.lean` | `2013/421/fin@20260559`, `2015/487/fin@20260388` |
| Corporate / AML & Securities | **Rahanpesulaki (444/2017)** (> 25% beneficial owner) & **Arvopaperimarkkinalaki (746/2012)** (flagging, 30% bid) | `FinnishLaw/Corporate/RahanpesuJaArvopaperi.lean` | `2017/444/fin@20260818`, `2012/746/fin@20260557` |
| Corporate / Banking, Energy & Gambling | **Luottolaitoslaki (610/2014)** (90/95% LTV cap), **Sähkömarkkinalaki (588/2013)** (outage tiers) & **Arpajaislaki (1047/2001)** | `FinnishLaw/Corporate/RahoitusEnergiaJaRahapeli.lean` | `2014/610`, `2013/588`, `2001/1047` (2026) |
| Corporate / Registers, FIN-FSA, Food & Health Fees | **Kaupparekisterilaki (564/2023)**, **Toiminimilaki (128/1979)**, **Finanssivalvontalaki (878/2008)**, **Elintarvikelaki (297/2021)** & **Asiakasmaksulaki (734/1992)** | `FinnishLaw/Corporate/RekisteriFivaElintarvikeJaAsiakasmaksu.lean` | `2023/564` .. `1992/734` (2019–2026) |
| Corporate / Markets, Deposits, UCITS & Solvency | **Sijoituspalvelulaki (747/2012)**, **Rahoitusvakauslaki (1195/2014)**, **Sijoitusrahastolaki (213/2019)**, **Vakuutusyhtiölaki (521/2008)** & **Arvo-osuuslaki (348/2017)** | `FinnishLaw/Corporate/RahoitusSijoitusJaVakuutus.lean` | `2012/747` .. `2017/348` (2025/2026) |
| Corporate / AIFM, Crowdfunding, MiCA Crypto & Gas | **AIFML (162/2014)**, **Joukkorahoituslaki (203/2022)**, **Kryptovaralaki (402/2024, MiCA)**, **Maakaasumarkkinalaki (587/2017)** & **Yrityskiinnityslaki (634/1984)** | `FinnishLaw/Corporate/RahastoKryptoJaVakuus.lean` | `2014/162` .. `1984/634` (2024–2026) |
| Corporate / Bank of Finland, Covered Bonds & Utilities | **Suomen Pankki (214/1998)**, **Kiinnitysluottopankkilaki (151/2022)**, **Luottotietolaki (527/2007)**, **Positiivinen luottorekisteri (739/2022)** & **Erityisalojen hankintalaki (1398/2016)** | `FinnishLaw/Corporate/SuomenPankkiLuottoJaErityishankinta.lean` | `1998/214` .. `2016/1398` (2022–2026) |
| Insolvency | **Konkurssilaki (120/2004)** & **Takaisinsaantilaki (758/1991)** (insolvency, step-in, clawback windows) | `FinnishLaw/Insolvency/KonkurssiJaTakaisinsaanti.lean` | `2004/120/fin@20230481`, `1991/758/fin@20191131` |
| Insolvency & Capacity | **Yrityssaneerauslaki (47/1993)** (class voting) & **Holhoustoimilaki (442/1999)** (ward capacity, DVV permits) | `FinnishLaw/Insolvency/SaneerausJaHolhous.lean` | `1993/47/fin@20251422`, `1999/442/fin@20260114` |
| Insolvency / Priority, Legal Aid, Mediation & Fees | **Maksunsaantijärjestyslaki (1578/1992)**, **Oikeusapulaki (257/2002)**, **Sovittelulaki (394/2011)**, **Ryhmäkannelaki (444/2007)** & **Tuomioistuinmaksulaki (1455/2015)** | `FinnishLaw/Insolvency/MaksunsaantiOikeusapuJaSovittelu.lean` | `1992/1578` .. `2015/1455` (2026) |
| Property / Housing | **Asunto-osakeyhtiölaki (1599/2009, 2026 reform L 535/2026)** — Housing Companies Act | `FinnishLaw/Property/AsuntoOsakeyhtiolaki.lean` | `2009/1599/fin@20260535` |
| Property / Housing Sales & Commercial Leases | **Asuntokauppalaki (843/1994)** (2-yr private cutoff) & **Liikehuoneiston vuokralaki (482/1995)** | `FinnishLaw/Property/AsuntokauppaJaLiikevuokra.lean` | `1994/843/fin@20251493`, `1995/482/fin@20260532` |
| Property / Building & Environment | **Rakentamislaki (751/2023, 2025/2026 30 m²/50 m² rule)** & **Ympäristönsuojelulaki (527/2014)** | `FinnishLaw/Property/RakentaminenJaYmparisto.lean` | `2023/751/fin@20260787`, `2014/527/fin@20261027` |
| Property / Forestry & Nature | **Metsälaki (1093/1996)** (10d–3yr notice, 0.5m saplings) & **Luonnonsuojelulaki (9/2023)** (Natura 2000, species) | `FinnishLaw/Property/MetsaJaLuonnonsuojelu.lean` | `1996/1093/fin@20260448`, `2023/9/fin@20260737` |
| Property / Land Use, Water, Mining, Hunting & Waste | **Alueidenkäyttölaki (132/1999)**, **Vesilaki (587/2011)**, **Kaivoslaki (621/2011)**, **Metsästyslaki (615/1993)** & **Jätelaki (646/2011)** | `FinnishLaw/Property/MaankayttoVesilakiJaKaivos.lean` | `1999/132` .. `2011/646` (2025/2026) |
| Property / ASO, Expropriation, Roads & Co-ownership | **Asumisoikeuslaki (393/2021)**, **Lunastuslaki (603/1977)**, **Yksityistielaki (560/2018)**, **Naapuruussuhdelaki (26/1920)** & **Yhteisomistuslaki (180/1958)** | `FinnishLaw/Property/AsumisoikeusLunastusJaNaapuruus.lean` | `2021/393` .. `1958/180` (2009–2026) |
| Property / Land Lease, Antiquities, Energy & Apartments | **Maanvuokralaki (258/1966)**, **Muinaismuistolaki (295/1963)**, **Energiatodistuslaki (50/2013)**, **Kiinteistönmuodostamislaki (554/1995)** & **Huoneistotietolaki (1328/2018)** | `FinnishLaw/Property/MaanvuokraMuinaismuistoEnergiaJaHuoneisto.lean` | `1966/258` .. `2018/1328` (2024–2026) |
| Social / Health, Education, Kela & Telecom | **Potilaslaki (785/1992)**, **Oppivelvollisuuslaki (1214/2020)**, **Sairausvakuutuslaki (1224/2004)** & **SVPL (917/2014)** | `FinnishLaw/Social/HyvinvointiJaViestinta.lean` | `1992/785`, `2020/1214`, `2004/1224`, `2014/917` (2026) |
| Social / Unemployment & Pensions | **Työttömyysturvalaki (1290/2002, 2026 staggered reduction)** & **Työntekijän eläkelaki (395/2006, 1.5% TyEL)** | `FinnishLaw/Social/TyottomyysJaElake.lean` | `2002/1290/fin@20260709`, `2006/395/fin@20260560` |
| Social / Child Welfare, Aid, Housing & KEL | **Lastensuojelulaki (417/2007)**, **Toimeentulotukilaki (1412/1997)**, **Asumistukilaki (938/2014)** & **Kansaneläkelaki (568/2007)** | `FinnishLaw/Social/LastensuojeluJaSosiaaliturva.lean` | `2007/417`, `1997/1412`, `2014/938`, `2007/568` (2026) |
| Social / Education & Student Aid | **Opintotukilaki (65/1994, 2026 income limits)**, **Varhaiskasvatuslaki (540/2018)** & **Yliopistolaki (558/2009)** | `FinnishLaw/Social/OpintoKoulutusJaVarhaiskasvatus.lean` | `1994/65`, `2018/540`, `2009/558` (2025/2026) |
| Social / Guarantee Pension, Child Benefit & Sote | **Takuueläkelaki (703/2010)**, **Lapsilisälaki (796/1992)**, **Sosiaalihuoltolaki (1301/2014)**, **Vammaispalvelulaki (675/2023)** & **Vanhuspalvelulaki (980/2012)** | `FinnishLaw/Social/TakuuelakeLapsilisaJaSote.lean` | `2010/703` .. `2012/980` (2024–2026) |
| Social / YEL, Health Care, Mental Health & Daycare | **YEL (1272/2006)**, **Terveydenhuoltolaki (1326/2010, 2026)**, **Mielenterveyslaki (1116/1990)**, **Varhaiskasvatusmaksulaki (1503/2016)** & **Kotihoidontukilaki (1128/1996)** | `FinnishLaw/Social/YrittajaTerveysMielenterveysJaHoito.lean` | `2006/1272` .. `1996/1128` (2025/2026) |
| Social / AMK, Vocational, Rehab, Youth & Sports | **AMKL (932/2014)**, **Ammatillinen koulutuslaki (531/2017)**, **Kela kuntoutuslaki (566/2005)**, **Nuorisolaki (1285/2016)** & **Liikuntalaki (390/2015)** | `FinnishLaw/Social/AMKAmmatillinenNuorisoJaLiikunta.lean` | `2014/932` .. `2015/390` (2025/2026) |
| IP & Data Protection | **Tekijänoikeuslaki (404/1961)** (40 b § software, 70 yr) & **Tietosuojalaki (1050/2018)** (13 yr, public authority fine ban) | `FinnishLaw/IP/TekijanoikeusJaTietosuoja.lean` | `1961/404/fin@20250625`, `2018/1050/fin@20260380` |
| IP / Patents & Trade Secrets | **Patenttilaki (550/1967)** (20 yr, software exclusion) & **Liikesalaisuuslaki (595/2018)** (reverse engineering) | `FinnishLaw/IP/PatenttiJaLiikesalaisuus.lean` | `1967/550/fin@20160717`, `2018/595/fin@20221172` |
| IP & Civic / Designs, Utility Models, Initiatives & Fines | **Mallioikeuslaki (221/1971)**, **Hyödyllisyysmallilaki (800/1991)**, **Kasvinjalostajanoikeuslaki (1279/2009)**, **Kansalaisaloitelaki (12/2012)** & **Sakkomenettelylaki (754/2010)** | `FinnishLaw/IP/MalliHyodyllisyysKasviAloiteJaSakko.lean` | `1971/221` .. `2010/754` (2019–2026) |
| Civil / Commercial | **Korkolaki (633/1982)** — Interest Act (+ Suomen Pankki 2024–2026 rates) | `FinnishLaw/Civil/Korkolaki.lean` | `1982/633/fin@20200576` |
| Civil / Family | **Perintökaari (40/1965)** — Code of Inheritance | `FinnishLaw/Civil/Perintokaari.lean` | `1965/40/fin@20250983` |
| Family | **Avioliittolaki (234/1929)** — Marriage Act (age 18, divorce, *ositus* & *tasinko* privilege) | `FinnishLaw/Family/Avioliittolaki.lean` | `1929/234/fin@20260451` |
| Family / Custody, Adoption, Names, Cohab & POA | **Lapsenhuoltolaki (361/1983)**, **Adoptiolaki (22/2012)**, **Nimilaki (946/2017)**, **Avopuolisolaki (26/2011)** & **Edunvalvontavaltuutuslaki (648/2007)** | `FinnishLaw/Family/PerheLapsiJaValtuutus.lean` | `1983/361` .. `2007/648` (2019–2026) |
| Labor | **Työsopimuslaki (55/2001)** — Employment Contracts Act (incl. 2026 reform L 1390/2025) | `FinnishLaw/Labor/Tyosopimuslaki.lean` | `2001/55/fin@20260412` |
| Labor / Working Time & Holidays | **Työaikalaki (872/2019)** (overtime/Sunday) & **Vuosilomalaki (162/2005)** (2 / 2.5 days accrual) | `FinnishLaw/Labor/TyoaikaJaVuosiloma.lean` | `2019/872/fin@20260960`, `2005/162/fin@20260962` |
| Labor / Co-operation & Safety | **Yhteistoimintalaki (1333/2021, 2026 50-emp & 3wk/7d reform)** & **Työturvallisuuslaki (738/2002, 23 §)** | `FinnishLaw/Labor/YhteistoimintaJaTurvallisuus.lean` | `2021/1333/fin@20260953`, `2002/738/fin@20260964` |
| Labor / Collective, Civil Service, Comp & Privacy | **Työehtosopimuslaki (436/1946)**, **Valtion virkamieslaki (750/1994)**, **TyTAL (459/2015)**, **Nuorten työntekijäin laki (998/1993)** & **Työelämän tietosuojalaki (759/2004)** | `FinnishLaw/Labor/TyoehtoVirkamiesJaTapaturma.lean` | `1946/436` .. `2004/759` (2024–2026) |
| Labor / Pay Security, Study Leave & OSH Governance | **Palkkaturvalaki (866/1998)**, **Viranhaltijalaki (304/2003)**, **Opintovapaalaki (273/1979)**, **Työterveyshuoltolaki (1383/2001)** & **Työsuojeluvalvontalaki (44/2006)** | `FinnishLaw/Labor/PalkkaturvaOpintovapaaJaTyosuojelu.lean` | `1998/866` .. `2006/44` (2025/2026) |
| Criminal | **Rikoslaki (39/1889)** & **Asetus päiväsakon rahamäärästä (609/1999)** | `FinnishLaw/Criminal/Rikoslaki.lean` | `1889/39-001/fin@20261070`, `1999/609/fin@20210865` |
| Criminal / Procedure & Police | **Rikosprosessilaki (689/1997, 2026 1-yr in absentia)**, **Esitutkintalaki (805/2011)** & **Poliisilaki (872/2011)** | `FinnishLaw/Criminal/RikosprosessiJaPoliisi.lean` | `1997/689`, `2011/805`, `2011/872` (2026) |
| Criminal / Enforcement, Protection & Remedies | **Vankeuslaki (767/2005)**, **Lähestymiskieltolaki (898/1998)**, **Rikosvahinkolaki (1204/2005)**, **Huumausainelaki (373/2008)** & **Viivästyshyvityslaki (362/2009)** | `FinnishLaw/Criminal/VankeusLahestymiskieltoJaVahinko.lean` | `2005/767` .. `2009/362` (2021–2026) |
| Criminal / Records, Community Service & Extradition | **Rikosrekisterilaki (770/1993)**, **Yhdyskuntaseuraamuslaki (400/2015)**, **Syyttäjälaitoslaki (32/2019)**, **Luovuttamislaki (456/1970)** & **Sakon täytäntöönpanolaki (672/2002)** | `FinnishLaw/Criminal/RikosrekisteriYhdyskuntaJaLuovuttaminen.lean` | `1993/770` .. `2002/672` (2015–2026) |
| Tax | **Tuloverolaki (1535/1992)** & **Laki vuoden 2026 tuloveroasteikosta (1140/2025)** | `FinnishLaw/Tax/Tuloverolaki.lean` | `1992/1535/fin@20261195`, `2025/1140/fin@` |
| Tax / VAT (2026) | **Arvonlisäverolaki (1501/1993)** — VAT Act (25.5%, 13.5% eff. 2026 L 1358/2025, 10%, 20k € cap) | `FinnishLaw/Tax/Arvonlisaverolaki.lean` | `1993/1501/fin@20260989` |
| Tax / Inheritance, Gift & Transfer (2026) | **Perintö- ja lahjaverolaki (378/1940)** (30k/7.5k € 2026 scales) & **Varainsiirtoverolaki (931/1996)** (3% / 1.5%) | `FinnishLaw/Tax/PerintoJaVarainsiirtovero.lean` | `1940/378/fin@20261003`, `1996/931/fin@20261010` |
| Tax / Property, Vehicle, Excise & Prepayment | **Kiinteistöverolaki (654/1992)**, **Autoverolaki (777/2020)**, **Ajoneuvoverolaki (1281/2003)**, **Valmisteverotuslaki (182/2010)** & **Ennakkoperintälaki (1118/1996)** | `FinnishLaw/Tax/KiinteistoAutoJaValmistevero.lean` | `1992/654` .. `1996/1118` (2026) |
| Tax / Business, Farm, Source Tax (2026) & Customs | **EVL (360/1968)**, **MVL (543/1967)**, **Lähdeverolaki (627/1978, 18% corp)**, **Tullilaki (304/2016)** & **Polttoaineverolaki (1472/1994)** | `FinnishLaw/Tax/ElinkeinoMaatilaLahdeJaTulli.lean` | `1968/360` .. `1994/1472` (2026) |

## Core Legal Ontology (`FinnishLaw/Core/`)

- **`Provenance.lean`**: Finnish legal norm hierarchy (`NormRank`: Constitution → EU direct law → Act of Parliament → Government Decree → Ministry Decree → Authority Regulation), ELI & Akoma Ntoso statutory citations, and statute registry.
- **`Time.lean`**: Exact proleptic Gregorian calendar arithmetic (Hinnant civil-day algorithm), Meeus/Jones/Butcher Easter computus, and the complete Finnish public holiday calendar for *Määräaikalaki* 5 §.
- **`Money.lean`**: Exact integer Euro cents (`EuroCents`, `NatCents`) and basis-point (`BasisPoints`) arithmetic with verified monotonicity and upward multiple rounding.
- **`Deontic.lean`**: Standard Deontic Logic modalities, Hohfeldian jural correlatives/opposites (proved involutive), and norm conflict resolution (*lex superior*, *lex specialis*, *lex posterior*) with a formal proof of constitutional supremacy (*Perustuslain etusija*, PL 106 §).

## Key Proved Theorems

- **Constitutional supremacy & supermajorities** (`Perustuslaki.lean`, `Deontic.lean`):
  - `constitution_prevails_on_conflict`: Constitutional norms always override conflicting lower norms under *lex superior*.
  - `five_sixths_implies_two_thirds` & `two_thirds_implies_simple_majority`: Parliamentary supermajority hierarchy (PL 73 §).
  - `section107_bars_conflicting_decree`: Lower decrees conflicting with Acts or the Constitution may not be applied.
- **Statutory deadlines** (`Maaraaikalaki.lean`, `Hallintolaki.lean`):
  - `adjustSection5_of_business_day` & `adjustSection5_idempotent`: Business-day extension idempotence.
  - Exact verified end-of-month clamping (`jan31_2026_plus_one_month`, `jan31_2024_leap_plus_one_month`) and holiday runs (`christmas_2026_extension`, `case2_admin_review_across_christmas_2026`).
  - `party_official_invalidates_decision` & `unheard_without_exception_invalid` (Hallintolaki 27–28 §, 34 §).
- **Contracts & Interest** (`Oikeustoimilaki.lean`, `Korkolaki.lean`):
  - `clean_timely_acceptance_forms_contract`, `late_revocation_ineffective`, `non_conforming_acceptance_is_counteroffer`, `violent_duress_invalidates`.
  - `referenceRateFromECB_ge_ecb` & `referenceRateFromECB_multiple_of_half_pct` (Korkolaki 12 § exact upward rounding to 0.5%).
  - `commercial_rate_exceeds_general_by_100bps` & `consumer_credit_cap_after_180_days` (Korkolaki 4 § & 4 a §).
- **Inheritance & Forced Share** (`Perintokaari.lean`):
  - `descendants_exclude_spouse_and_state`, `state_inherits_iff_no_heirs`, `lakiosa_le_half_estate`, `per_stirpes_three_branches_exact`, `underage_witness1_invalidates_will`.
- **Employment Law** (`Tyosopimuslaki.lean`):
  - `employer_notice_monotone`, `employer_notice_ge_employee_notice`, `effective_employee_notice_le_employer`, `capNoticeAtSixMonths_le_180`, `fixed_term_trial_bounds`, `summary_cancellation_lapses_after_14_days`.
- **Criminal Law** (`Rikoslaki.lean`):
  - `under_15_never_liable`, `legality_principle_required`, `accident_never_liable`, `self_defence_negates_liability`, `dayFineUnit_ge_six`, `dayFineUnit_mono_income`, `life_and_manslaughter_imprescriptible`.
- **Tax Law — 2026 Progressive Income Tax Scale** (`Tuloverolaki.lean`):
  - `bracket_boundaries_exact_continuity_2026`: Exact cent-level continuity across all 4 statutory bracket boundaries of SDK 1140/2025.
  - `stateEarnedIncomeTax2026_monotone` & **`stateEarnedIncomeTax2026_no_tax_cliff`**: Formal proof that earning more taxable income in Finland in 2026 **never** reduces after-state-tax income.
  - `capitalIncomeTax_monotone_and_no_cliff` & `corporate_tax_2027_reduction` (L 1099/2026: 20% → 18%).

## Building and Running

```bash
# Re-fetch latest consolidated Akoma Ntoso XML statutes from Finlex Open Data API
python3 scripts/fetch_finlex.py

# Build and machine-verify all Lean 4 proofs
lake build

# Run the verified legal evaluator CLI
lake exe finnish-law
```
