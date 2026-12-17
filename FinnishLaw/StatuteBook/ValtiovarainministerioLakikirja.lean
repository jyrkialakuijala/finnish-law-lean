import FinnishLaw.Core.ProvenanceExpandedO
import FinnishLaw.Core.ProvenanceExpandedP
import FinnishLaw.Core.ProvenanceExpandedQ
import FinnishLaw.Core.ProvenanceExpandedR
import FinnishLaw.Core.Time

/-!
# Ministry of Finance Statute-Book Expansion (157 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 157 live consolidated statutes):
- Laki väliaikaisesta poikkeuksesta luottolaitostoiminnasta annetun lain 55 §:ään (1687/1995): `/akn/fi/act/statute-consolidated/1995/1687/fin@`
- Laki vuodelta 1996 suoritettavasta sairausvakuutusmaksusta (1361/1995): `/akn/fi/act/statute-consolidated/1995/1361/fin@`
- Asetus valtiontilintarkastajien ja valtiontalouden tarkastusviraston oikeudesta tarkastaa eräitä Suomen ja Euroopan yhteisöjen välisiä varainsiirtoja annetun lain voimaantulosta (354/1995): `/akn/fi/act/statute-consolidated/1995/354/fin@`
- Vuoden 1996 veroasteikkolaki (1388/1995): `/akn/fi/act/statute-consolidated/1995/1388/fin@`
- Laki eräistä väliaikaisista tulleista (1255/1994): `/akn/fi/act/statute-consolidated/1994/1255/fin@19960413`
- Laki eräistä ajoneuvoista suoritettavasta ajoneuvoverosta (135/1994): `/akn/fi/act/statute-consolidated/1994/135/fin@19951555`
- Ajoneuvoveroasetus (312/1994): `/akn/fi/act/statute-consolidated/1994/312/fin@19960011`
- Asetus Hallinnon kehittämiskeskuksesta (825/1994): `/akn/fi/act/statute-consolidated/1994/825/fin@20001091`
-/

namespace FinnishLaw.StatuteBook.ValtiovarainministerioLakikirja

open FinnishLaw.Core

private def valtiovarainministerioLakikirjaStatutesPart1 : List StatuteId := [
  Statutes.valiaikaisesta_poikkeuksesta_luottol,
  Statutes.vuodelta_suoritettavasta_sairausvaku,
  Statutes.valtiontilintarkastajien_valtiontalo,
  Statutes.vuoden_veroasteikkolaki_1995,
  Statutes.valiaikaisista_tulleista,
  Statutes.ajoneuvoista_suoritettavasta_ajoneuv,
  Statutes.ajoneuvoveroasetus,
  Statutes.hallinnon_kehittamiskeskuksesta,
  Statutes.valiaikaisista_tulleista_lain,
  Statutes.ennakkoperinnan_korotuksesta_verotul,
  Statutes.liittymisesta_unioniin_tehtyyn_1994_1542,
  Statutes.eraille_omaisuudenhoitoyhtioille_myo,
  Statutes.aluevaihdosta_oy_hackman,
  Statutes.kiinteistojen_luovuttamisesta_vantaa,
  Statutes.teollisten_investointien_valiaikaise,
  Statutes.aluevaihdosta_helsingin_kaupungin,
  Statutes.vuoden_veroasteikkolaki_1994,
  Statutes.tonttien_myymisesta_kesko,
  Statutes.teleliikenteen_verottamisesta,
  Statutes.kehitysmaista_peraisin_olevien,
  Statutes.tyoterveys_tyoturvallisuusneuvottelu,
  Statutes.indeksilain_soveltamislautakunnasta,
  Statutes.tuotannollisten_investointien_valiai_1993,
  Statutes.talousalueesta_tehdyn_sopimuksen_1993_1394,
  Statutes.talousalueesta_tehtyyn_sopimukseen_1993_1617,
  Statutes.yhtioveron_hyvityksen_kasittelysta,
  Statutes.scopulus_oy_lle,
  Statutes.perinto_lahjaverotuksen_toimittamise,
  Statutes.vuoden_veroasteikkolaki_1993,
  Statutes.valiaikaisesti_maahan_tuotujen,
  Statutes.markan_ulkoista_arvoa,
  Statutes.sahkoverosta,
  Statutes.kiinteistojen_vaihdosta_oulun,
  Statutes.itsenaisyyden_vuotisjuhlan_johdosta,
  Statutes.verohallinnon_virkajarjestelyista,
  Statutes.verohallinnon_virkajarjestelyista_1992,
  Statutes.vuoden_veroasteikkolaki_1992,
  Statutes.valtioneuvoston_oikeudesta_luovuttaa_1992,
  Statutes.valtioneuvoston_oikeudesta_luovuttaa_1992_1232,
  Statutes.liikelaitoksista_lain_mukaisten,
  Statutes.pohjoismaiden_investointipankin_balt,
  Statutes.lisavaltuuksien_antamisesta_asunto,
  Statutes.toisten_lisavaltuuksien_antamisesta,
  Statutes.asunto_olojen_kehittamisrahaston,
  Statutes.lisavaltuuksien_antamisesta_valtione,
  Statutes.finnyards_oy_n,
  Statutes.valtioneuvoston_lainanottovaltuuksis,
  Statutes.kiinteistovaihdosta_postipankki_oy,
  Statutes.kiinteistojen_myynnista_vapo,
  Statutes.valmet_oy_n,
  Statutes.tilastokeskuksesta_1991,
  Statutes.liikevaihtoveroasetus,
  Statutes.arvo_osuusjarjestelmasta_lain,
  Statutes.indeksilain_soveltamislautakunnasta_1991,
  Statutes.rakennushallinnosta,
  Statutes.tullilaitoksen_suoritteista_perittav,
  Statutes.toimenpiteista_henkilostovoimavaroje_1991,
  Statutes.vuodelta_toimitettavassa_valtionvero,
  Statutes.korkeimman_oikeuden_korkeimman_1991,
  Statutes.taloudellisen_tutkimuskeskuksen_suor,
  Statutes.valtiovarainministerion_hallinnonala,
  Statutes.valtiovarainministerion_hallinnonala_1991,
  Statutes.rakennushallinnon_virkojen_perustami,
  Statutes.neuvostoliittoon_viroon_latviaan,
  Statutes.toisten_lisavaltuuksien_antamisesta_1991,
  Statutes.liikelaitoksista_lain_mukaisten_1991,
  Statutes.toisten_lisavaltuuksien_antamisesta_1991_1297,
  Statutes.lisavaltuuksien_antamisesta_valtione_1991,
  Statutes.asunto_olojen_kehittamisrahaston_1991,
  Statutes.pohjoismaiden_investointipankille_ta,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1991,
  Statutes.vtt_technology_oy,
  Statutes.aluevaihdosta_tampereen_kaupungin,
  Statutes.tulo_menoarvion_valiaikaisesta,
  Statutes.vuodelta_toimitettavan_verotuksen,
  Statutes.aluevaihdosta_helsingin_kaupungin_1990,
  Statutes.vuodelta_toimitettavassa_valtionvero_1990,
  Statutes.helsingin_yliopiston_juhlarahasta,
  Statutes.valtiovarainministerion_sen_hallinno,
  Statutes.valtiovarainministerion_sen_hallinno_1990
]

private def valtiovarainministerioLakikirjaStatutesPart2 : List StatuteId := [
  Statutes.valtiovarainministerion_eraan_viran,
  Statutes.pankkitarkastusviraston_toiminnasta,
  Statutes.valtiovarainministerion_hallinnonala_1990,
  Statutes.valtiovarainministerion_hallinnonala_1990_310,
  Statutes.verohallinnon_virkajarjestelyista_1990,
  Statutes.pankkitarkastusvirastosta,
  Statutes.vuoden_vaestolaskennasta,
  Statutes.luottoveroasetus,
  Statutes.liikelaitoksista_lain_mukaisten_1990,
  Statutes.liikelaitoksista_lain_mukaisten_1990_1361,
  Statutes.lisavaltuuksien_antamisesta_valtione_1990,
  Statutes.asunto_olojen_kehittamisrahaston_1990,
  Statutes.asunto_olojen_kehittamisrahaston_1990_904,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1990,
  Statutes.kehitysalueiden_veronhuojennuksista_1989,
  Statutes.ulkomaanedustuksen_virkamiesten_puol,
  Statutes.yhtioveron_hyvityksesta,
  Statutes.tulo_varallisuusveroasetus,
  Statutes.pankkitarkastusvirastosta_1989,
  Statutes.vuoden_rakennusverolaki,
  Statutes.kehitysalueiden_veronhuojennuksista_1989_1211,
  Statutes.vuodelta_toimitettavassa_valtionvero_1989,
  Statutes.valtiovarainministerion_hallinnonala_1989,
  Statutes.eraan_valtiovarainministerion_viran,
  Statutes.valtiovarainministerion_hallinnonala_1989_1323,
  Statutes.valtiovarainministerion_sen_hallinno_1989,
  Statutes.valtiovarainministerion_virkajarjest,
  Statutes.pankkitarkastusviraston_eraan_viran,
  Statutes.verohallinnon_virkojen_kelpoisuusehd,
  Statutes.rakennushallinnon_virkajarjestelyist,
  Statutes.verohallinnon_virkajarjestelyista_1989,
  Statutes.verohallinnon_virkajarjestelyista_1989_435,
  Statutes.luovutusvoittojen_verotuksen_valiaik,
  Statutes.vuodelta_toimitettavan_verotuksen_1989,
  Statutes.liikelaitoksista_lain_mukaisten_1989,
  Statutes.liikelaitoksista_lain_mukaisten_1989_958,
  Statutes.otaniemen_sahkolaitoksen_omaisuuden,
  Statutes.aluevaihdosta_yit_yhtyma,
  Statutes.aluevaihdosta_teknillisen_korkeakoul,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1989,
  Statutes.outokumpu_oy_n,
  Statutes.aluevaihdosta_helsingin_kaupungin_1989,
  Statutes.vuoden_rakennusverolaki_1989,
  Statutes.tulo_menoarvion_valiaikaisesta_1989,
  Statutes.tullitariffeja_kauppaa_koskevaan,
  Statutes.verohallinnosta_1988,
  Statutes.liikevaihtoveroasetus_1988,
  Statutes.rakennushallinnon_suoritteista_perit,
  Statutes.ravitsemiskeskuksesta,
  Statutes.tulo_varallisuusveroasetus_1988,
  Statutes.valtiovarainministerion_hallinnonala_1988,
  Statutes.pankkitarkastusviraston_toiminnasta_1988,
  Statutes.taloudellisesta_suunnittelukeskukses,
  Statutes.painatuskeskuksesta,
  Statutes.valtiovarainministerion_sen_alaisten,
  Statutes.virastoissa_laitoksissa_nuorisotyott,
  Statutes.valtiovarainministerion_hallinnonala_1988_758,
  Statutes.valtiovarainministerion_hallinnonala_1988_1318,
  Statutes.valtiovarainministerion_hallinnonala_1988_457,
  Statutes.valtiovarainministerion_hallinnonala_1988_888,
  Statutes.valtiovarainministerion_hallinnonala_1988_759,
  Statutes.valtiovarainministerion_hallinnonala_1988_891,
  Statutes.pankkitarkastusviraston_virkojen_per,
  Statutes.tietokonekeskuksesta,
  Statutes.vuodelta_toimitettavassa_valtionvero_1988,
  Statutes.verotuksesta_outokumpu_oy,
  Statutes.vtt_technology_oy_1988,
  Statutes.liikelaitoksista_lain_mukaisten_1988,
  Statutes.valtioneuvoston_lainanottovaltuuksis_1988,
  Statutes.eroraha,
  Statutes.valtionhallinnon_kehittamiskeskukses,
  Statutes.virkamiesten_uudelleen_sijoittamises,
  Statutes.polttoaineverosta,
  Statutes.indeksilain_soveltamislautakunnasta_1986,
  Statutes.indeksiehdon_kayton_rajoittamisesta,
  Statutes.lisayksia_muutoksia_vuoden,
  Statutes.varmuusvarastointimaksusta
]

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (157 statutes). -/
def valtiovarainministerioLakikirjaStatutes : List StatuteId :=
  valtiovarainministerioLakikirjaStatutesPart1 ++ valtiovarainministerioLakikirjaStatutesPart2

/-- Verbatim Finlex entry-into-force dates for flagship VM fiscal & tax statutes:
    - 1996 Income Tax Scale Act (1388/1995): 1.1.1996
    - Temporary Customs Duties Act (1255/1994): 1.1.1995
    - Motor Vehicle Tax Act (135/1994): 1.6.1994 -/
inductive VMLakikirjaInstrument where
  | taxScale1996Act
  | temporaryCustoms1994Act
  | vehicleTax1994Act
  deriving DecidableEq, Repr

def vmLakikirjaStatute : VMLakikirjaInstrument → StatuteId
  | .taxScale1996Act => Statutes.vuoden_veroasteikkolaki_1995
  | .temporaryCustoms1994Act => Statutes.valiaikaisista_tulleista
  | .vehicleTax1994Act => Statutes.ajoneuvoista_suoritettavasta_ajoneuv

def vmLakikirjaEntryDate : VMLakikirjaInstrument → Date
  | .taxScale1996Act => { year := 1996, month := 1, day := 1 }
  | .temporaryCustoms1994Act => { year := 1995, month := 1, day := 1 }
  | .vehicleTax1994Act => { year := 1994, month := 6, day := 1 }

def isVMLakikirjaInForceOn (inst : VMLakikirjaInstrument) (d : Date) : Bool :=
  decide (vmLakikirjaEntryDate inst ≤ d)

theorem vm_lakikirja_rules_and_registry :
    valtiovarainministerioLakikirjaStatutes.length = 157 ∧
    (vmLakikirjaStatute .taxScale1996Act).rank = .actOfParliament ∧
    isVMLakikirjaInForceOn .taxScale1996Act { year := 1996, month := 1, day := 1 } = true ∧
    isVMLakikirjaInForceOn .vehicleTax1994Act { year := 1994, month := 5, day := 31 } = false := by
  refine ⟨?_, rfl, rfl, rfl⟩
  simp only [valtiovarainministerioLakikirjaStatutes, List.length_append]
  rfl

end FinnishLaw.StatuteBook.ValtiovarainministerioLakikirja
