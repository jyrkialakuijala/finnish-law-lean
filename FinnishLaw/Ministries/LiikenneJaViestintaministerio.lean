import FinnishLaw.Core.ProvenanceExpandedA
import FinnishLaw.Core.ProvenanceExpandedB
import FinnishLaw.Core.Money

/-!
# Ministry of Transport and Communications Consolidated Expansion (66 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes).
Flagship statutes formalized in this ministry module (out of 66 live consolidated statutes):
- Laki eräiden tuotteiden kyberkestävyydestä sekä kyberturvallisuussertifioinnista (439/2026): `/akn/fi/act/statute-consolidated/2026/439/fin@`
- Laki sähköisten tietullijärjestelmien yhteentoimivuudesta (887/2021): `/akn/fi/act/statute-consolidated/2021/887/fin@20231179`
- Laki liikennejärjestelmän digitaalisista tietopalveluista (992/2025): `/akn/fi/act/statute-consolidated/2025/992/fin@`
- Laki datan hallinnan ja jakamisen valvonnasta (1148/2025): `/akn/fi/act/statute-consolidated/2025/1148/fin@`
- Laki tietoturvallisuuden arviointilaitoksista (1405/2011): `/akn/fi/act/statute-consolidated/2011/1405/fin@20260950`
- Laki eräiden irtolastialusten turvallisesta lastaamisesta ja lastin purkamisesta (1206/2004): `/akn/fi/act/statute-consolidated/2004/1206/fin@20191520`
- Laki vaihtoehtoisella käyttövoimalla toimivan ajoneuvon hankinnan sekä ajoneuvon vaihtoehtoisella käyttövoimalla toimivaksi muuntamisen määräaikaisesta tukemisesta (1289/2021): `/akn/fi/act/statute-consolidated/2021/1289/fin@20240420`
- Laki kiinteän laajakaistan rakentamisen tuesta (1262/2020): `/akn/fi/act/statute-consolidated/2020/1262/fin@20211185`
-/

namespace FinnishLaw.Ministries.LiikenneJaViestintaministerio

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (66 statutes). -/
def liikenneJaViestintaministerioStatutes : List StatuteId := [
  Statutes.tuotteiden_kyberkestavyydesta_kybertur,
  Statutes.sahkoisten_tietullijarjestelmien_yhtee,
  Statutes.liikennejarjestelman_digitaalisista_ti,
  Statutes.datan_hallinnan_jakamisen,
  Statutes.tietoturvallisuuden_arviointilaitoksis,
  Statutes.irtolastialusten_turvallisesta_lastaam,
  Statutes.vaihtoehtoisella_kayttovoimalla_toimiv,
  Statutes.kiintean_laajakaistan_rakentamisen,
  Statutes.katsastustoiminnan_valvontamaksusta,
  Statutes.laajuisen_liikenneverkon_hankkeiden,
  Statutes.alkolukkolaki,
  Statutes.liikenneturvasta,
  Statutes.alusten_jaaluokista_jaanmurtaja,
  Statutes.mediamarkkinoiden_valvonnasta,
  Statutes.liikennevalvontaa_vaikeuttavien_laitte,
  Statutes.maantieliikenteen_liikenneyrittajakoul,
  Statutes.kansainvalista_taksiliikennetta_tiella,
  Statutes.liikenteessa_kaytettavien_vaihtoehtois,
  Statutes.vastuusta_vahingonkorvauksesta_vaarall,
  Statutes.henkiloautojen_romutuspalkkiosta_vuosi,
  Statutes.lapsipornografian_levittamisen_estotoi,
  Statutes.elinkeino_liikenne_ymparistokeskusten,
  Statutes.lentoliikenteesta_ruandan_kanssa,
  Statutes.lentoliikenteesta_perun_kanssa,
  Statutes.lentoliikenteesta_brasilian_kanssa,
  Statutes.liikennemerkkeja_opasteita_koskevaa,
  Statutes.liikennemerkkeja_opasteita_koskevaan,
  Statutes.liikennemerkkeja_opasteita_koskevaa_2026,
  Statutes.ihmishengen_turvallisuudesta_merella,
  Statutes.alusten_painolastivesien_sedimenttien,
  Statutes.turvallisesta_ympariston_kannalta,
  Statutes.alusten_aiheuttaman_meren,
  Statutes.jatteen_muun_aineen,
  Statutes.alusten_aiheuttaman_meren_2024,
  Statutes.alusten_aiheuttaman_meren_2024_1114,
  Statutes.lentoliikenteesta_kambodzan_kuningasku,
  Statutes.yhteisesta_ilmailualueesta_sen,
  Statutes.maailman_postiliiton_yleissopimuksesta,
  Statutes.kansainvalisen_merenkulun_turvalaiteja,
  Statutes.lentoliikenteesta_sen_jasenvaltioiden,
  Statutes.yhteisesta_ilmailualueesta_sen_2022,
  Statutes.lentoliikenteesta_bahrainin_kanssa,
  Statutes.eurooppalaisesta_ajoneuvo_ajokorttitie,
  Statutes.lentoliikenteesta_kuuban_kanssa,
  Statutes.yhteison_jasenvaltioista_olevien,
  Statutes.liikenne_viestintaministerion_hallinno,
  Statutes.kansainvalista_taksiliikennetta_tiella_2012,
  Statutes.kansainvalisia_rautatiekuljetuksia_kos,
  Statutes.jaanmurtoavustusta_yhteistyosta_vuorov,
  Statutes.kansainvalisessa_maantieliikenteessa_t,
  Statutes.kansainvalisen_siviili_ilmailun,
  Statutes.vaarallisten_tavaroiden_kansainvalisis,
  Statutes.kansainvalisia_rautatiekuljetuksia_kos_2004,
  Statutes.kroatian_kanssa_kansainvalisesta,
  Statutes.venajan_kanssa_kansainvalisesta,
  Statutes.liikenne_viestintaministerion_asetus,
  Statutes.liikenteenohjauslaitteiden_kaytosta,
  Statutes.vaarallisten_aineiden_kuljetuksesta_2023,
  Statutes.ajoneuvoista,
  Statutes.liikenne_viestintaministerion_asetus_2004,
  Statutes.liikenne_viestintaministerion_asetus_2025,
  Statutes.liikenne_viestintaministerion_asetus_2014,
  Statutes.laajuisen_rautatiejarjestelman_yhteent,
  Statutes.liikenne_viestintaministerion_asetus_2006,
  Statutes.liikenneturvasta_2003,
  Statutes.oljyvahinkovastuuasetus
]

/-- Laki katsastustoiminnan valvontamaksusta (960/2013) 5 §: Supervision fee is 2.60 €
    (260 cents) per registered vehicle inspection or re-inspection. -/
def vehicleInspectionSupervisionFeeCents (inspectionsCount : Nat) : NatCents :=
  inspectionsCount * 260

/-- 2025–2026 LVM digital sovereignty statutes: EU Cyber Resilience Act (439/2026),
    EU Data Act / Data Governance supervision (1148/2025), ITS Digital Mobility (992/2025). -/
inductive LvmDigitalStatute | cyberResilience2026 | dataActSupervision2025 | intelligentTransport2025 | alcolockAct
  deriving DecidableEq, Repr, BEq

def lvmFlagshipStatute (s : LvmDigitalStatute) : StatuteId :=
  match s with
  | .cyberResilience2026 => Statutes.tuotteiden_kyberkestavyydesta_kybertur
  | .dataActSupervision2025 => Statutes.datan_hallinnan_jakamisen
  | .intelligentTransport2025 => Statutes.liikennejarjestelman_digitaalisista_ti
  | .alcolockAct => Statutes.alkolukkolaki

theorem lvm_rules_and_registry :
    liikenneJaViestintaministerioStatutes.length = 66 ∧
    vehicleInspectionSupervisionFeeCents 100 = 26_000 ∧
    lvmFlagshipStatute .cyberResilience2026 = Statutes.tuotteiden_kyberkestavyydesta_kybertur ∧
    lvmFlagshipStatute .dataActSupervision2025 = Statutes.datan_hallinnan_jakamisen := by
  decide

end FinnishLaw.Ministries.LiikenneJaViestintaministerio
