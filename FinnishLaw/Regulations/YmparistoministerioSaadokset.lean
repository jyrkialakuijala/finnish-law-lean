import FinnishLaw.Core.ProvenanceExpandedE
import FinnishLaw.Core.ProvenanceExpandedF
import FinnishLaw.Core.Money

/-!
# Ministry of the Environment Regulations Expansion (70 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes & decrees).
Representative instruments in this ministry module (out of 70 live consolidated statutes):
- Valtioneuvoston asetus asumisoikeustalojen käyttö- ja luovutusrajoitusten merkitsemisestä ja merkintöjen poistamisesta (78/2006): `/akn/fi/act/statute-consolidated/2006/78/fin@20181350`
- Valtioneuvoston asetus aravavuokratalojen purkamiskustannuksiin myönnettävästä avustuksesta (79/2006): `/akn/fi/act/statute-consolidated/2006/79/fin@20200067`
- Ympäristöministeriön asetus asumisoikeussopimuksen kaavasta (794/2003): `/akn/fi/act/statute-consolidated/2003/794/fin@`
- Valtioneuvoston asetus Ruunaan luonnonsuojelualueesta (124/2003): `/akn/fi/act/statute-consolidated/2003/124/fin@`
- Valtioneuvoston asetus vuokra- ja asumisoikeustalojen talouden tervehdyttämisavustuksista (58/2003): `/akn/fi/act/statute-consolidated/2003/58/fin@`
- Valtioneuvoston asetus omapääoma-avustuksista asunnottomien asuttamiseksi (214/2002): `/akn/fi/act/statute-consolidated/2002/214/fin@`
- Valtioneuvoston asetus opiskelija-asuntojen omapääoma-avustuksista (952/2001): `/akn/fi/act/statute-consolidated/2001/952/fin@`
- Asetus Langinkosken luonnonsuojelualueesta (382/1995): `/akn/fi/act/statute-consolidated/1995/382/fin@`
-/

namespace FinnishLaw.Regulations.YmparistoministerioSaadokset

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (70 statutes). -/
def ymparistoministerioSaadoksetStatutes : List StatuteId := [
  Statutes.asumisoikeustalojen_kaytto_luovutusr,
  Statutes.aravavuokratalojen_purkamiskustannuk,
  Statutes.asumisoikeussopimuksen_kaavasta,
  Statutes.ruunaan_luonnonsuojelualueesta,
  Statutes.vuokra_asumisoikeustalojen_talouden,
  Statutes.omapaaoma_avustuksista_asunnottomien,
  Statutes.opiskelija_asuntojen_omapaaoma,
  Statutes.langinkosken_luonnonsuojelualueesta,
  Statutes.aulangon_luonnonsuojelualueesta,
  Statutes.laajalahden_luonnonsuojelualueesta,
  Statutes.uddskatanin_luonnonsuojelualueesta,
  Statutes.meriymparistoneuvottelukunnasta,
  Statutes.espoonlahden_luonnonsuojelualueesta,
  Statutes.komion_luonnonsuojelualueesta,
  Statutes.kirmunharjun_peiliosuon_miemalanharj,
  Statutes.omistamille_alueille_perustetuista,
  Statutes.annjalonjin_luonnonsuojelualueesta,
  Statutes.saanan_luonnonsuojelualueesta,
  Statutes.aineen_esineen_sivutuotteeksi,
  Statutes.muovituotteiden_tuottajien_kunnille,
  Statutes.tiettyihin_jatevirtoihin_kuuluvien,
  Statutes.tiedon_saannista_yleison,
  Statutes.merensuojelusta,
  Statutes.jatteen_muun_aineen_2025_297,
  Statutes.keski_pohjanmaan_maakunnan,
  Statutes.keski_pohjanmaan_maakunnan_2022,
  Statutes.pohjois_karjalan_maakunnan,
  Statutes.etela_karjalan_maakunnan,
  Statutes.etela_savon_maakunnan,
  Statutes.patanajarvenkankaan_luonnonsuojelual,
  Statutes.ita_lapin_luonnonsuojelualueista,
  Statutes.pohjois_pohjanmaan_maakunnan,
  Statutes.natura_verkostoon_kuuluvien,
  Statutes.luonnonsuojelualueiden_perustamiseks,
  Statutes.biosidivalmisteista,
  Statutes.varsinais_maakunnan_luonnonsuojelual,
  Statutes.saimaan_luonnonsuojelualueista,
  Statutes.kalevalapuiston_luonnonsuojelualueis,
  Statutes.meikon_luonnonsuojelualueesta,
  Statutes.koron_alentamisesta_vuokratalolainoj,
  Statutes.asumisoikeushakemuksen_kaavasta,
  Statutes.paastottoman_rakennuksen_tunnuksesta,
  Statutes.etelamannerta_koskevaan_sopimukseen,
  Statutes.maakunta_yleis_asemakaavojen,
  Statutes.ymparistovahinkorahastosta_annetussa,
  Statutes.merialuesuunnittelusta,
  Statutes.arava_korkotukivuokra_asuntojen,
  Statutes.ennen_paivaa_kesakuuta,
  Statutes.ennen_tammikuun_paivaa,
  Statutes.ymparistoministerion_paatos_sisavesi,
  Statutes.alusoljy_aluskemikaalivahinkojen_tor,
  Statutes.asuinrakennusten_asuntojen_korjausto,
  Statutes.asuntolainoitettujen_vuokra_asuntoje,
  Statutes.maksuvaikeuksissa_oleville_asuntovel,
  Statutes.avustuksista_taloudellisissa_vaikeuk,
  Statutes.maatilatalouden_vesiensuojelutoimenp,
  Statutes.asunto_osakeyhtiotalojen_korkotukila,
  Statutes.bensiinin_varastoinnista_jakelusta,
  Statutes.asuntolainoitettujen_korkotuettujen,
  Statutes.ymparistoministerion_paatos_virvoitu,
  Statutes.ymparistonsuojelua_edistavien_invest,
  Statutes.vuokratalon_asunto_osuuskuntatalon,
  Statutes.asuntolainojen_perusparannuslainojen,
  Statutes.melutason_ohjearvoista,
  Statutes.alueellisten_ymparistokeskusten_toim,
  Statutes.asuinhuoneistojen_vuokrien_korotusyl,
  Statutes.oulujarven_retkeilyalueen_perustamis,
  Statutes.rakennuksissa_kaytettavien_energiamu,
  Statutes.asuntolainan_takausmaksusta,
  Statutes.rauhoitettujen_elainten_aiheuttamien_2023_114
]

/-- Valtioneuvoston asetus aravavuokratalojen purkamiskustannuksiin myönnettävästä avustuksesta
    (79/2006) 4 §: ARA demolition grant is capped at 70 % of approved reasonable demolition costs. -/
def maxAravaDemolitionGrantCents (approvedCosts : NatCents) : NatCents :=
  approvedCosts * 70 / 100

/-- Valtioneuvoston asetus opiskelija-asuntojen omapääoma-avustuksista (952/2001) 3 §:
    Student-housing own-capital grant is capped at 5 % of approved renovation/acquisition costs. -/
def maxStudentHousingCapitalGrantCents (approvedCosts : NatCents) : NatCents :=
  approvedCosts * 5 / 100

/-- Valtioneuvoston asetus omapääoma-avustuksista asunnottomien asuttamiseksi (214/2002) 3 §:
    Standard maximum own-capital grant per rental dwelling for housing homeless persons is 8,500 €. -/
def homelessnessHousingBaseGrantCapCents : NatCents := euros 8500

/-- Asetus meriympäristöneuvottelukunnasta (187/1981) 2 §:
    Marine Environment Advisory Board is appointed for 3 years with Chair, Vice-Chair, and ≤ 13
    other members. -/
def marineEnvironmentBoardValid (termYears otherMembers : Nat) : Bool :=
  decide (termYears = 3 ∧ otherMembers ≤ 13)

theorem ym_saadokset_rules_and_registry (costs : NatCents) :
    ymparistoministerioSaadoksetStatutes.length = 70 ∧
    maxStudentHousingCapitalGrantCents costs ≤ maxAravaDemolitionGrantCents costs ∧
    maxAravaDemolitionGrantCents (euros 100000) = euros 70000 ∧
    maxStudentHousingCapitalGrantCents (euros 100000) = euros 5000 ∧
    homelessnessHousingBaseGrantCapCents = euros 8500 ∧
    marineEnvironmentBoardValid 3 13 = true ∧
    marineEnvironmentBoardValid 3 14 = false := by
  refine ⟨rfl, ?_, rfl, rfl, rfl, rfl, rfl⟩
  dsimp only [maxStudentHousingCapitalGrantCents, maxAravaDemolitionGrantCents, NatCents]
  omega

end FinnishLaw.Regulations.YmparistoministerioSaadokset
