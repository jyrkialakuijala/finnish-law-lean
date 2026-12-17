import FinnishLaw.Core.ProvenanceExpandedW
import FinnishLaw.Core.ProvenanceExpandedX
import FinnishLaw.Core.ProvenanceExpandedY
import FinnishLaw.Core.ProvenanceExpandedZ
import FinnishLaw.Core.Time

/-!
# Ministry of the Interior Historical Registry Expansion (59 Statutes)

Authoritative Finlex Open Data consolidated legislation archive (`statute-consolidated.zip`, live in-force statutes, decrees & treaties).
Representative instruments in this ministry module (out of 59 live consolidated statutes):
- Asetus erään sisäasiainministeriön hallinnonalaan kuuluvan toimen lakkauttamisesta (229/1974): `/akn/fi/act/statute-consolidated/1974/229/fin@`
- Laki aluevaihdosta valtion ja Uudenmaan tuberkuloosipiirin kuntainliiton välillä (254/1974): `/akn/fi/act/statute-consolidated/1974/254/fin@`
- Asetus Joensuun maakunta-arkiston perustamisesta (690/1974): `/akn/fi/act/statute-consolidated/1974/690/fin@`
- Asetus väestörekisterikeskuksen sopimuspalkkaisen johtajan viran perustamisesta ja peruspalkkaisen johtajan viran lakkauttamisesta (91/1973): `/akn/fi/act/statute-consolidated/1973/91/fin@`
- Asetus eräiden poliisitoimien perustamisesta ja lakkauttamisesta (89/1973): `/akn/fi/act/statute-consolidated/1973/89/fin@`
- Asetus eräiden poliisitoimien perustamisesta (581/1973): `/akn/fi/act/statute-consolidated/1973/581/fin@`
- Asetus Suomen, Islannin, Norjan, Ruotsin ja Tanskan välillä lisäykseksi 12 päivänä heinäkuuta 1957 tehtyyn sopimukseen samojen valtioiden välillä Passintarkastuksen poistamisesta pohjoismaiden välisillä rajoilla tehdyn sopimuksen voimaansaattamisesta (625/1973): `/akn/fi/act/statute-consolidated/1973/625/fin@`
- Asetus lääninhallitusten eräiden peruspalkkaisten ja sopimuspalkkaisten virkojen perustamisesta ja lakkauttamisesta (92/1973): `/akn/fi/act/statute-consolidated/1973/92/fin@`
-/

namespace FinnishLaw.Registry.SisaministerioRekisteri

open FinnishLaw.Core

/-- Complete Finlex-grounded statute registry for this Finnish ministry expansion (59 statutes). -/
def sisaministerioRekisteriStatutes : List StatuteId := [
  Statutes.eraan_sisaasiainministerion_hallinno,
  Statutes.aluevaihdosta_uudenmaan_tuberkuloosi,
  Statutes.joensuun_maakunta_arkiston,
  Statutes.vaestorekisterikeskuksen_sopimuspalk,
  Statutes.poliisitoimien_perustamisesta_lakkau_1973,
  Statutes.poliisitoimien_perustamisesta_1973,
  Statutes.islannin_norjan_ruotsin_1973_625,
  Statutes.laaninhallitusten_peruspalkkaisten_s_1973,
  Statutes.sisaasiainministerion_peruspalkkaise_1973,
  Statutes.poliisitoimien_lakkauttamisesta_peru,
  Statutes.poliisitoimien_lakkauttamisesta_peru_1973,
  Statutes.laaninhallitusten_peruspalkkaisten_s_1972,
  Statutes.sisaasiainministerion_peruspalkkaist_1972,
  Statutes.poliisitoimien_perustamisesta_lakkau_1972,
  Statutes.sisaasiainministerion_hallinnonalaan_1972,
  Statutes.yhden_laaninasessorin_viran,
  Statutes.sisaasiainministerion_laaninhallitus,
  Statutes.poliisitoimien_perustamisesta_lakkau_1971,
  Statutes.neuvostoliiton_kanssa_pelastustoiden,
  Statutes.sisaasiainministerion_virkojen_perus_1971,
  Statutes.nimismiespiirien_uudelleen,
  Statutes.sisaasiainministerion_laaninhallitus_1970,
  Statutes.kaupungeissa_kauppaloissa_olevien,
  Statutes.sisaasiainministerion_hallinnonalaan_1970,
  Statutes.pohjoismaista_yhteiskuntasuunnittelu,
  Statutes.rajavartiolaitoksen_toimien_perustam_1970,
  Statutes.sisaasiainministerion_vaestorekister,
  Statutes.poliisitoimien_perustamisesta_siirta,
  Statutes.norjan_ruotsin_tanskan_1969_89,
  Statutes.islannin_norjan_ruotsin_1969_660,
  Statutes.maakunta_arkiston_amanuenssin,
  Statutes.julkisista_huvitilaisuuksista,
  Statutes.vaestorekisterikeskuksesta,
  Statutes.sisaasiainministerion_laaninhallitus_1968,
  Statutes.poliisitoimien_perustamisesta_lakkau_1968,
  Statutes.apulaisnimismiehen_toimen_siirtamise,
  Statutes.vahtimestarin_toimen_perustamisesta,
  Statutes.pelastuspalkkion_jakamisessa_noudate_1967,
  Statutes.toimikunnista_neuvottelukunnasta_kun,
  Statutes.jyvaskylan_maakunta_arkiston,
  Statutes.kunnallisesta_kodinhoitoavusta,
  Statutes.suojelupoliisin_tarkastajan_toimen,
  Statutes.sisaasiainministerion_toimien_lakkau,
  Statutes.rajavartiolaitoksen_virkojen_toimien_1966,
  Statutes.amanuenssin_viran_perustamisesta,
  Statutes.rajavartiolaitoksen_virkojen_toimien_1965,
  Statutes.sisaasiainministerion_laaninhallitus_1965,
  Statutes.aluevaihdon_toimittamisesta_kaukajar,
  Statutes.sisaasiainministerion_toimien_perust_1964,
  Statutes.nuoremman_hallitussihteerin_viran_1964,
  Statutes.kaupunginvoudin_viran_perustamisesta,
  Statutes.poliisitoimien_perustamisesta_lakkau_1964,
  Statutes.vaestorekisteritunnuksesta,
  Statutes.rajavartiolaitoksen_viran_toimen,
  Statutes.norjan_ruotsin_tanskan_1963,
  Statutes.sisaasiainministerion_virkojen_lakka,
  Statutes.amanuenssin_viran_perustamisesta_1963,
  Statutes.rajavartiolaitoksen_virkojen_toimien_1963,
  Statutes.vuokra_alueiden_jarjestelysta
]

/-- Verbatim Finlex entry-into-force date for flagship SM public-events decree:
    - Public Amusements Decree (Asetus julkisista huvitilaisuuksista, 687/1968): 1.1.1969 -/
inductive SMRekisteriInstrument where
  | publicAmusementsDecree1968
  deriving DecidableEq, Repr

def smRekisteriStatute : SMRekisteriInstrument → StatuteId
  | .publicAmusementsDecree1968 => Statutes.julkisista_huvitilaisuuksista

def smRekisteriEntryDate : SMRekisteriInstrument → Date
  | .publicAmusementsDecree1968 => { year := 1969, month := 1, day := 1 }

def isSMRekisteriInForceOn (inst : SMRekisteriInstrument) (d : Date) : Bool :=
  decide (smRekisteriEntryDate inst ≤ d)

theorem sm_rekisteri_rules_and_registry :
    sisaministerioRekisteriStatutes.length = 59 ∧
    (smRekisteriStatute .publicAmusementsDecree1968).sdkNumber = "687" ∧
    isSMRekisteriInForceOn .publicAmusementsDecree1968 { year := 1969, month := 1, day := 1 } = true ∧
    isSMRekisteriInForceOn .publicAmusementsDecree1968 { year := 1968, month := 12, day := 31 } = false := by
  exact ⟨rfl, rfl, rfl, rfl⟩

end FinnishLaw.Registry.SisaministerioRekisteri
