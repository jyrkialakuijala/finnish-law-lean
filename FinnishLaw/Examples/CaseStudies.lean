import FinnishLaw.Core.Provenance
import FinnishLaw.Core.Time
import FinnishLaw.Core.Money
import FinnishLaw.Core.Deontic
import FinnishLaw.Procedural.Maaraaikalaki
import FinnishLaw.Procedural.Valimiesmenettelylaki
import FinnishLaw.Procedural.UlosottoJaJulkisuus
import FinnishLaw.Procedural.Oikeudenkaynti
import FinnishLaw.Procedural.TuomioistuinLaitosJaAsianajo
import FinnishLaw.Constitutional.Perustuslaki
import FinnishLaw.Constitutional.AsevelvollisuusJaVaalit
import FinnishLaw.Constitutional.OikeusasiamiesPuolueetJaAhvenanmaa
import FinnishLaw.Administrative.Hallintolaki
import FinnishLaw.Administrative.ValtioneuvostoTalousJaHallinto
import FinnishLaw.Public.HankintaJaKilpailu
import FinnishLaw.Public.KansalaisuusJaTieliikenne
import FinnishLaw.Public.KuntaTasaArvoPakkokeino
import FinnishLaw.Public.VeroAlkoholiJaPerhe
import FinnishLaw.Public.UlkomaalaisJaKokoontuminen
import FinnishLaw.Public.TupakkaAseetJaVerotaytantoonpano
import FinnishLaw.Public.TerveysElintarvikeJaPelastus
import FinnishLaw.Public.TurvallisuusRajaJaLiikenneluvat
import FinnishLaw.Public.OpetusKulttuuriJaKieli
import FinnishLaw.Public.HallintoDigitaaliJaHyvinvointialue
import FinnishLaw.Public.LiikenneVeneilyJaPosti
import FinnishLaw.Public.ValmiusTurvallisuusJaKirkko
import FinnishLaw.Public.BiopankkiSateilyKemikaaliJaAsiakastieto
import FinnishLaw.Public.SiviilipalvelusLippuJaVaestotieto
import FinnishLaw.Public.YlioppilastutkintoKulttuuriJaTiede
import FinnishLaw.Public.AjoneuvoPysakointiAvaruusJaAluevalvonta
import FinnishLaw.Public.KotoutuminenSaamePuolustusJaRahoitus
import FinnishLaw.Civil.Oikeustoimilaki
import FinnishLaw.Civil.Kauppalaki
import FinnishLaw.Civil.Kuluttajansuojalaki
import FinnishLaw.Civil.ContractCaseLaw
import FinnishLaw.Civil.Vanhentumislaki
import FinnishLaw.Civil.Vahingonkorvauslaki
import FinnishLaw.Civil.TakausJaVelkakirja
import FinnishLaw.Civil.VuokraJaKiinteisto
import FinnishLaw.Civil.VakuutusJaPerinta
import FinnishLaw.Civil.MaksupalveluJaVelkajarjestely
import FinnishLaw.Civil.TuotevastuuJaTavaramerkki
import FinnishLaw.Civil.Korkolaki
import FinnishLaw.Civil.Perintokaari
import FinnishLaw.Civil.LiikennevakuutusLuontoJaTunnistus
import FinnishLaw.Civil.MerioikeusKuljetusJaTavarankuljetus
import FinnishLaw.Civil.KauppaedustusYhtioJaVakuus
import FinnishLaw.Civil.MatkaValitysJaMajoitus
import FinnishLaw.Civil.PotilasYmparistoYdinJaLoyto
import FinnishLaw.Civil.KuluttajaturvaMediaVekseliJaVAK
import FinnishLaw.Family.Avioliittolaki
import FinnishLaw.Family.PerheLapsiJaValtuutus
import FinnishLaw.Corporate.Osakeyhtiolaki
import FinnishLaw.Corporate.YhdistysKirjanpitoTilintarkastus
import FinnishLaw.Corporate.OsuuskuntaJaSaatio
import FinnishLaw.Corporate.RahanpesuJaArvopaperi
import FinnishLaw.Corporate.RahoitusEnergiaJaRahapeli
import FinnishLaw.Corporate.RekisteriFivaElintarvikeJaAsiakasmaksu
import FinnishLaw.Corporate.RahoitusSijoitusJaVakuutus
import FinnishLaw.Corporate.RahastoKryptoJaVakuus
import FinnishLaw.Corporate.SuomenPankkiLuottoJaErityishankinta
import FinnishLaw.Corporate.RahoitusElakeTilaajavastuuJaSE
import FinnishLaw.Insolvency.KonkurssiJaTakaisinsaanti
import FinnishLaw.Insolvency.SaneerausJaHolhous
import FinnishLaw.Insolvency.MaksunsaantiOikeusapuJaSovittelu
import FinnishLaw.Property.AsuntoOsakeyhtiolaki
import FinnishLaw.Property.AsuntokauppaJaLiikevuokra
import FinnishLaw.Property.RakentaminenJaYmparisto
import FinnishLaw.Property.MetsaJaLuonnonsuojelu
import FinnishLaw.Property.MaankayttoVesilakiJaKaivos
import FinnishLaw.Property.AsumisoikeusLunastusJaNaapuruus
import FinnishLaw.Property.MaanvuokraMuinaismuistoEnergiaJaHuoneisto
import FinnishLaw.Property.IlmastoEnergiaJaVesihuolto
import FinnishLaw.Property.ElainKasviMeriJaPoronhoito
import FinnishLaw.Social.HyvinvointiJaViestinta
import FinnishLaw.Social.TyottomyysJaElake
import FinnishLaw.Social.LastensuojeluJaSosiaaliturva
import FinnishLaw.Social.OpintoKoulutusJaVarhaiskasvatus
import FinnishLaw.Social.TakuuelakeLapsilisaJaSote
import FinnishLaw.Social.YrittajaTerveysMielenterveysJaHoito
import FinnishLaw.Social.AMKAmmatillinenNuorisoJaLiikunta
import FinnishLaw.Social.LaaketiedeKudosTerveysJaTuet
import FinnishLaw.IP.TekijanoikeusJaTietosuoja
import FinnishLaw.IP.PatenttiJaLiikesalaisuus
import FinnishLaw.IP.MalliHyodyllisyysKasviAloiteJaSakko
import FinnishLaw.Labor.Tyosopimuslaki
import FinnishLaw.Labor.TyoaikaJaVuosiloma
import FinnishLaw.Labor.YhteistoimintaJaTurvallisuus
import FinnishLaw.Labor.TyoehtoVirkamiesJaTapaturma
import FinnishLaw.Labor.PalkkaturvaOpintovapaaJaTyosuojelu
import FinnishLaw.Labor.ErityiselakkeetMeriJaSovittelu
import FinnishLaw.Criminal.Rikoslaki
import FinnishLaw.Criminal.RikosprosessiJaPoliisi
import FinnishLaw.Criminal.VankeusLahestymiskieltoJaVahinko
import FinnishLaw.Criminal.RikosrekisteriYhdyskuntaJaLuovuttaminen
import FinnishLaw.Criminal.TutkintaLuovutusJarjestysJaTiedustelu
import FinnishLaw.Tax.Tuloverolaki
import FinnishLaw.Tax.Arvonlisaverolaki
import FinnishLaw.Tax.PerintoJaVarainsiirtovero
import FinnishLaw.Tax.KiinteistoAutoJaValmistevero
import FinnishLaw.Tax.ElinkeinoMaatilaLahdeJaTulli
import FinnishLaw.Tax.OmaAloitteisetValmisteverotJaPerinta
import FinnishLaw.Constitutional.EduskuntaMinisteritJaKonsuli
import FinnishLaw.Tax.YleVakuutusKonserniJaKansainvalinenVero
import FinnishLaw.Corporate.PankitKeksintoPiirimalliJaYTJ
import FinnishLaw.Civil.KuolleeksijulistaminenKuittiJaTallettaminen
import FinnishLaw.Criminal.RikosuhrimaksuKoppikorvausJaPakotteet
import FinnishLaw.Labor.TyovoimapalveluHallintoedustusJaMerimiesloma
import FinnishLaw.Social.SoteValvontaAitiysavustusJaResepti
import FinnishLaw.Public.YTHSVapaakappaleYKIJaKoulumatka
import FinnishLaw.Property.EtuostoKorkotukiLatauspisteJaHissi
import FinnishLaw.Property.MaastoliikenneMetsatuhoTulvaJaVieraslajit
import FinnishLaw.Public.AlusrekisteriPNRJaTarkastusmaksu
import FinnishLaw.Public.KyberturvallisuusSuomiFiJaTilasto
import FinnishLaw.Public.KaksikayttoHuoltovarmuusJaTurvallisuusselvitys
import FinnishLaw.Constitutional.IlmoittajansuojaAvoimuusJaValtionOmistus
import FinnishLaw.Tax.AvainhenkiloVahimmaisveroJaOsakesaastotili
import FinnishLaw.Corporate.YritysostotKiinteistorahastoJaFinnvera
import FinnishLaw.Civil.TodistajansuojaEdustajakanneJaNotaari
import FinnishLaw.Criminal.SotilaskurinpitoRahanpesuFIUJaKuolemansyy
import FinnishLaw.Labor.VirkaehtoElakekassaKausityoJaKotitalous
import FinnishLaw.Social.TranslakiToisiolakiKelaJaTHL
import FinnishLaw.Public.ViittomakieliKansallisarkistoJaTutkimuslaitokset
import FinnishLaw.Property.ASPValtiontakausKorjausavustusJaKiinnitys
import FinnishLaw.Property.EramaaKoskiensuojeluMetkaJaLomitus
import FinnishLaw.Public.VaylamaksutRaideliikennevastuuJaOTKES
import FinnishLaw.Public.VerkkolaskuDSAKielitaitoJaValtuutetut
import FinnishLaw.Public.NaistenAsepalvelusSotilasavustusJaLeluturva
import FinnishLaw.Constitutional.OrtodoksikirkkoVERJaSyrjintalautakunta
import FinnishLaw.Tax.DAC7CESOPAhvenanmaaJaVeroriidat
import FinnishLaw.Corporate.KauppakamariLuotonhallinnoijatJaPankkitilit
import FinnishLaw.Civil.LautamiehetAuskultointiJaLiiketoimintakielto
import FinnishLaw.Criminal.EPPOEuropolKoevapausJaVirkaApu
import FinnishLaw.Labor.AsbestipurkuEWCJaTutkijaOleskelu
import FinnishLaw.Social.TurvakotiTulkkauspalveluJaLaaketutkimus
import FinnishLaw.Public.TUVAOpiskelijahuoltoJaTaiteilijaelake
import FinnishLaw.Property.YhteisalueMaaAinesUlkoiluJaRyhti
import FinnishLaw.Property.RuokavirastoElainkuljetusJaElintarvikemarkkina
import FinnishLaw.Public.PuhtaatAjoneuvotLaivavakiJaSaaristo
import FinnishLaw.Public.LVVElinvoimakeskusTuoteturvaJaPalveluseteli
import FinnishLaw.Public.TehoreserviCCSUusiutuvaLupaJaKaasulaite
import FinnishLaw.Ministries.Oikeusministerio
import FinnishLaw.Ministries.TyoJaElinkeinoministerio
import FinnishLaw.Ministries.MaaJaMetsatalousministerio
import FinnishLaw.Ministries.SosiaaliJaTerveysministerio
import FinnishLaw.Ministries.Valtiovarainministerio
import FinnishLaw.Ministries.Ymparistoministerio
import FinnishLaw.Ministries.LiikenneJaViestintaministerio
import FinnishLaw.Ministries.Ulkoministerio
import FinnishLaw.Ministries.Sisaministerio
import FinnishLaw.Ministries.OpetusJaKulttuuriministerio
import FinnishLaw.Ministries.Puolustusministerio
import FinnishLaw.Ministries.ValtioneuvostoJaEduskunta
import FinnishLaw.Decrees.OikeusministerioAsetukset
import FinnishLaw.Decrees.TyoJaElinkeinoministerioAsetukset
import FinnishLaw.Decrees.MaaJaMetsatalousministerioAsetukset
import FinnishLaw.Decrees.SosiaaliJaTerveysministerioAsetukset
import FinnishLaw.Decrees.ValtiovarainministerioAsetukset
import FinnishLaw.Decrees.YmparistoministerioAsetukset
import FinnishLaw.Decrees.LiikenneJaViestintaministerioAsetukset
import FinnishLaw.Decrees.UlkoministerioAsetukset
import FinnishLaw.Decrees.SisaministerioAsetukset
import FinnishLaw.Decrees.OpetusJaKulttuuriministerioAsetukset
import FinnishLaw.Decrees.PuolustusministerioAsetukset
import FinnishLaw.Decrees.ValtioneuvostoJaEduskuntaAsetukset
import FinnishLaw.Regulations.OikeusministerioSaadokset
import FinnishLaw.Regulations.TyoJaElinkeinoministerioSaadokset
import FinnishLaw.Regulations.MaaJaMetsatalousministerioSaadokset
import FinnishLaw.Regulations.SosiaaliJaTerveysministerioSaadokset
import FinnishLaw.Regulations.ValtiovarainministerioSaadokset
import FinnishLaw.Regulations.YmparistoministerioSaadokset
import FinnishLaw.Regulations.LiikenneJaViestintaministerioSaadokset
import FinnishLaw.Regulations.UlkoministerioSaadokset
import FinnishLaw.Regulations.SisaministerioSaadokset
import FinnishLaw.Regulations.OpetusJaKulttuuriministerioSaadokset
import FinnishLaw.Regulations.PuolustusministerioSaadokset
import FinnishLaw.Regulations.ValtioneuvostoJaEduskuntaSaadokset
import FinnishLaw.Treaties.OikeusministerioSopimukset
import FinnishLaw.Treaties.TyoJaElinkeinoministerioSopimukset
import FinnishLaw.Treaties.MaaJaMetsatalousministerioSopimukset
import FinnishLaw.Treaties.SosiaaliJaTerveysministerioSopimukset
import FinnishLaw.Treaties.ValtiovarainministerioSopimukset
import FinnishLaw.Treaties.YmparistoministerioSopimukset
import FinnishLaw.Treaties.LiikenneJaViestintaministerioSopimukset
import FinnishLaw.Treaties.UlkoministerioSopimukset
import FinnishLaw.Treaties.SisaministerioSopimukset
import FinnishLaw.Treaties.OpetusJaKulttuuriministerioSopimukset
import FinnishLaw.Treaties.PuolustusministerioSopimukset
import FinnishLaw.Treaties.ValtioneuvostoJaEduskuntaSopimukset
import FinnishLaw.Archive.OikeusministerioArkisto
import FinnishLaw.Archive.TyoJaElinkeinoministerioArkisto
import FinnishLaw.Archive.MaaJaMetsatalousministerioArkisto
import FinnishLaw.Archive.SosiaaliJaTerveysministerioArkisto
import FinnishLaw.Archive.ValtiovarainministerioArkisto
import FinnishLaw.Archive.YmparistoministerioArkisto
import FinnishLaw.Archive.LiikenneJaViestintaministerioArkisto
import FinnishLaw.Archive.UlkoministerioArkisto
import FinnishLaw.Archive.SisaministerioArkisto
import FinnishLaw.Archive.OpetusJaKulttuuriministerioArkisto
import FinnishLaw.Archive.PuolustusministerioArkisto
import FinnishLaw.Archive.ValtioneuvostoJaEduskuntaArkisto
import FinnishLaw.Corpus.OikeusministerioKokoelma
import FinnishLaw.Corpus.TyoJaElinkeinoministerioKokoelma
import FinnishLaw.Corpus.MaaJaMetsatalousministerioKokoelma
import FinnishLaw.Corpus.SosiaaliJaTerveysministerioKokoelma
import FinnishLaw.Corpus.ValtiovarainministerioKokoelma
import FinnishLaw.Corpus.YmparistoministerioKokoelma
import FinnishLaw.Corpus.LiikenneJaViestintaministerioKokoelma
import FinnishLaw.Corpus.UlkoministerioKokoelma
import FinnishLaw.Corpus.SisaministerioKokoelma
import FinnishLaw.Corpus.OpetusJaKulttuuriministerioKokoelma
import FinnishLaw.Corpus.PuolustusministerioKokoelma
import FinnishLaw.Corpus.ValtioneuvostoJaEduskuntaKokoelma
import FinnishLaw.StatuteBook.OikeusministerioLakikirja
import FinnishLaw.StatuteBook.TyoJaElinkeinoministerioLakikirja
import FinnishLaw.StatuteBook.MaaJaMetsatalousministerioLakikirja
import FinnishLaw.StatuteBook.SosiaaliJaTerveysministerioLakikirja
import FinnishLaw.StatuteBook.ValtiovarainministerioLakikirja
import FinnishLaw.StatuteBook.YmparistoministerioLakikirja
import FinnishLaw.StatuteBook.LiikenneJaViestintaministerioLakikirja
import FinnishLaw.StatuteBook.UlkoministerioLakikirja
import FinnishLaw.StatuteBook.SisaministerioLakikirja
import FinnishLaw.StatuteBook.OpetusJaKulttuuriministerioLakikirja
import FinnishLaw.StatuteBook.PuolustusministerioLakikirja
import FinnishLaw.StatuteBook.ValtioneuvostoJaEduskuntaLakikirja
import FinnishLaw.Code.OikeusministerioKoodeksi
import FinnishLaw.Code.TyoJaElinkeinoministerioKoodeksi
import FinnishLaw.Code.MaaJaMetsatalousministerioKoodeksi
import FinnishLaw.Code.SosiaaliJaTerveysministerioKoodeksi
import FinnishLaw.Code.ValtiovarainministerioKoodeksi
import FinnishLaw.Code.YmparistoministerioKoodeksi
import FinnishLaw.Code.LiikenneJaViestintaministerioKoodeksi
import FinnishLaw.Code.UlkoministerioKoodeksi
import FinnishLaw.Code.SisaministerioKoodeksi
import FinnishLaw.Code.OpetusJaKulttuuriministerioKoodeksi
import FinnishLaw.Code.PuolustusministerioKoodeksi
import FinnishLaw.Code.ValtioneuvostoJaEduskuntaKoodeksi
import FinnishLaw.Registry.OikeusministerioRekisteri
import FinnishLaw.Registry.TyoJaElinkeinoministerioRekisteri
import FinnishLaw.Registry.MaaJaMetsatalousministerioRekisteri
import FinnishLaw.Registry.SosiaaliJaTerveysministerioRekisteri
import FinnishLaw.Registry.ValtiovarainministerioRekisteri
import FinnishLaw.Registry.YmparistoministerioRekisteri
import FinnishLaw.Registry.LiikenneJaViestintaministerioRekisteri
import FinnishLaw.Registry.UlkoministerioRekisteri
import FinnishLaw.Registry.SisaministerioRekisteri
import FinnishLaw.Registry.OpetusJaKulttuuriministerioRekisteri
import FinnishLaw.Registry.PuolustusministerioRekisteri
import FinnishLaw.Registry.ValtioneuvostoJaEduskuntaRekisteri
import FinnishLaw.Digest.OikeusministerioHakemisto
import FinnishLaw.Digest.TyoJaElinkeinoministerioHakemisto
import FinnishLaw.Digest.MaaJaMetsatalousministerioHakemisto
import FinnishLaw.Digest.SosiaaliJaTerveysministerioHakemisto
import FinnishLaw.Digest.ValtiovarainministerioHakemisto
import FinnishLaw.Digest.YmparistoministerioHakemisto
import FinnishLaw.Digest.LiikenneJaViestintaministerioHakemisto
import FinnishLaw.Digest.UlkoministerioHakemisto
import FinnishLaw.Digest.SisaministerioHakemisto
import FinnishLaw.Digest.OpetusJaKulttuuriministerioHakemisto
import FinnishLaw.Digest.PuolustusministerioHakemisto
import FinnishLaw.Digest.ValtioneuvostoJaEduskuntaHakemisto
import FinnishLaw.Compendium.OikeusministerioKooste
import FinnishLaw.Compendium.TyoJaElinkeinoministerioKooste
import FinnishLaw.Compendium.MaaJaMetsatalousministerioKooste
import FinnishLaw.Compendium.SosiaaliJaTerveysministerioKooste
import FinnishLaw.Compendium.ValtiovarainministerioKooste
import FinnishLaw.Compendium.YmparistoministerioKooste
import FinnishLaw.Compendium.LiikenneJaViestintaministerioKooste
import FinnishLaw.Compendium.UlkoministerioKooste
import FinnishLaw.Compendium.SisaministerioKooste
import FinnishLaw.Compendium.OpetusJaKulttuuriministerioKooste
import FinnishLaw.Compendium.PuolustusministerioKooste
import FinnishLaw.Compendium.ValtioneuvostoJaEduskuntaKooste
import FinnishLaw.Annals.OikeusministerioVuosikirja
import FinnishLaw.Annals.TyoJaElinkeinoministerioVuosikirja
import FinnishLaw.Annals.MaaJaMetsatalousministerioVuosikirja
import FinnishLaw.Annals.SosiaaliJaTerveysministerioVuosikirja
import FinnishLaw.Annals.ValtiovarainministerioVuosikirja
import FinnishLaw.Annals.YmparistoministerioVuosikirja
import FinnishLaw.Annals.LiikenneJaViestintaministerioVuosikirja
import FinnishLaw.Annals.UlkoministerioVuosikirja
import FinnishLaw.Annals.SisaministerioVuosikirja
import FinnishLaw.Annals.OpetusJaKulttuuriministerioVuosikirja
import FinnishLaw.Annals.PuolustusministerioVuosikirja
import FinnishLaw.Annals.ValtioneuvostoJaEduskuntaVuosikirja
import FinnishLaw.Chronicle.OikeusministerioAikakirja
import FinnishLaw.Chronicle.TyoJaElinkeinoministerioAikakirja
import FinnishLaw.Chronicle.MaaJaMetsatalousministerioAikakirja
import FinnishLaw.Chronicle.SosiaaliJaTerveysministerioAikakirja
import FinnishLaw.Chronicle.ValtiovarainministerioAikakirja
import FinnishLaw.Chronicle.YmparistoministerioAikakirja
import FinnishLaw.Chronicle.LiikenneJaViestintaministerioAikakirja
import FinnishLaw.Chronicle.UlkoministerioAikakirja
import FinnishLaw.Chronicle.SisaministerioAikakirja
import FinnishLaw.Chronicle.OpetusJaKulttuuriministerioAikakirja
import FinnishLaw.Chronicle.PuolustusministerioAikakirja
import FinnishLaw.Chronicle.ValtioneuvostoJaEduskuntaAikakirja
import FinnishLaw.Ledger.OikeusministerioLuettelo
import FinnishLaw.Ledger.TyoJaElinkeinoministerioLuettelo
import FinnishLaw.Ledger.MaaJaMetsatalousministerioLuettelo
import FinnishLaw.Ledger.SosiaaliJaTerveysministerioLuettelo
import FinnishLaw.Ledger.ValtiovarainministerioLuettelo
import FinnishLaw.Ledger.YmparistoministerioLuettelo
import FinnishLaw.Ledger.LiikenneJaViestintaministerioLuettelo
import FinnishLaw.Ledger.UlkoministerioLuettelo
import FinnishLaw.Ledger.SisaministerioLuettelo
import FinnishLaw.Ledger.OpetusJaKulttuuriministerioLuettelo
import FinnishLaw.Ledger.PuolustusministerioLuettelo
import FinnishLaw.Ledger.ValtioneuvostoJaEduskuntaLuettelo
import FinnishLaw.Roll.OikeusministerioRulla
import FinnishLaw.Roll.TyoJaElinkeinoministerioRulla
import FinnishLaw.Roll.MaaJaMetsatalousministerioRulla
import FinnishLaw.Roll.SosiaaliJaTerveysministerioRulla
import FinnishLaw.Roll.ValtiovarainministerioRulla
import FinnishLaw.Roll.YmparistoministerioRulla
import FinnishLaw.Roll.LiikenneJaViestintaministerioRulla
import FinnishLaw.Roll.UlkoministerioRulla
import FinnishLaw.Roll.SisaministerioRulla
import FinnishLaw.Roll.OpetusJaKulttuuriministerioRulla
import FinnishLaw.Roll.PuolustusministerioRulla
import FinnishLaw.Roll.ValtioneuvostoJaEduskuntaRulla

/-!
# Integrated Cross-Statutory Finnish Legal Case Studies

End-to-end formally verified scenarios combining multiple Finnish statutes
from Finlex (Perustuslaki, Määräaikalaki, Hallintolaki, Oikeustoimilaki,
Korkolaki, Perintökaari, Työsopimuslaki, Rikoslaki, Tuloverolaki).
-/

namespace FinnishLaw.Examples.CaseStudies

open FinnishLaw.Core
open FinnishLaw.Procedural.Maaraaikalaki
open FinnishLaw.Procedural.Valimiesmenettelylaki
open FinnishLaw.Procedural.UlosottoJaJulkisuus
open FinnishLaw.Procedural.Oikeudenkaynti
open FinnishLaw.Procedural.TuomioistuinLaitosJaAsianajo
open FinnishLaw.Constitutional.Perustuslaki
open FinnishLaw.Constitutional.AsevelvollisuusJaVaalit
open FinnishLaw.Constitutional.OikeusasiamiesPuolueetJaAhvenanmaa
open FinnishLaw.Constitutional.EduskuntaMinisteritJaKonsuli
open FinnishLaw.Tax.YleVakuutusKonserniJaKansainvalinenVero
open FinnishLaw.Corporate.PankitKeksintoPiirimalliJaYTJ
open FinnishLaw.Civil.KuolleeksijulistaminenKuittiJaTallettaminen
open FinnishLaw.Criminal.RikosuhrimaksuKoppikorvausJaPakotteet
open FinnishLaw.Labor.TyovoimapalveluHallintoedustusJaMerimiesloma
open FinnishLaw.Social.SoteValvontaAitiysavustusJaResepti
open FinnishLaw.Public.YTHSVapaakappaleYKIJaKoulumatka
open FinnishLaw.Property.EtuostoKorkotukiLatauspisteJaHissi
open FinnishLaw.Property.MaastoliikenneMetsatuhoTulvaJaVieraslajit
open FinnishLaw.Public.AlusrekisteriPNRJaTarkastusmaksu
open FinnishLaw.Public.KyberturvallisuusSuomiFiJaTilasto
open FinnishLaw.Public.KaksikayttoHuoltovarmuusJaTurvallisuusselvitys
open FinnishLaw.Constitutional.IlmoittajansuojaAvoimuusJaValtionOmistus
open FinnishLaw.Tax.AvainhenkiloVahimmaisveroJaOsakesaastotili
open FinnishLaw.Corporate.YritysostotKiinteistorahastoJaFinnvera
open FinnishLaw.Civil.TodistajansuojaEdustajakanneJaNotaari
open FinnishLaw.Criminal.SotilaskurinpitoRahanpesuFIUJaKuolemansyy
open FinnishLaw.Labor.VirkaehtoElakekassaKausityoJaKotitalous
open FinnishLaw.Social.TranslakiToisiolakiKelaJaTHL
open FinnishLaw.Public.ViittomakieliKansallisarkistoJaTutkimuslaitokset
open FinnishLaw.Property.ASPValtiontakausKorjausavustusJaKiinnitys
open FinnishLaw.Property.EramaaKoskiensuojeluMetkaJaLomitus
open FinnishLaw.Public.VaylamaksutRaideliikennevastuuJaOTKES
open FinnishLaw.Public.VerkkolaskuDSAKielitaitoJaValtuutetut
open FinnishLaw.Public.NaistenAsepalvelusSotilasavustusJaLeluturva
open FinnishLaw.Constitutional.OrtodoksikirkkoVERJaSyrjintalautakunta
open FinnishLaw.Tax.DAC7CESOPAhvenanmaaJaVeroriidat
open FinnishLaw.Corporate.KauppakamariLuotonhallinnoijatJaPankkitilit
open FinnishLaw.Civil.LautamiehetAuskultointiJaLiiketoimintakielto
open FinnishLaw.Criminal.EPPOEuropolKoevapausJaVirkaApu
open FinnishLaw.Labor.AsbestipurkuEWCJaTutkijaOleskelu
open FinnishLaw.Social.TurvakotiTulkkauspalveluJaLaaketutkimus
open FinnishLaw.Public.TUVAOpiskelijahuoltoJaTaiteilijaelake
open FinnishLaw.Property.YhteisalueMaaAinesUlkoiluJaRyhti
open FinnishLaw.Property.RuokavirastoElainkuljetusJaElintarvikemarkkina
open FinnishLaw.Public.PuhtaatAjoneuvotLaivavakiJaSaaristo
open FinnishLaw.Public.LVVElinvoimakeskusTuoteturvaJaPalveluseteli
open FinnishLaw.Public.TehoreserviCCSUusiutuvaLupaJaKaasulaite
open FinnishLaw.Ministries.Oikeusministerio
open FinnishLaw.Ministries.TyoJaElinkeinoministerio
open FinnishLaw.Ministries.MaaJaMetsatalousministerio
open FinnishLaw.Ministries.SosiaaliJaTerveysministerio
open FinnishLaw.Ministries.Valtiovarainministerio
open FinnishLaw.Ministries.Ymparistoministerio
open FinnishLaw.Ministries.LiikenneJaViestintaministerio
open FinnishLaw.Ministries.Ulkoministerio
open FinnishLaw.Ministries.Sisaministerio
open FinnishLaw.Ministries.OpetusJaKulttuuriministerio
open FinnishLaw.Ministries.Puolustusministerio
open FinnishLaw.Ministries.ValtioneuvostoJaEduskunta
open FinnishLaw.Decrees.OikeusministerioAsetukset
open FinnishLaw.Decrees.TyoJaElinkeinoministerioAsetukset
open FinnishLaw.Decrees.MaaJaMetsatalousministerioAsetukset
open FinnishLaw.Decrees.SosiaaliJaTerveysministerioAsetukset
open FinnishLaw.Decrees.ValtiovarainministerioAsetukset
open FinnishLaw.Decrees.YmparistoministerioAsetukset
open FinnishLaw.Decrees.LiikenneJaViestintaministerioAsetukset
open FinnishLaw.Decrees.UlkoministerioAsetukset
open FinnishLaw.Decrees.SisaministerioAsetukset
open FinnishLaw.Decrees.OpetusJaKulttuuriministerioAsetukset
open FinnishLaw.Decrees.PuolustusministerioAsetukset
open FinnishLaw.Decrees.ValtioneuvostoJaEduskuntaAsetukset
open FinnishLaw.Regulations.OikeusministerioSaadokset
open FinnishLaw.Regulations.TyoJaElinkeinoministerioSaadokset
open FinnishLaw.Regulations.MaaJaMetsatalousministerioSaadokset
open FinnishLaw.Regulations.SosiaaliJaTerveysministerioSaadokset
open FinnishLaw.Regulations.ValtiovarainministerioSaadokset
open FinnishLaw.Regulations.YmparistoministerioSaadokset
open FinnishLaw.Regulations.LiikenneJaViestintaministerioSaadokset
open FinnishLaw.Regulations.UlkoministerioSaadokset
open FinnishLaw.Regulations.SisaministerioSaadokset
open FinnishLaw.Regulations.OpetusJaKulttuuriministerioSaadokset
open FinnishLaw.Regulations.PuolustusministerioSaadokset
open FinnishLaw.Regulations.ValtioneuvostoJaEduskuntaSaadokset
open FinnishLaw.Treaties.OikeusministerioSopimukset
open FinnishLaw.Treaties.TyoJaElinkeinoministerioSopimukset
open FinnishLaw.Treaties.MaaJaMetsatalousministerioSopimukset
open FinnishLaw.Treaties.SosiaaliJaTerveysministerioSopimukset
open FinnishLaw.Treaties.ValtiovarainministerioSopimukset
open FinnishLaw.Treaties.YmparistoministerioSopimukset
open FinnishLaw.Treaties.LiikenneJaViestintaministerioSopimukset
open FinnishLaw.Treaties.UlkoministerioSopimukset
open FinnishLaw.Treaties.SisaministerioSopimukset
open FinnishLaw.Treaties.OpetusJaKulttuuriministerioSopimukset
open FinnishLaw.Treaties.PuolustusministerioSopimukset
open FinnishLaw.Treaties.ValtioneuvostoJaEduskuntaSopimukset
open FinnishLaw.Archive.OikeusministerioArkisto
open FinnishLaw.Archive.TyoJaElinkeinoministerioArkisto
open FinnishLaw.Archive.MaaJaMetsatalousministerioArkisto
open FinnishLaw.Archive.SosiaaliJaTerveysministerioArkisto
open FinnishLaw.Archive.ValtiovarainministerioArkisto
open FinnishLaw.Archive.YmparistoministerioArkisto
open FinnishLaw.Archive.LiikenneJaViestintaministerioArkisto
open FinnishLaw.Archive.UlkoministerioArkisto
open FinnishLaw.Archive.SisaministerioArkisto
open FinnishLaw.Archive.OpetusJaKulttuuriministerioArkisto
open FinnishLaw.Archive.PuolustusministerioArkisto
open FinnishLaw.Archive.ValtioneuvostoJaEduskuntaArkisto
open FinnishLaw.Corpus.OikeusministerioKokoelma
open FinnishLaw.Corpus.TyoJaElinkeinoministerioKokoelma
open FinnishLaw.Corpus.MaaJaMetsatalousministerioKokoelma
open FinnishLaw.Corpus.SosiaaliJaTerveysministerioKokoelma
open FinnishLaw.Corpus.ValtiovarainministerioKokoelma
open FinnishLaw.Corpus.YmparistoministerioKokoelma
open FinnishLaw.Corpus.LiikenneJaViestintaministerioKokoelma
open FinnishLaw.Corpus.UlkoministerioKokoelma
open FinnishLaw.Corpus.SisaministerioKokoelma
open FinnishLaw.Corpus.OpetusJaKulttuuriministerioKokoelma
open FinnishLaw.Corpus.PuolustusministerioKokoelma
open FinnishLaw.Corpus.ValtioneuvostoJaEduskuntaKokoelma
open FinnishLaw.StatuteBook.OikeusministerioLakikirja
open FinnishLaw.StatuteBook.TyoJaElinkeinoministerioLakikirja
open FinnishLaw.StatuteBook.MaaJaMetsatalousministerioLakikirja
open FinnishLaw.StatuteBook.SosiaaliJaTerveysministerioLakikirja
open FinnishLaw.StatuteBook.ValtiovarainministerioLakikirja
open FinnishLaw.StatuteBook.YmparistoministerioLakikirja
open FinnishLaw.StatuteBook.LiikenneJaViestintaministerioLakikirja
open FinnishLaw.StatuteBook.UlkoministerioLakikirja
open FinnishLaw.StatuteBook.SisaministerioLakikirja
open FinnishLaw.StatuteBook.OpetusJaKulttuuriministerioLakikirja
open FinnishLaw.StatuteBook.PuolustusministerioLakikirja
open FinnishLaw.StatuteBook.ValtioneuvostoJaEduskuntaLakikirja
open FinnishLaw.Code.OikeusministerioKoodeksi
open FinnishLaw.Code.TyoJaElinkeinoministerioKoodeksi
open FinnishLaw.Code.MaaJaMetsatalousministerioKoodeksi
open FinnishLaw.Code.SosiaaliJaTerveysministerioKoodeksi
open FinnishLaw.Code.ValtiovarainministerioKoodeksi
open FinnishLaw.Code.YmparistoministerioKoodeksi
open FinnishLaw.Code.LiikenneJaViestintaministerioKoodeksi
open FinnishLaw.Code.UlkoministerioKoodeksi
open FinnishLaw.Code.SisaministerioKoodeksi
open FinnishLaw.Code.OpetusJaKulttuuriministerioKoodeksi
open FinnishLaw.Code.PuolustusministerioKoodeksi
open FinnishLaw.Code.ValtioneuvostoJaEduskuntaKoodeksi
open FinnishLaw.Registry.OikeusministerioRekisteri
open FinnishLaw.Registry.TyoJaElinkeinoministerioRekisteri
open FinnishLaw.Registry.MaaJaMetsatalousministerioRekisteri
open FinnishLaw.Registry.SosiaaliJaTerveysministerioRekisteri
open FinnishLaw.Registry.ValtiovarainministerioRekisteri
open FinnishLaw.Registry.YmparistoministerioRekisteri
open FinnishLaw.Registry.LiikenneJaViestintaministerioRekisteri
open FinnishLaw.Registry.UlkoministerioRekisteri
open FinnishLaw.Registry.SisaministerioRekisteri
open FinnishLaw.Registry.OpetusJaKulttuuriministerioRekisteri
open FinnishLaw.Registry.PuolustusministerioRekisteri
open FinnishLaw.Registry.ValtioneuvostoJaEduskuntaRekisteri
open FinnishLaw.Digest.OikeusministerioHakemisto
open FinnishLaw.Digest.TyoJaElinkeinoministerioHakemisto
open FinnishLaw.Digest.MaaJaMetsatalousministerioHakemisto
open FinnishLaw.Digest.SosiaaliJaTerveysministerioHakemisto
open FinnishLaw.Digest.ValtiovarainministerioHakemisto
open FinnishLaw.Digest.YmparistoministerioHakemisto
open FinnishLaw.Digest.LiikenneJaViestintaministerioHakemisto
open FinnishLaw.Digest.UlkoministerioHakemisto
open FinnishLaw.Digest.SisaministerioHakemisto
open FinnishLaw.Digest.OpetusJaKulttuuriministerioHakemisto
open FinnishLaw.Digest.PuolustusministerioHakemisto
open FinnishLaw.Digest.ValtioneuvostoJaEduskuntaHakemisto
open FinnishLaw.Compendium.OikeusministerioKooste
open FinnishLaw.Compendium.TyoJaElinkeinoministerioKooste
open FinnishLaw.Compendium.MaaJaMetsatalousministerioKooste
open FinnishLaw.Compendium.SosiaaliJaTerveysministerioKooste
open FinnishLaw.Compendium.ValtiovarainministerioKooste
open FinnishLaw.Compendium.YmparistoministerioKooste
open FinnishLaw.Compendium.LiikenneJaViestintaministerioKooste
open FinnishLaw.Compendium.UlkoministerioKooste
open FinnishLaw.Compendium.SisaministerioKooste
open FinnishLaw.Compendium.OpetusJaKulttuuriministerioKooste
open FinnishLaw.Compendium.PuolustusministerioKooste
open FinnishLaw.Compendium.ValtioneuvostoJaEduskuntaKooste
open FinnishLaw.Annals.OikeusministerioVuosikirja
open FinnishLaw.Annals.TyoJaElinkeinoministerioVuosikirja
open FinnishLaw.Annals.MaaJaMetsatalousministerioVuosikirja
open FinnishLaw.Annals.SosiaaliJaTerveysministerioVuosikirja
open FinnishLaw.Annals.ValtiovarainministerioVuosikirja
open FinnishLaw.Annals.YmparistoministerioVuosikirja
open FinnishLaw.Annals.LiikenneJaViestintaministerioVuosikirja
open FinnishLaw.Annals.UlkoministerioVuosikirja
open FinnishLaw.Annals.SisaministerioVuosikirja
open FinnishLaw.Annals.OpetusJaKulttuuriministerioVuosikirja
open FinnishLaw.Annals.PuolustusministerioVuosikirja
open FinnishLaw.Annals.ValtioneuvostoJaEduskuntaVuosikirja
open FinnishLaw.Chronicle.OikeusministerioAikakirja
open FinnishLaw.Chronicle.TyoJaElinkeinoministerioAikakirja
open FinnishLaw.Chronicle.MaaJaMetsatalousministerioAikakirja
open FinnishLaw.Chronicle.SosiaaliJaTerveysministerioAikakirja
open FinnishLaw.Chronicle.ValtiovarainministerioAikakirja
open FinnishLaw.Chronicle.YmparistoministerioAikakirja
open FinnishLaw.Chronicle.LiikenneJaViestintaministerioAikakirja
open FinnishLaw.Chronicle.UlkoministerioAikakirja
open FinnishLaw.Chronicle.SisaministerioAikakirja
open FinnishLaw.Chronicle.OpetusJaKulttuuriministerioAikakirja
open FinnishLaw.Chronicle.PuolustusministerioAikakirja
open FinnishLaw.Chronicle.ValtioneuvostoJaEduskuntaAikakirja
open FinnishLaw.Ledger.OikeusministerioLuettelo
open FinnishLaw.Ledger.TyoJaElinkeinoministerioLuettelo
open FinnishLaw.Ledger.MaaJaMetsatalousministerioLuettelo
open FinnishLaw.Ledger.SosiaaliJaTerveysministerioLuettelo
open FinnishLaw.Ledger.ValtiovarainministerioLuettelo
open FinnishLaw.Ledger.YmparistoministerioLuettelo
open FinnishLaw.Ledger.LiikenneJaViestintaministerioLuettelo
open FinnishLaw.Ledger.UlkoministerioLuettelo
open FinnishLaw.Ledger.SisaministerioLuettelo
open FinnishLaw.Ledger.OpetusJaKulttuuriministerioLuettelo
open FinnishLaw.Ledger.PuolustusministerioLuettelo
open FinnishLaw.Ledger.ValtioneuvostoJaEduskuntaLuettelo
open FinnishLaw.Roll.OikeusministerioRulla
open FinnishLaw.Roll.TyoJaElinkeinoministerioRulla
open FinnishLaw.Roll.MaaJaMetsatalousministerioRulla
open FinnishLaw.Roll.SosiaaliJaTerveysministerioRulla
open FinnishLaw.Roll.ValtiovarainministerioRulla
open FinnishLaw.Roll.YmparistoministerioRulla
open FinnishLaw.Roll.LiikenneJaViestintaministerioRulla
open FinnishLaw.Roll.UlkoministerioRulla
open FinnishLaw.Roll.SisaministerioRulla
open FinnishLaw.Roll.OpetusJaKulttuuriministerioRulla
open FinnishLaw.Roll.PuolustusministerioRulla
open FinnishLaw.Roll.ValtioneuvostoJaEduskuntaRulla
open FinnishLaw.Administrative.Hallintolaki
open FinnishLaw.Administrative.ValtioneuvostoTalousJaHallinto
open FinnishLaw.Public.HankintaJaKilpailu
open FinnishLaw.Public.KansalaisuusJaTieliikenne
open FinnishLaw.Public.KuntaTasaArvoPakkokeino
open FinnishLaw.Public.VeroAlkoholiJaPerhe
open FinnishLaw.Public.UlkomaalaisJaKokoontuminen
open FinnishLaw.Public.TupakkaAseetJaVerotaytantoonpano
open FinnishLaw.Public.TerveysElintarvikeJaPelastus
open FinnishLaw.Public.TurvallisuusRajaJaLiikenneluvat
open FinnishLaw.Public.OpetusKulttuuriJaKieli
open FinnishLaw.Public.HallintoDigitaaliJaHyvinvointialue
open FinnishLaw.Public.LiikenneVeneilyJaPosti
open FinnishLaw.Public.ValmiusTurvallisuusJaKirkko
open FinnishLaw.Public.BiopankkiSateilyKemikaaliJaAsiakastieto
open FinnishLaw.Public.SiviilipalvelusLippuJaVaestotieto
open FinnishLaw.Public.YlioppilastutkintoKulttuuriJaTiede
open FinnishLaw.Public.AjoneuvoPysakointiAvaruusJaAluevalvonta
open FinnishLaw.Public.KotoutuminenSaamePuolustusJaRahoitus
open FinnishLaw.Civil.Oikeustoimilaki
open FinnishLaw.Civil.Kauppalaki
open FinnishLaw.Civil.Kuluttajansuojalaki
open FinnishLaw.Civil.ContractCaseLaw
open FinnishLaw.Civil.Vanhentumislaki
open FinnishLaw.Civil.Vahingonkorvauslaki
open FinnishLaw.Civil.TakausJaVelkakirja
open FinnishLaw.Civil.VuokraJaKiinteisto
open FinnishLaw.Civil.VakuutusJaPerinta
open FinnishLaw.Civil.MaksupalveluJaVelkajarjestely
open FinnishLaw.Civil.TuotevastuuJaTavaramerkki
open FinnishLaw.Civil.Korkolaki
open FinnishLaw.Civil.Perintokaari
open FinnishLaw.Civil.LiikennevakuutusLuontoJaTunnistus
open FinnishLaw.Civil.MerioikeusKuljetusJaTavarankuljetus
open FinnishLaw.Civil.KauppaedustusYhtioJaVakuus
open FinnishLaw.Civil.MatkaValitysJaMajoitus
open FinnishLaw.Civil.PotilasYmparistoYdinJaLoyto
open FinnishLaw.Civil.KuluttajaturvaMediaVekseliJaVAK
open FinnishLaw.Family.Avioliittolaki
open FinnishLaw.Family.PerheLapsiJaValtuutus
open FinnishLaw.Corporate.Osakeyhtiolaki
open FinnishLaw.Corporate.YhdistysKirjanpitoTilintarkastus
open FinnishLaw.Corporate.OsuuskuntaJaSaatio
open FinnishLaw.Corporate.RahanpesuJaArvopaperi
open FinnishLaw.Corporate.RahoitusEnergiaJaRahapeli
open FinnishLaw.Corporate.RekisteriFivaElintarvikeJaAsiakasmaksu
open FinnishLaw.Corporate.RahoitusSijoitusJaVakuutus
open FinnishLaw.Corporate.RahastoKryptoJaVakuus
open FinnishLaw.Corporate.SuomenPankkiLuottoJaErityishankinta
open FinnishLaw.Corporate.RahoitusElakeTilaajavastuuJaSE
open FinnishLaw.Insolvency.KonkurssiJaTakaisinsaanti
open FinnishLaw.Insolvency.SaneerausJaHolhous
open FinnishLaw.Insolvency.MaksunsaantiOikeusapuJaSovittelu
open FinnishLaw.Property.AsuntoOsakeyhtiolaki
open FinnishLaw.Property.AsuntokauppaJaLiikevuokra
open FinnishLaw.Property.RakentaminenJaYmparisto
open FinnishLaw.Property.MetsaJaLuonnonsuojelu
open FinnishLaw.Property.MaankayttoVesilakiJaKaivos
open FinnishLaw.Property.AsumisoikeusLunastusJaNaapuruus
open FinnishLaw.Property.MaanvuokraMuinaismuistoEnergiaJaHuoneisto
open FinnishLaw.Property.IlmastoEnergiaJaVesihuolto
open FinnishLaw.Property.ElainKasviMeriJaPoronhoito
open FinnishLaw.Social.HyvinvointiJaViestinta
open FinnishLaw.Social.TyottomyysJaElake
open FinnishLaw.Social.LastensuojeluJaSosiaaliturva
open FinnishLaw.Social.OpintoKoulutusJaVarhaiskasvatus
open FinnishLaw.Social.TakuuelakeLapsilisaJaSote
open FinnishLaw.Social.YrittajaTerveysMielenterveysJaHoito
open FinnishLaw.Social.AMKAmmatillinenNuorisoJaLiikunta
open FinnishLaw.Social.LaaketiedeKudosTerveysJaTuet
open FinnishLaw.IP.TekijanoikeusJaTietosuoja
open FinnishLaw.IP.PatenttiJaLiikesalaisuus
open FinnishLaw.IP.MalliHyodyllisyysKasviAloiteJaSakko
open FinnishLaw.Labor.Tyosopimuslaki
open FinnishLaw.Labor.TyoaikaJaVuosiloma
open FinnishLaw.Labor.YhteistoimintaJaTurvallisuus
open FinnishLaw.Labor.TyoehtoVirkamiesJaTapaturma
open FinnishLaw.Labor.PalkkaturvaOpintovapaaJaTyosuojelu
open FinnishLaw.Labor.ErityiselakkeetMeriJaSovittelu
open FinnishLaw.Criminal.Rikoslaki
open FinnishLaw.Criminal.RikosprosessiJaPoliisi
open FinnishLaw.Criminal.VankeusLahestymiskieltoJaVahinko
open FinnishLaw.Criminal.RikosrekisteriYhdyskuntaJaLuovuttaminen
open FinnishLaw.Criminal.TutkintaLuovutusJarjestysJaTiedustelu
open FinnishLaw.Tax.Tuloverolaki
open FinnishLaw.Tax.Arvonlisaverolaki
open FinnishLaw.Tax.PerintoJaVarainsiirtovero
open FinnishLaw.Tax.KiinteistoAutoJaValmistevero
open FinnishLaw.Tax.ElinkeinoMaatilaLahdeJaTulli
open FinnishLaw.Tax.OmaAloitteisetValmisteverotJaPerinta

/-! ## Case 1: Urgent Constitutional Amendment (PL 73 §) & Constitutional Primacy (PL 106 §) -/

/-- Eduskunta votes 170–25 to declare a constitutional amendment urgent and 165–30 to adopt it.
    `6 * 170 = 1020 ≥ 975 = 5 * 195` (≥ 5/6) and `3 * 165 = 495 ≥ 390 = 2 * 195` (≥ 2/3). -/
theorem case1_urgent_constitutional_amendment_passes :
    isConstitutionalAmendmentValid
      (.urgent { votesFor := 170, votesAgainst := 25 }
               { votesFor := 165, votesAgainst := 30 }) = true := by
  decide

/-- A conflicting Act of Parliament yields to the Constitution under *lex superior* (PL 106 §). -/
theorem case1_constitutional_primacy :
    let constNorm : LegalNorm := {
      id := "PL_12_speech"
      source := { statute := Statutes.perustuslaki, sectionNum := "12 §" }
      enactedOn := { year := 1999, month := 6, day := 11 }
      modality := .permitted
    }
    let actNorm : LegalNorm := {
      id := "Act_restriction"
      source := { statute := Statutes.hallintolaki, sectionNum := "X §" }
      enactedOn := { year := 2026, month := 1, day := 1 }
      specificity := 10
      modality := .forbidden
    }
    resolveNormConflict constNorm actNorm = .firstPrevails "lex superior" := by
  decide

/-! ## Case 2: Administrative Review Deadline Across Christmas Holidays
    (Hallintolaki 59 § + 49 c § + Määräaikalaki 2 & 5 §) -/

/-- Decision mailed on 19.11.2026 → presumed received 26.11.2026 (HL 59 §, +7 days) →
    30-day review limit falls on 26.12.2026 (Boxing Day / Saturday) →
    extended past Sunday 27.12.2026 to Monday 28.12.2026 (Määräaikalaki 5 §)! -/
theorem case2_admin_review_across_christmas_2026 :
    let dispatch : Date := { year := 2026, month := 11, day := 19 }
    let receipt := serviceDateOrdinary dispatch false none
    let deadline := reviewDeadlineFromMailDispatch dispatch none
    receipt = { year := 2026, month := 11, day := 26 } ∧
    deadline = { year := 2026, month := 12, day := 28 } ∧
    checkReviewAdmissibility receipt { year := 2026, month := 12, day := 28 } = .admissible ∧
    checkReviewAdmissibility receipt { year := 2026, month := 12, day := 29 } = .inadmissibleLate := by
  decide

/-! ## Case 3: B2B Contract Formation (OikTL 1 & 7 §) + Commercial Default Interest (Korkolaki 4 a §) -/

/-- Offer learned on day 10, deadline day 20, revocation arrives late on day 12 (ineffective per 7 §),
    clean acceptance arrives on day 15 → contract formed!
    Subsequently, a 50,000 € B2B invoice is 90 days overdue in H2 2026 (ref rate 2.5% → 10.5% B2B) →
    accrued default interest = `5,000,000 * 1050 * 90 / 3,650,000 = 129,452 cents` (1,294.52 €). -/
theorem case3_b2b_contract_and_commercial_interest :
    let offer : Offer := {
      offerId := 1, offerorId := 100, offereeId := 200, termsHash := 4242,
      learnedAt := 10, deadline := 20, revocationArrivedAt := some 12
    }
    let formed := evaluateFormation offer (.acceptance 15 4242)
    let rate2026 := applicableDefaultRateBps .commercialB2B 250
    let interest := accruedInterestCents (euros 50000) rate2026 90 365
    formed = .contractFormed 4242 ∧
    rate2026 = 1050 ∧
    interest = 129452 := by
  decide

/-! ## Case 4: Estate Distribution, Surviving Spouse Home Protection & Forced Share (Perintökaari) -/

/-- 300,000 € estate; surviving spouse (no own home) + 2 living children + 2 grandchildren of
    predeceased 3rd child:
    - Direct descendants take ownership (PK 2 luku 1 §), spouse keeps home possession (3 luku 1 a §)
    - Living child intestate share = 1/3 (100,000 €), *lakiosa* = 50,000 € (7 luku 1 §)
    - Grandchild intestate share = 1/6 (50,000 €), *lakiosa* = 25,000 € (7 luku 1 §)
    - A will giving a living child only 40,000 € infringes their *lakiosa*! -/
theorem case4_estate_and_lakiosa :
    let fam : FamilyStructure := {
      hasDirectDescendants := true, hasSurvivingSpouse := true,
      spouseHasSuitableOwnHome := false, hasParentsOrSiblings := true,
      hasGrandparentsOrAuntsUncles := false
    }
    let estate := euros 300000
    let childShare : Share := ⟨1, 3, by decide⟩
    let grandShare : Share := ⟨1, 6, by decide⟩
    determineIntestateClass fam = .firstParentelaDirectDescendants ∧
    spouseHasProtectedHomePossession fam = true ∧
    lakiosaCents estate childShare = euros 50000 ∧
    lakiosaCents estate grandShare = euros 25000 ∧
    infringesLakiosa estate childShare (euros 40000) = true ∧
    infringesLakiosa estate childShare (euros 50000) = false := by
  decide

/-! ## Case 5: Employment Notice Asymmetry & Fixed-Term Trial Period (Työsopimuslaki 2026) -/

/-- 6-year employment with asymmetric agreed notice (employer 1 month, employee 3 months):
    TSL 6 luku 2 § 3 mom. entitles employee to 1 month; statutory employer notice is 2 months.
    An 8-month (240-day) fixed-term contract caps trial period at 120 days (4 months). -/
theorem case5_employment_protections :
    effectiveAgreedNotice (.months 1) (.months 3) = (.months 1, .months 1) ∧
    employerStatutoryNotice 6 = .months 2 ∧
    employeeStatutoryNotice 6 = .months 1 ∧
    maxPermissibleTrialDays (some 240) 0 = 120 ∧
    isTrialPeriodValid 150 (some 240) = false ∧
    isTrialPeriodValid 120 (some 240) = true := by
  decide

/-! ## Case 6: Criminal Liability Age Threshold, Day-Fines & Imprescriptibility (Rikoslaki) -/

/-- Adult driver (32 yrs) vs 14-year-old minor; speeding in motor vehicle with 20 day-fines at
    low income (1,000 €/mo, 0 deps → unit 12 € → 20 × 12 = 240 € > 200 € floor; vs 10 day-fines
    at 6 € = 60 € raised to 200 € statutory floor per Decree 609/1999 7 §!). -/
theorem case6_criminal_dayfine_and_age :
    let minorCase : CriminalCaseElements := {
      criminalizedByStatuteAtTime := true, actorAgeAtAct := 14,
      accountability := .accountable, requiredMensRea := .intentOnly,
      actorCulpability := .intentional
    }
    let adultCase : CriminalCaseElements := { minorCase with actorAgeAtAct := 32 }
    isCriminallyLiable minorCase = false ∧
    isCriminallyLiable adultCase = true ∧
    totalDayFineEuros 10 500 0 .motorVehicle = 200 ∧
    prosecutionLimitation .over8YearsFixed .completedManslaughter = .imprescriptible := by
  decide

/-! ## Case 7: 2026 Finnish Income Tax Calculation (SDK 1140/2025 + TVL 124 §) -/

/-- Helsinki resident in 2026 with 60,000 € taxable earned income (municipal rate 5.30% = 530 bps)
    and 45,000 € taxable capital income:
    - State earned-income tax: `11,053.55 + (60,000 - 52,100) * 37.5% = 11,053.55 + 2,962.50 = 14,016.05 €`
    - Municipal tax (5.3%): `3,180.00 €`
    - Capital income tax: `9,000.00 + 15,000 * 34% = 14,100.00 €`
    - Total direct income tax: `31,296.05 €`. -/
theorem case7_tax_2026_helsinki :
    stateEarnedIncomeTax2026Cents (euros 60000) = 1401605 ∧
    municipalTaxCents (euros 60000) 530 = 318000 ∧
    capitalIncomeTaxCents (euros 45000) = 1410000 ∧
    totalIncomeTax2026Cents (euros 60000) (euros 60000) 530 (euros 45000) = 3129605 := by
  decide

/-! ## Case 8: Commercial Sale of Goods, Agency & KKO 2025:3 Gross Negligence Cap Override
    (OikTL 10–11 § + Kauppalaki 38 & 40 § + KKO 2025:3 + KKO 2009:45) -/

/-- Store manager (*asemavaltuutus*, OikTL 10 § 2 mom.) buys industrial machinery for 100,000 €
    exceeding an undisclosed internal 50,000 € spending cap against a good-faith seller:
    - Contract BINDS the company (OikTL 10 § & 11 § 1 mom.)!
    - Machine arrives defective: market value as conforming = 120,000 €, defective = 90,000 € →
      proportional price reduction (KL 38 §) = `100,000 - (100,000 * 90,000 / 120,000) = 25,000 €`!
    - Contractor's manifest departure from professional standard causes 180,000 € water damage
      despite a 20,000 € liability cap → KKO 2025:3 pierces the cap → full 180,000 € recoverable! -/
theorem case8_agency_kauppalaki_and_kko_2025_3 :
    let agencyTx : AgencyTransaction := {
      authorityKind := .externalOrPosition
      withinExternalAuthority := true
      withinInternalInstructions := false
      thirdPartyInGoodFaith := true
    }
    let grossFault : GrossNegligenceAssessment := {
      manifestSubstantialDepartureFromProStandard := true
    }
    evaluateAgency agencyTx = .bindsPrincipal ∧
    priceReductionCents (euros 100000) (euros 120000) (euros 90000) = euros 25000 ∧
    damagesWithLiabilityCapCents (euros 180000) (euros 20000) grossFault = euros 180000 := by
  decide

/-! ## Case 9: Consumer Distance Sale, Surprising Standard Term & B2B Payment Cap
    (Kuluttajansuojalaki 4:3, 5:15, 6:14 + Maksuehtolaki 4 & 8 § + KKO 1991:75 & KKO 2022:62) -/

/-- - Consumer buys laptop online on 10.6.2026 without withdrawal info → withdrawal right extends
      to 24.6.2027 (KSL 6:14 §); battery defect appearing at day 200 is presumed pre-existing (5:15 §).
    - Unhighlighted all-monies pledge in bank standard form does NOT bind (KKO 1991:75).
    - Ambiguous insurance standard clause construed against insurer (KKO 2022:62).
    - Municipality insisting on 90-day invoice payment term violates Maksuehtolaki 4 § (strict 60-day max)! -/
theorem case9_consumer_standard_terms_and_payment_caps :
    defectPresumedExistingAtDelivery 200 = true ∧
    isStandardTermIncorporated {
      termsMadeAvailableBeforeContract := true
      isSurprisingAndOnerous := true
      expresslyHighlightedOrNegotiated := false
    } = false ∧
    interpretContractClause false false true = .againstDrafter ∧
    isCommercialPaymentTermLawful .publicContractingAuthority 90 true true = false := by
  decide

/-! ## Case 10: Debt Limitation (VanhL 4, 13 a, 15 §) & Tort Boundary (VahL 4:1, 5:1 §) -/

/-- - Consumer bank loan due 10.1.2006: even if creditor interrupted ordinary 3-year limitation
      in 2025, by 15.1.2026 (> 20 years!) it is permanently extinguished under VanhL 13 a §!
    - Pure economic loss in non-contractual tort (no crime, no public authority, no weighty reason)
      is NOT compensable under VahL 5:1 §, and employee slight negligence pays 0 under VahL 4:1 §! -/
theorem case10_limitation_and_tort_boundary :
    let oldLoan : DebtLimitationRecord := {
      basis := .generalContractOrDamages
      originalDueDate := { year := 2006, month := 1, day := 10 }
      lastStartOrInterruption := { year := 2025, month := 6, day := 1 }
      naturalPersonContractMoneyDebt := true
      creditorIsNaturalPerson := false
    }
    isDebtTimeBarred oldLoan { year := 2026, month := 1, day := 15 } = true ∧
    maySetOffTimeBarredClaim false true = true ∧
    isHarmCompensableInTort .pureEconomicLoss {} = false ∧
    allocateWorkplaceTort .slightNegligence .propertyDamage {} = .employerOnly_EmployeeExempt := by
  decide

/-! ## Case 11: Home-Loan Guarantee (Takauslaki), Negotiable Note (VKL) & Real Estate (Maakaari) -/

/-- - Parent guarantees child's bank home loan secured by the apartment → mandatory *täytetakaus*
      (Takauslaki 3 § 2 mom.); uncapped general guarantee excludes future debts (5 §).
    - Forgery on a negotiable promissory note still binds nobody even against a good-faith holder
      (VKL 17 §), whereas unnoted prior payment IS cut off (VKL 15 §)!
    - Real estate deed signed on paper WITHOUT a public purchase witness (*kaupanvahvistaja*)
      is void (Maakaari 2 luku 1 §); valid deed with 300k € stated price + 20k € secret side price
      only enforces 300k €! -/
theorem case11_guarantee_note_and_real_estate :
    let validDeed : RealEstateSaleDeed := {
      method := .electronicPropertySystem9aLuku true
      statesConveyanceIntent := true, identifiesProperty := true
      identifiesParties := true, statesPrice := true
      deedPriceCents := euros 300000, secretSidePriceCents := euros 20000
    }
    effectiveGuaranteeKind true true true = .deficiencyHome ∧
    debtorMayRaiseDefenceAgainstAssignee .negotiable .priorPaymentOrSetOff true false = false ∧
    debtorMayRaiseDefenceAgainstAssignee .negotiable .strongInvalidity true false = true ∧
    enforceableRealEstatePriceCents validDeed = euros 300000 ∧
    mayInvokeRealEstateQualityDefect
      { year := 2020, month := 5, day := 1 }
      { year := 2026, month := 5, day := 2 } true true false = false := by
  decide

/-! ## Case 12: 2026 Residential Lease Reform (AHVL 8 & 52 §) & Commercial Arbitration (VML 3, 5, 41 §) -/

/-- - 3-year residential lease (rent 1,000 €/mo): 3,500 € deposit is void (> 3× rent, AHVL 8 §);
      under 2026 AHVL 52 §, landlord notice = 4 months (≥ 2 yrs tenure), tenant notice = 1 month.
    - Written arbitration clause in B2B contract bars district court upon timely objection (VML 5 §),
      while interim protective measures remain available in court (5 § 2 mom.); set-aside action for
      award received 15.1.2026 must be filed by 15.4.2026 (41 § 3 mom.)! -/
theorem case12_lease_2026_and_arbitration :
    isDepositClauseValid (euros 1000) (euros 3500) = false ∧
    landlordNoticeMonths2026 36 = 4 ∧
    landlordNoticeMonths2026 18 = 3 ∧
    evaluateCourtAction true false true = .dismissToArbitration ∧
    evaluateCourtAction true true true = .mayGrantInterimMeasuresOnly ∧
    setAsideDeadline { year := 2026, month := 1, day := 15 } =
      { year := 2026, month := 4, day := 15 } := by
  decide

/-! ## Case 13: Corporate Dividend Solvency Test (OYL Ch. 13, 18) & Bankruptcy Clawback (TakSL) -/

/-- - Finnish Oy has 500,000 € unrestricted equity, proposes 100,000 € dividend, but paying it
      would cause insolvency → unlawful under OYL 13 luku 2 §!
    - Majority owner holding 901/1000 shares AND 901/1000 votes triggers OYL 18 luku 1 § squeeze-out!
    - When the Oy enters bankruptcy on 15.10.2026, an unusual loan repayment to a related party
      18 months earlier falls inside TakSL 10 §'s 2-year close-party clawback window! -/
theorem case13_corporate_and_insolvency :
    isDistributionLawful {
      unrestrictedEquityCents := Int.ofNat (euros 500000)
      proposedDistributionCents := euros 100000
      wouldBeInsolvent := true
    } = false ∧
    triggersSqueezeOut {
      heldShares := 901, totalShares := 1000,
      heldVotes := 901, totalVotes := 1000
    } = true ∧
    isWithinRecoveryWindow
      { year := 2025, month := 4, day := 15 }
      { year := 2026, month := 10, day := 15 }
      .preferentialDebtPayment true = true := by
  decide

/-! ## Case 14: Insurance Payout (VakSL), Collection Caps (Perintälaki) & Housing Co. (AOYL 2026) -/

/-- - Insurer receives claim docs 15.5.2026 → 1-month payout deadline = 15.6.2026 (VakSL 70 §).
    - Consumer debt of 250 € has max demand fee 24 € and total collection cap 120 € (Perintälaki
      10 a & 10 d §), whereas delayed B2B invoice triggers ≥ 40 € statutory recovery fee (10 i §)!
    - Under AOYL 8 luku 2–3 § (2026 reform L 535/2026), disruptive short-term rental justifies
      24-month apartment possession ONLY after board's written warning and failure to cure! -/
theorem case14_insurance_collection_and_housing_company :
    insurerPayoutDeadline { year := 2026, month := 5, day := 15 } =
      { year := 2026, month := 6, day := 15 } ∧
    consumerDemandCapCents (euros 250) = euros 24 ∧
    consumerTotalCollectionCapCents (euros 250) = euros 120 ∧
    commercialTotalRecoveryCents (euros 25) = euros 40 ∧
    isTakePossessionLawful {
      grounds := { disruptiveShortTermRental := true }
      breachIsMinor := false, durationMonths := 24
      writtenWarningServed := true, remediedPromptlyAfterWarning := false
      approvedByGeneralMeeting := true
    } = true := by
  decide

/-! ## Case 15: Software Copyright (TekijäL 40 b & 43 §) & GDPR in Finland (Tietosuojalaki 5 & 24 §) -/

/-- - Software written by commercial employee transfers automatically to employer (TekijäL 40 b §),
      while independent university researcher retains copyright (40 b § 2 mom.); author dying in
      1955 enters Finnish public domain in 2026 (43 §).
    - 14-year-old can consent to online services in Finland (Tietosuojalaki 5 §, ≥ 13), while
      Finnish municipalities are exempt from GDPR administrative fines (24 § 4 mom.)! -/
theorem case15_ip_and_data_protection :
    defaultEmployeeWorkOwnership .computerProgram true false false = .transfersToEmployerByStatute ∧
    defaultEmployeeWorkOwnership .computerProgram true true false = .remainsWithAuthorByDefault ∧
    isCopyrightInForce 1955 2025 = true ∧
    isCopyrightInForce 1955 2026 = false ∧
    canChildConsentToOnlineService 14 = true ∧
    canChildConsentToOnlineService 12 = false ∧
    mayImposeGDPRAdminFine .stateOrMunicipalAuthority = false ∧
    mayImposeGDPRAdminFine .privateCompanyOrOrg = true := by
  decide

/-! ## Case 16: Marital *Ositus* & Surviving Spouse Privilege (AL 103 §) + Working Time & Holidays -/

/-- - Divorce *ositus* (Spouse A 400k €, Spouse B 200k €) → A pays 100k € *tasinko*, both end at 300k €!
    - Same estates upon B's death → AL 103 § 2 mom. surviving spouse privilege → A pays 0 € *tasinko*!
    - 12-hour weekday shift at 20 €/h: 8×20 + 2×30 + 2×40 = 160 + 60 + 80 = 300 € (TAL 20 §);
      5 holiday months with ≥ 1 yr tenure → `⌈12.5⌉ = 13` weekdays (VLL 5 § 3 mom.)! -/
theorem case16_ositus_overtime_and_holidays :
    let divRes := computeOsitus (euros 400000) (euros 200000) .divorce false
    let deathRes := computeOsitus (euros 400000) (euros 200000) .deathOfSpouseB_SpouseASurvives false
    divRes.tasinkoFromAToB = euros 100000 ∧
    divRes.finalNetA = euros 300000 ∧
    deathRes.tasinkoFromAToB = 0 ∧
    dailyWageWithOvertimeCents (euros 20) 12 false = euros 300 ∧
    accruedHolidayWeekdays 5 true = 13 := by
  decide

/-! ## Case 17: 2026 Finnish VAT (AVL 84–85 § L 1358/2025) + Procurement & Competition Law -/

/-- - 2026 restaurant meal 200 € net at 13.5% reduced VAT (L 1358/2025) → 227.00 € gross;
      consulting invoice 1,000 € net at 25.5% standard VAT → 1,255.00 € gross!
    - Municipal IT procurement of 85,000 € (ex-VAT) ≥ 60,000 € national threshold → Hankintalaki applies!
    - Merger of 90 M€ + 25 M€ Finnish-turnover firms → combined 115 M€ > 100 M€, both > 10 M€ → KKV filing! -/
theorem case17_vat2026_procurement_and_competition :
    grossFromNetCents (euros 200) .reduced13_5 = euros 227 ∧
    grossFromNetCents (euros 1000) .standard25_5 = euros 1255 ∧
    requiresPublicTendering .goodsOrServices (euros 85000) = true ∧
    requiresKKVMergerNotification { party1FinlandMEur := 90, party2FinlandMEur := 25 } = true ∧
    isDominantInFinnishGroceryMarket 3500 = true := by
  decide

/-! ## Case 18: Wage Garnishment (Ulosottokaari 4:49 §) & Freedom of Information (Julkisuuslaki) -/

/-- - Debtor with 3,000 € net monthly wage and 1,000 € protected portion (`2*1000 < 3000 ≤ 4*1000`) →
      statutory garnishment = `1/3` = 1,000 € (leaves 2,000 € ≥ 1,000 € protected!).
    - Debtor with 1,600 € net wage (`1000 < 1600 ≤ 2000`) → `2/3 * 600` = 400 € (leaves 1,200 €!).
    - Ordinary JulkL 14 § document request received 1.10.2026 → 2-week deadline = 15.10.2026;
      1999 general secret official document expires in 2024 (25 yrs, JulkL 31 §) → public in 2026! -/
theorem case18_enforcement_and_openness :
    maxGarnishableWageCents (euros 3000) (euros 1000) = euros 1000 ∧
    maxGarnishableWageCents (euros 1600) (euros 1000) = euros 400 ∧
    documentRequestDeadline { year := 2026, month := 10, day := 1 } false =
      { year := 2026, month := 10, day := 15 } ∧
    isSecrecyExpired .generalOfficial 1999 2026 = true := by
  decide

/-! ## Case 19: Judicial Appeals (OK 25 & 30 luku, HOL 13 §) & Audit / Enterprise Size (KPL, TTL) -/

/-- - District Court judgment 1.10.2026: dissatisfaction notice on 7.10.2026 + appeal brief on
      2.11.2026 (Mon after Sat 31.10!) is ADMISSIBLE (OK 25:5, 25:12).
    - Finnish startup with 150k € balance sheet, 350k € turnover, 5 staff in both 2025 & 2026:
      exceeds all 3 TTL 2:2 § audit thresholds (audit REQUIRED!) yet remains a KPL 1:4 b § micro-enterprise! -/
theorem case19_appeals_and_audit_thresholds :
    let yr : FinancialYearMetrics :=
      { balanceSheetTotalEuros := 150000, turnoverEuros := 350000, avgEmployees := 5 }
    isDistrictCourtAppealAdmissible
      { year := 2026, month := 10, day := 1 }
      (some { year := 2026, month := 10, day := 7 })
      { year := 2026, month := 11, day := 2 } = true ∧
    isExemptFromStatutoryAudit yr yr = false ∧
    classifyEnterpriseSize yr yr = .micro ∧
    isAssociationFoundingValid true [16, 22, 30] = true ∧
    passesAssociationThreeFourths 75 25 = true := by
  decide

/-! ## Case 20: Patents & Trade Secrets (PatL 1–2, 40 § & Liikesalaisuuslaki 2–3 §) -/

/-- - Technical battery invention filed 10.3.2015 expires 10.3.2035 (PatL 40 §); pure software *as such*
      is not patentable (1 § 2 mom.).
    - Reverse engineering a commercially sold public device (without contractual bar) is lawful under
      Liikesalaisuuslaki 3 § 4 mom., whereas copying confidential files without permission is unlawful! -/
theorem case20_patents_and_trade_secrets :
    let ts : TradeSecretQualifiers := {
      notGenerallyKnownOrAccessible := true
      hasCommercialValueBecauseSecret := true
      reasonableProtectiveStepsTaken := true
    }
    maxPatentExpiryDate { year := 2015, month := 3, day := 10 } =
      { year := 2035, month := 3, day := 10 } ∧
    isTradeSecretAcquisitionLawful ts .reverseEngineeringPublicProduct = true ∧
    isTradeSecretAcquisitionLawful ts .theftOrUnauthorizedCopying = false := by
  decide

/-! ## Case 21: 2026 Citizenship Reform (KansL 13 & 22 §) & Speeding Escalation (TLL 165 §) -/

/-- - Applicant with 6 years residence, no Finnish spouse, no 18 a § strong ties → NOT eligible under
      2026 KansL 13 § (requires 8 years!), whereas spouse of Finnish citizen cohabiting 4 years IS eligible (5 yrs)!
    - Driving 74 km/h in a 60 km/h zone (+14 km/h) → 170 € traffic fee (TLL 165 § 1 mom.);
      driving 85 km/h in a 60 km/h zone (+25 km/h) → escalates to criminal day-fines! -/
theorem case21_citizenship_2026_and_road_traffic :
    let baseApp : NaturalizationApplication := {
      ageYears := 30, uninterruptedResidenceYears := 6,
      integritySatisfied := true, paymentObligationsFulfilled := true,
      livelihoodSecured := true, languageSkillSatisfied := true
    }
    isEligibleForNaturalization baseApp = false ∧
    isEligibleForNaturalization { baseApp with finnishSpouseCohabitationYears := 4 } = true ∧
    evaluateMotorVehicleSpeeding 60 14 = .adminTrafficFeeEuros 170 ∧
    evaluateMotorVehicleSpeeding 100 14 = .adminTrafficFeeEuros 140 ∧
    evaluateMotorVehicleSpeeding 60 25 = .criminalDayFinesRequired := by
  decide

/-! ## Case 22: 2026 Inheritance & Gift Tax (PerVL 14, 19 a §) & Transfer Tax (VSVL 6, 20 §) -/

/-- - 2026 Class I inheritance of 100,000 € → `2,800 + 40,000 * 13% = 8,000 €`;
      29,000 € inheritance → 0 € (below 2026 30,000 € threshold!); 7,000 € gift → 0 € (< 7,500 €)!
    - Buying a housing-company apartment (200k € cash + 100k € company loan = 300k € debt-free):
      1.5% transfer tax on full 300k € = 4,500 € (VSVL 20 § 3 mom.); 300k € real estate = 9,000 € (3%)! -/
theorem case22_inheritance_gift_and_transfer_tax_2026 :
    inheritanceTax2026Euros .classI 100000 = 8000 ∧
    inheritanceTax2026Euros .classI 29000 = 0 ∧
    giftTax2026Euros .classI 7000 = 0 ∧
    transferTaxCents .housingCompanyShares (euros 200000) (euros 100000) = euros 4500 ∧
    transferTaxCents .realEstate (euros 300000) = euros 9000 := by
  decide

/-! ## Case 23: Used Apartment 2-Yr Cutoff (AsKL), Unauthorized Card Payment (MPL) & Debt Adjustment -/

/-- - Used apartment bought from private seller on 1.6.2024: defect noticed 15.6.2026 (> 2 yrs) is barred
      under AsKL 6:14 § 2 mom., whereas same sale by a real-estate dealer is NOT barred!
    - Unauthorized 4,000 € card charge with ordinary negligence → consumer pays at most 50 € (MPL 62 §)!
    - Standard debt adjustment without home retention = 3 years (VJL 30 §)! -/
theorem case23_housing_payment_and_debt_adjustment :
    mayInvokeUsedHousingDefect { year := 2024, month := 6, day := 1 }
      { year := 2026, month := 6, day := 15 } true false false = false ∧
    mayInvokeUsedHousingDefect { year := 2024, month := 6, day := 1 }
      { year := 2026, month := 6, day := 15 } true true false = true ∧
    consumerUnauthorizedLiabilityCents (euros 4000) .ordinaryNegligence false = euros 50 ∧
    debtAdjustmentProgramYears false = 3 := by
  decide

/-! ## Case 24: Municipal Council & Review (KuntaL), Equality (Tasa-arvolaki) & Detention (PKL) -/

/-- - Helsinki (pop ~680,000 > 500,000) minimum council size = 79 (odd!, KuntaL 16 §);
      municipal review deadline from 1.10.2026 = 15.10.2026 (+14 days, KuntaL 138 §).
    - Gender-discrimination award of 5,000 € satisfies Tasa-arvolaki 11 § bounds (3,240..16,210 €).
    - Remand hearing at 95 hours is timely, at 97 hours violates PKL 3:5 § (96h hard ceiling)! -/
theorem case24_municipality_equality_and_detention :
    minMunicipalCouncilSize 680000 = 79 ∧
    municipalReviewDeadline { year := 2026, month := 10, day := 1 } =
      { year := 2026, month := 10, day := 15 } ∧
    isWithinEqualityCompensationBounds 5000 true = true ∧
    isRemandHearingTimely 95 = true ∧
    isRemandHearingTimely 97 = false := by
  decide

/-! ## Case 25: Corporate Restructuring, Guardianship & Foundations (YSL-san, HolhTL, Säätiölaki) -/

/-- - Restructuring class vote: 4 of 6 creditors holding 700k € of 1M € approve → passes (YSL-san 52 §);
      2 of 6 creditors holding 700k € fails headcount!
    - 16-year-old buying a 1,500 € laptop from own summer-job wages binds (HolhTL 25 §), whereas
      guardian selling ward's real estate requires DVV permit (34 §).
    - Foundation with 50,000 € capital and useful non-insider purpose is lawful (Säätiölaki 1:2–3 §)! -/
theorem case25_restructuring_guardianship_and_foundations :
    let vPass : CreditorClassVote := {
      creditorsFor := 4, creditorsAgainst := 2
      claimsForCents := euros 700000, claimsAgainstCents := euros 300000
    }
    let vFail : CreditorClassVote := {
      creditorsFor := 2, creditorsAgainst := 4
      claimsForCents := euros 700000, claimsAgainstCents := euros 300000
    }
    vPass.approves = true ∧
    vFail.approves = false ∧
    isWardContractBinding { isLegallyIncompetentOrMinor := true, usesOwnWorkEarningsOrAllowance := true } = true ∧
    isFoundationFoundingLawful { hasUsefulPurpose := true, foundationalCapitalCents := euros 50000 } = true := by
  decide

/-! ## Case 26: 2025/2026 Building Act Permit Thresholds (RakL 42 §) & Environmental Permits (YSL 27 §) -/

/-- - 25 m² (80 m³) courtyard sauna is permit-free under RakL 42 §, whereas a 30 m² outbuilding,
      a 50 m² carport canopy, or any 20 m² residential cabin REQUIRES a building permit! -/
theorem case26_building_act_and_environment :
    requiresBuildingPermit (.nonResidentialBuilding 25 80) false = false ∧
    requiresBuildingPermit (.nonResidentialBuilding 30 80) false = true ∧
    requiresBuildingPermit (.canopy 45) false = false ∧
    requiresBuildingPermit (.canopy 50) false = true ∧
    requiresBuildingPermit .residentialBuilding false = true := by
  decide

/-! ## Case 27: Patient Advance Directive (PotL 8 §), Free Education (OVL), Kela Leave (SVL) & Telecom (SVPL) -/

/-- - Binding advance directive (*hoitotahto*) bars treatment even in emergency (PotL 8 § 2 mom.).
    - 17-year-old without upper secondary degree is under compulsory AND free education (OVL 2, 16 §).
    - Parents of twins receive 404 parental allowance weekdays (SVL 9:6 §); max 63 transferable (9:7 §).
    - 18-month consumer mobile contract is unlawful (> 12-month cap, SVPL 109 §)! -/
theorem case27_health_education_kela_and_telecom :
    isMedicalTreatmentLawful .unconsciousWithPriorRefusalDirective true = false ∧
    isUnderCompulsoryEducation true 17 17 false = true ∧
    isEntitledToFreeUpperSecondary 19 false = true ∧
    totalParentalAllowanceWeekdays 2 = 404 ∧
    isParentalDayTransferValid 63 = true ∧
    isConsumerTelecomTermLawful true 18 = false := by
  decide

/-! ## Case 28: 2026 Product Liability (TuoteVL), Trademarks (TMerkkiL) & Securities/AML -/

/-- - Personal data corruption by defective software is compensable (TuoteVL 8 §, 2026 reform).
    - Trademark filed 1.4.2026 expires 1.4.2036 (TMerkkiL 30 §); 5 yrs continuous non-use allows revocation.
    - 25.0% stake is NOT an AML beneficial owner (ResL 1:5 § requires > 25%), whereas crossing 30%
      in a listed company triggers BOTH flagging (AML-sec 9:5 §) AND a mandatory takeover bid (11:19 §)! -/
theorem case28_product_trademark_aml_and_securities :
    isCompensableUnderProductLiability .personalDataDestructionOrCorruption = true ∧
    trademarkExpiryDate { year := 2026, month := 4, day := 1 } =
      { year := 2036, month := 4, day := 1 } ∧
    isBeneficialOwner 2500 2500 false = false ∧
    triggersFlaggingNotification 295 305 1000 = true ∧
    triggersMandatoryTakeoverBid 295 305 1000 = true := by
  decide

/-! ## Case 29: Tax Appeal (VML 64 §), 2026 Alcohol Reform (AlkL) & Child Maintenance (ElatL) -/

/-- - 2026 tax year adjustment claim deadline = 31.12.2029 (VML 64 §).
    - 7.5% fermented cider allowed in grocery stores, 7.5% distilled long drink restricted to Alko (AlkL 17 §);
      2.5% beverage exempt from 21:00 curfew (42 § 3 mom.).
    - 19-year-old university student may qualify for reasonable education support (ElatL 3 § 2 mom.)! -/
theorem case29_tax_procedure_alcohol_and_child_maintenance :
    taxAdjustmentDeadline 2026 = { year := 2029, month := 12, day := 31 } ∧
    maySellInGroceryStore .fermented 75 = true ∧
    maySellInGroceryStore .distilledOrOther 75 = false ∧
    isAlcoholRetailHourAllowed 25 23 = true ∧
    childMaintenanceStatus 19 true = .educationSupportIfReasonable := by
  decide

/-! ## Case 30: 2026 Reserve Age 65 (AsevelvL 2 §) & Parliamentary D'Hondt Election (VaaliL 89 §) -/

/-- - 64-year-old male Finnish citizen remains in reserve under 2026 AsevelvL 2 § (limit raised to 65!).
    - Vaalilaki 89 § D'Hondt allocation in a 5-seat district (Party 1: 50k, Party 2: 35k, Party 3: 15k)
      awards exact seats: Party 1 = 3, Party 2 = 2, Party 3 = 0 (sum = 5)! -/
theorem case30_conscription_2026_and_dhondt_election :
    let seats := allocateDHondtSeats
      [{ partyId := 1, totalVotes := 50000 },
       { partyId := 2, totalVotes := 35000 },
       { partyId := 3, totalVotes := 15000 }] 5
    isLiableForMilitaryService2026 true 64 = true ∧
    serviceDurationDays .officerOrNCOOrTech = 347 ∧
    seatsWonBy seats 1 = 3 ∧
    seatsWonBy seats 2 = 2 ∧
    seatsWonBy seats 3 = 0 := by
  decide

/-! ## Case 31: 2026 Co-operation Act (YTL 2, 23 §), Workplace Safety (TTurvL 23 §), Unemployment (TTL-unemp) & TyEL -/

/-- - 45-employee firm falls in the 2026 YTL light regime (20–49); negotiating 12 layoffs requires
      21 days (3 weeks), whereas a ≤ 90-day lay-off requires 7 days; unremoved serious danger
      entitles employee to refrain from work (TTurvL 23 §).
    - Earnings-related allowance of 100 €/day (floor 37.21 €/day) drops to 80 €/day on day 41 and
      75 €/day on day 171 (TTL-unemp 6:3 a §); 40,000 €/yr salary at age 35 accrues 600 €/yr TyEL pension! -/
theorem case31_cooperation_safety_unemployment_and_tyel :
    cooperationScopeTier 45 = .lightRegime20To49 ∧
    minChangeNegotiationDays2026 12 false = 21 ∧
    minChangeNegotiationDays2026 12 true = 7 ∧
    mayLawfullyRefrainFromWork true false = true ∧
    staggeredDailyAllowanceCents (euros 100) 3721 41 = euros 80 ∧
    staggeredDailyAllowanceCents (euros 100) 3721 171 = euros 75 ∧
    annualTyELAccrualCents 35 (euros 40000) = euros 600 := by
  decide

/-! ## Case 32: 2026 6-Year Permanent Residence (UlkL 56 a, 58 §) & Assembly Act (KokL 7, 14 §) -/

/-- - 32-year-old with 5 years residence fails 2026 UlkL 56 a § (6 years needed!), whereas 6 years +
      satisfactory Finnish + 2 years work qualifies; 24-month absence abroad triggers revocation (58 §).
    - Peaceful outdoor demonstration with 2h notice is STILL lawful under KokL 7 §! -/
theorem case32_aliens_2026_and_assembly :
    isEligibleForPermanentResidence2026 {
      continuousResidenceYears := 5, ageYears := 32,
      satisfactoryLanguageSkill := true, workHistoryYears := 3
    } = false ∧
    isEligibleForPermanentResidence2026 {
      continuousResidenceYears := 6, ageYears := 32,
      satisfactoryLanguageSkill := true, workHistoryYears := 2
    } = true ∧
    triggersAbsenceRevocation 24 = true ∧
    isDemonstrationNoticeValid 2 false = true ∧
    isPublicEventNoticeTimely 5 false = true := by
  decide

/-! ## Case 33: Motor Liability Cap (LVL 38 §), Animal Welfare (EHL 21 §), Fishing Fee (KalL 79 §) & eID -/

/-- - 7,000,000 € motor property claim is capped at 5,000,000 € (LVL 38 §), whereas a 7,000,000 €
      personal injury claim is paid in FULL (uncapped!).
    - 35-year-old lure fisher owes the fisheries fee (KalL 79 §), while ice fishing and age 70 are FREE!
    - Permanent bird/mammal housing without continuous water violates EHL 21 §; BankID (PIN + mobile app)
      satisfies strong electronic identification (Tunnistuslaki)! -/
theorem case33_motor_insurance_welfare_fishing_and_eid :
    motorInsurancePayoutCents false (euros 7000000) = euros 5000000 ∧
    motorInsurancePayoutCents true (euros 7000000) = euros 7000000 ∧
    requiresFisheriesManagementFee 35 .lureOrOtherFishing = true ∧
    requiresFisheriesManagementFee 35 .iceFishing = false ∧
    requiresFisheriesManagementFee 70 .lureOrOtherFishing = false ∧
    compliesWithContinuousWaterRule true false false = false ∧
    meetsStrongAuthFactorRequirement { hasKnowledgeFactor := true, hasPossessionFactor := true } = true := by
  decide

/-! ## Case 34: Criminal Procedure (ROL 5:13, 8:11 §), Pre-Trial Holding (ETL 6:5 §) & Police Act (PolL 2:10 §) -/

/-- - Detained defendant hearing ceiling = 14 days (without oral prep); 15-month prison sentence CANNOT
      be imposed in absentia under 2026 ROL 8:11 § (max 12 months!).
    - Witness holding max = 6h, ordinary suspect = 12h (ETL 6:5 §); police preventive detention at 25h
      is unlawful (PolL 2:10 §)! -/
theorem case34_criminal_procedure_pretrial_and_police :
    detainedMainHearingMaxDays false = 14 ∧
    isInAbsentiaSentencePermitted 12 (euros 10000) = true ∧
    isInAbsentiaSentencePermitted 15 (euros 0) = false ∧
    maxInvestigationHoldingHours .nonSuspect = 6 ∧
    maxInvestigationHoldingHours .suspectOrdinary = 12 ∧
    isPolicePreventiveDetentionLawful true 25 = false := by
  decide

/-! ## Case 35: Child Welfare (LSL 38, 75 §), Social Aid (TTTL 10 §), Housing Allowance (2026) & KEL 20 § -/

/-- - Extended emergency placement max = 60 days; 23-year-old is past mandatory after-care (LSL 75 §, 2026).
    - 50% TTTL 10 § reduction is overridden to 0% if it endangers indispensable subsistence!
    - Single adult earning 1,033 €/mo (`thresh = 555+78 = 633 €`, `ded = 200 €`) with 500 € rent (cap 492 €)
      and 5,000 € assets gets `70% * (492 - 200) = 204 €/mo`, whereas 50,000 € assets → 0 €!
    - KEL 20 §: 8,000 €/yr national pension with 2,536 €/yr TyEL pension → `8000 - (2536-536)/2 = 7,000 €/yr`! -/
theorem case35_child_welfare_social_aid_housing_and_kel :
    maxEmergencyPlacementDays true = 60 ∧
    isEntitledToMandatoryAfterCare 23 1 = false ∧
    effectiveBasicAmountCents (euros 500) .refusalPrimaryBenefit50 true = euros 500 ∧
    monthlyHousingAllowanceEuros 500 492 1033 5000 1 0 = 204 ∧
    monthlyHousingAllowanceEuros 500 492 1033 50000 1 0 = 0 ∧
    effectiveNationalPensionEurosYr 8000 2536 = 7000 := by
  decide

/-! ## Case 36: Forestry (Metsälaki 8, 14 §) & Nature Conservation (Luonnonsuojelulaki 35, 70 §) -/

/-- - Household firewood logging in a 10 § special habitat STILL requires a forest use declaration;
      filing 9 days before logging is untimely (< 10 days), 14 days is timely!
    - Sapling stand at 60 cm height (uniform, unthreatened) fulfills Metsälaki 8 § regeneration.
    - Cumulative significant impact triggers mandatory Natura 2000 assessment (LSL-luonto 35 §)! -/
theorem case36_forestry_and_nature_conservation :
    requiresForestUseDeclaration true true = true ∧
    isForestDeclarationTimely 9 false = false ∧
    isForestDeclarationTimely 14 false = true ∧
    isRegenerationFulfilled 60 true true = true ∧
    requiresNatura2000Assessment false true = true := by
  decide

/-! ## Case 37: Tobacco Act (53, 74 §), Firearms Act (45 §) & 5-Year Final Tax Limitation (VerotäytL 20 §) -/

/-- - Smoking on a public beach in June (month 6) is prohibited (Tupakkalaki 74 §); age 17 barred from nicotine.
    - 20-year-old with 18 mo club hobby + 12 mo armed service (`18+6=24 mo`) qualifies for sport handgun (Ampuma-aselaki 45 §)!
    - 2026 tax claim expires absolutely on 31.12.2031 and is barred on 1.1.2032 (VerotäytL 20 §)! -/
theorem case37_tobacco_firearms_and_tax_enforcement :
    mayPurchaseTobaccoOrNicotine 17 = false ∧
    isSmokingProhibited (.publicBeach 6) = true ∧
    meetsFirearmAgeAndHobbyRules .sportHandgun 20 18 12 true = true ∧
    taxFinalLimitationDate 2026 = { year := 2031, month := 12, day := 31 } ∧
    isPublicTaxClaimEnforceable 2026 { year := 2032, month := 1, day := 1 } false = false := by
  decide

/-! ## Case 38: Road Haulage (TKSL 32 §), Maritime Cargo (Merilaki 13:30 §) & Aviation Strict Liability (136 §) -/

/-- - 100 kg lost domestic freight worth 5,000 € is capped at `100 × 20 € = 2,000 €` (TKSL 32 §),
      unless gross negligence pierces the cap to 5,000 €!
    - 1 heavy 500 kg container at sea: Hague-Visby cap = `max(667, 1000) = 1,000 SDR` (Merilaki 13:30 §)!
    - Aircraft operator is strictly liable for third-party ground damage, while a registered lessor is exempt! -/
theorem case38_road_maritime_and_aviation_liability :
    domesticRoadCarrierLiabilityCents (euros 5000) 100 false = euros 2000 ∧
    domesticRoadCarrierLiabilityCents (euros 5000) 100 true = euros 5000 ∧
    maritimeCargoCapSDR 1 500 = 1000 ∧
    isStrictlyLiableForAviationGroundDamage true false true = true ∧
    isStrictlyLiableForAviationGroundDamage true true true = false := by
  decide

/-! ## Case 39: Quarantine (Tartuntatautilaki 60/63 §), 2026 Smoke Alarms (Pelastuslaki 17 §) & Generic Drugs (57 b §) -/

/-- - Quarantine max = 1 mo, isolation max = 2 mo; FMI wildfire warning bars open fire even on own land!
    - Under 2026 Pelastuslaki 17 §, apartment smoke-alarm maintenance belongs to the building owner!
    - Prescribed drug at 12.60 € vs cheapest interchangeable at 12.00 € (> 0.50 € corridor) → substitution REQUIRED! -/
theorem case39_health_rescue_2026_and_medicines :
    maxInitialDiseaseOrderMonths .quarantine = 1 ∧
    maxInitialDiseaseOrderMonths .isolation = 2 ∧
    isOpenFireLawful true false true = false ∧
    smokeAlarmMaintenanceParty false = .buildingOwner ∧
    requiresPharmacyGenericSubstitution 1260 1200 false = true ∧
    requiresPharmacyGenericSubstitution 1250 1200 false = false := by
  decide

/-! ## Case 40: 2026 Student Income Limit (Opintotukilaki 17 §), ECEC Right (540/2018) & University Study Time -/

/-- - 9 aided study months in 2026 → exact 18,720 € annual free income; cancelling 1 month → 20,800 € (+2,080 €)!
    - 10-month-old child not receiving full parental allowance has subjective right to municipal ECEC (12 §)!
    - Combined Bachelor + Master track grants 7 years statutory right to study (Yliopistolaki 40–41 §)! -/
theorem case40_student_aid_ecec_and_universities :
    studentAnnualFreeIncomeEuros2026 9 = 18720 ∧
    studentAnnualFreeIncomeEuros2026 8 = 20800 ∧
    maxHigherEdAidMonths 360 = 57 ∧
    hasSubjectiveRightToECEC 10 false false = true ∧
    statutoryMaxStudyYears .combinedBachelorMaster = 7 := by
  decide

/-! ## Case 41: Mortgage LTV Cap (LLL 15:11 §), Electricity Outage Compensation (SML 100 §) & Gambling (Arpajaislaki) -/

/-- - First-home buyer buying a 300,000 € apartment (0 pp tightening) may borrow up to 95% = 285,000 €;
      non-first-home buyer with 5 pp FIN-FSA tightening (85%) may borrow up to 255,000 € (LLL 15:11 §)!
    - 80-hour power outage (72–119h = 100% tier) with 600 €/yr network fee → 600 € automatic compensation;
      300-hour outage (200% tier) with 1,500 €/yr network fee → capped at 2,000 € (SML 100 §)!
    - Unidentified adult cannot gamble legally under Arpajaislaki 14 §! -/
theorem case41_mortgage_ltv_outage_and_gambling :
    maxLawfulHousingLoanCents (euros 300000) true 0 = euros 285000 ∧
    maxLawfulHousingLoanCents (euros 300000) false 5 = euros 255000 ∧
    electricityOutageCompensationCents (euros 600) 80 = euros 600 ∧
    electricityOutageCompensationCents (euros 1500) 300 = euros 2000 ∧
    mayPlayGamblingGame 25 false = false := by
  decide

/-! ## Case 42: Adoption (AdoptioL), Names (NimiL), Cohabitation (AvopL) & Continuing Power of Attorney -/

theorem case42_family_adoption_names_cohabitation_and_poa :
    isStandardMinorAdoptionEligible 35 12 false = false ∧
    isStandardMinorAdoptionEligible 35 12 true = true ∧
    isForenameCountValid 4 = true ∧
    qualifiesUnderCohabitationAct true 5 false = true ∧
    isContinuingPowerOfAttorneyFormallyValid 40 true true 2 = true ∧
    mustAscertainChildViews 12 false = true := by
  decide

/-! ## Case 43: Passports (PassiL), Driving Licences (AjokorttiL), Guards (1085/2015) & Maritime SAR -/

theorem case43_passports_licences_guards_and_sar :
    passportExpiryDate { year := 2026, month := 5, day := 10 } = { year := 2031, month := 5, day := 10 } ∧
    minDrivingLicenceAge .B = 18 ∧
    minDrivingLicenceAge .A true = 20 ∧
    meetsSecurityGuardAgeRange 25 = true ∧
    meetsSecurityGuardAgeRange 68 = false ∧
    hasMaritimeRescueDuty true false = true := by
  decide

/-! ## Case 44: Land Use (AlueidenkäyttöL), Water (VesiL), Mining (KaivosL), Hunting (MetsästysL) & Waste -/

theorem case44_land_water_mining_hunting_and_waste :
    mayBuildInShorelineZone false false = false ∧
    requiresWaterActPermit true true = true ∧
    isSurfaceProspectingPermitted .residentialOrWork 140 = false ∧
    isHuntingShotLawfulNearBuilding 150 false = true ∧
    WasteTreatmentTier.preferredOver .recycling .energyRecovery = true := by
  decide

/-! ## Case 45: Collective Bargaining (TESL 9 §), Workers' Comp (TyTAL 3 §), Young Workers & Workplace Privacy -/

theorem case45_collective_workers_comp_youth_and_privacy :
    isWithinIndustrialPeaceFineBounds 150000 = true ∧
    requiresWorkersCompInsurance false (euros 1500) = true ∧
    mayEmployYoungWorker 14 false true = true ∧
    capCivilServantNoticeMonths 12 = 6 ∧
    isWorkplaceDataProcessingLawful false true = false := by
  decide

/-! ## Case 46: Real Estate Tax (KiintVL 12 §), EV Tax (AutoVL 10 §), Diesel Tax, EU Excise & Prepayment Register -/

theorem case46_property_auto_vehicle_excise_and_prepayment :
    isLawfulPermanentResidenceTaxRateBps 50 = true ∧
    qualifiesAsPermanentResidentialBuilding 60 100 = true ∧
    isZeroEmissionCarTaxExempt 0 = true ∧
    dieselDailyDrivingPowerTaxTenthsCent false 1850 = 1045 ∧
    isExciseFreeEUTravellerImport true true false = false ∧
    mustWithholdOnWorkCompensation true = false := by
  decide

/-! ## Case 47: Trade Register Late Fee (KRL 25 §), Business Names, FIN-FSA, Food Act & Healthcare Cap -/

theorem case47_trade_register_fiva_food_and_client_fees :
    tradeRegisterLateFilingFeeEuros 3 false = 300 ∧
    tradeRegisterLateFilingFeeEuros 3 true = 600 ∧
    isBusinessNameRevocableForNonUse 5 false = true ∧
    maxFivaProfitBasedPenaltyCents (euros 500000) = euros 1000000 ∧
    isFoodBusinessRegistrationTimely 28 = true ∧
    effectiveHealthcareClientFeeCents 40 (euros 670) (euros 683) (euros 45) = euros 13 := by
  decide

/-! ## Case 48: Education Transport, Lukio, Language Hysteresis, Free Library & Media Reply -/

theorem case48_education_language_library_and_media :
    isEntitledToFreeSchoolTransport 5200 = true ∧
    isBilingualMunicipality true 700 10000 = true ∧
    isBilingualMunicipality false 700 10000 = false ∧
    mayChargeLibraryFee .ownCollectionLoanOrReservation = false ∧
    mustPublishFreeReply true true = true := by
  decide

/-! ## Case 49: Commercial Agents, Ky Silent Partner Cap, Unfair Business, Consumer Board & Netting -/

theorem case49_commercial_agent_partnership_and_collateral :
    commercialAgentNoticeMonths 4 = 4 ∧
    commercialAgentNoticeMonths 9 = 6 ∧
    partnerMaxDebtLiabilityCents .silentPartner (euros 500000) (euros 10000) = euros 10000 ∧
    violatesUnfairBusinessPracticesAct true true = true ∧
    statutoryConsumerBoardProperties.isEnforceableJudgment = false ∧
    isCloseOutNettingProtectedInInsolvency true = true := by
  decide

/-! ## Case 50: Investor Compensation (20k €), Deposit Guarantee (100k €), UCITS 10%/20% & Solvency II -/

theorem case50_financial_guarantees_ucits_and_solvency :
    investorCompensationPayoutCents (euros 30000) false = euros 20000 ∧
    investorCompensationPayoutCents (euros 10000) false = euros 9000 ∧
    depositGuaranteePayoutCents (euros 150000) = euros 100000 ∧
    meetsUCITSSingleCounterpartyLimits (euros 100000) (euros 200000) (euros 1000000) = true ∧
    meetsSolvencyCapitalRequirement (euros 1200000) (euros 1000000) = true := by
  decide

/-! ## Case 51: E-Service (3d), Accessibility (14d), Technical API, EIA & Wellbeing County Council -/

theorem case51_digital_admin_eia_and_wellbeing_counties :
    ordinaryElectronicServiceDate { year := 2026, month := 10, day := 1 } =
      { year := 2026, month := 10, day := 4 } ∧
    accessibilityFeedbackDeadline { year := 2026, month := 10, day := 1 } =
      { year := 2026, month := 10, day := 15 } ∧
    requiresInterAgencyTechnicalAPI true true = true ∧
    requiresEnvironmentalImpactAssessment true false = true ∧
    minWellbeingCountyCouncilSize 450000 = 79 := by
  decide

/-! ## Case 52: Guarantee Pension Floor, Child Benefit Progression & 0.60 Elderly Care Staffing -/

theorem case52_guarantee_pension_child_benefit_and_sote :
    monthlyGuaranteePensionCents (euros 986) (euros 700) = euros 286 ∧
    totalMonthlyChildBenefitCents 2 true = 34632 ∧
    meetsElderlyCareStaffingRatio 12 20 = true ∧
    meetsElderlyCareStaffingRatio 11 20 = false ∧
    mayUsePersonalAssistanceEmployerModel true true true = true := by
  decide

/-! ## Case 53: Prison Solitary (10d), Restraining Orders (3/6/12m), Crime Damage (200 €) & Delay Remedy -/

theorem case53_prison_restraining_crime_damage_and_delay :
    maxPrisonDisciplineDays .solitaryConfinement = 10 ∧
    maxRestrainingOrderMonths .insideFamilyHome = 3 ∧
    maxRestrainingOrderMonths .electronicallyMonitored = 6 ∧
    crimeDamagePainSufferingNetCents (euros 1200) = euros 1000 ∧
    isNarcoticsActivityLawful false = false ∧
    trialDelayCompensationEuros 3 true = 6500 := by
  decide

/-! ## Case 54: Package Travel (901/2017), Real Estate Brokerage (1074–1075/2000), Pawnshops & Hospitality -/

theorem case54_package_travel_brokerage_pawn_and_hospitality :
    organiserMinCancellationNoticeHours 10 = 480 ∧
    packageTravelRefundDeadline { year := 2026, month := 7, day := 1 } =
      { year := 2026, month := 7, day := 15 } ∧
    meetsBrokerageQualificationRatio 3 6 = true ∧
    isBrokerageAssignmentTermLawful 4 = true ∧
    isPawnSurplusClaimTimely 365 = true ∧
    mayRefuseHospitalityEntry true false = true := by
  decide

/-! ## Case 55: Boating (VesiliikenneL), Rail Safety, 3-Day Post (PostiL 17 §) & Highway 20m Zone -/

theorem case55_transport_boating_rail_postal_and_highways :
    mayOperateRegisteredMotorboat 15 = true ∧
    compliesWithBoatLifeJacketRule 4 5 = false ∧
    mayOperateOnRailNetwork true false = true ∧
    meetsUniversalPostalDeliveryFrequency 3 = true ∧
    isWithinStandardHighwayProtectionZone 15 = true ∧
    isTaxiDriverQualified true = true := by
  decide

/-! ## Case 56: AIFM 100M/500M Threshold, Crowdfunding 5M €, MiCA Crypto, Gas & Enterprise Mortgage -/

theorem case56_aifm_crowdfunding_mica_gas_and_floating_charge :
    requiresFullAIFMAuthorization 200 false true = false ∧
    requiresFullAIFMAuthorization 200 true true = true ∧
    isWithinECSPRCrowdfundingCap (euros 5000000) = true ∧
    isCASPAncillaryBusinessLawful true false = true ∧
    isCoveredByEnterpriseMortgage .machineryOrInventory = true ∧
    mustNegotiateGasStorageAccess true = true := by
  decide

/-! ## Case 57: 50% Enterprise Mortgage Priority (MJL 5 §), 2026 Court Fees (610 €), Legal Aid & Class Actions -/

theorem case57_priority_legal_aid_mediation_class_action_and_fees :
    enterpriseMortgagePriorityPayoutCents (euros 800000) (euros 1000000) = euros 500000 ∧
    statutoryCourtFee2026Euros .supremeCourtKKO2026 = 610 ∧
    statutoryCourtFee2026Euros .individualSocialOrHealthAppeal = 0 ∧
    isJurisdictionallyEligibleForLegalAid false true = true ∧
    mayCommenceCourtMediation true true = true ∧
    hasClassActionStanding true = true := by
  decide

/-! ## Case 58: YEL Cohort Ages, 2026 Primary Care 3-Mo Guarantee, Mental Health & ECEC Sibling Fees -/

theorem case58_yel_healthcare_mental_health_ecec_fees_and_home_care :
    yelUpperAgeLimit 1965 = 70 ∧
    meetsPrimaryCareGuarantee2026 90 = true ∧
    meetsInvoluntaryPsychiatricCommitmentCriteria true true false = false ∧
    isPsychiatricObservationStatementTimely 4 = true ∧
    ececSiblingFeeEuros 290 2 = 116 ∧
    isEligibleForChildHomeCareAllowance 2 true false = true := by
  decide

/-! ## Case 59: IP Terms (10/15/25/30 yrs), Citizens' Initiative (50k / 6 mo) & 2026 Police 40 Day-Fines -/

theorem case59_ip_terms_citizens_initiative_and_summary_fines :
    maxUtilityModelYears = 10 ∧
    maxDesignProtectionYears false = 25 ∧
    maxPlantBreedersRightYears = 30 ∧
    qualifiesCitizensInitiativeForParliament 5 50000 180 = true ∧
    mayPoliceIssueSummaryFineOrder2026 true 6 40 = true ∧
    mayPoliceIssueSummaryFineOrder2026 true 6 41 = false := by
  decide

/-! ## Case 60: Emergency Powers (ValmiusL 6 §), State of Defence (2 §), Intel, 112 ERC & Church Act -/

theorem case60_emergency_defence_intel_erc_and_church :
    isEmergencyCommissioningDecreeValid true 6 = true ∧
    isEmergencyCommissioningDecreeValid true 7 = false ∧
    mayInvokeStateOfDefence true true = false ∧
    mayShareNonPersonalMilitaryIntel true = true ∧
    mayERCPerformNonUrgentSupport false = true ∧
    mustFormParishUnion 2 = true := by
  decide

/-! ## Case 61: ASO Sublet, Expropriation (LunastusL 4 & 29 §), Private Roads, Nuisance & Co-ownership -/

theorem case61_aso_expropriation_roads_nuisance_and_coownership :
    isASOTemporaryTransferLawful true 24 = true ∧
    isExpropriationLawful true false 100 120 = false ∧
    totalExpropriationCompensationCents (euros 200000) (euros 30000) (euros 5000) = euros 235000 ∧
    requiresPrivateRoadPermit false true = false ∧
    violatesAdjoiningPropertiesAct true = true ∧
    coOwnerMayDemandDissolution true = true := by
  decide

/-! ## Case 62: Business Tax (EVL 30/34 §), Farm Tax (MVL 9 §), 2026 Source Tax (18%) & Customs Fees -/

theorem case62_evl_mvl_source_tax_2026_and_customs :
    maxAnnualDepreciationCents .evlMachineryAndEquipment (euros 100000) = euros 25000 ∧
    maxAnnualDepreciationPct .mvlFarmProductionBuilding = 10 ∧
    nonresidentSourceTaxPct2026 .foreignCorporateDividend = 18 ∧
    nonresidentSourceTaxPct2026 .wageOrWorkCompensation = 35 ∧
    isLawfulCustomsErrorFeeEuros 1000 = true ∧
    qualifiesForReducedCHPFuelExcise true = true := by
  decide

/-! ## Case 63: Pay Security (19k € / 3 mo), Municipal Probation, Study Leave & Workplace OSH Thresholds -/

theorem case63_pay_security_study_leave_and_osh :
    paySecurityPayoutCents (euros 25000) 2 = euros 19000 ∧
    paySecurityPayoutCents (euros 5000) 4 = 0 ∧
    maxOfficeholderProbationDays true 120 = 60 ∧
    maxStudyLeaveDaysIn5Years 12 = 730 ∧
    requiresOSHRepresentative 10 = true ∧
    requiresOSHCommittee 20 = true := by
  decide

/-! ## Case 64: Biobank Consent, Radiation 3 Pillars (SäteilyL 5–7 §), Chemicals, Sote Data & Licensing -/

theorem case64_biobank_radiation_chemicals_sote_and_licensing :
    isBiobankSampleCollectionLawful true true = false ∧
    compliesWithRadiationPrinciples 100 20 true 500 1000 = true ∧
    compliesWithRadiationPrinciples 100 20 true 1500 1000 = false ∧
    compliesWithChemicalsDutyOfCare true true = true ∧
    mayAccessCrossSectorSoteData true true = true ∧
    mayPracticeLicensedHealthProfession .licensed = true := by
  decide

/-! ## Case 65: Criminal Records (5/10/20y), Community Service (14–240h), Extradition & Fine Conversion -/

theorem case65_criminal_records_community_service_and_extradition :
    criminalRecordExpungementYears .conditionalOrCorporateFine = 5 ∧
    criminalRecordExpungementYears .unconditionalUpTo2Years = 10 ∧
    isLawfulCommunityServiceOrder 80 20 = true ∧
    isGeneralExtraditionPermitted true false 24 = false ∧
    isGeneralExtraditionPermitted false false 24 = true ∧
    mayProsecutorWaiveFineConversion true = true := by
  decide

/-! ## Case 66: Political Parties (5,000 / 30k €), Election Funding Caps & Åland Right of Domicile -/

theorem case66_parties_election_funding_and_aland :
    qualifiesForPartyRegistration 5000 true = true ∧
    isPartyDonationLawful true 30000 = true ∧
    isCandidateDonationLawful .parliamentary true 6000 = true ∧
    isCandidateDonationLawful .municipal true 3500 = false ∧
    qualifiesForAlandRightOfDomicile true 5 true = true ∧
    triggersSupremeLegalityInvestigation true true = true := by
  decide

/-! ## Case 67: Civilian Service (347d), Finnish Flag 11:18 Geometry, Freedom of Religion & Hetu -/

theorem case67_civilian_service_flag_geometry_and_religion :
    civilianServiceDays = 347 ∧
    flagHeightUnits = 11 ∧
    flagLengthUnits = 18 ∧
    flagCrossAreaUnits = 78 ∧
    isReligiousMembershipChangeLawful 14 false true = false ∧
    mayReassignChangedPersonalIdCode = false := by
  decide

/-! ## Case 68: Nuclear Unlimited Liability (484/1972), Patient Insurance, Environmental Strict Liability & Lost Property -/

theorem case68_nuclear_patient_environmental_and_lost_property :
    nuclearOperatorLiabilityCapEuros true 5000000000 = 5000000000 ∧
    nuclearOperatorLiabilityCapEuros false 5000000000 = 1200000000 ∧
    mayReducePatientCompensationForOwnConduct false = false ∧
    isStrictlyLiableForEnvironmentalDamage true false = true ∧
    transfersLostPropertyToFinder 90 false = true ∧
    mayReleaseCremationAshes true false = true := by
  decide

/-! ## Case 69: Bank of Finland, Covered Bond 2%/5% Buffer, Credit Register & Utilities Procurement -/

theorem case69_bank_of_finland_covered_bonds_and_utilities :
    isBankOfFinlandSupportActionLawful false = true ∧
    meetsCoveredBondOvercollateralization (euros 102) (euros 100) true = true ∧
    meetsCoveredBondOvercollateralization (euros 102) (euros 100) false = false ∧
    mustDeleteBankruptcyCreditEntry 1 12 = true ∧
    mayAccessPositiveCreditRegister true = true ∧
    requiresUtilitiesPublicTendering .goodsAndServices 414000 = true := by
  decide

/-! ## Case 70: AMK Study Right, Vocational 180 Points, Kela Rehab, Youth (< 29) & Sports Act -/

theorem case70_amk_vocational_rehab_youth_and_sports :
    amkMaxStudyHalfYears 7 = 9 ∧
    hasCompletedStandardVocationalScope 180 = true ∧
    qualifiesForStatutoryRehabAllowance true true = true ∧
    isStatutoryYouth 28 = true ∧
    isStatutoryYouth 29 = false ∧
    municipalityHasSportsDuty = true := by
  decide

/-! ## Case 71: Land Lease (30–100y), Antiquities (≥ 100y), Energy Cert (> 250 m²) & Apartment System -/

theorem case71_land_lease_antiquities_energy_and_apartments :
    isResidentialLandLeaseTermLawful 50 true = true ∧
    isResidentialLandLeaseTermLawful 25 true = false ∧
    mustDeliverFindToHeritageAgency true 100 = true ∧
    mustPubliclyDisplayEnergyCertificate true 251 = true ∧
    mayParcelIntoIndependentProperty true = true ∧
    effectiveApartmentRegistrationDay 10 25 true = some 10 := by
  decide

/-! ## Cases 72–84: 130-Statute Mega-Expansion Across All 13 Pillars (390 Finlex Statutes Total!) -/

theorem case72_judiciary_advocates_and_kko :
    courtBranchOf .labourCourt = .specialCourt ∧
    meetsAdvocateAdmissionCore 26 true true = true ∧
    kkoRequiredJustices true = 11 ∧
    isCourtHearingPublic false = true := by
  decide

theorem case73_state_admin_id_and_conditional_fines :
    compliesWithCostPricePrinciple (euros 50) (euros 50) false = true ∧
    runningConditionalFineCents (euros 5000) (euros 1000) 3 = euros 8000 ∧
    mayRefuseTravelIDCard true 12 = true ∧
    acquiresMunicipalityOfResidence 12 true = true := by
  decide

theorem case74_fundraising_public_order_eaw_and_signals_intel :
    isSmallScaleFundraisingLawful 5 (euros 10000) 3 = true ∧
    compliesWithPublicOrderDogRule true true false = true ∧
    isEAWProsecutionThresholdMet 12 = true ∧
    isCivilianSignalsIntelLawful true = true := by
  decide

theorem case75_climate_ets_nuclear_and_energy_audit :
    meetsCarbonNeutralityTarget 20000 22000 = true ∧
    compliesWithETSSurrender 500 500 = true ∧
    hasValidNuclearDecisionInPrinciple true true = true ∧
    compliesWithLargeEnterpriseEnergyAudit true 4 = true := by
  decide

theorem case76_ovml_lottery_tax_2027_and_electricity_excise :
    lotteryTaxRatePct true = 22 ∧
    lotteryTaxCents (euros 100000) true = euros 22000 ∧
    ovmlDailyLateFilingFeeEuros 60 = 135 ∧
    electricityTaxClassFor true = .classIIIndustrial := by
  decide

theorem case77_tilaajavastuu_se_capital_and_ncwo :
    triggersContractorLiabilityCheck false 0 9000 = true ∧
    triggersContractorLiabilityCheck true 11 0 = true ∧
    meetsSEMinimumCapital (euros 120000) = true ∧
    satisfiesNCWOSafeguard (euros 100000) (euros 90000) = true := by
  decide

theorem case78_strikes_seafarer_rest_and_posted_workers :
    isStrikeNoticeTimely 14 = true ∧
    isStrikeNoticeTimely 13 = false ∧
    compliesWithSeafarerDailyRest 10 = true ∧
    effectivePostedWorkerHourlyCents (euros 10) (euros 16) = euros 16 ∧
    meetsPersonnelFundMinEmployees 5 = true := by
  decide

theorem case79_biomedicine_organs_and_termination_2025 :
    isPregnancyTerminationPermitted 10 true false false = true ∧
    mayRemoveDeceasedOrgans false = true ∧
    mayObtainGameteDonorIdentity 18 = true ∧
    isMedicalResearchLawful true true = true := by
  decide

theorem case80_audiovisual_ratings_bills_and_cheques :
    mayViewAudiovisualProgramme .age18 17 true = false ∧
    mayViewAudiovisualProgramme .age12 9 true = true ∧
    billOfExchangeLimitationYears true = 3 ∧
    chequePresentationDays false = 20 := by
  decide

theorem case81_reindeer_game_damage_and_sea_protection :
    compliesWithReindeerQuota 4000 5000 250 300 = true ∧
    qualifiesForGameDamageCompensation (euros 171) = true ∧
    isSeaDisposalLawful false = false ∧
    requiresImmediateAnimalDiseaseReport true = true := by
  decide

theorem case82_matriculation_heritage_and_cultural_export :
    passesMatriculationStructure 5 true true 3 = true ∧
    mayExportProtectedCulturalObject false = false ∧
    isBuiltHeritageAlterationLawful true false = true := by
  decide

theorem case83_parking_rail_space_and_territorial_surveillance :
    isLawfulParkingFineEuros 60 = true ∧
    isWithinStandardRailwayProtectionZone 25 = true ∧
    isSpaceActivityAuthorized true = true ∧
    isForeignStateVesselEntryLawful false true = true := by
  decide

theorem case84_sami_language_and_crisis_management_cap :
    hasSamiLanguageServiceRight .inariSami true = true ∧
    hasSamiLanguageServiceRight .skoltSami true = true ∧
    samiParliamentMemberCount = 21 ∧
    isWithinCrisisManagementTroopCap 2000 = true ∧
    isWithinCrisisManagementTroopCap 2001 = false := by
  decide

/-! ## Cases 85–97: Second 130-Statute Mega-Expansion Across All 13 Pillars (520 Finlex Statutes Total!) -/

theorem case85_parliament_impeachment_and_president_remuneration :
    highCourtOfImpeachmentHasQuorum 4 4 = true ∧
    highCourtOfImpeachmentHasQuorum 3 5 = false ∧
    highCourtElectedMemberEligibleByAge 66 = true ∧
    parliamentVacancyNoticeValid 14 = true ∧
    presidentTotalAnnualCashAllowanceCents = euros 297000 := by
  decide

theorem case86_yle_tax_2025_insurance_tax_and_cfc :
    individualYleTaxCents 30 (euros 30000) = euros 160 ∧
    corporateYleTaxCents (euros 50000) = euros 140 ∧
    insurancePremiumTaxCents (euros 1000) = euros 255 ∧
    interestWithholdingTaxCents 1055 = 310 ∧
    groupContributionEligible 9000 true true = true ∧
    cfcTaxableInFinland 2500 true false = true := by
  decide

theorem case87_inventions_topography_and_banking_statutes :
    employerInventionClaimTimely 4 = true ∧
    universityMayClaimInvention .contractResearch 6 false = true ∧
    universityMayClaimInvention .openResearch 5 false = false ∧
    circuitTopographyFilingTimely 24 = true ∧
    governingBankStatute .cooperativeBank = Statutes.osuuspankkilaki := by
  decide

theorem case88_death_declaration_child_veto_and_cash_receipt :
    declarationOfDeathWaitYears .lifeThreateningOrLikely = 1 ∧
    declarationOfDeathWaitYears .standardDisappearance = 5 ∧
    childWillBarsEnforcement 12 true false = true ∧
    traderMaySellUncollectedItem true true 3 = true ∧
    receiptNegligenceFeeWithinStatutoryRange (euros 500) = true := by
  decide

theorem case89_crime_victim_surcharge_2025_and_detention_claim :
    crimeVictimSurchargeCents false 25 6 = euros 60 ∧
    crimeVictimSurchargeCents false 25 12 = euros 120 ∧
    crimeVictimSurchargeCents true 0 0 = euros 1200 ∧
    surchargeImposableWithFine (euros 60) (euros 40) = false ∧
    wrongfulDetentionClaimTimely 6 = true := by
  decide

theorem case90_te2024_employment_area_board_rep_and_seafarer_leave :
    municipalityMayOrganizeEmploymentServicesSolo 20000 = true ∧
    municipalityMayOrganizeEmploymentServicesSolo 15000 = false ∧
    boardRepresentationActApplies 150 = true ∧
    athleteMandatoryInsuranceApplies (euros 9600) = true ∧
    seafarerAnnualLeaveWeekdays 6 = 15 := by
  decide

theorem case91_maternity_grant_residence_and_foster_care :
    maternityGrantEligible 154 true = true ∧
    retainsFinnishSocialSecurityAbroad true 6 = true ∧
    retainsFinnishSocialSecurityAbroad true 7 = false ∧
    familyCareMaxClients .professionalFamilyHome = 7 ∧
    familyCarerMonthlyRestDays 14 = 2 := by
  decide

theorem case92_school_commute_legal_deposit_and_yki :
    schoolTransportSubsidyEligible 7 10 = true ∧
    mandatoryLegalDepositCopies .generalPrintPublication = 6 ∧
    mandatoryLegalDepositCopies .filmRecording = 2 ∧
    ykiSkillTier 4 = .intermediate ∧
    ykiSkillTier 5 = .advanced := by
  decide

theorem case93_preemption_defence_land_permit_and_ev_charging :
    municipalPreEmptionAvailable 6000 false false 3 = true ∧
    municipalPreEmptionAvailable 5000 false false 1 = false ∧
    stateSecurityPreEmptionZone 800 = true ∧
    defenceMinistryLandPermitRequired false false = true ∧
    newNonResidentialMinEvChargers 80 false = 2 := by
  decide

theorem case94_offroad_traffic_bark_beetle_and_invasive_species :
    offRoadMotorDrivingLawful 15 true false = true ∧
    offRoadMotorDrivingLawful 14 true false = false ∧
    mandatorySpruceRemovalCubicMetersPerHa 25 = 15 ∧
    landownerInvasiveSpeciesDutyApplies true true = true := by
  decide

theorem case95_vessel_register_pnr_retention_and_transit_penalty :
    finnishMerchantVesselRegistration 15 = .mandatory ∧
    pnrRetentionStatus 6 = .depersonalizedMasked ∧
    pnrRetentionStatus 60 = .mustDelete ∧
    standardParkingRelocationPermitted 48 = true ∧
    maxPublicTransitInspectionFeeCents 310 = 12400 := by
  decide

theorem case96_nis2_cybersecurity_2025_and_defence_procurement :
    nis2EarlyWarningTimely 24 = true ∧
    nis2FollowUpNotificationTimely 72 = true ∧
    nis2AdminFinePermitted true true = false ∧
    defenceProcurementActApplies .goodsOrServices (euros 100000) = true ∧
    defenceProcurementActApplies .constructionWorks (euros 400000) = false := by
  decide

theorem case97_medicine_reserves_precious_metals_and_security_clearance :
    mandatoryMedicineReserveMonths .group1To2AntimicrobialsAndIvFluids = 10 ∧
    mandatoryMedicineReserveMonths .group3To7CardioAndCritical = 6 ∧
    preciousMetalArticleCompliant .gold 585 true true = true ∧
    preciousMetalArticleCompliant .silver 800 true true = true ∧
    requiredClearanceForClassificationLevel 2 = .comprehensive ∧
    requiredClearanceForClassificationLevel 3 = .standard := by
  decide

/-! ## Cases 98–110: Third 130-Statute Mega-Expansion Across All 13 Pillars (650 Finlex Statutes Total!) -/

theorem case98_whistleblower_state_ownership_and_real_estate :
    requiresInternalWhistleblowerChannel 50 = true ∧
    whistleblowerFeedbackTimely 3 = true ∧
    requiresParliamentConsentForStateOwnershipChange 5_500 4_900 = true ∧
    governmentMayAssignStateRealEstate (euros 30000000) false = true ∧
    governmentMayAssignStateRealEstate (euros 31000000) false = false := by
  decide

theorem case99_key_employee_2026_pillar_two_and_equity_savings :
    foreignKeyEmployeeEligible (euros 5800) false = true ∧
    keyEmployeeSourceTaxCents (euros 6000) true = euros 1500 ∧
    beverageContainerTaxCents 10 false = 510 ∧
    beverageContainerTaxCents 10 true = 0 ∧
    pillarTwoMinimumTaxApplies 2 = true ∧
    equitySavingsDepositPermitted (euros 80000) (euros 20000) = true ∧
    incomesRegisterReportTimely 5 = true := by
  decide

theorem case100_foreign_acquisitions_and_mutual_insurance_assoc :
    mandatoryPriorForeignAcquisitionApproval true true = true ∧
    withinInsuranceAssociationThresholds 5000000 25000000 1000 = true ∧
    withinInsuranceAssociationThresholds 6000000 25000000 1000 = false := by
  decide

theorem case101_eu_small_claims_representative_actions_and_travel_security :
    euSmallClaimsEligible true (euros 5000) = true ∧
    euSmallClaimsEligible true (euros 5001) = false ∧
    travelOrganiserLawfullyOperating true true = true ∧
    representativeInjunctionActionAdmissible true true = true := by
  decide

theorem case102_fiu_freeze_military_discipline_and_death_inquest :
    fiuTransactionFreezeLawful 10 true = true ∧
    fiuTransactionFreezeLawful 11 true = false ∧
    companyCommanderConfinementWithinPower 10 = true ∧
    mandatoryPoliceDeathInvestigation true true = true := by
  decide

theorem case103_seasonal_workers_and_household_worker_hours :
    shortTermSeasonalWorkPermitEligible 90 true = true ∧
    shortTermSeasonalWorkPermitEligible 91 true = false ∧
    householdWorkerWeeklyHoursLawful 45 = true ∧
    minCreditedStandbyHours 8 = 4 := by
  decide

theorem case104_translaki_2023_and_sterilisation_act :
    legalGenderConfirmationEligible 18 true 30 true = true ∧
    legalGenderConfirmationEligible 18 true 29 true = false ∧
    voluntarySterilisationEligible 30 0 false = true ∧
    voluntarySterilisationEligible 25 3 false = true := by
  decide

theorem case105_sign_language_act_and_national_institutes :
    signLanguagePromotionDutyApplies true = true ∧
    statutoryInstituteFor .naturalResources = Statutes.lukelaki ∧
    statutoryInstituteFor .meteorology = Statutes.ilmatieteenlaitoslaki ∧
    statutoryInstituteFor .technicalResearch = Statutes.vttlaki := by
  decide

theorem case106_asp_home_savings_and_state_mortgage_guarantee :
    aspSaverAgeEligible 25 false = true ∧
    aspSaverAgeEligible 45 false = false ∧
    aspOwnSavingsRequirementMet 8 (euros 30000) (euros 300000) = true ∧
    maxStateMortgageGuaranteeCents (euros 200000) true = euros 50000 ∧
    maxStateMortgageGuaranteeCents (euros 400000) true = euros 60000 := by
  decide

theorem case107_rapids_protection_metka_and_farm_relief :
    newHydropowerPermitPermitted true = false ∧
    metkaForestryGrantEligible true false false = true ∧
    farmAnnualLeaveReliefDays = 26 ∧
    sicknessReliefRequiresMedicalCertificate 8 = true := by
  decide

theorem case108_fairway_dues_rail_strict_liability_and_otkes :
    fairwayDuePerCallCapEuros .cargo = 94408 ∧
    fairwayDueExemptForRestOfYear .cargo 10 = true ∧
    railOperatorStrictlyLiable true false = true ∧
    safetyInvestigationAllocatesLiability = false := by
  decide

theorem case109_einvoicing_dsa_and_civil_servant_languages :
    hasStatutoryRightToEInvoice true false = true ∧
    meetsStateDegreePostLanguageRequirement true .excellent .satisfactoryOralWritten = true ∧
    meetsStateDegreePostLanguageRequirement true .excellent .satisfactoryComprehension = false ∧
    dsaCompetentAuthority true = .consumerOmbudsman := by
  decide

theorem case110_womens_voluntary_service_and_toy_safety :
    womensVoluntaryMilitaryServiceEligible true true 22 = true ∧
    womensVoluntaryMilitaryServiceEligible true true 30 = false ∧
    isRegulatedToyByAge 13 = true ∧
    bicycleExcludedFromToyAct 436 = true ∧
    eligibleForMilitaryAssistance .womensVoluntaryService = true := by
  decide

/-! ## Cases 111–123: Fourth 130-Statute Mega-Expansion Across All 13 Pillars (780 Finlex Statutes Total!) -/

theorem case111_ver_pension_fund_orthodox_church_and_tribunal :
    verAnnualBudgetTransferCents (euros 10000) = euros 4620 ∧
    equalityTribunalChairQualified true true = true ∧
    churchStatuteFor .orthodoxChurch = Statutes.ortodoksinenkirkkolaki := by
  decide

theorem case112_cesop_dac7_oil_duty_and_tax_disputes :
    cesopReportingTriggered 25 = false ∧
    cesopReportingTriggered 26 = true ∧
    dac7MinRetentionYears = 6 ∧
    oilWasteDutyCents 100 = 575 ∧
    taxDisputeAcknowledgementTimely 2 = true := by
  decide

theorem case113_credit_servicers_2025_bank_monitoring_and_mortgage_society :
    creditServicerConductCompliant true true true = true ∧
    creditServicerConductCompliant true true false = false ∧
    mustReportToAccountMonitoringSystem .cryptoAssetServiceProvider = true ∧
    mortgageSocietyMemberPersonallyLiableForSocietyDebts = false := by
  decide

theorem case114_lay_judges_court_training_and_business_prohibition :
    layJudgeEligible 35 true true false = true ∧
    layJudgeEligible 65 true true false = false ∧
    courtTrainingTotalMonths = 12 ∧
    businessProhibitionDurationLawful 5 = true ∧
    businessProhibitionDurationLawful 8 = false := by
  decide

theorem case115_defence_police_assistance_and_probationary_freedom :
    defenceForcesPoliceAssistanceLawful true false = true ∧
    defenceForcesPoliceAssistanceLawful true true = false ∧
    supervisedProbationaryFreedomEligible 6 true true true = true ∧
    supervisedProbationaryFreedomEligible 7 true true true = false := by
  decide

theorem case116_asbestos_removal_and_domestic_ship_hours :
    asbestosRemovalLicenceRequired false = true ∧
    asbestosRemovalLicenceRequired true = false ∧
    domesticShipRegularHoursLawful 8 40 = true ∧
    domesticShipRegularHoursLawful 9 40 = false := by
  decide

theorem case117_disability_interpreting_and_clinical_trials :
    minAnnualDisabilityInterpretingHours .deafblind = 360 ∧
    minAnnualDisabilityInterpretingHours .hearingOrSpeechImpaired = 180 ∧
    clinicalTrialRequiresLegalRep false = true := by
  decide

theorem case118_student_welfare_tuva_and_artist_pensions :
    studentWelfareAppointmentMaxSchoolDays true = 1 ∧
    studentWelfareAppointmentMaxSchoolDays false = 7 ∧
    tuvaScopeWeeks = 38 ∧
    stateArtistGrantMonthsValid 36 = true ∧
    extraArtistPensionAgeEligible 60 false = true := by
  decide

theorem case119_land_extraction_permits_and_camping_sites :
    maxLandExtractionPermitYears .standardSoilOrGravel = 10 ∧
    maxLandExtractionPermitYears .bedrockQuarrying = 20 ∧
    isStatutoryCampingSite 10 10 = true ∧
    isStatutoryCampingSite 9 24 = false := by
  decide

theorem case120_food_market_payment_caps_and_animal_transport :
    maxFoodMarketPaymentDays true = 30 ∧
    maxFoodMarketPaymentDays false = 60 ∧
    animalTransportLoadingCompliant true true true = true := by
  decide

theorem case121_seafarer_medicals_and_clean_vehicle_procurement :
    seafarerMedicalCertValidityYears 17 false = 1 ∧
    seafarerMedicalCertValidityYears 30 false = 2 ∧
    seafarerMedicalCertValidityYears 30 true = 6 ∧
    meetsCleanPassengerCarThreshold 50 false = true ∧
    meetsCleanPassengerCarThreshold 0 true = true := by
  decide

theorem case122_lvv_2025_gpsr_service_voucher_and_partnership :
    countyMustArrangeAlternativeService true = true ∧
    productSafetyLanguageCompliant true false = true ∧
    lvvJurisdictionIsNationwide = true ∧
    registeredPartnershipEquivalentToMarriage = true := by
  decide

theorem case123_ccs_power_reserve_and_wind_compensation :
    ccsGeologicalStorageSiteLawful true = true ∧
    ccsGeologicalStorageSiteLawful false = false ∧
    powerReserveAssessmentCadenceCompliant 2 = true ∧
    separateDefenceRadarClearanceRequired true = false := by
  decide

/-! ## Cases 124–136: 1,000-Statute All-Ministries Expansion (1,780 Finlex Statutes Total!) -/

theorem case124_ministry_of_justice_2026 :
    combinationSentenceCurfewLawful 9 = true ∧
    groupBuildingActApplies 4 = true ∧
    creditIntermediaryTrustworthy2026 false false = true := by
  decide

theorem case125_ministry_of_economic_affairs_2026 :
    supplyCouncilTermLawful2026 3 = true ∧
    temFlagshipStatute .aiActSupervision = Statutes.tekoalyjarjestelmien_valvonnasta ∧
    temFlagshipStatute .nuclearEnergy2026 = Statutes.ydinenergialaki_2026 := by
  decide

theorem case126_ministry_of_agriculture_and_forestry :
    landConsolidationStateShareCents (euros 10000) = euros 7500 ∧
    maxReindeerDisasterPayoutCents (euros 10000) = euros 8000 ∧
    energyWoodGrantLotEligible 40 = true := by
  decide

theorem case127_ministry_of_social_affairs_and_health :
    blasterCertificateEligible 20 3 true true = true ∧
    pensionSinglePropertyConcentrationOk 500 = true ∧
    roadSafetyLevyCents (euros 10000) = euros 130 ∧
    emergencyInsuranceStateGuaranteeCapEuros = 10_000_000_000 := by
  decide

theorem case128_ministry_of_finance_2025_2026 :
    greenTransitionTaxCreditEligible (euros 50000000) false = true ∧
    electricityWindfallTaxCents (euros 20000) (euros 100000) = euros 3000 ∧
    sitraSupervisoryBoardSizeValid 15 = true ∧
    charterFlightTaxAircraftApplies 11 = true := by
  decide

theorem case129_ministry_of_environment_2025 :
    homeSavings2025DepositsMet 20 = true ∧
    mortgageGuarantee2025MaxPrincipalCents (euros 200000) (euros 250000) = euros 40000 ∧
    housingCoRenovationGuaranteeCapCents (euros 100000) = euros 70000 ∧
    partOwnershipInitialShareValid 2000 = true := by
  decide

theorem case130_ministry_of_transport_and_comms_2026 :
    vehicleInspectionSupervisionFeeCents 100 = euros 260 ∧
    lvmFlagshipStatute .cyberResilience2026 = Statutes.tuotteiden_kyberkestavyydesta_kybertur ∧
    lvmFlagshipStatute .dataActSupervision2025 = Statutes.datan_hallinnan_jakamisen := by
  decide

theorem case131_ministry_for_foreign_affairs :
    crossBorderPowerLineExpropriationActApplies 400 20 = true ∧
    finnfundStateOwnershipFloorMet 5100 = true ∧
    gulfOfFinlandTerritorialSeaBufferNm = 3 := by
  decide

theorem case132_ministry_of_interior_2025_2026 :
    isShootingSportsCentre 300001 true = true ∧
    municipalEnclaveTransferEligible 50 false = true ∧
    ammoComponentsExportLawful true true = true ∧
    ammoComponentsExportLawful true false = false := by
  decide

theorem case133_ministry_of_education_and_culture_2026 :
    maxPrivateArchiveSubsidyCents (euros 10000) = euros 8000 ∧
    vocationalSteeringTrialCapMet 40 = true ∧
    studentLegalProtectionBoardSize = 12 ∧
    folktingetAdditionalMembersValid 10 = true := by
  decide

theorem case134_ministry_of_defence_2025_2026 :
    securityExpropriationTempBanValid 12 = true ∧
    stateEmployeeReservistPayDifferentialCents (euros 3000) (euros 500) = euros 2500 := by
  decide

theorem case135_pmo_government_and_parliament_2026 :
    ministerialCoolingOffActApplies2026 12 = true ∧
    ministerialCoolingOffActApplies2026 13 = false ∧
    tempParliamentOrGovSecurityZoneValid 14 = true ∧
    presidentialOfficeProbationValid 6 = true := by
  decide

theorem case136_ministry_expansion_total_is_1000 :
    oikeusministerioStatutes.length +
    tyoJaElinkeinoministerioStatutes.length +
    maaJaMetsatalousministerioStatutes.length +
    sosiaaliJaTerveysministerioStatutes.length +
    valtiovarainministerioStatutes.length +
    ymparistoministerioStatutes.length +
    liikenneJaViestintaministerioStatutes.length +
    ulkoministerioStatutes.length +
    sisaministerioStatutes.length +
    opetusJaKulttuuriministerioStatutes.length +
    puolustusministerioStatutes.length +
    valtioneuvostoJaEduskuntaStatutes.length = 1000 := by
  rw [oikeusministerio_rules_and_registry.1,
      tem_rules_and_registry.1,
      (mmm_rules_and_registry 0 0).1,
      stm_rules_and_registry.1,
      (vm_rules_and_registry 0 0).1,
      ym_rules_and_registry.1,
      lvm_rules_and_registry.1,
      um_rules_and_registry.1,
      sm_rules_and_registry.1,
      (okm_rules_and_registry 0).1,
      (plm_rules_and_registry 0 0).1,
      vnk_rules_and_registry.1]

/-! ## Cases 137–149: 1,000-Decree All-Ministries Expansion (2,780 Finlex Statutes Total!) -/

theorem case137_justice_decrees :
    maxDebtLiquidatorComplexFeeCents (euros 1000) = euros 1500 ∧
    languageBoardSizeValid 12 = true ∧
    languageBoardHasQuorum true 12 6 = true ∧
    consumerBoardMgmtGroupValid 3 = true := by
  decide

theorem case138_economic_affairs_decrees :
    maxCircularEconomyGrantCents true (euros 100000) = euros 25000 ∧
    maxCircularEconomyGrantCents false (euros 100000) = euros 50000 ∧
    simplePressureVesselEssentialSafetyApplies 51 = true ∧
    foodUnitPriceLabelExempt 49 = true ∧
    maxSustainableGrowthGrantCents (euros 100000) = euros 75000 := by
  decide

theorem case139_agriculture_and_forestry_decrees :
    p3LivestockFireCompartmentCompliant 1000 = true ∧
    classifyGoatByMonths 5 = .kid ∧
    singleAdultGoatPenCompliant 140 = true ∧
    maxBioenergyGrantCents .small (euros 100000) = euros 65000 := by
  decide

theorem case140_social_affairs_and_health_decrees :
    emfDecreeScopeApplies 300 = true ∧
    mediationAdvisoryBoardSizeValid 14 = true ∧
    melaBoardEEAResidenceCompliant 10 5 = true := by
  decide

theorem case141_finance_decrees :
    stateRealEstateAcquisitionRequiresMinistry (euros 10_000_000) = true ∧
    commemorativeCoin5EuroCoreCompliant 750 250 = true ∧
    commemorativeCoin5EuroRingCompliant 920 60 20 = true ∧
    isFinnishAMLPEP .supremeCourtJustice = true := by
  decide

theorem case142_environment_decrees :
    accessibleEntranceCompliant 1200 1500 400 = true ∧
    quarrySensitiveSiteBufferCompliant 400 = true ∧
    fishingGearCollectionTargetMet 10 100 = true ∧
    lightFuelOilSulphurCompliant 10 = true ∧
    wasteTyreRecoveryTargetMet 95 100 = true := by
  decide

theorem case143_transport_and_comms_decrees :
    inFinnishAnalogFMBandTenthsMHz 940 = true ∧
    vehicleApproverGeneralTrainingMet 7 = true ∧
    maxSubsidisedShipLoanCents (euros 10_000_000) = euros 5_000_000 := by
  decide

theorem case144_foreign_affairs_decrees :
    devPolicyCommitteeSizeValid 20 = true ∧
    devPolicyCommitteeHasQuorum true 20 10 = true ∧
    dualUseGlobalLicenceReportTimely2026 4 = true := by
  decide

theorem case145_interior_decrees :
    civilDefenceShelterCompliant 30 1500 500 = true ∧
    buildingRescuePlanRequired 3 = true ∧
    publicEventRescuePlanRequired 200 = true ∧
    detentionForceTrainingMet 6 5 = true ∧
    externalRescuePlanDraftTimely 12 = true := by
  decide

theorem case146_education_and_culture_decrees :
    jointPostBasicApplicationChoicesValid 7 = true ∧
    authorisedTranslatorStudiesMet 6 = true ∧
    abroadFinnishSchoolTuitionCapCents false = euros 2420 ∧
    studentUnionFinanceBodyExternalCapMet 4 8 = true := by
  decide

theorem case147_defence_decrees :
    defenceUniversityCadetAllowanceCents false (euros 50) = euros 23 ∧
    mtsAdvisoryBoardMembersValid 16 = true ∧
    defenceSecurityBadgeID1Compliant 856 540 = true := by
  decide

theorem case148_pmo_and_government_decrees :
    loggingFellingSafetyDistanceMet 20 40 = true ∧
    govSecurityInspectorTrainingMet 40 8 = true ∧
    regulatoryImpactCouncilValid 6 3 = true ∧
    economicCouncilSizeValid 15 = true ∧
    governmentEmbossSealDiameterMm = 80 := by
  decide

theorem case149_decree_expansion_total_is_1000 :
    oikeusministerioAsetuksetStatutes.length +
    tyoJaElinkeinoministerioAsetuksetStatutes.length +
    maaJaMetsatalousministerioAsetuksetStatutes.length +
    sosiaaliJaTerveysministerioAsetuksetStatutes.length +
    valtiovarainministerioAsetuksetStatutes.length +
    ymparistoministerioAsetuksetStatutes.length +
    liikenneJaViestintaministerioAsetuksetStatutes.length +
    ulkoministerioAsetuksetStatutes.length +
    sisaministerioAsetuksetStatutes.length +
    opetusJaKulttuuriministerioAsetuksetStatutes.length +
    puolustusministerioAsetuksetStatutes.length +
    valtioneuvostoJaEduskuntaAsetuksetStatutes.length = 1000 := by
  rw [(oikeusministerio_asetukset_rules_and_registry 0).1,
      (tem_asetukset_rules_and_registry 0).1,
      (mmm_asetukset_rules_and_registry 0).1,
      stm_asetukset_rules_and_registry.1,
      vm_asetukset_rules_and_registry.1,
      ym_asetukset_rules_and_registry.1,
      (lvm_asetukset_rules_and_registry 0).1,
      um_asetukset_rules_and_registry.1,
      sm_asetukset_rules_and_registry.1,
      okm_asetukset_rules_and_registry.1,
      (plm_asetukset_rules_and_registry 0).1,
      vnk_asetukset_rules_and_registry.1]

/-! ## Cases 150–162: 1,000-Regulation All-Ministries Expansion (3,780 Finlex Statutes Total!) -/

theorem case150_justice_regulations :
    statutoryFindersRewardCents (euros 20) = euros 4 ∧
    statutoryFindersRewardCents (euros 500) = euros 50 ∧
    criminalSanctionsBoardValid 3 12 = true ∧
    associationTranslationDeadlineMet 6 = true ∧
    prisonerTransportContractValid 30 3 = true := by
  decide

theorem case151_economic_affairs_regulations :
    tesiInvestmentRequiresMinisterialCommittee2025 (euros 30_000_001) = true ∧
    multilingualCivicOrientationHoursMet 70 = true ∧
    designFilingIllustrationCompliant 3 210 297 = true ∧
    conformityBoardValid 3 20 = true := by
  decide

theorem case152_agriculture_and_forestry_regulations :
    greenhouseAreaOverdeclarationWithinGrace 1050 1000 = true ∧
    horticulturalStorageOverdeclarationWithinGrace 1100 1000 = true ∧
    fisherySubsidisedLoanTimely 6 = true ∧
    forestAssocVoterRegisterTimely 15 = true ∧
    nurseryTradeStartNoticeTimely 1 = true := by
  decide

theorem case153_social_affairs_and_health_regulations :
    restaurantSmokingRoomCompliant 400 true 300 10 = true ∧
    specialVehicleRateCentsPerKm .car = 33 ∧
    helicopterMedicalTransportMaxCents 2 = euros 1893 ∧
    socialAppealBoardChairLeaveRequiresGov 3 = true := by
  decide

theorem case154_finance_regulations :
    stateFeePaymentWindowDays = 14 ∧
    stateFeeExtensionRateBps 250 = 550 ∧
    stateLoanMeetsMinimum (euros 1700) = true ∧
    stateLoanRecallAdditionalInterestBps 400 = 1200 ∧
    stateServiceMedalEligible 30 5 = true ∧
    tvl57DonationDesignationTermValid 5 = true := by
  decide

theorem case155_environment_regulations :
    maxAravaDemolitionGrantCents (euros 100000) = euros 70000 ∧
    maxStudentHousingCapitalGrantCents (euros 100000) = euros 5000 ∧
    homelessnessHousingBaseGrantCapCents = euros 8500 ∧
    marineEnvironmentBoardValid 3 13 = true := by
  decide

theorem case156_transport_and_comms_regulations :
    stateMaritimeEnterpriseBoardValid 5 = true ∧
    containerSafetyPlateCompliant 100 200 true = true ∧
    containerSafetyPlateCompliant 99 200 true = false := by
  decide

theorem case157_foreign_affairs_regulations :
    belligerentWarshipStayLawful 24 false = true ∧
    belligerentWarshipStayLawful 25 false = false ∧
    belligerentWarshipRepairLawful true false = true ∧
    (foreignTreatyDecreeFor .finlandUSDCA2024).sdkNumber = "514" := by
  decide

theorem case158_interior_regulations :
    isFixedOfficialFlagDayFinland 2 28 = true ∧
    isFixedOfficialFlagDayFinland 12 6 = true ∧
    portableExtinguisherDecreeSec2Active 2026 = true := by
  decide

theorem case159_education_and_culture_regulations :
    upperSecondaryUnitPrice2027Cents = 926904 ∧
    basicArtEduUnitPrice2027Cents = 9915 ∧
    statutoryStudyCircleEligible 5 5 10 = true ∧
    exhibitionIndemnityApplicationTimely 3 = true ∧
    basicArtAssessmentReevalTimely 2 = true ∧
    academyOfFinlandHasQuorum2025 true 8 4 = true := by
  decide

theorem case160_defence_regulations_2025 :
    militaryDisciplinaryCompensation2025Cents .warning = euros 30 ∧
    militaryDisciplinaryCompensation2025Cents (.extraDuty 2) = euros 60 ∧
    militaryDisciplinaryCompensation2025Cents (.confinementDays 5) = euros 250 := by
  decide

theorem case161_pmo_and_parliament_regulations :
    euAffairsCommitteeValid 3 17 = true ∧
    authorsTranslatorsGrantBoardTotalMembers = 9 ∧
    authorsTranslatorsGrantBoardTermYears = 3 := by
  decide

theorem case162_regulations_expansion_total_is_1000 :
    oikeusministerioSaadoksetStatutes.length +
    tyoJaElinkeinoministerioSaadoksetStatutes.length +
    maaJaMetsatalousministerioSaadoksetStatutes.length +
    sosiaaliJaTerveysministerioSaadoksetStatutes.length +
    valtiovarainministerioSaadoksetStatutes.length +
    ymparistoministerioSaadoksetStatutes.length +
    liikenneJaViestintaministerioSaadoksetStatutes.length +
    ulkoministerioSaadoksetStatutes.length +
    sisaministerioSaadoksetStatutes.length +
    opetusJaKulttuuriministerioSaadoksetStatutes.length +
    puolustusministerioSaadoksetStatutes.length +
    valtioneuvostoJaEduskuntaSaadoksetStatutes.length = 1000 := by
  rw [(oikeusministerio_saadokset_rules_and_registry 0).1,
      tem_saadokset_rules_and_registry.1,
      mmm_saadokset_rules_and_registry.1,
      (stm_saadokset_rules_and_registry 0).1,
      (vm_saadokset_rules_and_registry 0).1,
      (ym_saadokset_rules_and_registry 0).1,
      lvm_saadokset_rules_and_registry.1,
      um_saadokset_rules_and_registry.1,
      sm_saadokset_rules_and_registry.1,
      okm_saadokset_rules_and_registry.1,
      (plm_saadokset_rules_and_registry 0).1,
      vnk_saadokset_rules_and_registry.1]

/-! ## Cases 163–175: 1,000-Statute Orders, Rates & Treaties Expansion (4,780 Finlex Statutes Total!) -/

theorem case163_justice_court_districts_and_eppo :
    (districtCourtDistrictingDecree .general).sdkNumber = "1021" ∧
    (districtCourtDistrictingDecree .summaryCivil).sdkNumber = "789" ∧
    eppoActEffectiveYear = 2021 := by
  decide

theorem case164_tem_power_reserve_and_adjusted_caps :
    powerReserveTenderCostWeightPct = 85 ∧
    adjustedContractorNegligenceFeeInBounds (euros 1702) = true ∧
    adjustedEqualityCompensationCapCents = euros 17800 ∧
    securityStockpileProgramme2023Active 2026 = true := by
  decide

theorem case165_mmm_fisheries_fee_2023_2027_and_stumpage :
    fisheriesManagementFee2023To2027Cents .calendarYear = euros 47 ∧
    fisheriesManagementFee2023To2027Cents .sevenDays = euros 16 ∧
    fisheriesManagementFee2023To2027Cents .singleDay = euros 6 ∧
    forestryEnvAidStumpagePriceCents .uusimaa = 3856 ∧
    gameAssocGrantBaseSharePct = 35 := by
  decide

theorem case166_stm_pension_rates_and_solvency :
    employeeTyELRate2024Bps false = 715 ∧
    employeeTyELRate2024Bps true = 865 ∧
    entrepreneurYELRate2023Bps false = 2410 ∧
    militaryInjuryFullAnnuityIncomeCapCents = euros 6675 ∧
    pensionPortfolioTransferSolvencyBps = 3560 ∧
    nursePrescribingTrainingReimbursementCents = euros 4900 := by
  decide

theorem case167_vm_base_rates_and_tax_decisions :
    officialBaseRateSignedBps .h2_2021 = -50 ∧
    officialBaseRateSignedBps .h2_2023 = 375 ∧
    averagePrivatePharmacyTurnoverBenchmarkCents 2021 = some (euros 4_000_000) ∧
    irregularCigarettesTaxValuePer1000Cents = 44495 := by
  decide

theorem case168_ym_part_ownership_and_env_treaties :
    partOwnershipSubsidisedInitialSharePct = 15 ∧
    (environmentalTreatyDecree .kyotoProtocol2005).sdkNumber = "55" ∧
    (environmentalTreatyDecree .rotterdamPIC2004).sdkNumber = "808" := by
  decide

theorem case169_lvm_transit_penalty_and_idling_ban :
    publicTransitPenaltyFare2024Cents .hslHelsinki = euros 100 ∧
    publicTransitPenaltyFare2024Cents .tampereOrRail = euros 80 ∧
    motorVehicleIdlingLawful 0 2 = true ∧
    motorVehicleIdlingLawful (-16) 4 = true ∧
    motorVehicleIdlingLawful (-15) 3 = false := by
  decide

theorem case170_um_diplomatic_visa_exemptions :
    (diplomaticVisaExemptionDecree .india2017).sdkNumber = "759" ∧
    diplomaticPassportVisaExempt .india2017 true = true ∧
    diplomaticPassportVisaExempt .india2017 false = false := by
  decide

theorem case171_sm_border_guard_aid_and_interior_treaties :
    borderGuardPoliceAidMachineGunCalibreLawful 127 = true ∧
    borderGuardPoliceAidMachineGunCalibreLawful 128 = false ∧
    (interiorTreatyDecree .prumTreaty2007).sdkNumber = "664" := by
  decide

theorem case172_okm_apprenticeship_yki_and_degree_recognition :
    apprenticeshipDailyBenefitCents true = euros 32 ∧
    ykiMaxFeeDecreeCents .advanced = euros 119 ∧
    sportsFacilityGrantRegionalCompetence (euros 700_000) = true ∧
    foreignDegreeComplementaryStudiesWithinCap 60 180 = true := by
  decide

theorem case173_plm_varusraha_and_defence_treaties :
    womensMilitaryEquipmentAllowanceCents 30 = euros 45 ∧
    defenceExportLicenceDecisionFeeCents = euros 190 ∧
    (defenceTreatyDecree .nordicMateriel2017).sdkNumber = "160" := by
  decide

theorem case174_vnk_state_associated_companies_and_decisions :
    isStateAssociatedCompany 500 true = true ∧
    isStateAssociatedCompany 1000 false = true ∧
    swornTranslatorExamChairShareMk + swornTranslatorExamSecShareMk + swornTranslatorExamStateShareMk =
      swornTranslatorExamTotalMk := by
  decide

theorem case175_treaties_expansion_total_is_1000 :
    oikeusministerioSopimuksetStatutes.length +
    tyoJaElinkeinoministerioSopimuksetStatutes.length +
    maaJaMetsatalousministerioSopimuksetStatutes.length +
    sosiaaliJaTerveysministerioSopimuksetStatutes.length +
    valtiovarainministerioSopimuksetStatutes.length +
    ymparistoministerioSopimuksetStatutes.length +
    liikenneJaViestintaministerioSopimuksetStatutes.length +
    ulkoministerioSopimuksetStatutes.length +
    sisaministerioSopimuksetStatutes.length +
    opetusJaKulttuuriministerioSopimuksetStatutes.length +
    puolustusministerioSopimuksetStatutes.length +
    valtioneuvostoJaEduskuntaSopimuksetStatutes.length = 1000 := by
  rw [oikeusministerio_sopimukset_rules_and_registry.1,
      tem_sopimukset_rules_and_registry.1,
      mmm_sopimukset_rules_and_registry.1,
      stm_sopimukset_rules_and_registry.1,
      vm_sopimukset_rules_and_registry.1,
      ym_sopimukset_rules_and_registry.1,
      lvm_sopimukset_rules_and_registry.1,
      um_sopimukset_rules_and_registry.1,
      sm_sopimukset_rules_and_registry.1,
      okm_sopimukset_rules_and_registry.1,
      (plm_sopimukset_rules_and_registry 0).1,
      vnk_sopimukset_rules_and_registry.1]

/-! ## Cases 176–188: 1,000-Statute Consolidated Archive Expansion (5,780 Finlex Statutes Total!) -/

theorem case176_justice_archive_temporal_validity :
    isJusticeArchiveInForceOn .municipalElectionPostponement2021 { year := 2021, month := 3, day := 29 } = true ∧
    isJusticeArchiveInForceOn .municipalElectionPostponement2021 { year := 2021, month := 3, day := 28 } = false ∧
    (justiceArchiveStatute .guernseyTaxProtocol2022).sdkNumber = "219" := by
  decide

theorem case177_tem_archive_upc_and_gas_solidarity :
    isTEMArchiveInForceOn .unifiedPatentCourt2023 { year := 2023, month := 6, day := 1 } = true ∧
    isTEMArchiveInForceOn .unifiedPatentCourt2023 { year := 2023, month := 5, day := 31 } = false ∧
    isTEMArchiveInForceOn .estoniaGasSolidarity2023 { year := 2023, month := 11, day := 9 } = true := by
  decide

theorem case178_mmm_archive_border_river_fisheries :
    isMMMArchiveInForceOn .tornioRiverProtocol2023 { year := 2023, month := 5, day := 15 } = true ∧
    isMMMArchiveInForceOn .tenoRiverProtocol2023 { year := 2023, month := 4, day := 6 } = true ∧
    (mmmArchiveStatute .tenoRiverExtensionAct2022).rank = .actOfParliament := by
  decide

theorem case179_stm_archive_who_ihr_and_japan_ss :
    isSTMArchiveInForceOn .whoIHR2023 { year := 2024, month := 5, day := 31 } = true ∧
    isSTMArchiveInForceOn .whoIHR2023 { year := 2024, month := 5, day := 30 } = false ∧
    isSTMArchiveInForceOn .japanSocialSecurity2022 { year := 2022, month := 2, day := 1 } = true := by
  decide

theorem case180_vm_archive_estonia_popreg_and_forestry :
    isVMArchiveInForceOn .estoniaPopulationReg2023 { year := 2024, month := 5, day := 1 } = true ∧
    isVMArchiveInForceOn .guernseyTaxProtocolDecree2023 { year := 2023, month := 5, day := 27 } = true ∧
    isVMArchiveInForceOn .forestryYieldBases1997 { year := 1998, month := 1, day := 1 } = true := by
  decide

theorem case181_ym_archive_helcom_lrtap_and_antarctic :
    isYMArchiveInForceOn .helcomAnnexIII2022 { year := 2022, month := 11, day := 1 } = true ∧
    isYMArchiveInForceOn .lrtapHeavyMetals2022 { year := 2022, month := 2, day := 8 } = true ∧
    isYMArchiveInForceOn .antarcticAnnexV2022 { year := 2022, month := 11, day := 8 } = true := by
  decide

theorem case182_lvm_archive_solas_marpol_and_aviation :
    isLVMArchiveInForceOn .solasLoadLines2023 { year := 2023, month := 12, day := 1 } = true ∧
    isLVMArchiveInForceOn .marpolAnnexI2023 { year := 2024, month := 1, day := 1 } = true ∧
    isLVMArchiveInForceOn .euUsAirTransport2022 { year := 2022, month := 5, day := 31 } = true := by
  decide

theorem case183_um_archive_human_rights_and_classified_info :
    isUMArchiveInForceOn .unEnforcedDisappearance2023 { year := 2023, month := 4, day := 23 } = true ∧
    isUMArchiveInForceOn .ukraineClassifiedInfo2023 { year := 2023, month := 6, day := 1 } = true ∧
    isUMArchiveInForceOn .netherlandsClassifiedInfo2023 { year := 2024, month := 2, day := 1 } = true := by
  decide

theorem case184_sm_archive_estonia_rescue_and_nz_working_holiday :
    isSMArchiveInForceOn .estoniaRescueCoop2015 { year := 2015, month := 5, day := 10 } = true ∧
    isSMArchiveInForceOn .newZealandWorkingHoliday2015 { year := 2015, month := 7, day := 1 } = true ∧
    isSMArchiveInForceOn .haltikTaskTransfer2015 { year := 2016, month := 1, day := 1 } = true := by
  decide

theorem case185_okm_archive_unesco_recognition_convention :
    isOKMArchiveInForceOn .unescoHigherEdRecognition2023 { year := 2024, month := 1, day := 6 } = true ∧
    isOKMArchiveInForceOn .unescoHigherEdRecognition2023 { year := 2024, month := 1, day := 5 } = false ∧
    isOKMArchiveInForceOn .stateSchoolsFee2021 { year := 2022, month := 1, day := 1 } = true := by
  decide

theorem case186_plm_archive_nordic_supply_and_intel_oversight :
    isPLMArchiveInForceOn .nordicSecurityOfSupply2020 { year := 2020, month := 6, day := 11 } = true ∧
    isPLMArchiveInForceOn .militaryIntelOversight2019 { year := 2019, month := 10, day := 15 } = true ∧
    isPLMArchiveInForceOn .finlandUSDefenceProcurement2019 { year := 2019, month := 10, day := 3 } = true := by
  decide

theorem case187_vnk_archive_itla_nefab_and_nordic_security :
    isVNKArchiveInForceOn .itlaChildrensFoundation2017 { year := 2018, month := 1, day := 1 } = true ∧
    isVNKArchiveInForceOn .nordicGeneralSecurity2013 { year := 2013, month := 1, day := 9 } = true ∧
    isVNKArchiveInForceOn .nefabAirspaceBlock2012 { year := 2012, month := 12, day := 23 } = true := by
  decide

theorem case188_archive_expansion_total_is_1000 :
    oikeusministerioArkistoStatutes.length +
    tyoJaElinkeinoministerioArkistoStatutes.length +
    maaJaMetsatalousministerioArkistoStatutes.length +
    sosiaaliJaTerveysministerioArkistoStatutes.length +
    valtiovarainministerioArkistoStatutes.length +
    ymparistoministerioArkistoStatutes.length +
    liikenneJaViestintaministerioArkistoStatutes.length +
    ulkoministerioArkistoStatutes.length +
    sisaministerioArkistoStatutes.length +
    opetusJaKulttuuriministerioArkistoStatutes.length +
    puolustusministerioArkistoStatutes.length +
    valtioneuvostoJaEduskuntaArkistoStatutes.length = 1000 := by
  rw [oikeusministerio_arkisto_rules_and_registry.1,
      tem_arkisto_rules_and_registry.1,
      mmm_arkisto_rules_and_registry.1,
      stm_arkisto_rules_and_registry.1,
      vm_arkisto_rules_and_registry.1,
      ym_arkisto_rules_and_registry.1,
      lvm_arkisto_rules_and_registry.1,
      um_arkisto_rules_and_registry.1,
      sm_arkisto_rules_and_registry.1,
      okm_arkisto_rules_and_registry.1,
      plm_arkisto_rules_and_registry.1,
      vnk_arkisto_rules_and_registry.1]

/-! ## Cases 189–201: 2,000-Statute Consolidated Corpus Expansion (7,780 Finlex Statutes Total!) -/

theorem case189_justice_corpus_cybercrime_and_hague :
    isJusticeKokoelmaInForceOn .coeCybercrimeProtocolAct2011 { year := 2011, month := 9, day := 1 } = true ∧
    isJusticeKokoelmaInForceOn .coeCybercrimeProtocolAct2011 { year := 2011, month := 8, day := 31 } = false ∧
    isJusticeKokoelmaInForceOn .hagueAdultsProtection2011 { year := 2011, month := 3, day := 1 } = true := by
  decide

theorem case190_tem_corpus_epc_london_and_toys :
    isTEMKokoelmaInForceOn .epcLondonAgreement2011 { year := 2011, month := 11, day := 1 } = true ∧
    isTEMKokoelmaInForceOn .toyChemicalSafety2011 { year := 2013, month := 7, day := 20 } = true ∧
    isTEMKokoelmaInForceOn .mineHoisting2011 { year := 2012, month := 1, day := 1 } = true := by
  decide

theorem case191_mmm_corpus_food_contact_and_tornio :
    isMMMKokoelmaInForceOn .foodContactPlastics2011 { year := 2011, month := 2, day := 15 } = true ∧
    isMMMKokoelmaInForceOn .foodProcessingAids2011 { year := 2011, month := 9, day := 15 } = true ∧
    isMMMKokoelmaInForceOn .tornioRiverProtocol2012 { year := 2012, month := 5, day := 10 } = true := by
  decide

theorem case192_stm_corpus_health_partnership_and_pensions :
    isSTMKokoelmaInForceOn .northernDimensionHealth2012 { year := 2012, month := 12, day := 31 } = true ∧
    isSTMKokoelmaInForceOn .earlyPensionIndexAct2012 { year := 2013, month := 1, day := 1 } = true ∧
    isSTMKokoelmaInForceOn .yelRates2012Decree { year := 2012, month := 1, day := 1 } = true := by
  decide

theorem case193_vm_corpus_local_charter_and_tiea :
    isVMKokoelmaInForceOn .euroLocalSelfGovProtocol2012 { year := 2012, month := 6, day := 1 } = true ∧
    isVMKokoelmaInForceOn .cookIslandsTIEA2012 { year := 2012, month := 2, day := 27 } = true ∧
    isVMKokoelmaInForceOn .nordicNatureCoins2012 { year := 2012, month := 9, day := 3 } = true := by
  decide

theorem case194_ym_corpus_antarctic_protocol_and_infra :
    isYMKokoelmaInForceOn .antarcticAnnexIIAct2010 { year := 2017, month := 1, day := 5 } = true ∧
    isYMKokoelmaInForceOn .antarcticAnnexV2011 { year := 2011, month := 11, day := 10 } = true ∧
    isYMKokoelmaInForceOn .residentialInfraGrants2009 { year := 2010, month := 1, day := 1 } = true := by
  decide

theorem case195_lvm_corpus_saimaa_canal_and_solas :
    isLVMKokoelmaInForceOn .saimaaCanalLeaseAct2011 { year := 2012, month := 2, day := 17 } = true ∧
    isLVMKokoelmaInForceOn .swedenATSDelegation2012 { year := 2012, month := 11, day := 4 } = true ∧
    isLVMKokoelmaInForceOn .solasAmendments2012 { year := 2013, month := 1, day := 1 } = true := by
  decide

theorem case196_um_corpus_eu_serbia_and_nepal_bit :
    isUMKokoelmaInForceOn .euSerbiaSAA2011 { year := 2013, month := 9, day := 1 } = true ∧
    isUMKokoelmaInForceOn .nepalInvestmentProtection2011 { year := 2011, month := 1, day := 28 } = true ∧
    isUMKokoelmaInForceOn .auMediationSupport2012 { year := 2012, month := 12, day := 5 } = true := by
  decide

theorem case197_sm_corpus_palermo_prum_and_sar :
    isSMKokoelmaInForceOn .unFirearmsProtocolAct2011 { year := 2011, month := 6, day := 16 } = true ∧
    isSMKokoelmaInForceOn .prumTreatyAct2007 { year := 2007, month := 6, day := 17 } = true ∧
    isSMKokoelmaInForceOn .maritimeSARAmendmentsAct2009 { year := 2010, month := 1, day := 1 } = true := by
  decide

theorem case198_okm_corpus_fair_facility_and_fees :
    isOKMKokoelmaInForceOn .fairResearchFacility2011 { year := 2011, month := 12, day := 1 } = true ∧
    isOKMKokoelmaInForceOn .polytechnicFees2009 { year := 2010, month := 1, day := 1 } = true ∧
    isOKMKokoelmaInForceOn .educationUnitPrices2012 { year := 2012, month := 1, day := 1 } = true := by
  decide

theorem case199_plm_corpus_ranks_and_defence_rd :
    isPLMKokoelmaInForceOn .militaryRanksDecree2006 { year := 2007, month := 1, day := 1 } = true ∧
    isPLMKokoelmaInForceOn .finlandUSRDExchangeAct2010 { year := 2010, month := 10, day := 13 } = true ∧
    isPLMKokoelmaInForceOn .occarEssorAct2008 { year := 2008, month := 12, day := 10 } = true := by
  decide

theorem case200_vnk_corpus_ombudsman_kela_and_tem_act :
    isVNKKokoelmaInForceOn .ombudsmanRulesOfProc2002 { year := 2002, month := 4, day := 1 } = true ∧
    isVNKKokoelmaInForceOn .kelaTrusteesRules2002 { year := 2002, month := 8, day := 1 } = true ∧
    isVNKKokoelmaInForceOn .temFormationTransferAct2007 { year := 2008, month := 1, day := 1 } = true := by
  decide

theorem case201_corpus_expansion_total_is_2000 :
    oikeusministerioKokoelmaStatutes.length +
    tyoJaElinkeinoministerioKokoelmaStatutes.length +
    maaJaMetsatalousministerioKokoelmaStatutes.length +
    sosiaaliJaTerveysministerioKokoelmaStatutes.length +
    valtiovarainministerioKokoelmaStatutes.length +
    ymparistoministerioKokoelmaStatutes.length +
    liikenneJaViestintaministerioKokoelmaStatutes.length +
    ulkoministerioKokoelmaStatutes.length +
    sisaministerioKokoelmaStatutes.length +
    opetusJaKulttuuriministerioKokoelmaStatutes.length +
    puolustusministerioKokoelmaStatutes.length +
    valtioneuvostoJaEduskuntaKokoelmaStatutes.length = 2000 := by
  rw [oikeusministerio_kokoelma_rules_and_registry.1,
      tem_kokoelma_rules_and_registry.1,
      mmm_kokoelma_rules_and_registry.1,
      stm_kokoelma_rules_and_registry.1,
      vm_kokoelma_rules_and_registry.1,
      ym_kokoelma_rules_and_registry.1,
      lvm_kokoelma_rules_and_registry.1,
      um_kokoelma_rules_and_registry.1,
      sm_kokoelma_rules_and_registry.1,
      okm_kokoelma_rules_and_registry.1,
      plm_kokoelma_rules_and_registry.1,
      vnk_kokoelma_rules_and_registry.1]

/-! ## Cases 202–214: 2,000-Statute Classic Statute-Book Expansion (9,780 Finlex Statutes Total!) -/

theorem case202_justice_statutebook_kastelholm_and_travel :
    isJusticeLakikirjaInForceOn .kastelholmTransferAland1995 { year := 1996, month := 1, day := 1 } = true ∧
    isJusticeLakikirjaInForceOn .bankruptcyNotifications1994 { year := 1994, month := 12, day := 1 } = true ∧
    isJusticeLakikirjaInForceOn .packageTravelInfo1994 { year := 1995, month := 7, day := 1 } = true := by
  decide

theorem case203_tem_statutebook_eu_accession_and_metrology :
    isTEMLakikirjaInForceOn .euAccessionStateAid1994 { year := 1995, month := 1, day := 1 } = true ∧
    isTEMLakikirjaInForceOn .euAccessionStateAid1994 { year := 1994, month := 12, day := 31 } = false ∧
    isTEMLakikirjaInForceOn .metrologyStandards1994 { year := 1994, month := 11, day := 20 } = true := by
  decide

theorem case204_mmm_statutebook_structural_and_milk :
    isMMMLakikirjaInForceOn .agriStructuralMeasures1995 { year := 1995, month := 11, day := 15 } = true ∧
    isMMMLakikirjaInForceOn .milkQuotas1994 { year := 1994, month := 3, day := 1 } = true ∧
    isMMMLakikirjaInForceOn .agriMarketOrg1994 { year := 1994, month := 4, day := 27 } = true := by
  decide

theorem case205_stm_statutebook_medical_devices_and_relief :
    isSTMLakikirjaInForceOn .farmersReliefDecree1995 { year := 1996, month := 1, day := 1 } = true ∧
    isSTMLakikirjaInForceOn .medicalDevicesDecree1994 { year := 1995, month := 1, day := 1 } = true ∧
    isSTMLakikirjaInForceOn .pensionAllowanceAct1994 { year := 1995, month := 1, day := 1 } = true := by
  decide

theorem case206_vm_statutebook_tax_scale_and_customs :
    isVMLakikirjaInForceOn .taxScale1996Act { year := 1996, month := 1, day := 1 } = true ∧
    isVMLakikirjaInForceOn .temporaryCustoms1994Act { year := 1995, month := 1, day := 1 } = true ∧
    isVMLakikirjaInForceOn .vehicleTax1994Act { year := 1994, month := 6, day := 1 } = true := by
  decide

theorem case207_ym_statutebook_water_and_mortgage_aid :
    isYMLakikirjaInForceOn .waterSupplyAid1995 { year := 1995, month := 3, day := 1 } = true ∧
    isYMLakikirjaInForceOn .distressedMortgageSubsidy1993 { year := 1993, month := 8, day := 25 } = true ∧
    isYMLakikirjaInForceOn .housingBoardTransfer1993 { year := 1993, month := 9, day := 1 } = true := by
  decide

theorem case208_lvm_statutebook_eu_transport_and_registry :
    isLVMLakikirjaInForceOn .euAccessionTransport1994 { year := 1995, month := 1, day := 1 } = true ∧
    isLVMLakikirjaInForceOn .roadSafetyMedal1992 { year := 1992, month := 6, day := 1 } = true ∧
    isLVMLakikirjaInForceOn .vehicleRegCentre1991 { year := 1991, month := 1, day := 15 } = true := by
  decide

theorem case209_um_statutebook_territorial_waters_and_tax :
    isUMLakikirjaInForceOn .territorialWatersApp1995 { year := 1995, month := 8, day := 2 } = true ∧
    isUMLakikirjaInForceOn .estoniaMarinePollution1995 { year := 1995, month := 5, day := 28 } = true ∧
    isUMLakikirjaInForceOn .ukraineDoubleTax1995 { year := 1995, month := 12, day := 27 } = true := by
  decide

theorem case210_sm_statutebook_112_trial_and_rescue_college :
    isSMLakikirjaInForceOn .emergencyCentreTrial1995 { year := 1996, month := 1, day := 1 } = true ∧
    isSMLakikirjaInForceOn .rescueCollege1994 { year := 1995, month := 1, day := 1 } = true ∧
    isSMLakikirjaInForceOn .stateHelsinkiLandSwap1995 { year := 1996, month := 1, day := 2 } = true := by
  decide

theorem case211_okm_statutebook_universities_and_eea_copyright :
    isOKMLakikirjaInForceOn .tkkUniversityDecree1995 { year := 1996, month := 8, day := 1 } = true ∧
    isOKMLakikirjaInForceOn .tampereUniversityDecree1995 { year := 1996, month := 1, day := 1 } = true ∧
    isOKMLakikirjaInForceOn .eeaCopyrightDecree1995 { year := 1995, month := 5, day := 1 } = true := by
  decide

theorem case212_plm_statutebook_mpkk_and_defence_police :
    isPLMLakikirjaInForceOn .defencePoliceDuties1995 { year := 1995, month := 12, day := 15 } = true ∧
    isPLMLakikirjaInForceOn .mineClearanceMedal1993 { year := 1993, month := 10, day := 1 } = true ∧
    isPLMLakikirjaInForceOn .nationalDefenceUniv1992 { year := 1993, month := 1, day := 1 } = true := by
  decide

theorem case213_vnk_statutebook_presidential_archive_and_dst :
    isVNKLakikirjaInForceOn .presidentialArchive1995 { year := 1996, month := 1, day := 1 } = true ∧
    isVNKLakikirjaInForceOn .daylightSaving1995To1997 { year := 1995, month := 1, day := 1 } = true ∧
    isVNKLakikirjaInForceOn .presidentialOfficeStaff1994 { year := 1994, month := 4, day := 1 } = true := by
  decide

theorem case214_statutebook_expansion_total_is_2000 :
    oikeusministerioLakikirjaStatutes.length +
    tyoJaElinkeinoministerioLakikirjaStatutes.length +
    maaJaMetsatalousministerioLakikirjaStatutes.length +
    sosiaaliJaTerveysministerioLakikirjaStatutes.length +
    valtiovarainministerioLakikirjaStatutes.length +
    ymparistoministerioLakikirjaStatutes.length +
    liikenneJaViestintaministerioLakikirjaStatutes.length +
    ulkoministerioLakikirjaStatutes.length +
    sisaministerioLakikirjaStatutes.length +
    opetusJaKulttuuriministerioLakikirjaStatutes.length +
    puolustusministerioLakikirjaStatutes.length +
    valtioneuvostoJaEduskuntaLakikirjaStatutes.length = 2000 := by
  rw [oikeusministerio_lakikirja_rules_and_registry.1,
      tem_lakikirja_rules_and_registry.1,
      mmm_lakikirja_rules_and_registry.1,
      stm_lakikirja_rules_and_registry.1,
      vm_lakikirja_rules_and_registry.1,
      ym_lakikirja_rules_and_registry.1,
      lvm_lakikirja_rules_and_registry.1,
      um_lakikirja_rules_and_registry.1,
      sm_lakikirja_rules_and_registry.1,
      okm_lakikirja_rules_and_registry.1,
      plm_lakikirja_rules_and_registry.1,
      vnk_lakikirja_rules_and_registry.1]

/-! ## Cases 215–227: 2,000-Statute Historical Code Expansion (11,780 Finlex Statutes Total!) -/

theorem case215_justice_code_military_penal_and_heuni :
    isJusticeKoodeksiInForceOn .militaryOffencesPenalAct1983 { year := 1984, month := 1, day := 1 } = true ∧
    isJusticeKoodeksiInForceOn .unHeuniInstitute1982 { year := 1982, month := 8, day := 8 } = true ∧
    isJusticeKoodeksiInForceOn .coeMutualAssistanceAct1981 { year := 1981, month := 4, day := 29 } = true := by
  decide

theorem case216_tem_code_tekes_and_ilo_board :
    isTEMKoodeksiInForceOn .tekesDecree1983 { year := 1992, month := 9, day := 1 } = true ∧
    isTEMKoodeksiInForceOn .finnishILOBoard1977 { year := 1993, month := 3, day := 1 } = true ∧
    isTEMKoodeksiInForceOn .boilerInspectors1978 { year := 1995, month := 11, day := 1 } = true := by
  decide

theorem case217_mmm_code_fishery_loans_and_seeds :
    isMMMKoodeksiInForceOn .fisherySubsidyLoansAct1976 { year := 2000, month := 5, day := 1 } = true ∧
    isMMMKoodeksiInForceOn .seedProductionAct1975 { year := 1991, month := 1, day := 1 } = true ∧
    isMMMKoodeksiInForceOn .wildOatControl1976 { year := 1994, month := 4, day := 7 } = true := by
  decide

theorem case218_stm_code_medical_and_dental_practice :
    isSTMKoodeksiInForceOn .medicalPractice1982 { year := 1983, month := 1, day := 1 } = true ∧
    isSTMKoodeksiInForceOn .dentalPractice1982 { year := 1983, month := 1, day := 1 } = true ∧
    isSTMKoodeksiInForceOn .temperanceWork1983 { year := 1984, month := 1, day := 1 } = true := by
  decide

theorem case219_vm_code_customs_and_state_guarantees :
    isVMKoodeksiInForceOn .customsDecree1978 { year := 1991, month := 3, day := 1 } = true ∧
    isVMKoodeksiInForceOn .stateGuaranteeFees1981 { year := 1992, month := 9, day := 23 } = true ∧
    isVMKoodeksiInForceOn .industryTaxReliefAct1978 { year := 1994, month := 9, day := 1 } = true := by
  decide

theorem case220_ym_code_urho_kekkonen_park_and_waste :
    isYMKoodeksiInForceOn .urhoKekkonenParkAct1983 { year := 2023, month := 6, day := 1 } = true ∧
    isYMKoodeksiInForceOn .wasteManagementDecree1979 { year := 1991, month := 7, day := 1 } = true ∧
    isYMKoodeksiInForceOn .heatingPlantLoans1982 { year := 1992, month := 12, day := 9 } = true := by
  decide

theorem case221_lvm_code_yacht_flags_and_hazmat_board :
    isLVMKoodeksiInForceOn .pleasureCraftFlags1983 { year := 1983, month := 4, day := 1 } = true ∧
    isLVMKoodeksiInForceOn .dangerousGoodsBoard1974 { year := 1993, month := 6, day := 1 } = true := by
  decide

theorem case222_um_code_vienna_treaty_convention :
    isUMKoodeksiInForceOn .viennaTreatyLaw1980 { year := 2001, month := 4, day := 25 } = true ∧
    isUMKoodeksiInForceOn .treatyPublication1982 { year := 1983, month := 1, day := 1 } = true ∧
    isUMKoodeksiInForceOn .romePerformersConvention1983 { year := 1994, month := 2, day := 7 } = true := by
  decide

theorem case223_sm_code_maritime_and_fire_rescue :
    isSMKoodeksiInForceOn .maritimeRescueService1982 { year := 1982, month := 9, day := 15 } = true ∧
    isSMKoodeksiInForceOn .fireAndRescue1975 { year := 1976, month := 1, day := 1 } = true ∧
    isSMKoodeksiInForceOn .municipalMergerGrants1978 { year := 1991, month := 1, day := 1 } = true := by
  decide

theorem case224_okm_code_sports_and_lapland_university :
    isOKMKoodeksiInForceOn .sportsDecree1979 { year := 1980, month := 1, day := 1 } = true ∧
    isOKMKoodeksiInForceOn .laplandUniversity1979 { year := 1990, month := 8, day := 1 } = true ∧
    isOKMKoodeksiInForceOn .finnishRussianSchool1977 { year := 1977, month := 8, day := 1 } = true := by
  decide

theorem case225_plm_code_reservists_cross_and_academies :
    isPLMKoodeksiInForceOn .reservistsCross1982 { year := 1982, month := 10, day := 1 } = true ∧
    isPLMKoodeksiInForceOn .officersMeritMedal1983 { year := 1991, month := 3, day := 1 } = true ∧
    isPLMKoodeksiInForceOn .militaryAcademies1974 { year := 1991, month := 7, day := 1 } = true := by
  decide

theorem case226_vnk_code_national_parks_and_veterans :
    isVNKKoodeksiInForceOn .nationalParksAct1981 { year := 2023, month := 6, day := 1 } = true ∧
    isVNKKoodeksiInForceOn .warVeteransPension1982 { year := 1982, month := 7, day := 1 } = true ∧
    isVNKKoodeksiInForceOn .townPlanningSurvey1982 { year := 1982, month := 7, day := 1 } = true := by
  decide

theorem case227_code_expansion_total_is_2000 :
    oikeusministerioKoodeksiStatutes.length +
    tyoJaElinkeinoministerioKoodeksiStatutes.length +
    maaJaMetsatalousministerioKoodeksiStatutes.length +
    sosiaaliJaTerveysministerioKoodeksiStatutes.length +
    valtiovarainministerioKoodeksiStatutes.length +
    ymparistoministerioKoodeksiStatutes.length +
    liikenneJaViestintaministerioKoodeksiStatutes.length +
    ulkoministerioKoodeksiStatutes.length +
    sisaministerioKoodeksiStatutes.length +
    opetusJaKulttuuriministerioKoodeksiStatutes.length +
    puolustusministerioKoodeksiStatutes.length +
    valtioneuvostoJaEduskuntaKoodeksiStatutes.length = 2000 := by
  rw [oikeusministerio_koodeksi_rules_and_registry.1,
      tem_koodeksi_rules_and_registry.1,
      mmm_koodeksi_rules_and_registry.1,
      stm_koodeksi_rules_and_registry.1,
      vm_koodeksi_rules_and_registry.1,
      ym_koodeksi_rules_and_registry.1,
      lvm_koodeksi_rules_and_registry.1,
      um_koodeksi_rules_and_registry.1,
      sm_koodeksi_rules_and_registry.1,
      okm_koodeksi_rules_and_registry.1,
      plm_koodeksi_rules_and_registry.1,
      vnk_koodeksi_rules_and_registry.1]

/-! ## Cases 228–240: 2,000-Statute Historical Registry Expansion (13,780 Finlex Statutes Total!) -/

theorem case228_justice_registry_legal_aid_and_maritime_fees :
    isJusticeRekisteriInForceOn .generalLegalAid1973 { year := 1973, month := 9, day := 1 } = true ∧
    isJusticeRekisteriInForceOn .maritimeCodeFees1971 { year := 1992, month := 1, day := 1 } = true := by
  decide

theorem case229_tem_registry_patent_attorneys_and_osh :
    isTEMRekisteriInForceOn .patentAttorneys1969 { year := 1996, month := 2, day := 1 } = true ∧
    isTEMRekisteriInForceOn .oshCouncil1972 { year := 1991, month := 9, day := 1 } = true ∧
    isTEMRekisteriInForceOn .manpowerAdmin1973 { year := 1993, month := 1, day := 1 } = true := by
  decide

theorem case230_mmm_registry_hunting_and_carcass_weighing :
    isMMMRekisteriInForceOn .huntingDecree1962 { year := 1992, month := 8, day := 1 } = true ∧
    isMMMRekisteriInForceOn .carcassWeighing1967 { year := 1990, month := 6, day := 1 } = true := by
  decide

theorem case231_stm_registry_medium_beer_and_accident_insurance :
    isSTMRekisteriInForceOn .mediumBeerDecree1968 { year := 1991, month := 5, day := 15 } = true ∧
    isSTMRekisteriInForceOn .accidentInsuranceSec57Decree1968 { year := 1969, month := 1, day := 1 } = true ∧
    isSTMRekisteriInForceOn .hospitalRadiationLeave1967 { year := 1990, month := 12, day := 1 } = true := by
  decide

theorem case232_vm_registry_ship_tax_and_countercyclical_fund :
    isVMRekisteriInForceOn .shipDutyFreeTaxAct1969 { year := 2027, month := 1, day := 1 } = true ∧
    isVMRekisteriInForceOn .stateCounterCyclicalFund1969 { year := 1989, month := 12, day := 31 } = true ∧
    isVMRekisteriInForceOn .carMotorcycleTaxDecree1967 { year := 1994, month := 3, day := 23 } = true := by
  decide

theorem case233_ym_registry_karkali_reserve_and_housing :
    isYMRekisteriInForceOn .karkaliReserveAct1964 { year := 2023, month := 6, day := 1 } = true ∧
    isYMRekisteriInForceOn .housingProductionDecree1968 { year := 1993, month := 1, day := 1 } = true ∧
    isYMRekisteriInForceOn .municipalHousingLandSubsidy1972 { year := 1972, month := 4, day := 1 } = true := by
  decide

theorem case234_lvm_registry_aviation_and_pirate_radio :
    isLVMRekisteriInForceOn .aviationDecree1968 { year := 1994, month := 6, day := 15 } = true ∧
    isLVMRekisteriInForceOn .offshorePirateRadioAct1962 { year := 1962, month := 8, day := 1 } = true := by
  decide

theorem case235_um_registry_refugee_icerd_and_extradition :
    isUMRekisteriInForceOn .unRefugeeConvention1968 { year := 2004, month := 11, day := 17 } = true ∧
    isUMRekisteriInForceOn .icerdConvention1970 { year := 1994, month := 11, day := 16 } = true ∧
    isUMRekisteriInForceOn .euroExtradition1971 { year := 2002, month := 4, day := 24 } = true ∧
    isUMRekisteriInForceOn .intlConferencePrivilegesAct1973 { year := 1992, month := 1, day := 1 } = true := by
  decide

theorem case236_sm_registry_public_amusements :
    isSMRekisteriInForceOn .publicAmusementsDecree1968 { year := 1969, month := 1, day := 1 } = true := by
  decide

theorem case237_okm_registry_apprenticeship_and_schools :
    isOKMRekisteriInForceOn .apprenticeshipDecree1967 { year := 1991, month := 1, day := 1 } = true ∧
    isOKMRekisteriInForceOn .foreignLangSchools1963 { year := 1996, month := 3, day := 6 } = true ∧
    isOKMRekisteriInForceOn .civicInstitutesAid1963 { year := 1991, month := 2, day := 1 } = true := by
  decide

theorem case238_plm_registry_defence_working_time_and_emblem :
    isPLMRekisteriInForceOn .defenceWorkingTimeAct1970 { year := 1970, month := 6, day := 1 } = true ∧
    isPLMRekisteriInForceOn .frontLineEmblem1969 { year := 1993, month := 2, day := 17 } = true ∧
    isPLMRekisteriInForceOn .conscriptFitness1971 { year := 1991, month := 3, day := 1 } = true := by
  decide

theorem case239_vnk_registry_field_reservation_and_civilian_service :
    isVNKRekisteriInForceOn .fieldReservationAct1969 { year := 1969, month := 4, day := 15 } = true ∧
    isVNKRekisteriInForceOn .unarmedCivilianService1969 { year := 1991, month := 12, day := 31 } = true := by
  decide

theorem case240_registry_expansion_total_is_2000 :
    oikeusministerioRekisteriStatutes.length +
    tyoJaElinkeinoministerioRekisteriStatutes.length +
    maaJaMetsatalousministerioRekisteriStatutes.length +
    sosiaaliJaTerveysministerioRekisteriStatutes.length +
    valtiovarainministerioRekisteriStatutes.length +
    ymparistoministerioRekisteriStatutes.length +
    liikenneJaViestintaministerioRekisteriStatutes.length +
    ulkoministerioRekisteriStatutes.length +
    sisaministerioRekisteriStatutes.length +
    opetusJaKulttuuriministerioRekisteriStatutes.length +
    puolustusministerioRekisteriStatutes.length +
    valtioneuvostoJaEduskuntaRekisteriStatutes.length = 2000 := by
  rw [oikeusministerio_rekisteri_rules_and_registry.1,
      tem_rekisteri_rules_and_registry.1,
      mmm_rekisteri_rules_and_registry.1,
      stm_rekisteri_rules_and_registry.1,
      vm_rekisteri_rules_and_registry.1,
      ym_rekisteri_rules_and_registry.1,
      lvm_rekisteri_rules_and_registry.1,
      um_rekisteri_rules_and_registry.1,
      sm_rekisteri_rules_and_registry.1,
      okm_rekisteri_rules_and_registry.1,
      plm_rekisteri_rules_and_registry.1,
      vnk_rekisteri_rules_and_registry.1]

/-! ## Cases 241–253: 2,000-Statute Historical Digest Expansion (15,780 Finlex Statutes Total!) -/

theorem case241_justice_digest_mortgage_register_and_secrecy :
    isJusticeHakemistoInForceOn .mortgageRegister1955 { year := 1956, month := 1, day := 1 } = true ∧
    isJusticeHakemistoInForceOn .encumbranceCerts1955 { year := 1956, month := 1, day := 1 } = true ∧
    isJusticeHakemistoInForceOn .publicDocsSecrecy1951 { year := 1952, month := 1, day := 1 } = true := by
  decide

theorem case242_tem_digest_economic_defence_and_employment :
    isTEMHakemistoInForceOn .economicDefenceBoard1960 { year := 1997, month := 5, day := 26 } = true ∧
    isTEMHakemistoInForceOn .employmentExchange1959 { year := 1991, month := 6, day := 10 } = true := by
  decide

theorem case243_mmm_digest_land_division_and_meat_inspection :
    isMMMHakemistoInForceOn .planningLandDivision1960 { year := 1991, month := 5, day := 1 } = true ∧
    isMMMHakemistoInForceOn .meatInspection1960 { year := 1994, month := 1, day := 1 } = true ∧
    isMMMHakemistoInForceOn .forestryAssociations1951 { year := 1991, month := 3, day := 1 } = true := by
  decide

theorem case244_stm_digest_border_healthcare_and_pension_foundations :
    isSTMHakemistoInForceOn .borderHealthcareAct1961 { year := 1992, month := 12, day := 1 } = true ∧
    isSTMHakemistoInForceOn .opticiansDecree1961 { year := 1992, month := 12, day := 1 } = true ∧
    isSTMHakemistoInForceOn .pensionFoundations1955 { year := 1991, month := 4, day := 1 } = true ∧
    isSTMHakemistoInForceOn .childBenefitDecree1948 { year := 1991, month := 3, day := 1 } = true := by
  decide

theorem case245_vm_digest_match_tax_and_car_tax :
    isVMHakemistoInForceOn .matchTaxAct1962 { year := 1962, month := 1, day := 1 } = true ∧
    isVMHakemistoInForceOn .carMotorcycleTaxAct1961 { year := 1961, month := 1, day := 1 } = true ∧
    isVMHakemistoInForceOn .stateBondTaxRelief1962 { year := 1962, month := 1, day := 1 } = true := by
  decide

theorem case246_ym_digest_state_nature_reserves_1956 :
    isYMHakemistoInForceOn .stateNatureReservesAct1956 { year := 2026, month := 1, day := 1 } = true := by
  decide

theorem case247_lvm_digest_postal_conventions_and_motor_liability :
    isLVMHakemistoInForceOn .universalPostal1960 { year := 1960, month := 1, day := 1 } = true ∧
    isLVMHakemistoInForceOn .nordicPostalUnion1960 { year := 1960, month := 1, day := 1 } = true ∧
    isLVMHakemistoInForceOn .canalTariff1952 { year := 1952, month := 1, day := 1 } = true ∧
    isLVMHakemistoInForceOn .motorLiabilityLimitsAct1951 { year := 1951, month := 1, day := 1 } = true := by
  decide

theorem case248_um_digest_genocide_convention_and_india_tax :
    isUMHakemistoInForceOn .unGenocideConvention1960 { year := 1998, month := 1, day := 5 } = true ∧
    isUMHakemistoInForceOn .indiaDoubleTaxAct1961 { year := 1961, month := 1, day := 1 } = true ∧
    isUMHakemistoInForceOn .worldBankIDA1961 { year := 1961, month := 1, day := 1 } = true ∧
    isUMHakemistoInForceOn .icaoAmendment1962 { year := 1962, month := 1, day := 1 } = true := by
  decide

theorem case249_sm_digest_border_guard_and_police_posts :
    isSMHakemistoInForceOn .borderGuardPostsAct1952 { year := 1952, month := 1, day := 1 } = true ∧
    isSMHakemistoInForceOn .kuusamoSallaAct1952 { year := 1952, month := 1, day := 1 } = true ∧
    isSMHakemistoInForceOn .policePostsDecree1962 { year := 1962, month := 1, day := 1 } = true := by
  decide

theorem case250_okm_digest_medical_loans_and_tvarminne :
    isOKMHakemistoInForceOn .medicalStudyLoansAbroad1960 { year := 1960, month := 1, day := 1 } = true ∧
    isOKMHakemistoInForceOn .ouluMedicalTeaching1962 { year := 1962, month := 1, day := 1 } = true ∧
    isOKMHakemistoInForceOn .tvarminneStation1962 { year := 1962, month := 1, day := 1 } = true := by
  decide

theorem case251_plm_digest_military_injuries_extension :
    isPLMHakemistoInForceOn .militaryInjuriesExtension1956 { year := 1956, month := 7, day := 1 } = true := by
  decide

theorem case252_vnk_digest_severance_and_prison_merit_cross :
    isVNKHakemistoInForceOn .severanceGrantAct1952 { year := 1954, month := 1, day := 1 } = true ∧
    isVNKHakemistoInForceOn .civilServantTransferAct1947 { year := 1947, month := 12, day := 31 } = true ∧
    isVNKHakemistoInForceOn .prisonMeritCross1957 { year := 2001, month := 8, day := 1 } = true := by
  decide

theorem case253_digest_expansion_total_is_2000 :
    oikeusministerioHakemistoStatutes.length +
    tyoJaElinkeinoministerioHakemistoStatutes.length +
    maaJaMetsatalousministerioHakemistoStatutes.length +
    sosiaaliJaTerveysministerioHakemistoStatutes.length +
    valtiovarainministerioHakemistoStatutes.length +
    ymparistoministerioHakemistoStatutes.length +
    liikenneJaViestintaministerioHakemistoStatutes.length +
    ulkoministerioHakemistoStatutes.length +
    sisaministerioHakemistoStatutes.length +
    opetusJaKulttuuriministerioHakemistoStatutes.length +
    puolustusministerioHakemistoStatutes.length +
    valtioneuvostoJaEduskuntaHakemistoStatutes.length = 2000 := by
  rw [oikeusministerio_hakemisto_rules_and_registry.1,
      tem_hakemisto_rules_and_registry.1,
      mmm_hakemisto_rules_and_registry.1,
      stm_hakemisto_rules_and_registry.1,
      vm_hakemisto_rules_and_registry.1,
      ym_hakemisto_rules_and_registry.1,
      lvm_hakemisto_rules_and_registry.1,
      um_hakemisto_rules_and_registry.1,
      sm_hakemisto_rules_and_registry.1,
      okm_hakemisto_rules_and_registry.1,
      plm_hakemisto_rules_and_registry.1,
      vnk_hakemisto_rules_and_registry.1]

/-! ## Cases 254–266: 4,000-Statute Historical Compendium Expansion (19,780 Finlex Statutes Total!) -/

theorem case254_justice_compendium_bankruptcy_and_akordilaki :
    isJusticeKoosteInForceOn .nordicBankruptcy1934 { year := 1983, month := 5, day := 1 } = true ∧
    isJusticeKoosteInForceOn .compositionAct1932 { year := 1991, month := 1, day := 1 } = true ∧
    isJusticeKoosteInForceOn .intlFamilyLaw1929 { year := 1993, month := 11, day := 1 } = true ∧
    isJusticeKoosteInForceOn .presidentialElection1946 { year := 1946, month := 1, day := 1 } = true := by
  decide

theorem case255_tem_compendium_second_hand_and_mining :
    isTEMKoosteInForceOn .secondHandGoods1941 { year := 1994, month := 1, day := 1 } = true ∧
    isTEMKoosteInForceOn .annualLeavePreservation1945 { year := 1945, month := 1, day := 1 } = true ∧
    isTEMKoosteInForceOn .miningActPriorClaims1943 { year := 1943, month := 1, day := 1 } = true := by
  decide

theorem case256_mmm_compendium_1917_agriculture_and_grain :
    isMMMKoosteInForceOn .boardOfAgriculture1917 { year := 1918, month := 1, day := 1 } = true ∧
    isMMMKoosteInForceOn .breadGrainSupport1945 { year := 1945, month := 1, day := 1 } = true ∧
    isMMMKoosteInForceOn .tempFishingRights1945 { year := 1945, month := 1, day := 1 } = true := by
  decide

theorem case257_stm_compendium_1917_accident_and_pensions :
    isSTMKoosteInForceOn .workersAccidentInsurance1917 { year := 1918, month := 1, day := 1 } = true ∧
    isSTMKoosteInForceOn .nationalPensionsExceptions1945 { year := 1945, month := 1, day := 1 } = true ∧
    isSTMKoosteInForceOn .marineInsuranceRestriction1944 { year := 1944, month := 1, day := 1 } = true := by
  decide

theorem case258_vm_compendium_lapland_partition_and_capital_levy :
    isVMKoosteInForceOn .laplandPartitionAct1925 { year := 1970, month := 1, day := 1 } = true ∧
    isVMKoosteInForceOn .indemnityBondsDecree1943 { year := 1994, month := 1, day := 1 } = true ∧
    isVMKoosteInForceOn .secondCapitalLevy1945 { year := 1945, month := 1, day := 1 } = true ∧
    isVMKoosteInForceOn .homeEstablishmentLoan1945 { year := 1945, month := 1, day := 1 } = true := by
  decide

theorem case259_ym_compendium_1938_nature_reserves_and_housing :
    isYMKoosteInForceOn .natureReservesAct1938 { year := 2005, month := 2, day := 1 } = true ∧
    isYMKoosteInForceOn .stateHousingLoans1943 { year := 1943, month := 1, day := 1 } = true ∧
    isYMKoosteInForceOn .cottagerPlotFencing1937 { year := 1937, month := 1, day := 1 } = true := by
  decide

theorem case260_lvm_compendium_air_routes_and_transport :
    isLVMKoosteInForceOn .motorTransportFleet1943 { year := 1943, month := 1, day := 1 } = true ∧
    isLVMKoosteInForceOn .polandAirRoutes1939 { year := 1939, month := 1, day := 1 } = true ∧
    isLVMKoosteInForceOn .italyNavigationProtocol1941 { year := 1941, month := 1, day := 1 } = true := by
  decide

theorem case261_um_compendium_1939_trade_treaties :
    isUMKoosteInForceOn .foreignMinistryPosts1940 { year := 1940, month := 1, day := 1 } = true ∧
    isUMKoosteInForceOn .franceTradeAgreement1939 { year := 1939, month := 1, day := 1 } = true ∧
    isUMKoosteInForceOn .uruguayTradeTreaty1939 { year := 1939, month := 1, day := 1 } = true := by
  decide

theorem case262_sm_compendium_1917_civil_register_and_fire_fee :
    isSMKoosteInForceOn .civilRegisterDecree1917 { year := 1918, month := 1, day := 1 } = true ∧
    isSMKoosteInForceOn .fireProtectionFee1941 { year := 1941, month := 1, day := 1 } = true ∧
    isSMKoosteInForceOn .evacuatedMunicipalities1944 { year := 1944, month := 1, day := 1 } = true := by
  decide

theorem case263_okm_compendium_church_fund_and_folk_schools :
    isOKMKoosteInForceOn .churchCentralFund1944 { year := 2004, month := 1, day := 1 } = true ∧
    isOKMKoosteInForceOn .folkHighSchoolsAid1944 { year := 1944, month := 1, day := 1 } = true ∧
    isOKMKoosteInForceOn .workersInstitutesAid1944 { year := 1944, month := 1, day := 1 } = true := by
  decide

theorem case264_plm_compendium_conscription_and_wartime_loans :
    isPLMKoosteInForceOn .conscriptsCallUp1945 { year := 1945, month := 1, day := 1 } = true ∧
    isPLMKoosteInForceOn .conscriptionDeferral1945 { year := 1945, month := 1, day := 1 } = true ∧
    isPLMKoosteInForceOn .wartimeConscriptLoans1944 { year := 1944, month := 1, day := 1 } = true := by
  decide

theorem case265_vnk_compendium_1920_ombudsman_and_1917_senate :
    isVNKKoosteInForceOn .ombudsmanRules1920 { year := 1995, month := 1, day := 1 } = true ∧
    isVNKKoosteInForceOn .peatBogExpropriation1942 { year := 1978, month := 1, day := 1 } = true ∧
    isVNKKoosteInForceOn .senateAnnualBudget1917 { year := 1918, month := 1, day := 1 } = true := by
  decide

theorem case266_compendium_expansion_total_is_4000 :
    oikeusministerioKoosteStatutes.length +
    tyoJaElinkeinoministerioKoosteStatutes.length +
    maaJaMetsatalousministerioKoosteStatutes.length +
    sosiaaliJaTerveysministerioKoosteStatutes.length +
    valtiovarainministerioKoosteStatutes.length +
    ymparistoministerioKoosteStatutes.length +
    liikenneJaViestintaministerioKoosteStatutes.length +
    ulkoministerioKoosteStatutes.length +
    sisaministerioKoosteStatutes.length +
    opetusJaKulttuuriministerioKoosteStatutes.length +
    puolustusministerioKoosteStatutes.length +
    valtioneuvostoJaEduskuntaKoosteStatutes.length = 4000 := by
  rw [oikeusministerio_kooste_rules_and_registry.1,
      tem_kooste_rules_and_registry.1,
      mmm_kooste_rules_and_registry.1,
      stm_kooste_rules_and_registry.1,
      vm_kooste_rules_and_registry.1,
      ym_kooste_rules_and_registry.1,
      lvm_kooste_rules_and_registry.1,
      um_kooste_rules_and_registry.1,
      sm_kooste_rules_and_registry.1,
      okm_kooste_rules_and_registry.1,
      plm_kooste_rules_and_registry.1,
      vnk_kooste_rules_and_registry.1]

/-! ## Cases 267–279: 4,000-Statute Official Decisions & Annals Expansion (23,780 Finlex Statutes Total!) -/

theorem case267_justice_annals_supreme_court_and_seats :
    isJusticeVuosikirjaInForceOn .supremeCourtRules1994 { year := 1994, month := 9, day := 1 } = true ∧
    isJusticeVuosikirjaInForceOn .parliamentarySeats1998 { year := 1998, month := 11, day := 1 } = true ∧
    isJusticeVuosikirjaInForceOn .countyAdminCourts1997 { year := 1997, month := 9, day := 1 } = true := by
  decide

theorem case268_tem_annals_energy_label_and_stockpile :
    isTEMVuosikirjaInForceOn .applianceEnergyLabel1998 { year := 1998, month := 12, day := 28 } = true ∧
    isTEMVuosikirjaInForceOn .stockpileProgramme1999 { year := 1999, month := 2, day := 3 } = true ∧
    isTEMVuosikirjaInForceOn .hazardousChemicalsStation1998 { year := 1998, month := 7, day := 1 } = true := by
  decide

theorem case269_mmm_annals_reindeer_and_handicap_support :
    isMMMVuosikirjaInForceOn .reindeerSupport1999 { year := 1999, month := 5, day := 5 } = true ∧
    isMMMVuosikirjaInForceOn .naturalHandicapSupport1999 { year := 1999, month := 11, day := 17 } = true ∧
    isMMMVuosikirjaInForceOn .beekeepingSupport1999 { year := 1999, month := 11, day := 10 } = true := by
  decide

theorem case270_stm_annals_myel_and_pharmacy_fees :
    isSTMVuosikirjaInForceOn .myelBaseRate1999 { year := 2000, month := 1, day := 1 } = true ∧
    isSTMVuosikirjaInForceOn .pharmacyFeeBrackets1999 { year := 1999, month := 2, day := 1 } = true ∧
    isSTMVuosikirjaInForceOn .telPensionSolvency1998 { year := 1999, month := 1, day := 1 } = true := by
  decide

theorem case271_vm_annals_eu_coins_and_property_tax :
    isVMVuosikirjaInForceOn .euPresidencyCoins1999 { year := 1999, month := 6, day := 1 } = true ∧
    isVMVuosikirjaInForceOn .compensatoryFinesCap1999 { year := 2000, month := 1, day := 1 } = true ∧
    isVMVuosikirjaInForceOn .propertyTaxDueDates1999 { year := 1999, month := 3, day := 15 } = true := by
  decide

theorem case272_ym_annals_housing_and_golden_eagle :
    isYMVuosikirjaInForceOn .housingAllowanceBases1999 { year := 2000, month := 1, day := 1 } = true ∧
    isYMVuosikirjaInForceOn .goldenEagleDamage1999 { year := 1999, month := 4, day := 1 } = true ∧
    isYMVuosikirjaInForceOn .wasteShipmentsPlan1998 { year := 1998, month := 8, day := 1 } = true ∧
    isYMVuosikirjaInForceOn .shootingRangeNoise1997 { year := 1997, month := 3, day := 1 } = true := by
  decide

theorem case273_lvm_annals_telecom_and_tv_fees :
    isLVMVuosikirjaInForceOn .televisionFees1999 { year := 2000, month := 7, day := 1 } = true ∧
    isLVMVuosikirjaInForceOn .telecomInterconnection1997 { year := 1998, month := 1, day := 1 } = true ∧
    isLVMVuosikirjaInForceOn .aviationAuthorityFees1993 { year := 1993, month := 3, day := 15 } = true := by
  decide

theorem case274_um_annals_chemical_weapons_and_eea :
    isUMVuosikirjaInForceOn .chemicalWeapons1997 { year := 1997, month := 12, day := 15 } = true ∧
    isUMVuosikirjaInForceOn .missionDecisionAuthority1997 { year := 1997, month := 3, day := 1 } = true ∧
    isUMVuosikirjaInForceOn .eeaAgreementAnnexes1994 { year := 1994, month := 12, day := 1 } = true := by
  decide

theorem case275_sm_annals_police_orders_and_provinces :
    isSMVuosikirjaInForceOn .policeMovementOrder1999 { year := 1999, month := 4, day := 1 } = true ∧
    isSMVuosikirjaInForceOn .mikkeliAnttolaMerger1999 { year := 2001, month := 1, day := 1 } = true ∧
    isSMVuosikirjaInForceOn .provincesReform1997 { year := 1997, month := 9, day := 1 } = true := by
  decide

theorem case276_okm_annals_unit_prices_and_copyright_levy :
    isOKMVuosikirjaInForceOn .educationUnitPrices1999 { year := 2000, month := 1, day := 1 } = true ∧
    isOKMVuosikirjaInForceOn .blankMediaCopyrightLevy1998 { year := 1999, month := 1, day := 1 } = true ∧
    isOKMVuosikirjaInForceOn .studentAidAmounts1997 { year := 1998, month := 1, day := 1 } = true := by
  decide

theorem case277_plm_annals_induction_and_defence_exports :
    isPLMVuosikirjaInForceOn .conscriptInduction2001 { year := 1999, month := 2, day := 15 } = true ∧
    isPLMVuosikirjaInForceOn .defenceExportTransit1997 { year := 1997, month := 3, day := 15 } = true ∧
    isPLMVuosikirjaInForceOn .territorialSurveillance1994 { year := 1994, month := 5, day := 1 } = true := by
  decide

theorem case278_vnk_annals_bank_of_finland_and_electors :
    isVNKVuosikirjaInForceOn .bofBanknoteDemonetization1993 { year := 1994, month := 1, day := 1 } = true ∧
    isVNKVuosikirjaInForceOn .bofCurrencyAct1993 { year := 1994, month := 1, day := 1 } = true ∧
    isVNKVuosikirjaInForceOn .presidentialElectors1988 { year := 1988, month := 2, day := 1 } = true := by
  decide

theorem case279_annals_expansion_total_is_4000 :
    oikeusministerioVuosikirjaStatutes.length +
    tyoJaElinkeinoministerioVuosikirjaStatutes.length +
    maaJaMetsatalousministerioVuosikirjaStatutes.length +
    sosiaaliJaTerveysministerioVuosikirjaStatutes.length +
    valtiovarainministerioVuosikirjaStatutes.length +
    ymparistoministerioVuosikirjaStatutes.length +
    liikenneJaViestintaministerioVuosikirjaStatutes.length +
    ulkoministerioVuosikirjaStatutes.length +
    sisaministerioVuosikirjaStatutes.length +
    opetusJaKulttuuriministerioVuosikirjaStatutes.length +
    puolustusministerioVuosikirjaStatutes.length +
    valtioneuvostoJaEduskuntaVuosikirjaStatutes.length = 4000 := by
  rw [oikeusministerio_vuosikirja_rules_and_registry.1,
      tem_vuosikirja_rules_and_registry.1,
      mmm_vuosikirja_rules_and_registry.1,
      stm_vuosikirja_rules_and_registry.1,
      vm_vuosikirja_rules_and_registry.1,
      ym_vuosikirja_rules_and_registry.1,
      lvm_vuosikirja_rules_and_registry.1,
      um_vuosikirja_rules_and_registry.1,
      sm_vuosikirja_rules_and_registry.1,
      okm_vuosikirja_rules_and_registry.1,
      plm_vuosikirja_rules_and_registry.1,
      vnk_vuosikirja_rules_and_registry.1]

/-! ## Cases 280–292: 4,000-Statute Chronicle Decisions Expansion (27,780 Finlex Statutes Total!) -/

theorem case280_justice_chronicle_seats_and_elections :
    isJusticeAikakirjaInForceOn .parliamentarySeats1971 { year := 1971, month := 1, day := 1 } = true ∧
    isJusticeAikakirjaInForceOn .municipalElectionForm1972 { year := 1972, month := 1, day := 1 } = true ∧
    isJusticeAikakirjaInForceOn .loviisaTownCourt1970 { year := 1970, month := 1, day := 1 } = true := by
  decide

theorem case281_tem_chronicle_mines_and_energy_crisis :
    isTEMAikakirjaInForceOn .mineHoistingSafety1969 { year := 1995, month := 11, day := 1 } = true ∧
    isTEMAikakirjaInForceOn .shipRegisterDistricts1956 { year := 1992, month := 11, day := 1 } = true ∧
    isTEMAikakirjaInForceOn .stateEnergyConservation1973 { year := 1973, month := 1, day := 1 } = true := by
  decide

theorem case282_mmm_chronicle_fishing_and_grain :
    isMMMAikakirjaInForceOn .fishingVesselMarks1972 { year := 1972, month := 1, day := 1 } = true ∧
    isMMMAikakirjaInForceOn .domesticGrainQuality1972 { year := 1972, month := 1, day := 1 } = true ∧
    isMMMAikakirjaInForceOn .restrictedWatersFishing1972 { year := 1972, month := 1, day := 1 } = true := by
  decide

theorem case283_stm_chronicle_myel_yel_and_alcohol :
    isSTMAikakirjaInForceOn .myelYelSec11Decision1969 { year := 2005, month := 1, day := 1 } = true ∧
    isSTMAikakirjaInForceOn .alcoholImportRestrict1968 { year := 1992, month := 6, day := 15 } = true ∧
    isSTMAikakirjaInForceOn .pensionMunicipalGroup1972 { year := 1972, month := 1, day := 1 } = true := by
  decide

theorem case284_vm_chronicle_receivables_and_tax_units :
    isVMAikakirjaInForceOn .trivialStateReceivables1950 { year := 2002, month := 1, day := 1 } = true ∧
    isVMAikakirjaInForceOn .advanceTaxUnitRates1972 { year := 1972, month := 1, day := 1 } = true ∧
    isVMAikakirjaInForceOn .farmTaxValuationBases1972 { year := 1972, month := 1, day := 1 } = true := by
  decide

theorem case285_ym_chronicle_housing_interest_and_shares :
    isYMAikakirjaInForceOn .housingLandInterestRate1972 { year := 1972, month := 1, day := 1 } = true ∧
    isYMAikakirjaInForceOn .housingShareRedemption1971 { year := 1971, month := 1, day := 1 } = true ∧
    isYMAikakirjaInForceOn .stateHousingLoansInterest1966 { year := 1966, month := 1, day := 1 } = true := by
  decide

theorem case286_lvm_chronicle_roads_and_pilotage :
    isLVMAikakirjaInForceOn .publicRoadsLoans1971 { year := 1971, month := 7, day := 1 } = true ∧
    isLVMAikakirjaInForceOn .pilotageDistricts1972 { year := 1972, month := 1, day := 1 } = true ∧
    isLVMAikakirjaInForceOn .maritimeDistricts1972 { year := 1972, month := 1, day := 1 } = true := by
  decide

theorem case287_um_chronicle_markka_par_value_and_degerby :
    isUMAikakirjaInForceOn .markkaIntlParValue1967 { year := 1967, month := 1, day := 1 } = true ∧
    isUMAikakirjaInForceOn .degerbyTransferInkoo1956 { year := 1956, month := 1, day := 1 } = true ∧
    isUMAikakirjaInForceOn .armisticeCompensation1946 { year := 1946, month := 1, day := 1 } = true := by
  decide

theorem case288_sm_chronicle_rent_mediation_and_transfers :
    isSMAikakirjaInForceOn .helsinkiRentMediation1972 { year := 1972, month := 1, day := 1 } = true ∧
    isSMAikakirjaInForceOn .constituencyAssoc1972 { year := 1972, month := 1, day := 1 } = true ∧
    isSMAikakirjaInForceOn .pohjaslahtiTransfer1972 { year := 1972, month := 1, day := 1 } = true := by
  decide

theorem case289_okm_chronicle_peruskoulu_and_tampere_med :
    isOKMAikakirjaInForceOn .peruskouluTeachers1972 { year := 1972, month := 1, day := 1 } = true ∧
    isOKMAikakirjaInForceOn .tampereMedicineFaculty1972 { year := 1972, month := 1, day := 1 } = true ∧
    isOKMAikakirjaInForceOn .publicLibraryStandards1972 { year := 1972, month := 1, day := 1 } = true := by
  decide

theorem case290_plm_chronicle_induction_and_military_pensions :
    isPLMAikakirjaInForceOn .conscriptsInduction1972 { year := 1972, month := 1, day := 1 } = true ∧
    isPLMAikakirjaInForceOn .militaryPensionLocality1972 { year := 1972, month := 1, day := 1 } = true ∧
    isPLMAikakirjaInForceOn .militaryEqualizationGrant1971 { year := 1971, month := 1, day := 1 } = true := by
  decide

theorem case291_vnk_chronicle_currency_act_and_sugar :
    isVNKAikakirjaInForceOn .currencyActEnforcement1972 { year := 1972, month := 1, day := 1 } = true ∧
    isVNKAikakirjaInForceOn .bofCurrencyApplication1972 { year := 1972, month := 1, day := 1 } = true ∧
    isVNKAikakirjaInForceOn .domesticSugarSecurity1973 { year := 1973, month := 1, day := 1 } = true := by
  decide

theorem case292_chronicle_expansion_total_is_4000 :
    oikeusministerioAikakirjaStatutes.length +
    tyoJaElinkeinoministerioAikakirjaStatutes.length +
    maaJaMetsatalousministerioAikakirjaStatutes.length +
    sosiaaliJaTerveysministerioAikakirjaStatutes.length +
    valtiovarainministerioAikakirjaStatutes.length +
    ymparistoministerioAikakirjaStatutes.length +
    liikenneJaViestintaministerioAikakirjaStatutes.length +
    ulkoministerioAikakirjaStatutes.length +
    sisaministerioAikakirjaStatutes.length +
    opetusJaKulttuuriministerioAikakirjaStatutes.length +
    puolustusministerioAikakirjaStatutes.length +
    valtioneuvostoJaEduskuntaAikakirjaStatutes.length = 4000 := by
  rw [oikeusministerio_aikakirja_rules_and_registry.1,
      tem_aikakirja_rules_and_registry.1,
      mmm_aikakirja_rules_and_registry.1,
      stm_aikakirja_rules_and_registry.1,
      vm_aikakirja_rules_and_registry.1,
      ym_aikakirja_rules_and_registry.1,
      lvm_aikakirja_rules_and_registry.1,
      um_aikakirja_rules_and_registry.1,
      sm_aikakirja_rules_and_registry.1,
      okm_aikakirja_rules_and_registry.1,
      plm_aikakirja_rules_and_registry.1,
      vnk_aikakirja_rules_and_registry.1]

/-! ## Cases 293–305: 4,000-Statute Ledger Expansion (31,780 Finlex Statutes Total!) -/

theorem case293_justice_ledger_lahti_and_rovaniemi :
    isJusticeLuetteloInForceOn .lahtiTownCourt1944 { year := 1944, month := 1, day := 1 } = true ∧
    isJusticeLuetteloInForceOn .rovaniemiDistrict1943 { year := 1943, month := 1, day := 1 } = true ∧
    isJusticeLuetteloInForceOn .prisonerPardon1943 { year := 1943, month := 1, day := 1 } = true := by
  decide

theorem case294_tem_ledger_2026_repeals_and_paper_standards :
    isTEMLuetteloInForceOn .labourCouncilRepeal2026 { year := 2027, month := 1, day := 1 } = true ∧
    isTEMLuetteloInForceOn .cooperationOmbudsmanRepeal2026 { year := 2027, month := 1, day := 1 } = true ∧
    isTEMLuetteloInForceOn .paperStandardSizes1942 { year := 1944, month := 1, day := 1 } = true := by
  decide

theorem case295_mmm_ledger_2026_asf_and_1917_grain :
    isMMMLuetteloInForceOn .foodAuthASFZoneOct2026 { year := 2026, month := 10, day := 29 } = true ∧
    isMMMLuetteloInForceOn .foodAuthASFZoneAug2026 { year := 2026, month := 8, day := 13 } = true ∧
    isMMMLuetteloInForceOn .senateGrainRegulation1917 { year := 1917, month := 10, day := 24 } = true := by
  decide

theorem case296_stm_ledger_1917_alcohol_and_maternity :
    isSTMLuetteloInForceOn .senateAlcoholOrder1917 { year := 1917, month := 10, day := 4 } = true ∧
    isSTMLuetteloInForceOn .maternityGrantCeiling1943 { year := 1943, month := 1, day := 1 } = true ∧
    isSTMLuetteloInForceOn .nationalPensionsExcept1943 { year := 1943, month := 1, day := 1 } = true := by
  decide

theorem case297_vm_ledger_2026_russia_tax_termination :
    isVMLuetteloInForceOn .russiaTaxTreatyTermination2026 { year := 2026, month := 7, day := 1 } = true ∧
    isVMLuetteloInForceOn .taxPrepaymentDecision1943 { year := 1943, month := 1, day := 1 } = true ∧
    isVMLuetteloInForceOn .indemnityBondsTax1943 { year := 1943, month := 1, day := 1 } = true := by
  decide

theorem case298_ym_ledger_town_plans_and_housing_loans :
    isYMLuetteloInForceOn .townPlanSymbols1943 { year := 1943, month := 1, day := 1 } = true ∧
    isYMLuetteloInForceOn .buildingAdminDistricts1943 { year := 1943, month := 1, day := 1 } = true ∧
    isYMLuetteloInForceOn .familyHousingLoans1943 { year := 1943, month := 1, day := 1 } = true := by
  decide

theorem case299_lvm_ledger_2026_hns_maritime_liability :
    isLVMLuetteloInForceOn .hnsMaritimeLiability2026 { year := 2027, month := 11, day := 29 } = true ∧
    isLVMLuetteloInForceOn .stateMotorTransport1943 { year := 1943, month := 1, day := 1 } = true ∧
    isLVMLuetteloInForceOn .railwayTimberOffice1943 { year := 1943, month := 1, day := 1 } = true := by
  decide

theorem case300_um_ledger_1917_export_and_industrial_property :
    isUMLuetteloInForceOn .senateExportControl1917 { year := 1917, month := 10, day := 26 } = true ∧
    isUMLuetteloInForceOn .industrialPropertyUnion1942 { year := 1942, month := 1, day := 1 } = true ∧
    isUMLuetteloInForceOn .foreignCurrencyRates1943 { year := 1943, month := 1, day := 1 } = true := by
  decide

theorem case301_sm_ledger_1944_municipal_transfers :
    isSMLuetteloInForceOn .lietoMaariaDistricts1944 { year := 1944, month := 1, day := 1 } = true ∧
    isSMLuetteloInForceOn .messukylaTampere1944 { year := 1944, month := 1, day := 1 } = true ∧
    isSMLuetteloInForceOn .tuusulaKerava1944 { year := 1944, month := 1, day := 1 } = true := by
  decide

theorem case302_okm_ledger_teachers_and_religious_communities :
    isOKMLuetteloInForceOn .ruralSchoolTeachers1943 { year := 1943, month := 1, day := 1 } = true ∧
    isOKMLuetteloInForceOn .adventistChurchReg1943 { year := 1943, month := 1, day := 1 } = true ∧
    isOKMLuetteloInForceOn .parishClergyAllowance1943 { year := 1943, month := 1, day := 1 } = true := by
  decide

theorem case303_plm_ledger_demobilisation_and_requisition :
    isPLMLuetteloInForceOn .demobilisedSeverancePay1944 { year := 1944, month := 1, day := 1 } = true ∧
    isPLMLuetteloInForceOn .requisitionedVehicles1943 { year := 1943, month := 1, day := 1 } = true ∧
    isPLMLuetteloInForceOn .wartimeStatePosts1943 { year := 1943, month := 1, day := 1 } = true := by
  decide

theorem case304_vnk_ledger_1917_senate_decisions :
    isVNKLuetteloInForceOn .senateFoodBoard1917 { year := 1917, month := 12, day := 1 } = true ∧
    isVNKLuetteloInForceOn .senateSterilisedMilk1917 { year := 1917, month := 11, day := 8 } = true ∧
    isVNKLuetteloInForceOn .senateJyvaskylaPay1917 { year := 1917, month := 1, day := 1 } = true := by
  decide

theorem case305_ledger_expansion_total_is_4000 :
    oikeusministerioLuetteloStatutes.length +
    tyoJaElinkeinoministerioLuetteloStatutes.length +
    maaJaMetsatalousministerioLuetteloStatutes.length +
    sosiaaliJaTerveysministerioLuetteloStatutes.length +
    valtiovarainministerioLuetteloStatutes.length +
    ymparistoministerioLuetteloStatutes.length +
    liikenneJaViestintaministerioLuetteloStatutes.length +
    ulkoministerioLuetteloStatutes.length +
    sisaministerioLuetteloStatutes.length +
    opetusJaKulttuuriministerioLuetteloStatutes.length +
    puolustusministerioLuetteloStatutes.length +
    valtioneuvostoJaEduskuntaLuetteloStatutes.length = 4000 := by
  rw [oikeusministerio_luettelo_rules_and_registry.1,
      tem_luettelo_rules_and_registry.1,
      mmm_luettelo_rules_and_registry.1,
      stm_luettelo_rules_and_registry.1,
      vm_luettelo_rules_and_registry.1,
      ym_luettelo_rules_and_registry.1,
      lvm_luettelo_rules_and_registry.1,
      um_luettelo_rules_and_registry.1,
      sm_luettelo_rules_and_registry.1,
      okm_luettelo_rules_and_registry.1,
      plm_luettelo_rules_and_registry.1,
      vnk_luettelo_rules_and_registry.1]

/-! ## Architectural Integration Cases (306–315): Temporal Versioning, Contextual Deontic Conflicts,
    Open-Texture Standards, Exact Rational Accrual, and Proof-Carrying Legal Judgments -/

theorem case306_tsl_2026_amendment_impact_and_calendar_trial :
    let f : IndividualTerminationFactsV2 := {
      properReasonEstablished := true
      weightyReasonEstablished := false
      discriminatory := false
      warningGivenOrUnnecessary := true
    }
    isIndividualTerminationLawfulOn { year := 2025, month := 12, day := 31 } f = false ∧
    isIndividualTerminationLawfulOn { year := 2026, month := 1, day := 1 } f = true ∧
    isTrialPeriodValidOn { year := 2026, month := 1, day := 1 }
      { year := 2026, month := 7, day := 1 } none 0 = true ∧
    summaryCancellationDeadlineOn { year := 2026, month := 12, day := 10 } =
      { year := 2026, month := 12, day := 28 } := by
  decide

theorem case307_pl106_pl107_contextual_conflict_forum_and_severity :
    let constNorm : ContextualNorm Unit String := {
      id := "PL-12", source := { statute := Statutes.perustuslaki, sectionNum := "12 §" }
      validity := { validFrom := { year := 2000, month := 3, day := 1 } }
      enactedOn := { year := 1999, month := 6, day := 11 }
      act := "publish", applies := fun _ => true, modality := .permitted
    }
    let actNorm : ContextualNorm Unit String := {
      id := "Act-ban", source := { statute := Statutes.hallintolaki, sectionNum := "1 §" }
      validity := { validFrom := { year := 2004, month := 1, day := 1 } }
      enactedOn := { year := 2003, month := 6, day := 6 }
      act := "publish", applies := fun _ => true, modality := .forbidden
    }
    let d : Date := { year := 2026, month := 6, day := 1 }
    (evaluateConstitutionalConflict constNorm actNorm () d .courtOfLaw .manifest).value =
      .firstPrevails .pl106ConstitutionalPrimacy ∧
    (evaluateConstitutionalConflict constNorm actNorm () d .administrativeAuthority .manifest).value =
      .conformingInterpretationRequired ∧
    (evaluateConstitutionalConflict constNorm actNorm () d .courtOfLaw .ordinary).value =
      .conformingInterpretationRequired := by
  decide

theorem case308_rikoslaki_limitation_floor_and_withdrawal_non_shortening :
    prosecutionLimitation .over8YearsFixed .environmentalOffence = .years 20 ∧
    prosecutionLimitation .fineOrUpTo1Year .environmentalOffence = .years 10 ∧
    (withdrawalDeadline { year := 2026, month := 6, day := 10 } true none ≤
     withdrawalDeadline { year := 2026, month := 6, day := 10 } false
       (some { year := 2026, month := 5, day := 1 })) := by
  refine ⟨by decide, by decide, omission_never_shortens_withdrawal_deadline _ _⟩

theorem case309_korkolaki_consumer_notice_gate_and_rational_interest :
    defaultInterestStartDateChecked none
      { year := 2026, month := 3, day := 1 }
      { year := 2026, month := 3, day := 3 } true none = .blockedMissingConsumerNotice ∧
    accrueInterestPeriodsCents (euros 10000)
      [{ overdueDays := 90, annualRateBps := 1050, daysInYear := 365 },
       { overdueDays := 90, annualRateBps := 950,  daysInYear := 365 }] .floor = 49315 := by
  decide

theorem case310_tuloverolaki_combined_no_cliff_and_vat_exemption :
    corporateTaxRateBpsChecked 2013 = none ∧
    corporateTaxRateBpsChecked 2027 = some 1800 ∧
    computeTransactionVAT
      { currentYearTurnoverCents := euros 15000, previousYearTurnoverCents := euros 18000 }
      (euros 100) .standard25_5 = .exemptSmallBusiness (euros 100) := by
  decide

theorem case311_perintokaari_general_conservation_and_ositus_symmetry :
    let deepTree : List DescendantBranch :=
      [.living 1, .predeceased [.living 21, .predeceased [.living 221, .living 222, .living 223]]]
    let total := sumShares ((distributeFirstParentela deepTree).map Prod.snd)
    total.num = total.den ∧
    (computeOsitusSymmetric
      { netPropertyCents := euros 200000, isDeceased := true }
      { netPropertyCents := euros 500000, isDeceased := false }).tasinkoFromBToA = 0 := by
  refine ⟨distributeFirstParentela_conserves_estate _ (by decide), by decide⟩

theorem case312_oiktl_strong_vs_weak_invalidity_and_kko_2001_27 :
    checkStructuredValidity
      { ground := .violentDuress28, causedByThirdParty := true,
        counterpartyInGoodFaith := true, notifiedTimelyAfterDuress := true } =
      .invalid "OikTL 28 § (törkeä pakko / strong invalidity)" ∧
    checkStructuredValidity
      { ground := .fraud30, causedByThirdParty := true, counterpartyInGoodFaith := true } = .valid ∧
    kko_2001_27_permitsAdjustment
      { commercialB2BContract := true, riskExpresslyAllocatedByContract := true,
        riskMaterializationWasForeseeable := true } = false := by
  decide

theorem case313_open_texture_tort_and_cover_purchase_guards :
    assessHarmCompensabilityV2 .pureEconomicLoss {} = .requiresJudicialWeightyReasonsAssessment ∧
    allocateWorkplaceTortWithReasons .intentional .propertyDamage {} true =
      .employerPrimary_EmployeeMitigated ∧
    coverPurchaseDiffChecked (euros 1000) (euros 1400) false true = none := by
  decide

theorem case314_proof_carrying_judgments_kkv_oyl_ttl :
    (evaluateKKVMergerJurisdiction
      { party1FinlandMEur := 200, party2FinlandMEur := 150, fallsUnderEUMergerControl := true }).value =
      .euExclusiveOneStopShop ∧
    (evaluateDistributionDecision
      { unrestrictedEquityCents := euros 500000, proposedDistributionCents := euros 100000,
        wouldBeInsolvent := true }).value = .unlawfulInsolvencyOnly ∧
    satisfiesWorkConditionInWindow 12 30 0 = false ∧
    satisfiesWorkConditionInWindow 12 30 6 = true := by
  decide

theorem case315_temporal_lifecycle_and_semantic_repeal :
    isVMRekisteriInForceOn .shipDutyFreeTaxAct1969 { year := 2026, month := 12, day := 31 } = true ∧
    isShipDutyFree2027AmendmentEffectiveOn { year := 2026, month := 12, day := 31 } = false ∧
    isStatuteActiveOn "400/2004" labourCouncilAct2004Lifecycle [labourCouncilRepealEdge]
      { year := 2026, month := 12, day := 31 } = true ∧
    isStatuteActiveOn "400/2004" labourCouncilAct2004Lifecycle [labourCouncilRepealEdge]
      { year := 2027, month := 1, day := 1 } = false := by
  decide

/-! ## Ring 33 (Cases 316–328): 4,000-Statute Statutory Roll & Modern Repeal Expansion (31,780 → 35,780) -/

theorem case316_om_roll_parliamentary_library_and_poland_treaty :
    isJusticeRullaInForceOn .parliamentaryLibraryRepeal2021 { year := 2022, month := 1, day := 1 } = true ∧
    isJusticeRullaInForceOn .polandLegalAssistance2021 { year := 2021, month := 10, day := 16 } = true ∧
    isJusticeRullaInForceOn .publicAnnouncementsRepeal2019 { year := 2020, month := 1, day := 1 } = true := by
  decide

theorem case317_tem_roll_training_comp_and_tyokanava_repeal_edge :
    let tyokanavaLife : StatuteLifecycle := {
      enactedOn := { year := 2022, month := 4, day := 1 }
      inForce := { validFrom := { year := 2022, month := 7, day := 1 }, validTo := none }
    }
    isTEMRullaInForceOn .trainingCompensationRepeal2025 { year := 2026, month := 1, day := 1 } = true ∧
    isStatuteActiveOn "242/2022" tyokanavaLife [tyokanavaRepealEdge] { year := 2024, month := 12, day := 31 } = true ∧
    isStatuteActiveOn "242/2022" tyokanavaLife [tyokanavaRepealEdge] { year := 2025, month := 1, day := 1 } = false := by
  decide

theorem case318_mmm_roll_hunting_and_agricultural_repeals :
    isMMMRullaInForceOn .huntingSec43Repeal2020 { year := 2020, month := 5, day := 15 } = true ∧
    isMMMRullaInForceOn .greenhouseCessationRepeal2019 { year := 2019, month := 1, day := 23 } = true ∧
    isMMMRullaInForceOn .grainLoanFundsRepeal2018 { year := 2019, month := 1, day := 1 } = true := by
  decide

theorem case319_stm_roll_2024_adult_edu_and_job_alternation_repeals :
    let adultEduLife : StatuteLifecycle := {
      enactedOn := { year := 2000, month := 12, day := 28 }
      inForce := { validFrom := { year := 2001, month := 8, day := 1 }, validTo := none }
    }
    let jobAltLife : StatuteLifecycle := {
      enactedOn := { year := 2002, month := 12, day := 30 }
      inForce := { validFrom := { year := 2003, month := 1, day := 1 }, validTo := none }
    }
    isStatuteActiveOn "1276/2000" adultEduLife stm2024RepealEdges { year := 2024, month := 5, day := 31 } = true ∧
    isStatuteActiveOn "1276/2000" adultEduLife stm2024RepealEdges { year := 2024, month := 6, day := 1 } = false ∧
    isStatuteActiveOn "1305/2002" jobAltLife stm2024RepealEdges { year := 2024, month := 7, day := 31 } = true ∧
    isStatuteActiveOn "1305/2002" jobAltLife stm2024RepealEdges { year := 2024, month := 8, day := 1 } = false := by
  decide

theorem case320_vm_roll_2027_tax_relief_repeals_and_emu_compact :
    isVMRullaInForceOn .maritimeTaxReliefRepeal2026 { year := 2027, month := 1, day := 1 } = true ∧
    isVMRullaInForceOn .investmentReserveRepeal2026 { year := 2027, month := 1, day := 1 } = true ∧
    isVMRullaInForceOn .emuFiscalCompact2025 { year := 2026, month := 1, day := 1 } = true := by
  decide

theorem case321_ym_roll_ara_and_housing_fund_repeal_edge :
    let araLife : StatuteLifecycle := {
      enactedOn := { year := 2007, month := 1, day := 26 }
      inForce := { validFrom := { year := 2008, month := 1, day := 1 }, validTo := none }
    }
    isYMRullaInForceOn .stateHousingFundRepeal2025 { year := 2026, month := 1, day := 1 } = true ∧
    isStatuteActiveOn "71/2007" araLife [araRepealEdge] { year := 2025, month := 2, day := 28 } = true ∧
    isStatuteActiveOn "71/2007" araLife [araRepealEdge] { year := 2025, month := 3, day := 1 } = false := by
  decide

theorem case322_lvm_roll_road_info_light_cars_and_rail_tax :
    isLVMRullaInForceOn .roadNetworkInfoRepeal2025 { year := 2026, month := 1, day := 1 } = true ∧
    isLVMRullaInForceOn .lightCarActsRepeal2020 { year := 2020, month := 11, day := 1 } = true ∧
    isLVMRullaInForceOn .railwayTaxRepeal2018 { year := 2019, month := 1, day := 1 } = true := by
  decide

theorem case323_um_roll_ottawa_mines_nato_and_echr_protocol15 :
    isUMRullaInForceOn .ottawaMinesWithdrawal2025 { year := 2026, month := 1, day := 10 } = true ∧
    isUMRullaInForceOn .natoClassifiedInfo2023 { year := 2023, month := 8, day := 23 } = true ∧
    isUMRullaInForceOn .echrProtocol15Act2015 { year := 2021, month := 8, day := 1 } = true := by
  decide

theorem case324_sm_roll_police_oil_and_prum_cooperation :
    isSMRullaInForceOn .policeAssistanceRepeal2022 { year := 2023, month := 1, day := 1 } = true ∧
    isSMRullaInForceOn .oilPollutionRepeal2018 { year := 2019, month := 1, day := 1 } = true ∧
    isSMRullaInForceOn .prumCrossBorderCoop2018 { year := 2020, month := 6, day := 1 } = true := by
  decide

theorem case325_okm_roll_universities_church_and_institute :
    isOKMRullaInForceOn .universitiesImpl2017 { year := 2017, month := 12, day := 27 } = true ∧
    isOKMRullaInForceOn .churchLabourInstRepeal2015 { year := 2016, month := 1, day := 1 } = true ∧
    isOKMRullaInForceOn .eastEuropeInstitute2012 { year := 2013, month := 1, day := 1 } = true := by
  decide

theorem case326_plm_roll_nordic_us_defence_and_jw_repeal_edge :
    let jwLife : StatuteLifecycle := {
      enactedOn := { year := 1985, month := 7, day := 12 }
      inForce := { validFrom := { year := 1987, month := 1, day := 1 }, validTo := none }
    }
    isPLMRullaInForceOn .nordicDefenceMaterial2022 { year := 2022, month := 7, day := 30 } = true ∧
    isPLMRullaInForceOn .usReciprocalDefenceProc2019 { year := 2019, month := 10, day := 3 } = true ∧
    isStatuteActiveOn "645/1985" jwLife [jehovahWitnessExemptionRepealEdge] { year := 2019, month := 3, day := 31 } = true ∧
    isStatuteActiveOn "645/1985" jwLife [jehovahWitnessExemptionRepealEdge] { year := 2019, month := 4, day := 1 } = false := by
  decide

theorem case327_vnk_roll_reports_and_parliament_act_repeal :
    isVNKRullaInForceOn .socialHealthReportRepeal2014 { year := 2014, month := 2, day := 1 } = true ∧
    isVNKRullaInForceOn .devCoopReportRepeal2014 { year := 2014, month := 2, day := 1 } = true ∧
    isVNKRullaInForceOn .parliamentActSec61Repeal1994 { year := 1994, month := 8, day := 1 } = true := by
  decide

theorem case328_roll_expansion_total_is_4000 :
    oikeusministerioRullaStatutes.length +
    tyoJaElinkeinoministerioRullaStatutes.length +
    maaJaMetsatalousministerioRullaStatutes.length +
    sosiaaliJaTerveysministerioRullaStatutes.length +
    valtiovarainministerioRullaStatutes.length +
    ymparistoministerioRullaStatutes.length +
    liikenneJaViestintaministerioRullaStatutes.length +
    ulkoministerioRullaStatutes.length +
    sisaministerioRullaStatutes.length +
    opetusJaKulttuuriministerioRullaStatutes.length +
    puolustusministerioRullaStatutes.length +
    valtioneuvostoJaEduskuntaRullaStatutes.length = 4000 := by
  rw [oikeusministerio_rulla_rules_and_registry.1,
      tem_rulla_rules_and_registry.1,
      mmm_rulla_rules_and_registry.1,
      stm_rulla_rules_and_registry.1,
      vm_rulla_rules_and_registry.1,
      ym_rulla_rules_and_registry.1,
      lvm_rulla_rules_and_registry.1,
      um_rulla_rules_and_registry.1,
      sm_rulla_rules_and_registry.1,
      okm_rulla_rules_and_registry.1,
      plm_rulla_rules_and_registry.1,
      vnk_rulla_rules_and_registry.1]

end FinnishLaw.Examples.CaseStudies
