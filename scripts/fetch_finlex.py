#!/usr/bin/env python3
"""
Fetch authoritative consolidated Finnish statutes (Akoma Ntoso 3.0 XML)
from the Finlex Open Data API v1 and extract structured JSON summaries
for traceability and verification of Lean 4 formalizations.
"""

import gzip
import json
import os
import sys
import time
import urllib.request
import urllib.error
import xml.etree.ElementTree as ET
from pathlib import Path

BASE_URL = "https://opendata.finlex.fi/finlex/avoindata/v1/akn/fi/act/statute-consolidated"
USER_AGENT = "finnish-law-lean/0.1 (Lean 4 formalization of Finnish legislation)"

AKN_NS = {"akn": "http://docs.oasis-open.org/legaldocml/ns/akn/3.0"}

# Core Finnish statutes to fetch (year, number, short_name, english_name)
STATUTES = [
    (1999, "731", "perustuslaki", "Constitution of Finland"),
    (1930, "150", "maaraaikalaki", "Act on the Calculation of Statutory Time Limits"),
    (2003, "434", "hallintolaki", "Administrative Procedure Act"),
    (1929, "228", "oikeustoimilaki", "Contracts Act"),
    (1987, "355", "kauppalaki", "Sale of Goods Act"),
    (1978, "38", "kuluttajansuojalaki", "Consumer Protection Act"),
    (2013, "30", "maksuehtolaki", "Act on Payment Terms in Commercial Contracts"),
    (2003, "728", "vanhentumislaki", "Act on the Limitation of Debts"),
    (1974, "412", "vahingonkorvauslaki", "Tort Liability Act"),
    (1999, "361", "takauslaki", "Act on Guarantees and Third-Party Pledges"),
    (1947, "622", "velkakirjalaki", "Promissory Notes Act"),
    (1995, "481", "ahuoneistovuokralaki", "Act on Residential Leases"),
    (1995, "540", "maakaari", "Code of Real Estate"),
    (1992, "967", "valimiesmenettelylaki", "Arbitration Act"),
    (2006, "624", "osakeyhtiolaki", "Limited Liability Companies Act"),
    (2004, "120", "konkurssilaki", "Bankruptcy Act"),
    (1991, "758", "takaisinsaantilaki", "Act on Recovery to a Bankruptcy Estate"),
    (1994, "543", "vakuutussopimuslaki", "Insurance Contracts Act"),
    (1999, "513", "perintalaki", "Debt Collection Act"),
    (2009, "1599", "asuntoosakeyhtiolaki", "Housing Companies Act"),
    (1961, "404", "tekijanoikeuslaki", "Copyright Act"),
    (2018, "1050", "tietosuojalaki", "Data Protection Act"),
    (1929, "234", "avioliittolaki", "Marriage Act"),
    (2019, "872", "tyoaikalaki", "Working Time Act"),
    (2005, "162", "vuosilomalaki", "Annual Holidays Act"),
    (1993, "1501", "arvonlisaverolaki", "Value Added Tax Act"),
    (2016, "1397", "hankintalaki", "Public Procurement Act"),
    (2011, "948", "kilpailulaki", "Competition Act"),
    (2007, "705", "ulosottokaari", "Enforcement Code"),
    (1999, "621", "julkisuuslaki", "Act on the Openness of Government Activities"),
    (1734, "4-000", "oikeudenkaymiskaari", "Code of Judicial Procedure"),
    (2019, "808", "hallintoprosessilaki", "Administrative Judicial Procedure Act"),
    (1989, "503", "yhdistyslaki", "Associations Act"),
    (1997, "1336", "kirjanpitolaki", "Accounting Act"),
    (2015, "1141", "tilintarkastuslaki", "Auditing Act"),
    (1967, "550", "patenttilaki", "Patents Act"),
    (2018, "595", "liikesalaisuuslaki", "Trade Secrets Act"),
    (2003, "359", "kansalaisuuslaki", "Nationality Act"),
    (2018, "729", "tieliikennelaki", "Road Traffic Act"),
    (1940, "378", "perintojalahjaverolaki", "Inheritance and Gift Tax Act"),
    (1996, "931", "varainsiirtoverolaki", "Transfer Tax Act"),
    (1994, "843", "asuntokauppalaki", "Housing Transactions Act"),
    (1995, "482", "liikehuoneistovuokralaki", "Act on Commercial Leases"),
    (2014, "1325", "yhdenvertaisuuslaki", "Non-Discrimination Act"),
    (1986, "609", "tasaarvolaki", "Act on Equality between Women and Men"),
    (2015, "410", "kuntalaki", "Local Government Act"),
    (2010, "290", "maksupalvelulaki", "Payment Services Act"),
    (1993, "57", "velkajarjestelylaki", "Act on the Adjustment of the Debts of a Private Individual"),
    (2011, "806", "pakkokeinolaki", "Coercive Measures Act"),
    (1993, "47", "yrityssaneerauslaki", "Restructuring of Enterprises Act"),
    (1999, "442", "holhoustoimilaki", "Guardianship Services Act"),
    (2013, "421", "osuuskuntalaki", "Cooperatives Act"),
    (2015, "487", "saatiolaki", "Foundations Act"),
    (2023, "751", "rakentamislaki", "Building Act"),
    (2014, "527", "ymparistonsuojelulaki", "Environmental Protection Act"),
    (1992, "785", "potilaslaki", "Act on the Status and Rights of Patients"),
    (2020, "1214", "oppivelvollisuuslaki", "Compulsory Education Act"),
    (2004, "1224", "sairausvakuutuslaki", "Health Insurance Act"),
    (2014, "917", "viestintapalvelulaki", "Act on Electronic Communications Services"),
    (1990, "694", "tuotevastuulaki", "Product Liability Act"),
    (2019, "544", "tavaramerkkilaki", "Trademarks Act"),
    (2017, "444", "rahanpesulaki", "Anti-Money Laundering Act"),
    (2012, "746", "arvopaperimarkkinalaki", "Securities Markets Act"),
    (1995, "1558", "verotusmenettelylaki", "Act on Assessment Procedure"),
    (2017, "1102", "alkoholilaki", "Alcohol Act"),
    (2022, "775", "vanhemmuuslaki", "Parentage Act"),
    (1975, "704", "elatuslaki", "Child Maintenance Act"),
    (2007, "1438", "asevelvollisuuslaki", "Conscription Act"),
    (1998, "714", "vaalilaki", "Election Act"),
    (2021, "1333", "yhteistoimintalaki", "Co-operation Act"),
    (2002, "738", "tyoturvallisuuslaki", "Occupational Safety and Health Act"),
    (2002, "1290", "tyottomyysturvalaki", "Unemployment Security Act"),
    (2006, "395", "tyontekijanelakelaki", "Employees Pensions Act (TyEL)"),
    (2004, "301", "ulkomaalaislaki", "Aliens Act"),
    (1999, "530", "kokoontumislaki", "Assembly Act"),
    (2016, "460", "liikennevakuutuslaki", "Motor Liability Insurance Act"),
    (2023, "693", "elaintenhyvinvointilaki", "Animal Welfare Act"),
    (2015, "379", "kalastuslaki", "Fishing Act"),
    (2009, "617", "tunnistuslaki", "Act on Strong Electronic Identification and Electronic Trust Services"),
    (1997, "689", "rikosprosessilaki", "Criminal Procedure Act"),
    (2011, "805", "esitutkintalaki", "Criminal Investigation Act"),
    (2011, "872", "poliisilaki", "Police Act"),
    (2007, "417", "lastensuojelulaki", "Child Welfare Act"),
    (1997, "1412", "toimeentulotukilaki", "Act on Social Assistance"),
    (2014, "938", "asumistukilaki", "Act on General Housing Allowance"),
    (2007, "568", "kansanelakelaki", "National Pensions Act"),
    (1996, "1093", "metsalaki", "Forest Act"),
    (2023, "9", "luonnonsuojelulaki", "Nature Conservation Act"),
    (2016, "549", "tupakkalaki", "Tobacco Act"),
    (1998, "1", "ampumaaselaki", "Firearms Act"),
    (2007, "706", "verotaytantoonpanolaki", "Act on the Enforcement of Taxes and Public Payments"),
    (1979, "345", "tiekuljetussopimuslaki", "Road Transport Contracts Act"),
    (1994, "674", "merilaki", "Maritime Act"),
    (2014, "864", "ilmailulaki", "Aviation Act"),
    (2016, "1227", "tartuntatautilaki", "Communicable Diseases Act"),
    (2011, "379", "pelastuslaki", "Rescue Act"),
    (1987, "395", "laakelaki", "Medicines Act"),
    (1994, "65", "opintotukilaki", "Student Financial Aid Act"),
    (2018, "540", "varhaiskasvatuslaki", "Act on Early Childhood Education and Care"),
    (2009, "558", "yliopistolaki", "Universities Act"),
    (2014, "610", "luottolaitoslaki", "Act on Credit Institutions"),
    (2013, "588", "sahkomarkkinalaki", "Electricity Market Act"),
    (2001, "1047", "arpajaislaki", "Lotteries Act"),
    (1983, "361", "lapsenhuoltolaki", "Child Custody and Right of Access Act"),
    (2012, "22", "adoptiolaki", "Adoption Act"),
    (2017, "946", "nimilaki", "Forenames and Surnames Act"),
    (2011, "26", "avopuolisolaki", "Act on the Dissolution of the Household of Cohabiting Partners"),
    (2007, "648", "edunvalvontavaltuutuslaki", "Act on Continuing Powers of Attorney"),
    (2006, "671", "passilaki", "Passport Act"),
    (2011, "386", "ajokorttilaki", "Driving Licence Act"),
    (2005, "578", "rajavartiolaki", "Border Guard Act"),
    (2015, "1085", "turvallisuuspalvelulaki", "Private Security Services Act"),
    (2001, "1145", "meripelastuslaki", "Maritime Search and Rescue Act"),
    (1999, "132", "alueidenkayttolaki", "Land Use Act"),
    (2011, "587", "vesilaki", "Water Act"),
    (2011, "621", "kaivoslaki", "Mining Act"),
    (1993, "615", "metsastyslaki", "Hunting Act"),
    (2011, "646", "jatelaki", "Waste Act"),
    (1946, "436", "tyoehtosopimuslaki", "Collective Agreements Act"),
    (1994, "750", "valtionvirkamieslaki", "State Civil Servants Act"),
    (2015, "459", "tyotapaturmalaki", "Workers' Compensation Act"),
    (1993, "998", "nuortentyontekijainlaki", "Young Workers' Act"),
    (2004, "759", "tyoelamantietosuojalaki", "Act on the Protection of Privacy in Working Life"),
    (1992, "654", "kiinteistoverolaki", "Real Estate Tax Act"),
    (2020, "777", "autoverolaki", "Car Tax Act"),
    (2003, "1281", "ajoneuvoverolaki", "Vehicle Tax Act"),
    (2010, "182", "valmisteverotuslaki", "Excise Taxation Act"),
    (1996, "1118", "ennakkoperintalaki", "Tax Prepayment Act"),
    (2023, "564", "kaupparekisterilaki", "Trade Register Act"),
    (1979, "128", "toiminimilaki", "Business Names Act"),
    (2008, "878", "finanssivalvontalaki", "Act on the Financial Supervisory Authority"),
    (2021, "297", "elintarvikelaki", "Food Act"),
    (1992, "734", "asiakasmaksulaki", "Act on Client Fees in Healthcare and Social Welfare"),
    (1998, "628", "perusopetuslaki", "Basic Education Act"),
    (2018, "714", "lukiolaki", "Act on General Upper Secondary Education"),
    (2003, "423", "kielilaki", "Language Act"),
    (2016, "1492", "kirjastolaki", "Public Libraries Act"),
    (2003, "460", "sananvapauslaki", "Act on the Exercise of Freedom of Expression in Mass Media"),
    (1992, "417", "kauppaedustajalaki", "Act on Commercial Representatives and Salesmen"),
    (1988, "389", "avoinyhtiolaki", "Partnerships Act"),
    (1978, "1061", "sopmenlaki", "Unfair Business Practices Act"),
    (2007, "8", "kuluttajariitalautakuntalaki", "Act on the Consumer Disputes Board"),
    (2004, "11", "rahoitusvakuuslaki", "Financial Collateral Act"),
    (2012, "747", "sijoituspalvelulaki", "Investment Services Act"),
    (2014, "1195", "rahoitusvakauslaki", "Act on the Financial Stability Authority"),
    (2019, "213", "sijoitusrahastolaki", "Act on Common Funds"),
    (2008, "521", "vakuutusyhtiolaki", "Insurance Companies Act"),
    (2017, "348", "arvoosuuslaki", "Act on the Book-Entry System and Clearing Operations"),
    (2019, "306", "digipalvelulaki", "Act on the Provision of Digital Services"),
    (2003, "13", "asiointilaki", "Act on Electronic Services and Communication in the Public Sector"),
    (2019, "906", "tiedonhallintalaki", "Act on Information Management in Public Administration"),
    (2017, "252", "yvalaki", "Act on Environmental Impact Assessment Procedure"),
    (2021, "611", "hyvinvointialuelaki", "Act on Wellbeing Services Counties"),
    (2010, "703", "takuuelakelaki", "Act on Guarantee Pension"),
    (1992, "796", "lapsilisalaki", "Child Benefit Act"),
    (2014, "1301", "sosiaalihuoltolaki", "Social Welfare Act"),
    (2023, "675", "vammaispalvelulaki", "Disability Services Act"),
    (2012, "980", "vanhuspalvelulaki", "Act on Supporting the Functional Capacity of the Older Population"),
    (2005, "767", "vankeuslaki", "Imprisonment Act"),
    (1998, "898", "lahestymiskiellolaki", "Act on Restraining Orders"),
    (2005, "1204", "rikosvahinkolaki", "Act on Compensation for Crime Damage"),
    (2008, "373", "huumausainelaki", "Narcotics Act"),
    (2009, "362", "viivastyshyvityslaki", "Act on Compensation for Excessive Duration of Judicial Proceedings"),
    (2017, "901", "matkapalvelulaki", "Act on Travel Service Combinations"),
    (2000, "1075", "valitysliikelaki", "Act on Real Estate Agencies and Letting Agencies"),
    (2000, "1074", "valityslaki", "Act on Brokerage of Real Estate and Rental Apartments"),
    (1992, "1353", "panttilainauslaki", "Pawnshops Act"),
    (2006, "308", "majoitusravitsemislaki", "Act on Accommodation and Food Service Operations"),
    (2017, "320", "liikennepalvelulaki", "Act on Transport Services"),
    (2019, "782", "vesiliikennelaki", "Water Traffic Act"),
    (2018, "1302", "raideliikennelaki", "Rail Traffic Act"),
    (2011, "415", "postilaki", "Postal Act"),
    (2005, "503", "maantielaki", "Act on the Transport System and Highways"),
    (2017, "587", "maakaasumarkkinalaki", "Natural Gas Market Act"),
    (2014, "162", "aifmlaki", "Act on Alternative Investment Fund Managers"),
    (2022, "203", "joukkorahoituslaki", "Act on Crowdfunding Service Providers"),
    (2024, "402", "kryptovaralaki", "Act on Crypto-Asset Service Providers and Markets"),
    (1984, "634", "yrityskiinnityslaki", "Enterprise Mortgage Act"),
    (1992, "1578", "maksunsaantijarjestyslaki", "Act on the Order of Priority of Claims"),
    (2002, "257", "oikeusapulaki", "Legal Aid Act"),
    (2011, "394", "tuomioistuinsovittelulaki", "Act on Mediation in Civil Matters"),
    (2007, "444", "ryhmakannelaki", "Act on Class Actions"),
    (2015, "1455", "tuomioistuinmaksulaki", "Act on Court Fees"),
    (2006, "1272", "yrittajanelakelaki", "Self-Employed Persons' Pensions Act (YEL)"),
    (2010, "1326", "terveydenhuoltolaki", "Health Care Act"),
    (1990, "1116", "mielenterveyslaki", "Mental Health Act"),
    (2016, "1503", "varhaiskasvatusmaksulaki", "Act on Client Fees in Early Childhood Education and Care"),
    (1996, "1128", "kotihoidontukilaki", "Act on Child Home Care and Private Care Allowance"),
    (1971, "221", "mallioikeuslaki", "Registered Designs Act"),
    (1991, "800", "hyodyllisyysmallilaki", "Utility Models Act"),
    (2009, "1279", "kasvinjalostajanoikeuslaki", "Plant Breeders' Rights Act"),
    (2012, "12", "kansalaisaloitelaki", "Citizens' Initiative Act"),
    (2010, "754", "sakkomenettelylaki", "Act on the Imposition of a Fine and a Fixed Petty Fine"),
    (2011, "1552", "valmiuslaki", "Emergency Powers Act"),
    (1991, "1083", "puolustustilalaki", "State of Defence Act"),
    (2019, "590", "sotilastiedustelulaki", "Act on Military Intelligence"),
    (2010, "692", "hatakeskuslaki", "Act on Emergency Response Centre Operations"),
    (2023, "652", "kirkkolaki", "Church Act"),
    (2021, "393", "asumisoikeuslaki", "Act on Right-of-Occupancy Housing"),
    (1977, "603", "lunastuslaki", "Expropriation Act"),
    (2018, "560", "yksityistielaki", "Private Roads Act"),
    (1920, "26", "naapuruussuhdelaki", "Adjoining Properties Act"),
    (1958, "180", "yhteisomistuslaki", "Co-ownership Act"),
    (1968, "360", "elinkeinoverolaki", "Business Income Tax Act"),
    (1967, "543", "maatilaverolaki", "Agricultural Income Tax Act"),
    (1978, "627", "lahdeverolaki", "Act on the Taxation of Nonresidents' Income"),
    (2016, "304", "tullilaki", "Customs Act"),
    (1994, "1472", "polttoaineverolaki", "Act on Excise Duty on Liquid Fuels"),
    (1998, "866", "palkkaturvalaki", "Pay Security Act"),
    (2003, "304", "kunnallinenviranhaltijalaki", "Act on Municipal and Wellbeing County Officeholders"),
    (1979, "273", "opintovapaalaki", "Study Leave Act"),
    (2001, "1383", "tyoterveyshuoltolaki", "Occupational Health Care Act"),
    (2006, "44", "tyosuojeluvalvontalaki", "Act on Occupational Safety and Health Enforcement"),
    (2012, "688", "biopankkilaki", "Biobank Act"),
    (2018, "859", "sateilylaki", "Radiation Act"),
    (2013, "599", "kemikaalilaki", "Chemicals Act"),
    (2023, "703", "asiakastietolaki", "Act on Processing of Client Data in Social and Health Care"),
    (1994, "559", "ammattihenkilolaki", "Health Care Professionals Act"),
    (1993, "770", "rikosrekisterilaki", "Criminal Records Act"),
    (2015, "400", "yhdyskuntaseuraamuslaki", "Act on the Enforcement of Community Sanctions"),
    (2019, "32", "syyttajalaitoslaki", "Act on the National Prosecution Authority"),
    (1970, "456", "luovuttamislaki", "Extradition Act"),
    (2002, "672", "sakontaytantoonpanolaki", "Act on the Enforcement of a Fine"),
    (2002, "197", "oikeusasiamieslaki", "Parliamentary Ombudsman Act"),
    (2000, "193", "oikeuskanslerilaki", "Chancellor of Justice Act"),
    (1969, "10", "puoluelaki", "Act on Political Parties"),
    (2009, "273", "vaalirahoituslaki", "Act on a Candidate's Election Funding"),
    (1991, "1144", "ahvenanmaanitsehallintolaki", "Act on the Autonomy of Åland"),
    (2007, "1446", "siviilipalveluslaki", "Non-Military Service Act"),
    (2003, "453", "uskonnonvapauslaki", "Freedom of Religion Act"),
    (1978, "380", "lippulaki", "Act on the Flag of Finland"),
    (1994, "831", "arkistolaki", "Archives Act"),
    (2009, "661", "vaestotietolaki", "Act on the Population Information System"),
    (2019, "948", "potilasvakuutuslaki", "Patient Insurance Act"),
    (1994, "737", "ymparistovahinkolaki", "Environmental Damages Act"),
    (1972, "484", "ydinvastuulaki", "Nuclear Liability Act"),
    (1988, "778", "loytotavaralaki", "Lost Property Act"),
    (2003, "457", "hautaustoimilaki", "Burial Act"),
    (1998, "214", "suomenpankkilaki", "Act on the Bank of Finland"),
    (2022, "151", "kiinnitysluottopankkilaki", "Act on Mortgage Credit Banks and Covered Bonds"),
    (2007, "527", "luottotietolaki", "Credit Information Act"),
    (2022, "739", "positiivinenluottorekisterilaki", "Act on the Positive Credit Register"),
    (2016, "1398", "erityisalojenhankintalaki", "Utilities Procurement Act"),
    (2014, "932", "ammattikorkeakoululaki", "Universities of Applied Sciences Act"),
    (2017, "531", "ammatillinenkoulutuslaki", "Act on Vocational Education and Training"),
    (2005, "566", "kelakuntoutuslaki", "Kela Rehabilitation Act"),
    (2016, "1285", "nuorisolaki", "Youth Act"),
    (2015, "390", "liikuntalaki", "Act on the Promotion of Sports and Physical Activity"),
    (1966, "258", "maanvuokralaki", "Land Lease Act"),
    (1963, "295", "muinaismuistolaki", "Antiquities Act"),
    (2013, "50", "energiatodistuslaki", "Act on Energy Performance Certificates for Buildings"),
    (1995, "554", "kiinteistonmuodostamislaki", "Real Estate Formation Act"),
    (2018, "1328", "huoneistotietolaki", "Act on the Residential and Commercial Property Information System"),
    (2016, "673", "tuomioistuinlaki", "Courts Act"),
    (1958, "496", "asianajajalaki", "Advocates Act"),
    (2011, "715", "lupalakimieslaki", "Licensed Legal Counsel Act"),
    (2007, "370", "ytjulkisuuslaki", "Act on the Publicity of Court Proceedings in General Courts"),
    (2007, "381", "htjulkisuuslaki", "Act on the Publicity of Administrative Court Proceedings"),
    (2005, "665", "kkolaki", "Supreme Court Act"),
    (2006, "1265", "kholaki", "Supreme Administrative Court Act"),
    (2013, "100", "markkinaoikeuslaki", "Market Court Proceedings Act"),
    (1974, "646", "tyotuomioistuinlaki", "Labour Court Act"),
    (2016, "677", "vakuutusoikeuslaki", "Insurance Court Proceedings Act"),
    (2003, "175", "valtioneuvostolaki", "Government Act"),
    (1988, "423", "talousarviolaki", "State Budget Act"),
    (1992, "150", "maksuperustelaki", "Act on Criteria for Charges Payable to the State"),
    (2001, "688", "valtionavustuslaki", "Act on Discretionary Government Transfers"),
    (2000, "676", "vtvlaki", "Act on the National Audit Office"),
    (1994, "201", "kotikuntalaki", "Municipality of Residence Act"),
    (2016, "663", "henkilokorttilaki", "Identity Card Act"),
    (2009, "1698", "kuntajakolaki", "Act on Municipal Structure"),
    (2010, "1062", "liikelaitoslaki", "State Enterprises Act"),
    (1990, "1113", "uhkasakkolaki", "Act on Conditional Fines"),
    (2005, "768", "tutkintavankeuslaki", "Remand Imprisonment Act"),
    (2003, "1286", "euluovuttamislaki", "EU Extradition Act"),
    (2007, "1383", "pohjoismainenluovuttamislaki", "Nordic Extradition Act"),
    (1994, "4", "kvrikosoikeusapulaki", "International Legal Assistance in Criminal Matters Act"),
    (2003, "612", "jarjestyslaki", "Public Order Act"),
    (2019, "863", "rahankerayslaki", "Money Collection Act"),
    (2005, "390", "kemikaaliturvallisuuslaki", "Act on Safe Handling of Dangerous Chemicals and Explosives"),
    (2006, "841", "poliisisailolaki", "Act on the Treatment of Persons in Police Custody"),
    (2019, "582", "tietoliikennetiedustelulaki", "Act on Civilian Signals Intelligence"),
    (2005, "1015", "rikossovittelulaki", "Act on Mediation in Criminal and Certain Civil Cases"),
    (2022, "423", "ilmastolaki", "Climate Act"),
    (2023, "1270", "paastokauppalaki", "Emissions Trading Act"),
    (1987, "990", "ydinenergialaki", "Nuclear Energy Act"),
    (2013, "590", "energiamarkkinavalvontalaki", "Act on Supervision of Electricity and Natural Gas Markets"),
    (2010, "1396", "uusiutuvatuotantotukilaki", "Act on Production Subsidy for Electricity from Renewable Energy Sources"),
    (2007, "446", "jakeluvelvoitelaki", "Act on Promoting the Use of Biofuels for Transport"),
    (2009, "494", "patoturvallisuuslaki", "Dam Safety Act"),
    (2001, "119", "vesihuoltolaki", "Water Services Act"),
    (2014, "1429", "energiatehokkuuslaki", "Energy Efficiency Act"),
    (2023, "314", "kaivosmineraaliverolaki", "Mining Mineral Tax Act"),
    (2016, "768", "ovmlaki", "Act on Assessment Procedure for Self-Assessed Taxes"),
    (2018, "11", "veronkantolaki", "Tax Collection Act"),
    (1999, "1346", "verojulkisuuslaki", "Act on Public Disclosure and Confidentiality of Tax Information"),
    (1995, "1556", "viivekorkolaki", "Act on Tax Surtax and Late-Payment Interest"),
    (1994, "1471", "alkoholiverolaki", "Act on Excise Duty on Alcohol and Alcoholic Beverages"),
    (1994, "1470", "tupakkaverolaki", "Act on Tobacco Tax"),
    (2010, "1127", "virvoitusjuomaverolaki", "Act on Excise Duty on Soft Drinks"),
    (1996, "1260", "sahkoverolaki", "Act on Excise Duty on Electricity and Certain Fuels"),
    (2010, "1126", "jateverolaki", "Waste Tax Act"),
    (1992, "552", "arpajaisverolaki", "Lottery Tax Act"),
    (2010, "297", "maksulaitoslaki", "Payment Institutions Act"),
    (2017, "574", "joukkolainaedustajalaki", "Act on Bondholders' Representatives"),
    (2017, "1070", "rahoitusvalinekauppalaki", "Act on Trading in Financial Instruments"),
    (2018, "234", "vakuutustentarjoamislaki", "Act on Insurance Distribution"),
    (1984, "603", "tyottomyyskassalaki", "Unemployment Funds Act"),
    (1997, "354", "tyoelakeyhtiolaki", "Act on Earnings-Related Pension Insurance Companies"),
    (2021, "946", "elakesaatiolaki", "Act on Pension Foundations and Pension Funds"),
    (2006, "1233", "tilaajavastuulaki", "Act on the Contractor's Obligations and Liability"),
    (2014, "1194", "kriisinratkaisulaki", "Act on Resolution of Credit Institutions and Investment Firms"),
    (2004, "742", "eurooppayhtiolaki", "European Company Act (SE)"),
    (2006, "1280", "maatalousyrittajanelakelaki", "Farmers' Pensions Act (MYEL)"),
    (2006, "1290", "merimieselakelaki", "Seafarers' Pensions Act (MEL)"),
    (2016, "81", "juelaki", "Public Sector Pensions Act (JuEL)"),
    (2011, "756", "merityosopimuslaki", "Seafarers' Employment Contracts Act"),
    (1976, "296", "merityoaikalaki", "Seafarers' Working Hours Act"),
    (1962, "420", "tyoriitasovittelulaki", "Act on Mediation in Labour Disputes"),
    (1993, "16", "tyosuojeluhallintolaki", "Act on Occupational Safety and Health Administration"),
    (2016, "447", "lahetettytyontekijalaki", "Act on Posting Workers"),
    (2010, "934", "henkilostorahastolaki", "Act on Personnel Funds"),
    (1998, "555", "tyottomyysetuusrahoituslaki", "Act on the Financing of Unemployment Benefits"),
    (1999, "488", "laaketieteellinentutkimuslaki", "Medical Research Act"),
    (2001, "101", "kudoslaki", "Act on the Medical Use of Human Organs, Tissues and Cells"),
    (1970, "239", "raskaudenkeskeyttamislaki", "Act on Termination of Pregnancy"),
    (2006, "1237", "hedelmoityshoitolaki", "Act on Assisted Fertility Treatments"),
    (1994, "763", "terveydensuojelulaki", "Health Protection Act"),
    (2000, "812", "sosiaalihuollonasiakaslaki", "Act on the Status and Rights of Social Welfare Clients"),
    (2008, "580", "elatustukilaki", "Child Maintenance Allowance Act"),
    (2007, "570", "vammaisetuuslaki", "Act on Disability Benefits"),
    (2007, "571", "elakkeensaajanasumistukilaki", "Act on Housing Allowance for Pensioners"),
    (2005, "937", "omaishoidontukilaki", "Act on Support for Informal Care"),
    (2011, "920", "kuluttajaturvallisuuslaki", "Consumer Safety Act"),
    (2020, "566", "kuluttajatoimivaltuuslaki", "Act on Certain Powers of Consumer Protection Authorities"),
    (2016, "1137", "markkinavalvontalaki", "Act on Market Surveillance of Certain Products"),
    (2016, "1135", "sahkoturvallisuuslaki", "Electrical Safety Act"),
    (2011, "707", "mittauslaitelaki", "Measuring Instruments Act"),
    (2011, "710", "kuvaohjelmalaki", "Act on Audiovisual Programmes"),
    (1993, "1380", "yleisradiolaki", "Act on Yleisradio Oy"),
    (2023, "541", "vaklaki", "Act on Transport of Dangerous Goods"),
    (1932, "242", "vekselilaki", "Bills of Exchange Act"),
    (1932, "244", "shekkilaki", "Cheques Act"),
    (2021, "76", "elaintautilaki", "Animal Diseases Act"),
    (2000, "29", "elainlaakarilaki", "Veterinary Practice Act"),
    (2021, "1069", "elaintunnistuslaki", "Act on Identification and Registration of Animals"),
    (2020, "1263", "rehulaki", "Feed Act"),
    (2022, "711", "lannoitelaki", "Fertiliser Act"),
    (2019, "1110", "kasvinterveyslaki", "Plant Health Act"),
    (1994, "1415", "merensuojelulaki", "Act on the Protection of the Sea"),
    (2004, "1299", "vesienhoitolaki", "Act on the Organisation of River Basin Management and Marine Strategy"),
    (1990, "848", "poronhoitolaki", "Reindeer Husbandry Act"),
    (2009, "105", "riistavahinkolaki", "Game Animal Damages Act"),
    (2019, "502", "ylioppilastutkintolaki", "Act on the Matriculation Examination"),
    (1998, "632", "vapaasivistystyolaki", "Liberal Adult Education Act"),
    (1998, "633", "taiteenperusopetuslaki", "Act on Basic Education in the Arts"),
    (2019, "314", "museolaki", "Museums Act"),
    (2010, "498", "rakennusperintolaki", "Act on the Protection of the Built Heritage"),
    (2016, "933", "kulttuuriesinemaastavientilaki", "Act on Restricting the Export of Cultural Objects"),
    (2009, "922", "suomenakatemialaki", "Act on the Academy of Finland"),
    (2016, "564", "opetushallituslaki", "Act on the Finnish National Agency for Education"),
    (2013, "889", "kansallisgallerialaki", "Finnish National Gallery Act"),
    (2009, "1705", "okmrahoituslaki", "Act on the Financing of Educational and Cultural Provision"),
    (2021, "82", "ajoneuvolaki", "Vehicles Act"),
    (2011, "727", "pysakoinninvalvontalaki", "Act on Parking Enforcement"),
    (2007, "110", "ratalaki", "Railways Act"),
    (2009, "1672", "merenkulunymparistolaki", "Act on Environmental Protection in Maritime Transport"),
    (1995, "370", "alusturvallisuuslaki", "Act on the Supervision of Ship Safety"),
    (2023, "561", "luotsauslaki", "Pilotage Act"),
    (2018, "63", "avaruustoimintalaki", "Act on Space Activities"),
    (2004, "485", "satamaturvatoimilaki", "Act on Security Measures on Certain Ships and in Ports"),
    (2018, "935", "traficomlaki", "Act on the Finnish Transport and Communications Agency"),
    (2000, "755", "aluevalvontalaki", "Territorial Surveillance Act"),
    (2023, "681", "kotoutumislaki", "Act on the Promotion of Immigrant Integration"),
    (2011, "746", "vastaanottolaki", "Act on the Reception of Persons Applying for International Protection"),
    (1995, "974", "saamelaiskarajalaki", "Act on the Sámi Parliament"),
    (2003, "1086", "saamenkielilaki", "Sámi Language Act"),
    (2007, "551", "puolustusvoimalaki", "Act on the Defence Forces"),
    (2007, "556", "vapaaehtoinenmaanpuolustuslaki", "Act on Voluntary National Defence"),
    (2006, "211", "kriisinhallintalaki", "Act on Military Crisis Management"),
    (2021, "618", "kuntienvaltionosuuslaki", "Act on Central Government Transfers to Local Government for Basic Public Services"),
    (2021, "617", "hyvinvointialuerahoituslaki", "Act on the Financing of Wellbeing Services Counties"),
    (2021, "613", "pelastustoimenjarjestamislaki", "Act on Organising Rescue Services"),
    (2000, "40", "eduskunnantyojarjestys", "Parliament's Rules of Procedure"),
    (2000, "196", "valtakunnanoikeuslaki", "Act on the High Court of Impeachment"),
    (2003, "1197", "eduskunnanvirkamieslaki", "Act on Parliamentary Civil Servants"),
    (1947, "328", "kansanedustajanpalkkiolaki", "Act on Representatives' Remuneration"),
    (2006, "1096", "ministeripalkkiolaki", "Act on Ministerial Remuneration"),
    (1999, "1032", "presidentinpalkkiolaki", "Act on the Remuneration of the President of the Republic"),
    (1978, "381", "vaakunalaki", "Act on the Coat of Arms of Finland"),
    (1987, "571", "kansanaanestyslaki", "Act on Procedure in Consultative Referendums"),
    (1999, "498", "konsulipalvelulaki", "Consular Services Act"),
    (2000, "188", "saadoskokoelmalaki", "Act on the Statute Book of Finland"),
    (2012, "484", "yleverolaki", "Public Broadcasting Tax Act"),
    (1966, "664", "vakuutusmaksuverolaki", "Insurance Premium Tax Act"),
    (2002, "476", "tonnistoverolaki", "Tonnage Tax Act"),
    (1990, "1341", "korkotulonlahdeverolaki", "Act on Tax at Source on Interest Income"),
    (1986, "825", "konserniavustuslaki", "Act on Group Contributions in Taxation"),
    (1994, "1217", "valiyhteisolaki", "Act on Taxation of Shareholders of Controlled Foreign Companies"),
    (1995, "1552", "menetelmalaki", "Act on Elimination of International Double Taxation"),
    (2010, "503", "verohallintolaki", "Act on the Tax Administration"),
    (2021, "473", "veronumerolaki", "Act on the Tax Number and Tax Number Register"),
    (2010, "1207", "harmaantalouslaki", "Act on the Grey Economy Information Unit"),
    (2001, "244", "ytjlaki", "Business Information Act"),
    (2006, "906", "eurooppaosuuskuntalaki", "European Cooperative Society Act (SCE)"),
    (1967, "656", "tyosuhdekeksintolaki", "Act on the Right in Employee Inventions"),
    (2006, "369", "korkeakoulukeksintolaki", "Act on the Right in Inventions made at Higher Education Institutions"),
    (1991, "32", "piirimallilaki", "Act on the Exclusive Right in the Layout-Design of an Integrated Circuit"),
    (2016, "1494", "yhteishallinnointilaki", "Act on Collective Management of Copyright"),
    (2009, "573", "kaupanvahvistajalaki", "Public Purchase Witnesses Act"),
    (2001, "1502", "saastopankkilaki", "Savings Banks Act"),
    (2013, "423", "osuuspankkilaki", "Act on Cooperative Banks"),
    (2001, "1501", "liikepankkilaki", "Act on Commercial Banks"),
    (1996, "619", "huoltotaantoonpanolaki", "Act on Enforcement of Decisions on Child Custody and Right of Access"),
    (2005, "127", "kuolleeksijulistamislaki", "Act on Declaration of Death"),
    (1931, "281", "maksutalletuslaki", "Act on Deposit of Money, Securities or Documents in Payment of Debt"),
    (1988, "688", "noutamattajattolaki", "Act on a Trader's Right to Sell an Uncollected Item"),
    (2013, "658", "kuittilaki", "Act on the Obligation to Offer a Receipt in Cash Sales"),
    (2023, "186", "luotonantajarekisterilaki", "Act on Registration of Certain Credit Providers and Credit Intermediaries"),
    (1995, "109", "konkurssiasiamieslaki", "Act on Supervision of the Administration of Bankruptcy Estates"),
    (1986, "505", "haastemieslaki", "Process Servers Act"),
    (2016, "477", "oikeusapupiirilaki", "Act on State Legal Aid and Public Guardianship Districts"),
    (2015, "1590", "oikeustulkkirekisterilaki", "Act on the Register of Legal Interpreters"),
    (2015, "669", "rikosuhrimaksulaki", "Act on Victim Surcharge"),
    (1974, "422", "koppikorvauslaki", "Act on Compensation from State Funds for Arrest or Conviction of an Innocent Person"),
    (2018, "1054", "rikostietosuojalaki", "Act on the Processing of Personal Data in Criminal Matters"),
    (2019, "616", "poliisitietosuojalaki", "Act on the Processing of Personal Data by the Police"),
    (2019, "639", "rajatietosuojalaki", "Act on the Processing of Personal Data by the Border Guard"),
    (2019, "650", "tullitietosuojalaki", "Act on the Processing of Personal Data by Customs"),
    (2015, "623", "tullirikostorjuntalaki", "Act on Crime Prevention by Customs"),
    (2018, "108", "rajarikostorjuntalaki", "Act on Crime Prevention by the Border Guard"),
    (2019, "121", "tiedusteluvalvontalaki", "Act on Oversight of Intelligence Gathering"),
    (1967, "659", "pakotelaki", "Act on Enforcement of Certain Obligations of Finland as a Member of the UN and EU"),
    (2005, "677", "tyoelakemuutoksenhakulaki", "Act on the Pension Appeal Board"),
    (2006, "1299", "sosiaaliturvamuutoksenhakulaki", "Act on the Social Security Appeal Board"),
    (2010, "1316", "tapaturmamuutoksenhakulaki", "Act on the Accident Appeal Board"),
    (2023, "380", "tyovoimapalvelulaki", "Act on Organising Employment Services"),
    (1990, "725", "hallintoedustuslaki", "Act on Personnel Representation in the Administration of Undertakings"),
    (2013, "1233", "valtionytlaki", "Act on Co-operation within Government Agencies and Institutions"),
    (2007, "449", "kunnan_ytlaki", "Act on Co-operation between Employer and Employees in Municipalities and Wellbeing Counties"),
    (2015, "873", "myel_tapaturmalaki", "Farmers' Occupational Accidents and Diseases Act"),
    (2009, "276", "urheilijanturvalaki", "Act on Accident and Pension Coverage for Athletes"),
    (1984, "433", "merimiesvuosilomalaki", "Seafarers' Annual Holidays Act"),
    (2021, "612", "sotejarjestamislaki", "Act on Organising Healthcare and Social Welfare Services"),
    (2023, "741", "sotevalvontalaki", "Act on Supervision of Social Welfare and Healthcare"),
    (2007, "61", "laakemaarayslaki", "Act on Electronic Prescriptions"),
    (2021, "719", "laakinnallinenlaitelaki", "Medical Devices Act"),
    (2013, "1201", "rajatylittavaterveyslaki", "Act on Cross-Border Health Care"),
    (2005, "197", "veripalvelulaki", "Blood Service Act"),
    (1993, "477", "aitiysavustuslaki", "Maternity Grant Act"),
    (2019, "16", "asumisperusteinenlaki", "Act on Residence-Based Social Security in Cross-Border Cases"),
    (2002, "1133", "sosiaalinenluototuslaki", "Act on Social Lending"),
    (2015, "263", "perhehoitolaki", "Family Care Act"),
    (1997, "48", "koulumatkatukilaki", "School Transport Subsidy Act"),
    (2017, "93", "tutkintoviitekehyslaki", "Act on the National Framework for Qualifications"),
    (2015, "1385", "ulkomaantutkintolaki", "Act on Eligibility for Public Posts Provided by Foreign Higher Education"),
    (2015, "1384", "ammattipatevyyslaki", "Act on Recognition of Professional Qualifications"),
    (2017, "884", "opintorekisterilaki", "Act on National Registers of Education Records"),
    (2019, "695", "ythslaki", "Act on Healthcare for Students in Higher Education (FSHS)"),
    (2007, "1433", "vapaakappalelaki", "Act on Collecting and Preserving Cultural Materials"),
    (2007, "1434", "kavilaki", "Act on the National Audiovisual Institute"),
    (2007, "1231", "auktorisoitukaantajalaki", "Act on Authorised Translators"),
    (2004, "964", "ykilaki", "Act on National Certificates of Language Proficiency (YKI)"),
    (2001, "604", "korkotukilaki", "Act on Interest Subsidy for Rental Housing Loans and Right-of-Occupancy Loans"),
    (1993, "1190", "aravarajoituslaki", "Act on Restrictions on the Use, Assignment and Redemption of Arava Rental Dwellings"),
    (1985, "392", "kiinteistorekisterilaki", "Real Estate Register Act"),
    (1995, "558", "kiinteistotoimitusmaksulaki", "Act on Cadastral Survey Fees"),
    (2019, "470", "ulkomaalaiskiinteistolaki", "Act on Transfers of Real Estate Requiring Special Permission"),
    (2019, "469", "valtionetuostolaki", "Act on the State's Right of Pre-emption in Certain Areas"),
    (1977, "608", "etuostolaki", "Pre-emption Act"),
    (2012, "954", "rakennustuotelaki", "Act on the Type Approval of Certain Construction Products"),
    (2020, "733", "latauspistelaki", "Act on Equipping Buildings with Electric Vehicle Charging Points"),
    (2016, "1134", "hissiturvallisuuslaki", "Lift Safety Act"),
    (1995, "1710", "maastoliikennelaki", "Off-Road Traffic Act"),
    (1995, "253", "kolttalaki", "Skolt Act"),
    (2013, "1087", "metsatuholaki", "Act on the Prevention of Forest Damages"),
    (1998, "534", "metsanhoitoyhdistyslaki", "Forest Management Associations Act"),
    (2003, "109", "yhteismetsalaki", "Act on Jointly Owned Forests"),
    (2011, "418", "metsakeskuslaki", "Act on the Finnish Forest Centre"),
    (2016, "234", "metsahallituslaki", "Act on Metsähallitus"),
    (2011, "158", "riistahallintolaki", "Wildlife Administration Act"),
    (2015, "1709", "vieraslajilaki", "Act on Managing the Risk Caused by Invasive Alien Species"),
    (2010, "620", "tulvariskilaki", "Flood Risk Management Act"),
    (1993, "512", "alusrekisterilaki", "Ship Register Act"),
    (2009, "1686", "alustekninenturvalaki", "Act on the Technical Safety and Safe Operation of Ships"),
    (2009, "1687", "laivavaki_laki", "Act on Ships' Crews and the Safety Management of Ships"),
    (2007, "1277", "meriliikennetukilaki", "Act on Improving the Competitiveness of Ships Used for Sea Transport"),
    (2005, "623", "alusliikennepalvelulaki", "Vessel Traffic Service Act (VTS)"),
    (2019, "657", "pnrlaki", "Act on the Use of Air Passenger Name Record Data"),
    (2011, "210", "lentoasemaverkkolaki", "Act on the Airport Network and Airport Charges"),
    (2019, "1508", "ajoneuvonsiirtolaki", "Act on the Removal of Vehicles"),
    (1978, "669", "kadunkunnossapitolaki", "Act on the Maintenance and Sanitation of Streets and Certain Public Areas"),
    (1979, "469", "tarkastusmaksulaki", "Act on Penalty Fares in Public Transport"),
    (2004, "280", "tilastolaki", "Statistics Act"),
    (2007, "223", "yhteispalvelulaki", "Act on Joint Service in Public Administration"),
    (2015, "10", "tuvelaki", "Act on Public Administration Security Network Operations"),
    (2016, "571", "suomifilaki", "Act on Common e-Service Support Services for Public Administration"),
    (2005, "200", "sovalaki", "Act on the Assessment of the Effects of Certain Plans and Programmes on the Environment"),
    (2025, "124", "kyberturvallisuuslaki", "Cybersecurity Act (NIS2)"),
    (2013, "1226", "valtorilaki", "Act on the Provision of Shared Government ICT Services"),
    (2009, "421", "paikkatietolaki", "Act on Spatial Data Infrastructure"),
    (2005, "920", "akkreditointilaki", "Act on Verification of Competence of Conformity Assessment Services"),
    (2011, "1531", "puolustushankintalaki", "Act on Public Defence and Security Contracts"),
    (2024, "500", "kaksikayttovientilaki", "Act on the Control of Exports of Dual-Use Items"),
    (2012, "282", "puolustustarvikevientilaki", "Act on the Export of Defence Materiel"),
    (1992, "1390", "huoltovarmuuslaki", "Act on the Measures Necessary to Secure Security of Supply"),
    (1994, "1070", "velvoitevarastointilaki", "Act on Compulsory Stockholding of Imported Fuels"),
    (2008, "979", "laakevarastointilaki", "Act on Mandatory Reserve Supplies of Medicines"),
    (2013, "393", "biopolttoainelaki", "Act on Biofuels, Bioliquids and Biomass Fuels"),
    (2000, "1029", "jalometallilaki", "Act on Articles of Precious Metals"),
    (2016, "1144", "painelaitelaki", "Pressure Equipment Act"),
    (2014, "726", "turvallisuusselvityslaki", "Security Clearance Act"),
    (2004, "1287", "siviilikriisinhallintalaki", "Act on the Participation of Civilian Personnel in Crisis Management"),
    (1982, "633", "korkolaki", "Interest Act"),
    (1965, "40", "perintokaari", "Code of Inheritance"),
    (2001, "55", "tyosopimuslaki", "Employment Contracts Act"),
    (1889, "39-001", "rikoslaki", "Criminal Code of Finland"),
    (1992, "1535", "tuloverolaki", "Income Tax Act"),
    (2025, "1140", "tuloveroasteikko_2026", "Act on the Income Tax Scale for 2026"),
    (1999, "609", "paivasakkoasetus", "Government Decree on Calculation of Day-Fines"),
    (2022, "1171", "ilmoittajansuojelulaki", "Act on the Protection of Persons Reporting Breaches of EU and National Law"),
    (2023, "430", "avoimuusrekisterilaki", "Transparency Register Act"),
    (2022, "330", "laillisuusvalvontajakolaki", "Act on Division of Duties between Chancellor of Justice and Ombudsman"),
    (2000, "204", "ulkoasiainhallintolaki", "Foreign Service Act"),
    (1990, "656", "kunnallinenkansanaanestyslaki", "Act on Procedure in Consultative Municipal Referendums"),
    (1988, "449", "valtionlainanantolaki", "Act on State Lending and State Guarantees"),
    (2007, "1368", "valtionyhtioomistuslaki", "State Shareholdings and Ownership Steering Act"),
    (1991, "305", "valtiokonttorilaki", "Act on the State Treasury"),
    (2006, "544", "upilaki", "Act on the Finnish Institute of International Affairs"),
    (2002, "973", "valtionkiinteistovarallisuuslaki", "Act on the Right to Assign State Real Estate Assets"),
    (1995, "1551", "avainhenkilolaki", "Act on Tax at Source for Foreign Key Employees"),
    (2004, "1037", "juomapakkausverolaki", "Act on Excise Duty on Certain Beverage Containers"),
    (2023, "1308", "vahimmaisverolaki", "Act on Minimum Tax for Large Multinational and Domestic Groups (Pillar Two)"),
    (2018, "53", "tulotietojarjestelmalaki", "Act on the Incomes Information System"),
    (2005, "1142", "arvostamislaki", "Act on Valuation of Assets in Taxation"),
    (2016, "770", "apteekkiverolaki", "Pharmacy Tax Act"),
    (2020, "1198", "konsernivahennyslaki", "Act on Group Deduction for Final Losses of EEA Subsidiaries"),
    (2019, "1559", "raportoitavatjarjestelytlaki", "Act on Reportable Cross-Border Tax Arrangements (DAC6)"),
    (2006, "603", "maatalousenergiaveropalautuslaki", "Act on Refund of Excise Duty on Certain Energy Products Used in Agriculture"),
    (2019, "680", "osakesaastotililaki", "Act on Equity Savings Accounts"),
    (2012, "172", "yritysostoseurantalaki", "Act on the Screening of Foreign Corporate Acquisitions"),
    (1997, "1173", "kiinteistorahastolaki", "Real Estate Funds Act"),
    (1987, "1250", "vakuutusyhdistyslaki", "Insurance Associations Act"),
    (1995, "398", "ulkomaisenvakuutusyhtionlaki", "Act on Foreign Insurance Companies"),
    (1998, "443", "finnveralaki", "Act on the State-Owned Specialised Financing Company (Finnvera)"),
    (2001, "422", "vientitakuulaki", "Act on the State's Export Credit Guarantees"),
    (2017, "1146", "businessfinlandlaki", "Act on the Innovation Funding Agency Business Finland"),
    (1991, "827", "arvoosuustililaki", "Act on Book-Entry Accounts"),
    (2004, "699", "rahoitusryhmittymalaki", "Act on the Supervision of Financial and Insurance Conglomerates"),
    (1994, "1299", "etuylaki", "Act on European Economic Interest Groupings (EEIG)"),
    (2015, "88", "todistajansuojelulaki", "Witness Protection Programme Act"),
    (2012, "661", "kkvlaki", "Act on the Finnish Competition and Consumer Authority"),
    (2022, "1101", "edustajakannelaki", "Act on Representative Actions"),
    (1977, "588", "pohjoismainentuomiolaki", "Act on Recognition and Enforcement of Nordic Civil Judgments"),
    (2008, "754", "eurooppalainenmaksumaarayslaki", "Act on the European Order for Payment Procedure"),
    (2008, "753", "eurooppalainenvahaisetvaatimuksetlaki", "Act on the European Small Claims Procedure"),
    (2014, "420", "julkinennotaarilaki", "Notary Public Act"),
    (2012, "625", "oikeusrekisterikeskuslaki", "Act on the Legal Register Centre"),
    (1999, "443", "edunvalvontapalvelulaki", "Act on Organising Public Guardianship Services"),
    (2017, "921", "matkapalveluvakuuslaki", "Act on Providers of Combined Travel Services (Insolvency Protection)"),
    (2013, "325", "varojenjaadytyslaki", "Act on the Freezing of Funds with a View to Combating Terrorism"),
    (2021, "73", "rajahdelahtoainelaki", "Act on Marketing and Use of Explosives Precursors"),
    (2022, "221", "rikosseuraamuslaitoslaki", "Act on the Prison and Probation Service of Finland"),
    (2013, "1164", "poliisiammattikorkeakoululaki", "Act on the Police University College"),
    (1973, "459", "kuolemansyynselvittamislaki", "Act on the Investigation of the Cause of Death"),
    (2014, "255", "sotilaskurinpitolaki", "Act on Military Discipline and Crime Prevention in the Defence Forces"),
    (2005, "577", "rajavartiohallintolaki", "Act on the Administration of the Border Guard"),
    (2017, "430", "eiolaki", "Act on Implementation of the Directive on the European Investigation Order"),
    (2017, "445", "rahanpesunselvittelykeskuslaki", "Act on the Financial Intelligence Unit"),
    (2020, "895", "eujaadytysmenettelylaki", "Act on Mutual Recognition of Freezing and Confiscation Orders"),
    (1970, "664", "valtionvirkaehtosopimuslaki", "Act on Collective Agreements for State Civil Servants"),
    (1970, "669", "kunnanvirkaehtosopimuslaki", "Act on Collective Agreements for Municipal and County Officeholders"),
    (2006, "397", "elaketurvakeskuslaki", "Act on the Finnish Centre for Pensions"),
    (2016, "66", "kevalaki", "Act on Keva"),
    (2021, "948", "vakuutuskassalaki", "Insurance Funds Act"),
    (2004, "400", "tyoneuvostolaki", "Act on the Labour Council and Certain Derogation Permits"),
    (2000, "1108", "merimiespalkkaturvalaki", "Seafarers' Pay Security Act"),
    (2017, "907", "kausityolaki", "Seasonal Workers Act"),
    (1977, "951", "kotitaloustyontekijalaki", "Act on the Employment of Household Workers"),
    (1978, "159", "tyoterveyslaitoslaki", "Act on the Finnish Institute of Occupational Health"),
    (2001, "731", "kelalaki", "Act on the Social Insurance Institution of Finland (Kela)"),
    (2008, "668", "thllaki", "Act on the Finnish Institute for Health and Welfare (THL)"),
    (2009, "593", "fimealaki", "Act on the Finnish Medicines Agency (Fimea)"),
    (2015, "817", "sosiaalihuollonammattihenkilolaki", "Act on Social Welfare Professionals"),
    (2023, "295", "translaki", "Act on Legal Recognition of Gender"),
    (2023, "739", "potilasasiavastaavalaki", "Act on Patient Ombudspersons and Social Services Ombudspersons"),
    (2019, "552", "toisiolaki", "Act on the Secondary Use of Health and Social Data"),
    (1970, "283", "steriloimislaki", "Sterilisation Act"),
    (1995, "377", "geenitekniikkalaki", "Gene Technology Act"),
    (2013, "492", "kosmetiikkalaki", "Act on Cosmetic Products"),
    (2018, "1174", "elokuvarahoituslaki", "Act on State Funding for Promoting Film Culture"),
    (2012, "657", "taikelaki", "Act on the Arts Promotion Centre Finland"),
    (2013, "1295", "karvilaki", "Act on the Finnish Education Evaluation Centre"),
    (2004, "282", "museovirastolaki", "Act on the Finnish Heritage Agency"),
    (2016, "1145", "kansallisarkistolaki", "Act on the National Archives of Finland"),
    (2011, "1403", "kotuslaki", "Act on the Institute for the Languages of Finland"),
    (2015, "359", "viittomakielilaki", "Sign Language Act"),
    (2014, "561", "lukelaki", "Act on the Natural Resources Institute Finland (Luke)"),
    (2018, "212", "ilmatieteenlaitoslaki", "Act on the Finnish Meteorological Institute"),
    (2014, "761", "vttlaki", "Act on VTT Technical Research Centre of Finland Ltd"),
    (2018, "1025", "mmllaki", "Act on the National Land Survey of Finland"),
    (1992, "1634", "asplaki", "Act on Bonus for Home Savers (ASP)"),
    (1996, "204", "asuntolainavaltiontakauslaki", "Act on State Guarantees for Owner-Occupied Housing Loans"),
    (2016, "1087", "korjausavustuslaki", "Act on Grants for Repairing Residential Buildings and Dwellings"),
    (1927, "211", "aluskiinnityslaki", "Ship Mortgage Act"),
    (1972, "810", "autokiinnityslaki", "Vehicle Mortgage Act"),
    (2024, "191", "pelastustoimenlaitelaki", "Act on Certain Fire Safety Equipment"),
    (1982, "639", "aspkorkotukilaki", "Act on Interest Subsidy for Owner-Occupied Housing Loans (ASP)"),
    (1993, "1189", "aravalaki", "Arava Act"),
    (1989, "1144", "valtionasuntorahastolaki", "Act on the Housing Fund of Finland"),
    (1991, "62", "eramaalaki", "Wilderness Act"),
    (1987, "35", "koskiensuojelulaki", "Rapids Protection Act"),
    (2009, "383", "ymparistovahinkojenkorjaamislaki", "Act on the Remediation of Certain Environmental Damages"),
    (2013, "414", "puutavaranmittauslaki", "Act on Measurement of Timber"),
    (2023, "71", "metkalaki", "Forestry Incentive Scheme Act (Metka)"),
    (2022, "1332", "viljelijatukilaki", "Act on European Union Direct Farmer Support"),
    (1996, "1231", "lomituspalvelulaki", "Act on Agricultural Entrepreneurs' Relief Services"),
    (2021, "1330", "luomulaki", "Organic Production Act"),
    (2019, "600", "siemenlaki", "Seed Act"),
    (2011, "1563", "kasvinsuojeluainelaki", "Act on Plant Protection Products"),
    (2005, "1122", "vaylamaksulaki", "Fairway Dues Act"),
    (2011, "525", "turvallisuustutkintalaki", "Safety Investigation Act (SIAF / OTKES)"),
    (2009, "862", "vaylavirastolaki", "Act on the Finnish Transport Infrastructure Agency"),
    (2007, "447", "merimiespalvelulaki", "Seamen's Service Act"),
    (2015, "1712", "huvivenelaki", "Act on the Safety and Emissions of Recreational Craft"),
    (2016, "1512", "liikenneonnettomuustutkintalaki", "Act on Investigation of Road and Cross-Country Traffic Accidents"),
    (2003, "1280", "polttoainemaksulaki", "Fuel Fee Act"),
    (1999, "113", "raideliikennevastuulaki", "Rail Transport Liability Act"),
    (2000, "1119", "rautatiekuljetuslaki", "Railway Transport Act"),
    (2013, "957", "katsastustoimintalaki", "Act on Vehicle Inspection Activities"),
    (2019, "241", "verkkolaskulaki", "Act on Electronic Invoicing of Contracting Entities and Traders"),
    (2019, "304", "dvvlaki", "Act on the Digital and Population Data Services Agency (DVV)"),
    (2024, "18", "dsavalvontalaki", "Act on Supervision of Online Intermediary Services (DSA)"),
    (2003, "424", "kielitaitolaki", "Act on the Knowledge of Languages Required of Personnel in Public Bodies"),
    (2010, "1261", "tukeslaki", "Act on the Finnish Safety and Chemicals Agency (Tukes)"),
    (2009, "1069", "sykelaki", "Act on the Finnish Environment Institute (SYKE)"),
    (2014, "1326", "yhdenvertaisuusvaltuutettulaki", "Act on the Non-Discrimination Ombudsman"),
    (2014, "1328", "tasaarvovaltuutettulaki", "Act on the Ombudsman for Equality"),
    (2004, "1221", "lapsiasiavaltuutettulaki", "Act on the Ombudsman for Children"),
    (2013, "578", "prhlaki", "Act on the Finnish Patent and Registration Office"),
    (2022, "285", "naistenasepalveluslaki", "Act on Voluntary Military Service for Women"),
    (2016, "1139", "atexlaki", "Act on Conformity of Equipment for Potentially Explosive Atmospheres (ATEX)"),
    (2015, "180", "pyrotekniikkalaki", "Act on Conformity of Pyrotechnic Articles"),
    (2013, "870", "energiavirastolaki", "Act on the Energy Authority"),
    (2021, "1050", "alkuperatakuulaki", "Act on Guarantees of Origin for Energy"),
    (1993, "781", "sotilasavustuslaki", "Military Assistance Act"),
    (2016, "1521", "sotilastapaturmalaki", "Act on Compensation for Accidents and Service-Related Illnesses in Military Service"),
    (2011, "1154", "leluturvallisuuslaki", "Toy Safety Act"),
    (2008, "1121", "maanpuolustuskorkeakoululaki", "Act on the National Defence University"),
    (2016, "1140", "rajahdevaatimustenmukaisuuslaki", "Act on Conformity of Explosives"),
]


def fetch_xml(year: int, number: str, lang: str = "fin") -> bytes:
    url = f"{BASE_URL}/{year}/{number}/{lang}@latest"
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT, "Accept-Encoding": "gzip, identity"})
    with urllib.request.urlopen(req, timeout=30) as resp:
        raw = resp.read()
        if raw[:2] == b"\x1f\x8b":
            return gzip.decompress(raw)
        return raw


def text_content(elem: ET.Element | None) -> str:
    if elem is None:
        return ""
    return " ".join("".join(elem.itertext()).split())


def parse_akn(xml_bytes: bytes, year: int, number: str) -> dict:
    root = ET.fromstring(xml_bytes)

    def find_val(path: str) -> str:
        el = root.find(path, AKN_NS)
        return el.attrib.get("value", "") if el is not None else ""

    def find_date(name: str) -> str:
        for el in root.findall(".//akn:FRBRWork/akn:FRBRdate", AKN_NS):
            if el.attrib.get("name") == name:
                return el.attrib.get("date", "")
        return ""

    work_uri = find_val(".//akn:FRBRWork/akn:FRBRuri")
    expr_uri = find_val(".//akn:FRBRExpression/akn:FRBRuri")
    eli = ""
    for alias in root.findall(".//akn:FRBRWork/akn:FRBRalias", AKN_NS):
        if alias.attrib.get("name") == "eli":
            eli = alias.attrib.get("value", "")
            break

    title = text_content(root.find(".//akn:docTitle", AKN_NS))
    date_issued = find_date("dateIssued")

    # Extract chapters and sections
    sections = []
    body = root.find(".//akn:body", AKN_NS)
    if body is not None:
        # Handle both chaptered and non-chaptered statutes
        chapters = body.findall(".//akn:chapter", AKN_NS)
        if chapters:
            for ch in chapters:
                ch_num = text_content(ch.find("akn:num", AKN_NS))
                ch_head = text_content(ch.find("akn:heading", AKN_NS))
                for sec in ch.findall("akn:section", AKN_NS):
                    sec_num = text_content(sec.find("akn:num", AKN_NS))
                    sec_head = text_content(sec.find("akn:heading", AKN_NS))
                    sec_text = text_content(sec)
                    sections.append({
                        "chapter_num": ch_num,
                        "chapter_heading": ch_head,
                        "section_num": sec_num,
                        "section_heading": sec_head,
                        "text": sec_text,
                    })
        else:
            for sec in body.findall(".//akn:section", AKN_NS):
                sec_num = text_content(sec.find("akn:num", AKN_NS))
                sec_head = text_content(sec.find("akn:heading", AKN_NS))
                sec_text = text_content(sec)
                sections.append({
                    "chapter_num": "",
                    "chapter_heading": "",
                    "section_num": sec_num,
                    "section_heading": sec_head,
                    "text": sec_text,
                })

    return {
        "year": year,
        "number": number,
        "title": title,
        "date_issued": date_issued,
        "work_uri": work_uri,
        "expression_uri": expr_uri,
        "eli": eli,
        "section_count": len(sections),
        "sections": sections,
    }


def main():
    out_dir = Path("sources/finlex")
    xml_dir = out_dir / "xml"
    json_dir = out_dir / "json"
    xml_dir.mkdir(parents=True, exist_ok=True)
    json_dir.mkdir(parents=True, exist_ok=True)

    force = "--force" in sys.argv
    manifest = []
    for year, number, slug, en_name in STATUTES:
        # Try exact number, and fallback to plain number if hyphenated fails
        candidates = [number]
        if "-" in number:
            candidates.append(number.split("-")[0])
        elif number == "39":
            candidates.append("39-001")

        xml_bytes = None
        used_num = number

        # Reuse cached XML unless --force
        if not force:
            for cand in candidates:
                cached = xml_dir / f"{slug}_{year}_{cand}.xml"
                if cached.exists() and cached.stat().st_size > 100:
                    xml_bytes = cached.read_bytes()
                    used_num = cand
                    break

        if xml_bytes is None:
            for cand in candidates:
                for attempt in range(3):
                    try:
                        time.sleep(0.25)
                        raw = fetch_xml(year, cand)
                        if raw.lstrip().startswith(b"<"):
                            xml_bytes = raw
                            used_num = cand
                            break
                        else:
                            print(f"  [warn] {year}/{cand} non-XML response, retrying...", file=sys.stderr)
                            time.sleep(1.0)
                    except urllib.error.HTTPError as e:
                        print(f"  [warn] {year}/{cand} returned HTTP {e.code}", file=sys.stderr)
                        if e.code == 404:
                            break
                        time.sleep(1.0)
                    except Exception as e:
                        print(f"  [warn] {year}/{cand} error: {e}", file=sys.stderr)
                        time.sleep(1.0)
                if xml_bytes is not None:
                    break

        if xml_bytes is None:
            print(f"[FAIL] Could not fetch {slug} ({year}/{number})", file=sys.stderr)
            continue

        xml_path = xml_dir / f"{slug}_{year}_{used_num}.xml"
        xml_path.write_bytes(xml_bytes)

        parsed = parse_akn(xml_bytes, year, used_num)
        parsed["slug"] = slug
        parsed["english_name"] = en_name
        json_path = json_dir / f"{slug}_{year}_{used_num}.json"
        json_path.write_text(json.dumps(parsed, ensure_ascii=False, indent=2), encoding="utf-8")

        manifest.append({
            "slug": slug,
            "english_name": en_name,
            "title": parsed["title"],
            "year": year,
            "number": used_num,
            "date_issued": parsed["date_issued"],
            "eli": parsed["eli"],
            "expression_uri": parsed["expression_uri"],
            "section_count": parsed["section_count"],
        })
        print(f"[OK] {slug:18s} | {parsed['title']} ({used_num}/{year}) | expr={parsed['expression_uri']} | sections={parsed['section_count']}")

    (out_dir / "manifest.json").write_text(json.dumps(manifest, ensure_ascii=False, indent=2), encoding="utf-8")


if __name__ == "__main__":
    main()
