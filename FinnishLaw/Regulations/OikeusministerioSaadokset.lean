import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of Justice Regulations & Decrees Expansion (95 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 95 live consolidated statutes):
- Valtioneuvoston asetus saamen kielilain täytäntöönpanosta (108/2004): `/akn/fi/act/statute-consolidated/2004/108/fin@`
- Valtioneuvoston asetus rikosseuraamusalan neuvottelukunnasta (1329/2002): `/akn/fi/act/statute-consolidated/2002/1329/fin@`
- Valtioneuvoston asetus sotilasrikoksia koskevien rangaistussäännösten soveltamisalasta (1153/2000): `/akn/fi/act/statute-consolidated/2000/1153/fin@`
- Vanginkuljetusasetus (165/1954): `/akn/fi/act/statute-consolidated/1954/165/fin@20060509`
- Asetus kaupunginviskaaleista (181/1978): `/akn/fi/act/statute-consolidated/1978/181/fin@19921438`
- Sotilasoikeudenkäyntiasetus (964/1983): `/akn/fi/act/statute-consolidated/1983/964/fin@19921267`
- Löytötavara-asetus (1079/1988): `/akn/fi/act/statute-consolidated/1988/1079/fin@20120524`
- Asetus virkavalasta ja virkavakuutuksesta sekä tuomarinvalasta ja tuomarinvakuutuksesta (1183/1987): `/akn/fi/act/statute-consolidated/1987/1183/fin@20171026`
-/

namespace FinnishLaw.Regulations.OikeusministerioSaadokset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (95 statutes). -/
def oikeusministerioSaadoksetStatutes : List StatuteId := [
  Statutes.saamen_kielilain,
  Statutes.rikosseuraamusalan_neuvottelukunnast,
  Statutes.sotilasrikoksia_koskevien_rangaistus,
  Statutes.vanginkuljetusasetus,
  Statutes.kaupunginviskaaleista,
  Statutes.sotilasoikeudenkayntiasetus,
  Statutes.loytotavara,
  Statutes.virkavalasta_virkavakuutuksesta_tuom,
  Statutes.huoltoa_hoitoa_koskevan_1970,
  Statutes.viranomaisten_toiminnan_julkisuudest,
  Statutes.kansainvalisesta_yhteistoiminnasta_r,
  Statutes.yhdistysrekisteriasetus,
  Statutes.muiden_pohjoismaiden_valisesta,
  Statutes.markkinatuomioistuimesta,
  Statutes.pohjoismaiden_keskeisesta_oikeusavus,
  Statutes.virkamiehilta_vaadittavasta_kielitai,
  Statutes.haastemiesasetus,
  Statutes.yksityisoikeudellista_vaatimusta_kos,
  Statutes.korvauksen_suorittamisesta_toisesta,
  Statutes.ylikuormamaksusta,
  Statutes.liiketoimintakieltorekisterista,
  Statutes.muiden_pohjoismaiden_valisesta_1963,
  Statutes.asiakirjain_lahettamisesta_tuomioist,
  Statutes.julkisista_kuulutuksista_lain,
  Statutes.korkeimman_oikeuden_tyojarjestys,
  Statutes.oikeusministerion_paatos_yleisen,
  Statutes.korkeimman_hallinto_oikeuden,
  Statutes.ulosottolaitoksen_tyojarjestys,
  Statutes.vaarallisten_aineiden_kuljetuksia,
  Statutes.kuluttajien_kannalta_sopimattomasta,
  Statutes.vanhemmuus_elatusasioissa_kaytettavi,
  Statutes.ymparistovahinkomaksujen_kantamisen,
  Statutes.saavutettavista_digitaalisista_palve,
  Statutes.maakuntapaiva_kunnallisvaaleja_neuvo,
  Statutes.uusiutuvien_polttoaineiden_jakeluvel,
  Statutes.ecall_hatapuhelujarjestelman_vaatimu,
  Statutes.yhdistysrekisteria_uskonnollisten_yh,
  Statutes.matkustajalle_matkapalveluyhdistelmi,
  Statutes.erityista_kielitaitoa_edellyttavien,
  Statutes.kuluttajaluoton_todellisesta_vuosiko,
  Statutes.opintososiaalisista_eduista_rikosseu,
  Statutes.kasvinsuojeluaineita_koskevien_halli,
  Statutes.elakkeen_korvaamista_alle,
  Statutes.perintona_saaman_omaisuuden,
  Statutes.oikeusministerion_hallinnonalan_erai,
  Statutes.luotonantajien_luotonvalittajien_amm,
  Statutes.oikeuspalveluviraston_toimipaikoista,
  Statutes.mielenterveyslain_mukaista_hallinnol,
  Statutes.ulkomaisen_tyovoiman_kayton,
  Statutes.lapsen_syntymaa_ilmoituksesta,
  Statutes.oikeusgeneettisesta_vanhemmuustutkim,
  Statutes.oikeuspalveluviraston_toimipaikoista_2024,
  Statutes.tyottomyysturvalain_mukaisten_tehtav,
  Statutes.rikosvahinkolaissa_saadettyjen_raham,
  Statutes.polttoaineen_laadunvalvonnan_hoitami,
  Statutes.tutkintavankiloina_toimivista_vankil,
  Statutes.sisaasioiden_rahastojen_ohjelmia,
  Statutes.ylioppilastutkinnon_ahvenanmaalla,
  Statutes.ahvenanmaan_maakunnalle_ahvenanmaan,
  Statutes.kuluttajaneuvontaa_koskevien_tehtavi,
  Statutes.holhousasioiden_rekisterista,
  Statutes.luotonantajien_luotonvalittajien_amm_2016,
  Statutes.yhdenvertaisuusasioiden_neuvotteluku,
  Statutes.hallinto_oikeuksien_sijaintipaikoist,
  Statutes.hovioikeuksien_sijaintipaikoista_tuo,
  Statutes.kuluttajansuojalain_luvussa_tarkoite,
  Statutes.ilmoituksesta_kaupparekisteriin_yksi,
  Statutes.kulutushyodykesopimusta_puhelinasioi,
  Statutes.kuluttajansuojalain_luvussa_tarkoite_2011,
  Statutes.osamaksusopimuksessa_annettavista_ti,
  Statutes.menettelysta_oikeudenkaynnin_viivast,
  Statutes.terveyden_sairaanhoidon_tehtavien,
  Statutes.vastavuoroisen_tunnustamisen_periaat,
  Statutes.vastavuoroisen_tunnustamisen_periaat_2007,
  Statutes.vantaan_vankilan_perustamisesta,
  Statutes.oikeusministerion_paatos_yleisen_1959,
  Statutes.oikeusministerion_paatos_lainhuuto,
  Statutes.saamelaisasiain_neuvottelukunnasta,
  Statutes.oikeusministerion_paatos_viittauksis,
  Statutes.rikoksen_johdosta_tapahtuvasta_1999_749,
  Statutes.joka_sisaltaa_saannoksia,
  Statutes.rikosvahinkojen_korvaamisesta_varois,
  Statutes.oikeusministerion_paatos_karajaoikeu,
  Statutes.oikeusministerion_paatos_oikeusminis,
  Statutes.oikeusministerion_paatos_vankeusrang,
  Statutes.suojaosuuden_maarasta_maaraajoin,
  Statutes.kuluttajansuojalain_luvussa_tarkoite_2026,
  Statutes.saamen_kielen_toimistosta,
  Statutes.kansanedustajien_paikkojen_jaosta,
  Statutes.alle_vuotiaana_vahinkoa,
  Statutes.suojaosuuden_maarasta_maaraajoin_2025,
  Statutes.karajaoikeuksien_kanslioiden_istunto,
  Statutes.palkkaturvahakemusten_vastaanottamis,
  Statutes.rautatiematkustajien_oikeuksia_poikk,
  Statutes.yhdistetyn_patenttituomioistuimen_pa
]

/-- Löytötavara-asetus (1079/1988) 7 §:
    Statutory finder's reward is 10 % of the found item's fair market value, with a floor of 4 €. -/
def statutoryFindersRewardCents (fairMarketValue : NatCents) : NatCents :=
  max (euros 4) (fairMarketValue * 10 / 100)

/-- Valtioneuvoston asetus rikosseuraamusalan neuvottelukunnasta (1329/2002) 3 §:
    Criminal Sanctions Advisory Board is appointed for 3 years with Chair, Vice-Chair, and ≤ 12
    other members. -/
def criminalSanctionsBoardValid (termYears otherMembers : Nat) : Bool :=
  decide (termYears = 3 ∧ otherMembers ≤ 12)

/-- Yhdistysrekisteriasetus (506/1989) 3 §:
    Certified translator certificate for foreign-language association filings must be submitted
    within 6 months of filing. -/
def associationTranslationDeadlineMet (monthsElapsed : Nat) : Bool :=
  decide (monthsElapsed ≤ 6)

/-- Vanginkuljetusasetus (165/1954) 14 §:
    Prisoner-transport contractor appointment follows a 30-day application period for a term of
    at most 3 years. -/
def prisonerTransportContractValid (applicationDays termYears : Nat) : Bool :=
  decide (applicationDays ≥ 30 ∧ termYears ≤ 3)

theorem oikeusministerio_saadokset_rules_and_registry (val : NatCents) :
    oikeusministerioSaadoksetStatutes.length = 95 ∧
    statutoryFindersRewardCents val ≥ euros 4 ∧
    statutoryFindersRewardCents (euros 20) = euros 4 ∧
    statutoryFindersRewardCents (euros 500) = euros 50 ∧
    criminalSanctionsBoardValid 3 12 = true ∧
    criminalSanctionsBoardValid 3 13 = false ∧
    associationTranslationDeadlineMet 6 = true ∧
    associationTranslationDeadlineMet 7 = false ∧
    prisonerTransportContractValid 30 3 = true := by
  refine ⟨rfl, ?_, rfl, rfl, rfl, rfl, rfl, rfl, rfl⟩
  dsimp only [statutoryFindersRewardCents, euros, NatCents]
  omega

end FinnishLaw.Regulations.OikeusministerioSaadokset
