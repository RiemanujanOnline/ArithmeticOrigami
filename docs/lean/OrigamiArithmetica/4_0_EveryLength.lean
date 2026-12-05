/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
/-
# Origami Arithmetica · Every length

Every length: Foldcyclopedia's windows, every-length theorem each
Lean 4 theorems
proof file: `foldcyclopedia.pdf` (`3_0_Foldcyclopedia.lean`, `4_0_EveryLength.lean`)

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«4_0_EveryLength»
  output: axiom report alone
  error: false statement

## Lineage
  imports: 3_0_Foldcyclopedia
  next: 5_0_FreeParameters

## Window
  hub: statement, first terms
  here: same name, namespace, statement, note
  proof: every-length law

## Sections
  window data: moved windows' first terms
  series lists = polynomials, power series
  list operations, 22 steps
  finite J-fraction = rational series
  23 more steps; chain, Axiom Ś's unit
  J-fraction series; Euclid's quotients = letters
  denominators' recurrence; Padé blocks
  n! family; ℚ[t]; Narayana
  Hankel determinants = determinants; zero crease ⟺ Hankel zero; node windows
  Axiom Verification Report
  tail (`# Address section, moved part`): hub's builder's output, row aliases citing moved windows
    hand part: hand file

## Workflow Delineation
* Author: Sambuddha Sarkar.
  Computation, Śūnya conjecture and axiom, and the methodology. Definitions, theorems and kernel
  checks formulated, reviewed and validated.
* AI assistance:
  Principal investigation within bounded searches.
  Text, code and computation runs drafted and executed under the author's review.
-/
import OrigamiArithmetica.«3_0_Foldcyclopedia»

/-! # Window data: moved windows' first terms -/

namespace Address

/-- ॐ window data, first 40 terms, n0 = 0 -/
def fc_15275231f3c4420a_data : List Rat := Origami.A000007

/-- ॐ.1 window data, first 40 terms, n0 = 0 -/
def fc_b7b79e297b41e924_data : List Rat := Origami.A000012

/-- ॐ.2,-1,0 window data, first 40 terms, n0 = 1 -/
def fc_7e2bcc477f6e3397_data : List Rat := Origami.A000027

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25… window data, first 24 terms, n0 = 1 -/
def fc_f2bbc733aa0ad32a_data : List Rat := Origami.A000203.take 24

/-- ॐ.3,-3,-1/3,-1/9,1/3 window data, first 40 terms, n0 = 1 -/
def fc_6bbad133f0ca1498_data : List Rat := Origami.A000217_1

/-- ॐ.4,-6,-2/3,-5/18,4/15,-3/50… window data, first 40 terms, n0 = 1 -/
def fc_564be8ee90ad24af_data : List Rat := Origami.A000292_1

/-- ॐ.5,-10,-1,-1/2,1/5,-7/50… window data, first 40 terms, n0 = 4 -/
def fc_c6660992a2531b93_data : List Rat := Origami.A000332_4

/-- ॐ.1,1,-1,-1,1 window data, first 40 terms, n0 = 0 -/
def fc_9360ff1a05944f48_data : List Rat := Origami.A008619

/-- ॐ.1,1,0,-1,1,-1… window data, first 40 terms, n0 = 0 -/
def fc_45795df48720ea91_data : List Rat := Origami.A001399

/-- ॐ.0,3,0,-4/3,0,1/3… window data, first 40 terms, n0 = 1 -/
def fc_5ccbb1847230d2b5_data : List Rat := Origami.oddM

/-- ॐ.0,1,0.1,0|2,4,5.1,3,-2,-13/3,8/13,-23/507… window data, first 24 terms, n0 = 1 -/
def fc_7159c767b3c7c7ba_data : List Rat := Origami.A000593.take 24

/-- ॐ.2 window data, first 40 terms, n0 = 0 -/
def fc_7bd26ef3d2fb1dd3_data : List Rat := Origami.A000079

/-- ॐ.1,1,0 window data, first 40 terms, n0 = 1 -/
def fc_98191cddc4103f21_data : List Rat := Origami.A000045_1

/-- ॐ.1,0|2,3,5.2,2,(2,1) window data, first 24 terms, n0 = 0 -/
def fc_8774def2a4c0a410_data : List Rat := Origami.A000984.take 24

/-- ॐ.1.1,(1,2) window data, first 24 terms, n0 = 0 -/
def fc_4660df366cb2a7cf_data : List Rat := Origami.A000108.take 24

/-- ॐ.1,1,-1,-1,1.1,1,3,4,5,9… window data, first 24 terms, n0 = 0 -/
def fc_a51c736d77ac7606_data : List Rat := Origami.A000142.take 24

/-- ॐ.3,-4,-1 window data, first 40 terms, n0 = 0 -/
def fc_c87aae48acd64f5e_data : List Rat := Origami.A005408

/-- ॐ.2,-1,0.1,2,5,12,9,30… window data, first 24 terms, n0 = 0 -/
def fc_ead222adfa619582_data : List Rat := Origami.A001147.take 24

/-- ॐ.4,-7,-8/7,-8/49,1/7 window data, first 40 terms, n0 = 1 -/
def fc_06e55eb03c51f8ab_data : List Rat := Origami.A000290_1

/-- ॐ.2.1,1/3,1,4/15,1,9/35… window data, first 24 terms, n0 = 0 -/
def fc_b1d671d7c5b48c8f_data : List Rat := Origami.nu.take 24

/-- ॐ.2.1,1/3,1,4/15,1,9/35….1/3,5/9,-1/75,111/625,-1247/6475,12120/67081… window data, first 24 terms, n0 = 0 -/
def fc_b09f8694c2c1587c_data : List Rat := Origami.c_nu.take 24

/-- ॐ.0,1,0.0,1/3,0,4/15,0,9/35… window data, first 24 terms, n0 = 0 -/
def fc_0e9360b3ff014138_data : List Rat := Origami.nu0.take 24

/-- ॐ.0,1,0.0,1/3,0,4/15,0,9/35….1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539… window data, first 24 terms, n0 = 0 -/
def fc_ec79573a28b1bc43_data : List Rat := Origami.beta_nu0.take 24

/-- ॐ.(0,1).(1) window data, first 24 terms, n0 = 0 -/
def fc_1d0cb4e0eb914ada_data : List Rat := Origami.A001006.take 24

/-- ॐ.(0,1) window data, first 24 terms, n0 = 0 -/
def fc_9c31f8246d0a0889_data : List Rat := Origami.A126120.take 24

/-- ॐ.(0,1).0,1/4,0,1/4,0,1/4… window data, first 24 terms, n0 = 0 -/
def fc_39b4af439e940e01_data : List Rat := Origami.omegaS.take 24

/-- ॐ.2,-2,-1 window data, first 40 terms, n0 = 0 -/
def fc_4d1c1eab982e1d23_data : List Rat := Origami.A040000

/-- ॐ.5,-11,-15/11,-49/121,31/539,-176/2401… window data, first 40 terms, n0 = 1 -/
def fc_ae2b9818e018ab0e_data : List Rat := Origami.A000330_1

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4… window data, first 24 terms, n0 = 0 -/
def fc_9b26c7c4d6ada267_data : List Rat := Origami.G1.take 24

/-- ॐ.1/4×1.1,1/4,1,1/4,1,1/4… window data, first 24 terms, n0 = 0 -/
def fc_118a069c291bad4b_data : List Rat := Origami.G3.take 24

/-- ॐ.1.(2,1) window data, first 24 terms, n0 = 1 -/
def fc_e9a4696cf1dd2dee_data : List Rat := Origami.A000108_1.take 24

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225… window data, first 40 terms, n0 = 1 -/
def fc_ebbff2f73a7fe732_data : List Rat := [2, 10, 18, 36, 54, 86, 118, 168, 218, 290, 362, 460,
    558, 686, 814, 976, 1138, 1338, 1538, 1780, 2022, 2310, 2598, 2936, 3274, 3666, 4058, 4508,
    4958, 5470, 5982, 6560, 7138, 7786, 8434, 9156, 9878, 10678, 11478, 12360]

/-- ॐ.1,1,1,-1,-1 window data, first 40 terms, n0 = 2 -/
def fc_6ba18e85938de32f_data : List Rat := [1, 1, 2, 4, 7, 13, 24, 44, 81, 149, 274, 504, 927, 1705,
    3136, 5768, 10609, 19513, 35890, 66012, 121415, 223317, 410744, 755476, 1389537, 2555757,
    4700770, 8646064, 15902591, 29249425, 53798080, 98950096, 181997601, 334745777, 615693474,
    1132436852, 2082876103, 3831006429, 7046319384, 12960201916]

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2.2,-1,-3,-6,17/6,17/36… window data, first 24 terms, n0 = 3 -/
def fc_7621c98a2a7386c7_data : List Rat := [1, 2, 3, 7, 14, 32, 72, 171, 405, 989, 2426, 6045,
    15167, 38422, 97925, 251275, 648061, 1679869, 4372872, 11428365, 29972078, 78859809, 208094977,
    550603722]

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2… window data, first 24 terms, n0 = 0 -/
def fc_5fb13fb7f49232b6_data : List Rat := Fold.fc_5fb13fb7f49232b6_t_published.take 24

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49… window data, first 24 terms, n0 = 0 -/
def fc_a9fea81747df9e72_data : List Rat := Fold.fc_a9fea81747df9e72_t.take 24

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….8,-40,-4,-11/5,-18/11,-509/605… window data, first 24 terms, n0 = 0 -/
def fc_134348cafe649bc2_data : List Rat := Fold.fc_134348cafe649bc2_t_published.take 24

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369… window data, first 24 terms, n0 = 1 -/
def fc_b789874e082949b3_data : List Rat := (Fold.fc_b789874e082949b3_n_published.take 24).map (↑)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×5/2,-17/4,-93/34,52/289,467/34,-10115/52… window data, first 24 terms, n0 = 1 -/
def fc_eb729fa09ae5f58d_data : List Rat := (Fold.fc_eb729fa09ae5f58d_n_published.take 24).map (↑)

/-- ॐ.1,1,2 window data, first 40 terms, n0 = 0 -/
def fc_32e51ddc7284c090_data : List Rat := Fold.fc_32e51ddc7284c090_t

/-- ॐ.-2,-4,2 window data, first 40 terms, n0 = 0 -/
def fc_473323cfa83d6ec0_data : List Rat := Fold.fc_473323cfa83d6ec0_t

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….8,-40,-4,-11/5,-18/11,-509/605….24,-552,-532/23,129/529,1330/2967,-65665/16641… window data, first 24 terms, n0 = 0 -/
def fc_414dc3682a92c06f_data : List Rat := Fold.fc_414dc3682a92c06f_t.take 24

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….240,-55440,-53308/231,-71647/53361,-99706874/16550457,2858176167/5133292609… window data, first 24 terms, n0 = 0 -/
def fc_1136f25b3afcea1e_data : List Rat := Fold.fc_1136f25b3afcea1e_t.take 24

/-- ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025… window data, first 24 terms, n0 = 0 -/
def fc_3a9a710535b1b013_data : List Rat := Fold.fc_3a9a710535b1b013_t.take 24

/-- ॐ.-2,-4,2.1/6×1/288,53/2903040,437/45792,41172563/1967816410560,35152528139/3770748009792,784408979083791131875/36915562924736186853347328… window data, first 24 terms, n0 = 0 -/
def fc_d7fba0e7621d85c6_data : List Rat := Fold.fc_d7fba0e7621d85c6_t_published.take 24

/-- ॐ.-2,-4,2.1/3×1/108,43/408240,47/2322,3167863/35980504560,417626071/22067333658,4215743148083092325/48658796502267551844816… window data, first 24 terms, n0 = 0 -/
def fc_cb1193cd9c37d236_data : List Rat := Fold.fc_cb1193cd9c37d236_t_published.take 24

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4….-1,-3/2,5/3,5/36,17/15,21/100… window data, first 24 terms, n0 = 0 -/
def fc_bab292deea21a0df_data : List Rat := Fold.fc_bab292deea21a0df_t_published.take 24

/-- ॐ.3 window data, first 40 terms, n0 = 0 -/
def fc_220052c56f896edc_data : List Rat := [1, 3, 9, 27, 81, 243, 729, 2187, 6561, 19683, 59049,
    177147, 531441, 1594323, 4782969, 14348907, 43046721, 129140163, 387420489, 1162261467,
    3486784401, 10460353203, 31381059609, 94143178827, 282429536481, 847288609443, 2541865828329,
    7625597484987, 22876792454961, 68630377364883, 205891132094649, 617673396283947,
    1853020188851841, 5559060566555523, 16677181699666569, 50031545098999707, 150094635296999121,
    450283905890997363, 1350851717672992089, 4052555153018976267]

/-- ॐ.4 window data, first 40 terms, n0 = 0 -/
def fc_4b75b2c24db0aea3_data : List Rat := [1, 4, 16, 64, 256, 1024, 4096, 16384, 65536, 262144,
    1048576, 4194304, 16777216, 67108864, 268435456, 1073741824, 4294967296, 17179869184,
    68719476736, 274877906944, 1099511627776, 4398046511104, 17592186044416, 70368744177664,
    281474976710656, 1125899906842624, 4503599627370496, 18014398509481984, 72057594037927936,
    288230376151711744, 1152921504606846976, 4611686018427387904, 18446744073709551616,
    73786976294838206464, 295147905179352825856, 1180591620717411303424, 4722366482869645213696,
    18889465931478580854784, 75557863725914323419136, 302231454903657293676544]

/-- ॐ.5 window data, first 40 terms, n0 = 0 -/
def fc_822109b6016aa1d7_data : List Rat := [1, 5, 25, 125, 625, 3125, 15625, 78125, 390625, 1953125,
    9765625, 48828125, 244140625, 1220703125, 6103515625, 30517578125, 152587890625, 762939453125,
    3814697265625, 19073486328125, 95367431640625, 476837158203125, 2384185791015625,
    11920928955078125, 59604644775390625, 298023223876953125, 1490116119384765625,
    7450580596923828125, 37252902984619140625, 186264514923095703125, 931322574615478515625,
    4656612873077392578125, 23283064365386962890625, 116415321826934814453125,
    582076609134674072265625, 2910383045673370361328125, 14551915228366851806640625,
    72759576141834259033203125, 363797880709171295166015625, 1818989403545856475830078125]

/-- ॐ.1.1,(1,2).5,17,134/17,4705/289,636166/79985,357139281/22137025… window data, first 24 terms, n0 = 0 -/
def fc_d1a78e0aef26a94c_data : List Rat := Fold.fc_d1a78e0aef26a94c_t.take 24

/-- ॐ.1,0|2,3,5.24,1944,10936/81,25510625/6561,111824536/860625,453188821239/112890625… window data, first 24 terms, n0 = 0 -/
def fc_2351247eceb05ee2_data : List Rat := Fold.fc_2351247eceb05ee2_t.take 24

/-- ॐ.1.-1,-2,3/2,3/4,-3/2,-2/3… window data, first 24 terms, n0 = 1 -/
def fc_546371fca5798fe7_data : List Rat := Fold.fc_546371fca5798fe7_t.take 24

/-- ॐ.2×3,-3,-1/3,-1/9,1/3 window data, first 40 terms, n0 = 1 -/
def fc_22b38da477e713d2_data : List Rat := [2, 6, 12, 20, 30, 42, 56, 72, 90, 110, 132, 156, 182,
    210, 240, 272, 306, 342, 380, 420, 462, 506, 552, 600, 650, 702, 756, 812, 870, 930, 992, 1056,
    1122, 1190, 1260, 1332, 1406, 1482, 1560, 1640]

/-- ॐ.1,0|2,3,5.3,-6,-3,1,3,-13… window data, first 24 terms, n0 = 0 -/
def fc_8359eae4352147a9_data : List Rat := Fold.fc_8359eae4352147a9_t_published.take 24

/-- ॐ.1,0|2,3,5.4,-12,-4,1,4,-21… window data, first 24 terms, n0 = 0 -/
def fc_b4b058e224bc9ca5_data : List Rat := Fold.fc_b4b058e224bc9ca5_t_published.take 24

/-- ॐ.1,-1,-2,-2,1,-1/2… window data, first 24 terms, n0 = 0 -/
def fc_cb0931d74038007e_data : List Rat := (Fold.fc_cb0931d74038007e_n_published.take 24).map (↑)

/-- ॐ.0,1,0 window data, first 40 terms, n0 = 0 -/
def fc_a97a71678facbaf5_data : List Rat := Origami.unit_in

/-- ॐ.-1,-1,1 window data, first 40 terms, n0 = 0 -/
def fc_f03564527ade247d_data : List Rat := Fold.fc_f03564527ade247d_t_published

/-- ॐ.1,1,-1,-1,1.2,2,4,6,6,12… window data, first 24 terms, n0 = 1 -/
def fc_db864ea463f8ed90_data : List Rat := Fold.fc_db864ea463f8ed90_t.take 24

/-- ॐ.1.1,1,0,0|3 window data, first 5 terms, n0 = 0 -/
def fc_425a21ed7ad84152_data : List Rat := Origami.A000041.take 5

/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6 window data, first 5 terms, n0 = 0 -/
def fc_a58ca771106530ff_data : List Rat := Origami.A008638.take 5

/-- ॐ.0,1,0.1,0|2,4,5 window data, first 3 terms, n0 = 0 -/
def fc_91e24b7055219c37_data : List Rat := Origami.A000009.take 3

/-- ॐ.1/2×1/2,1/4,1/2 window data, first 5 terms, n0 = 0 -/
def fc_a7391091d6de1ee9_data : List Rat := Origami.beta_G1.take 5

/-- ॐ.1/4×1 window data, first 3 terms, n0 = 0 -/
def fc_21a7ce1c2fbc7fac_data : List Rat := Origami.beta_G3.take 3

/-- ॐ.1,0|2,3,5.1,0|2,6 window data, first 3 terms, n0 = 0 -/
def fc_0e04cd616d5645f4_data : List Rat := Fold.fc_0e04cd616d5645f4_t_published.take 3

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2 window data, first 3 terms, n0 = 0 -/
def fc_517788a1087624d4_data : List Rat := [1, 1, 1]

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2.1,0|2,3 window data, first 3 terms, n0 = 0 -/
def fc_d0f56bc9f95fb106_data : List Rat := [1, 1, 1]

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.-1×-2,-7,26/7,-4/49,79/7,-126|5,6… window data, first 9 terms, n0 = 1 -/
def fc_0ac4d1c5bdd69d45_data : List Rat := (Fold.fc_0ac4d1c5bdd69d45_z.take 9).map (↑)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3 window data, first 5 terms, n0 = 2 -/
def fc_027a2919a0af532a_data : List Rat := Fold.fc_027a2919a0af532a_t.take 5

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3 window data, first 5 terms, n0 = 2 -/
def fc_0b48b08728bd58d6_data : List Rat := Fold.fc_0b48b08728bd58d6_t.take 5

/-- ॐ.1.1,(1,2).2,0|2,5 window data, first 3 terms, n0 = 0 -/
def fc_ac46834c855d5ae2_data : List Rat := Fold.fc_ac46834c855d5ae2_t_published.take 3

/-- ॐ.1,0|2,3,5.2,2,(2,1).3,0|2,5 window data, first 3 terms, n0 = 0 -/
def fc_dbe82fe9083facd9_data : List Rat := Fold.fc_dbe82fe9083facd9_t_published.take 3

/-- ॐ.1.1,(1,2).-1×3,0|2,5 window data, first 3 terms, n0 = 0 -/
def fc_2c87dfbdecacc530_data : List Rat := Fold.fc_2c87dfbdecacc530_t_published.take 3

/-- ॐ.1.1,(1,2).-1×5,-5,0,0|3 window data, first 5 terms, n0 = 0 -/
def fc_7104821ac067b336_data : List Rat := Fold.fc_7104821ac067b336_t_published.take 5

/-- ॐ.1.1,(1,2).7,-14,-1/2,-1/4,1/2,0|4 window data, first 7 terms, n0 = 0 -/
def fc_96abc2975683e048_data : List Rat := Fold.fc_96abc2975683e048_t_published.take 7

/-- ॐ.1.1,(1,2).9,-27,-10/9,-73/81,460/657,-243/5329|5… window data, first 9 terms, n0 = 0 -/
def fc_570f2062aaa24ff0_data : List Rat := Fold.fc_570f2062aaa24ff0_t_published.take 9

/-- ॐ.1.1,(1,2).-1×11,-44,-7/4,-29/16,79/116,-236/841|6… window data, first 11 terms, n0 = 0 -/
def fc_f78a6082a6541fd7_data : List Rat := Fold.fc_f78a6082a6541fd7_t_published.take 11

/-- ॐ.1.1,(1,2).-1×13,-65,-12/5,-74/25,223/370,-3555/5476… window data, first 13 terms, n0 = 0 -/
def fc_9864bc739444bcb7_data : List Rat := Fold.fc_9864bc739444bcb7_t_published.take 13

/-- ॐ.1.1,(1,2).15,-90,-55/18,-1405/324,63347/126450,-55249416/49350625… window data, first 15 terms, n0 = 0 -/
def fc_48adbcc885263614_data : List Rat := Fold.fc_48adbcc885263614_t_published.take 15

end Address

/-! # Series lists = polynomials, power series, every input: `toPoly`, `toPS`
      quotient, crease, read = coefficients
      pair action
      unit, seed -/

namespace SunyaAxiom.Series

/-! ## 1. Reading maps (new) -/

/-- new
      list -> polynomial: [c_0, c_1, ...] ↦ c_0 + c_1 X + c_2 X^2 + ... -/
noncomputable def toPoly : List ℚ → Polynomial ℚ
  | [] => 0
  | c :: p => Polynomial.C c + Polynomial.X * toPoly p

/-- new
      list -> power series: `toPoly` coerced -/
noncomputable def toPS (p : List ℚ) : PowerSeries ℚ := (toPoly p : PowerSeries ℚ)

/-- [] ↦ 0 -/
theorem toPoly_nil : toPoly [] = 0 := rfl

/-- c :: p ↦ C c + X × p -/
theorem toPoly_cons (c : ℚ) (p : List ℚ) :
    toPoly (c :: p) = Polynomial.C c + Polynomial.X * toPoly p := rfl

/-- coefficient n = entry n
      n ≥ length: 0 -/
theorem toPoly_coeff (p : List ℚ) (n : ℕ) :
    (toPoly p).coeff n = p.getD n 0 := by
  induction p generalizing n with
  | nil => simp [toPoly_nil]
  | cons c p ih =>
    cases n with
    | zero => simp [toPoly_cons]
    | succ n => simp [toPoly_cons, Polynomial.coeff_X_mul, ih]

/-- toPoly p = Σ_(i < |p|) C p_i X^i -/
theorem toPoly_eq_sum (p : List ℚ) :
    toPoly p = ∑ i ∈ Finset.range p.length, Polynomial.C (p.getD i 0) * Polynomial.X ^ i := by
  ext n
  rw [toPoly_coeff, Polynomial.finsetSum_coeff]
  simp only [Polynomial.coeff_C_mul_X_pow]
  rw [Finset.sum_ite_eq]
  split_ifs with h
  · rfl
  · rw [List.getD_eq_default _ _ (by simpa using h)]

/-- Power series
      coefficient n = entry n
      n ≥ length: 0 -/
theorem toPS_coeff (p : List ℚ) (n : ℕ) :
    PowerSeries.coeff n (toPS p) = p.getD n 0 := by
  rw [toPS, Polynomial.coeff_coe, toPoly_coeff]

/-- entry 0 = head -/
theorem getD_zero_headD (l : List ℚ) : l.getD 0 0 = l.headD 0 := by
  cases l <;> rfl

/-- Power series
      constant coefficient = head -/
theorem toPS_constantCoeff (u : List ℚ) :
    PowerSeries.constantCoeff (toPS u) = u.headD 0 := by
  rw [toPS, Polynomial.constantCoeff_coe, toPoly_coeff]
  cases u <;> rfl

/-- lists
      same length, same entries => equal -/
theorem eq_of_getD (l₁ l₂ : List ℚ) (hl : l₁.length = l₂.length)
    (h : ∀ n < l₁.length, l₁.getD n 0 = l₂.getD n 0) : l₁ = l₂ := by
  apply List.ext_getElem hl
  intro n h1 h2
  rw [← List.getD_eq_getElem l₁ 0 h1, ← List.getD_eq_getElem l₂ 0 h2]
  exact h n h1

/-- join
      p ++ q ↦ p + X^|p| × q -/
theorem toPoly_append (p q : List ℚ) :
    toPoly (p ++ q) = toPoly p + Polynomial.X ^ p.length * toPoly q := by
  induction p with
  | nil => simp [toPoly_nil]
  | cons c p ih =>
    rw [List.cons_append, toPoly_cons, toPoly_cons, ih, List.length_cons, pow_succ]
    ring

/-- zero entries -> 0 -/
theorem toPoly_eq_zero_of_forall (p : List ℚ) (h : ∀ x ∈ p, x = 0) :
    toPoly p = 0 := by
  induction p with
  | nil => rfl
  | cons c p ih =>
    rw [List.forall_mem_cons] at h
    rw [toPoly_cons, h.1, ih h.2]
    simp

/-- zeros -> 0 -/
theorem toPoly_replicate_zero (k : ℕ) : toPoly (List.replicate k 0) = 0 :=
  toPoly_eq_zero_of_forall _ fun _ hx => List.eq_of_mem_replicate hx

/-- entries × c -> C c × polynomial -/
theorem toPoly_map_mul (c : ℚ) (q : List ℚ) :
    toPoly (q.map (c * ·)) = Polynomial.C c * toPoly q := by
  induction q with
  | nil => simp [toPoly_nil]
  | cons b q ih =>
    rw [List.map_cons, toPoly_cons, toPoly_cons, ih, Polynomial.C_mul]
    ring

/-- entries negated -> polynomial negated -/
theorem toPoly_map_neg (q : List ℚ) :
    toPoly (q.map fun c => -c) = -toPoly q := by
  induction q with
  | nil => simp [toPoly_nil]
  | cons b q ih =>
    rw [List.map_cons, toPoly_cons, toPoly_cons, ih, Polynomial.C_neg]
    ring

/-! ## 2. Ring operations, every input -/

/-- add -> sum, every pair -/
theorem toPoly_add (p q : List ℚ) : toPoly (add p q) = toPoly p + toPoly q := by
  induction p generalizing q with
  | nil =>
    show toPoly q = toPoly [] + toPoly q
    simp [toPoly_nil]
  | cons a p ih =>
    cases q with
    | nil =>
      show toPoly (a :: p) = toPoly (a :: p) + toPoly []
      simp [toPoly_nil]
    | cons b q =>
      show toPoly ((a + b) :: add p q) = toPoly (a :: p) + toPoly (b :: q)
      rw [toPoly_cons, toPoly_cons, toPoly_cons, ih, Polynomial.C_add]
      ring

/-- sub -> difference, every pair -/
theorem toPoly_sub (p q : List ℚ) : toPoly (sub p q) = toPoly p - toPoly q := by
  induction p generalizing q with
  | nil =>
    cases q with
    | nil =>
      show toPoly [] = toPoly [] - toPoly []
      simp [toPoly_nil]
    | cons b q =>
      show toPoly ((b :: q).map fun c => -c) = toPoly [] - toPoly (b :: q)
      rw [toPoly_map_neg, toPoly_nil, zero_sub]
  | cons a p ih =>
    cases q with
    | nil =>
      show toPoly (a :: p) = toPoly (a :: p) - toPoly []
      simp [toPoly_nil]
    | cons b q =>
      show toPoly ((a - b) :: sub p q) = toPoly (a :: p) - toPoly (b :: q)
      rw [toPoly_cons, toPoly_cons, toPoly_cons, ih, Polynomial.C_sub]
      ring

/-- mul -> product, every pair
      empty list = 0 -/
theorem toPoly_mul (p q : List ℚ) : toPoly (mul p q) = toPoly p * toPoly q := by
  have key : ∀ p : List ℚ,
      toPoly (p.foldr (fun c acc => add (q.map (c * ·)) (0 :: acc)) []) = toPoly p * toPoly q := by
    intro p
    induction p with
    | nil => simp [toPoly_nil]
    | cons c p ih =>
      simp only [List.foldr_cons, toPoly_add, toPoly_map_mul, toPoly_cons, ih]
      simp only [map_zero, zero_add]
      ring
  unfold mul
  split
  · rename_i h
    rw [List.isEmpty_iff.mp h]
    simp [toPoly_nil]
  · exact key p

/-- Trailing zeros dropped
      same polynomial -/
theorem toPoly_trim (p : List ℚ) : toPoly (trim p) = toPoly p := by
  have hp : p = trim p ++ (p.reverse.takeWhile (· == 0)).reverse := by
    unfold trim
    rw [← List.reverse_append, List.takeWhile_append_dropWhile, List.reverse_reverse]
  conv_rhs => rw [hp]
  rw [toPoly_append, toPoly_eq_zero_of_forall (p.reverse.takeWhile (· == 0)).reverse ?_, mul_zero,
    add_zero]
  intro x hx
  rw [List.mem_reverse] at hx
  simpa using List.mem_takeWhile_imp hx

/-- scoped 1 = [1] -> 1 -/
theorem toPoly_one : toPoly (1 : List ℚ) = 1 := by
  show toPoly [1] = 1
  simp [toPoly_cons, toPoly_nil]

/-- scoped 0 = [0] -> 0 -/
theorem toPoly_zero : toPoly (0 : List ℚ) = 0 := by
  show toPoly [0] = 0
  simp [toPoly_cons, toPoly_nil]

/-- scoped + = add -> sum -/
theorem toPoly_add_inst (p q : List ℚ) :
    toPoly (p + q) = toPoly p + toPoly q := toPoly_add p q

/-- scoped × = mul -> product -/
theorem toPoly_mul_inst (p q : List ℚ) :
    toPoly (p * q) = toPoly p * toPoly q := toPoly_mul p q

/-! ## 3. Quotient, crease: power series, every input -/

/-- quotientGo, k steps
      k entries -/
theorem quotientGo_length (u0 : ℚ) (ut : List ℚ) (k : ℕ) (r : List ℚ) :
    (quotientGo u0 ut k r).length = k := by
  induction k generalizing r with
  | zero => rfl
  | succ k ih => simp [quotientGo, ih]

/-- quotient p u
      |u| entries -/
theorem quotient_length (p u : List ℚ) : (quotient p u).length = u.length :=
  quotientGo_length _ _ _ _

/-- long division, k steps, u_0 ≠ 0: r = (u_0 :: ut) × quotientGo + X^k × e -/
theorem quotientGo_spec (u0 : ℚ) (ut : List ℚ) (hu : u0 ≠ 0) (k : ℕ) (r : List ℚ) :
    ∃ e : Polynomial ℚ,
      toPoly r = toPoly (u0 :: ut) * toPoly (quotientGo u0 ut k r) + Polynomial.X ^ k * e := by
  have toPoly_head_tail (r : List ℚ) : toPoly r = Polynomial.C (r.headD 0) + Polynomial.X * toPoly r.tail := by
    cases r with
    | nil => simp [toPoly_nil]
    | cons c r => rfl
  induction k generalizing r with
  | zero => exact ⟨toPoly r, by simp [quotientGo, toPoly_nil]⟩
  | succ k ih =>
    obtain ⟨e, he⟩ := ih (sub r.tail (ut.map ((r.headD 0 / u0) * ·)))
    refine ⟨e, ?_⟩
    rw [toPoly_sub, toPoly_map_mul, toPoly_cons] at he
    have hc : Polynomial.C (r.headD 0) = Polynomial.C u0 * Polynomial.C (r.headD 0 / u0) := by
      rw [← Polynomial.C_mul, mul_div_cancel₀ _ hu]
    have hr := toPoly_head_tail r
    simp only [quotientGo, toPoly_cons]
    linear_combination hr + hc + Polynomial.X * he

/-- quotient p u, u_0 ≠ 0: p = u × quotient p u + X^|u| × e, polynomials -/
theorem quotient_spec (p u : List ℚ) (hu : u.headD 0 ≠ 0) :
    ∃ e : Polynomial ℚ,
      toPoly p = toPoly u * toPoly (quotient p u) + Polynomial.X ^ u.length * e := by
  cases u with
  | nil => exact absurd rfl hu
  | cons u0 ut => exact quotientGo_spec u0 ut hu (ut.length + 1) p

/-- quotient p u, u_0 ≠ 0, n < |u|: entry n = coefficient n, p/u -/
theorem quotient_coeff (p u : List ℚ) (hu : u.headD 0 ≠ 0) (n : ℕ) (hn : n < u.length) :
    (quotient p u).getD n 0 = PowerSeries.coeff n (toPS p * (toPS u)⁻¹) := by
  obtain ⟨e, he⟩ := quotient_spec p u hu
  have hU : PowerSeries.constantCoeff (toPS u) ≠ 0 := by rwa [toPS_constantCoeff]
  have hinv := PowerSeries.mul_inv_cancel (toPS u) hU
  have he' : toPS p = toPS u * toPS (quotient p u) + PowerSeries.X ^ u.length * (e : PowerSeries ℚ) := by
    simp only [toPS, he, Polynomial.coe_add, Polynomial.coe_mul, Polynomial.coe_pow, Polynomial.coe_X]
  have h2 : toPS p * (toPS u)⁻¹ =
      toPS (quotient p u) + PowerSeries.X ^ u.length * ((e : PowerSeries ℚ) * (toPS u)⁻¹) := by
    rw [he']
    linear_combination (toPS (quotient p u)) * hinv
  rw [h2, map_add, PowerSeries.coeff_X_pow_mul', toPS_coeff]
  simp [show ¬(u.length ≤ n) by omega]

/-- crease u
      |u| entries -/
theorem crease_length (u : List ℚ) :
    (crease u).length = u.length := quotient_length _ _

/-- crease u, u_0 ≠ 0: 1 = u × crease u + X^|u| × e, polynomials -/
theorem crease_spec (u : List ℚ) (hu : u.headD 0 ≠ 0) :
    ∃ e : Polynomial ℚ, 1 = toPoly u * toPoly (crease u) + Polynomial.X ^ u.length * e := by
  obtain ⟨e, he⟩ := quotient_spec [1] u hu
  have h1 : toPoly [1] = 1 := by simp [toPoly_cons, toPoly_nil]
  rw [h1] at he
  exact ⟨e, he⟩

/-- crease u, u_0 ≠ 0, n < |u|: entry n = coefficient n, 1/u -/
theorem crease_coeff (u : List ℚ) (hu : u.headD 0 ≠ 0) (n : ℕ) (hn : n < u.length) :
    (crease u).getD n 0 = PowerSeries.coeff n (toPS u)⁻¹ := by
  have h := quotient_coeff [1] u hu n hn
  have h1 : toPS [1] = 1 := by simp [toPS, toPoly_cons, toPoly_nil]
  rw [h1, one_mul] at h
  exact h

/-- series J̇ J̇ = ε: u_0 ≠ 0 => crease (crease u) = u, every u -/
theorem series_crease_crease (u : List ℚ) (hu : u.headD 0 ≠ 0) :
    crease (crease u) = u := by
  obtain ⟨e, he⟩ := crease_spec u hu
  have hpe : (1 : PowerSeries ℚ) =
      toPS u * toPS (crease u) + PowerSeries.X ^ u.length * (e : PowerSeries ℚ) := by
    have h := congrArg (fun f : Polynomial ℚ => (f : PowerSeries ℚ)) he
    simpa only [toPS, Polynomial.coe_one, Polynomial.coe_add, Polynomial.coe_mul, Polynomial.coe_pow,
      Polynomial.coe_X] using h
  have hL : 0 < u.length := by
    cases u with
    | nil => exact absurd rfl hu
    | cons _ _ => simp
  have hv0 : (crease u).headD 0 ≠ 0 := by
    have h := crease_coeff u hu 0 hL
    rw [getD_zero_headD, PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.constantCoeff_inv,
      toPS_constantCoeff] at h
    rw [h]
    exact inv_ne_zero hu
  have hV : PowerSeries.constantCoeff (toPS (crease u)) ≠ 0 := by rwa [toPS_constantCoeff]
  have hinvV := PowerSeries.mul_inv_cancel (toPS (crease u)) hV
  have key : (toPS (crease u))⁻¹ =
      toPS u + PowerSeries.X ^ u.length * ((e : PowerSeries ℚ) * (toPS (crease u))⁻¹) := by
    linear_combination (toPS (crease u))⁻¹ * hpe + (toPS u) * hinvV
  apply eq_of_getD _ _ (by rw [crease_length, crease_length])
  intro n hn
  rw [crease_length, crease_length] at hn
  rw [crease_coeff (crease u) hv0 n (by rw [crease_length]; exact hn), key, map_add,
    PowerSeries.coeff_X_pow_mul', toPS_coeff]
  simp [show ¬(u.length ≤ n) by omega]

/-! ## 4. Read: coefficients, power series; expansion, z → ∞ -/

/-- read c m
      m entries, every pair -/
theorem read_length (c : List ℚ × List ℚ) (m : ℕ) : (read c m).length = m := by
  unfold read
  rw [List.length_take, quotient_length, List.length_append, List.length_replicate]
  omega

/-- dropWhile zero, nonempty
      head ≠ 0 -/
theorem dropWhile_zero_headD (l : List ℚ) (h : l.dropWhile (· == 0) ≠ []) :
    (l.dropWhile (· == 0)).headD 0 ≠ 0 := by
  induction l with
  | nil => exact absurd rfl h
  | cons x xs ih =>
    by_cases hx : x = 0
    · have h1 : (x :: xs).dropWhile (· == (0 : ℚ)) = xs.dropWhile (· == 0) := by
        simp [hx]
      rw [h1] at h ⊢
      exact ih h
    · have h1 : (x :: xs).dropWhile (· == (0 : ℚ)) = x :: xs := by
        simp [hx]
      rwa [h1]

/-- trim p ≠ [] => last entry = reversed head ≠ 0 -/
theorem trim_reverse_headD (p : List ℚ) (h : trim p ≠ []) :
    (trim p).reverse.headD 0 ≠ 0 := by
  have h' : p.reverse.dropWhile (· == 0) ≠ [] := by
    intro h0
    apply h
    unfold trim
    rw [h0]
    rfl
  unfold trim
  rw [List.reverse_reverse]
  exact dropWhile_zero_headD _ h'

/-- read (A, B) m, trim B ≠ [], n < m: entry n = coefficient n, X^(|trim B| - 1 - |trim A|) × (trim A, reversed) / (trim B, reversed) -/
theorem read_coeff (A B : List ℚ) (m n : ℕ) (hB : trim B ≠ []) (hn : n < m) :
    (read (A, B) m).getD n 0 = PowerSeries.coeff n
      (PowerSeries.X ^ ((trim B).length - 1 - (trim A).length) * toPS (trim A).reverse *
        (toPS (trim B).reverse)⁻¹) := by
  have hD : ((trim B).reverse ++ List.replicate m 0).headD 0 ≠ 0 := by
    have h1 := trim_reverse_headD B hB
    have hne : (trim B).reverse ≠ [] := by simpa using hB
    obtain ⟨x, xs, hx⟩ := List.exists_cons_of_ne_nil hne
    rw [hx] at h1 ⊢
    exact h1
  have hlen : n < ((trim B).reverse ++ List.replicate m 0).length := by simp; omega
  have hN : toPS ((trim A ++ List.replicate ((trim B).length - 1 - (trim A).length) 0).reverse) =
      PowerSeries.X ^ ((trim B).length - 1 - (trim A).length) * toPS (trim A).reverse := by
    simp only [toPS, List.reverse_append, List.reverse_replicate, toPoly_append, toPoly_replicate_zero,
      List.length_replicate, zero_add, Polynomial.coe_mul, Polynomial.coe_pow, Polynomial.coe_X]
  have hDen : toPS ((trim B).reverse ++ List.replicate m 0) = toPS (trim B).reverse := by
    simp only [toPS, toPoly_append, toPoly_replicate_zero, mul_zero, add_zero]
  have htake : ∀ Q : List ℚ, n < Q.length → (Q.take m).getD n 0 = Q.getD n 0 := by
    intro Q hQ
    have h1 : n < (Q.take m).length := by rw [List.length_take]; omega
    rw [List.getD_eq_getElem _ _ h1, List.getD_eq_getElem _ _ hQ, List.getElem_take]
  show ((quotient ((trim A ++ List.replicate ((trim B).length - 1 - (trim A).length) 0).reverse)
    ((trim B).reverse ++ List.replicate m 0)).take m).getD n 0 = _
  rw [htake _ (by rw [quotient_length]; exact hlen), quotient_coeff _ _ hD n hlen, hN, hDen]

/-- degree ≤ length - 1 -/
theorem toPoly_natDegree_le (l : List ℚ) :
    (toPoly l).natDegree ≤ l.length - 1 := by
  rw [Polynomial.natDegree_le_iff_coeff_eq_zero]
  intro N hN
  rw [toPoly_coeff, List.getD_eq_default _ _ (by omega)]

/-- reversed, j < |l|: entry j = entry |l| - 1 - j -/
theorem getD_reverse_zero (l : List ℚ) (j : ℕ) (hj : j < l.length) :
    l.reverse.getD j 0 = l.getD (l.length - 1 - j) 0 := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_reverse hj, ← List.getD_eq_getElem?_getD]

/-- reflect F, |l| ≤ F + 1: reflect F (toPoly l) = X^(F + 1 - |l|) × (l reversed) -/
theorem toPoly_reflect (l : List ℚ) (F : ℕ) (h : l.length ≤ F + 1) :
    Polynomial.reflect F (toPoly l) = Polynomial.X ^ (F + 1 - l.length) * toPoly l.reverse := by
  ext i
  rw [Polynomial.coeff_reflect, toPoly_coeff, Polynomial.coeff_X_pow_mul', toPoly_coeff]
  by_cases hi : i ≤ F
  · rw [Polynomial.revAt_le hi]
    split_ifs with hk
    · rw [getD_reverse_zero _ _ (by omega)]
      congr 1
      omega
    · rw [List.getD_eq_default _ _ (by omega)]
  · rw [Polynomial.revAt_eq_self_of_lt (by omega), List.getD_eq_default _ _ (by omega)]
    split_ifs with hk
    · rw [List.getD_eq_default _ _ (by simp; omega)]
    · rfl

/-- take m, drop m, m ≤ |l|: l = take + X^m × drop -/
theorem toPoly_take_drop (l : List ℚ) (m : ℕ) (h : m ≤ l.length) :
    toPoly l = toPoly (l.take m) + Polynomial.X ^ m * toPoly (l.drop m) := by
  conv_lhs => rw [← List.take_append_drop m l]
  rw [toPoly_append, List.length_take, Nat.min_eq_left h]

/-- trim B ≠ []: degree B = |trim B| - 1 -/
theorem toPoly_degree_trim (B : List ℚ) (hB : trim B ≠ []) :
    (toPoly B).degree = ((trim B).length - 1 : ℕ) := by
  rw [← toPoly_trim]
  have hlast : (trim B).getD ((trim B).length - 1) 0 ≠ 0 := by
    have h := trim_reverse_headD B hB
    rwa [← getD_zero_headD, getD_reverse_zero _ 0 (List.length_pos_of_ne_nil hB),
      Nat.sub_zero] at h
  have hc : (toPoly (trim B)).coeff ((trim B).length - 1) ≠ 0 := by rwa [toPoly_coeff]
  have hne : toPoly (trim B) ≠ 0 := fun h0 => hc (by rw [h0, Polynomial.coeff_zero])
  rw [Polynomial.degree_eq_natDegree hne,
    Polynomial.natDegree_eq_of_le_of_coeff_ne_zero (toPoly_natDegree_le _) hc]

/-- leading case, numerator a (|a| = d), denominator b (|b| = d + 1, last ≠ 0), m ≥ 1, j ≥ d: coefficient j, X^m a - b × (quotient's first m, reversed) = 0 -/
theorem quotient_at_infinity (a b : List ℚ) (m d j : ℕ) (hb : b.reverse.headD 0 ≠ 0)
    (hbd : b.length = d + 1) (had : a.length = d) (hm : 1 ≤ m) (hj : d ≤ j) :
    (Polynomial.X ^ m * toPoly a -
      toPoly b * toPoly ((quotient a.reverse (b.reverse ++ List.replicate m 0)).take m).reverse).coeff j
      = 0 := by
  have hD : (b.reverse ++ List.replicate m 0).headD 0 ≠ 0 := by
    have hne : b.reverse ≠ [] := by
      rw [ne_eq, List.reverse_eq_nil_iff]
      intro h0
      rw [h0] at hbd
      simp at hbd
    obtain ⟨x, xs, hx⟩ := List.exists_cons_of_ne_nil hne
    rw [hx] at hb ⊢
    exact hb
  obtain ⟨e, he⟩ := quotient_spec a.reverse (b.reverse ++ List.replicate m 0) hD
  have hQlen : (quotient a.reverse (b.reverse ++ List.replicate m 0)).length = d + 1 + m := by
    rw [quotient_length]
    simp [hbd]
  have hDen : toPoly (b.reverse ++ List.replicate m 0) = toPoly b.reverse := by
    rw [toPoly_append, toPoly_replicate_zero, mul_zero, add_zero]
  have hDlen : (b.reverse ++ List.replicate m 0).length = d + 1 + m := by simp [hbd]
  rw [hDen, hDlen] at he
  generalize quotient a.reverse (b.reverse ++ List.replicate m 0) = Q at he hQlen ⊢
  rw [toPoly_take_drop Q m (by omega)] at he
  have hG : toPoly a.reverse - toPoly b.reverse * toPoly (Q.take m) = Polynomial.X ^ m *
      (toPoly b.reverse * toPoly (Q.drop m) + Polynomial.X ^ (d + 1) * e) := by
    rw [he]
    ring
  have hGlow : ∀ i < m, (toPoly a.reverse - toPoly b.reverse * toPoly (Q.take m)).coeff i = 0 := by
    intro i hi
    rw [hG, Polynomial.coeff_X_pow_mul', ite_eq_right (by omega)]
  have h1 : (toPoly b.reverse).natDegree ≤ d := by
    have := toPoly_natDegree_le b.reverse
    rw [List.length_reverse, hbd] at this
    omega
  have h2 : (toPoly (Q.take m)).natDegree ≤ m - 1 := by
    have := toPoly_natDegree_le (Q.take m)
    rw [List.length_take, hQlen] at this
    omega
  have hGdeg : (toPoly a.reverse - toPoly b.reverse * toPoly (Q.take m)).natDegree ≤ d + (m - 1) := by
    refine (Polynomial.natDegree_sub_le _ _).trans (max_le ?_ ?_)
    · have := toPoly_natDegree_le a.reverse
      rw [List.length_reverse, had] at this
      omega
    · exact Polynomial.natDegree_mul_le.trans (by omega)
  have hrN : Polynomial.reflect (d + (m - 1)) (toPoly a.reverse) = Polynomial.X ^ m * toPoly a := by
    rw [toPoly_reflect _ _ (by rw [List.length_reverse, had]; omega), List.reverse_reverse,
      List.length_reverse, had]
    congr 2
    omega
  have hrBT : Polynomial.reflect (d + (m - 1)) (toPoly b.reverse * toPoly (Q.take m)) =
      toPoly b * toPoly (Q.take m).reverse := by
    rw [Polynomial.reflect_mul _ _ h1 h2, toPoly_reflect _ _ (by rw [List.length_reverse, hbd]),
      toPoly_reflect _ _ (by rw [List.length_take, hQlen]; omega), List.reverse_reverse,
      List.length_reverse, hbd, List.length_take, hQlen]
    have e1 : d + 1 - (d + 1) = 0 := by omega
    have e2 : m - 1 + 1 - min m (d + 1 + m) = 0 := by omega
    rw [e1, e2, pow_zero, one_mul, one_mul]
  have hR : Polynomial.X ^ m * toPoly a - toPoly b * toPoly (Q.take m).reverse =
      Polynomial.reflect (d + (m - 1)) (toPoly a.reverse - toPoly b.reverse * toPoly (Q.take m)) := by
    rw [Polynomial.reflect_sub, hrN, hrBT]
  rw [hR, Polynomial.coeff_reflect]
  by_cases hjF : j ≤ d + (m - 1)
  · rw [Polynomial.revAt_le hjF]
    exact hGlow _ (by omega)
  · rw [Polynomial.revAt_eq_self_of_lt (by omega)]
    exact Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)

/-- read, z → ∞: trim B ≠ [], deg A < deg B, every m: deg (X^m A - B × (read (A, B) m, reversed)) < deg B
      A/B = Σ t_n z^(-n-1) -/
theorem read_at_infinity (A B : List ℚ) (m : ℕ) (hB : trim B ≠ [])
    (hAB : (trim A).length < (trim B).length) :
    (Polynomial.X ^ m * toPoly A - toPoly B * toPoly (read (A, B) m).reverse).degree <
      (toPoly B).degree := by
  rw [toPoly_degree_trim B hB, Polynomial.degree_lt_iff_coeff_zero]
  intro j hj
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · have h0 : read (A, B) 0 = [] := List.eq_nil_of_length_eq_zero (read_length _ 0)
    rw [h0, List.reverse_nil, toPoly_nil, mul_zero, sub_zero, pow_zero, one_mul, ← toPoly_trim,
      toPoly_coeff, List.getD_eq_default _ _ (by omega)]
  · have hpad : toPoly A =
        toPoly (trim A ++ List.replicate ((trim B).length - 1 - (trim A).length) 0) := by
      rw [toPoly_append, toPoly_replicate_zero, mul_zero, add_zero, toPoly_trim]
    rw [hpad, ← toPoly_trim B]
    exact quotient_at_infinity _ (trim B) m ((trim B).length - 1) j (trim_reverse_headD B hB)
      (by omega) (by simp; omega) hm hj

/-! ## 4b. Unit, seed: every length -/

/-- unit word [0; z], given, every length m ≥ 1: read 1, 0, 0, ... -/
theorem unit_terms_every (m : ℕ) (hm : 1 ≤ m) :
    read (cf [[0, 1]]) m = 1 :: List.replicate (m - 1) 0 := by
  have hcf : cf [[0, 1]] = ([1], [0, 1]) := by
    show (([1] : List ℚ), add [0] (mul [0, 1] [1])) = ([1], [0, 1])
    simp [add, mul]
  have hA : trim [1] = [1] := by decide
  have hB : trim [0, 1] = [0, 1] := by decide
  have h1 : toPS [1] = 1 := by simp [toPS, toPoly_cons, toPoly_nil]
  have h10 : toPS [1, 0] = 1 := by simp [toPS, toPoly_cons, toPoly_nil]
  rw [hcf]
  apply eq_of_getD _ _ (by rw [read_length]; simp; omega)
  intro n hn
  rw [read_length] at hn
  rw [read_coeff _ _ m n (by rw [hB]; simp) hn, hA, hB]
  simp only [List.reverse_cons, List.reverse_nil, List.nil_append, List.cons_append,
    List.length_cons, List.length_nil]
  rw [h1, h10]
  cases n with
  | zero => simp
  | succ k => simp

/-- unit
      word [0; z], given, read: 1, 0, 0, ...
      40 terms -/
theorem unit_terms :
    read (cf [[0, 1]]) 40 = 1 :: List.replicate 39 0 := unit_terms_every 40 (by norm_num)

/-! ## 5. Pair action: lists -> polynomials -/

/-- word's pair, lists, read -> word's pair, polynomials: every quotient list -/
theorem toPoly_word (qs : List (List ℚ)) :
    Prod.map toPoly toPoly (Pair.word qs) = Pair.word (qs.map toPoly) := by
  induction qs with
  | nil =>
    show (toPoly (1 : List ℚ), toPoly (0 : List ℚ)) = ((1 : Polynomial ℚ), (0 : Polynomial ℚ))
    rw [toPoly_one, toPoly_zero]
  | cons q r ih =>
    show (toPoly ((Pair.word r).2 + q * (Pair.word r).1), toPoly (Pair.word r).1) =
      ((Pair.word (r.map toPoly)).2 + toPoly q * (Pair.word (r.map toPoly)).1,
        (Pair.word (r.map toPoly)).1)
    rw [← ih, toPoly_add_inst, toPoly_mul_inst]
    rfl

/-- cf's pair, lists, read -> J̇ word's pair, polynomials -/
theorem toPoly_cf (qs : List (List ℚ)) :
    Prod.map toPoly toPoly (cf qs) = Pair.crease (Pair.word (qs.map toPoly)) := by
  rw [← toPoly_word]
  rfl

/-- jpair, lists, read -> J-fraction's K-level pair, polynomials: `Pair.steps`, z = X, letters constants -/
theorem toPoly_jpair (al be : List ℚ) (K : ℕ) :
    Prod.map toPoly toPoly (jpair al be K) =
      Pair.steps Polynomial.X ((List.range K).map fun i =>
        (Polynomial.C (al.getD i 0), Polynomial.C (if i = 0 then 1 else be.getD (i - 1) 0)))
        (Pair.crease Pair.given) := by
  unfold jpair Pair.steps
  simp only [List.foldr_map]
  induction (List.range K) with
  | nil =>
    show (toPoly (0 : List ℚ), toPoly (1 : List ℚ)) = ((0 : Polynomial ℚ), (1 : Polynomial ℚ))
    rw [toPoly_one, toPoly_zero]
  | cons i l ih =>
    have toPoly_neg (p : List ℚ) : toPoly (-p) = -toPoly p := toPoly_map_neg p
    have hstep (z al be : List ℚ) (v : List ℚ × List ℚ) : Prod.map toPoly toPoly (Pair.step z al be v) =
        Pair.step (toPoly z) (toPoly al) (toPoly be) (Prod.map toPoly toPoly v) := by
      simp only [Pair.step, Pair.place, Pair.crease, Pair.shift, Prod.map, toPoly_add_inst, toPoly_mul_inst,
        toPoly_neg, toPoly_one]
    rw [List.foldr_cons, List.foldr_cons, hstep, ih]
    simp [toPoly_cons, toPoly_nil]

/-! ## 6. Read: A/B alone decides; one-level J-fraction -/

/-- toPoly B ≠ 0 => trim B ≠ [] -/
theorem trim_ne_nil_of_toPoly (B : List ℚ) (hB : toPoly B ≠ 0) :
    trim B ≠ [] := by
  intro h
  apply hB
  rw [← toPoly_trim, h, toPoly_nil]

/-- toPoly B ≠ 0, deg A < deg B => |trim A| < |trim B| -/
theorem trim_length_lt_of_degree (A B : List ℚ) (hB : toPoly B ≠ 0)
    (h : (toPoly A).degree < (toPoly B).degree) : (trim A).length < (trim B).length := by
  have hB' := trim_ne_nil_of_toPoly B hB
  have hLB := List.length_pos_of_ne_nil hB'
  rw [toPoly_degree_trim B hB'] at h
  by_cases hA : trim A = []
  · rw [hA]
    exact hLB
  · rw [toPoly_degree_trim A hA] at h
    have h' : (trim A).length - 1 < (trim B).length - 1 := by exact_mod_cast h
    have hLA := List.length_pos_of_ne_nil hA
    omega

/-- read
      A/B alone decides: B, B' ≠ 0, deg A < deg B, deg A' < deg B', A·B' = A'·B => read (A, B) m = read (A', B') m, every m -/
theorem read_eq_of_cross (A B A' B' : List ℚ) (m : ℕ) (hB : toPoly B ≠ 0) (hB' : toPoly B' ≠ 0)
    (hAB : (toPoly A).degree < (toPoly B).degree) (hAB' : (toPoly A').degree < (toPoly B').degree)
    (hx : toPoly A * toPoly B' = toPoly A' * toPoly B) :
    read (A, B) m = read (A', B') m := by
  have h1 := read_at_infinity A B m (trim_ne_nil_of_toPoly B hB) (trim_length_lt_of_degree A B hB hAB)
  have h2 := read_at_infinity A' B' m (trim_ne_nil_of_toPoly B' hB')
    (trim_length_lt_of_degree A' B' hB' hAB')
  have hdiff : toPoly B' * (Polynomial.X ^ m * toPoly A - toPoly B * toPoly (read (A, B) m).reverse) -
      toPoly B * (Polynomial.X ^ m * toPoly A' - toPoly B' * toPoly (read (A', B') m).reverse) =
      toPoly B * toPoly B' *
        (toPoly (read (A', B') m).reverse - toPoly (read (A, B) m).reverse) := by
    linear_combination Polynomial.X ^ m * hx
  have hlt : (toPoly B' * (Polynomial.X ^ m * toPoly A - toPoly B * toPoly (read (A, B) m).reverse) -
      toPoly B * (Polynomial.X ^ m * toPoly A' - toPoly B' * toPoly (read (A', B') m).reverse)).degree <
      (toPoly B * toPoly B').degree := by
    refine lt_of_le_of_lt (Polynomial.degree_sub_le _ _) (max_lt ?_ ?_)
    · rw [Polynomial.degree_mul, Polynomial.degree_mul, add_comm (toPoly B).degree]
      exact WithBot.add_lt_add_left (Polynomial.degree_ne_bot.mpr hB') h1
    · rw [Polynomial.degree_mul, Polynomial.degree_mul]
      exact WithBot.add_lt_add_left (Polynomial.degree_ne_bot.mpr hB) h2
  have hT : toPoly (read (A', B') m).reverse - toPoly (read (A, B) m).reverse = 0 := by
    by_contra hne
    rw [hdiff] at hlt
    exact absurd hlt (not_lt.mpr (Polynomial.degree_le_mul_left _ hne))
  have hrev : (read (A, B) m).reverse = (read (A', B') m).reverse :=
    eq_of_getD _ _ (by simp [read_length]) fun n _ => by
      rw [← toPoly_coeff, ← toPoly_coeff, (sub_eq_zero.mp hT).symm]
  exact List.reverse_inj.mp hrev

end SunyaAxiom.Series
/-! # List operations: entries = Finset formulas, every list
      22 steps, every length N
      windows = laws, N = 40 -/

namespace Origami

open scoped BigOperators

/-! ### 0. List tools -/

/-- Range map
      entry n = g n
      every n < N -/
theorem range_map_getD {α : Type*} (g : ℕ → α) (d : α) {N n : ℕ} (hn : n < N) :
    ((List.range N).map g).getD n d = g n := by
  rw [List.getD_eq_getElem?_getD, List.getElem?_map, List.getElem?_range hn]
  rfl

/-- list sum, range map = Finset sum -/
theorem list_sum_range (g : ℕ → Rat) (n : ℕ) :
    ((List.range n).map g).sum = ∑ k ∈ Finset.range n, g k := by
  induction n with
  | zero => simp
  | succ m ih => simp [List.range_succ, Finset.sum_range_succ, ih]

/-- tail
      entry n = entry n + 1 -/
theorem tail_getD (l : List Rat) (n : ℕ) :
    l.tail.getD n 0 = l.getD (n + 1) 0 := by
  cases l <;> simp

/-- take m
      entry n kept, n < m -/
theorem take_getD (l : List Rat) {m n : ℕ} (h : n < m) :
    (l.take m).getD n 0 = l.getD n 0 := by
  simp only [List.getD_eq_getElem?_getD, List.getElem?_take, h, ↓reduceIte]

/-- One entry appended
      entry length = e -/
theorem snoc_getD_eq (l : List Rat) (e : Rat) {n : ℕ} (h : l.length = n) :
    (l ++ [e]).getD n 0 = e := by
  subst h
  rw [List.getD_append_right l [e] 0 l.length le_rfl, Nat.sub_self]
  rfl

/-- Appending fold, range m
      length m -/
theorem foldApp_length (g : List Rat → ℕ → Rat) (m : ℕ) :
    ((List.range m).foldl (fun s i => s ++ [g s i]) []).length = m := by
  induction m with
  | zero => rfl
  | succ m ih => simp [List.range_succ, List.foldl_append, ih]

/-- Appending fold
      range (m + 1) = range m ++ [g] -/
theorem foldApp_succ (g : List Rat → ℕ → Rat) (m : ℕ) :
    (List.range (m + 1)).foldl (fun s i => s ++ [g s i]) [] =
      (List.range m).foldl (fun s i => s ++ [g s i]) [] ++
        [g ((List.range m).foldl (fun s i => s ++ [g s i]) []) m] := by
  rw [List.range_succ, List.foldl_append]
  rfl

/-- Appending fold
      first n entries = fold, range n
      n ≤ m -/
theorem foldApp_take (g : List Rat → ℕ → Rat) {m n : ℕ} (h : n ≤ m) :
    ((List.range m).foldl (fun s i => s ++ [g s i]) []).take n =
      (List.range n).foldl (fun s i => s ++ [g s i]) [] := by
  induction m with
  | zero =>
    obtain rfl : n = 0 := by omega
    rfl
  | succ m ih =>
    rcases Nat.lt_or_ge n (m + 1) with hn | hn
    · rw [foldApp_succ, List.take_append_of_le_length (by rw [foldApp_length]; omega),
        ih (by omega)]
    · obtain rfl : n = m + 1 := by omega
      exact List.take_of_length_le (by rw [foldApp_length])

/-- Appending fold
      entry n = g (first n entries) n
      n < m -/
theorem foldApp_getD (g : List Rat → ℕ → Rat) {m n : ℕ} (h : n < m) :
    ((List.range m).foldl (fun s i => s ++ [g s i]) []).getD n 0 =
      g ((List.range n).foldl (fun s i => s ++ [g s i]) []) n := by
  rw [← take_getD _ (Nat.lt_add_one n), foldApp_take g (h : n + 1 ≤ m), foldApp_succ]
  exact snoc_getD_eq _ _ (foldApp_length g n)

/-! ### 1. Operation bridges: every list, every index -/

/-- scan, sums, start c
      entry i = c + sum f k, k < i
      every i ≤ length -/
theorem scanl_add_getD (f : List Rat) (c : Rat) (i : ℕ) (hi : i ≤ f.length) :
    (f.scanl (fun x y => x + y) c).getD i 0 = c + ∑ k ∈ Finset.range i, f.getD k 0 := by
  induction f generalizing c i with
  | nil =>
    obtain rfl : i = 0 := by simpa using hi
    simp
  | cons x xs ih =>
    cases i with
    | zero => simp
    | succ j =>
      rw [List.scanl_cons, List.getD_cons_succ, ih (c + x) j (by simpa using hi),
        Finset.sum_range_succ']
      simp only [List.getD_cons_succ, List.getD_cons_zero]
      ring

/-- Euler factor
      list + one entry -> product + one entry -/
theorem timesEulerFactor_snoc (k : ℕ) (l : List Rat) (v : Rat) :
    timesEulerFactor k (l ++ [v]) = timesEulerFactor k l ++
      [v + (if k ≤ (timesEulerFactor k l).length then
        (timesEulerFactor k l).getD ((timesEulerFactor k l).length - k) 0 else 0)] := by
  unfold timesEulerFactor
  rw [List.foldl_append]
  rfl

/-- Euler factor
      length kept -/
theorem timesEulerFactor_length (k : ℕ) (f : List Rat) :
    (timesEulerFactor k f).length = f.length := by
  induction f using List.reverseRecOn with
  | nil => rfl
  | append_singleton l v ih => rw [timesEulerFactor_snoc, List.length_append, ih]; simp

/-- Euler factor, k = 0: identity -/
theorem timesEulerFactor_zero (f : List Rat) : timesEulerFactor 0 f = f := by
  induction f using List.reverseRecOn with
  | nil => rfl
  | append_singleton l v ih =>
    rw [timesEulerFactor_snoc, ih, Nat.sub_zero, List.getD_eq_default l 0 le_rfl]
    simp

/-- Euler factor, k > 0: entry n = f n + entry (n - k) (k ≤ n)
      every list, every n < length -/
theorem timesEulerFactor_getD_rec (k : ℕ) (hk : 0 < k) (f : List Rat) (n : ℕ)
    (hn : n < f.length) :
    (timesEulerFactor k f).getD n 0 =
      f.getD n 0 + (if k ≤ n then (timesEulerFactor k f).getD (n - k) 0 else 0) := by
  induction f using List.reverseRecOn generalizing n with
  | nil => simp at hn
  | append_singleton l v ih =>
    have hlen := timesEulerFactor_length k l
    rw [List.length_append, List.length_singleton] at hn
    rw [timesEulerFactor_snoc]
    rcases Nat.lt_or_ge n l.length with h | h
    · rw [List.getD_append _ _ 0 _ (show n < (timesEulerFactor k l).length by omega),
        List.getD_append l [v] 0 n h, ih n h,
        List.getD_append _ _ 0 _ (show n - k < (timesEulerFactor k l).length by omega)]
    · obtain rfl : n = l.length := by omega
      rw [snoc_getD_eq (timesEulerFactor k l) _ hlen, snoc_getD_eq l v rfl, hlen]
      by_cases hkn : k ≤ l.length
      · simp only [hkn, ite_true]
        rw [List.getD_append _ _ 0 _ (show l.length - k < (timesEulerFactor k l).length by omega)]
      · simp only [hkn, ite_false]

/-- Euler factor 1/(1 - x^k)
      entry n = sum f (n - j k), j ≤ n / k
      every k, list, n < length -/
theorem timesEulerFactor_getD (k : ℕ) (f : List Rat) (n : ℕ) (hn : n < f.length) :
    (timesEulerFactor k f).getD n 0 = ∑ j ∈ Finset.range (n / k + 1), f.getD (n - j * k) 0 := by
  rcases Nat.eq_zero_or_pos k with rfl | hk
  · simp [timesEulerFactor_zero]
  · induction n using Nat.strong_induction_on with
    | _ n ih =>
      rw [timesEulerFactor_getD_rec k hk f n hn]
      split_ifs with hkn
      · have e : ∀ j ∈ Finset.range ((n - k) / k + 1),
            f.getD (n - (j + 1) * k) 0 = f.getD (n - k - j * k) 0 := by
          intro j _
          rw [add_one_mul]
          congr 1
          omega
        rw [ih (n - k) (by omega) (by omega)]
        conv_rhs => rw [Nat.div_eq_sub_div hk hkn, Finset.sum_range_succ']
        rw [Finset.sum_congr rfl e]
        simp only [Nat.zero_mul, Nat.sub_zero]
        ring
      · rw [Nat.div_eq_of_lt (show n < k by omega)]
        simp

/-- Euler factors
      one factor each, order kept -/
theorem timesEulerFactors_cons (k : ℕ) (ks : List ℕ) (f : List Rat) :
    timesEulerFactors (k :: ks) f = timesEulerFactors ks (timesEulerFactor k f) := rfl

/-- Euler factors
      one factor -/
theorem timesEulerFactors_singleton (k : ℕ) (f : List Rat) :
    timesEulerFactors [k] f = timesEulerFactor k f := rfl

/-- Euler factors
      length kept -/
theorem timesEulerFactors_length (ks : List ℕ) (f : List Rat) :
    (timesEulerFactors ks f).length = f.length := by
  induction ks generalizing f with
  | nil => rfl
  | cons k ks ih => rw [timesEulerFactors_cons, ih, timesEulerFactor_length]

/-- Series sum
      entry k = p k + q k -/
theorem series_add_getD (p q : List Rat) (k : ℕ) :
    (SunyaAxiom.Series.add p q).getD k 0 = p.getD k 0 + q.getD k 0 := by
  induction p generalizing q k with
  | nil => simp [SunyaAxiom.Series.add]
  | cons a p ih =>
    cases q with
    | nil => simp [SunyaAxiom.Series.add]
    | cons b q =>
      cases k with
      | zero => simp [SunyaAxiom.Series.add]
      | succ j => simp only [SunyaAxiom.Series.add, List.getD_cons_succ, ih]

/-- Series sum
      length = max -/
theorem series_add_length (p q : List Rat) :
    (SunyaAxiom.Series.add p q).length = max p.length q.length := by
  induction p generalizing q with
  | nil => simp [SunyaAxiom.Series.add]
  | cons a p ih =>
    cases q with
    | nil => simp [SunyaAxiom.Series.add]
    | cons b q => simp [SunyaAxiom.Series.add, ih]

/-- binomial row r
      entry k = C(r, k), every k -/
theorem choose_row_getD (r k : ℕ) :
    ((List.range (r + 1)).map fun j => (Nat.choose r j : Rat)).getD k 0 = Nat.choose r k := by
  rcases Nat.lt_or_ge k (r + 1) with h | h
  · exact range_map_getD _ _ h
  · rw [List.getD_eq_default ((List.range (r + 1)).map fun j => (Nat.choose r j : Rat)) 0
      (by simpa using h), Nat.choose_eq_zero_of_lt (show r < k by omega)]
    simp

/-- binomial row r -> row r + 1: (0 :: row) + row, Pascal's rule -/
theorem pascal_row_step (r : ℕ) :
    polyAdd (0 :: (List.range (r + 1)).map fun j => (Nat.choose r j : Rat))
        ((List.range (r + 1)).map fun j => (Nat.choose r j : Rat)) =
      (List.range (r + 1 + 1)).map fun j => (Nat.choose (r + 1) j : Rat) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [polyAdd, series_add_length]
  · intro k _
    rw [polyAdd, series_add_getD, choose_row_getD, choose_row_getD]
    cases k with
    | zero => simp
    | succ j =>
      rw [List.getD_cons_succ, choose_row_getD, Nat.choose_succ_succ']
      push_cast
      ring

/-- Pascal's rows
      first n rows = binomial rows C(r, k) -/
theorem pascal_eq_choose (n : ℕ) :
    pascal n = (List.range n).map fun r =>
      (List.range (r + 1)).map fun k => (Nat.choose r k : Rat) := by
  induction n with
  | zero => rfl
  | succ m ih =>
    unfold pascal at ih ⊢
    rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil, ih,
      List.map_append, List.map_singleton]
    cases m with
    | zero => rfl
    | succ m =>
      simp only [List.getLast?_map, List.getLast?_range, Nat.add_one_ne_zero, ↓reduceIte,
        Nat.add_sub_cancel, Option.map_some]
      rw [pascal_row_step m]

/-- Pascal's rows N, row r < N: entry k = C(r, k), every k -/
theorem pascal_getD_getD (N r k : ℕ) (hr : r < N) :
    ((pascal N).getD r []).getD k 0 = Nat.choose r k := by
  rw [pascal_eq_choose, range_map_getD _ _ hr, choose_row_getD]

/-- Binomial transform
      entry n = sum C(n, k) f k, k ≤ n
      every list, every n < length -/
theorem binomialTransform_getD (f : List Rat) (n : ℕ) (hn : n < f.length) :
    (binomialTransform f).getD n 0 =
      ∑ k ∈ Finset.range (n + 1), (Nat.choose n k : Rat) * f.getD k 0 := by
  simp only [binomialTransform]
  rw [range_map_getD _ _ hn, list_sum_range]
  exact Finset.sum_congr rfl fun k _ => by rw [pascal_getD_getD _ _ _ hn]

/-- parity sign = (-1)^m -/
theorem parity_sign (m : ℕ) :
    (if m % 2 = 0 then (1 : Rat) else -1) = (-1) ^ m := by
  rcases Nat.even_or_odd m with h | h
  · rw [h.neg_one_pow]
    simp [Nat.even_iff.mp h]
  · rw [h.neg_one_pow]
    simp [Nat.odd_iff.mp h]

/-- Inverse binomial transform
      entry n = sum (-1)^(n - k) C(n, k) f k, k ≤ n
      every list, every n < length -/
theorem binomialInverse_getD (f : List Rat) (n : ℕ) (hn : n < f.length) :
    (binomialInverse f).getD n 0 =
      ∑ k ∈ Finset.range (n + 1), (-1) ^ (n - k) * (Nat.choose n k : Rat) * f.getD k 0 := by
  simp only [binomialInverse]
  rw [range_map_getD _ _ hn, list_sum_range]
  exact Finset.sum_congr rfl fun k _ => by rw [pascal_getD_getD _ _ _ hn, parity_sign]

/-- ÷ 2^n
      entry n = f n / 2^n
      every list, every n < length -/
theorem divideByTwoPow_getD (f : List Rat) (n : ℕ) (hn : n < f.length) :
    (divideByTwoPow f).getD n 0 = f.getD n 0 / 2 ^ n := by
  rw [divideByTwoPow, range_map_getD _ _ hn]
  push_cast
  rfl

/-- ÷ (n + 1): entry n = f n / (n + 1)
      every list, every n < length -/
theorem divideByNPlusOne_getD (f : List Rat) (n : ℕ) (hn : n < f.length) :
    (divideByNPlusOne f).getD n 0 = f.getD n 0 / ((n : Rat) + 1) := by
  rw [divideByNPlusOne, range_map_getD _ _ hn]
  push_cast
  rfl

/-- scan, products, start c
      entry i = c * prod f k, k < i
      every i ≤ length -/
theorem scanl_mul_getD (f : List Rat) (c : Rat) (i : ℕ) (hi : i ≤ f.length) :
    (f.scanl (fun x y => x * y) c).getD i 0 = c * ∏ k ∈ Finset.range i, f.getD k 0 := by
  induction f generalizing c i with
  | nil =>
    obtain rfl : i = 0 := by simpa using hi
    simp
  | cons x xs ih =>
    cases i with
    | zero => simp
    | succ j =>
      rw [List.scanl_cons, List.getD_cons_succ, ih (c * x) j (by simpa using hi),
        Finset.prod_range_succ']
      simp only [List.getD_cons_succ, List.getD_cons_zero]
      ring

/-- row0 (r + 1) = row0 r + r + 1 -/
theorem row0_succ (r : ℕ) : row0 (r + 1) = row0 r + (r + 1) := by
  unfold row0
  rw [show (r + 1) * (r + 1 + 1) = r * (r + 1) + (r + 1) * 2 by ring,
    Nat.add_mul_div_right _ _ two_pos]

/-- triangle t, rows r < R, row order: length row0 R -/
theorem triangle_length (t : ℕ → ℕ → Rat) (R : ℕ) :
    ((List.range R).flatMap fun r => (List.range (r + 1)).map (t r)).length = row0 R := by
  induction R with
  | zero => rfl
  | succ R ih =>
    rw [List.range_succ, List.flatMap_append, List.length_append, ih, row0_succ]
    simp

/-- triangle t, rows r < R, row order: entry row0 r + k = t r k
      r < R, k ≤ r -/
theorem triangle_getD (t : ℕ → ℕ → Rat) {R r k : ℕ} (hr : r < R) (hk : k ≤ r) :
    ((List.range R).flatMap fun r => (List.range (r + 1)).map (t r)).getD (row0 r + k) 0 =
      t r k := by
  induction R with
  | zero => omega
  | succ R ih =>
    rw [List.range_succ, List.flatMap_append]
    rcases Nat.lt_or_ge r R with h | h
    · have hlt : row0 r + k <
          ((List.range R).flatMap fun r => (List.range (r + 1)).map (t r)).length := by
        rw [triangle_length]
        have : row0 (r + 1) ≤ row0 R := by
          unfold row0
          exact Nat.div_le_div_right (Nat.mul_le_mul (show r + 1 ≤ R by omega) (by omega))
        rw [row0_succ] at this
        omega
      rw [List.getD_append _ _ _ _ hlt, ih h]
    · obtain rfl : r = R := by omega
      have hle : ((List.range r).flatMap fun r => (List.range (r + 1)).map (t r)).length ≤
          row0 r + k := by
        rw [triangle_length]
        omega
      rw [List.getD_append_right _ _ _ _ hle, triangle_length, Nat.add_sub_cancel_left]
      simp only [List.flatMap_cons, List.flatMap_nil, List.append_nil]
      exact range_map_getD _ _ (show k < r + 1 by omega)

/-- divisors, m + 1: d = j + 1, j ≤ m, (m + 1) % (j + 1) = 0
      sums equal -/
theorem sum_divisors_succ (m : ℕ) (F : ℕ → Rat) :
    ∑ j ∈ (Finset.range (m + 1)).filter (fun j => (m + 1) % (j + 1) = 0), F (j + 1) =
      ∑ d ∈ (m + 1).divisors, F d := by
  apply Finset.sum_nbij' (fun j => j + 1) (fun d => d - 1)
  · intro j hj
    simp only [Finset.mem_filter, Finset.mem_range] at hj
    simp only [Nat.mem_divisors]
    exact ⟨Nat.dvd_of_mod_eq_zero hj.2, by omega⟩
  · intro d hd
    simp only [Nat.mem_divisors] at hd
    have hpos : 0 < d := Nat.pos_of_dvd_of_pos hd.1 (by omega)
    have hle : d ≤ m + 1 := Nat.le_of_dvd (by omega) hd.1
    simp only [Finset.mem_filter, Finset.mem_range]
    refine ⟨by omega, ?_⟩
    rw [Nat.sub_add_cancel hpos]
    exact Nat.mod_eq_zero_of_dvd hd.1
  · intro j _
    simp
  · intro d hd
    simp only [Nat.mem_divisors] at hd
    have hpos : 0 < d := Nat.pos_of_dvd_of_pos hd.1 (by omega)
    omega
  · intro j _
    rfl

/-- Moebius list
      entry i = mu(i + 1)
      every i < n -/
theorem moebiusMu_getD (n i : ℕ) (hi : i < n) :
    (moebiusMu n).getD i 0 = (ArithmeticFunction.moebius (i + 1) : Rat) := by
  have sum_moebius (n : ℕ) :
      ∑ d ∈ n.divisors, (ArithmeticFunction.moebius d : Rat) = if n = 1 then 1 else 0 := by
    have h := congrArg (Int.cast : ℤ → Rat) (show ∑ d ∈ n.divisors, ArithmeticFunction.moebius d =
      if n = 1 then 1 else 0 by rw [← ArithmeticFunction.coe_mul_zeta_apply,
        ArithmeticFunction.moebius_mul_coe_zeta, ArithmeticFunction.one_apply])
    push_cast at h
    exact h
  have moebiusMu_rec (i : ℕ) (hi : i < n) : (moebiusMu n).getD i 0 = if i = 0 then 1 else
      -(((List.range i).filter (fun j => (i + 1) % (j + 1) = 0)).map (fun j => (moebiusMu n).getD j 0)).sum := by
    have h1 : (moebiusMu n).getD i 0 = _ := foldApp_getD _ hi
    have h2 : (moebiusMu n).take i = _ := foldApp_take _ hi.le
    rw [h1, ← h2]
    split_ifs with h0
    · rfl
    · congr 2
      apply List.map_congr_left
      intro j hj
      exact take_getD _ (List.mem_range.mp (List.mem_filter.mp hj).1)
  induction i using Nat.strong_induction_on with
  | _ i ih =>
    rw [moebiusMu_rec i hi]
    split_ifs with h0
    · subst h0
      simp
    · have hmap : ((List.range i).filter (fun j => (i + 1) % (j + 1) = 0)).map
            (fun j => (moebiusMu n).getD j 0) =
          ((List.range i).filter (fun j => (i + 1) % (j + 1) = 0)).map
            (fun j => (ArithmeticFunction.moebius (j + 1) : Rat)) := by
        apply List.map_congr_left
        intro j hj
        have hj' : j < i := List.mem_range.mp (List.mem_filter.mp hj).1
        exact ih j hj' (by omega)
      have hfin : (((List.range i).filter (fun j => (i + 1) % (j + 1) = 0)).map
            (fun j => (ArithmeticFunction.moebius (j + 1) : Rat))).sum =
          ∑ j ∈ (Finset.range i).filter (fun j => (i + 1) % (j + 1) = 0),
            (ArithmeticFunction.moebius (j + 1) : Rat) := rfl
      rw [hmap, hfin]
      have hall := sum_divisors_succ i (fun d => (ArithmeticFunction.moebius d : Rat))
      rw [sum_moebius, Finset.range_add_one, Finset.filter_insert] at hall
      simp only [Nat.mod_self, show ¬(i + 1 = 1) by omega, ↓reduceIte] at hall
      rw [Finset.sum_insert (by simp)] at hall
      linarith

/-- Moebius inversion
      entry i = sum mu(d) f(e - 1), d e = i + 1
      every list, every i < length -/
theorem moebiusInversion_getD (f : List Rat) (i : ℕ) (hi : i < f.length) :
    (moebiusInversion f).getD i 0 =
      ∑ x ∈ (i + 1).divisorsAntidiagonal,
        (ArithmeticFunction.moebius x.1 : Rat) * f.getD (x.2 - 1) 0 := by
  simp only [moebiusInversion]
  rw [range_map_getD _ _ hi]
  have hmap : ((List.range (i + 1)).filter (fun j => (i + 1) % (j + 1) = 0)).map
        (fun j => (moebiusMu f.length).getD ((i + 1) / (j + 1) - 1) 0 * f.getD j 0) =
      ((List.range (i + 1)).filter (fun j => (i + 1) % (j + 1) = 0)).map
        (fun j => (ArithmeticFunction.moebius ((i + 1) / (j + 1)) : Rat) * f.getD j 0) := by
    apply List.map_congr_left
    intro j hj
    have hj' : j < i + 1 := List.mem_range.mp (List.mem_filter.mp hj).1
    have hpos : 0 < (i + 1) / (j + 1) := Nat.div_pos (by omega) (by omega)
    have hle : (i + 1) / (j + 1) ≤ i + 1 := Nat.div_le_self _ _
    rw [moebiusMu_getD _ _ (by omega), Nat.sub_add_cancel hpos]
  rw [hmap]
  change ∑ j ∈ (Finset.range (i + 1)).filter (fun j => (i + 1) % (j + 1) = 0),
      (ArithmeticFunction.moebius ((i + 1) / (j + 1)) : Rat) * f.getD j 0 = _
  rw [Nat.sum_divisorsAntidiagonal' (fun a b => (ArithmeticFunction.moebius a : Rat) * f.getD (b - 1) 0),
    ← sum_divisors_succ i (fun d => (ArithmeticFunction.moebius ((i + 1) / d) : Rat) * f.getD (d - 1) 0)]
  simp

/-- log derivative
      length = length - 1 -/
theorem logDerivative_length (p : List Rat) :
    (logDerivative p).length = p.length - 1 :=
  foldApp_length _ _

/-- log derivative
      entry n = (n + 1) p (n + 1) - sum entry j p (n - j), j < n
      every list, n + 1 < length -/
theorem logDerivative_getD (p : List Rat) (n : ℕ) (hn : n + 1 < p.length) :
    (logDerivative p).getD n 0 = ((n + 1 : ℕ) : Rat) * p.getD (n + 1) 0 -
      ∑ j ∈ Finset.range n, (logDerivative p).getD j 0 * p.getD (n - j) 0 := by
  have h1 : (logDerivative p).getD n 0 = _ := foldApp_getD _ (show n < p.length - 1 by omega)
  have h2 : (logDerivative p).take n = _ := foldApp_take _ (show n ≤ p.length - 1 by omega)
  rw [h1, ← h2, list_sum_range]
  congr 1
  apply Finset.sum_congr rfl
  intro j hj
  rw [take_getD _ (Finset.mem_range.mp hj)]

/-! ### 1b. Euler transform: product series, ℚ⟦X⟧ -/

section EulerSeries
open PowerSeries

/-- Euler factor k, iterated c times
      length kept -/
theorem iterate_length (k c : ℕ) (s : List ℚ) :
    ((timesEulerFactor k)^[c] s).length = s.length := by
  induction c with
  | zero => rfl
  | succ c ih => rw [Function.iterate_succ_apply', timesEulerFactor_length, ih]

/-- Series congruence, mod x^L
      left factor P kept -/
theorem ps_mul_congr (P A B : ℚ⟦X⟧) (L : ℕ) (h : ∀ n < L, coeff n A = coeff n B) :
    ∀ n < L, coeff n (P * A) = coeff n (P * B) := by
  intro n hn
  rw [coeff_mul, coeff_mul]
  refine Finset.sum_congr rfl fun x hx => ?_
  rw [Finset.HasAntidiagonal.mem_antidiagonal] at hx
  rw [h x.2 (by omega)]

/-- Euler factor, k > 0: (1 - x^k) · factor's series = list's series, mod x^length -/
theorem ps_timesEulerFactor (k : ℕ) (hk : 0 < k) (s : List ℚ) :
    ∀ n < s.length, coeff n ((1 - X ^ k) * PowerSeries.mk fun m => (timesEulerFactor k s).getD m 0) =
      coeff n (PowerSeries.mk fun m => s.getD m 0) := by
  intro n hn
  rw [sub_mul, one_mul, map_sub, coeff_X_pow_mul']
  simp only [coeff_mk]
  rw [timesEulerFactor_getD_rec k hk s n hn]
  ring

/-- Euler factor k, c times
      congruence P · list = 1, mod x^L -> P (1 - x^k)^c · result = 1 -/
theorem ps_iterate (k : ℕ) (hk : 0 < k) (L : ℕ) :
    ∀ (c : ℕ) (P : ℚ⟦X⟧) (s : List ℚ), s.length = L →
      (∀ n < L, coeff n (P * PowerSeries.mk fun m => s.getD m 0) = coeff n (1 : ℚ⟦X⟧)) →
      ∀ n < L, coeff n (P * (1 - X ^ k) ^ c *
        PowerSeries.mk fun m => ((timesEulerFactor k)^[c] s).getD m 0) = coeff n (1 : ℚ⟦X⟧) := by
  intro c
  induction c with
  | zero =>
    intro P s _ h n hn
    simpa using h n hn
  | succ c ih =>
    intro P s hs h n hn
    rw [Function.iterate_succ_apply']
    have hlen : ((timesEulerFactor k)^[c] s).length = L := by rw [iterate_length, hs]
    have e : P * (1 - X ^ k) ^ (c + 1) * PowerSeries.mk (fun m =>
          (timesEulerFactor k ((timesEulerFactor k)^[c] s)).getD m 0) =
        (P * (1 - X ^ k) ^ c) * ((1 - X ^ k) * PowerSeries.mk (fun m =>
          (timesEulerFactor k ((timesEulerFactor k)^[c] s)).getD m 0)) := by ring
    rw [e, ps_mul_congr _ _ _ L
      (fun m hm => ps_timesEulerFactor k hk _ m (by rw [hlen]; exact hm)) n hn]
    exact ih P s hs h n hn

/-- Euler factors (i + 1)^c_i, i < m, start u: congruence u = 1 -> prod (1 - x^(i + 1))^c_i · result = 1, mod x^L
      length kept -/
theorem ps_foldl (c : ℕ → ℕ) (u : List ℚ) (L : ℕ) (hu : u.length = L)
    (h1 : ∀ n < L, coeff n (PowerSeries.mk fun j => u.getD j 0) = coeff n (1 : ℚ⟦X⟧)) (m : ℕ) :
    ((List.range m).foldl (fun s i => (timesEulerFactor (i + 1))^[c i] s) u).length = L ∧
    ∀ n < L, coeff n ((∏ i ∈ Finset.range m, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i) *
      PowerSeries.mk fun j =>
        ((List.range m).foldl (fun s i => (timesEulerFactor (i + 1))^[c i] s) u).getD j 0) =
      coeff n (1 : ℚ⟦X⟧) := by
  induction m with
  | zero => exact ⟨hu, by simpa using h1⟩
  | succ m ih =>
    obtain ⟨hlen, hcong⟩ := ih
    rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil, Finset.prod_range_succ]
    exact ⟨by rw [iterate_length]; exact hlen,
      ps_iterate (m + 1) (Nat.succ_pos m) L (c m) _ _ hlen hcong⟩

/-- Start list 1, 0, ..., 0
      series coefficient n = 1's, every n -/
theorem ps_unit_start (L n : ℕ) :
    coeff n (PowerSeries.mk fun j => (1 :: List.replicate (L - 1) (0 : ℚ)).getD j 0) =
      coeff n (1 : ℚ⟦X⟧) := by
  rw [coeff_mk, coeff_one]
  cases n with
  | zero => simp
  | succ j =>
    simp [List.getD_eq_getElem?_getD, List.getElem?_replicate]
    split_ifs <;> rfl

/-- Euler transform
      length kept, nonempty list -/
theorem eulerTransform_length (f : List ℚ) (hf : 0 < f.length) :
    (eulerTransform f).length = f.length := by
  have hu : (1 :: List.replicate (f.length - 1) (0 : ℚ)).length = f.length := by simp; omega
  exact (ps_foldl (fun i => (f.getD i 0 / ((i + 1 : ℕ) : ℚ)).num.toNat) _ f.length hu
    (fun n _ => ps_unit_start f.length n) f.length).1

/-- Euler transform
      prod (1 - x^(i + 1))^c_i, i < length · transform's series = 1, mod x^length
      c_i = numerator (f i / (i + 1)), negative -> 0
      every list -/
theorem eulerTransform_mul (f : List ℚ) :
    ∀ n < f.length, coeff n ((∏ i ∈ Finset.range f.length,
        (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ (f.getD i 0 / ((i + 1 : ℕ) : ℚ)).num.toNat) *
      PowerSeries.mk fun j => (eulerTransform f).getD j 0) = coeff n (1 : ℚ⟦X⟧) := by
  intro n hn
  have hu : (1 :: List.replicate (f.length - 1) (0 : ℚ)).length = f.length := by simp; omega
  exact (ps_foldl (fun i => (f.getD i 0 / ((i + 1 : ℕ) : ℚ)).num.toNat) _ f.length hu
    (fun n _ => ps_unit_start f.length n) f.length).2 n hn

/-- Euler transform
      entry n = x^n coefficient, (prod (1 - x^(i + 1))^c_i, i < length)^(-1)
      c_i = numerator (f i / (i + 1)), negative -> 0
      every list, every n < length -/
theorem eulerTransform_getD (f : List ℚ) (n : ℕ) (hn : n < f.length) :
    (eulerTransform f).getD n 0 = coeff n (∏ i ∈ Finset.range f.length,
      (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ (f.getD i 0 / ((i + 1 : ℕ) : ℚ)).num.toNat)⁻¹ := by
  set P := ∏ i ∈ Finset.range f.length,
    (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ (f.getD i 0 / ((i + 1 : ℕ) : ℚ)).num.toNat with hP
  have hc : constantCoeff P ≠ 0 := by
    rw [hP, map_prod, Finset.prod_ne_zero_iff]
    intro i _
    simp
  have h := ps_mul_congr P⁻¹ _ _ f.length (eulerTransform_mul f) n hn
  rw [← mul_assoc, PowerSeries.inv_mul_cancel P hc, one_mul, mul_one, coeff_mk] at h
  exact h

end EulerSeries

/-! ### 2. Operations, closed-form lists g 0 .. g (N - 1): every length N -/

/-- Partial sums, list g
      entry n = sum g k, k ≤ n
      every N -/
theorem partialSums_range (g : ℕ → Rat) (N : ℕ) :
    partialSums ((List.range N).map g) =
      (List.range N).map fun n => ∑ k ∈ Finset.range (n + 1), g k := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [partialSums]
  · intro n hn
    simp [partialSums] at hn
    rw [partialSums, tail_getD, scanl_add_getD ((List.range N).map g) 0 (n + 1) (by simpa using hn), zero_add,
      range_map_getD _ _ hn]
    exact Finset.sum_congr rfl fun k hk =>
      range_map_getD _ _ (show k < N by have := Finset.mem_range.mp hk; omega)

/-- Adjacent sums, list g
      entry n = g n + g (n - 1) (n > 0)
      every N -/
theorem adjacentSums_range (g : ℕ → Rat) (N : ℕ) :
    adjacentSums ((List.range N).map g) =
      (List.range N).map fun n => g n + if n = 0 then 0 else g (n - 1) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [adjacentSums]
  · intro n hn
    simp [adjacentSums] at hn
    rw [adjacentSums, range_map_getD _ _ (by simpa using hn), range_map_getD _ _ hn, range_map_getD _ _ hn]
    split_ifs with h0
    · rfl
    · rw [range_map_getD _ _ (show n - 1 < N by omega)]

/-- Euler factor 1/(1 - x^k), list g
      entry n = sum g (n - j k), j ≤ n / k
      every k, N -/
theorem timesEulerFactor_range (k : ℕ) (g : ℕ → Rat) (N : ℕ) :
    timesEulerFactor k ((List.range N).map g) =
      (List.range N).map fun n => ∑ j ∈ Finset.range (n / k + 1), g (n - j * k) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [timesEulerFactor_length]
  · intro n hn
    simp only [timesEulerFactor_length, List.length_map, List.length_range] at hn
    rw [timesEulerFactor_getD k ((List.range N).map g) n (by simpa using hn),
      range_map_getD _ _ hn]
    exact Finset.sum_congr rfl fun j _ => range_map_getD _ _ (show n - j * k < N by omega)

/-- Euler factor 1/(1 - x^k), k > 0, list g: entry n = sum g (n - k b), k b ≤ n
      every N -/
theorem timesEulerFactor_range_filter (k : ℕ) (hk : 0 < k) (g : ℕ → Rat) (N : ℕ) :
    timesEulerFactor k ((List.range N).map g) =
      (List.range N).map fun n =>
        ∑ b ∈ (Finset.range (n + 1)).filter (fun b => k * b ≤ n), g (n - k * b) := by
  have timesEulerFactor_getD_filter (f : List Rat) (n : ℕ) (hn : n < f.length) : (timesEulerFactor k f).getD n 0 =
      ∑ b ∈ (Finset.range (n + 1)).filter (fun b => k * b ≤ n), f.getD (n - k * b) 0 := by
    rw [timesEulerFactor_getD k f n hn]
    have h : (Finset.range (n + 1)).filter (fun b => k * b ≤ n) = Finset.range (n / k + 1) := by
      ext b
      simp only [Finset.mem_filter, Finset.mem_range, Nat.lt_add_one_iff]
      rw [Nat.le_div_iff_mul_le hk, mul_comm k b]
      constructor
      · exact fun h => h.2
      · intro h
        exact ⟨by nlinarith, h⟩
    rw [h]
    exact Finset.sum_congr rfl (fun j _ => by rw [mul_comm])
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [timesEulerFactor_length]
  · intro n hn
    simp only [timesEulerFactor_length, List.length_map, List.length_range] at hn
    rw [timesEulerFactor_getD_filter ((List.range N).map g) n (by simpa using hn),
      range_map_getD _ _ hn]
    exact Finset.sum_congr rfl fun b _ => range_map_getD _ _ (show n - k * b < N by omega)

/-- Binomial transform, list g
      entry n = sum C(n, k) g k, k ≤ n
      every N -/
theorem binomialTransform_range (g : ℕ → Rat) (N : ℕ) :
    binomialTransform ((List.range N).map g) =
      (List.range N).map fun n => ∑ k ∈ Finset.range (n + 1), (Nat.choose n k : Rat) * g k := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [binomialTransform]
  · intro n hn
    simp [binomialTransform] at hn
    rw [binomialTransform_getD ((List.range N).map g) n (by simpa using hn),
      range_map_getD _ _ hn]
    exact Finset.sum_congr rfl fun k hk => by
      rw [range_map_getD _ _ (show k < N by have := Finset.mem_range.mp hk; omega)]

/-- Inverse binomial transform, list g
      entry n = sum (-1)^(n - k) C(n, k) g k, k ≤ n
      every N -/
theorem binomialInverse_range (g : ℕ → Rat) (N : ℕ) :
    binomialInverse ((List.range N).map g) =
      (List.range N).map fun n =>
        ∑ k ∈ Finset.range (n + 1), (-1) ^ (n - k) * (Nat.choose n k : Rat) * g k := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [binomialInverse]
  · intro n hn
    simp [binomialInverse] at hn
    rw [binomialInverse_getD ((List.range N).map g) n (by simpa using hn),
      range_map_getD _ _ hn]
    exact Finset.sum_congr rfl fun k hk => by
      rw [range_map_getD _ _ (show k < N by have := Finset.mem_range.mp hk; omega)]

/-- ÷ 2^n, list g
      entry n = g n / 2^n
      every N -/
theorem divideByTwoPow_range (g : ℕ → Rat) (N : ℕ) :
    divideByTwoPow ((List.range N).map g) = (List.range N).map fun n => g n / 2 ^ n := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [divideByTwoPow]
  · intro n hn
    simp [divideByTwoPow] at hn
    rw [divideByTwoPow_getD ((List.range N).map g) n (by simpa using hn), range_map_getD _ _ hn,
      range_map_getD _ _ hn]

/-- ÷ (n + 1), list g: entry n = g n / (n + 1)
      every N -/
theorem divideByNPlusOne_range (g : ℕ → Rat) (N : ℕ) :
    divideByNPlusOne ((List.range N).map g) =
      (List.range N).map fun n => g n / ((n : Rat) + 1) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [divideByNPlusOne]
  · intro n hn
    simp [divideByNPlusOne] at hn
    rw [divideByNPlusOne_getD ((List.range N).map g) n (by simpa using hn),
      range_map_getD _ _ hn, range_map_getD _ _ hn]

/-- Partial products, list g
      entry n = prod g k, k < n
      every N -/
theorem partialProducts_range (g : ℕ → Rat) (N : ℕ) :
    partialProducts ((List.range N).map g) =
      (List.range N).map fun n => ∏ k ∈ Finset.range n, g k := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [partialProducts]
  · intro n hn
    simp [partialProducts] at hn
    rw [partialProducts, take_getD _ (by simpa using hn), scanl_mul_getD _ 1 n (by simpa using hn.le), one_mul,
      range_map_getD _ _ hn]
    exact Finset.prod_congr rfl fun k hk =>
      range_map_getD _ _ (show k < N by have := Finset.mem_range.mp hk; omega)

/-- Moebius inversion, list g
      entry n = sum mu(d) g(e - 1), d e = n + 1
      every N -/
theorem moebiusInversion_range (g : ℕ → Rat) (N : ℕ) :
    moebiusInversion ((List.range N).map g) =
      (List.range N).map fun n =>
        ∑ x ∈ (n + 1).divisorsAntidiagonal, (ArithmeticFunction.moebius x.1 : Rat) * g (x.2 - 1) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [moebiusInversion]
  · intro n hn
    simp [moebiusInversion] at hn
    rw [moebiusInversion_getD ((List.range N).map g) n (by simpa using hn),
      range_map_getD _ _ hn]
    refine Finset.sum_congr rfl fun x hx => ?_
    have h1 := (Nat.mem_divisorsAntidiagonal.mp hx).1
    have hle : x.2 ≤ n + 1 := Nat.le_of_dvd (Nat.succ_pos n) (Dvd.intro_left _ h1)
    rw [range_map_getD _ _ (show x.2 - 1 < N by omega)]

/-- Antidiagonal sums, triangle t (N rows)
      entry m = sum t (m - k) k, k ≤ m / 2
      every N -/
theorem antidiagonalSums_triangle (t : ℕ → ℕ → Rat) (N : ℕ) :
    antidiagonalSums ((List.range N).flatMap fun r => (List.range (r + 1)).map (t r)) N =
      (List.range N).map fun m => ∑ k ∈ Finset.range (m / 2 + 1), t (m - k) k := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [antidiagonalSums]
  · intro m hm
    simp [antidiagonalSums] at hm
    rw [antidiagonalSums, range_map_getD _ _ hm, list_sum_range, range_map_getD _ _ hm]
    exact Finset.sum_congr rfl fun k hk => by
      have := Finset.mem_range.mp hk
      exact triangle_getD t (show m - k < N by omega) (show k ≤ m - k by omega)

/-- Central diagonal, triangle t (2N rows)
      entry m = t (2m) m
      every N -/
theorem centralDiagonal_triangle (t : ℕ → ℕ → Rat) (N : ℕ) :
    centralDiagonal ((List.range (2 * N)).flatMap fun r => (List.range (r + 1)).map (t r)) N =
      (List.range N).map fun m => t (2 * m) m := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [centralDiagonal]
  · intro m hm
    simp [centralDiagonal] at hm
    rw [centralDiagonal, range_map_getD _ _ hm, range_map_getD _ _ hm]
    exact triangle_getD t (show 2 * m < 2 * N by omega) (show m ≤ 2 * m by omega)

/-- Row sums, triangle t (R rows)
      entry i = sum t i j, j ≤ i
      every R -/
theorem rowSums_triangle (t : ℕ → ℕ → Rat) (R : ℕ) :
    rowSums ((List.range R).flatMap fun r => (List.range (r + 1)).map (t r)) R =
      (List.range R).map fun i => ∑ j ∈ Finset.range (i + 1), t i j := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [rowSums]
  · intro i hi
    simp [rowSums] at hi
    rw [rowSums, range_map_getD _ _ hi, list_sum_range, range_map_getD _ _ hi]
    exact Finset.sum_congr rfl fun j hj => by
      have := Finset.mem_range.mp hj
      exact triangle_getD t hi (show j ≤ i by omega)

/-- sum, m ∈ [b, n + b] = sum, k ≤ n, m = k + b -/
theorem sum_Icc_eq_range (g : ℕ → ℕ) (b n : ℕ) :
    ∑ m ∈ Finset.Icc b (n + b), g m = ∑ k ∈ Finset.range (n + 1), g (k + b) := by
  rw [← Finset.Ico_add_one_right_eq_Icc, Finset.sum_Ico_eq_sum_range,
    show n + b + 1 - b = n + 1 by omega]
  exact Finset.sum_congr rfl fun k _ => by rw [add_comm]

/-! ### 3. Steps, every length N: 22 steps, `all_stepNN_*` each -/

/-- Step 01, every N
      binomial transform, [n = 0] -> 1 -/
theorem list_step01_binomialTransform (N : ℕ) :
    binomialTransform ((List.range N).map fun n => ((if n = 0 then 1 else 0 : ℕ) : Rat)) =
      (List.range N).map fun _ => ((1 : ℕ) : Rat) := by
  rw [binomialTransform_range]
  refine List.map_congr_left fun n _ => ?_
  exact_mod_cast all_step01_binomialTransform n

/-- Step 02, every N
      partial sums, 1 -> n + 1 -/
theorem list_step02_partialSums (N : ℕ) :
    partialSums ((List.range N).map fun _ => ((1 : ℕ) : Rat)) =
      (List.range N).map fun n => ((n + 1 : ℕ) : Rat) := by
  rw [partialSums_range]
  refine List.map_congr_left fun n _ => ?_
  exact_mod_cast all_step02_partialSums n

/-- Step 05, every N
      Moebius inversion, sigma(n + 1) -> n + 1 -/
theorem list_step05_moebiusInversion (N : ℕ) :
    moebiusInversion
        ((List.range N).map fun n => ((ArithmeticFunction.sigma 1 (n + 1) : ℕ) : Rat)) =
      (List.range N).map fun n => ((n + 1 : ℕ) : Rat) := by
  rw [moebiusInversion_range]
  refine List.map_congr_left fun n _ => ?_
  have h : ∑ x ∈ (n + 1).divisorsAntidiagonal, (ArithmeticFunction.moebius x.1 : Rat) *
      ((ArithmeticFunction.sigma 1 x.2 : ℕ) : Rat) = ((n + 1 : ℕ) : Rat) := by
    exact_mod_cast all_step05_moebiusInversion (n + 1) (Nat.succ_pos n)
  rw [← h]
  refine Finset.sum_congr rfl fun x hx => ?_
  have h1 := (Nat.mem_divisorsAntidiagonal.mp hx).1
  have hpos : 0 < x.2 := Nat.pos_of_ne_zero fun h0 => by rw [h0, mul_zero] at h1; omega
  rw [Nat.sub_add_cancel hpos]

/-- Steps 06, 07, 08, every N, k
      partial sums, C(n + k, k) -> C(n + k + 1, k + 1) -/
theorem partialSums_range_choose (k N : ℕ) :
    partialSums ((List.range N).map fun n => ((Nat.choose (n + k) k : ℕ) : Rat)) =
      (List.range N).map fun n => ((Nat.choose (n + k + 1) (k + 1) : ℕ) : Rat) := by
  rw [partialSums_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← Nat.sum_Icc_choose (n + k) k, sum_Icc_eq_range, Nat.cast_sum]

/-- Step 09, every N
      Euler factor 1/(1 - x^2), 1 -> floor(n / 2) + 1 -/
theorem list_step09_timesEulerFactors (N : ℕ) :
    timesEulerFactors [2] ((List.range N).map fun _ => ((1 : ℕ) : Rat)) =
      (List.range N).map fun n => ((n / 2 + 1 : ℕ) : Rat) := by
  rw [timesEulerFactors_singleton, timesEulerFactor_range_filter 2 two_pos]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step09_timesEulerFactors n, Finset.card_eq_sum_ones, Nat.cast_sum]

/-- Step 10, every N
      Euler factor 1/(1 - x^3), floor(n / 2) + 1 -> floor(((n + 3)^2 + 6) / 12) -/
theorem list_step10_timesEulerFactors (N : ℕ) :
    timesEulerFactors [3] ((List.range N).map fun n => ((n / 2 + 1 : ℕ) : Rat)) =
      (List.range N).map fun n => ((((n + 3) ^ 2 + 6) / 12 : ℕ) : Rat) := by
  rw [timesEulerFactors_singleton, timesEulerFactor_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step10_timesEulerFactors n, Nat.cast_sum]
  exact Finset.sum_congr rfl fun c _ => by rw [mul_comm]

/-- Step 15, every N
      Moebius inversion, odd-divisor sum (n + 1) -> n + 1 (n + 1 odd), 0 (even) -/
theorem list_step15_moebiusInversion (N : ℕ) :
    moebiusInversion ((List.range N).map fun n =>
        ((((n + 1).divisors.filter (fun d => d % 2 = 1)).sum (fun d => (d : Int)) : Int) : Rat)) =
      (List.range N).map fun n =>
        ((if (n + 1) % 2 = 1 then ((n + 1 : ℕ) : Int) else 0 : Int) : Rat) := by
  rw [moebiusInversion_range]
  refine List.map_congr_left fun n _ => ?_
  have h : ∑ x ∈ (n + 1).divisorsAntidiagonal, (ArithmeticFunction.moebius x.1 : Rat) *
      (((x.2.divisors.filter (fun d => d % 2 = 1)).sum (fun d => (d : Int)) : Int) : Rat) =
      ((if (n + 1) % 2 = 1 then ((n + 1 : ℕ) : Int) else 0 : Int) : Rat) := by
    exact_mod_cast all_step15_moebiusInversion (n + 1) (Nat.succ_pos n)
  rw [← h]
  refine Finset.sum_congr rfl fun x hx => ?_
  have h1 := (Nat.mem_divisorsAntidiagonal.mp hx).1
  have hpos : 0 < x.2 := Nat.pos_of_ne_zero fun h0 => by rw [h0, mul_zero] at h1; omega
  rw [Nat.sub_add_cancel hpos]

/-- Step 16, every N
      binomial transform, 1 -> 2^n -/
theorem list_step16_binomialTransform (N : ℕ) :
    binomialTransform ((List.range N).map fun _ => ((1 : ℕ) : Rat)) =
      (List.range N).map fun n => ((2 ^ n : ℕ) : Rat) := by
  rw [binomialTransform_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step16_binomialTransform n, Nat.cast_sum]
  simp

/-- Step 17, every N
      antidiagonal sums, Pascal's triangle (N rows) -> F(n + 1) -/
theorem list_step17_antidiagonalSums (N : ℕ) :
    antidiagonalSums ((List.range N).flatMap fun r =>
        (List.range (r + 1)).map fun k => ((Nat.choose r k : ℕ) : Rat)) N =
      (List.range N).map fun n => ((Nat.fib (n + 1) : ℕ) : Rat) := by
  rw [antidiagonalSums_triangle]
  refine List.map_congr_left fun m _ => ?_
  rw [all_step17_antidiagonalSums m, Nat.cast_sum]
  have hswap : ∑ p ∈ Finset.HasAntidiagonal.antidiagonal m, ((Nat.choose p.1 p.2 : ℕ) : Rat) =
      ∑ k ∈ Finset.range (m + 1), ((Nat.choose (m - k) k : ℕ) : Rat) := by
    rw [← Finset.Nat.sum_antidiagonal_swap]
    exact Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => ((Nat.choose b a : ℕ) : Rat)) m
  rw [hswap]
  apply Finset.sum_subset
  · intro k hk
    simp only [Finset.mem_range] at hk ⊢
    omega
  · intro k hk hk'
    simp only [Finset.mem_range] at hk hk'
    rw [Nat.choose_eq_zero_of_lt (show m - k < k by omega)]
    simp

/-- Step 18, every N
      central diagonal, Pascal's triangle (2N rows) -> C(2n, n) -/
theorem list_step18_centralDiagonal (N : ℕ) :
    centralDiagonal ((List.range (2 * N)).flatMap fun r =>
        (List.range (r + 1)).map fun k => ((Nat.choose r k : ℕ) : Rat)) N =
      (List.range N).map fun n => ((Nat.centralBinom n : ℕ) : Rat) := by
  rw [centralDiagonal_triangle]
  refine List.map_congr_left fun n _ => ?_
  rw [all_step18_centralDiagonal n]

/-- Step 19, every N
      ÷ (n + 1), C(2n, n) -> Catalan -/
theorem list_step19_divideByNPlusOne (N : ℕ) :
    divideByNPlusOne ((List.range N).map fun n => ((Nat.centralBinom n : ℕ) : Rat)) =
      (List.range N).map fun n => ((catalan n : ℕ) : Rat) := by
  rw [divideByNPlusOne_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step19_divideByNPlusOne n, Nat.cast_mul]
  push_cast
  field_simp

/-- Step 20, every N
      partial products, n + 1 -> n! -/
theorem list_step20_partialProducts (N : ℕ) :
    partialProducts ((List.range N).map fun i => ((i + 1 : ℕ) : Rat)) =
      (List.range N).map fun n => ((Nat.factorial n : ℕ) : Rat) := by
  rw [partialProducts_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step20_partialProducts n, Nat.cast_prod]

/-- Step 22, every N
      partial products, 2n + 1 -> (2n - 1)!! -/
theorem list_step22_partialProducts (N : ℕ) :
    partialProducts ((List.range N).map fun i => ((2 * i + 1 : ℕ) : Rat)) =
      (List.range N).map fun n => ((Nat.doubleFactorial (2 * n - 1) : ℕ) : Rat) := by
  rw [partialProducts_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step22_partialProducts n, Nat.cast_prod]

/-- Step 30, every N
      inverse binomial transform, 2^n/(n + 1) -> (1 + (-1)^n)/(2(n + 1)) -/
theorem list_step30_binomialInverse (N : ℕ) :
    binomialInverse ((List.range N).map fun n : ℕ => (2 : Rat) ^ n / ((n : Rat) + 1)) =
      (List.range N).map fun n : ℕ => (1 + (-1 : Rat) ^ n) / (2 * ((n : Rat) + 1)) := by
  rw [binomialInverse_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step30_binomialInverse n]
  exact Finset.sum_congr rfl fun k _ => by ring

/-- Step 32, every N
      inverse binomial transform, C(n + 1) -> Motzkin -/
theorem list_step32_binomialInverse (N : ℕ) :
    binomialInverse ((List.range N).map fun n => ((catalan (n + 1) : ℕ) : Rat)) =
      (List.range N).map motzkin := by
  rw [binomialInverse_range]
  exact List.map_congr_left fun n _ => all_step32_binomialInverse n

/-- Step 33, every N
      inverse binomial transform, Motzkin -> C(n / 2) (n even), 0 (n odd) -/
theorem list_step33_binomialInverse (N : ℕ) :
    binomialInverse ((List.range N).map motzkin) =
      (List.range N).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : Rat) else 0 := by
  rw [binomialInverse_range]
  exact List.map_congr_left fun n _ => all_step33_binomialInverse n

/-- Step 35, every N
      adjacent sums, 1 -> 1 (n = 0), 2 (n > 0) -/
theorem list_step35_adjacentSums (N : ℕ) :
    adjacentSums ((List.range N).map fun _ => ((1 : ℕ) : Rat)) =
      (List.range N).map fun n => ((if n = 0 then 1 else 2 : ℕ) : Rat) := by
  rw [adjacentSums_range]
  refine List.map_congr_left fun n _ => ?_
  exact_mod_cast all_step35_adjacentSums n

/-- Step 36, every N
      partial sums, 1, 2, 2, ... -> 2n + 1 -/
theorem list_step36_partialSums (N : ℕ) :
    partialSums ((List.range N).map fun m => ((if m = 0 then 1 else 2 : ℕ) : Rat)) =
      (List.range N).map fun n => ((2 * n + 1 : ℕ) : Rat) := by
  rw [partialSums_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step36_partialSums n, Nat.cast_sum]

/-- Step 37, every N
      partial sums, 2n + 1 -> (n + 1)^2 -/
theorem list_step37_partialSums (N : ℕ) :
    partialSums ((List.range N).map fun m => ((2 * m + 1 : ℕ) : Rat)) =
      (List.range N).map fun n => (((n + 1) ^ 2 : ℕ) : Rat) := by
  rw [partialSums_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step37_partialSums n, Nat.cast_sum]

/-- Step 38, every N
      partial sums, (n + 1)^2 -> (n + 1)(n + 2)(2n + 3)/6 -/
theorem list_step38_partialSums (N : ℕ) :
    partialSums ((List.range N).map fun m => (((m + 1) ^ 2 : ℕ) : Rat)) =
      (List.range N).map fun n => (((n + 1) * (n + 2) * (2 * n + 3) : ℕ) : Rat) / 6 := by
  rw [partialSums_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step38_partialSums n, Nat.cast_mul, Nat.cast_sum]
  push_cast
  ring

/-! ### 4. Windows, 40 terms (step 18: 20): objects = closed forms
      step's every-length law + parent's window | kernel -/

/-- A000012, 40 terms
      1 -/
theorem window_A000012 :
    A000012 = (List.range 40).map fun _ => ((1 : ℕ) : Rat) := by
  show binomialTransform A000007 = _
  rw [show A000007 = (List.range 40).map fun n => ((if n = 0 then 1 else 0 : ℕ) : Rat) by decide +kernel]
  exact list_step01_binomialTransform 40

/-- A000027, 40 terms
      n + 1 -/
theorem window_A000027 :
    A000027 = (List.range 40).map fun n => ((n + 1 : ℕ) : Rat) := by
  show partialSums A000012 = _
  rw [window_A000012]; exact list_step02_partialSums 40

/-- A000203, 40 terms
      sigma(n + 1) -/
theorem window_A000203 :
    A000203 = (List.range 40).map fun n => ((ArithmeticFunction.sigma 1 (n + 1) : ℕ) : Rat) := by
  decide +kernel

/-- A000217_1, 40 terms
      C(n + 2, 2) -/
theorem window_A000217_1 :
    A000217_1 = (List.range 40).map fun n => ((Nat.choose (n + 2) 2 : ℕ) : Rat) := by
  simp only [Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- A000292_1, 40 terms
      C(n + 3, 3) -/
theorem window_A000292_1 :
    A000292_1 = (List.range 40).map fun n => ((Nat.choose (n + 3) 3 : ℕ) : Rat) := by
  simp only [Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- A000332_4, 40 terms
      C(n + 4, 4) -/
theorem window_A000332_4 :
    A000332_4 = (List.range 40).map fun n => ((Nat.choose (n + 4) 4 : ℕ) : Rat) := by
  simp only [Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- A008619, 40 terms
      floor(n / 2) + 1 -/
theorem window_A008619 :
    A008619 = (List.range 40).map fun n => ((n / 2 + 1 : ℕ) : Rat) := by
  show timesEulerFactors [2] A000012 = _
  rw [window_A000012]; exact list_step09_timesEulerFactors 40

/-- A001399, 40 terms
      floor(((n + 3)^2 + 6) / 12) -/
theorem window_A001399 :
    A001399 = (List.range 40).map fun n => ((((n + 3) ^ 2 + 6) / 12 : ℕ) : Rat) := by
  show timesEulerFactors [3] A008619 = _
  rw [window_A008619]; exact list_step10_timesEulerFactors 40

/-- A000593, 40 terms
      odd-divisor sum (n + 1) -/
theorem window_A000593 : A000593 = (List.range 40).map fun n =>
    ((((n + 1).divisors.filter (fun d => d % 2 = 1)).sum (fun d => (d : Int)) : Int) : Rat) := by
  decide +kernel

/-- oddM, 40 terms
      n + 1 (n + 1 odd), 0 (even) -/
theorem window_oddM : oddM = (List.range 40).map fun n =>
    ((if (n + 1) % 2 = 1 then ((n + 1 : ℕ) : Int) else 0 : Int) : Rat) := by
  decide +kernel

/-- A000079, 40 terms
      2^n -/
theorem window_A000079 :
    A000079 = (List.range 40).map fun n => ((2 ^ n : ℕ) : Rat) := by
  show binomialTransform A000012 = _
  rw [window_A000012]; exact list_step16_binomialTransform 40

/-- A007318, 40 rows
      C(r, k), k ≤ r, row order (`Fold.fc_618426fff905e8ff_fold`: Pascal's rows) -/
theorem window_A007318 : A007318 = (List.range 40).flatMap fun r =>
    (List.range (r + 1)).map fun k => ((Nat.choose r k : ℕ) : Rat) := by
  rw [← Fold.fc_618426fff905e8ff_fold.2, pascal_eq_choose]
  rfl

/-- A000045_1, 40 terms
      F(n + 1) -/
theorem window_A000045_1 :
    A000045_1 = (List.range 40).map fun n => ((Nat.fib (n + 1) : ℕ) : Rat) := by
  show antidiagonalSums A007318 40 = _
  rw [window_A007318]; exact list_step17_antidiagonalSums 40

/-- A000984, 40 terms
      C(2n, n) -/
theorem window_A000984 :
    A000984 = (List.range 40).map fun n => ((Nat.centralBinom n : ℕ) : Rat) := by
  simp only [Nat.centralBinom_eq_two_mul_choose, Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- A000984, 20 terms
      C(2n, n) -/
theorem window_A000984_20 :
    A000984.take 20 = (List.range 20).map fun n => ((Nat.centralBinom n : ℕ) : Rat) := by
  simp only [Nat.centralBinom_eq_two_mul_choose, Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- A000108, 40 terms
      Catalan -/
theorem window_A000108 :
    A000108 = (List.range 40).map fun n => ((catalan n : ℕ) : Rat) := by
  show sfractionMoments A000012 40 = _
  rw [window_A000012]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- A000142, 40 terms
      n! -/
theorem window_A000142 :
    A000142 = (List.range 40).map fun n => ((Nat.factorial n : ℕ) : Rat) := by
  show partialProducts A000027 = _
  rw [window_A000027]; exact list_step20_partialProducts 40

/-- A005408, 40 terms
      2n + 1 -/
theorem window_A005408 :
    A005408 = (List.range 40).map fun n => ((2 * n + 1 : ℕ) : Rat) := by
  show partialSums (adjacentSums A000012) = _
  rw [window_A000012, list_step35_adjacentSums 40]; exact list_step36_partialSums 40

/-- A001147, 40 terms
      (2n - 1)!! -/
theorem window_A001147 :
    A001147 = (List.range 40).map fun n => ((Nat.doubleFactorial (2 * n - 1) : ℕ) : Rat) := by
  show partialProducts A005408 = _
  rw [window_A005408]; exact list_step22_partialProducts 40

/-- nu, 40 terms
      2^n/(n + 1) -/
theorem window_nu :
    nu = (List.range 40).map fun n : ℕ => (2 : Rat) ^ n / ((n : Rat) + 1) := by
  show divideByNPlusOne A000079 = _
  rw [window_A000079]
  decide +kernel

/-- nu0, 40 terms
      (1 + (-1)^n)/(2(n + 1)) -/
theorem window_nu0 :
    nu0 = (List.range 40).map fun n : ℕ => (1 + (-1 : Rat) ^ n) / (2 * ((n : Rat) + 1)) := by
  show binomialInverse nu = _
  rw [window_nu]; exact list_step30_binomialInverse 40

/-- A000108_1, 40 terms
      C(n + 1) -/
theorem window_A000108_1 :
    A000108_1 = (List.range 40).map fun n => ((catalan (n + 1) : ℕ) : Rat) := by
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- A001006, 40 terms
      Motzkin -/
theorem window_A001006 : A001006 = (List.range 40).map motzkin := by
  unfold motzkin
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- A126120, 40 terms
      C(n / 2) (n even), 0 (n odd) -/
theorem window_A126120 : A126120 = (List.range 40).map fun n =>
    if n % 2 = 0 then ((catalan (n / 2) : ℕ) : Rat) else 0 := by
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- A040000, 40 terms
      1 (n = 0), 2 (n > 0) -/
theorem window_A040000 :
    A040000 = (List.range 40).map fun n => ((if n = 0 then 1 else 2 : ℕ) : Rat) := by
  show adjacentSums A000012 = _
  rw [window_A000012]; exact list_step35_adjacentSums 40

/-- A000290_1, 40 terms
      (n + 1)^2 -/
theorem window_A000290_1 :
    A000290_1 = (List.range 40).map fun n => (((n + 1) ^ 2 : ℕ) : Rat) := by
  show partialSums A005408 = _
  rw [window_A005408]; exact list_step37_partialSums 40

/-! ### 5. Step window theorems: every N, N = 40 (step 18: 20) + windows -/

/-- Step 1
      binomial transform, A000007 -> A000012, 40 terms. -/
theorem step01_binomialTransform : binomialTransform A000007 = A000012 := by
  rw [show A000007 = (List.range 40).map fun n => ((if n = 0 then 1 else 0 : ℕ) : Rat) by decide +kernel,
    window_A000012]; exact list_step01_binomialTransform 40

/-- Step 2
      partial sums, A000012 -> A000027, 40 terms. -/
theorem step02_partialSums : partialSums A000012 = A000027 := by
  rw [window_A000012, window_A000027]; exact list_step02_partialSums 40

/-- Step 5
      Moebius inversion, A000203 -> A000027, 40 terms. -/
theorem step05_moebiusInversion : moebiusInversion A000203 = A000027 := by
  rw [window_A000203, window_A000027]; exact list_step05_moebiusInversion 40

/-- Step 6
      partial sums, A000027 -> A000217_1, 40 terms. -/
theorem step06_partialSums : partialSums A000027 = A000217_1 := by
  rw [show A000027 = (List.range 40).map fun n => ((Nat.choose (n + 1) 1 : ℕ) : Rat) by
    simp only [Nat.choose_eq_descFactorial_div_factorial]; decide +kernel, window_A000217_1]
  exact partialSums_range_choose 1 40

/-- Step 7
      partial sums, A000217_1 -> A000292_1, 40 terms. -/
theorem step07_partialSums : partialSums A000217_1 = A000292_1 := by
  rw [window_A000217_1, window_A000292_1]; exact partialSums_range_choose 2 40

/-- Step 8
      partial sums, A000292_1 -> A000332_4, 40 terms. -/
theorem step08_partialSums : partialSums A000292_1 = A000332_4 := by
  rw [window_A000292_1, window_A000332_4]; exact partialSums_range_choose 3 40

/-- Step 9
      A000012 * e_k, k ∈ [2] = A008619, 40 terms. -/
theorem step09_timesEulerFactors : timesEulerFactors [2] A000012 = A008619 := by
  rw [window_A000012, window_A008619]; exact list_step09_timesEulerFactors 40

/-- Step 10
      A008619 * e_k, k ∈ [3] = A001399, 40 terms. -/
theorem step10_timesEulerFactors : timesEulerFactors [3] A008619 = A001399 := by
  rw [window_A008619, window_A001399]; exact list_step10_timesEulerFactors 40

/-- Step 15
      Moebius inversion, A000593 -> oddM, 40 terms. -/
theorem step15_moebiusInversion : moebiusInversion A000593 = oddM := by
  rw [window_A000593, window_oddM]; exact list_step15_moebiusInversion 40

/-- Step 16
      binomial transform, A000012 -> A000079, 40 terms. -/
theorem step16_binomialTransform : binomialTransform A000012 = A000079 := by
  rw [window_A000012, window_A000079]; exact list_step16_binomialTransform 40

/-- Step 17
      triangle A007318, line sums (2k + m = n) -> A000045_1, 40 terms. -/
theorem step17_antidiagonalSums : antidiagonalSums A007318 40 = A000045_1 := by
  rw [window_A007318, window_A000045_1]; exact list_step17_antidiagonalSums 40

/-- Step 18
      triangle A007318, diagonal T(2n, n) = A000984, 20 terms. -/
theorem step18_centralDiagonal :
    centralDiagonal A007318 20 = A000984.take 20 := by
  rw [window_A007318, window_A000984_20]; exact list_step18_centralDiagonal 20

/-- Step 19
      A000984 / (n + 1) = A000108, 40 terms. -/
theorem step19_divideByNPlusOne : divideByNPlusOne A000984 = A000108 := by
  rw [window_A000984, window_A000108]; exact list_step19_divideByNPlusOne 40

/-- Step 20
      partial products, A000027 -> A000142, 40 terms. -/
theorem step20_partialProducts : partialProducts A000027 = A000142 := by
  rw [window_A000027, window_A000142]; exact list_step20_partialProducts 40

/-- Step 22
      partial products, A005408 -> A001147, 40 terms. -/
theorem step22_partialProducts : partialProducts A005408 = A001147 := by
  rw [window_A005408, window_A001147]; exact list_step22_partialProducts 40

/-- Step 30
      inverse binomial transform, nu -> nu0, 40 terms. -/
theorem step30_binomialInverse : binomialInverse nu = nu0 := by
  rw [window_nu, window_nu0]; exact list_step30_binomialInverse 40

/-- Step 32
      inverse binomial transform, A000108_1 -> A001006, 40 terms. -/
theorem step32_binomialInverse : binomialInverse A000108_1 = A001006 := by
  rw [window_A000108_1, window_A001006]; exact list_step32_binomialInverse 40

/-- Step 33
      inverse binomial transform, A001006 -> A126120, 40 terms. -/
theorem step33_binomialInverse : binomialInverse A001006 = A126120 := by
  rw [window_A001006, window_A126120]; exact list_step33_binomialInverse 40

/-- Step 35
      f[n] + f[n - 1], A000012 -> A040000, 40 terms. -/
theorem step35_adjacentSums : adjacentSums A000012 = A040000 := by
  rw [window_A000012, window_A040000]; exact list_step35_adjacentSums 40

/-- Step 36
      partial sums, A040000 -> A005408, 40 terms. -/
theorem step36_partialSums : partialSums A040000 = A005408 := by
  rw [window_A040000, window_A005408]; exact list_step36_partialSums 40

/-- Step 37
      partial sums, A005408 -> A000290_1, 40 terms. -/
theorem step37_partialSums : partialSums A005408 = A000290_1 := by
  rw [window_A005408, window_A000290_1]; exact list_step37_partialSums 40

/-- Step 38
      partial sums, A000290_1 -> A000330_1, 40 terms. -/
theorem step38_partialSums : partialSums A000290_1 = A000330_1 := by
  rw [window_A000290_1, show A000330_1 = (List.range 40).map fun n =>
    (((n + 1) * (n + 2) * (2 * n + 3) : ℕ) : Rat) / 6 by decide +kernel]; exact list_step38_partialSums 40

end Origami
/-! # Finite J-fraction = rational series, every length: read's recurrence
      jpair's degrees
      mom's recurrence, coefficients `charp al be` -/

namespace SunyaAxiom.Series

/-! ## 1. Read: one series; coefficient identity -/

/-- |trim B| = d + 1 => trim B ≠ [] -/
theorem trim_ne_nil_of_length (B : List ℚ) (d : ℕ) (hd : (trim B).length = d + 1) :
    trim B ≠ [] := by
  intro h
  rw [h, List.length_nil] at hd
  omega

/-! ## 2. Recurrence, denominator's coefficients; first terms, numerator's -/

/-- recurrence, every pair
      |trim B| = d + 1, |trim A| < |trim B|, d ≤ n < m, t = read (A, B) m: Σ_(j ≤ d) (trim B)_j t_(n - d + j) = 0 -/
theorem read_recurrence (A B : List ℚ) (d m n : ℕ) (hd : (trim B).length = d + 1)
    (hAB : (trim A).length < (trim B).length) (hdn : d ≤ n) (hnm : n < m) :
    ∑ j ∈ Finset.range (d + 1), (trim B).getD j 0 * (read (A, B) m).getD (n - d + j) 0 = 0 := by
  have coeff_C_X_pow_mul_reverse (c : ℚ) (t : List ℚ) (i J : ℕ) (hi : i ≤ J) (hJ : J - i < t.length) :
      (Polynomial.C c * Polynomial.X ^ i * toPoly t.reverse).coeff J = c * t.getD (t.length - 1 - (J - i)) 0 := by
    rw [mul_assoc, Polynomial.coeff_C_mul, Polynomial.coeff_X_pow_mul', ite_eq_left hi, toPoly_coeff,
      getD_reverse_zero t (J - i) hJ]
  have key : (Polynomial.X ^ m * toPoly A).coeff (m - 1 - (n - d)) =
      (toPoly B * toPoly (read (A, B) m).reverse).coeff (m - 1 - (n - d)) := by
    have h := read_at_infinity A B m (trim_ne_nil_of_length B d hd) hAB
    rw [toPoly_degree_trim B (trim_ne_nil_of_length B d hd), hd, Nat.add_sub_cancel] at h
    have hJ : d ≤ m - 1 - (n - d) := by omega
    have h2 := Polynomial.coeff_eq_zero_of_degree_lt (lt_of_lt_of_le h (by exact_mod_cast hJ))
    rwa [Polynomial.coeff_sub, sub_eq_zero] at h2
  rw [Polynomial.coeff_X_pow_mul', ite_eq_right (by omega), ← toPoly_trim B, toPoly_eq_sum (trim B), hd,
    Finset.sum_mul, Polynomial.finsetSum_coeff] at key
  refine (Finset.sum_congr rfl fun j hj => ?_).trans key.symm
  rw [Finset.mem_range] at hj
  rw [coeff_C_X_pow_mul_reverse _ _ _ _ (by omega) (by rw [read_length]; omega), read_length,
    show m - 1 - (m - 1 - (n - d) - j) = n - d + j by omega]

/-! ## 3. J-fraction's denominator monic, degree = levels; every letter -/

/-- step, z = X, letters C(a), C(b): (P, Q) -> (C(b) Q, (X - C(a)) Q - P) -/
theorem step_X_C (a b : ℚ) (v : Polynomial ℚ × Polynomial ℚ) :
    Pair.step Polynomial.X (Polynomial.C a) (Polynomial.C b) v =
      (Polynomial.C b * v.2, (Polynomial.X - Polynomial.C a) * v.2 - v.1) := by
  refine Prod.ext rfl ?_
  simp only [Pair.step, Pair.place, Pair.crease, Pair.shift]
  ring

/-- steps, letters constants, start 0 = J̇(1/0): denominator monic, degree |ps|
      numerator degree < |ps|
      every letter, zero letters included -/
theorem steps_const_monic (ps : List (ℚ × ℚ)) :
    (Pair.steps Polynomial.X (ps.map fun p => (Polynomial.C p.1, Polynomial.C p.2))
        (Pair.crease Pair.given)).2.Monic ∧
    (Pair.steps Polynomial.X (ps.map fun p => (Polynomial.C p.1, Polynomial.C p.2))
        (Pair.crease Pair.given)).2.natDegree = ps.length ∧
    (Pair.steps Polynomial.X (ps.map fun p => (Polynomial.C p.1, Polynomial.C p.2))
        (Pair.crease Pair.given)).1.degree < ps.length := by
  have step_monic (a b : ℚ) (w : Polynomial ℚ × Polynomial ℚ) (n : ℕ) (hm : w.2.Monic)
      (hn : w.2.natDegree = n) (hlt : w.1.degree < n) :
      (Pair.step Polynomial.X (Polynomial.C a) (Polynomial.C b) w).2.Monic ∧
      (Pair.step Polynomial.X (Polynomial.C a) (Polynomial.C b) w).2.natDegree = n + 1 ∧
      (Pair.step Polynomial.X (Polynomial.C a) (Polynomial.C b) w).1.degree < ((n + 1 : ℕ) : WithBot ℕ) := by
    rw [step_X_C]
    dsimp only
    have hXQ : ((Polynomial.X - Polynomial.C a) * w.2).Monic := (Polynomial.monic_X_sub_C a).mul hm
    have hXQn : ((Polynomial.X - Polynomial.C a) * w.2).natDegree = n + 1 := by
      rw [(Polynomial.monic_X_sub_C a).natDegree_mul hm, Polynomial.natDegree_X_sub_C, hn, add_comm]
    have hXQd : ((Polynomial.X - Polynomial.C a) * w.2).degree = ((n + 1 : ℕ) : WithBot ℕ) := by
      rw [Polynomial.degree_eq_natDegree hXQ.ne_zero, hXQn]
    have hlt2 : w.1.degree < ((Polynomial.X - Polynomial.C a) * w.2).degree := by
      rw [hXQd]
      exact lt_of_lt_of_le hlt (by exact_mod_cast Nat.le_succ n)
    refine ⟨hXQ.sub_of_left hlt2, ?_, ?_⟩
    · rw [Polynomial.natDegree_eq_of_degree_eq (Polynomial.degree_sub_eq_left_of_degree_lt hlt2), hXQn]
    · by_cases hb : b = 0
      · rw [hb, Polynomial.C_0, zero_mul, Polynomial.degree_zero]
        exact WithBot.bot_lt_coe _
      · rw [Polynomial.degree_C_mul hb, Polynomial.degree_eq_natDegree hm.ne_zero, hn]
        exact_mod_cast Nat.lt_succ_self n
  induction ps with
  | nil =>
    refine ⟨Polynomial.monic_one, Polynomial.natDegree_one, ?_⟩
    show (0 : Polynomial ℚ).degree < ((0 : ℕ) : WithBot ℕ)
    rw [Polynomial.degree_zero]
    exact WithBot.bot_lt_coe 0
  | cons p ps ih => exact step_monic p.1 p.2 _ ps.length ih.1 ih.2.1 ih.2.2

/-- jpair al be K, every al, be
      denominator monic, degree K
      numerator degree < K -/
theorem jpair_monic (al be : List ℚ) (K : ℕ) :
    (toPoly (jpair al be K).2).Monic ∧ (toPoly (jpair al be K).2).natDegree = K ∧
      (toPoly (jpair al be K).1).degree < K := by
  have hp := toPoly_jpair al be K
  have hl : ((List.range K).map fun i => (Polynomial.C (al.getD i 0),
      Polynomial.C (if i = 0 then 1 else be.getD (i - 1) 0))) =
      ((List.range K).map fun i => (al.getD i 0, if i = 0 then 1 else be.getD (i - 1) 0)).map
        fun p => (Polynomial.C p.1, Polynomial.C p.2) := by
    rw [List.map_map]
    rfl
  rw [hl] at hp
  have h := steps_const_monic
    ((List.range K).map fun i => (al.getD i 0, if i = 0 then (1 : ℚ) else be.getD (i - 1) 0))
  rw [← hp, List.length_map, List.length_range] at h
  exact h

/-- jpair al be K
      trimmed denominator, K + 1 entries -/
theorem jpair_trim_length (al be : List ℚ) (K : ℕ) :
    (trim (jpair al be K).2).length = K + 1 := by
  obtain ⟨hm, hn, -⟩ := jpair_monic al be K
  have hne := trim_ne_nil_of_toPoly _ hm.ne_zero
  have hdeg := toPoly_degree_trim _ hne
  rw [Polynomial.degree_eq_natDegree hm.ne_zero, hn] at hdeg
  have h1 : K = (trim (jpair al be K).2).length - 1 := by exact_mod_cast hdeg
  have h2 := List.length_pos_of_ne_nil hne
  omega

/-- jpair al be K
      trimmed denominator, entry K = 1 (monic) -/
theorem jpair_trim_lead (al be : List ℚ) (K : ℕ) :
    (trim (jpair al be K).2).getD K 0 = 1 := by
  obtain ⟨hm, hn, -⟩ := jpair_monic al be K
  have h := hm.coeff_natDegree
  rw [hn] at h
  rwa [← toPoly_coeff, toPoly_trim]

/-- jpair al be K
      |trim numerator| < |trim denominator| -/
theorem jpair_trim_lt (al be : List ℚ) (K : ℕ) :
    (trim (jpair al be K).1).length < (trim (jpair al be K).2).length := by
  obtain ⟨hm, hn, hlt⟩ := jpair_monic al be K
  refine trim_length_lt_of_degree _ _ hm.ne_zero ?_
  rwa [Polynomial.degree_eq_natDegree hm.ne_zero, hn]

/-! ## 4. Order-d recurrence, uniqueness -/

/-- order d, b_d ≠ 0: Σ_(j ≤ d) b_j u_(k + j) = 0 = Σ_(j ≤ d) b_j v_(k + j), every k
      u_n = v_n, n < d => u_n = v_n, every n -/
theorem rec_unique {R : Type*} [CommRing R] [IsDomain R] (d : ℕ) (b u v : ℕ → R) (hb : b d ≠ 0)
    (hu : ∀ k, ∑ j ∈ Finset.range (d + 1), b j * u (k + j) = 0)
    (hv : ∀ k, ∑ j ∈ Finset.range (d + 1), b j * v (k + j) = 0)
    (h0 : ∀ n < d, u n = v n) : ∀ n, u n = v n := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases hn : n < d
    · exact h0 n hn
    · obtain ⟨k, rfl⟩ : ∃ k, n = k + d := ⟨n - d, by omega⟩
      have e1 := hu k
      have e2 := hv k
      rw [Finset.sum_range_succ] at e1 e2
      have hs : ∑ j ∈ Finset.range d, b j * u (k + j) = ∑ j ∈ Finset.range d, b j * v (k + j) :=
        Finset.sum_congr rfl fun j hj => by
          rw [Finset.mem_range] at hj
          rw [ih (k + j) (by omega)]
      have h3 : b d * u (k + d) = b d * v (k + d) := by linear_combination e1 - e2 - hs
      exact mul_left_cancel₀ hb h3

/-- (range K).map h
      entry n = h n, n < K -/
theorem getD_map_range (h : ℕ → ℚ) (K n : ℕ) (hn : n < K) :
    ((List.range K).map h).getD n 0 = h n := by
  rw [List.getD_eq_getElem _ _ (by simpa using hn), List.getElem_map, List.getElem_range]

/-! ## 4b. Products, lists: void window, every K -/

/-- mul p q, q ≠ []: |p| ≤ |mul p q| -/
theorem mul_length_ge (p q : List ℚ) (hq : q ≠ []) :
    p.length ≤ (mul p q).length := by
  have add_length (p q : List ℚ) : (add p q).length = max p.length q.length := by
    induction p generalizing q with
    | nil =>
      show q.length = max 0 q.length
      omega
    | cons a p ih =>
      cases q with
      | nil =>
        show (a :: p).length = max (a :: p).length 0
        omega
      | cons b q =>
        show (add p q).length + 1 = max (p.length + 1) (q.length + 1)
        rw [ih]
        omega
  have hqe : q.isEmpty = false := by
    cases q with
    | nil => exact absurd rfl hq
    | cons _ _ => rfl
  have h : mul p q = p.foldr (fun c acc => add (q.map (c * ·)) (0 :: acc)) [] := by
    simp [mul, hqe]
  rw [h]
  clear h
  induction p with
  | nil => simp
  | cons c p ih =>
    simp only [List.foldr_cons, add_length, List.length_cons, List.length_map]
    omega

/-- l × q, q ≠ [], |l| = K, l × q = r + X^K e (polynomials) => (mul l q).take K = (r, zeros).take K -/
theorem mul_take_of_mod (l q r : List ℚ) (K : ℕ) (hl : l.length = K) (hq : q ≠ [])
    (e : Polynomial ℚ) (he : toPoly l * toPoly q = toPoly r + Polynomial.X ^ K * e) :
    (mul l q).take K = (r ++ List.replicate K 0).take K := by
  have h1 : K ≤ (mul l q).length := by
    have := mul_length_ge l q hq
    omega
  have h2 : K ≤ (r ++ List.replicate K 0).length := by simp
  have getD_take_lt (l : List ℚ) (n : ℕ) (hn : n < K) (hl : n < l.length) : (l.take K).getD n 0 = l.getD n 0 := by
    have h1 : n < (l.take K).length := by rw [List.length_take]; omega
    rw [List.getD_eq_getElem _ _ h1, List.getD_eq_getElem _ _ hl, List.getElem_take]
  apply eq_of_getD _ _ (by rw [List.length_take, List.length_take]; omega)
  intro n hn
  rw [List.length_take] at hn
  rw [getD_take_lt _ n (by omega) (by omega), getD_take_lt _ n (by omega) (by omega),
    ← toPoly_coeff, toPoly_mul, he, Polynomial.coeff_add, Polynomial.coeff_X_pow_mul',
    ite_eq_right (by omega), add_zero, ← toPoly_coeff, toPoly_append, toPoly_replicate_zero,
    mul_zero, add_zero]

end SunyaAxiom.Series

namespace Address

open Origami (polyAdd polyMul)

open SunyaAxiom.Series

/-! ## 5. Every finite J-fraction, every K -/

/-- mom al be K
      K entries -/
theorem mom_length (al be : List ℚ) (K : ℕ) :
    (mom al be K).length = K := read_length _ K

/-- letters -> every length: h, Σ_(j ≤ L) (charp al be)_j h(k + j) = 0, every k
      first L terms = h => mom al be K = h(0), ..., h(K - 1), every K -/
theorem mom_eq_of_rec (al be : List ℚ) (h : ℕ → ℚ)
    (hrec : ∀ k, ∑ j ∈ Finset.range (al.length + 1), (charp al be).getD j 0 * h (k + j) = 0)
    (hinit : mom al be al.length = (List.range al.length).map h) (K : ℕ) :
    mom al be K = (List.range K).map h := by
  have mom_getD_succ (K n : ℕ) (hn : n < K) : (mom al be K).getD n 0 = (mom al be (n + 1)).getD n 0 := by
    have hB := trim_ne_nil_of_length _ _ (jpair_trim_length al be al.length)
    exact (read_coeff (jpair al be al.length).1 (jpair al be al.length).2 K n hB hn).trans
      (read_coeff (jpair al be al.length).1 (jpair al be al.length).2 (n + 1) n hB (Nat.lt_succ_self n)).symm
  have mom_recurrence (K n : ℕ) (hn : al.length ≤ n) (hnK : n < K) : ∑ j ∈ Finset.range (al.length + 1),
      (charp al be).getD j 0 * (mom al be K).getD (n - al.length + j) 0 = 0 :=
    read_recurrence (jpair al be al.length).1 (jpair al be al.length).2 al.length K n
      (jpair_trim_length al be al.length) (jpair_trim_lt al be al.length) hn hnK
  have hu : ∀ k, ∑ j ∈ Finset.range (al.length + 1), (charp al be).getD j 0 *
      (mom al be (k + j + 1)).getD (k + j) 0 = 0 := by
    intro k
    refine Eq.trans (Finset.sum_congr rfl fun j hj => ?_)
      (mom_recurrence (k + al.length + 1) (k + al.length) (by omega) (by omega))
    rw [Finset.mem_range] at hj
    rw [show k + al.length - al.length + j = k + j by omega,
      mom_getD_succ (k + al.length + 1) (k + j) (by omega)]
  have heq := rec_unique al.length (fun j => (charp al be).getD j 0)
    (fun n => (mom al be (n + 1)).getD n 0) h (ne_of_eq_of_ne (jpair_trim_lead al be al.length) one_ne_zero)
    hu hrec
    (fun n hn => by
      show (mom al be (n + 1)).getD n 0 = h n
      rw [← mom_getD_succ al.length n hn, hinit, getD_map_range h _ n hn])
  apply eq_of_getD _ _ (by rw [mom_length, List.length_map, List.length_range])
  intro n hn
  rw [mom_length] at hn
  rw [getD_map_range h K n hn, mom_getD_succ K n hn]
  exact heq n

/-- Padé form, every al, be, K
      P = numerator, |al| entries, reversed
      Q = charp reversed: Q × mom al be K = P mod X^K -/
theorem mom_pade (al be : List ℚ) (K : ℕ) : ∃ e : Polynomial ℚ,
    toPoly ((SunyaAxiom.Series.trim (jpair al be al.length).1 ++ List.replicate
        (al.length - (SunyaAxiom.Series.trim (jpair al be al.length).1).length) 0).reverse) =
      toPoly (charp al be).reverse * toPoly (mom al be K) + Polynomial.X ^ K * e := by
  have hL := jpair_trim_length al be al.length
  have hD : ((charp al be).reverse ++ List.replicate K 0).headD 0 ≠ 0 := by
    have h1 : (charp al be).reverse.headD 0 ≠ 0 := trim_reverse_headD _ (trim_ne_nil_of_length _ _ hL)
    have hne : (charp al be).reverse ≠ [] := by
      rw [ne_eq, List.reverse_eq_nil_iff]
      exact trim_ne_nil_of_length _ _ hL
    obtain ⟨x, xs, hx⟩ := List.exists_cons_of_ne_nil hne
    rw [hx] at h1 ⊢
    exact h1
  obtain ⟨e, he⟩ := quotient_spec ((SunyaAxiom.Series.trim (jpair al be al.length).1 ++ List.replicate
      (al.length - (SunyaAxiom.Series.trim (jpair al be al.length).1).length) 0).reverse)
    ((charp al be).reverse ++ List.replicate K 0) hD
  have hQ : K ≤ (quotient ((SunyaAxiom.Series.trim (jpair al be al.length).1 ++ List.replicate
      (al.length - (SunyaAxiom.Series.trim (jpair al be al.length).1).length) 0).reverse)
      ((charp al be).reverse ++ List.replicate K 0)).length := by
    rw [quotient_length, List.length_append, List.length_replicate]
    omega
  rw [toPoly_append, toPoly_replicate_zero, mul_zero, add_zero, toPoly_take_drop _ K hQ] at he
  refine ⟨toPoly (charp al be).reverse * toPoly ((quotient ((SunyaAxiom.Series.trim (jpair al be al.length).1 ++
      List.replicate (al.length - (SunyaAxiom.Series.trim (jpair al be al.length).1).length) 0).reverse)
      ((charp al be).reverse ++ List.replicate K 0)).drop K) +
      Polynomial.X ^ ((charp al be).length) * e, ?_⟩
  have hm : mom al be K = (quotient ((SunyaAxiom.Series.trim (jpair al be al.length).1 ++ List.replicate
      (al.length - (SunyaAxiom.Series.trim (jpair al be al.length).1).length) 0).reverse)
      ((charp al be).reverse ++ List.replicate K 0)).take K := by
    show (quotient ((SunyaAxiom.Series.trim (jpair al be al.length).1 ++
      List.replicate ((SunyaAxiom.Series.trim (jpair al be al.length).2).length - 1 -
        (SunyaAxiom.Series.trim (jpair al be al.length).1).length) 0).reverse)
      ((SunyaAxiom.Series.trim (jpair al be al.length).2).reverse ++ List.replicate K 0)).take K = _
    rw [hL, Nat.add_sub_cancel]
    rfl
  rw [hm, he, List.length_append, List.length_replicate, List.length_reverse, pow_add]
  ring

/-- Padé form, numerator P, denominator Q named
      Q × mom al be K = P mod X^K, every K -/
theorem mom_pade_of (al be P Q : List ℚ) (K : ℕ) (hQ : (charp al be).reverse = Q)
    (hP : (SunyaAxiom.Series.trim (jpair al be al.length).1 ++ List.replicate
        (al.length - (SunyaAxiom.Series.trim (jpair al be al.length).1).length) 0).reverse = P) :
    ∃ e : Polynomial ℚ, toPoly P = toPoly Q * toPoly (mom al be K) + Polynomial.X ^ K * e := by
  rw [← hQ, ← hP]
  exact mom_pade al be K

/-! ## 6. Closed forms, ℚ -/

/-- C(n + 2, 2) = (n + 1)(n + 2)/2 -/
theorem cast_choose_add_two (n : ℕ) :
    (((n + 2).choose 2 : ℕ) : ℚ) = ((n : ℚ) + 1) * ((n : ℚ) + 2) / 2 := by
  rw [Nat.cast_choose_two]
  push_cast
  ring

/-- C(n + 3, 3) = (n + 1)(n + 2)(n + 3)/6 -/
theorem cast_choose_add_three (n : ℕ) :
    (((n + 3).choose 3 : ℕ) : ℚ) = ((n : ℚ) + 1) * ((n : ℚ) + 2) * ((n : ℚ) + 3) / 6 := by
  have h : (n + 3) * (n + 2).choose 2 = (n + 3).choose 3 * 3 := Nat.add_one_mul_choose_eq (n + 2) 2
  have h' : ((n : ℚ) + 3) * (((n + 2).choose 2 : ℕ) : ℚ) = (((n + 3).choose 3 : ℕ) : ℚ) * 3 := by
    exact_mod_cast h
  rw [cast_choose_add_two] at h'
  linear_combination (-1 / 3 : ℚ) * h'

/-- C(n + 4, 4) = (n + 1)(n + 2)(n + 3)(n + 4)/24 -/
theorem cast_choose_add_four (n : ℕ) :
    (((n + 4).choose 4 : ℕ) : ℚ) = ((n : ℚ) + 1) * ((n : ℚ) + 2) * ((n : ℚ) + 3) * ((n : ℚ) + 4) / 24 := by
  have h : (n + 4) * (n + 3).choose 3 = (n + 4).choose 4 * 4 := Nat.add_one_mul_choose_eq (n + 3) 3
  have h' : ((n : ℚ) + 4) * (((n + 3).choose 3 : ℕ) : ℚ) = (((n + 4).choose 4 : ℕ) : ℚ) * 4 := by
    exact_mod_cast h
  rw [cast_choose_add_three] at h'
  linear_combination (-1 / 4 : ℚ) * h'

/-- Σ_(m ≤ n) (m + 1)² = (n + 1)(n + 2)(2n + 3)/6 (`Origami.all_step38_partialSums`) -/
theorem cast_sum_sq (n : ℕ) :
    ((∑ m ∈ Finset.range (n + 1), (m + 1) ^ 2 : ℕ) : ℚ) =
      ((n : ℚ) + 1) * ((n : ℚ) + 2) * (2 * (n : ℚ) + 3) / 6 := by
  have h : ((6 * ∑ m ∈ Finset.range (n + 1), (m + 1) ^ 2 : ℕ) : ℚ) =
      (((n + 1) * (n + 2) * (2 * n + 3) : ℕ) : ℚ) := by
    exact_mod_cast Origami.all_step38_partialSums n
  push_cast at h ⊢
  linear_combination h / 6

/-- n = 0: 1
      n ≥ 1: F(2n - 1) => F(2n + 1) - F(2n) -/
theorem fib_odd_form (n : ℕ) :
    (if n = 0 then (1 : ℚ) else ((Nat.fib (2 * n - 1) : ℕ) : ℚ)) =
      ((Nat.fib (2 * n + 1) : ℕ) : ℚ) - ((Nat.fib (2 * n) : ℕ) : ℚ) := by
  rcases n with _ | j
  · simp
  · have e : Nat.fib (2 * j + 3) = Nat.fib (2 * j + 1) + Nat.fib (2 * j + 2) := Nat.fib_add_two
    rw [ite_eq_right (Nat.succ_ne_zero j), show 2 * (j + 1) - 1 = 2 * j + 1 by omega,
      show 2 * (j + 1) + 1 = 2 * j + 3 by ring, show 2 * (j + 1) = 2 * j + 2 by ring, e]
    push_cast
    ring

/-- new
      tribonacci, [xⁿ] 1/(1 - x - x² - x³): T 0 = 1, T 1 = 1, T 2 = 2, T (n + 3) = T (n + 2) + T (n + 1) + T n -/
def tribonacci : ℕ → ℕ
  | 0 => 1
  | 1 => 1
  | 2 => 2
  | n + 3 => tribonacci (n + 2) + tribonacci (n + 1) + tribonacci n

/-- A001399, a(n) = ⌊((n + 3)² + 6)/12⌋: a(n + 6) = a(n) + n + 6 -/
theorem a001399_shift (n : ℕ) :
    ((n + 6 + 3) ^ 2 + 6) / 12 = ((n + 3) ^ 2 + 6) / 12 + (n + 6) := by
  rw [show (n + 6 + 3) ^ 2 + 6 = ((n + 3) ^ 2 + 6) + (n + 6) * 12 by ring,
    Nat.add_mul_div_right _ _ (by norm_num : 0 < 12)]

/-- A001399
      a(k + 4) + a(k + 5) = a(k + 1) + a(k + 2) + k + 6, every k -/
theorem a001399_step (k : ℕ) :
    ((k + 4 + 3) ^ 2 + 6) / 12 + ((k + 5 + 3) ^ 2 + 6) / 12 =
      ((k + 1 + 3) ^ 2 + 6) / 12 + ((k + 2 + 3) ^ 2 + 6) / 12 + (k + 6) := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    by_cases hk : k < 6
    · interval_cases k <;> decide
    · obtain ⟨j, rfl⟩ : ∃ j, k = j + 6 := ⟨k - 6, by omega⟩
      have hj := ih j (by omega)
      have h4 : ((j + 6 + 4 + 3) ^ 2 + 6) / 12 = ((j + 4 + 3) ^ 2 + 6) / 12 + (j + 4 + 6) :=
        a001399_shift (j + 4)
      have h5 : ((j + 6 + 5 + 3) ^ 2 + 6) / 12 = ((j + 5 + 3) ^ 2 + 6) / 12 + (j + 5 + 6) :=
        a001399_shift (j + 5)
      have h1 : ((j + 6 + 1 + 3) ^ 2 + 6) / 12 = ((j + 1 + 3) ^ 2 + 6) / 12 + (j + 1 + 6) :=
        a001399_shift (j + 1)
      have h2 : ((j + 6 + 2 + 3) ^ 2 + 6) / 12 = ((j + 2 + 3) ^ 2 + 6) / 12 + (j + 2 + 6) :=
        a001399_shift (j + 2)
      omega

/-- periodLen (N + 2) = periodLen N + 4 ⌊N/2⌋ + 6 -/
theorem periodLen_add_two (N : ℕ) :
    PeriodicTable.periodLen (N + 2) = PeriodicTable.periodLen N + 4 * (N / 2) + 6 := by
  unfold PeriodicTable.periodLen
  rw [show (N + 2) / 2 = N / 2 + 1 by omega]
  ring

/-- fold ॐ.2 -> ॐ.-2,-4,2: J̇(1, 2, 4, ..., 2^(K - 1)) = 1, -2, 0, ..., 0
      every length K -/
theorem crease_pow2_every (K : ℕ) :
    Origami.crease ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ)) =
      (List.range K).map fun n => if n = 0 then (1 : ℚ) else if n = 1 then -2 else 0 := by
  have toPoly_pow2_mul (K : ℕ) : toPoly ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ)) *
      (1 - Polynomial.C 2 * Polynomial.X) = 1 - Polynomial.C 2 ^ K * Polynomial.X ^ K := by
    induction K with
    | zero => simp [toPoly_nil]
    | succ K ih =>
      rw [List.range_succ, List.map_append, toPoly_append, List.length_map, List.length_range,
        List.map_singleton, toPoly_cons, toPoly_nil, mul_zero, add_zero, add_mul, ih]
      simp only [Nat.cast_pow, Nat.cast_ofNat, map_pow]
      ring
  rcases Nat.eq_zero_or_pos K with rfl | hK
  · rfl
  have hu : ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ)).headD 0 ≠ 0 := by
    obtain ⟨j, rfl⟩ : ∃ j, K = j + 1 := ⟨K - 1, by omega⟩
    rw [List.range_succ_eq_map]
    simp
  have hU : PowerSeries.constantCoeff (toPS ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ))) ≠ 0 := by
    rwa [toPS_constantCoeff]
  have hinv := PowerSeries.mul_inv_cancel _ hU
  have hgeo : toPS ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ)) * (1 - PowerSeries.C 2 * PowerSeries.X) =
      1 - PowerSeries.C 2 ^ K * PowerSeries.X ^ K := by
    have h := congrArg (fun f : Polynomial ℚ => (f : PowerSeries ℚ)) (toPoly_pow2_mul K)
    simpa only [toPS, Polynomial.coe_mul, Polynomial.coe_sub, Polynomial.coe_one, Polynomial.coe_pow,
      Polynomial.coe_X, Polynomial.coe_C] using h
  have key : (toPS ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ)))⁻¹ =
      (1 - PowerSeries.C 2 * PowerSeries.X) + PowerSeries.X ^ K *
        (PowerSeries.C 2 ^ K * (toPS ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ)))⁻¹) := by
    linear_combination (-(toPS ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ)))⁻¹) * hgeo +
      (1 - PowerSeries.C 2 * PowerSeries.X) * hinv
  show crease ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ)) = _
  apply eq_of_getD _ _ (by rw [crease_length, List.length_map, List.length_map])
  intro n hn
  rw [crease_length, List.length_map, List.length_range] at hn
  show (crease ((List.range K).map fun n => ((2 ^ n : ℕ) : ℚ))).getD n 0 = _
  rw [crease_coeff _ hu n (by simpa using hn), key, map_add, PowerSeries.coeff_X_pow_mul',
    getD_map_range _ K n hn]
  simp only [show ¬(K ≤ n) by omega, ite_false, add_zero, map_sub, PowerSeries.coeff_one,
    PowerSeries.coeff_C_mul, PowerSeries.coeff_X]
  rcases n with _ | _ | n <;> simp

/-! ## 7. Objects, mom, every K; window law, K = 40 -/

/-- ॐ, A000007
      mom [0] [] K = 1, 0, 0, ...
      every K -/
theorem mom_A000007_every (K : ℕ) :
    mom [0] [] K = (List.range K).map fun n => if n = 0 then (1 : ℚ) else 0 := by
  refine mom_eq_of_rec [0] [] _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [0] [] = [0, 1] by decide +kernel]
  simp [Finset.sum_range_succ]

/-- ॐ.1, A000012
      mom [1] [] K = 1, 1, 1, ...
      every K -/
theorem mom_A000012_every (K : ℕ) :
    mom [1] [] K = (List.range K).map fun _ => (1 : ℚ) := by
  refine mom_eq_of_rec [1] [] _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [1] [] = [-1, 1] by decide +kernel]
  simp [Finset.sum_range_succ]

/-- ॐ.2,-1,0, A000027
      mom [2, 0] [-1] K = 1, 2, ..., K
      every K -/
theorem mom_A000027_every (K : ℕ) :
    mom [2, 0] [-1] K = (List.range K).map fun n => ((n + 1 : ℕ) : ℚ) := by
  refine mom_eq_of_rec [2, 0] [-1] _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [2, 0] [-1] = [1, -2, 1] by decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.3,-3,-1/3,-1/9,1/3, A000217_1
      mom K = C(n + 2, 2), n < K
      every K -/
theorem mom_A000217_1_every (K : ℕ) :
    mom [3, -1/3, 1/3] [-3, -1/9] K = (List.range K).map fun n => (((n + 2).choose 2 : ℕ) : ℚ) := by
  have hf : (fun n : ℕ => (((n + 2).choose 2 : ℕ) : ℚ)) = fun n : ℕ => ((n : ℚ) + 1) * ((n : ℚ) + 2) / 2 :=
    funext cast_choose_add_two
  rw [hf]
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [3, -1/3, 1/3] [-3, -1/9] = [-1, 3, -3, 1] by decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.4,-6,-2/3,-5/18,4/15,-3/50…, A000292_1
      mom K = C(n + 3, 3), n < K
      every K -/
theorem mom_A000292_1_every (K : ℕ) :
    mom [4, -2/3, 4/15, 2/5] [-6, -5/18, -3/50] K =
      (List.range K).map fun n => (((n + 3).choose 3 : ℕ) : ℚ) := by
  have hf : (fun n : ℕ => (((n + 3).choose 3 : ℕ) : ℚ)) =
      fun n : ℕ => ((n : ℚ) + 1) * ((n : ℚ) + 2) * ((n : ℚ) + 3) / 6 := funext cast_choose_add_three
  rw [hf]
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [4, -2/3, 4/15, 2/5] [-6, -5/18, -3/50] = [1, -4, 6, -4, 1] by decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.5,-10,-1,-1/2,1/5,-7/50…, A000332_4
      mom K = C(n + 4, 4), n < K
      every K -/
theorem mom_A000332_4_every (K : ℕ) :
    mom [5, -1, 1/5, 13/35, 3/7] [-10, -1/2, -7/50, -2/49] K =
      (List.range K).map fun n => (((n + 4).choose 4 : ℕ) : ℚ) := by
  have hf : (fun n : ℕ => (((n + 4).choose 4 : ℕ) : ℚ)) =
      fun n : ℕ => ((n : ℚ) + 1) * ((n : ℚ) + 2) * ((n : ℚ) + 3) * ((n : ℚ) + 4) / 24 :=
    funext cast_choose_add_four
  rw [hf]
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [5, -1, 1/5, 13/35, 3/7] [-10, -1/2, -7/50, -2/49] = [-1, 5, -10, 10, -5, 1] by
    decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.1,1,-1,-1,1, A008619
      mom K = ⌊n/2⌋ + 1, n < K
      every K -/
theorem mom_A008619_every (K : ℕ) :
    mom [1, -1, 1] [1, -1] K = (List.range K).map fun n => ((n / 2 + 1 : ℕ) : ℚ) := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [1, -1, 1] [1, -1] = [1, -1, -1, 1] by decide +kernel]
  simp only [List.length_cons, List.length_nil, zero_add, Finset.sum_range_succ, Finset.sum_range_zero,
    List.getD_cons_zero, List.getD_cons_succ, add_zero]
  have e : (k + 3) / 2 + 1 + (k / 2 + 1) = (k + 1) / 2 + 1 + ((k + 2) / 2 + 1) := by omega
  have e' : (((k + 3) / 2 + 1 : ℕ) : ℚ) + ((k / 2 + 1 : ℕ) : ℚ) =
      (((k + 1) / 2 + 1 : ℕ) : ℚ) + (((k + 2) / 2 + 1 : ℕ) : ℚ) := by exact_mod_cast e
  linear_combination e'

/-- ॐ.0,3,0,-4/3,0,1/3…, oddM
      mom K = n + 1 (n even), 0 (n odd), n < K
      every K -/
theorem mom_oddM_every (K : ℕ) :
    mom [0, 0, 0, 0] [3, -4/3, 1/3] K =
      (List.range K).map fun n => if n % 2 = 0 then ((n + 1 : ℕ) : ℚ) else 0 := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [0, 0, 0, 0] [3, -4/3, 1/3] = [1, 0, -2, 0, 1] by decide +kernel]
  simp only [List.length_cons, List.length_nil, zero_add, Finset.sum_range_succ, Finset.sum_range_zero,
    List.getD_cons_zero, List.getD_cons_succ, add_zero, zero_mul]
  rw [show (k + 2) % 2 = k % 2 by omega, show (k + 4) % 2 = k % 2 by omega]
  split_ifs <;> push_cast <;> ring

/-- ॐ.2, A000079
      mom [2] [] K = 2ⁿ, n < K
      every K -/
theorem mom_A000079_every (K : ℕ) :
    mom [2] [] K = (List.range K).map fun n => ((2 ^ n : ℕ) : ℚ) := by
  refine mom_eq_of_rec [2] [] _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [2] [] = [-2, 1] by decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.3
      mom [3] [] K = 3ⁿ, n < K
      every K -/
theorem mom_pow3_every (K : ℕ) :
    mom [3] [] K = (List.range K).map fun n => ((3 ^ n : ℕ) : ℚ) := by
  refine mom_eq_of_rec [3] [] _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [3] [] = [-3, 1] by decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.4
      mom [4] [] K = 4ⁿ, n < K
      every K -/
theorem mom_pow4_every (K : ℕ) :
    mom [4] [] K = (List.range K).map fun n => ((4 ^ n : ℕ) : ℚ) := by
  refine mom_eq_of_rec [4] [] _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [4] [] = [-4, 1] by decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.5
      mom [5] [] K = 5ⁿ, n < K
      every K -/
theorem mom_pow5_every (K : ℕ) :
    mom [5] [] K = (List.range K).map fun n => ((5 ^ n : ℕ) : ℚ) := by
  refine mom_eq_of_rec [5] [] _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [5] [] = [-5, 1] by decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.1,1,0, A000045_1
      mom [1, 0] [1] K = F(n + 1), n < K
      every K -/
theorem mom_A000045_1_every (K : ℕ) :
    mom [1, 0] [1] K = (List.range K).map fun n => ((Nat.fib (n + 1) : ℕ) : ℚ) := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [1, 0] [1] = [-1, -1, 1] by decide +kernel]
  simp only [List.length_cons, List.length_nil, zero_add, Finset.sum_range_succ, Finset.sum_range_zero,
    List.getD_cons_zero, List.getD_cons_succ, add_zero]
  have e : ((Nat.fib (k + 2 + 1) : ℕ) : ℚ) = ((Nat.fib (k + 1) : ℕ) : ℚ) + ((Nat.fib (k + 1 + 1) : ℕ) : ℚ) := by
    exact_mod_cast (show Nat.fib (k + 2 + 1) = Nat.fib (k + 1) + Nat.fib (k + 1 + 1) from Nat.fib_add_two)
  linear_combination e

/-- ॐ.3,-4,-1, A005408
      mom [3, -1] [-4] K = 2n + 1, n < K
      every K -/
theorem mom_A005408_every (K : ℕ) :
    mom [3, -1] [-4] K = (List.range K).map fun n => ((2 * n + 1 : ℕ) : ℚ) := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [3, -1] [-4] = [1, -2, 1] by decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.4,-7,-8/7,-8/49,1/7, A000290_1
      mom K = (n + 1)², n < K
      every K -/
theorem mom_A000290_1_every (K : ℕ) :
    mom [4, -8/7, 1/7] [-7, -8/49] K = (List.range K).map fun n => (((n + 1) ^ 2 : ℕ) : ℚ) := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [4, -8/7, 1/7] [-7, -8/49] = [-1, 3, -3, 1] by decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.2,-2,-1, A040000
      mom [2, -1] [-2] K = 1, 2, 2, ...
      every K -/
theorem mom_A040000_every (K : ℕ) :
    mom [2, -1] [-2] K = (List.range K).map fun n => if n = 0 then (1 : ℚ) else 2 := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [2, -1] [-2] = [0, -1, 1] by decide +kernel]
  simp [Finset.sum_range_succ]

/-- ॐ.5,-11,-15/11,-49/121,31/539,-176/2401…, A000330_1: mom K = Σ_(m ≤ n) (m + 1)², n < K
      every K -/
theorem mom_A000330_1_every (K : ℕ) :
    mom [5, -15/11, 31/539, 15/49] [-11, -49/121, -176/2401] K =
      (List.range K).map fun n => ((∑ m ∈ Finset.range (n + 1), (m + 1) ^ 2 : ℕ) : ℚ) := by
  have hf : (fun n : ℕ => ((∑ m ∈ Finset.range (n + 1), (m + 1) ^ 2 : ℕ) : ℚ)) =
      fun n : ℕ => ((n : ℚ) + 1) * ((n : ℚ) + 2) * (2 * (n : ℚ) + 3) / 6 := funext cast_sum_sq
  rw [hf]
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [5, -15/11, 31/539, 15/49] [-11, -49/121, -176/2401] = [1, -4, 6, -4, 1] by
    decide +kernel]
  simp [Finset.sum_range_succ]
  ring

/-- ॐ.1,1,1,-1,-1, tribonacci
      mom [1, 1, -1] [1, -1] K = T(n), n < K
      every K -/
theorem mom_trib_every (K : ℕ) :
    mom [1, 1, -1] [1, -1] K = (List.range K).map fun n => ((tribonacci n : ℕ) : ℚ) := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [1, 1, -1] [1, -1] = [-1, -1, -1, 1] by decide +kernel]
  simp only [List.length_cons, List.length_nil, zero_add, Finset.sum_range_succ, Finset.sum_range_zero,
    List.getD_cons_zero, List.getD_cons_succ, add_zero]
  have e : ((tribonacci (k + 3) : ℕ) : ℚ) =
      ((tribonacci (k + 2) : ℕ) : ℚ) + ((tribonacci (k + 1) : ℕ) : ℚ) + ((tribonacci k : ℕ) : ℚ) := by
    exact_mod_cast (show tribonacci (k + 3) = tribonacci (k + 2) + tribonacci (k + 1) + tribonacci k from rfl)
  linear_combination e

/-- ॐ.1,1,2, A001519
      mom [1, 2] [1] K = 1 (n = 0), F(2n - 1) (n ≥ 1), n < K
      every K -/
theorem mom_A001519_every (K : ℕ) :
    mom [1, 2] [1] K =
      (List.range K).map fun n => if n = 0 then (1 : ℚ) else ((Nat.fib (2 * n - 1) : ℕ) : ℚ) := by
  have hf : (fun n : ℕ => if n = 0 then (1 : ℚ) else ((Nat.fib (2 * n - 1) : ℕ) : ℚ)) =
      fun n : ℕ => ((Nat.fib (2 * n + 1) : ℕ) : ℚ) - ((Nat.fib (2 * n) : ℕ) : ℚ) := funext fib_odd_form
  rw [hf]
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [1, 2] [1] = [1, -3, 1] by decide +kernel]
  simp only [List.length_cons, List.length_nil, zero_add, Finset.sum_range_succ, Finset.sum_range_zero,
    List.getD_cons_zero, List.getD_cons_succ, add_zero]
  rw [show 2 * (k + 1) + 1 = 2 * k + 3 by ring, show 2 * (k + 1) = 2 * k + 2 by ring,
    show 2 * (k + 2) + 1 = 2 * k + 5 by ring, show 2 * (k + 2) = 2 * k + 4 by ring]
  have e2 : ((Nat.fib (2 * k + 2) : ℕ) : ℚ) = ((Nat.fib (2 * k) : ℕ) : ℚ) + ((Nat.fib (2 * k + 1) : ℕ) : ℚ) := by
    exact_mod_cast (show Nat.fib (2 * k + 2) = Nat.fib (2 * k) + Nat.fib (2 * k + 1) from Nat.fib_add_two)
  have e3 : ((Nat.fib (2 * k + 3) : ℕ) : ℚ) =
      ((Nat.fib (2 * k + 1) : ℕ) : ℚ) + ((Nat.fib (2 * k + 2) : ℕ) : ℚ) := by
    exact_mod_cast (show Nat.fib (2 * k + 3) = Nat.fib (2 * k + 1) + Nat.fib (2 * k + 2) from Nat.fib_add_two)
  have e5 : ((Nat.fib (2 * k + 5) : ℕ) : ℚ) =
      ((Nat.fib (2 * k + 3) : ℕ) : ℚ) + ((Nat.fib (2 * k + 4) : ℕ) : ℚ) := by
    exact_mod_cast (show Nat.fib (2 * k + 5) = Nat.fib (2 * k + 3) + Nat.fib (2 * k + 4) from Nat.fib_add_two)
  linear_combination e5 - 2 * e3 + e2

/-- ॐ.-2,-4,2, lapse
      mom [-2, 2] [-4] K = 1, -2, 0, 0, ...
      every K -/
theorem mom_lapse_every (K : ℕ) :
    mom [-2, 2] [-4] K =
      (List.range K).map fun n => if n = 0 then (1 : ℚ) else if n = 1 then -2 else 0 := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [-2, 2] [-4] = [0, 0, 1] by decide +kernel]
  simp [Finset.sum_range_succ]

/-- ॐ.0,1,0
      mom [0, 0] [1] K = 1, 0, 1, 0, ... ([n even])
      every K -/
theorem mom_even_every (K : ℕ) :
    mom [0, 0] [1] K = (List.range K).map fun n => if n % 2 = 0 then (1 : ℚ) else 0 := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [0, 0] [1] = [-1, 0, 1] by decide +kernel]
  simp only [List.length_cons, List.length_nil, zero_add, Finset.sum_range_succ, Finset.sum_range_zero,
    List.getD_cons_zero, List.getD_cons_succ, add_zero, zero_mul]
  rw [show (k + 2) % 2 = k % 2 by omega]
  ring

/-- ॐ.-1,-1,1
      mom [-1, 1] [-1] K = 1, -1, 0, 0, ...
      every K -/
theorem mom_oneMinus_every (K : ℕ) :
    mom [-1, 1] [-1] K =
      (List.range K).map fun n => if n = 0 then (1 : ℚ) else if n = 1 then -1 else 0 := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [-1, 1] [-1] = [0, 0, 1] by decide +kernel]
  simp [Finset.sum_range_succ]

/-- ॐ.1/2×1/2,1/4,1/2: mom [1/2, 1/2] [1/4] K = 1, 1/2, 1/2, ...
      every K -/
theorem mom_G1_every (K : ℕ) :
    mom [1/2, 1/2] [1/4] K = (List.range K).map fun n => if n = 0 then (1 : ℚ) else 1/2 := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [1/2, 1/2] [1/4] = [0, -1, 1] by decide +kernel]
  simp [Finset.sum_range_succ]

/-! ### Window laws: every-length law, window's K -/

/-- ॐ
      letters -> 40 terms, a(n0) = 1
      depth 1 -/
theorem fc_15275231f3c4420a : (mom [0]
      [] 40).map (fun m => (1 : Rat) * m) = fc_15275231f3c4420a_data := by
  rw [mom_A000007_every]; decide +kernel

/-- ॐ.1
      letters -> 40 terms, a(n0) = 1
      depth 1 -/
theorem fc_b7b79e297b41e924 : (mom [1]
      [] 40).map (fun m => (1 : Rat) * m) = fc_b7b79e297b41e924_data := by
  rw [mom_A000012_every]; decide +kernel

/-- ॐ.2,-1,0
      letters -> 40 terms, a(n0) = 1
      depth 2 -/
theorem fc_7e2bcc477f6e3397 : (mom [2, 0]
      [-1] 40).map (fun m => (1 : Rat) * m) = fc_7e2bcc477f6e3397_data := by
  rw [mom_A000027_every]; decide +kernel

/-- ॐ.3,-3,-1/3,-1/9,1/3
      letters -> 40 terms, a(n0) = 1
      depth 3 -/
theorem fc_6bbad133f0ca1498 : (mom [3, -1/3, 1/3]
      [-3, -1/9] 40).map (fun m => (1 : Rat) * m) = fc_6bbad133f0ca1498_data := by
  rw [mom_A000217_1_every]; decide +kernel

/-- ॐ.2×3,-3,-1/3,-1/9,1/3: letters -> 40 terms, a(n0) = 2
      depth 3 -/
theorem fc_22b38da477e713d2 : (mom [3, -1/3, 1/3]
      [-3, -1/9] 40).map (fun m => (2 : Rat) * m) = fc_22b38da477e713d2_data := by
  rw [mom_A000217_1_every]; decide +kernel

/-- ॐ.4,-6,-2/3,-5/18,4/15,-3/50…
      letters -> 40 terms, a(n0) = 1
      depth 4 -/
theorem fc_564be8ee90ad24af : (mom [4, -2/3, 4/15, 2/5]
      [-6, -5/18, -3/50] 40).map (fun m => (1 : Rat) * m) = fc_564be8ee90ad24af_data := by
  rw [mom_A000292_1_every]; decide +kernel

/-- ॐ.5,-10,-1,-1/2,1/5,-7/50…
      letters -> 40 terms, a(n0) = 1
      depth 5 -/
theorem fc_c6660992a2531b93 : (mom [5, -1, 1/5, 13/35, 3/7]
      [-10, -1/2, -7/50, -2/49] 40).map (fun m => (1 : Rat) * m) = fc_c6660992a2531b93_data := by
  rw [mom_A000332_4_every]; decide +kernel

/-- ॐ.1,1,-1,-1,1
      letters -> 40 terms, a(n0) = 1
      depth 3 -/
theorem fc_9360ff1a05944f48 : (mom [1, -1, 1]
      [1, -1] 40).map (fun m => (1 : Rat) * m) = fc_9360ff1a05944f48_data := by
  rw [mom_A008619_every]; decide +kernel

/-- ॐ.0,3,0,-4/3,0,1/3…
      letters -> 40 terms, a(n0) = 1
      depth 4 -/
theorem fc_5ccbb1847230d2b5 : (mom [0, 0, 0, 0]
      [3, -4/3, 1/3] 40).map (fun m => (1 : Rat) * m) = fc_5ccbb1847230d2b5_data := by
  rw [mom_oddM_every]; decide +kernel

/-- ॐ.2
      letters -> 40 terms, a(n0) = 1
      depth 1 -/
theorem fc_7bd26ef3d2fb1dd3 : (mom [2]
      [] 40).map (fun m => (1 : Rat) * m) = fc_7bd26ef3d2fb1dd3_data := by
  rw [mom_A000079_every]; decide +kernel

/-- ॐ.3
      letters -> 40 terms, a(n0) = 1
      depth 1 -/
theorem fc_220052c56f896edc : (mom [3]
      [] 40).map (fun m => (1 : Rat) * m) = fc_220052c56f896edc_data := by
  rw [mom_pow3_every]; decide +kernel

/-- ॐ.4
      letters -> 40 terms, a(n0) = 1
      depth 1 -/
theorem fc_4b75b2c24db0aea3 : (mom [4]
      [] 40).map (fun m => (1 : Rat) * m) = fc_4b75b2c24db0aea3_data := by
  rw [mom_pow4_every]; decide +kernel

/-- ॐ.5
      letters -> 40 terms, a(n0) = 1
      depth 1 -/
theorem fc_822109b6016aa1d7 : (mom [5]
      [] 40).map (fun m => (1 : Rat) * m) = fc_822109b6016aa1d7_data := by
  rw [mom_pow5_every]; decide +kernel

/-- ॐ.1,1,0
      letters -> 40 terms, a(n0) = 1
      depth 2 -/
theorem fc_98191cddc4103f21 : (mom [1, 0]
      [1] 40).map (fun m => (1 : Rat) * m) = fc_98191cddc4103f21_data := by
  rw [mom_A000045_1_every]; decide +kernel

/-- ॐ.3,-4,-1
      letters -> 40 terms, a(n0) = 1
      depth 2 -/
theorem fc_c87aae48acd64f5e : (mom [3, -1]
      [-4] 40).map (fun m => (1 : Rat) * m) = fc_c87aae48acd64f5e_data := by
  rw [mom_A005408_every]; decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7
      letters -> 40 terms, a(n0) = 1
      depth 3 -/
theorem fc_06e55eb03c51f8ab : (mom [4, -8/7, 1/7]
      [-7, -8/49] 40).map (fun m => (1 : Rat) * m) = fc_06e55eb03c51f8ab_data := by
  rw [mom_A000290_1_every]; decide +kernel

/-- ॐ.2,-2,-1
      letters -> 40 terms, a(n0) = 1
      depth 2 -/
theorem fc_4d1c1eab982e1d23 : (mom [2, -1]
      [-2] 40).map (fun m => (1 : Rat) * m) = fc_4d1c1eab982e1d23_data := by
  rw [mom_A040000_every]; decide +kernel

/-- ॐ.5,-11,-15/11,-49/121,31/539,-176/2401…
      letters -> 40 terms, a(n0) = 1
      depth 4 -/
theorem fc_ae2b9818e018ab0e : (mom [5, -15/11, 31/539, 15/49]
      [-11, -49/121, -176/2401] 40).map (fun m => (1 : Rat) * m) = fc_ae2b9818e018ab0e_data := by
  rw [mom_A000330_1_every]; decide +kernel

/-- ॐ.1,1,1,-1,-1
      letters -> 40 terms, a(n0) = 1
      depth 3 -/
theorem fc_6ba18e85938de32f : (mom [1, 1, -1]
      [1, -1] 40).map (fun m => (1 : Rat) * m) = fc_6ba18e85938de32f_data := by
  rw [mom_trib_every]; decide +kernel

/-- ॐ.1,1,2
      letters -> 40 terms, a(n0) = 1
      depth 2 -/
theorem fc_32e51ddc7284c090 : (mom [1, 2]
      [1] 40).map (fun m => (1 : Rat) * m) = fc_32e51ddc7284c090_data := by
  rw [mom_A001519_every]; decide +kernel

/-- ॐ.-2,-4,2
      letters -> 40 terms, a(n0) = 1
      depth 2 -/
theorem fc_473323cfa83d6ec0 : (mom [-2, 2]
      [-4] 40).map (fun m => (1 : Rat) * m) = fc_473323cfa83d6ec0_data := by
  rw [mom_lapse_every]; decide +kernel

/-- ॐ.0,1,0
      letters -> 40 terms, a(n0) = 1
      depth 2 -/
theorem fc_a97a71678facbaf5 : (mom [0, 0]
      [1] 40).map (fun m => (1 : Rat) * m) = fc_a97a71678facbaf5_data := by
  rw [mom_even_every]; decide +kernel

/-- ॐ.-1,-1,1
      letters -> 40 terms, a(n0) = 1
      depth 2 -/
theorem fc_f03564527ade247d : (mom [-1, 1]
      [-1] 40).map (fun m => (1 : Rat) * m) = fc_f03564527ade247d_data := by
  rw [mom_oneMinus_every]; decide +kernel

/-! ### Order 6, 7: A001399, closures (n + l order), nuclear closures -/

/-- ॐ.1,1,0,-1,1,-1…, A001399
      mom K = ⌊((n + 3)² + 6)/12⌋, n < K
      every K -/
theorem mom_A001399_every (K : ℕ) :
    mom [1, 0, 1, -3, 5/4, 3/4] [1, -1, -1, -4, -1/16] K =
      (List.range K).map fun n => ((((n + 3) ^ 2 + 6) / 12 : ℕ) : ℚ) := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [1, 0, 1, -3, 5/4, 3/4] [1, -1, -1, -4, -1/16] = [-1, 1, 1, 0, -1, -1, 1] by
    decide +kernel]
  simp only [List.length_cons, List.length_nil, zero_add, Finset.sum_range_succ, Finset.sum_range_zero,
    List.getD_cons_zero, List.getD_cons_succ, add_zero, zero_mul]
  have e : ((((k + 4 + 3) ^ 2 + 6) / 12 : ℕ) : ℚ) + ((((k + 5 + 3) ^ 2 + 6) / 12 : ℕ) : ℚ) =
      ((((k + 1 + 3) ^ 2 + 6) / 12 : ℕ) : ℚ) + ((((k + 2 + 3) ^ 2 + 6) / 12 : ℕ) : ℚ) +
        ((k + 6 : ℕ) : ℚ) := by
    exact_mod_cast a001399_step k
  have e6 : ((((k + 6 + 3) ^ 2 + 6) / 12 : ℕ) : ℚ) =
      ((((k + 3) ^ 2 + 6) / 12 : ℕ) : ℚ) + ((k + 6 : ℕ) : ℚ) := by
    exact_mod_cast a001399_shift k
  linear_combination e6 - e

/-- ॐ.1,1,0,-1,1,-1…
      letters -> 40 terms, a(n0) = 1
      depth 6 -/
theorem fc_45795df48720ea91 : (mom [1, 0, 1, -3, 5/4, 3/4]
      [1, -1, -1, -4, -1/16] 40).map (fun m => (1 : Rat) * m) = fc_45795df48720ea91_data := by
  rw [mom_A001399_every]; decide +kernel

/-- ॐ.2×5,-16,-53/16,…, closures, n + l order: mom K = closing (n + 1)/2 (`PeriodicTable.closing`), n < K
      every K -/
theorem mom_closures_every (K : ℕ) :
    mom [5, -53/16, -397/2160, 4783/39015, -3594/13583, 30/47]
      [-16, 135/256, -4624/18225, 50760/83521, -289/2209] K =
      (List.range K).map fun n => ((PeriodicTable.closing (n + 1) : ℕ) : ℚ) / 2 := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [5, -53/16, -397/2160, 4783/39015, -3594/13583, 30/47]
      [-16, 135/256, -4624/18225, 50760/83521, -289/2209] = [1, -2, -1, 4, -1, -2, 1] by decide +kernel]
  simp only [List.length_cons, List.length_nil, zero_add, Finset.sum_range_succ, Finset.sum_range_zero,
    List.getD_cons_zero, List.getD_cons_succ, add_zero]
  have closing_succ (n : ℕ) :
      PeriodicTable.closing (n + 1) = PeriodicTable.closing n + PeriodicTable.periodLen (n + 1) := by
    simp [PeriodicTable.closing, List.range_succ]
  have s0 : ((PeriodicTable.closing (k + 1 + 1) : ℕ) : ℚ) =
      ((PeriodicTable.closing (k + 1) : ℕ) : ℚ) + ((PeriodicTable.periodLen (k + 2) : ℕ) : ℚ) := by
    exact_mod_cast closing_succ (k + 1)
  have s1 : ((PeriodicTable.closing (k + 2 + 1) : ℕ) : ℚ) =
      ((PeriodicTable.closing (k + 1 + 1) : ℕ) : ℚ) + ((PeriodicTable.periodLen (k + 3) : ℕ) : ℚ) := by
    exact_mod_cast closing_succ (k + 1 + 1)
  have s2 : ((PeriodicTable.closing (k + 3 + 1) : ℕ) : ℚ) =
      ((PeriodicTable.closing (k + 2 + 1) : ℕ) : ℚ) + ((PeriodicTable.periodLen (k + 4) : ℕ) : ℚ) := by
    exact_mod_cast closing_succ (k + 2 + 1)
  have s3 : ((PeriodicTable.closing (k + 4 + 1) : ℕ) : ℚ) =
      ((PeriodicTable.closing (k + 3 + 1) : ℕ) : ℚ) + ((PeriodicTable.periodLen (k + 5) : ℕ) : ℚ) := by
    exact_mod_cast closing_succ (k + 3 + 1)
  have s4 : ((PeriodicTable.closing (k + 5 + 1) : ℕ) : ℚ) =
      ((PeriodicTable.closing (k + 4 + 1) : ℕ) : ℚ) + ((PeriodicTable.periodLen (k + 6) : ℕ) : ℚ) := by
    exact_mod_cast closing_succ (k + 4 + 1)
  have s5 : ((PeriodicTable.closing (k + 6 + 1) : ℕ) : ℚ) =
      ((PeriodicTable.closing (k + 5 + 1) : ℕ) : ℚ) + ((PeriodicTable.periodLen (k + 7) : ℕ) : ℚ) := by
    exact_mod_cast closing_succ (k + 5 + 1)
  have t2 : ((PeriodicTable.periodLen (k + 4) : ℕ) : ℚ) =
      ((PeriodicTable.periodLen (k + 2) : ℕ) : ℚ) + 4 * (((k + 2) / 2 : ℕ) : ℚ) + 6 := by
    exact_mod_cast periodLen_add_two (k + 2)
  have t3 : ((PeriodicTable.periodLen (k + 5) : ℕ) : ℚ) =
      ((PeriodicTable.periodLen (k + 3) : ℕ) : ℚ) + 4 * (((k + 3) / 2 : ℕ) : ℚ) + 6 := by
    exact_mod_cast periodLen_add_two (k + 3)
  have t4 : ((PeriodicTable.periodLen (k + 6) : ℕ) : ℚ) =
      ((PeriodicTable.periodLen (k + 4) : ℕ) : ℚ) + 4 * (((k + 4) / 2 : ℕ) : ℚ) + 6 := by
    exact_mod_cast periodLen_add_two (k + 4)
  have t5 : ((PeriodicTable.periodLen (k + 7) : ℕ) : ℚ) =
      ((PeriodicTable.periodLen (k + 5) : ℕ) : ℚ) + 4 * (((k + 5) / 2 : ℕ) : ℚ) + 6 := by
    exact_mod_cast periodLen_add_two (k + 5)
  have u : (((k + 5) / 2 : ℕ) : ℚ) + (((k + 2) / 2 : ℕ) : ℚ) =
      (((k + 4) / 2 : ℕ) : ℚ) + (((k + 3) / 2 : ℕ) : ℚ) := by
    exact_mod_cast (show (k + 5) / 2 + (k + 2) / 2 = (k + 4) / 2 + (k + 3) / 2 by omega)
  linear_combination (1 / 2 : ℚ) * (-s0 + s1 + 2 * s2 - 2 * s3 - s4 + s5 + t5 - t4 - t3 + t2 + 4 * u)

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225…: letters -> 40 terms, a(n0) = 2
      depth 6 -/
theorem fc_ebbff2f73a7fe732 : (mom [5, -53/16, -397/2160, 4783/39015, -3594/13583, 30/47]
      [-16, 135/256, -4624/18225, 50760/83521, -289/2209] 40).map (fun m => (2 : Rat) * m) = fc_ebbff2f73a7fe732_data := by
  rw [mom_closures_every]; decide +kernel

/-! ### Folds, rational objects: every length; window, 40 terms -/

/-- fold ॐ.2,-1,0 -> ॐ.2,-1,0.4,-7,…: (n + 1) × (mom [2, 0] [-1] K)_n = (mom [4, -8/7, 1/7] [-7, -8/49] K)_n, every K -/
theorem fold_6698bf6b82d7b871_every (K : ℕ) :
    (List.range K).map (fun n => ((n + 1 : ℕ) : ℚ) * (mom [2, 0] [-1] K).getD n 0) =
      mom [4, -8/7, 1/7] [-7, -8/49] K := by
  rw [mom_A000290_1_every]
  apply List.map_congr_left
  intro n hn
  rw [List.mem_range] at hn
  rw [mom_A000027_every, getD_map_range _ K n hn]
  push_cast
  ring

/-- fold ॐ.-1,-1,1 -> ॐ.-1,-1,1.-2,-4,2: (n + 1) × (mom [-1, 1] [-1] K)_n = (mom [-2, 2] [-4] K)_n, every K -/
theorem fold_9384bf3bc12fcb15_every (K : ℕ) :
    (List.range K).map (fun n => ((n + 1 : ℕ) : ℚ) * (mom [-1, 1] [-1] K).getD n 0) =
      mom [-2, 2] [-4] K := by
  rw [mom_lapse_every]
  apply List.map_congr_left
  intro n hn
  rw [List.mem_range] at hn
  rw [mom_oneMinus_every, getD_map_range _ K n hn]
  rcases n with _ | _ | n <;> norm_num

/-! ### Void windows (charp): every K; window, hub's K -/

/-- ॐ.1/2×1/2,1/4,1/2, every K: data = mom/2
      (4 - 4x) × data = 2 - x mod x^K -/
theorem void_G1_every (K : ℕ) :
    (Origami.polyMul ((mom [1/2, 1/2] [1/4] K).map (fun m => (1/2 : ℚ) * m)) [4, -4]).take K =
      (([2, -1] : List ℚ) ++ List.replicate K 0).take K := by
  obtain ⟨e, he⟩ := mom_pade_of [1/2, 1/2] [1/4] [1, -1/2] ([1, -1] ++ [0]) K (by decide +kernel)
    (by decide +kernel)
  rw [toPoly_append, show toPoly ([0] : List ℚ) = 0 by simp [toPoly_cons, toPoly_nil], mul_zero,
    add_zero] at he
  refine mul_take_of_mod ((mom [1/2, 1/2] [1/4] K).map (fun m => (1/2 : ℚ) * m)) [4, -4] [2, -1] K
    (by rw [List.length_map, mom_length]) (by simp) (-(Polynomial.C 2 * e)) ?_
  have hC : Polynomial.C (1/2 : ℚ) * Polynomial.C 4 = Polynomial.C 2 := by
    rw [← Polynomial.C_mul]
    norm_num
  rw [toPoly_map_mul, show ([4, -4] : List ℚ) = [1, -1].map (4 * ·) by decide +kernel, toPoly_map_mul,
    show ([2, -1] : List ℚ) = [1, -1/2].map (2 * ·) by decide +kernel, toPoly_map_mul]
  linear_combination (toPoly [1, -1] * toPoly (mom [1/2, 1/2] [1/4] K)) * hC - Polynomial.C 2 * he

/-- ॐ.1/2×1/2,1/4,1/2: void window, Q = x^L det(1/x - J), scale 4
      Q * data = P mod x^5 -/
theorem fc_a7391091d6de1ee9 :
    trim ((charp [1/2, 1/2] [1/4]).reverse.map (· * 4)) = [4, -4] ∧
    (polyMul fc_a7391091d6de1ee9_data [4, -4]).take 5 = ([2, -1] ++ List.replicate 5 0).take 5 := by
  refine ⟨by decide +kernel, ?_⟩
  rw [show fc_a7391091d6de1ee9_data = (mom [1/2, 1/2] [1/4] 5).map (fun m => (1/2 : ℚ) * m) by
    rw [mom_G1_every]; decide +kernel]
  refine (void_G1_every 5).trans ?_
  decide +kernel

/-- ॐ.1/4×1, every K: data = mom [1] []/4
      (4 - 4x) × data = 1 mod x^K -/
theorem void_G3_every (K : ℕ) :
    (Origami.polyMul ((mom [1] [] K).map (fun m => (1/4 : ℚ) * m)) [4, -4]).take K =
      (([1] : List ℚ) ++ List.replicate K 0).take K := by
  obtain ⟨e, he⟩ := mom_pade_of [1] [] [1] [1, -1] K (by decide +kernel) (by decide +kernel)
  refine mul_take_of_mod ((mom [1] [] K).map (fun m => (1/4 : ℚ) * m)) [4, -4] [1] K
    (by rw [List.length_map, mom_length]) (by simp) (-e) ?_
  have hC : Polynomial.C (1/4 : ℚ) * Polynomial.C 4 = 1 := by
    rw [← Polynomial.C_mul]
    norm_num
  rw [toPoly_map_mul, show ([4, -4] : List ℚ) = [1, -1].map (4 * ·) by decide +kernel, toPoly_map_mul]
  linear_combination (toPoly [1, -1] * toPoly (mom [1] [] K)) * hC - he

/-- ॐ.1/4×1: void window, Q = x^L det(1/x - J), scale 4
      Q * data = P mod x^3 -/
theorem fc_21a7ce1c2fbc7fac :
    trim ((charp [1] []).reverse.map (· * 4)) = [4, -4] ∧
    (polyMul fc_21a7ce1c2fbc7fac_data [4, -4]).take 3 = ([1] ++ List.replicate 3 0).take 3 := by
  refine ⟨by decide +kernel, ?_⟩
  rw [show fc_21a7ce1c2fbc7fac_data = (mom [1] [] 3).map (fun m => (1/4 : ℚ) * m) by
    rw [mom_A000012_every]; decide +kernel]
  refine (void_G3_every 3).trans ?_
  decide +kernel

end Address

namespace Fold

open Address

/-- ॐ.2 -> ॐ.2.-2,-4,2 -/
theorem fc_69b36ac7db8c5c76_fold :
    Origami.crease (Origami.A000079.take 40) = fc_473323cfa83d6ec0_t.take 40 := by
  have h1 : Origami.A000079.take 40 = mom [2] [] 40 := by rw [mom_A000079_every]; decide +kernel
  have h2 : Fold.fc_473323cfa83d6ec0_t.take 40 = mom [-2, 2] [-4] 40 := by
    rw [mom_lapse_every]; decide +kernel
  rw [h1, h2, mom_A000079_every, mom_lapse_every]
  exact crease_pow2_every 40

/-- ॐ.2,-1,0 -> ॐ.2,-1,0.4,-7,-8/7,-8/49,1/7 -/
theorem fc_6698bf6b82d7b871_fold :
    (List.range 40).map (fun n => ((n + 1 : Nat) : Rat) * Origami.A000027.getD n 0) = Origami.A000290_1.take 40 := by
  have h1 : Origami.A000027 = mom [2, 0] [-1] 40 := by rw [mom_A000027_every]; decide +kernel
  have h2 : Origami.A000290_1.take 40 = mom [4, -8/7, 1/7] [-7, -8/49] 40 := by
    rw [mom_A000290_1_every]; decide +kernel
  rw [h1, h2]
  exact fold_6698bf6b82d7b871_every 40

/-- ॐ.-1,-1,1 -> ॐ.-1,-1,1.-2,-4,2 -/
theorem fc_9384bf3bc12fcb15_fold :
    (List.range 40).map (fun n => ((n + 1 : Nat) : Rat) * fc_f03564527ade247d_t.getD n 0) = fc_473323cfa83d6ec0_t.take 40 := by
  have h1 : Fold.fc_f03564527ade247d_t = mom [-1, 1] [-1] 40 := by rw [mom_oneMinus_every]; decide +kernel
  have h2 : Fold.fc_473323cfa83d6ec0_t.take 40 = mom [-2, 2] [-4] 40 := by
    rw [mom_lapse_every]; decide +kernel
  rw [h1, h2]
  exact fold_9384bf3bc12fcb15_every 40

end Fold

/-! # 23 more steps, every length: divisions
      Euler products (Mathlib `Nat.Partition`)
      log derivative
      Narayana
      tails
      S-fractions
      chain, Axiom Ś's unit
      division's letters
      ₂F₁ family -/

namespace Origami

open scoped BigOperators

/-! ### 1. Divisions: steps 28, 34, 39, 41 -/

/-- Step 28, every N
      ÷ (n + 1), 2^n -> 2^n/(n + 1) -/
theorem list_step28_divideByNPlusOne (N : ℕ) :
    divideByNPlusOne ((List.range N).map fun n => ((2 ^ n : ℕ) : ℚ)) =
      (List.range N).map fun n : ℕ => (2 : ℚ) ^ n / ((n : ℚ) + 1) := by
  rw [divideByNPlusOne_range]
  refine List.map_congr_left fun n _ => ?_
  push_cast
  field_simp

/-- Step 34, every n
      2^n ωS_n = A126120_n
      ωS_n = C(n/2)/4^(n/2) (n even), 0 (n odd) (`folds.csv`:48) -/
theorem all_step34_divideByTwoPow (n : ℕ) :
    (2 : ℚ) ^ n * (if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) / 4 ^ (n / 2) else 0) =
      if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0 := by
  split_ifs with h
  · have h2 : (2 : ℚ) ^ n = 4 ^ (n / 2) := by
      rw [show (4 : ℚ) = 2 ^ 2 by norm_num, ← pow_mul, Nat.mul_div_cancel' (Nat.dvd_of_mod_eq_zero h)]
    rw [h2]
    field_simp
  · simp

/-- Step 34, every N
      ÷ 2^n, aerated Catalan -> ωS -/
theorem list_step34_divideByTwoPow (N : ℕ) :
    divideByTwoPow ((List.range N).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) =
      (List.range N).map fun n =>
        if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) / 4 ^ (n / 2) else 0 := by
  rw [divideByTwoPow_range]
  refine List.map_congr_left fun n _ => ?_
  rw [← all_step34_divideByTwoPow n]
  field_simp

/-- Step 39, every N
      ÷ 2^n, C(2n, n) -> G1 -/
theorem list_step39_divideByTwoPow (N : ℕ) :
    divideByTwoPow ((List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ)) =
      (List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n :=
  divideByTwoPow_range _ N

/-- Step 41, every N
      ÷ 2^n, C(n + 1) -> G3 -/
theorem list_step41_divideByTwoPow (N : ℕ) :
    divideByTwoPow ((List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ)) =
      (List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n :=
  divideByTwoPow_range _ N

/-- omegaS, 40 terms
      C(n/2)/4^(n/2) (n even), 0 (n odd) -/
theorem window_omegaS : omegaS = (List.range 40).map fun n =>
    if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) / 4 ^ (n / 2) else 0 := by
  show divideByTwoPow A126120 = _
  rw [window_A126120]; exact list_step34_divideByTwoPow 40

/-- G1, 40 terms
      C(2n, n)/2^n -/
theorem window_G1 :
    G1 = (List.range 40).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n := by
  show jacobiMoments A000012 beta_G1 40 = _
  rw [window_A000012]
  simp only [Nat.centralBinom_eq_two_mul_choose, Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- G3, 40 terms
      C(n + 1)/2^n -/
theorem window_G3 :
    G3 = (List.range 40).map fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n := by
  show jacobiMoments A000012 beta_G3 40 = _
  rw [window_A000012]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- Step 28
      A000079 / (n + 1) = nu, 40 terms. -/
theorem step28_divideByNPlusOne : divideByNPlusOne A000079 = nu := by
  rw [window_A000079, window_nu]; exact list_step28_divideByNPlusOne 40

/-- Step 34
      A126120 / (2^n) = omegaS, 40 terms. -/
theorem step34_divideByTwoPow : divideByTwoPow A126120 = omegaS := by
  rw [window_A126120, window_omegaS]; exact list_step34_divideByTwoPow 40

/-- Step 39
      A000984 / (2^n) = G1, 40 terms. -/
theorem step39_divideByTwoPow : divideByTwoPow A000984 = G1 := by
  rw [window_A000984, window_G1]; exact list_step39_divideByTwoPow 40

/-- Step 41
      A000108_1 / (2^n) = G3, 40 terms. -/
theorem step41_divideByTwoPow : divideByTwoPow A000108_1 = G3 := by
  rw [window_A000108_1, window_G3]; exact list_step41_divideByTwoPow 40

/-! ### 2. Euler products, ℚ⟦X⟧: finite product = restricted partitions; steps 03, 11, 12, 13 -/

section EulerProducts
open PowerSeries
open scoped PowerSeries.WithPiTopology

/-- Constant coefficient
      1 - X^k -> 1
      k > 0 -/
theorem const_one_sub (k : ℕ) (hk : 0 < k) :
    constantCoeff (1 - X ^ k : ℚ⟦X⟧) = 1 := by
  simp [hk.ne']

/-- 1 - X^k, k > 0: constant coefficient ≠ 0 -/
theorem const_one_sub_ne (k : ℕ) (hk : 0 < k) :
    constantCoeff (1 - X ^ k : ℚ⟦X⟧) ≠ 0 := by
  rw [const_one_sub k hk]; exact one_ne_zero

/-- 1⁻¹ = 1, ℚ⟦X⟧ -/
theorem powerSeries_inv_one : (1 : ℚ⟦X⟧)⁻¹ = 1 := by
  rw [PowerSeries.inv_eq_iff_mul_eq_one (by simp)]; simp

/-- (1 - X^k)⁻¹ = Σ_(k ∣ n) X^n
      k > 0 -/
theorem geom_inv_mk (k : ℕ) (hk : 0 < k) :
    (1 - X ^ k : ℚ⟦X⟧)⁻¹ = PowerSeries.mk fun n => if k ∣ n then 1 else 0 := by
  rw [PowerSeries.inv_eq_iff_mul_eq_one (const_one_sub_ne k hk)]
  ext n
  rw [mul_sub, mul_one, map_sub, coeff_mul_X_pow', coeff_mk, coeff_one]
  by_cases h0 : n = 0
  · subst h0
    simp [show ¬ k ≤ 0 by omega]
  · rw [ite_eq_right h0]
    by_cases hkn : k ≤ n
    · rw [ite_eq_left hkn, coeff_mk]
      have hd : k ∣ n ↔ k ∣ n - k := ⟨fun h => Nat.dvd_sub h dvd_rfl, fun h => by
        have := Nat.dvd_add h (dvd_refl k); rwa [Nat.sub_add_cancel hkn] at this⟩
      by_cases h1 : k ∣ n
      · rw [ite_eq_left h1, ite_eq_left (hd.mp h1), sub_self]
      · rw [ite_eq_right h1, ite_eq_right (fun h => h1 (hd.mpr h)), sub_self]
    · rw [ite_eq_right hkn, sub_zero, ite_eq_right (fun h => h0 (Nat.eq_zero_of_dvd_of_lt h (by omega)))]

/-- X^(n + 1) ∣ g i - 1, each i ∈ T => X^(n + 1) ∣ prod - 1 -/
theorem dvd_prod_sub_one (n : ℕ) (g : ℕ → ℚ⟦X⟧) (T : Finset ℕ)
    (h : ∀ i ∈ T, X ^ (n + 1) ∣ g i - 1) : X ^ (n + 1) ∣ (∏ i ∈ T, g i) - 1 := by
  induction T using Finset.induction_on with
  | empty => simp
  | @insert a T ha ih =>
    rw [Finset.prod_insert ha]
    have h1 := h a (Finset.mem_insert_self a T)
    have h2 := ih fun i hi => h i (Finset.mem_insert_of_mem hi)
    have e : g a * ∏ i ∈ T, g i - 1 = (g a - 1) * ∏ i ∈ T, g i + ((∏ i ∈ T, g i) - 1) := by ring
    rw [e]
    exact dvd_add (dvd_mul_of_dvd_left h1 _) h2

/-- X^(n + 1) ∣ B - 1 => coefficient n: A·B = A -/
theorem coeff_mul_of_dvd (n : ℕ) (A B : ℚ⟦X⟧) (h : X ^ (n + 1) ∣ B - 1) :
    coeff n (A * B) = coeff n A := by
  obtain ⟨Q, hQ⟩ := h
  have hB : B = 1 + X ^ (n + 1) * Q := by rw [← hQ]; ring
  have e : A * B = A + X ^ (n + 1) * (A * Q) := by rw [hB]; ring
  rw [e, map_add, coeff_X_pow_mul', ite_eq_right (by omega), add_zero]

/-- inverse, finite product = product, inverses -/
theorem inv_prod (g : ℕ → ℚ⟦X⟧) (T : Finset ℕ) :
    (∏ i ∈ T, g i)⁻¹ = ∏ i ∈ T, (g i)⁻¹ := by
  induction T using Finset.induction_on with
  | empty => rw [Finset.prod_empty, Finset.prod_empty, powerSeries_inv_one]
  | @insert a T ha ih =>
    rw [Finset.prod_insert ha, Finset.prod_insert ha, PowerSeries.mul_inv_rev, ih, mul_comm]

/-- parts ∈ p: coefficient n, prod_(i < L, p (i + 1)) (1 - X^(i + 1))⁻¹ = count (Mathlib `Nat.Partition.restricted`)
      every n ≤ L -/
theorem coeff_restricted (p : ℕ → Prop) [DecidablePred p] (L n : ℕ) (hn : n ≤ L) :
    coeff n (∏ i ∈ Finset.range L, if p (i + 1) then (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ else 1) =
      ((Nat.Partition.restricted n p).card : ℚ) := by
  have geom_inv_sub_one (k : ℕ) (hk : 0 < k) : (1 - X ^ k : ℚ⟦X⟧)⁻¹ - 1 = X ^ k * (1 - X ^ k)⁻¹ := by
    linear_combination PowerSeries.mul_inv_cancel (1 - X ^ k : ℚ⟦X⟧) (const_one_sub_ne k hk)
  set G : ℕ → ℚ⟦X⟧ := fun i => if p (i + 1) then (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ else 1 with hG
  have hF : ∀ i, (if p (i + 1) then ∑' j : ℕ, (X : ℚ⟦X⟧) ^ ((i + 1) * j) else 1) = G i := by
    intro i
    simp only [hG]
    split_ifs
    · have hc : constantCoeff ((X : ℚ⟦X⟧) ^ (i + 1)) = 0 := by simp
      have h := WithPiTopology.tsum_pow_mul_one_sub_of_constantCoeff_eq_zero hc
      simp_rw [← pow_mul] at h
      rwa [PowerSeries.eq_inv_iff_mul_eq_one (const_one_sub_ne _ (Nat.succ_pos i))]
    · rfl
  have hP := Nat.Partition.hasProd_powerSeriesMk_card_restricted ℚ p
  have ht := (WithPiTopology.tendsto_iff_coeff_tendsto ℚ _ _ _).1 hP n
  rw [SummationFilter.unconditional_filter] at ht
  simp only [hF, coeff_mk] at ht
  have hc : Filter.Tendsto (fun s : Finset ℕ => coeff n (∏ i ∈ s, G i)) Filter.atTop
      (nhds (coeff n (∏ i ∈ Finset.range L, G i))) := by
    refine tendsto_atTop_of_eventually_const (i₀ := Finset.range L) fun s hs => ?_
    rw [← Finset.prod_sdiff hs, mul_comm]
    apply coeff_mul_of_dvd
    apply dvd_prod_sub_one
    intro i hi
    rw [Finset.mem_sdiff, Finset.mem_range] at hi
    simp only [hG]
    split_ifs
    · rw [geom_inv_sub_one _ (Nat.succ_pos i)]
      exact dvd_mul_of_dvd_left (pow_dvd_pow X (by omega)) _
    · simp
  exact tendsto_nhds_unique hc ht

/-- partitions
      coefficient n, prod_(i < L) (1 - X^(i + 1))⁻¹ = p(n)
      every n ≤ L -/
theorem coeff_partitions (L n : ℕ) (hn : n ≤ L) :
    coeff n (∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹) =
      ((Fintype.card (Nat.Partition n) : ℕ) : ℚ) := by
  have h := coeff_restricted (fun _ => True) L n hn
  simp only [ite_true] at h
  rw [h]
  simp [Nat.Partition.restricted]

/-- parts ≤ K: coefficient n, prod_(i < K) (1 - X^(i + 1))⁻¹ = count
      every n -/
theorem coeff_leK (K n : ℕ) :
    coeff n (∏ i ∈ Finset.range K, (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹) =
      ((Nat.Partition.restricted n (· ≤ K)).card : ℚ) := by
  rw [← coeff_restricted (· ≤ K) (K + n) n (by omega), Finset.prod_range_add]
  have h1 : ∏ x ∈ Finset.range n,
      (if K + x + 1 ≤ K then (1 - X ^ (K + x + 1) : ℚ⟦X⟧)⁻¹ else 1) = 1 :=
    Finset.prod_eq_one fun x _ => ite_eq_right (by omega)
  have h2 : ∏ x ∈ Finset.range K, (if x + 1 ≤ K then (1 - X ^ (x + 1) : ℚ⟦X⟧)⁻¹ else 1) =
      ∏ i ∈ Finset.range K, (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ :=
    Finset.prod_congr rfl fun x hx => ite_eq_left (by rw [Finset.mem_range] at hx; omega)
  rw [h1, h2, mul_one]

/-- Odd parts
      coefficient n, prod_(i < L, i + 1 odd) (1 - X^(i + 1))⁻¹ = count (Mathlib `Nat.Partition.odds`)
      every n ≤ L -/
theorem coeff_odds (L n : ℕ) (hn : n ≤ L) :
    coeff n (∏ i ∈ Finset.range L, if (i + 1) % 2 = 1 then (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ else 1) =
      ((Nat.Partition.odds n).card : ℚ) := by
  rw [Nat.Partition.odds, ← coeff_restricted (fun m => ¬ Even m) L n hn]
  congr 1
  refine Finset.prod_congr rfl fun i _ => ?_
  by_cases h : (i + 1) % 2 = 1
  · have h' : ¬ Even (i + 1) := by rw [Nat.not_even_iff_odd, Nat.odd_iff]; exact h
    rw [ite_eq_left h, ite_eq_left h']
  · have h' : ¬ ¬ Even (i + 1) := by rw [not_not, Nat.even_iff]; omega
    rw [ite_eq_right h, ite_eq_right h']

/-- Euler factors ks
      entry n = coefficient n, prod_(k ∈ ks) (1 - X^k)⁻¹ × S
      list entries = S's -/
theorem timesEulerFactors_coeff (ks : List ℕ) (hks : ∀ k ∈ ks, 0 < k) (s : List ℚ) (S : ℚ⟦X⟧)
    (hs : ∀ n < s.length, s.getD n 0 = coeff n S) :
    ∀ n < s.length, (timesEulerFactors ks s).getD n 0 =
      coeff n ((ks.map fun k => (1 - X ^ k : ℚ⟦X⟧)⁻¹).prod * S) := by
  induction ks generalizing s S with
  | nil =>
    intro n hn
    simpa [timesEulerFactors] using hs n hn
  | cons k ks ih =>
    have hk : 0 < k := hks k List.mem_cons_self
    have hs' : ∀ n < (timesEulerFactor k s).length, (timesEulerFactor k s).getD n 0 =
        coeff n ((1 - X ^ k : ℚ⟦X⟧)⁻¹ * S) := by
      intro n hn
      rw [timesEulerFactor_length] at hn
      have h2 := ps_mul_congr (1 - X ^ k : ℚ⟦X⟧)⁻¹ _ _ s.length
        (ps_timesEulerFactor k hk s) n hn
      have h3 : ∀ m < s.length, coeff m (PowerSeries.mk fun m => s.getD m 0) = coeff m S := by
        intro m hm
        rw [coeff_mk]
        exact hs m hm
      have h4 := ps_mul_congr (1 - X ^ k : ℚ⟦X⟧)⁻¹ _ _ s.length h3 n hn
      rw [← mul_assoc, PowerSeries.inv_mul_cancel _ (const_one_sub_ne k hk), one_mul,
        coeff_mk] at h2
      rw [h2, h4]
    intro n hn
    rw [timesEulerFactors_cons, ih (fun k' hk' => hks k' (List.mem_cons_of_mem _ hk')) _ _ hs' n
      (by rw [timesEulerFactor_length]; exact hn), List.map_cons, List.prod_cons]
    congr 1
    ring

/-- Unit list, Euler factors ks
      entry n = coefficient n, prod_(k ∈ ks) (1 - X^k)⁻¹ -/
theorem unit_timesEulerFactors (ks : List ℕ) (hks : ∀ k ∈ ks, 0 < k) (N n : ℕ) (hn : n < N) :
    (timesEulerFactors ks ((List.range N).map fun m => ((if m = 0 then 1 else 0 : ℕ) : ℚ))).getD n 0 =
      coeff n (ks.map fun k => (1 - X ^ k : ℚ⟦X⟧)⁻¹).prod := by
  rw [timesEulerFactors_coeff ks hks _ 1 (fun m hm => by
    rw [range_map_getD _ _ (by simpa using hm), coeff_one]; split_ifs <;> simp) n (by simpa using hn), mul_one]

/-- factors a + 1 .. a + M, list product × prod_(i < a) = prod_(i < a + M) -/
theorem range'_prod (a M : ℕ) :
    ((List.range' (a + 1) M).map fun k => (1 - X ^ k : ℚ⟦X⟧)⁻¹).prod *
        ∏ i ∈ Finset.range a, (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ =
      ∏ i ∈ Finset.range (a + M), (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ := by
  induction M with
  | zero => simp
  | succ M ih =>
    rw [List.range'_concat, List.map_append, List.prod_append, ← Nat.add_assoc,
      Finset.prod_range_succ, ← ih]
    simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, mul_one]
    rw [show a + 1 + 1 * M = a + M + 1 by omega]
    ring

/-- factors 1 .. K, list product = prod_(i < K) (1 - X^(i + 1))⁻¹ -/
theorem range'_one_prod (K : ℕ) :
    ((List.range' 1 K).map fun k => (1 - X ^ k : ℚ⟦X⟧)⁻¹).prod =
      ∏ i ∈ Finset.range K, (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ := by
  have h := range'_prod 0 K
  simp only [Finset.prod_range_zero, mul_one, Nat.zero_add] at h
  exact h

/-- Unit list, factors 1 .. K
      entry n = parts ≤ K count
      every N -/
theorem unit_leK (K N : ℕ) :
    timesEulerFactors (List.range' 1 K) ((List.range N).map fun m => ((if m = 0 then 1 else 0 : ℕ) : ℚ)) =
      (List.range N).map fun n => ((Nat.Partition.restricted n (· ≤ K)).card : ℚ) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [timesEulerFactors_length]
  · intro n hn
    rw [timesEulerFactors_length, List.length_map, List.length_range] at hn
    rw [unit_timesEulerFactors _ (fun k hk => by rw [List.mem_range'_1] at hk; omega) N n hn,
      range_map_getD _ _ hn, range'_one_prod, coeff_leK]

/-- Unit list, odd factors 1, 3, .., 2M - 1
      entry n = odd-parts count
      every N ≤ 2M + 1 -/
theorem unit_odds (M N : ℕ) (hN : N ≤ 2 * M + 1) :
    timesEulerFactors ((List.range M).map fun i => 2 * i + 1)
        ((List.range N).map fun m => ((if m = 0 then 1 else 0 : ℕ) : ℚ)) =
      (List.range N).map fun n => ((Nat.Partition.odds n).card : ℚ) := by
  have odd_list_prod (M : ℕ) : (((List.range M).map fun i => 2 * i + 1).map fun k => (1 - X ^ k : ℚ⟦X⟧)⁻¹).prod =
      ∏ i ∈ Finset.range (2 * M), if (i + 1) % 2 = 1 then (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ else 1 := by
    induction M with
    | zero => simp
    | succ M ih =>
      rw [List.range_succ, List.map_append, List.map_append, List.prod_append, ih,
        show 2 * (M + 1) = 2 * M + 1 + 1 by ring, Finset.prod_range_succ, Finset.prod_range_succ,
        ite_eq_left (by omega), ite_eq_right (by omega)]
      simp
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [timesEulerFactors_length]
  · intro n hn
    rw [timesEulerFactors_length, List.length_map, List.length_range] at hn
    rw [unit_timesEulerFactors _ (fun k hk => by
        rw [List.mem_map] at hk; obtain ⟨i, _, rfl⟩ := hk; omega) N n hn,
      range_map_getD _ _ hn, odd_list_prod, coeff_odds _ n (by omega)]

/-- Euler exponent, oddM
      1 (i + 1 odd), 0 (even) -/
theorem euler_exp_odd (i : ℕ) :
    ((((if (i + 1) % 2 = 1 then ((i + 1 : ℕ) : ℤ) else 0 : ℤ) : ℚ) / ((i + 1 : ℕ) : ℚ)).num.toNat) =
      if (i + 1) % 2 = 1 then 1 else 0 := by
  split_ifs with h
  · push_cast
    rw [div_self (by positivity)]
    rfl
  · simp

/-- step 03, every N ≥ 1: Euler transform, n + 1 -> p(n) -/
theorem list_step03_eulerTransform (N : ℕ) (hN : 1 ≤ N) :
    eulerTransform ((List.range N).map fun n => ((n + 1 : ℕ) : ℚ)) =
      (List.range N).map fun n => ((Fintype.card (Nat.Partition n) : ℕ) : ℚ) := by
  have hlen : 0 < ((List.range N).map fun n => ((n + 1 : ℕ) : ℚ)).length := by simp; omega
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [eulerTransform_length _ hlen]; simp
  · intro n hn
    rw [eulerTransform_length _ hlen, List.length_map, List.length_range] at hn
    rw [eulerTransform_getD _ n (by simpa using hn), range_map_getD _ _ hn]
    simp only [List.length_map, List.length_range]
    have hprod : ∏ i ∈ Finset.range N, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^
        (((List.range N).map fun n => ((n + 1 : ℕ) : ℚ)).getD i 0 / ((i + 1 : ℕ) : ℚ)).num.toNat =
        ∏ i ∈ Finset.range N, (1 - X ^ (i + 1) : ℚ⟦X⟧) := by
      refine Finset.prod_congr rfl fun i hi => ?_
      rw [range_map_getD _ _ (Finset.mem_range.mp hi), div_self (by positivity)]
      exact pow_one _
    rw [hprod, inv_prod, coeff_partitions N n hn.le]

/-- step 13, every N ≥ 1: Euler transform, oddM -> odd-parts count -/
theorem list_step13_eulerTransform (N : ℕ) (hN : 1 ≤ N) :
    eulerTransform ((List.range N).map fun n =>
        ((if (n + 1) % 2 = 1 then ((n + 1 : ℕ) : ℤ) else 0 : ℤ) : ℚ)) =
      (List.range N).map fun n => ((Nat.Partition.odds n).card : ℚ) := by
  have hlen : 0 < ((List.range N).map fun n =>
      ((if (n + 1) % 2 = 1 then ((n + 1 : ℕ) : ℤ) else 0 : ℤ) : ℚ)).length := by simp; omega
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [eulerTransform_length _ hlen]; simp
  · intro n hn
    rw [eulerTransform_length _ hlen, List.length_map, List.length_range] at hn
    rw [eulerTransform_getD _ n (by simpa using hn), range_map_getD _ _ hn]
    simp only [List.length_map, List.length_range]
    have hprod : ∏ i ∈ Finset.range N, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^
        (((List.range N).map fun n =>
          ((if (n + 1) % 2 = 1 then ((n + 1 : ℕ) : ℤ) else 0 : ℤ) : ℚ)).getD i 0 /
          ((i + 1 : ℕ) : ℚ)).num.toNat =
        ∏ i ∈ Finset.range N, if (i + 1) % 2 = 1 then (1 - X ^ (i + 1) : ℚ⟦X⟧) else 1 := by
      refine Finset.prod_congr rfl fun i hi => ?_
      rw [range_map_getD _ _ (Finset.mem_range.mp hi), euler_exp_odd]
      split_ifs <;> simp
    rw [hprod, inv_prod, ← coeff_odds N n hn.le]
    congr 1
    refine Finset.prod_congr rfl fun i _ => ?_
    split_ifs
    · rfl
    · exact powerSeries_inv_one

/-- parts ≤ 3: Σ ((m + 3)^2 + 6)/12 x^m = prod_(i < 3) (1 - X^(i + 1))⁻¹ (steps 09, 10, every length) -/
theorem mk_A001399 : (PowerSeries.mk fun m => ((((m + 3) ^ 2 + 6) / 12 : ℕ) : ℚ)) =
    ∏ i ∈ Finset.range 3, (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ := by
  ext n
  have hones : ∀ m < ((List.range (n + 1)).map fun _ => ((1 : ℕ) : ℚ)).length,
      ((List.range (n + 1)).map fun _ => ((1 : ℕ) : ℚ)).getD m 0 = coeff m (1 - X ^ 1 : ℚ⟦X⟧)⁻¹ := by
    intro m hm
    rw [List.length_map, List.length_range] at hm
    rw [range_map_getD _ _ hm, geom_inv_mk 1 one_pos, coeff_mk]
    simp
  have h := timesEulerFactors_coeff [2, 3] (by simp) _ _ hones n (by simp)
  have e : timesEulerFactors [2, 3] ((List.range (n + 1)).map fun _ => ((1 : ℕ) : ℚ)) =
      (List.range (n + 1)).map fun m => ((((m + 3) ^ 2 + 6) / 12 : ℕ) : ℚ) := by
    rw [← list_step10_timesEulerFactors, ← list_step09_timesEulerFactors]
    rfl
  rw [e, range_map_getD _ _ (Nat.lt_succ_self n)] at h
  rw [coeff_mk, h]
  congr 1
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, Finset.prod_range_succ,
    Finset.prod_range_zero]
  ring

/-- Step 11, every n
      parts ≤ 9 count = coefficient n, prod_(k = 4..9) (1 - x^k)⁻¹ × Σ ((m + 3)^2 + 6)/12 x^m -/
theorem all_step11_timesEulerFactors (n : ℕ) :
    ((Nat.Partition.restricted n (· ≤ 9)).card : ℚ) =
      PowerSeries.coeff n (([4, 5, 6, 7, 8, 9].map fun k => (1 - PowerSeries.X ^ k : ℚ⟦X⟧)⁻¹).prod *
        PowerSeries.mk fun m => ((((m + 3) ^ 2 + 6) / 12 : ℕ) : ℚ)) := by
  rw [mk_A001399, ← coeff_leK 9 n]
  congr 1
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, Finset.prod_range_succ,
    Finset.prod_range_zero]
  ring

/-- Step 11, every N
      Euler factors 4..9, ((n + 3)^2 + 6)/12 -> parts ≤ 9 count -/
theorem list_step11_timesEulerFactors (N : ℕ) :
    timesEulerFactors [4, 5, 6, 7, 8, 9]
        ((List.range N).map fun n => ((((n + 3) ^ 2 + 6) / 12 : ℕ) : ℚ)) =
      (List.range N).map fun n => ((Nat.Partition.restricted n (· ≤ 9)).card : ℚ) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [timesEulerFactors_length]
  · intro n hn
    rw [timesEulerFactors_length, List.length_map, List.length_range] at hn
    rw [timesEulerFactors_coeff _ (by simp) _
      (PowerSeries.mk fun m => ((((m + 3) ^ 2 + 6) / 12 : ℕ) : ℚ))
      (fun m hm => by rw [range_map_getD _ _ (by simpa using hm), coeff_mk]) n (by simpa using hn),
      range_map_getD _ _ hn, all_step11_timesEulerFactors]

/-- Step 12, every N
      Euler factors 10..N - 1, parts ≤ 9 count -> p(n) -/
theorem list_step12_timesEulerFactors (N : ℕ) :
    timesEulerFactors (List.range' 10 (N - 10))
        ((List.range N).map fun n => ((Nat.Partition.restricted n (· ≤ 9)).card : ℚ)) =
      (List.range N).map fun n => ((Fintype.card (Nat.Partition n) : ℕ) : ℚ) := by
  have mk_leK (K : ℕ) : (PowerSeries.mk fun m => ((Nat.Partition.restricted m (· ≤ K)).card : ℚ)) =
      ∏ i ∈ Finset.range K, (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹ := by
    ext m
    rw [coeff_mk, coeff_leK]
  apply SunyaAxiom.Series.eq_of_getD _ _
  · simp [timesEulerFactors_length]
  · intro n hn
    rw [timesEulerFactors_length, List.length_map, List.length_range] at hn
    rw [timesEulerFactors_coeff _ (fun k hk => by rw [List.mem_range'_1] at hk; omega) _
      (PowerSeries.mk fun m => ((Nat.Partition.restricted m (· ≤ 9)).card : ℚ))
      (fun m hm => by rw [range_map_getD _ _ (by simpa using hm), coeff_mk]) n (by simpa using hn),
      range_map_getD _ _ hn, mk_leK, show (10 : ℕ) = 9 + 1 from rfl, range'_prod,
      coeff_partitions _ n (by omega)]

end EulerProducts

/-- A008638, 40 terms
      parts ≤ 9 count
      step 11's Euler factors 4..9, A001399's window -/
theorem window_A008638 :
    A008638 = (List.range 40).map fun n => ((Nat.Partition.restricted n (· ≤ 9)).card : ℚ) := by
  show timesEulerFactors [4, 5, 6, 7, 8, 9] A001399 = _
  rw [window_A001399]; exact list_step11_timesEulerFactors 40

/-- A000041, 40 terms
      p(n)
      step 03's Euler transform, A000027's window -/
theorem window_A000041 :
    A000041 = (List.range 40).map fun n => ((Fintype.card (Nat.Partition n) : ℕ) : ℚ) := by
  show eulerTransform A000027 = _
  rw [window_A000027]; exact list_step03_eulerTransform 40 (by norm_num)

/-- A000009, 40 terms
      odd-parts count
      unit list, odd factors 1..39 (`unit_odds`), kernel -/
theorem window_A000009 :
    A000009 = (List.range 40).map fun n => ((Nat.Partition.odds n).card : ℚ) := by
  rw [← unit_odds 20 40 (by norm_num)]
  decide +kernel

/-- Step 3
      Euler transform, f_k/k (OEIS EULER): A000027 -> A000041, 40 terms. -/
theorem step03_eulerTransform : eulerTransform A000027 = A000041 := by
  rw [window_A000027, window_A000041]; exact list_step03_eulerTransform 40 (by norm_num)

/-- Step 11
      A001399 * e_k, k ∈ [4, 5, 6, 7, 8, 9] = A008638, 40 terms. -/
theorem step11_timesEulerFactors :
    timesEulerFactors [4, 5, 6, 7, 8, 9] A001399 = A008638 := by
  rw [window_A001399, window_A008638]; exact list_step11_timesEulerFactors 40

/-- Step 12
      A008638 * e_k, k ∈ [10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39] = A000041, 40 terms. -/
theorem step12_timesEulerFactors :
    timesEulerFactors [10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28,
      29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39] A008638 = A000041 := by
  rw [window_A008638, window_A000041]; exact list_step12_timesEulerFactors 40

/-- Step 13
      Euler transform, f_k/k (OEIS EULER): oddM -> A000009, 40 terms. -/
theorem step13_eulerTransform : eulerTransform oddM = A000009 := by
  rw [window_oddM, window_A000009]; exact list_step13_eulerTransform 40 (by norm_num)

/-! ### 3. Logarithmic derivative, product: steps 04, 14 -/

section LogDerivative
open PowerSeries

/-- log derivative
      p_0 = 1
      s: (n + 1) p_(n + 1) = Σ_(j ≤ n) s_j p_(n - j), n + 1 < |p| => logDerivative p = s_0 .. s_(|p| - 2) -/
theorem logDerivative_eq (l : List ℚ) (h0 : l.getD 0 0 = 1) (s : ℕ → ℚ)
    (hs : ∀ n, n + 1 < l.length →
      ((n + 1 : ℕ) : ℚ) * l.getD (n + 1) 0 = ∑ j ∈ Finset.range (n + 1), s j * l.getD (n - j) 0) :
    logDerivative l = (List.range (l.length - 1)).map s := by
  have key : ∀ n, n + 1 < l.length → (logDerivative l).getD n 0 = s n := by
    intro n
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      intro hn
      rw [logDerivative_getD l n hn, hs n hn, Finset.sum_range_succ, Nat.sub_self, h0, mul_one]
      have e : ∑ j ∈ Finset.range n, (logDerivative l).getD j 0 * l.getD (n - j) 0 =
          ∑ j ∈ Finset.range n, s j * l.getD (n - j) 0 :=
        Finset.sum_congr rfl fun j hj => by
          rw [ih j (Finset.mem_range.mp hj) (by have := Finset.mem_range.mp hj; omega)]
      rw [e]
      ring
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [logDerivative_length]; simp
  · intro n hn
    rw [logDerivative_length] at hn
    rw [key n (by omega), range_map_getD _ _ hn]

/-- derivative, prod_(i < L) (1 - X^(i + 1))^(c i) = -prod × Σ_(i < L) c i (i + 1) X^i (1 - X^(i + 1))⁻¹ -/
theorem deriv_prod (c : ℕ → ℕ) (L : ℕ) :
    d⁄dX (∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i) =
      -((∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i) *
        ∑ i ∈ Finset.range L, ((c i * (i + 1) : ℕ) : ℚ⟦X⟧) * X ^ i * (1 - X ^ (i + 1))⁻¹) := by
  have deriv_factor (k c : ℕ) : d⁄dX ((1 - X ^ (k + 1) : ℚ⟦X⟧) ^ c) =
      -((1 - X ^ (k + 1) : ℚ⟦X⟧) ^ c * (((c * (k + 1) : ℕ) : ℚ⟦X⟧) * X ^ k * (1 - X ^ (k + 1))⁻¹)) := by
    have hu := PowerSeries.mul_inv_cancel (1 - X ^ (k + 1) : ℚ⟦X⟧) (const_one_sub_ne _ (Nat.succ_pos k))
    rw [derivative_pow, map_sub, derivative_one, derivative_pow, derivative_X, Nat.add_sub_cancel]
    rcases c with _ | c
    · simp
    · rw [Nat.add_sub_cancel]
      push_cast
      linear_combination ((c + 1 : ℚ⟦X⟧) * ((k : ℚ⟦X⟧) + 1) * X ^ k * (1 - X ^ (k + 1) : ℚ⟦X⟧) ^ c) * hu
  induction L with
  | zero => simp
  | succ L ih =>
    rw [Finset.prod_range_succ, Finset.sum_range_succ, Derivation.leibniz, ih, deriv_factor,
      smul_eq_mul, smul_eq_mul]
    ring

/-- derivative, P = (prod_(i < L) (1 - X^(i + 1))^(c i))⁻¹: P' = P × Σ_(i < L) c i (i + 1) X^i (1 - X^(i + 1))⁻¹ -/
theorem deriv_inv_prod (c : ℕ → ℕ) (L : ℕ) :
    d⁄dX (∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i)⁻¹ =
      (∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i)⁻¹ *
        ∑ i ∈ Finset.range L, ((c i * (i + 1) : ℕ) : ℚ⟦X⟧) * X ^ i * (1 - X ^ (i + 1))⁻¹ := by
  have hc : constantCoeff (∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i) ≠ 0 := by
    rw [map_prod]
    exact Finset.prod_ne_zero_iff.mpr fun i _ => by
      rw [map_pow, const_one_sub _ (Nat.succ_pos i), one_pow]; exact one_ne_zero
  have h := PowerSeries.inv_mul_cancel _ hc
  rw [derivative_inv', deriv_prod]
  linear_combination ((∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i)⁻¹ *
    ∑ i ∈ Finset.range L, ((c i * (i + 1) : ℕ) : ℚ⟦X⟧) * X ^ i * (1 - X ^ (i + 1))⁻¹) * h

/-- coefficient n, Σ_(i < L) c i (i + 1) X^i (1 - X^(i + 1))⁻¹ = Σ_(i < L, (i + 1) ∣ (n + 1)) c i (i + 1) -/
theorem coeff_logsum (c : ℕ → ℕ) (L n : ℕ) :
    coeff n (∑ i ∈ Finset.range L, ((c i * (i + 1) : ℕ) : ℚ⟦X⟧) * X ^ i * (1 - X ^ (i + 1))⁻¹) =
      ∑ i ∈ Finset.range L, if (i + 1) ∣ (n + 1) then ((c i * (i + 1) : ℕ) : ℚ) else 0 := by
  rw [map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [geom_inv_mk (i + 1) (Nat.succ_pos i), mul_assoc, coeff_natCast_mul, coeff_X_pow_mul']
  by_cases hi : i ≤ n
  · rw [ite_eq_left hi, coeff_mk]
    have hd : (i + 1) ∣ (n - i) ↔ (i + 1) ∣ (n + 1) := by
      rw [show n + 1 = n - i + (i + 1) by omega]
      exact (Nat.dvd_add_self_right).symm
    by_cases h : (i + 1) ∣ (n + 1)
    · rw [ite_eq_left (hd.mpr h), ite_eq_left h, mul_one]
    · rw [ite_eq_right (fun h' => h (hd.mp h')), ite_eq_right h, mul_zero]
  · rw [ite_eq_right hi, mul_zero, ite_eq_right]
    intro h
    exact hi (by have := Nat.le_of_dvd (Nat.succ_pos n) h; omega)

/-- Σ_(i < L, (i + 1) ∣ (n + 1)) F (i + 1) = Σ_(d ∣ n + 1) F d
      n + 1 ≤ L -/
theorem sum_dvd_range (F : ℕ → ℚ) (L n : ℕ) (hL : n + 1 ≤ L) :
    ∑ i ∈ Finset.range L, (if (i + 1) ∣ (n + 1) then F (i + 1) else 0) = ∑ d ∈ (n + 1).divisors, F d := by
  rw [← sum_divisors_succ n F, Finset.sum_filter]
  have e : ∀ i ∈ Finset.range (n + 1), (if (n + 1) % (i + 1) = 0 then F (i + 1) else 0) =
      (if (i + 1) ∣ (n + 1) then F (i + 1) else 0) := by
    intro i _
    by_cases h : (i + 1) ∣ (n + 1)
    · rw [ite_eq_left (Nat.mod_eq_zero_of_dvd h), ite_eq_left h]
    · rw [ite_eq_right (fun h' => h (Nat.dvd_of_mod_eq_zero h')), ite_eq_right h]
  rw [Finset.sum_congr rfl e]
  symm
  apply Finset.sum_subset
  · intro i hi
    rw [Finset.mem_range] at hi ⊢
    omega
  · intro i hi hi'
    rw [Finset.mem_range] at hi hi'
    rw [ite_eq_right]
    intro h
    exact absurd (Nat.le_of_dvd (Nat.succ_pos n) h) (by omega)

/-- convolution
      P = (prod_(i < L) (1 - X^(i + 1))^(c i))⁻¹: (n + 1) P_(n + 1) = Σ_(j ≤ n) S_j P_(n - j), S_j = Σ_(i < L, (i + 1) ∣ (j + 1)) c i (i + 1)
      every n -/
theorem logprod_conv (c : ℕ → ℕ) (L n : ℕ) :
    ((n + 1 : ℕ) : ℚ) * coeff (n + 1) (∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i)⁻¹ =
      ∑ j ∈ Finset.range (n + 1),
        (∑ i ∈ Finset.range L, if (i + 1) ∣ (j + 1) then ((c i * (i + 1) : ℕ) : ℚ) else 0) *
          coeff (n - j) (∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i)⁻¹ := by
  have h := congrArg (coeff n) (deriv_inv_prod c L)
  rw [mul_comm ((∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i)⁻¹), coeff_derivative, coeff_mul,
    Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => coeff a
      (∑ i ∈ Finset.range L, ((c i * (i + 1) : ℕ) : ℚ⟦X⟧) * X ^ i * (1 - X ^ (i + 1))⁻¹) *
        coeff b (∏ i ∈ Finset.range L, (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ c i)⁻¹)] at h
  rw [mul_comm, Nat.cast_succ, h]
  exact Finset.sum_congr rfl fun j _ => by rw [coeff_logsum]

/-- Step 04, every n
      (n + 1) p(n + 1) = Σ_(j ≤ n) σ(j + 1) p(n - j)
      x P'(x) = P(x) Σ σ(m) x^m, P = prod_k (1 - x^k)⁻¹ -/
theorem all_step04_logDerivative (n : ℕ) :
    (n + 1) * Fintype.card (Nat.Partition (n + 1)) =
      ∑ j ∈ Finset.range (n + 1), ArithmeticFunction.sigma 1 (j + 1) * Fintype.card (Nat.Partition (n - j)) := by
  have h := logprod_conv (fun _ => 1) (n + 1) n
  simp only [pow_one] at h
  rw [inv_prod, coeff_partitions _ _ le_rfl] at h
  have hP : ∀ j ∈ Finset.range (n + 1),
      (∑ i ∈ Finset.range (n + 1), if (i + 1) ∣ (j + 1) then ((1 * (i + 1) : ℕ) : ℚ) else 0) *
        coeff (n - j) (∏ i ∈ Finset.range (n + 1), (1 - X ^ (i + 1) : ℚ⟦X⟧)⁻¹) =
      ((ArithmeticFunction.sigma 1 (j + 1) : ℕ) : ℚ) * ((Fintype.card (Nat.Partition (n - j)) : ℕ) : ℚ) := by
    intro j hj
    rw [Finset.mem_range] at hj
    rw [coeff_partitions _ _ (by omega), sum_dvd_range (fun d => ((1 * d : ℕ) : ℚ)) _ j (by omega),
      ArithmeticFunction.sigma_one_apply]
    push_cast
    simp
  rw [Finset.sum_congr rfl hP] at h
  exact_mod_cast h

/-- Step 04, every N
      log derivative, p(n) -> σ(n + 1), N - 1 terms -/
theorem list_step04_logDerivative (N : ℕ) :
    logDerivative ((List.range N).map fun n => ((Fintype.card (Nat.Partition n) : ℕ) : ℚ)) =
      (List.range (N - 1)).map fun n => ((ArithmeticFunction.sigma 1 (n + 1) : ℕ) : ℚ) := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · rfl
  · have h := logDerivative_eq ((List.range N).map fun n => ((Fintype.card (Nat.Partition n) : ℕ) : ℚ))
      (by rw [range_map_getD _ _ hN, Fintype.card_unique]; rfl)
      (fun j => ((ArithmeticFunction.sigma 1 (j + 1) : ℕ) : ℚ))
      (fun n hn => by
        rw [List.length_map, List.length_range] at hn
        rw [range_map_getD _ _ hn]
        have e := all_step04_logDerivative n
        have e' : ((n + 1 : ℕ) : ℚ) * ((Fintype.card (Nat.Partition (n + 1)) : ℕ) : ℚ) =
            ∑ j ∈ Finset.range (n + 1), ((ArithmeticFunction.sigma 1 (j + 1) : ℕ) : ℚ) *
              ((Fintype.card (Nat.Partition (n - j)) : ℕ) : ℚ) := by exact_mod_cast e
        rw [e']
        exact Finset.sum_congr rfl fun j hj => by
          rw [range_map_getD _ _ (by have := Finset.mem_range.mp hj; omega)])
    rw [h, List.length_map, List.length_range]

/-- Step 14, every n
      (n + 1) q(n + 1) = Σ_(j ≤ n) σ_odd(j + 1) q(n - j), q = odd-parts count -/
theorem all_step14_logDerivative (n : ℕ) :
    (n + 1) * (Nat.Partition.odds (n + 1)).card =
      ∑ j ∈ Finset.range (n + 1), (∑ d ∈ (j + 1).divisors.filter (fun d => d % 2 = 1), d) *
        (Nat.Partition.odds (n - j)).card := by
  have h := logprod_conv (fun i => if (i + 1) % 2 = 1 then 1 else 0) (n + 1) n
  have odd_factor (i : ℕ) : (1 - X ^ (i + 1) : ℚ⟦X⟧) ^ (if (i + 1) % 2 = 1 then 1 else 0) =
      if (i + 1) % 2 = 1 then (1 - X ^ (i + 1) : ℚ⟦X⟧) else 1 := by split_ifs <;> simp
  simp only [odd_factor] at h
  have hQ : ∀ m, m ≤ n + 1 → coeff m (∏ i ∈ Finset.range (n + 1),
      if (i + 1) % 2 = 1 then (1 - X ^ (i + 1) : ℚ⟦X⟧) else 1)⁻¹ = ((Nat.Partition.odds m).card : ℚ) := by
    intro m hm
    rw [inv_prod, ← coeff_odds _ m hm]
    congr 1
    refine Finset.prod_congr rfl fun i _ => ?_
    split_ifs
    · rfl
    · exact powerSeries_inv_one
  rw [hQ _ le_rfl] at h
  have hP : ∀ j ∈ Finset.range (n + 1),
      (∑ i ∈ Finset.range (n + 1), if (i + 1) ∣ (j + 1) then
          (((if (i + 1) % 2 = 1 then 1 else 0) * (i + 1) : ℕ) : ℚ) else 0) *
        coeff (n - j) (∏ i ∈ Finset.range (n + 1),
          if (i + 1) % 2 = 1 then (1 - X ^ (i + 1) : ℚ⟦X⟧) else 1)⁻¹ =
      ((∑ d ∈ (j + 1).divisors.filter (fun d => d % 2 = 1), d : ℕ) : ℚ) *
        ((Nat.Partition.odds (n - j)).card : ℚ) := by
    intro j hj
    rw [Finset.mem_range] at hj
    rw [hQ _ (by omega), sum_dvd_range (fun d => (((if d % 2 = 1 then 1 else 0) * d : ℕ) : ℚ)) _ j
      (by omega), Finset.sum_filter]
    push_cast
    congr 1
    refine Finset.sum_congr rfl fun d _ => ?_
    split_ifs <;> simp
  rw [Finset.sum_congr rfl hP] at h
  exact_mod_cast h

/-- Step 14, every N
      log derivative, q(n) -> σ_odd(n + 1), N - 1 terms -/
theorem list_step14_logDerivative (N : ℕ) :
    logDerivative ((List.range N).map fun n => ((Nat.Partition.odds n).card : ℚ)) =
      (List.range (N - 1)).map fun n =>
        ((((n + 1).divisors.filter (fun d => d % 2 = 1)).sum (fun d => (d : ℤ)) : ℤ) : ℚ) := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · rfl
  · have h0 : (Nat.Partition.odds 0).card = 1 := by
      rw [Nat.Partition.odds, Nat.Partition.restricted]
      simp
    have h := logDerivative_eq ((List.range N).map fun n => ((Nat.Partition.odds n).card : ℚ))
      (by rw [range_map_getD _ _ hN, h0]; rfl)
      (fun j => ((((j + 1).divisors.filter (fun d => d % 2 = 1)).sum (fun d => (d : ℤ)) : ℤ) : ℚ))
      (fun n hn => by
        rw [List.length_map, List.length_range] at hn
        rw [range_map_getD _ _ hn]
        have e := all_step14_logDerivative n
        have e' : ((n + 1 : ℕ) : ℚ) * ((Nat.Partition.odds (n + 1)).card : ℚ) =
            ∑ j ∈ Finset.range (n + 1),
              ((∑ d ∈ (j + 1).divisors.filter (fun d => d % 2 = 1), d : ℕ) : ℚ) *
                ((Nat.Partition.odds (n - j)).card : ℚ) := by exact_mod_cast e
        rw [e']
        refine Finset.sum_congr rfl fun j hj => ?_
        rw [range_map_getD _ _ (by have := Finset.mem_range.mp hj; omega)]
        push_cast
        rfl)
    rw [h, List.length_map, List.length_range]

end LogDerivative

/-- Step 4
      logarithmic derivative, A000041 -> A000203, 39 terms. -/
theorem step04_logDerivative : logDerivative A000041 = A000203.take 39 := by
  rw [window_A000041, window_A000203, ← List.map_take, List.take_range]
  exact list_step04_logDerivative 40

/-- Step 14
      logarithmic derivative, A000009 -> A000593, 39 terms. -/
theorem step14_logDerivative : logDerivative A000009 = A000593.take 39 := by
  rw [window_A000009, window_A000593, ← List.map_take, List.take_range]
  exact list_step14_logDerivative 40

/-! ### 4. Narayana row sums: step 44 -/

/-- Step 44, every n
      Σ_(j ≤ n) C(n + 1, j + 1) C(n + 1, j) = (n + 1) C(n + 1)
      Narayana N(m, k) = C(m, k) C(m, k - 1)/m (`origami_concise_cf.tex`:131), Vandermonde -/
theorem all_step44_rowSums (n : ℕ) :
    ∑ j ∈ Finset.range (n + 1), Nat.choose (n + 1) (j + 1) * Nat.choose (n + 1) j =
      (n + 1) * catalan (n + 1) := by
  have hv := Nat.add_choose_eq (n + 1) (n + 1) (n + 1 + 1)
  rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun i j => Nat.choose (n + 1) i * Nat.choose (n + 1) j),
    Finset.sum_range_succ', Nat.choose_eq_zero_of_lt (show n + 1 < n + 1 + 1 - 0 by omega), mul_zero,
    add_zero, Finset.sum_range_succ, Nat.choose_eq_zero_of_lt (show n + 1 < n + 1 + 1 by omega),
    zero_mul, add_zero] at hv
  have hs : ∑ k ∈ Finset.range (n + 1),
      Nat.choose (n + 1) (k + 1) * Nat.choose (n + 1) (n + 1 + 1 - (k + 1)) =
      ∑ j ∈ Finset.range (n + 1), Nat.choose (n + 1) (j + 1) * Nat.choose (n + 1) j :=
    Finset.sum_congr rfl fun k hk => by
      rw [Finset.mem_range] at hk
      rw [show n + 1 + 1 - (k + 1) = n + 1 - k by omega, Nat.choose_symm (by omega)]
  rw [hs] at hv
  rw [← hv]
  have h1 := Nat.choose_succ_right_eq (n + 1 + (n + 1)) (n + 1)
  have h2 := succ_mul_catalan_eq_centralBinom (n + 1)
  rw [Nat.centralBinom_eq_two_mul_choose, show 2 * (n + 1) = n + 1 + (n + 1) by ring] at h2
  rw [show n + 1 + (n + 1) - (n + 1) = n + 1 by omega, ← h2] at h1
  have h3 : (n + 1 + 1) * Nat.choose (n + 1 + (n + 1)) (n + 1 + 1) =
      (n + 1 + 1) * ((n + 1) * catalan (n + 1)) := by
    rw [mul_comm, h1]; ring
  exact Nat.eq_of_mul_eq_mul_left (by omega) h3

/-- Step 44, every R
      row sums, Narayana triangle (R rows) -> C(n + 1) -/
theorem list_step44_rowSums (R : ℕ) :
    rowSums ((List.range R).flatMap fun r => (List.range (r + 1)).map fun k =>
        ((Nat.choose (r + 1) (k + 1) * Nat.choose (r + 1) k : ℕ) : ℚ) / ((r + 1 : ℕ) : ℚ)) R =
      (List.range R).map fun n => ((catalan (n + 1) : ℕ) : ℚ) := by
  rw [rowSums_triangle]
  refine List.map_congr_left fun n _ => ?_
  rw [← Finset.sum_div, ← Nat.cast_sum, all_step44_rowSums n]
  push_cast
  field_simp

/-- A001263, 19 rows
      N(r + 1, k + 1) = C(r + 1, k + 1) C(r + 1, k)/(r + 1), k ≤ r, row order -/
theorem window_A001263 : A001263 = (List.range 19).flatMap fun r => (List.range (r + 1)).map fun k =>
    ((Nat.choose (r + 1) (k + 1) * Nat.choose (r + 1) k : ℕ) : ℚ) / ((r + 1 : ℕ) : ℚ) := by
  show alternateBetaRows A000012 19 = _
  rw [window_A000012]
  simp only [Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- Step 44
      row sums, triangle A001263 -> A000108_1, 19 terms. -/
theorem step44_rowSums : rowSums A001263 19 = A000108_1.take 19 := by
  rw [window_A001263, window_A000108_1, ← List.map_take, List.take_range]
  exact list_step44_rowSums 19

/-! ### 5. poleAtTwo: steps 40, 42, second part -/

/-- Leading scalars
      λ_0 = 1, λ_(i + 1) = -1/(β_i λ_i), i + 1 < n => first n entries = λ -/
theorem leadingScalars_eq (be : List ℚ) (lam : ℕ → ℚ) (n : ℕ) (hn : 1 ≤ n) (h0 : lam 0 = 1)
    (hrec : ∀ i, i + 1 < n → lam (i + 1) = -1 / (be.getD i 0 * lam i)) :
    leadingScalars be n = (List.range n).map lam := by
  have key : ∀ k, k + 1 ≤ n →
      (List.range k).foldl (fun acc i => acc ++ [-1 / (be.getD i 0 * acc.getD i 0)]) [1] =
        (List.range (k + 1)).map lam := by
    intro k
    induction k with
    | zero => intro _; simp [h0]
    | succ k ih =>
      intro hk
      rw [show List.range (k + 1) = List.range k ++ [k] from List.range_succ, List.foldl_append,
        ih (by omega), List.foldl_cons, List.foldl_nil, range_map_getD _ _ (Nat.lt_succ_self k),
        show List.range (k + 1 + 1) = List.range (k + 1) ++ [k + 1] from List.range_succ,
        List.map_append, ← hrec k (by omega)]
      rfl
  unfold leadingScalars
  rw [key (n - 1) (by omega), Nat.sub_add_cancel hn]

/-- poleAtTwo's fold, scalars q = λ (m < n): k steps -> outputs, b k, b (k - 1)
      b 0 = 1, b 1 = λ 0, b (m + 2) = λ (m + 1) b (m + 1) + b m -/
theorem pole_fold (q lam b : ℕ → ℚ) (n : ℕ) (hq : ∀ m < n, q m = lam m) (hb0 : b 0 = 1)
    (hb1 : b 1 = lam 0) (hb : ∀ m, b (m + 2) = lam (m + 1) * b (m + 1) + b m) :
    ∀ k ≤ n, (List.range k).foldl (fun (st : List ℚ × ℚ × ℚ) m =>
        (st.1 ++ [(if m % 2 = 0 then 1 else -1) * q m * st.2.1 * st.2.1], q m * st.2.1 + st.2.2, st.2.1))
        ([], 1, 0) =
      ((List.range k).map fun m => (if m % 2 = 0 then 1 else -1) * lam m * b m * b m, b k,
        if k = 0 then 0 else b (k - 1)) := by
  intro k
  induction k with
  | zero => intro _; simp [hb0]
  | succ k ih =>
    intro hk
    rw [show List.range (k + 1) = List.range k ++ [k] from List.range_succ, List.foldl_append,
      ih (by omega), List.foldl_cons, List.foldl_nil, hq k (by omega), List.map_append]
    simp only [List.map_cons, List.map_nil, Nat.add_one_ne_zero, ite_false, Nat.add_sub_cancel]
    refine Prod.ext rfl (Prod.ext ?_ rfl)
    simp only
    rcases k with _ | k
    · simp [hb0, hb1]
    · rw [hb k]; simp

/-- poleAtTwo, scalars λ, m < n
      b's recurrence => t[m] = (-1)^m λ_m b_m^2 -/
theorem poleAtTwo_eq (be : List ℚ) (n : ℕ) (lam b : ℕ → ℚ)
    (hlam : ∀ m < n, (leadingScalars be n).getD m 0 = lam m) (hb0 : b 0 = 1) (hb1 : b 1 = lam 0)
    (hb : ∀ m, b (m + 2) = lam (m + 1) * b (m + 1) + b m) :
    poleAtTwo be n = (List.range n).map fun m => (if m % 2 = 0 then 1 else -1) * lam m * b m * b m := by
  unfold poleAtTwo
  dsimp only
  rw [pole_fold (fun m => (leadingScalars be n).getD m 0) lam b n hlam hb0 hb1 hb n le_rfl]

/-- step 40, poleAtTwo, every n ≤ L + 1: betas 1/2, 1/4, 1/4, ... -> 1, 2, 2, ... -/
theorem pole_G1 (L n : ℕ) (hn : n ≤ L + 1) :
    poleAtTwo ((List.range L).map fun i => if i = 0 then (1 / 2 : ℚ) else 1 / 4) n =
      (List.range n).map fun m => ((if m = 0 then 1 else 2 : ℕ) : ℚ) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn1
  · rfl
  have hls := leadingScalars_eq ((List.range L).map fun i => if i = 0 then (1 / 2 : ℚ) else 1 / 4)
    (fun m => if m = 0 then 1 else if m % 2 = 0 then 2 else -2) n hn1 rfl (fun i hi => by
      rw [range_map_getD _ _ (by omega)]
      rcases i with _ | i
      · norm_num
      · rcases Nat.even_or_odd i with he | ho
        · have h1 : (i + 1) % 2 = 1 := by rw [Nat.even_iff] at he; omega
          have h2 : (i + 1 + 1) % 2 = 0 := by rw [Nat.even_iff] at he; omega
          simp only [Nat.add_one_ne_zero, ite_false, h1, h2, one_ne_zero, ite_true]
          norm_num
        · have h1 : (i + 1) % 2 = 0 := by rw [Nat.odd_iff] at ho; omega
          have h2 : (i + 1 + 1) % 2 = 1 := by rw [Nat.odd_iff] at ho; omega
          simp only [Nat.add_one_ne_zero, ite_false, h1, h2, ite_true, one_ne_zero]
          norm_num)
  rw [poleAtTwo_eq _ n (fun m => if m = 0 then 1 else if m % 2 = 0 then 2 else -2)
    (fun m => if m % 4 = 0 ∨ m % 4 = 1 then 1 else -1)
    (fun m hm => by rw [hls, range_map_getD _ _ hm]) (by simp) (by simp) (fun m => by
      have : m % 4 = 0 ∨ m % 4 = 1 ∨ m % 4 = 2 ∨ m % 4 = 3 := by omega
      rcases this with h | h | h | h
      · have e1 : (m + 2) % 4 = 2 := by omega
        have e2 : (m + 1) % 4 = 1 := by omega
        have e3 : (m + 1) % 2 = 1 := by omega
        simp [e1, e2, e3, h]
        norm_num
      · have e1 : (m + 2) % 4 = 3 := by omega
        have e2 : (m + 1) % 4 = 2 := by omega
        have e3 : (m + 1) % 2 = 0 := by omega
        simp [e1, e2, e3, h]
        norm_num
      · have e1 : (m + 2) % 4 = 0 := by omega
        have e2 : (m + 1) % 4 = 3 := by omega
        have e3 : (m + 1) % 2 = 1 := by omega
        simp [e1, e2, e3, h]
        norm_num
      · have e1 : (m + 2) % 4 = 1 := by omega
        have e2 : (m + 1) % 4 = 0 := by omega
        have e3 : (m + 1) % 2 = 0 := by omega
        simp [e1, e2, e3, h]
        norm_num)]
  refine List.map_congr_left fun m _ => ?_
  have hsq : ((if m % 4 = 0 ∨ m % 4 = 1 then (1 : ℚ) else -1) *
      (if m % 4 = 0 ∨ m % 4 = 1 then (1 : ℚ) else -1)) = 1 := by split_ifs <;> norm_num
  rw [mul_assoc _ (if m % 4 = 0 ∨ m % 4 = 1 then (1 : ℚ) else -1), hsq, mul_one]
  rcases m with _ | m
  · simp
  · rcases Nat.even_or_odd (m + 1) with he | ho
    · have h1 : (m + 1) % 2 = 0 := Nat.even_iff.mp he
      simp [h1]
    · have h1 : (m + 1) % 2 = 1 := Nat.odd_iff.mp ho
      simp [h1]

/-- step 42, poleAtTwo, every n ≤ L + 1: betas 1/4 -> (n + 1)^2 -/
theorem pole_G3 (L n : ℕ) (hn : n ≤ L + 1) :
    poleAtTwo ((List.range L).map fun _ => (1 / 4 : ℚ)) n =
      (List.range n).map fun m => (((m + 1) ^ 2 : ℕ) : ℚ) := by
  rcases Nat.eq_zero_or_pos n with rfl | hn1
  · rfl
  have hls := leadingScalars_eq ((List.range L).map fun _ => (1 / 4 : ℚ))
    (fun m => if m % 2 = 0 then 1 else -4) n hn1 rfl (fun i hi => by
      rw [range_map_getD _ _ (by omega)]
      rcases Nat.even_or_odd i with he | ho
      · have h1 : i % 2 = 0 := Nat.even_iff.mp he
        have h2 : (i + 1) % 2 = 1 := by omega
        simp only [h1, h2, ite_true, one_ne_zero, ite_false]
        norm_num
      · have h1 : i % 2 = 1 := Nat.odd_iff.mp ho
        have h2 : (i + 1) % 2 = 0 := by omega
        simp only [h1, h2, ite_true, one_ne_zero, ite_false]
        norm_num)
  rw [poleAtTwo_eq _ n (fun m => if m % 2 = 0 then 1 else -4)
    (fun m => (-1 : ℚ) ^ (m / 2) * (if m % 2 = 0 then (m : ℚ) + 1 else ((m / 2 : ℕ) : ℚ) + 1))
    (fun m hm => by rw [hls, range_map_getD _ _ hm]) (by simp) (by simp) (fun m => by
      obtain ⟨j, rfl | rfl⟩ := Nat.even_or_odd' m
      · have e1 : (2 * j + 2) / 2 = j + 1 := by omega
        have e2 : (2 * j + 1) / 2 = j := by omega
        have e3 : 2 * j / 2 = j := by omega
        have e4 : (2 * j + 2) % 2 = 0 := by omega
        have e5 : (2 * j + 1) % 2 = 1 := by omega
        have e6 : 2 * j % 2 = 0 := by omega
        simp only [e1, e2, e3, e4, e5, e6, ite_true, one_ne_zero, ite_false, pow_succ]
        push_cast
        ring
      · have e1 : (2 * j + 1 + 2) / 2 = j + 1 := by omega
        have e2 : (2 * j + 1 + 1) / 2 = j + 1 := by omega
        have e3 : (2 * j + 1) / 2 = j := by omega
        have e4 : (2 * j + 1 + 2) % 2 = 1 := by omega
        have e5 : (2 * j + 1 + 1) % 2 = 0 := by omega
        have e6 : (2 * j + 1) % 2 = 1 := by omega
        simp only [e1, e2, e3, e4, e5, e6, ite_true, one_ne_zero, ite_false, pow_succ]
        push_cast
        ring)]
  refine List.map_congr_left fun m _ => ?_
  obtain ⟨j, rfl | rfl⟩ := Nat.even_or_odd' m
  · have e3 : 2 * j / 2 = j := by omega
    have e6 : 2 * j % 2 = 0 := by omega
    simp only [e3, e6, ite_true]
    push_cast
    have hs : ((-1 : ℚ) ^ j) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
    linear_combination ((2 * (j : ℚ) + 1) ^ 2) * hs
  · have e3 : (2 * j + 1) / 2 = j := by omega
    have e6 : (2 * j + 1) % 2 = 1 := by omega
    simp only [e3, e6, one_ne_zero, ite_false]
    push_cast
    have hs : ((-1 : ℚ) ^ j) ^ 2 = 1 := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
    linear_combination (4 * ((j : ℚ) + 1) ^ 2) * hs

/-! ### 6. J-fraction: K-level pair, read = power series coefficients
      tails F(s) (1 - a(s) x - b(s + 1) x² F(s + 1)) = 1
      error O(x^(2K)) -/

section JacobiPair
open PowerSeries

/-- K + 1 levels: outermost step, alpha a 0, weight b 0
      pair (b 0 B, (z - a 0) B - A), letters shifted -/
theorem steps_succ (a b : ℕ → ℚ) (K : ℕ) :
    SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
        ((List.range (K + 1)).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given) =
      (Polynomial.C (b 0) * (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
          ((List.range K).map fun i => (Polynomial.C (a (i + 1)), Polynomial.C (b (i + 1))))
          (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2,
        (Polynomial.X - Polynomial.C (a 0)) * (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
          ((List.range K).map fun i => (Polynomial.C (a (i + 1)), Polynomial.C (b (i + 1))))
          (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2 -
        (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
          ((List.range K).map fun i => (Polynomial.C (a (i + 1)), Polynomial.C (b (i + 1))))
          (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).1) := by
  rw [List.range_succ_eq_map, List.map_cons, List.map_map]
  unfold SunyaAxiom.Pair.steps
  rw [List.foldr_cons]
  simp only [SunyaAxiom.Pair.step, SunyaAxiom.Pair.place, SunyaAxiom.Pair.crease, SunyaAxiom.Pair.shift,
    Function.comp_def, Nat.succ_eq_add_one]
  refine Prod.ext rfl ?_
  simp only
  ring

/-- K levels
      B monic, degree K
      deg A ≤ K - 1
      A = 0 (K = 0) -/
theorem steps_degree (K : ℕ) : ∀ a b : ℕ → ℚ,
    (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
        ((List.range K).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2.natDegree ≤ K ∧
    (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
        ((List.range K).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2.coeff K = 1 ∧
    (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
        ((List.range K).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).1.natDegree ≤ K - 1 ∧
    (K = 0 → (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
        ((List.range K).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).1 = 0) := by
  induction K with
  | zero =>
    intro a b
    simp [SunyaAxiom.Pair.steps, SunyaAxiom.Pair.crease, SunyaAxiom.Pair.given]
  | succ K ih =>
    intro a b
    obtain ⟨h1, h2, h3, _⟩ := ih (fun i => a (i + 1)) (fun i => b (i + 1))
    rw [steps_succ]
    generalize SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
      ((List.range K).map fun i => (Polynomial.C (a (i + 1)), Polynomial.C (b (i + 1))))
      (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given) = P at h1 h2 h3 ⊢
    refine ⟨?_, ?_, ?_, fun h => absurd h (Nat.add_one_ne_zero K)⟩
    · refine (Polynomial.natDegree_sub_le _ _).trans (max_le ?_ (by omega))
      exact Polynomial.natDegree_mul_le.trans (by rw [Polynomial.natDegree_X_sub_C]; omega)
    · rw [Polynomial.coeff_sub, sub_mul, Polynomial.coeff_sub, Polynomial.coeff_X_mul,
        Polynomial.coeff_C_mul, h2, Polynomial.coeff_eq_zero_of_natDegree_lt (show P.2.natDegree < K + 1 by omega),
        Polynomial.coeff_eq_zero_of_natDegree_lt (show P.1.natDegree < K + 1 by omega)]
      ring
    · exact (Polynomial.natDegree_C_mul_le _ _).trans (by omega)

/-- natDegree f ≤ N: reflect (N + k) f = X^k reflect N f -/
theorem reflect_add_eq_X_pow_mul (f : Polynomial ℚ) (N k : ℕ) (h : f.natDegree ≤ N) :
    Polynomial.reflect (N + k) f = Polynomial.X ^ k * Polynomial.reflect N f := by
  have h1 := Polynomial.reflect_mul f 1 h (show (1 : Polynomial ℚ).natDegree ≤ k by simp)
  rw [mul_one] at h1
  rw [h1, ← Polynomial.C_1, Polynomial.reflect_C, Polynomial.C_1, one_mul, mul_comm]

/-- reflect 1 (z - a) = 1 - a·x -/
theorem reflect_X_sub_C (a : ℚ) :
    Polynomial.reflect 1 (Polynomial.X - Polynomial.C a) = 1 - Polynomial.C a * Polynomial.X := by
  ext i
  rw [Polynomial.coeff_reflect]
  rcases i with _ | _ | i
  · rw [Polynomial.revAt_le (by omega)]
    simp
  · rw [Polynomial.revAt_le (by omega)]
    simp [Polynomial.coeff_one]
  · rw [Polynomial.revAt_eq_self_of_lt (by omega)]
    simp [Polynomial.coeff_X, Polynomial.coeff_one]

/-- error, K levels, tails F s (s < K): X^(2K) ∣ b 0 F 0 reflect K B - reflect (K - 1) A -/
theorem steps_error (K : ℕ) : ∀ (a b : ℕ → ℚ) (F : ℕ → ℚ⟦X⟧),
    (∀ s < K, F s * (1 - PowerSeries.C (a s) * PowerSeries.X -
      PowerSeries.C (b (s + 1)) * PowerSeries.X ^ 2 * F (s + 1)) = 1) →
    PowerSeries.X ^ (2 * K) ∣ PowerSeries.C (b 0) * F 0 *
        ((Polynomial.reflect K (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
          ((List.range K).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
          (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2 : Polynomial ℚ) : ℚ⟦X⟧) -
      ((Polynomial.reflect (K - 1) (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
          ((List.range K).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
          (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).1 : Polynomial ℚ) : ℚ⟦X⟧) := by
  induction K with
  | zero =>
    intro a b F _
    simp
  | succ K ih =>
    intro a b F hF
    have hsh := ih (fun i => a (i + 1)) (fun i => b (i + 1)) (fun i => F (i + 1))
      (fun s hs => hF (s + 1) (by omega))
    obtain ⟨h1, _, h3, h4⟩ := steps_degree K (fun i => a (i + 1)) (fun i => b (i + 1))
    have hF0 := hF 0 (Nat.succ_pos K)
    beta_reduce at hsh h1 h3 h4
    rw [steps_succ]
    generalize SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
      ((List.range K).map fun i => (Polynomial.C (a (i + 1)), Polynomial.C (b (i + 1))))
      (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given) = P at hsh h1 h3 h4 ⊢
    have hA1 : Polynomial.reflect (K + 1) P.1 = Polynomial.X ^ 2 * Polynomial.reflect (K - 1) P.1 := by
      rcases Nat.eq_zero_or_pos K with hK | hK
      · subst hK
        rw [h4 rfl]
        simp
      · rw [show K + 1 = K - 1 + 2 by omega]
        exact reflect_add_eq_X_pow_mul P.1 (K - 1) 2 h3
    have hB : Polynomial.reflect (K + 1) ((Polynomial.X - Polynomial.C (a 0)) * P.2 - P.1) =
        (1 - Polynomial.C (a 0) * Polynomial.X) * Polynomial.reflect K P.2 -
          Polynomial.X ^ 2 * Polynomial.reflect (K - 1) P.1 := by
      rw [Polynomial.reflect_sub, hA1, show K + 1 = 1 + K by ring,
        Polynomial.reflect_mul _ _ (Polynomial.natDegree_X_sub_C_le (a 0)) h1, reflect_X_sub_C]
    rw [Nat.add_sub_cancel, Polynomial.reflect_C_mul, hB]
    obtain ⟨Q, hQ⟩ := hsh
    simp only [Nat.zero_add] at hQ hF0
    refine ⟨PowerSeries.C (b 0) * F 0 * Q, ?_⟩
    push_cast
    rw [show 2 * (K + 1) = 2 * K + 2 by ring, pow_add]
    linear_combination (PowerSeries.X ^ 2 * PowerSeries.C (b 0) * F 0) * hQ +
      (PowerSeries.C (b 0) * ((Polynomial.reflect K P.2 : Polynomial ℚ) : ℚ⟦X⟧)) * hF0

/-- read, jpair, K ≥ 1 levels, n < m: entry n = coefficient n, reflect (K - 1) A / reflect K B -/
theorem read_jpair (al be : List ℚ) (K m n : ℕ) (hK : 1 ≤ K) (hn : n < m) :
    (SunyaAxiom.Series.read (SunyaAxiom.Series.jpair al be K) m).getD n 0 =
      coeff n (((Polynomial.reflect (K - 1)
          (SunyaAxiom.Series.toPoly (SunyaAxiom.Series.jpair al be K).1) : Polynomial ℚ) : ℚ⟦X⟧) *
        ((Polynomial.reflect K
          (SunyaAxiom.Series.toPoly (SunyaAxiom.Series.jpair al be K).2) : Polynomial ℚ) : ℚ⟦X⟧)⁻¹) := by
  have hP := SunyaAxiom.Series.toPoly_jpair al be K
  obtain ⟨hB1, hB2, hA1, _⟩ := steps_degree K (fun i => al.getD i 0)
    (fun i => if i = 0 then 1 else be.getD (i - 1) 0)
  generalize SunyaAxiom.Series.jpair al be K = J at hP ⊢
  obtain ⟨A, B⟩ := J
  have hA : SunyaAxiom.Series.toPoly A =
      (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
        ((List.range K).map fun i => (Polynomial.C (al.getD i 0),
          Polynomial.C (if i = 0 then 1 else be.getD (i - 1) 0)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).1 := congrArg Prod.fst hP
  have hB : SunyaAxiom.Series.toPoly B =
      (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
        ((List.range K).map fun i => (Polynomial.C (al.getD i 0),
          Polynomial.C (if i = 0 then 1 else be.getD (i - 1) 0)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2 := congrArg Prod.snd hP
  rw [← hA] at hA1
  rw [← hB] at hB1 hB2
  dsimp only
  have hBne : SunyaAxiom.Series.toPoly B ≠ 0 := fun h => by
    rw [h, Polynomial.coeff_zero] at hB2
    exact zero_ne_one hB2
  have htB : SunyaAxiom.Series.trim B ≠ [] := SunyaAxiom.Series.trim_ne_nil_of_toPoly B hBne
  have hnat : (SunyaAxiom.Series.toPoly B).natDegree = K :=
    Polynomial.natDegree_eq_of_le_of_coeff_ne_zero hB1 (by rw [hB2]; exact one_ne_zero)
  have hdegB := SunyaAxiom.Series.toPoly_degree_trim B htB
  rw [Polynomial.degree_eq_natDegree hBne, hnat] at hdegB
  have hLB : (SunyaAxiom.Series.trim B).length = K + 1 := by
    have h1 : K = (SunyaAxiom.Series.trim B).length - 1 := by exact_mod_cast hdegB
    have h2 := List.length_pos_of_ne_nil htB
    omega
  have hLA : (SunyaAxiom.Series.trim A).length ≤ K := by
    by_cases htA : SunyaAxiom.Series.trim A = []
    · rw [htA]; simp
    · have hdegA := SunyaAxiom.Series.toPoly_degree_trim A htA
      have hAne : SunyaAxiom.Series.toPoly A ≠ 0 := by
        intro h
        rw [h, Polynomial.degree_zero] at hdegA
        exact absurd hdegA WithBot.bot_ne_coe
      rw [Polynomial.degree_eq_natDegree hAne] at hdegA
      have h1 : (SunyaAxiom.Series.toPoly A).natDegree = (SunyaAxiom.Series.trim A).length - 1 := by
        exact_mod_cast hdegA
      have h2 := List.length_pos_of_ne_nil htA
      omega
  rw [SunyaAxiom.Series.read_coeff A B m n htB hn, hLB]
  have hrA := SunyaAxiom.Series.toPoly_reflect (SunyaAxiom.Series.trim A) (K - 1) (by omega)
  have hrB := SunyaAxiom.Series.toPoly_reflect (SunyaAxiom.Series.trim B) K (by omega)
  rw [SunyaAxiom.Series.toPoly_trim] at hrA hrB
  rw [hLB, show K + 1 - (K + 1) = 0 by omega, pow_zero, one_mul] at hrB
  rw [hrA, hrB, show K - 1 + 1 - (SunyaAxiom.Series.trim A).length =
    K + 1 - 1 - (SunyaAxiom.Series.trim A).length by omega]
  simp only [SunyaAxiom.Series.toPS, Polynomial.coe_mul, Polynomial.coe_pow, Polynomial.coe_X]

/-- J-fraction moments, every n
      tails F(s) (1 - a(s) x - b(s + 1) x^2 F(s + 1)) = 1 => entry m = coefficient m, F 0
      every m < n -/
theorem jacobiMoments_coeff (al be : List ℚ) (n : ℕ) (a b : ℕ → ℚ) (F : ℕ → ℚ⟦X⟧)
    (hb0 : b 0 = 1) (ha : ∀ s < (n + 1) / 2, al.getD s 0 = a s)
    (hb : ∀ s, s + 1 < (n + 1) / 2 → be.getD s 0 = b (s + 1))
    (hF : ∀ s, F s * (1 - PowerSeries.C (a s) * PowerSeries.X -
      PowerSeries.C (b (s + 1)) * PowerSeries.X ^ 2 * F (s + 1)) = 1) :
    ∀ m < n, (jacobiMoments al be n).getD m 0 = coeff m (F 0) := by
  intro m hm
  have hK1 : 1 ≤ (n + 1) / 2 := by omega
  show (SunyaAxiom.Series.read (SunyaAxiom.Series.jpair al be ((n + 1) / 2)) n).getD m 0 = _
  rw [read_jpair al be _ n m hK1 hm]
  have hP := SunyaAxiom.Series.toPoly_jpair al be ((n + 1) / 2)
  have hcongr : ((List.range ((n + 1) / 2)).map fun i =>
      (Polynomial.C (al.getD i 0), Polynomial.C (if i = 0 then 1 else be.getD (i - 1) 0))) =
      (List.range ((n + 1) / 2)).map fun i => (Polynomial.C (a i), Polynomial.C (b i)) := by
    refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    rw [ha i hi]
    rcases i with _ | i
    · simp [hb0]
    · simp only [Nat.add_one_ne_zero, ite_false, Nat.add_sub_cancel]
      rw [hb i (by omega)]
  rw [hcongr] at hP
  have hA : SunyaAxiom.Series.toPoly (SunyaAxiom.Series.jpair al be ((n + 1) / 2)).1 =
      (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
        ((List.range ((n + 1) / 2)).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).1 := congrArg Prod.fst hP
  have hB : SunyaAxiom.Series.toPoly (SunyaAxiom.Series.jpair al be ((n + 1) / 2)).2 =
      (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
        ((List.range ((n + 1) / 2)).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2 := congrArg Prod.snd hP
  rw [hA, hB]
  obtain ⟨Q, hQ⟩ := steps_error ((n + 1) / 2) a b F (fun s _ => hF s)
  rw [hb0, map_one, one_mul] at hQ
  obtain ⟨_, hc, _, _⟩ := steps_degree ((n + 1) / 2) a b
  generalize SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
    ((List.range ((n + 1) / 2)).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
    (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given) = P at hQ hc ⊢
  have hB0 : constantCoeff (((Polynomial.reflect ((n + 1) / 2) P.2 : Polynomial ℚ) : ℚ⟦X⟧)) ≠ 0 := by
    rw [Polynomial.constantCoeff_coe, Polynomial.coeff_reflect, Polynomial.revAt_le (Nat.zero_le _),
      Nat.sub_zero, hc]
    exact one_ne_zero
  generalize ((Polynomial.reflect ((n + 1) / 2) P.2 : Polynomial ℚ) : ℚ⟦X⟧) = Bp at hQ hB0 ⊢
  generalize ((Polynomial.reflect ((n + 1) / 2 - 1) P.1 : Polynomial ℚ) : ℚ⟦X⟧) = Ap at hQ ⊢
  have e : Ap = F 0 * Bp - PowerSeries.X ^ (2 * ((n + 1) / 2)) * Q := by linear_combination -hQ
  rw [e, sub_mul, mul_assoc (F 0), PowerSeries.mul_inv_cancel _ hB0, mul_one, map_sub,
    mul_assoc (PowerSeries.X ^ (2 * ((n + 1) / 2))), coeff_X_pow_mul', ite_eq_right (by omega), sub_zero]

/-! ### 7. Tails: Catalan, aerated Catalan, C(n + 1)/2^n, C(2n, n)/2^n; steps 24, 40, 42, 43 -/

/-- Catalan series, ℚ
      C = 1 + X C² -/
theorem catQ_eq : PowerSeries.map (Nat.castRingHom ℚ) catalanSeries =
    1 + PowerSeries.X * (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) ^ 2 := by
  have h := congrArg (PowerSeries.map (Nat.castRingHom ℚ)) catalanSeries_sq_mul_X_add_one
  simp only [map_add, map_mul, map_pow, map_one, PowerSeries.map_X] at h
  linear_combination -h

/-- Catalan series, ℚ
      coefficient n = C(n) -/
theorem catQ_coeff (n : ℕ) :
    coeff n (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) = ((catalan n : ℕ) : ℚ) := by
  rw [PowerSeries.coeff_map, catalanSeries_coeff]
  rfl

/-- C², ℚ
      coefficient n = C(n + 1) -/
theorem catQ_sq_coeff (n : ℕ) :
    coeff n ((PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) ^ 2) = ((catalan (n + 1) : ℕ) : ℚ) := by
  have h := congrArg (coeff (n + 1)) catQ_eq
  rw [map_add, coeff_one, PowerSeries.coeff_succ_X_mul, catQ_coeff] at h
  simp only [Nat.add_one_ne_zero, ite_false, zero_add] at h
  exact h.symm

/-- C(x/2)², ℚ
      coefficient n = C(n + 1)/2^n -/
theorem G3_series_coeff (n : ℕ) :
    coeff n (PowerSeries.rescale (1 / 2 : ℚ) ((PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) ^ 2)) =
      ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n := by
  rw [PowerSeries.coeff_rescale, catQ_sq_coeff, one_div, inv_pow, div_eq_inv_mul]

/-- tail, C(x/2)²
      G (1 - x - x^2 G/4) = 1 (Catalan's step identity, x -> x/2) -/
theorem G3_tail :
    PowerSeries.rescale (1 / 2 : ℚ) ((PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) ^ 2) *
      (1 - PowerSeries.C (1 : ℚ) * PowerSeries.X - PowerSeries.C (1 / 4 : ℚ) * PowerSeries.X ^ 2 *
        PowerSeries.rescale (1 / 2 : ℚ) ((PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) ^ 2)) = 1 := by
  have h := congrArg (PowerSeries.rescale (1 / 2 : ℚ))
    (catalan_step_identity PowerSeries.X (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) catQ_eq)
  simp only [map_sub, map_mul, map_pow, map_one, PowerSeries.rescale_X, map_ofNat] at h
  have c1 : PowerSeries.C (1 / 2 : ℚ) * 2 = 1 := by
    rw [← map_ofNat PowerSeries.C 2, ← map_mul]; norm_num
  have c2 : PowerSeries.C (1 / 2 : ℚ) ^ 2 = PowerSeries.C (1 / 4 : ℚ) := by
    rw [← map_pow]; norm_num
  rw [map_one, map_pow]
  set R := PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries)
  linear_combination h + (PowerSeries.X * R ^ 2) * c1 + (PowerSeries.X ^ 2 * R ^ 4) * c2

/-- Σ C(2n, n) xⁿ × (1 - 2x C(x)) = 1
      derivative: (1 - 4x) B' = 2B, S = 1 - 2x C, S^2 = 1 - 4x -/
theorem centralBinom_series :
    (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ)) *
      (1 - 2 * PowerSeries.X * PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) = 1 := by
  set B := PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ) with hB
  set Cq := PowerSeries.map (Nat.castRingHom ℚ) catalanSeries with hCq
  have hC : Cq = 1 + PowerSeries.X * Cq ^ 2 := catQ_eq
  have hS2 : (1 - 2 * PowerSeries.X * Cq) ^ 2 = 1 - 4 * PowerSeries.X := by
    linear_combination (-4 * PowerSeries.X) * hC
  have hdB : (1 - 4 * PowerSeries.X) * d⁄dX B = 2 * B := by
    ext n
    have hc := Nat.succ_mul_centralBinom_succ n
    rw [sub_mul, one_mul, map_sub, mul_assoc, ← map_ofNat PowerSeries.C 4, ← map_ofNat PowerSeries.C 2,
      coeff_C_mul, coeff_C_mul, coeff_derivative, hB, coeff_mk, coeff_mk]
    rcases n with _ | k
    · rw [PowerSeries.coeff_zero_X_mul]
      simp [Nat.centralBinom, Nat.choose]
    · rw [PowerSeries.coeff_succ_X_mul, coeff_derivative, coeff_mk]
      have hc' : ((k + 1 + 1 : ℕ) : ℚ) * ((Nat.centralBinom (k + 1 + 1) : ℕ) : ℚ) =
          2 * (2 * ((k + 1 : ℕ) : ℚ) + 1) * ((Nat.centralBinom (k + 1) : ℕ) : ℚ) := by exact_mod_cast hc
      push_cast at hc' ⊢
      linear_combination hc'
  have hdS : (1 - 2 * PowerSeries.X * Cq) * d⁄dX (1 - 2 * PowerSeries.X * Cq) = -2 := by
    have h4 : d⁄dX (4 * PowerSeries.X : ℚ⟦X⟧) = 4 := by
      rw [← map_ofNat PowerSeries.C 4, Derivation.leibniz, derivative_X, derivative_C, smul_eq_mul,
        smul_eq_mul, mul_one, mul_zero, add_zero]
    have h5 : d⁄dX (1 - 4 * PowerSeries.X : ℚ⟦X⟧) = -4 := by
      rw [map_sub, derivative_one, h4, zero_sub]
    have h : d⁄dX ((1 - 2 * PowerSeries.X * Cq) ^ 2) = -4 := by rw [hS2, h5]
    rw [derivative_pow, show (2 - 1 : ℕ) = 1 from rfl, pow_one] at h
    push_cast at h
    have c1 : PowerSeries.C (1 / 2 : ℚ) * 2 = 1 := by
      rw [← map_ofNat PowerSeries.C 2, ← map_mul]; norm_num
    linear_combination PowerSeries.C (1 / 2 : ℚ) * h -
      ((1 - 2 * PowerSeries.X * Cq) * d⁄dX (1 - 2 * PowerSeries.X * Cq) + 2) * c1
  have hd : (1 - 4 * PowerSeries.X) * d⁄dX (B * (1 - 2 * PowerSeries.X * Cq)) = 0 := by
    rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul]
    linear_combination (1 - 2 * PowerSeries.X * Cq) * hdB -
      (B * d⁄dX (1 - 2 * PowerSeries.X * Cq)) * hS2 + (B * (1 - 2 * PowerSeries.X * Cq)) * hdS
  have hne : (1 - 4 * PowerSeries.X : ℚ⟦X⟧) ≠ 0 := by
    intro h0
    have := congrArg (coeff 0) h0
    simp at this
  have hd0 := (mul_eq_zero.mp hd).resolve_left hne
  apply PowerSeries.derivative.ext
  · rw [hd0, derivative_one]
  · rw [map_mul, hB, ← coeff_zero_eq_constantCoeff_apply, coeff_mk]
    simp

/-- C(2n, n)/2^n series × (1 - x - x^2 C(x/2)²/2) = 1 -/
theorem G1_tail :
    PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ)) *
      (1 - PowerSeries.C (1 : ℚ) * PowerSeries.X - PowerSeries.C (1 / 2 : ℚ) * PowerSeries.X ^ 2 *
        PowerSeries.rescale (1 / 2 : ℚ) ((PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) ^ 2)) = 1 := by
  have h := congrArg (PowerSeries.rescale (1 / 2 : ℚ)) centralBinom_series
  have hc := congrArg (PowerSeries.rescale (1 / 2 : ℚ)) catQ_eq
  simp only [map_sub, map_mul, map_pow, map_one, map_add, PowerSeries.rescale_X, map_ofNat] at h hc
  have c1 : PowerSeries.C (1 / 2 : ℚ) * 2 = 1 := by
    rw [← map_ofNat PowerSeries.C 2, ← map_mul]; norm_num
  rw [map_one, map_pow]
  set R := PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries)
  set G := PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ))
  rw [hc] at h
  linear_combination h + (G * PowerSeries.X + G * PowerSeries.X ^ 2 * R ^ 2 * PowerSeries.C (1 / 2 : ℚ)) * c1

/-- aerated Catalan series E = C(x^2): E (1 - x^2 E) = 1 -/
theorem aer_tail :
    PowerSeries.expand 2 two_ne_zero (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) *
      (1 - PowerSeries.C (0 : ℚ) * PowerSeries.X - PowerSeries.C (1 : ℚ) * PowerSeries.X ^ 2 *
        PowerSeries.expand 2 two_ne_zero (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries)) = 1 := by
  have h := congrArg (PowerSeries.expand 2 two_ne_zero) catQ_eq
  simp only [map_add, map_mul, map_pow, map_one, PowerSeries.expand_X] at h
  rw [map_zero, map_one]
  linear_combination h

/-- jacobiMoments
      length n -/
theorem jacobiMoments_length (al be : List ℚ) (n : ℕ) :
    (jacobiMoments al be n).length = n :=
  SunyaAxiom.Series.read_length _ n

/-- sfractionMoments
      length n -/
theorem sfractionMoments_length (c : List ℚ) (n : ℕ) :
    (sfractionMoments c n).length = n :=
  SunyaAxiom.Series.read_length _ n

/-- Step 24, every N
      S-fraction, coefficients 1 -> Catalan
      tails C, C², C, ... (C = 1 + x C²) -/
theorem list_step24_sfractionMoments (N : ℕ) :
    sfractionMoments ((List.range N).map fun _ => ((1 : ℕ) : ℚ)) N =
      (List.range N).map fun n => ((catalan n : ℕ) : ℚ) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [sfractionMoments_length]; simp
  · intro m hm
    rw [sfractionMoments_length] at hm
    have hc : ∀ j < N, ((List.range N).map fun _ => ((1 : ℕ) : ℚ)).getD j 0 = 1 := fun j hj => by
      rw [range_map_getD _ _ hj]; simp
    unfold sfractionMoments
    rw [jacobiMoments_coeff _ _ N (fun s => if s = 0 then 1 else 2) (fun _ => 1)
      (fun s => if s = 0 then PowerSeries.map (Nat.castRingHom ℚ) catalanSeries
        else (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) ^ 2) rfl ?_ ?_ ?_ m hm,
      range_map_getD _ _ hm]
    · simp only [↓reduceIte]
      exact catQ_coeff m
    · intro s hs
      rw [range_map_getD _ _ (by omega)]
      rcases s with _ | s
      · simp only [↓reduceIte]
        exact hc 0 (by omega)
      · simp only [Nat.add_one_ne_zero, ↓reduceIte]
        rw [hc _ (by omega), hc _ (by omega)]
        norm_num
    · intro s hs
      rw [range_map_getD _ _ (by omega), hc _ (by omega), hc _ (by omega)]
      norm_num
    · intro s
      have h1 := catalan_first_identity PowerSeries.X _ catQ_eq
      have h2 := catalan_step_identity PowerSeries.X _ catQ_eq
      rcases s with _ | s
      · simp only [zero_add, one_ne_zero, ↓reduceIte, map_one]
        linear_combination h1
      · simp only [Nat.add_one_ne_zero, ↓reduceIte, map_one, map_ofNat]
        linear_combination h2

/-- Step 43, first part, every N
      J-fraction, alphas 0, betas 1 -> aerated Catalan
      tail C(x^2) -/
theorem list_step43_jacobiMoments (N : ℕ) :
    jacobiMoments ((List.range N).map fun _ => (0 : ℚ)) ((List.range N).map fun _ => ((1 : ℕ) : ℚ)) N =
      (List.range N).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0 := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [jacobiMoments_length]; simp
  · intro m hm
    rw [jacobiMoments_length] at hm
    rw [jacobiMoments_coeff _ _ N (fun _ => 0) (fun _ => 1)
      (fun _ => PowerSeries.expand 2 two_ne_zero (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries))
      rfl (fun s hs => by rw [range_map_getD _ _ (by omega)])
      (fun s hs => by rw [range_map_getD _ _ (by omega)]; simp) (fun _ => aer_tail) m hm,
      range_map_getD _ _ hm, PowerSeries.coeff_expand]
    by_cases h : m % 2 = 0
    · rw [ite_eq_left (Nat.dvd_of_mod_eq_zero h), ite_eq_left h, catQ_coeff]
    · rw [ite_eq_right (fun h' => h (Nat.mod_eq_zero_of_dvd h')), ite_eq_right h]

/-- step 42, every N, M ≤ N + 1: J-fraction, alphas 1, betas 1/4 -> C(n + 1)/2^n (tail C(x/2)²)
      poleAtTwo, betas 1/4 -> (m + 1)^2 -/
theorem list_step42_poleAtTwo (N M : ℕ) (hM : M ≤ N + 1) :
    jacobiMoments ((List.range N).map fun _ => ((1 : ℕ) : ℚ)) ((List.range N).map fun _ => (1 / 4 : ℚ)) N =
      (List.range N).map (fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n) ∧
    poleAtTwo ((List.range N).map fun _ => (1 / 4 : ℚ)) M =
      (List.range M).map (fun m => (((m + 1) ^ 2 : ℕ) : ℚ)) := by
  refine ⟨?_, pole_G3 N M hM⟩
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [jacobiMoments_length]; simp
  · intro m hm
    rw [jacobiMoments_length] at hm
    rw [jacobiMoments_coeff _ _ N (fun _ => 1) (fun s => if s = 0 then 1 else 1 / 4)
      (fun _ => PowerSeries.rescale (1 / 2 : ℚ) ((PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) ^ 2))
      rfl (fun s hs => by rw [range_map_getD _ _ (by omega)]; simp)
      (fun s hs => by rw [range_map_getD _ _ (by omega)]; simp) (fun s => by
        simp only [Nat.add_one_ne_zero, ↓reduceIte]
        exact G3_tail) m hm,
      range_map_getD _ _ hm, G3_series_coeff]

/-- step 40, every N, M ≤ N + 1: J-fraction, alphas 1, betas 1/2, 1/4, 1/4, ... -> C(2n, n)/2^n (tails: C(2n, n)/2^n series; C(x/2)²)
      poleAtTwo -> 1, 2, 2, ... -/
theorem list_step40_poleAtTwo (N M : ℕ) (hM : M ≤ N + 1) :
    jacobiMoments ((List.range N).map fun _ => ((1 : ℕ) : ℚ))
        ((List.range N).map fun i => if i = 0 then (1 / 2 : ℚ) else 1 / 4) N =
      (List.range N).map (fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n) ∧
    poleAtTwo ((List.range N).map fun i => if i = 0 then (1 / 2 : ℚ) else 1 / 4) M =
      (List.range M).map (fun m => ((if m = 0 then 1 else 2 : ℕ) : ℚ)) := by
  refine ⟨?_, pole_G1 N M hM⟩
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [jacobiMoments_length]; simp
  · intro m hm
    rw [jacobiMoments_length] at hm
    rw [jacobiMoments_coeff _ _ N (fun _ => 1)
      (fun s => if s = 0 then 1 else if s = 1 then 1 / 2 else 1 / 4)
      (fun s => if s = 0 then
          PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ))
        else PowerSeries.rescale (1 / 2 : ℚ) ((PowerSeries.map (Nat.castRingHom ℚ) catalanSeries) ^ 2))
      rfl (fun s hs => by rw [range_map_getD _ _ (by omega)]; simp)
      (fun s hs => by
        rw [range_map_getD _ _ (by omega)]
        rcases s with _ | s <;> simp) (fun s => by
        rcases s with _ | s
        · simp only [zero_add, one_ne_zero, ↓reduceIte]
          exact G1_tail
        · have e2 : (s + 1 + 1 = 1) = False := eq_false (by omega)
          simp only [Nat.add_one_ne_zero, ↓reduceIte, e2]
          exact G3_tail) m hm,
      range_map_getD _ _ hm]
    simp only [↓reduceIte]
    rw [PowerSeries.coeff_rescale, coeff_mk, one_div, inv_pow, div_eq_inv_mul]

end JacobiPair

/-- zeros, 40 terms
      0 -/
theorem window_zeros :
    zeros = (List.range 40).map fun _ => (0 : ℚ) := by decide +kernel

/-- ones, 40 terms
      1 -/
theorem window_ones :
    ones = (List.range 40).map fun _ => ((1 : ℕ) : ℚ) := window_A000012

/-- Step 24
      S-fraction, coefficients c_a = A000108, 40 terms. -/
theorem step24_sfractionMoments : sfractionMoments c_a 40 = A000108 := by
  rw [show c_a = (List.range 40).map fun _ => ((1 : ℕ) : ℚ) from window_A000012, window_A000108]
  exact list_step24_sfractionMoments 40

/-- Step 40
      J-fraction, alphas 1, betas beta_G1 = G1, 40 terms
      `poleAtTwo` betas = A040000, 20 terms. -/
theorem step40_poleAtTwo :
    jacobiMoments ones beta_G1 40 = G1 /\ poleAtTwo beta_G1 20 = A040000.take 20 := by
  rw [window_ones, show beta_G1 = (List.range 40).map fun i => if i = 0 then (1 / 2 : ℚ) else 1 / 4 by
    decide +kernel, window_G1, window_A040000, ← List.map_take, List.take_range]
  exact list_step40_poleAtTwo 40 20 (by norm_num)

/-- Step 42
      J-fraction, alphas 1, betas beta_G3 = G3, 40 terms
      `poleAtTwo` betas = A000290_1, 20 terms. -/
theorem step42_poleAtTwo :
    jacobiMoments ones beta_G3 40 = G3 /\ poleAtTwo beta_G3 20 = A000290_1.take 20 := by
  rw [window_ones, show beta_G3 = (List.range 40).map fun _ => (1 / 4 : ℚ) by decide +kernel, window_G3,
    window_A000290_1, ← List.map_take, List.take_range]
  exact list_step42_poleAtTwo 40 20 (by norm_num)

/-! ### 8. S-fractions: 3-term family -> tails
      ₂F₀ series T(p, q) = Σ (p)_n (q)_n/n! xⁿ
      steps 25, 26, 27 -/

section SFractions
open PowerSeries

/-- foldr
      same function, each list entry => same fold -/
theorem foldr_congr {α β : Type*} (f g : α → β → β) (b : β) (l : List α)
    (h : ∀ a ∈ l, ∀ x, f a x = g a x) : l.foldr f b = l.foldr g b := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    rw [List.foldr_cons, List.foldr_cons, ih (fun a' ha' => h a' (List.mem_cons_of_mem _ ha')),
      h a List.mem_cons_self]

/-- jpair, K levels
      alphas i < K, betas i + 1 < K alone decide -/
theorem jpair_congr (al be al' be' : List ℚ) (K : ℕ) (ha : ∀ i < K, al.getD i 0 = al'.getD i 0)
    (hb : ∀ i, i + 1 < K → be.getD i 0 = be'.getD i 0) :
    SunyaAxiom.Series.jpair al be K = SunyaAxiom.Series.jpair al' be' K := by
  unfold SunyaAxiom.Series.jpair
  apply foldr_congr
  intro i hi v
  rw [List.mem_range] at hi
  rw [ha i hi]
  rcases i with _ | i
  · rfl
  · simp only [Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
    rw [hb i (by omega)]

/-- 3-term family H, H k (0) = 1: H k = H (k + 1) - c k x H (k + 2) => S k = H (k + 1)/H k: S k (1 - c k x S (k + 1)) = 1 -/
theorem sfraction_tails (H : ℕ → ℚ⟦X⟧) (c : ℕ → ℚ) (hH : ∀ k, constantCoeff (H k) = 1)
    (hrel : ∀ k, H k = H (k + 1) - PowerSeries.C (c k) * PowerSeries.X * H (k + 2)) (k : ℕ) :
    H (k + 1) * (H k)⁻¹ *
      (1 - PowerSeries.C (c k) * PowerSeries.X * (H (k + 1 + 1) * (H (k + 1))⁻¹)) = 1 := by
  have h1 := PowerSeries.mul_inv_cancel (H (k + 1)) (by rw [hH]; exact one_ne_zero)
  have h0 := PowerSeries.inv_mul_cancel (H k) (by rw [hH]; exact one_ne_zero)
  have hr : H k = H (k + 1) - PowerSeries.C (c k) * PowerSeries.X * H (k + 1 + 1) := hrel k
  linear_combination h0 - (H k)⁻¹ * hr -
    (PowerSeries.C (c k) * PowerSeries.X * H (k + 1 + 1) * (H k)⁻¹) * h1

/-- contraction
      S-fraction tails S, coefficients c -> J-fraction tails F 0 = S 0, F s = S (2s - 1) S (2s)
      alpha_0 = c 0, alpha_s = c (2s - 1) + c (2s)
      beta_(s + 1) = c (2s) c (2s + 1) -/
theorem contract (S : ℕ → ℚ⟦X⟧) (c : ℕ → ℚ)
    (hS : ∀ k, S k * (1 - PowerSeries.C (c k) * PowerSeries.X * S (k + 1)) = 1) (s : ℕ) :
    (if s = 0 then S 0 else S (2 * s - 1) * S (2 * s)) *
      (1 - PowerSeries.C (if s = 0 then c 0 else c (2 * s - 1) + c (2 * s)) * PowerSeries.X -
        PowerSeries.C (if s + 1 = 0 then 1 else c (2 * (s + 1) - 2) * c (2 * (s + 1) - 1)) *
          PowerSeries.X ^ 2 *
          (if s + 1 = 0 then S 0 else S (2 * (s + 1) - 1) * S (2 * (s + 1)))) = 1 := by
  rcases s with _ | t
  · have h0 : S 0 * (1 - PowerSeries.C (c 0) * PowerSeries.X * S 1) = 1 := hS 0
    have h1 : S 1 * (1 - PowerSeries.C (c 1) * PowerSeries.X * S 2) = 1 := hS 1
    simp only [↓reduceIte, zero_add, one_ne_zero, show 2 * 1 - 2 = 0 from rfl,
      show 2 * 1 - 1 = 1 from rfl, show 2 * 1 = 2 from rfl, map_mul]
    linear_combination h0 + (PowerSeries.C (c 0) * PowerSeries.X * S 0) * h1
  · have hu : S (2 * t + 1) * (1 - PowerSeries.C (c (2 * t + 1)) * PowerSeries.X * S (2 * t + 2)) = 1 :=
      hS (2 * t + 1)
    have hv : S (2 * t + 2) * (1 - PowerSeries.C (c (2 * t + 2)) * PowerSeries.X * S (2 * t + 3)) = 1 :=
      hS (2 * t + 2)
    have hw : S (2 * t + 3) * (1 - PowerSeries.C (c (2 * t + 3)) * PowerSeries.X * S (2 * t + 4)) = 1 :=
      hS (2 * t + 3)
    simp only [Nat.add_one_ne_zero, ↓reduceIte]
    rw [show 2 * (t + 1) - 1 = 2 * t + 1 by omega, show 2 * (t + 1) = 2 * t + 2 by omega,
      show 2 * (t + 1 + 1) - 2 = 2 * t + 2 by omega, show 2 * (t + 1 + 1) - 1 = 2 * t + 3 by omega,
      show 2 * (t + 1 + 1) = 2 * t + 4 by omega, map_add, map_mul]
    linear_combination hu + S (2 * t + 1) * hv +
      (PowerSeries.C (c (2 * t + 2)) * PowerSeries.X * S (2 * t + 1) * S (2 * t + 2)) * hw

/-- S-fraction moments, every n
      3-term family H, H k = H (k + 1) - c k x H (k + 2) => entry m = coefficient m, H 1
      every m < n -/
theorem sfractionMoments_coeff (cl : List ℚ) (n : ℕ) (c : ℕ → ℚ) (H : ℕ → ℚ⟦X⟧)
    (hcl : ∀ k < n, cl.getD k 0 = c k) (hH : ∀ k, constantCoeff (H k) = 1) (hH0 : H 0 = 1)
    (hrel : ∀ k, H k = H (k + 1) - PowerSeries.C (c k) * PowerSeries.X * H (k + 2)) :
    ∀ m < n, (sfractionMoments cl n).getD m 0 = coeff m (H 1) := by
  intro m hm
  unfold sfractionMoments
  rw [jacobiMoments_coeff _ _ n (fun s => if s = 0 then c 0 else c (2 * s - 1) + c (2 * s))
    (fun t => if t = 0 then 1 else c (2 * t - 2) * c (2 * t - 1))
    (fun s => if s = 0 then (fun k => H (k + 1) * (H k)⁻¹) 0 else
      (fun k => H (k + 1) * (H k)⁻¹) (2 * s - 1) * (fun k => H (k + 1) * (H k)⁻¹) (2 * s))
    rfl ?_ ?_ (contract (fun k => H (k + 1) * (H k)⁻¹) c (sfraction_tails H c hH hrel)) m hm]
  · simp only [↓reduceIte, zero_add]
    rw [hH0, powerSeries_inv_one, mul_one]
  · intro s hs
    rw [range_map_getD _ _ (by omega)]
    rcases s with _ | s
    · simp only [↓reduceIte]
      exact hcl 0 (by omega)
    · simp only [Nat.add_one_ne_zero, ↓reduceIte]
      rw [hcl _ (by omega), hcl _ (by omega)]
  · intro s hs
    rw [range_map_getD _ _ (by omega), hcl _ (by omega), hcl _ (by omega)]
    simp only [Nat.add_one_ne_zero, ↓reduceIte]
    rw [show 2 * (s + 1) - 2 = 2 * s by omega, show 2 * (s + 1) - 1 = 2 * s + 1 by omega]

/-- ₂F₀ relation
      T(p, q) = T(p, q + 1) - p x T(p + 1, q + 1)
      T(p, q) = Σ (p)_n (q)_n/n! xⁿ -/
theorem T_rel (p q : ℚ) :
    (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval p * (ascPochhammer ℚ n).eval q /
        (n.factorial : ℚ)) =
      (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval p * (ascPochhammer ℚ n).eval (q + 1) /
        (n.factorial : ℚ)) -
      PowerSeries.C p * PowerSeries.X * (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval (p + 1) *
        (ascPochhammer ℚ n).eval (q + 1) / (n.factorial : ℚ)) := by
  ext n
  rw [map_sub, coeff_mk, coeff_mk, mul_assoc, coeff_C_mul]
  rcases n with _ | k
  · simp
  · rw [coeff_succ_X_mul, coeff_mk]
    have e1 : ∀ x : ℚ, (ascPochhammer ℚ (k + 1)).eval x = x * (ascPochhammer ℚ k).eval (x + 1) := by
      intro x
      rw [ascPochhammer_succ_left, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_comp,
        Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_one]
    have hk : (k.factorial : ℚ) ≠ 0 := by positivity
    rw [e1 p, e1 q, ascPochhammer_succ_eval k (q + 1), Nat.factorial_succ]
    push_cast
    field_simp
    ring

/-- rescale l, constant
      C r -> C r -/
theorem rescale_C (l r : ℚ) :
    PowerSeries.rescale l (PowerSeries.C r) = PowerSeries.C r := by
  ext n
  rw [PowerSeries.coeff_rescale, PowerSeries.coeff_C]
  split_ifs with h
  · subst h; simp
  · simp

/-- ₂F₀, l x
      T(p, q)(l x) = T(p, q + 1)(l x) - l p x T(p + 1, q + 1)(l x), second relation l q -/
theorem T_rel_scaled (l p q : ℚ) :
    PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval p *
        (ascPochhammer ℚ n).eval q / (n.factorial : ℚ)) =
      PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval p *
        (ascPochhammer ℚ n).eval (q + 1) / (n.factorial : ℚ)) -
      PowerSeries.C (l * p) * PowerSeries.X * PowerSeries.rescale l (PowerSeries.mk fun n =>
        (ascPochhammer ℚ n).eval (p + 1) * (ascPochhammer ℚ n).eval (q + 1) / (n.factorial : ℚ)) ∧
    PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval p *
        (ascPochhammer ℚ n).eval q / (n.factorial : ℚ)) =
      PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval (p + 1) *
        (ascPochhammer ℚ n).eval q / (n.factorial : ℚ)) -
      PowerSeries.C (l * q) * PowerSeries.X * PowerSeries.rescale l (PowerSeries.mk fun n =>
        (ascPochhammer ℚ n).eval (p + 1) * (ascPochhammer ℚ n).eval (q + 1) / (n.factorial : ℚ)) := by
  have T_rel' : (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval p * (ascPochhammer ℚ n).eval q /
        (n.factorial : ℚ)) =
      (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval (p + 1) * (ascPochhammer ℚ n).eval q /
        (n.factorial : ℚ)) -
      PowerSeries.C q * PowerSeries.X * (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval (p + 1) *
        (ascPochhammer ℚ n).eval (q + 1) / (n.factorial : ℚ)) := by
    have hs : ∀ x y : ℚ, (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval x * (ascPochhammer ℚ n).eval y /
        (n.factorial : ℚ)) = PowerSeries.mk fun n => (ascPochhammer ℚ n).eval y *
          (ascPochhammer ℚ n).eval x / (n.factorial : ℚ) := fun x y => by
      ext n
      rw [coeff_mk, coeff_mk, mul_comm ((ascPochhammer ℚ n).eval x)]
    have h := T_rel q p
    rw [hs q p, hs q (p + 1), hs (q + 1) (p + 1)] at h
    exact h
  constructor
  · rw [T_rel p q, map_sub, map_mul, map_mul, PowerSeries.rescale_X, rescale_C, map_mul]
    ring
  · rw [T_rel', map_sub, map_mul, map_mul, PowerSeries.rescale_X, rescale_C, map_mul]
    ring

/-- ₂F₀ family, scale l, shift p0
      H k = T(⌊k/2⌋ + p0, ⌊(k + 1)/2⌋)(l x)
      c k = l (⌊k/2⌋ + p0) | l ⌊(k + 1)/2⌋ -/
theorem T_family (l p0 : ℚ) (k : ℕ) :
    PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval (((k / 2 : ℕ) : ℚ) + p0) *
        (ascPochhammer ℚ n).eval (((k + 1) / 2 : ℕ) : ℚ) / (n.factorial : ℚ)) =
      PowerSeries.rescale l (PowerSeries.mk fun n =>
        (ascPochhammer ℚ n).eval ((((k + 1) / 2 : ℕ) : ℚ) + p0) *
          (ascPochhammer ℚ n).eval (((k + 1 + 1) / 2 : ℕ) : ℚ) / (n.factorial : ℚ)) -
      PowerSeries.C (l * (if k % 2 = 0 then ((k / 2 : ℕ) : ℚ) + p0 else (((k + 1) / 2 : ℕ) : ℚ))) *
        PowerSeries.X * PowerSeries.rescale l (PowerSeries.mk fun n =>
          (ascPochhammer ℚ n).eval ((((k + 2) / 2 : ℕ) : ℚ) + p0) *
            (ascPochhammer ℚ n).eval (((k + 2 + 1) / 2 : ℕ) : ℚ) / (n.factorial : ℚ)) := by
  obtain ⟨j, rfl | rfl⟩ := Nat.even_or_odd' k
  · have e1 : 2 * j / 2 = j := by omega
    have e2 : (2 * j + 1) / 2 = j := by omega
    have e3 : (2 * j + 1 + 1) / 2 = j + 1 := by omega
    have e5 : (2 * j + 2 + 1) / 2 = j + 1 := by omega
    have e6 : 2 * j % 2 = 0 := by omega
    simp only [e1, e2, e3, e5, e6, ↓reduceIte]
    have h := (T_rel_scaled l ((j : ℚ) + p0) (j : ℚ)).1
    push_cast
    rwa [show (j : ℚ) + 1 + p0 = (j : ℚ) + p0 + 1 by ring]
  · have e1 : (2 * j + 1) / 2 = j := by omega
    have e2 : (2 * j + 1 + 1) / 2 = j + 1 := by omega
    have e3 : (2 * j + 1 + 1 + 1) / 2 = j + 1 := by omega
    have e5 : (2 * j + 1 + 2 + 1) / 2 = j + 2 := by omega
    have e6 : (2 * j + 1) % 2 = 1 := by omega
    simp only [e1, e2, e3, e5, e6, one_ne_zero, ↓reduceIte]
    have h := (T_rel_scaled l ((j : ℚ) + p0) ((j : ℚ) + 1)).2
    push_cast
    rwa [show (j : ℚ) + 1 + p0 = (j : ℚ) + p0 + 1 by ring, show (j : ℚ) + 2 = (j : ℚ) + 1 + 1 by ring]

/-- ₂F₀ family
      constant coefficient 1 -/
theorem T_const (l p q : ℚ) :
    constantCoeff (PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval p *
      (ascPochhammer ℚ n).eval q / (n.factorial : ℚ))) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_rescale, coeff_mk]
  simp

/-- ₂F₀, q = 0: T(p, 0) = 1 -/
theorem T_zero (l p : ℚ) :
    PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval p *
      (ascPochhammer ℚ n).eval ((0 : ℕ) : ℚ) / (n.factorial : ℚ)) = 1 := by
  ext n
  rw [PowerSeries.coeff_rescale, coeff_mk, coeff_one]
  rcases n with _ | k
  · simp
  · simp

/-- 2^n (1/2)_n = (2n - 1)!! (partial products, odd numbers: `all_step22_partialProducts`) -/
theorem half_pochhammer (n : ℕ) :
    (2 : ℚ) ^ n * (ascPochhammer ℚ n).eval (1 / 2 : ℚ) = ((Nat.doubleFactorial (2 * n - 1) : ℕ) : ℚ) := by
  rw [← all_step22_partialProducts n]
  induction n with
  | zero => simp
  | succ k ih =>
    rw [ascPochhammer_succ_eval, Finset.prod_range_succ, pow_succ, Nat.cast_mul, ← ih]
    push_cast
    ring

/-- Step 26, every N
      S-fraction, coefficients ⌊k/2⌋ + 1 -> n! (₂F₀ family, p0 = 1, l = 1) -/
theorem list_step26_sfractionMoments (N : ℕ) :
    sfractionMoments ((List.range N).map fun k => ((k / 2 + 1 : ℕ) : ℚ)) N =
      (List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [sfractionMoments_length]; simp
  · intro m hm
    rw [sfractionMoments_length] at hm
    rw [sfractionMoments_coeff _ N
      (fun k => 1 * (if k % 2 = 0 then ((k / 2 : ℕ) : ℚ) + 1 else (((k + 1) / 2 : ℕ) : ℚ)))
      (fun k => PowerSeries.rescale 1 (PowerSeries.mk fun n =>
        (ascPochhammer ℚ n).eval (((k / 2 : ℕ) : ℚ) + 1) *
          (ascPochhammer ℚ n).eval (((k + 1) / 2 : ℕ) : ℚ) / (n.factorial : ℚ)))
      (fun k hk => by
        rw [range_map_getD _ _ hk]
        split_ifs with h
        · push_cast; ring
        · rw [show (k + 1) / 2 = k / 2 + 1 by omega]; push_cast; ring)
      (fun k => T_const _ _ _) (by simpa using T_zero 1 1)
      (fun k => T_family 1 1 k) m hm, range_map_getD _ _ hm]
    rw [PowerSeries.coeff_rescale, one_pow, one_mul, coeff_mk]
    simp only [show (1 : ℕ) / 2 = 0 from rfl, show (1 + 1) / 2 = 1 from rfl]
    push_cast
    rw [zero_add, ascPochhammer_eval_one]
    have hm' : ((Nat.factorial m : ℕ) : ℚ) ≠ 0 := by positivity
    field_simp

/-- Step 25, every N
      S-fraction, coefficients k + 1 -> (2n - 1)!! (₂F₀ family, p0 = 1/2, l = 2) -/
theorem list_step25_sfractionMoments (N : ℕ) :
    sfractionMoments ((List.range N).map fun k => ((k + 1 : ℕ) : ℚ)) N =
      (List.range N).map fun n => ((Nat.doubleFactorial (2 * n - 1) : ℕ) : ℚ) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [sfractionMoments_length]; simp
  · intro m hm
    rw [sfractionMoments_length] at hm
    rw [sfractionMoments_coeff _ N
      (fun k => 2 * (if k % 2 = 0 then ((k / 2 : ℕ) : ℚ) + 1 / 2 else (((k + 1) / 2 : ℕ) : ℚ)))
      (fun k => PowerSeries.rescale 2 (PowerSeries.mk fun n =>
        (ascPochhammer ℚ n).eval (((k / 2 : ℕ) : ℚ) + 1 / 2) *
          (ascPochhammer ℚ n).eval (((k + 1) / 2 : ℕ) : ℚ) / (n.factorial : ℚ)))
      (fun k hk => by
        rw [range_map_getD _ _ hk]
        split_ifs with h
        · have e : ((k / 2 : ℕ) : ℚ) * 2 = (k : ℚ) := by
            exact_mod_cast Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero h)
          push_cast; linarith
        · have e : (((k + 1) / 2 : ℕ) : ℚ) * 2 = (k : ℚ) + 1 := by
            exact_mod_cast Nat.div_mul_cancel (show 2 ∣ k + 1 by omega)
          push_cast; linarith)
      (fun k => T_const _ _ _) (by simpa using T_zero 2 (1 / 2))
      (fun k => T_family 2 (1 / 2) k) m hm, range_map_getD _ _ hm]
    rw [PowerSeries.coeff_rescale, coeff_mk]
    simp only [show (1 : ℕ) / 2 = 0 from rfl, show (1 + 1) / 2 = 1 from rfl]
    push_cast
    rw [zero_add, ascPochhammer_eval_one, ← half_pochhammer m]
    have hm' : ((Nat.factorial m : ℕ) : ℚ) ≠ 0 := by positivity
    field_simp

/-- Step 27, first part, every N
      J-fraction, alphas 2k + 1, betas (k + 1)^2 -> n! (contracted step 26) -/
theorem list_step27_jacobiMoments (N : ℕ) :
    jacobiMoments ((List.range N).map fun k => ((2 * k + 1 : ℕ) : ℚ))
        ((List.range N).map fun k => (((k + 1) ^ 2 : ℕ) : ℚ)) N =
      (List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ) := by
  rw [← list_step26_sfractionMoments N]
  unfold sfractionMoments jacobiMoments SunyaAxiom.Series.jacobiMoments
  congr 1
  apply jpair_congr
  · intro i hi
    rw [range_map_getD _ _ (by omega), range_map_getD _ _ (by omega)]
    rcases i with _ | i
    · simp only [↓reduceIte]
      rw [range_map_getD _ _ (by omega)]
    · simp only [Nat.add_one_ne_zero, ↓reduceIte]
      rw [range_map_getD _ _ (by omega), range_map_getD _ _ (by omega),
        show (2 * (i + 1) - 1) / 2 = i by omega, show 2 * (i + 1) / 2 = i + 1 by omega]
      push_cast
      ring
  · intro i hi
    rw [range_map_getD _ _ (by omega), range_map_getD _ _ (by omega),
      range_map_getD _ _ (by omega), range_map_getD _ _ (by omega),
      show 2 * i / 2 = i by omega, show (2 * i + 1) / 2 = i by omega]
    push_cast
    ring

/-- (n + 1)!, every N: S-fraction, coefficients ⌊k/2⌋ + 2 (k even), ⌊(k + 1)/2⌋ (k odd) -> (n + 1)!
      ₂F₀ family, p0 = 2, l = 1 -/
theorem list_factorialSucc_sfractionMoments (N : ℕ) :
    sfractionMoments ((List.range N).map fun k => if k % 2 = 0 then ((k / 2 + 2 : ℕ) : ℚ) else
      (((k + 1) / 2 : ℕ) : ℚ)) N = (List.range N).map fun n => (((n + 1).factorial : ℕ) : ℚ) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [sfractionMoments_length]; simp
  · intro m hm
    rw [sfractionMoments_length] at hm
    rw [sfractionMoments_coeff _ N
      (fun k => 1 * (if k % 2 = 0 then ((k / 2 : ℕ) : ℚ) + 2 else (((k + 1) / 2 : ℕ) : ℚ)))
      (fun k => PowerSeries.rescale 1 (PowerSeries.mk fun n =>
        (ascPochhammer ℚ n).eval (((k / 2 : ℕ) : ℚ) + 2) *
          (ascPochhammer ℚ n).eval (((k + 1) / 2 : ℕ) : ℚ) / (n.factorial : ℚ)))
      (fun k hk => by
        rw [range_map_getD _ _ hk]
        split_ifs <;> push_cast <;> ring)
      (fun k => T_const _ _ _) (by simpa using T_zero 1 2)
      (fun k => T_family 1 2 k) m hm, range_map_getD _ _ hm]
    have hP2 : (ascPochhammer ℚ m).eval 2 = ((m + 1).factorial : ℚ) := by
      have h := factorial_mul_ascPochhammer ℚ 1 m
      simp only [Nat.factorial_one, Nat.cast_one, one_mul, one_add_one_eq_two] at h
      rw [h, add_comm 1 m]
    rw [PowerSeries.coeff_rescale, one_pow, one_mul, coeff_mk]
    simp only [show (1 : ℕ) / 2 = 0 from rfl, show (1 + 1) / 2 = 1 from rfl]
    push_cast
    rw [zero_add, ascPochhammer_eval_one, hP2]
    have hm' : ((Nat.factorial m : ℕ) : ℚ) ≠ 0 := by positivity
    field_simp

end SFractions

/-- Step 25
      S-fraction, coefficients c_t = A001147, 40 terms. -/
theorem step25_sfractionMoments : sfractionMoments c_t 40 = A001147 := by
  rw [show c_t = (List.range 40).map fun k => ((k + 1 : ℕ) : ℚ) from window_A000027, window_A001147]
  exact list_step25_sfractionMoments 40

/-- Step 26
      S-fraction, coefficients c_tt = A000142, 40 terms. -/
theorem step26_sfractionMoments : sfractionMoments c_tt 40 = A000142 := by
  rw [show c_tt = (List.range 40).map fun k => ((k / 2 + 1 : ℕ) : ℚ) from window_A008619, window_A000142]
  exact list_step26_sfractionMoments 40

/-! ### 9. Chain, Axiom Ś's unit, every length N: unit = `SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N`
      hub's chain objects: N = 40 -/

/-- Axiom Ś's unit, N ≥ 1 terms: [n = 0] -/
theorem unit_list_every (N : ℕ) (hN : 1 ≤ N) :
    SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N =
      (List.range N).map fun n => ((if n = 0 then 1 else 0 : ℕ) : ℚ) := by
  rw [SunyaAxiom.Series.unit_terms_every N hN]
  obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
  rw [List.range_succ_eq_map, List.map_cons, List.map_map]
  congr 1
  apply List.ext_getElem (by simp)
  intro i h₁ h₂
  simp

/-- chain, step 01, every N ≥ 1: binomial transform, unit -> 1 -/
theorem unit_chain_step01 (N : ℕ) (hN : 1 ≤ N) :
    binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N) =
      (List.range N).map fun _ => ((1 : ℕ) : ℚ) := by
  rw [unit_list_every N hN]; exact list_step01_binomialTransform N

/-- chain, step 02, every N ≥ 1: -> n + 1 -/
theorem unit_chain_step02 (N : ℕ) (hN : 1 ≤ N) :
    partialSums (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) =
      (List.range N).map fun n => ((n + 1 : ℕ) : ℚ) := by
  rw [unit_chain_step01 N hN]; exact list_step02_partialSums N

/-- chain, step 20, every N ≥ 1: -> n! -/
theorem unit_chain_step20 (N : ℕ) (hN : 1 ≤ N) :
    partialProducts (partialSums (binomialTransform
        (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N))) =
      (List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ) := by
  rw [unit_chain_step02 N hN]; exact list_step20_partialProducts N

/-- chain, step 35, every N ≥ 1: -> 1, 2, 2, ... -/
theorem unit_chain_step35 (N : ℕ) (hN : 1 ≤ N) :
    adjacentSums (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) =
      (List.range N).map fun n => ((if n = 0 then 1 else 2 : ℕ) : ℚ) := by
  rw [unit_chain_step01 N hN]; exact list_step35_adjacentSums N

/-- chain, step 36, every N ≥ 1: -> 2n + 1 -/
theorem unit_chain_step36 (N : ℕ) (hN : 1 ≤ N) :
    partialSums (adjacentSums (binomialTransform
        (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N))) =
      (List.range N).map fun n => ((2 * n + 1 : ℕ) : ℚ) := by
  rw [unit_chain_step35 N hN]; exact list_step36_partialSums N

/-- chain, step 37, every N ≥ 1: -> (n + 1)^2 -/
theorem unit_chain_step37 (N : ℕ) (hN : 1 ≤ N) :
    partialSums (partialSums (adjacentSums (binomialTransform
        (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)))) =
      (List.range N).map fun n => (((n + 1) ^ 2 : ℕ) : ℚ) := by
  rw [unit_chain_step36 N hN]; exact list_step37_partialSums N

/-- chain, step 04, every N ≥ 1: p(n) -> σ(n + 1), N - 1 terms -/
theorem unit_chain_step04 (N : ℕ) (hN : 1 ≤ N) :
    logDerivative (eulerTransform (partialSums (binomialTransform
        (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)))) =
      (List.range (N - 1)).map fun n => ((ArithmeticFunction.sigma 1 (n + 1) : ℕ) : ℚ) := by
  rw [unit_chain_step02 N hN, list_step03_eulerTransform N hN]; exact list_step04_logDerivative N

/-- Binomial rows
      r iterations, [1] -> row r: C(r, k), k ≤ r -/
theorem iterate_rows (r : ℕ) :
    (fun row => polyAdd (0 :: row) row)^[r] [1] =
      (List.range (r + 1)).map fun k => ((Nat.choose r k : ℕ) : ℚ) := by
  induction r with
  | zero => simp
  | succ r ih => rw [Function.iterate_succ_apply', ih, pascal_row_step]

/-- chain, Meru ॐ.1,0|2,3,5, every N ≥ 1: binomial rows, unit's first term -> N rows = C(r, k) -/
theorem unit_chain_meru (N : ℕ) (hN : 1 ≤ N) :
    (List.iterate (fun r => polyAdd (0 :: r) r)
        ((SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N).take 1) N).flatten =
      (List.range N).flatMap fun r => (List.range (r + 1)).map fun k => ((Nat.choose r k : ℕ) : ℚ) := by
  have h1 : (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N).take 1 = [1] := by
    rw [SunyaAxiom.Series.unit_terms_every N hN]; rfl
  have h2 : List.iterate (fun r => polyAdd (0 :: r) r) [1] N =
      (List.range N).map fun r => (List.range (r + 1)).map fun k => ((Nat.choose r k : ℕ) : ℚ) := by
    apply List.ext_getElem (by simp)
    intro i h₁ h₂
    rw [List.getElem_iterate, List.getElem_map, List.getElem_range, iterate_rows]
  rw [h1, h2]
  rfl

/-- chain, step 18, every N ≥ 1: unit's Meru, 2N rows -> C(2n, n) -/
theorem unit_chain_step18 (N : ℕ) (hN : 1 ≤ N) :
    centralDiagonal (List.iterate (fun r => polyAdd (0 :: r) r)
        ((SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) (2 * N)).take 1) (2 * N)).flatten N =
      (List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) := by
  rw [unit_chain_meru (2 * N) (by omega)]; exact list_step18_centralDiagonal N

/-- chain, step 39, every N ≥ 1: -> C(2n, n)/2^n -/
theorem unit_chain_step39 (N : ℕ) (hN : 1 ≤ N) :
    divideByTwoPow (centralDiagonal (List.iterate (fun r => polyAdd (0 :: r) r)
        ((SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) (2 * N)).take 1) (2 * N)).flatten N) =
      (List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n := by
  rw [unit_chain_step18 N hN]; exact list_step39_divideByTwoPow N

/-- chain, step 24, every N ≥ 1: S-fraction, coefficients unit's 1 -> Catalan -/
theorem unit_chain_step24 (N : ℕ) (hN : 1 ≤ N) :
    sfractionMoments (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N =
      (List.range N).map fun n => ((catalan n : ℕ) : ℚ) := by
  rw [unit_chain_step01 N hN]; exact list_step24_sfractionMoments N

/-- chain, step 43, first part, every N ≥ 1: J-fraction, alphas 0, betas unit's 1 -> aerated Catalan -/
theorem unit_chain_step43 (N : ℕ) (hN : 1 ≤ N) :
    jacobiMoments ((List.range N).map fun _ => (0 : ℚ))
        (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N =
      (List.range N).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0 := by
  rw [unit_chain_step01 N hN]; exact list_step43_jacobiMoments N

section InwardFold
open PowerSeries

/-- A ≡ B mod X^N, constant coefficients ≠ 0 => A⁻¹ ≡ B⁻¹ mod X^N -/
theorem inv_congr (A B : ℚ⟦X⟧) (N : ℕ) (hA : constantCoeff A ≠ 0) (hB : constantCoeff B ≠ 0)
    (h : ∀ m < N, coeff m A = coeff m B) : ∀ m < N, coeff m A⁻¹ = coeff m B⁻¹ := by
  have hd : X ^ N ∣ B - A := by
    rw [PowerSeries.X_pow_dvd_iff]
    intro m hm
    rw [map_sub, h m hm, sub_self]
  have h1 := PowerSeries.inv_mul_cancel A hA
  have h2 := PowerSeries.mul_inv_cancel B hB
  have e : A⁻¹ - B⁻¹ = A⁻¹ * (B - A) * B⁻¹ := by linear_combination B⁻¹ * h1 - A⁻¹ * h2
  have hd2 : X ^ N ∣ A⁻¹ - B⁻¹ := by
    rw [e]; exact Dvd.dvd.mul_right (Dvd.dvd.mul_left hd _) _
  intro m hm
  have := (PowerSeries.X_pow_dvd_iff.mp hd2) m hm
  rwa [map_sub, sub_eq_zero] at this

/-- chain, inward fold ॐ.0,1,0, every N ≥ 1: crease (1, 0, -unit), N terms = 1/(1 - x^2): [n even] -/
theorem unit_chain_inward (N : ℕ) (hN : 1 ≤ N) :
    crease ((1 :: 0 :: (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N).map
        (fun c => -c)).take N) =
      (List.range N).map fun n => if n % 2 = 0 then (1 : ℚ) else 0 := by
  rw [SunyaAxiom.Series.unit_terms_every N hN]
  set u := (1 :: 0 :: (1 :: List.replicate (N - 1) (0 : ℚ)).map (fun c => -c)).take N with hu
  have hlen : u.length = N := by simp [hu]; omega
  have hhead : u.headD 0 ≠ 0 := by
    obtain ⟨M, rfl⟩ : ∃ M, N = M + 1 := ⟨N - 1, by omega⟩
    simp [hu]
  have hcoeff : ∀ m < N, coeff m (SunyaAxiom.Series.toPS u) = coeff m (1 - X ^ 2 : ℚ⟦X⟧) := by
    intro m hm
    rw [SunyaAxiom.Series.toPS_coeff, hu, take_getD _ hm]
    rcases m with _ | _ | _ | m
    · simp
    · simp
    · simp
    · simp [coeff_X_pow]
  have hU : constantCoeff (SunyaAxiom.Series.toPS u) ≠ 0 := by
    rw [SunyaAxiom.Series.toPS_constantCoeff]; exact hhead
  have hinv := inv_congr _ _ N hU (const_one_sub_ne 2 two_pos) hcoeff
  apply SunyaAxiom.Series.eq_of_getD _ _
  · show (SunyaAxiom.Series.crease u).length = _
    rw [SunyaAxiom.Series.crease_length, hlen]; simp
  · intro n hn
    have hn' : n < N := by
      have : (SunyaAxiom.Series.crease u).length = N := by rw [SunyaAxiom.Series.crease_length, hlen]
      exact this ▸ hn
    show (SunyaAxiom.Series.crease u).getD n 0 = _
    rw [SunyaAxiom.Series.crease_coeff u hhead n (by rw [hlen]; exact hn'), hinv n hn',
      geom_inv_mk 2 two_pos, coeff_mk, range_map_getD _ _ hn']
    by_cases h : n % 2 = 0
    · rw [ite_eq_left (Nat.dvd_of_mod_eq_zero h), ite_eq_left h]
    · rw [ite_eq_right (fun h' => h (Nat.mod_eq_zero_of_dvd h')), ite_eq_right h]

/-- chain, odd parts ॐ.0,1,0.1,0|2,4,5, every N ≥ 1: Euler product, b = inward fold -> odd-parts count -/
theorem unit_chain_A000009 (N : ℕ) (hN : 1 ≤ N) :
    eulerTransform ((List.range N).map fun n => ((n + 1 : ℕ) : ℚ) *
        (crease ((1 :: 0 :: (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N).map
          (fun c => -c)).take N)).getD n 0) =
      (List.range N).map fun n => ((Nat.Partition.odds n).card : ℚ) := by
  have e : ((List.range N).map fun n => ((n + 1 : ℕ) : ℚ) *
        (crease ((1 :: 0 :: (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N).map
          (fun c => -c)).take N)).getD n 0) =
      (List.range N).map fun n => ((if (n + 1) % 2 = 1 then ((n + 1 : ℕ) : ℤ) else 0 : ℤ) : ℚ) := by
    rw [unit_chain_inward N hN]
    refine List.map_congr_left fun n hn => ?_
    rw [range_map_getD _ _ (List.mem_range.mp hn)]
    by_cases h : n % 2 = 0
    · rw [ite_eq_left h, ite_eq_left (by omega)]
      push_cast; ring
    · rw [ite_eq_right h, ite_eq_right (by omega)]
      simp
  rw [e]; exact list_step13_eulerTransform N hN

/-- chain, step 14, every N ≥ 1: odd-parts count -> σ_odd(n + 1), N - 1 terms -/
theorem unit_chain_step14 (N : ℕ) (hN : 1 ≤ N) :
    logDerivative (eulerTransform ((List.range N).map fun n => ((n + 1 : ℕ) : ℚ) *
        (crease ((1 :: 0 :: (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N).map
          (fun c => -c)).take N)).getD n 0)) =
      (List.range (N - 1)).map fun n =>
        ((((n + 1).divisors.filter (fun d => d % 2 = 1)).sum (fun d => (d : ℤ)) : ℤ) : ℚ) := by
  rw [unit_chain_A000009 N hN]; exact list_step14_logDerivative N

/-- chain, step 15, every N ≥ 1: σ_odd(n + 1) -> oddM, N - 1 terms -/
theorem unit_chain_step15 (N : ℕ) (hN : 1 ≤ N) :
    moebiusInversion (logDerivative (eulerTransform ((List.range N).map fun n => ((n + 1 : ℕ) : ℚ) *
        (crease ((1 :: 0 :: (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N).map
          (fun c => -c)).take N)).getD n 0))) =
      (List.range (N - 1)).map fun n =>
        ((if (n + 1) % 2 = 1 then ((n + 1 : ℕ) : ℤ) else 0 : ℤ) : ℚ) := by
  rw [unit_chain_step14 N hN]; exact list_step15_moebiusInversion (N - 1)

end InwardFold

/-! ### 10. Division's letters (`jacobiCoefficients`): tails F s -> alphas, betas; steps 21, 23 -/

section Letters
open PowerSeries

/-- foldl, index ignored
      iterate, list length -/
theorem foldl_iter {α β : Type*} (g : β → β) (s : β) (l : List α) :
    l.foldl (fun st _ => g st) s = g^[l.length] s := by
  induction l generalizing s with
  | nil => rfl
  | cons x l ih => rw [List.foldl_cons, ih, List.length_cons, Function.iterate_succ_apply]

/-- iterate
      D steps S d -> S (d + 1), last step -> fin, fin fixed => L ≥ D + 1 steps: S 0 -> fin -/
theorem iter_eq {β : Type*} (G : β → β) (S : ℕ → β) (fin : β) (D L : ℕ) (hL : D + 1 ≤ L)
    (hstep : ∀ d < D, G (S d) = S (d + 1)) (hlast : G (S D) = fin) (hfix : G fin = fin) :
    G^[L] (S 0) = fin := by
  have h1 : ∀ d ≤ D, G^[d] (S 0) = S d := by
    intro d hd
    induction d with
    | zero => rfl
    | succ d ih => rw [Function.iterate_succ_apply', ih (by omega), hstep d (by omega)]
  have h2 : ∀ r, G^[r] fin = fin := by
    intro r
    induction r with
    | zero => rfl
    | succ r ih => rw [Function.iterate_succ_apply', ih, hfix]
  rw [show L = (L - D - 1) + (D + 1) by omega, Function.iterate_add_apply, Function.iterate_succ_apply',
    h1 D le_rfl, hlast, h2]

/-- iterate, start state named
      S 0 = init => L ≥ D + 1 steps: init -> fin -/
theorem iter_eq' {β : Type*} (G : β → β) (S : ℕ → β) (fin init : β) (D L : ℕ) (hL : D + 1 ≤ L)
    (h0 : S 0 = init) (hstep : ∀ d < D, G (S d) = S (d + 1)) (hlast : G (S D) = fin)
    (hfix : G fin = fin) : G^[L] init = fin := by
  rw [← h0]
  exact iter_eq G S fin D L hL hstep hlast hfix

/-- drop k
      entry n = entry k + n -/
theorem drop_getD (l : List ℚ) (k n : ℕ) :
    (l.drop k).getD n 0 = l.getD (k + n) 0 := by
  simp [List.getD_eq_getElem?_getD, List.getElem?_drop]

/-- 1 - α x - β x^2 G
      coefficients 1, -α, -β G_n (n + 2) -/
theorem coeff_tailinv (α β : ℚ) (G : ℚ⟦X⟧) :
    coeff 0 (1 - PowerSeries.C α * PowerSeries.X - PowerSeries.C β * PowerSeries.X ^ 2 * G) = 1 ∧
    coeff 1 (1 - PowerSeries.C α * PowerSeries.X - PowerSeries.C β * PowerSeries.X ^ 2 * G) = -α ∧
    ∀ n, coeff (n + 2) (1 - PowerSeries.C α * PowerSeries.X - PowerSeries.C β * PowerSeries.X ^ 2 * G) =
      -β * coeff n G := by
  refine ⟨?_, ?_, fun n => ?_⟩
  · simp [mul_assoc]
  · simp [mul_assoc, coeff_C_mul, coeff_X_pow_mul']
  · simp [mul_assoc, coeff_X_pow_mul']

/-- crease, tail F d's first M coefficients
      entries = 1/F d = 1 - a(d) x - b(d + 1) x^2 F(d + 1) -/
theorem crease_tail (a b : ℕ → ℚ) (F : ℕ → ℚ⟦X⟧)
    (hF : ∀ s, F s * (1 - PowerSeries.C (a s) * PowerSeries.X -
      PowerSeries.C (b (s + 1)) * PowerSeries.X ^ 2 * F (s + 1)) = 1)
    (hF0 : ∀ s, constantCoeff (F s) = 1) (d M : ℕ) (hM : 1 ≤ M) :
    ∀ n < M, (crease ((List.range M).map fun i => coeff i (F d))).getD n 0 =
      coeff n (1 - PowerSeries.C (a d) * PowerSeries.X -
        PowerSeries.C (b (d + 1)) * PowerSeries.X ^ 2 * F (d + 1)) := by
  intro n hn
  have hg0 : ((List.range M).map fun i => coeff i (F d)).headD 0 ≠ 0 := by
    rw [← SunyaAxiom.Series.getD_zero_headD, range_map_getD _ _ (by omega),
      coeff_zero_eq_constantCoeff_apply, hF0]
    exact one_ne_zero
  have hinv : (F d)⁻¹ = 1 - PowerSeries.C (a d) * PowerSeries.X -
      PowerSeries.C (b (d + 1)) * PowerSeries.X ^ 2 * F (d + 1) := by
    rw [PowerSeries.inv_eq_iff_mul_eq_one (by rw [hF0]; exact one_ne_zero), mul_comm]
    exact hF d
  show (SunyaAxiom.Series.crease _).getD n 0 = _
  rw [SunyaAxiom.Series.crease_coeff _ hg0 n (by simpa using hn), ← hinv]
  refine inv_congr _ _ M (by rwa [SunyaAxiom.Series.toPS_constantCoeff])
    (by rw [hF0]; exact one_ne_zero) (fun k hk => ?_) n hn
  rw [SunyaAxiom.Series.toPS_coeff, range_map_getD _ _ hk]

/-- Division's letters
      tails F(s) (1 - a(s) x - b(s + 1) x^2 F(s + 1)) = 1, b ≠ 0
      terms = F 0's coefficients => alphas a, betas b -/
theorem letters_of_all_tails (m : List ℚ) (a b : ℕ → ℚ) (F : ℕ → ℚ⟦X⟧)
    (hF : ∀ s, F s * (1 - PowerSeries.C (a s) * PowerSeries.X -
      PowerSeries.C (b (s + 1)) * PowerSeries.X ^ 2 * F (s + 1)) = 1)
    (hF0 : ∀ s, constantCoeff (F s) = 1) (hb : ∀ s, b (s + 1) ≠ 0)
    (hm : ∀ n < m.length, m.getD n 0 = coeff n (F 0)) :
    jacobiAlphas m = (List.range (m.length / 2)).map a ∧
      jacobiBetas m = (List.range ((m.length - 1) / 2)).map fun s => b (s + 1) := by
  have hm' : m = (List.range m.length).map fun n => coeff n (F 0) := by
    apply SunyaAxiom.Series.eq_of_getD _ _ (by simp)
    intro n hn
    rw [hm n hn, range_map_getD _ _ hn]
  rcases Nat.eq_zero_or_pos m.length with hL0 | hL0
  · rw [List.length_eq_zero_iff.mp hL0]
    exact ⟨rfl, rfl⟩
  generalize hL : m.length = L at hm' hL0 ⊢
  have hS0 : (fun d : ℕ => ((List.range d).map a, (List.range d).map (fun s => b (s + 1)),
      (List.range (L - 2 * d)).map (fun n => coeff n (F d)), false)) 0 =
      (([] : List ℚ), ([] : List ℚ), m, false) := by
    simp only [List.range_zero, List.map_nil, Nat.mul_zero, Nat.sub_zero]
    rw [← hm']
  unfold jacobiAlphas jacobiBetas jacobiCoefficients
  dsimp only
  rw [foldl_iter, List.length_range, hL,
    iter_eq' _ (fun d : ℕ => ((List.range d).map a, (List.range d).map (fun s => b (s + 1)),
        (List.range (L - 2 * d)).map (fun n => coeff n (F d)), false))
      ((List.range (L / 2)).map a, (List.range ((L - 1) / 2)).map (fun s => b (s + 1)),
        (List.range (L - 2 * ((L - 1) / 2))).map (fun n => coeff n (F ((L - 1) / 2))), true)
      _ ((L - 1) / 2) L (by omega) hS0 ?_ ?_ ?_]
  · exact ⟨rfl, rfl⟩
  · -- full step d → d + 1, at least 3 terms
    intro d hd
    have hM : 3 ≤ L - 2 * d := by omega
    have hv := crease_tail a b F hF hF0 d (L - 2 * d) (by omega)
    obtain ⟨c0, c1, c2⟩ := coeff_tailinv (a d) (b (d + 1)) (F (d + 1))
    have v0 := hv 0 (by omega)
    have v1 := hv 1 (by omega)
    have v2 := hv 2 (by omega)
    rw [c0] at v0
    rw [c1] at v1
    rw [c2 0, coeff_zero_eq_constantCoeff_apply, hF0, mul_one] at v2
    have hlen : (crease ((List.range (L - 2 * d)).map fun i => coeff i (F d))).length = L - 2 * d := by
      show (SunyaAxiom.Series.crease _).length = _
      rw [SunyaAxiom.Series.crease_length]; simp
    dsimp only
    rw [ite_eq_right (by simp only [Bool.false_or, decide_eq_true_eq, List.length_map, List.length_range]; omega)]
    rw [ite_eq_right (by
      simp only [Bool.or_eq_true, decide_eq_true_eq, List.length_map, List.length_range, beq_iff_eq, v2]
      intro h
      rcases h with h | h
      · omega
      · exact hb d (neg_eq_zero.mp h))]
    rw [← SunyaAxiom.Series.getD_zero_headD, v0, v1, v2]
    refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ rfl))
    · show (List.range d).map a ++ [-(-a d) / 1] = (List.range (d + 1)).map a
      rw [List.range_succ, List.map_append]
      simp
    · show (List.range d).map (fun s => b (s + 1)) ++ [-(-b (d + 1)) / 1] =
        (List.range (d + 1)).map (fun s => b (s + 1))
      rw [List.range_succ, List.map_append]
      simp
    · show ((crease ((List.range (L - 2 * d)).map fun i => coeff i (F d))).drop 2).map
          (fun x => x / -b (d + 1)) = (List.range (L - 2 * (d + 1))).map (fun n => coeff n (F (d + 1)))
      apply SunyaAxiom.Series.eq_of_getD _ _ (by simp [hlen]; omega)
      intro n hn
      simp only [List.length_map, List.length_drop, hlen] at hn
      rw [List.getD_eq_getElem _ _ (by simp [hlen]; omega), List.getElem_map, ← List.getD_eq_getElem _ 0,
        drop_getD, hv (2 + n) (by omega), show 2 + n = n + 2 by ring, c2 n,
        range_map_getD _ _ (by omega)]
      field_simp [hb d]
  · -- last step: 1 or 2 terms
    have hM : L - 2 * ((L - 1) / 2) = 1 ∨ L - 2 * ((L - 1) / 2) = 2 := by omega
    dsimp only
    rcases hM with h1 | h2
    · rw [ite_eq_left (by simp only [Bool.false_or, decide_eq_true_eq, List.length_map, List.length_range]; omega)]
      refine Prod.ext ?_ (Prod.ext rfl (Prod.ext rfl rfl))
      show (List.range ((L - 1) / 2)).map a = (List.range (L / 2)).map a
      rw [show L / 2 = (L - 1) / 2 by omega]
    · rw [ite_eq_right (by simp only [Bool.false_or, decide_eq_true_eq, List.length_map, List.length_range]; omega)]
      rw [ite_eq_left (by simp only [Bool.or_eq_true, decide_eq_true_eq, List.length_map, List.length_range]; omega)]
      have hv := crease_tail a b F hF hF0 ((L - 1) / 2) (L - 2 * ((L - 1) / 2)) (by omega)
      obtain ⟨c0, c1, _⟩ := coeff_tailinv (a ((L - 1) / 2)) (b ((L - 1) / 2 + 1)) (F ((L - 1) / 2 + 1))
      have v0 := hv 0 (by omega)
      have v1 := hv 1 (by omega)
      rw [c0] at v0
      rw [c1] at v1
      rw [← SunyaAxiom.Series.getD_zero_headD, v0, v1]
      refine Prod.ext ?_ (Prod.ext rfl (Prod.ext rfl rfl))
      show (List.range ((L - 1) / 2)).map a ++ [-(-a ((L - 1) / 2)) / 1] = (List.range (L / 2)).map a
      rw [show L / 2 = (L - 1) / 2 + 1 by omega, List.range_succ, List.map_append]
      simp
  · -- fixed point: done
    dsimp only
    rw [ite_eq_left (by simp)]

/-- n!'s division letters, every N
      contracted ₂F₀ tails (p0 = 1, l = 1)
      alphas 2k + 1, betas (k + 1)^2 -/
theorem letters_factorial (N : ℕ) :
    jacobiAlphas ((List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ)) =
      (List.range (N / 2)).map (fun k => ((2 * k + 1 : ℕ) : ℚ)) ∧
    jacobiBetas ((List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ)) =
      (List.range ((N - 1) / 2)).map (fun k => (((k + 1) ^ 2 : ℕ) : ℚ)) := by
  set H : ℕ → ℚ⟦X⟧ := fun k => PowerSeries.rescale 1 (PowerSeries.mk fun n =>
    (ascPochhammer ℚ n).eval (((k / 2 : ℕ) : ℚ) + 1) *
      (ascPochhammer ℚ n).eval (((k + 1) / 2 : ℕ) : ℚ) / (n.factorial : ℚ)) with hHdef
  set c : ℕ → ℚ := fun k => 1 * (if k % 2 = 0 then ((k / 2 : ℕ) : ℚ) + 1 else (((k + 1) / 2 : ℕ) : ℚ))
    with hcdef
  have hrel : ∀ k, H k = H (k + 1) - PowerSeries.C (c k) * PowerSeries.X * H (k + 2) :=
    fun k => T_family 1 1 k
  have hHc : ∀ k, constantCoeff (H k) = 1 := fun k => T_const _ _ _
  have hH0 : H 0 = 1 := by rw [hHdef]; simpa using T_zero 1 1
  have hS := sfraction_tails H c hHc hrel
  have hF := contract (fun k => H (k + 1) * (H k)⁻¹) c hS
  have hS0 : ∀ k, constantCoeff (H (k + 1) * (H k)⁻¹) = 1 := fun k => by
    rw [map_mul, PowerSeries.constantCoeff_inv, hHc, hHc, inv_one, mul_one]
  have hce : ∀ j, c (2 * j) = (j : ℚ) + 1 := fun j => by
    simp only [hcdef, show 2 * j % 2 = 0 by omega, ↓reduceIte, show 2 * j / 2 = j by omega, one_mul]
  have hco : ∀ j, c (2 * j + 1) = (j : ℚ) + 1 := fun j => by
    simp only [hcdef, show (2 * j + 1) % 2 = 1 by omega, one_ne_zero, ↓reduceIte,
      show (2 * j + 1 + 1) / 2 = j + 1 by omega, one_mul]
    push_cast; ring
  obtain ⟨h1, h2⟩ := letters_of_all_tails ((List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ))
    (fun s => if s = 0 then c 0 else c (2 * s - 1) + c (2 * s))
    (fun t => if t = 0 then 1 else c (2 * t - 2) * c (2 * t - 1))
    (fun s => if s = 0 then (fun k => H (k + 1) * (H k)⁻¹) 0 else
      (fun k => H (k + 1) * (H k)⁻¹) (2 * s - 1) * (fun k => H (k + 1) * (H k)⁻¹) (2 * s)) hF
    (fun s => by
      by_cases h : s = 0
      · rw [ite_eq_left h]; exact hS0 0
      · rw [ite_eq_right h, map_mul, hS0, hS0, mul_one])
    (fun s => by
      simp only [Nat.add_one_ne_zero, ↓reduceIte]
      rw [show 2 * (s + 1) - 2 = 2 * s by omega, show 2 * (s + 1) - 1 = 2 * s + 1 by omega, hce, hco]
      positivity)
    (fun n hn => by
      rw [List.length_map, List.length_range] at hn
      simp only [↓reduceIte, zero_add]
      rw [hH0, powerSeries_inv_one, mul_one, range_map_getD _ _ hn]
      show _ = coeff n (PowerSeries.rescale 1 _)
      rw [PowerSeries.coeff_rescale, one_pow, one_mul, coeff_mk]
      simp only [show (1 : ℕ) / 2 = 0 from rfl, show (1 + 1) / 2 = 1 from rfl]
      push_cast
      rw [zero_add, ascPochhammer_eval_one]
      have hn' : ((Nat.factorial n : ℕ) : ℚ) ≠ 0 := by positivity
      field_simp)
  rw [List.length_map, List.length_range] at h1 h2
  refine ⟨h1.trans (List.map_congr_left fun s _ => ?_), h2.trans (List.map_congr_left fun s _ => ?_)⟩
  · rcases s with _ | t
    · simp only [↓reduceIte]
      rw [show c 0 = c (2 * 0) from rfl, hce]
      norm_num
    · simp only [Nat.add_one_ne_zero, ↓reduceIte]
      rw [show 2 * (t + 1) - 1 = 2 * t + 1 by omega, hco, hce]
      push_cast; ring
  · simp only [Nat.add_one_ne_zero, ↓reduceIte]
    rw [show 2 * (s + 1) - 2 = 2 * s by omega, show 2 * (s + 1) - 1 = 2 * s + 1 by omega, hce, hco]
    push_cast; ring

/-- Step 21, every N
      division's alphas, n! -> 2k + 1, N/2 letters -/
theorem list_step21_jacobiAlphas (N : ℕ) :
    jacobiAlphas ((List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ)) =
      (List.range (N / 2)).map fun k => ((2 * k + 1 : ℕ) : ℚ) := (letters_factorial N).1

/-- Step 23, every N
      division's betas, n! -> (k + 1)^2, (N - 1)/2 letters -/
theorem list_step23_jacobiBetas (N : ℕ) :
    jacobiBetas ((List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ)) =
      (List.range ((N - 1) / 2)).map fun k => (((k + 1) ^ 2 : ℕ) : ℚ) := (letters_factorial N).2

/-- aerated Catalan's division letters, every N
      alphas 0, betas 1 (tail C(x^2)) -/
theorem letters_aerated (N : ℕ) :
    jacobiAlphas ((List.range N).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) =
      (List.range (N / 2)).map (fun _ => (0 : ℚ)) ∧
    jacobiBetas ((List.range N).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) =
      (List.range ((N - 1) / 2)).map (fun _ => (1 : ℚ)) := by
  have hE0 : constantCoeff
      (PowerSeries.expand 2 two_ne_zero (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries)) = 1 := by
    rw [PowerSeries.constantCoeff_expand, ← coeff_zero_eq_constantCoeff_apply, catQ_coeff]
    simp
  obtain ⟨h1, h2⟩ := letters_of_all_tails
    ((List.range N).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0)
    (fun _ => 0) (fun _ => 1)
    (fun _ => PowerSeries.expand 2 two_ne_zero (PowerSeries.map (Nat.castRingHom ℚ) catalanSeries))
    (fun _ => aer_tail) (fun _ => hE0) (fun _ => one_ne_zero)
    (fun n hn => by
      rw [List.length_map, List.length_range] at hn
      rw [range_map_getD _ _ hn, PowerSeries.coeff_expand]
      by_cases h : n % 2 = 0
      · rw [ite_eq_left (Nat.dvd_of_mod_eq_zero h), ite_eq_left h, catQ_coeff]
      · rw [ite_eq_right (fun h' => h (Nat.mod_eq_zero_of_dvd h')), ite_eq_right h])
  rw [List.length_map, List.length_range] at h1 h2
  exact ⟨h1, h2⟩

end Letters

/-- Step 21
      A000142's J-fraction, alpha_0 .. alpha_19, first 40 terms' reading, two terms each depth (`jacobiAlphas`) = `A005408`, first 20. -/
theorem step21_jacobiAlphas : jacobiAlphas A000142 = A005408.take 20 := by
  rw [window_A000142, window_A005408, ← List.map_take, List.take_range]
  exact list_step21_jacobiAlphas 40

/-- Step 23
      A000142's J-fraction, beta_1 .. beta_19, first 40 terms' reading, two terms each depth (`jacobiBetas`) = `A000290_1`, first 19. -/
theorem step23_jacobiBetas : jacobiBetas A000142 = A000290_1.take 19 := by
  rw [window_A000142, window_A000290_1, ← List.map_take, List.take_range]
  exact list_step23_jacobiBetas 40

/-! ### 11. ₂F₁ series G(a, b, c) = Σ (a)_n (b)_n/((c)_n n!) xⁿ: Gauss's continued fraction
      steps 29, 31 -/

section Gauss
open PowerSeries

/-- Pochhammer
      (x)_(n + 1) = x (x + 1)_n -/
theorem poch_succ_left (n : ℕ) (x : ℚ) :
    (ascPochhammer ℚ (n + 1)).eval x = x * (ascPochhammer ℚ n).eval (x + 1) := by
  rw [ascPochhammer_succ_left, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_comp,
    Polynomial.eval_add, Polynomial.eval_X, Polynomial.eval_one]

/-- Pochhammer
      (x)_n (x + n) = x (x + 1)_n -/
theorem poch_shift (n : ℕ) (x : ℚ) :
    (ascPochhammer ℚ n).eval x * (x + n) = x * (ascPochhammer ℚ n).eval (x + 1) := by
  rw [← ascPochhammer_succ_eval, poch_succ_left]

/-- Gauss, first
      G(a, b, c) = G(a, b + 1, c + 1) - a (c - b)/(c (c + 1)) x G(a + 1, b + 1, c + 2)
      c > 0 -/
theorem G_rel1 (a b c : ℚ) (hc : 0 < c) :
    (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval a * (ascPochhammer ℚ n).eval b /
        ((ascPochhammer ℚ n).eval c * (n.factorial : ℚ))) =
      (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval a * (ascPochhammer ℚ n).eval (b + 1) /
        ((ascPochhammer ℚ n).eval (c + 1) * (n.factorial : ℚ))) -
      PowerSeries.C (a * (c - b) / (c * (c + 1))) * PowerSeries.X *
        (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval (a + 1) * (ascPochhammer ℚ n).eval (b + 1) /
          ((ascPochhammer ℚ n).eval (c + 2) * (n.factorial : ℚ))) := by
  ext n
  rw [map_sub, coeff_mk, coeff_mk, mul_assoc, coeff_C_mul]
  rcases n with _ | k
  · simp
  · rw [coeff_succ_X_mul, coeff_mk]
    have hC1 : 0 < (ascPochhammer ℚ k).eval (c + 1) := ascPochhammer_pos k _ (by linarith)
    have hrel := poch_shift k (c + 1)
    rw [show c + 1 + 1 = c + 2 by ring] at hrel
    have hC2 : (ascPochhammer ℚ k).eval (c + 2) =
        (ascPochhammer ℚ k).eval (c + 1) * (c + 1 + k) / (c + 1) := by
      rw [eq_div_iff (by linarith)]
      linear_combination -1 * hrel
    rw [poch_succ_left k a, poch_succ_left k b, poch_succ_left k c,
      ascPochhammer_succ_eval k (b + 1), ascPochhammer_succ_eval k (c + 1), Nat.factorial_succ, hC2]
    have hk : (k.factorial : ℚ) ≠ 0 := by positivity
    have hc0 : c ≠ 0 := ne_of_gt hc
    have hc1 : c + 1 ≠ 0 := by linarith
    have hck : c + 1 + (k : ℚ) ≠ 0 := by have := (Nat.cast_nonneg k : (0 : ℚ) ≤ k); linarith
    have hC1' : (ascPochhammer ℚ k).eval (c + 1) ≠ 0 := ne_of_gt hC1
    push_cast
    field_simp
    ring

/-- Gauss, second
      G(a, b + 1, c + 1) = G(a + 1, b + 1, c + 2) - (b + 1)(c - a + 1)/((c + 1)(c + 2)) x G(a + 1, b + 2, c + 3)
      c > 0 -/
theorem G_rel2 (a b c : ℚ) (hc : 0 < c) :
    (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval a * (ascPochhammer ℚ n).eval (b + 1) /
        ((ascPochhammer ℚ n).eval (c + 1) * (n.factorial : ℚ))) =
      (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval (a + 1) * (ascPochhammer ℚ n).eval (b + 1) /
        ((ascPochhammer ℚ n).eval (c + 2) * (n.factorial : ℚ))) -
      PowerSeries.C ((b + 1) * (c - a + 1) / ((c + 1) * (c + 2))) * PowerSeries.X *
        (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval (a + 1) * (ascPochhammer ℚ n).eval (b + 2) /
          ((ascPochhammer ℚ n).eval (c + 3) * (n.factorial : ℚ))) := by
  ext n
  rw [map_sub, coeff_mk, coeff_mk, mul_assoc, coeff_C_mul]
  rcases n with _ | k
  · simp
  · rw [coeff_succ_X_mul, coeff_mk]
    have hC2 : 0 < (ascPochhammer ℚ k).eval (c + 2) := ascPochhammer_pos k _ (by linarith)
    have hrel := poch_shift k (c + 2)
    rw [show c + 2 + 1 = c + 3 by ring] at hrel
    have hC3 : (ascPochhammer ℚ k).eval (c + 3) =
        (ascPochhammer ℚ k).eval (c + 2) * (c + 2 + k) / (c + 2) := by
      rw [eq_div_iff (by linarith)]
      linear_combination -1 * hrel
    have hb2 := poch_succ_left k (b + 1)
    rw [show b + 1 + 1 = b + 2 by ring] at hb2
    have hc2 := poch_succ_left k (c + 1)
    rw [show c + 1 + 1 = c + 2 by ring] at hc2
    rw [poch_succ_left k a, hb2, hc2, ascPochhammer_succ_eval k (a + 1),
      ascPochhammer_succ_eval k (c + 2), Nat.factorial_succ, hC3]
    have hk : (k.factorial : ℚ) ≠ 0 := by positivity
    have hc1 : c + 1 ≠ 0 := by linarith
    have hc2' : c + 2 ≠ 0 := by linarith
    have hck : c + 2 + (k : ℚ) ≠ 0 := by have := (Nat.cast_nonneg k : (0 : ℚ) ≤ k); linarith
    have hC2' : (ascPochhammer ℚ k).eval (c + 2) ≠ 0 := ne_of_gt hC2
    push_cast
    field_simp
    ring

/-- ₂F₁ family, scale l
      H k = G(a0 + ⌊k/2⌋, b0 + ⌊(k + 1)/2⌋, c0 + k)(l x), c0 > 0
      Gauss's coefficients c k: H k = H (k + 1) - c k x H (k + 2) -/
theorem G_family (l a0 b0 c0 : ℚ) (hc0 : 0 < c0) (k : ℕ) :
    PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval (a0 + ((k / 2 : ℕ) : ℚ)) *
        (ascPochhammer ℚ n).eval (b0 + (((k + 1) / 2 : ℕ) : ℚ)) /
        ((ascPochhammer ℚ n).eval (c0 + (k : ℚ)) * (n.factorial : ℚ))) =
      PowerSeries.rescale l (PowerSeries.mk fun n =>
        (ascPochhammer ℚ n).eval (a0 + (((k + 1) / 2 : ℕ) : ℚ)) *
          (ascPochhammer ℚ n).eval (b0 + (((k + 1 + 1) / 2 : ℕ) : ℚ)) /
          ((ascPochhammer ℚ n).eval (c0 + ((k + 1 : ℕ) : ℚ)) * (n.factorial : ℚ))) -
      PowerSeries.C (l * (if k % 2 = 0 then
          (a0 + ((k / 2 : ℕ) : ℚ)) * (c0 - b0 + ((k / 2 : ℕ) : ℚ)) / ((c0 + k) * (c0 + k + 1))
        else (b0 + (((k + 1) / 2 : ℕ) : ℚ)) * (c0 - a0 + (((k + 1) / 2 : ℕ) : ℚ)) /
          ((c0 + k) * (c0 + k + 1)))) * PowerSeries.X *
        PowerSeries.rescale l (PowerSeries.mk fun n =>
          (ascPochhammer ℚ n).eval (a0 + (((k + 2) / 2 : ℕ) : ℚ)) *
            (ascPochhammer ℚ n).eval (b0 + (((k + 2 + 1) / 2 : ℕ) : ℚ)) /
            ((ascPochhammer ℚ n).eval (c0 + ((k + 2 : ℕ) : ℚ)) * (n.factorial : ℚ))) := by
  have hscale : ∀ (q : ℚ) (A B Cc : ℚ⟦X⟧), A = B - PowerSeries.C q * PowerSeries.X * Cc →
      PowerSeries.rescale l A = PowerSeries.rescale l B -
        PowerSeries.C (l * q) * PowerSeries.X * PowerSeries.rescale l Cc := by
    intro q A B Cc h
    rw [h, map_sub, map_mul, map_mul, PowerSeries.rescale_X, rescale_C, map_mul]
    ring
  obtain ⟨j, rfl | rfl⟩ := Nat.even_or_odd' k
  · have e1 : 2 * j / 2 = j := by omega
    have e2 : (2 * j + 1) / 2 = j := by omega
    have e3 : (2 * j + 1 + 1) / 2 = j + 1 := by omega
    have e5 : (2 * j + 2 + 1) / 2 = j + 1 := by omega
    have e6 : 2 * j % 2 = 0 := by omega
    simp only [e1, e2, e3, e5, e6, ↓reduceIte]
    have hc : 0 < c0 + 2 * (j : ℚ) := by positivity
    have h := hscale _ _ _ _ (G_rel1 (a0 + j) (b0 + j) (c0 + 2 * j) hc)
    push_cast
    simp only [← add_assoc]
    rw [show c0 + 2 * (j : ℚ) - (b0 + j) = c0 - b0 + j by ring] at h
    exact h
  · have e1 : (2 * j + 1) / 2 = j := by omega
    have e2 : (2 * j + 1 + 1) / 2 = j + 1 := by omega
    have e3 : (2 * j + 1 + 1 + 1) / 2 = j + 1 := by omega
    have e5 : (2 * j + 1 + 2 + 1) / 2 = j + 2 := by omega
    have e6 : (2 * j + 1) % 2 = 1 := by omega
    simp only [e1, e2, e3, e5, e6, one_ne_zero, ↓reduceIte]
    have hc : 0 < c0 + 2 * (j : ℚ) := by positivity
    have h := hscale _ _ _ _ (G_rel2 (a0 + j) (b0 + j) (c0 + 2 * j) hc)
    push_cast
    simp only [← add_assoc]
    rw [show c0 + 2 * (j : ℚ) - (a0 + j) + 1 = c0 - a0 + j + 1 by ring,
      show b0 + (j : ℚ) + 2 = b0 + j + 1 + 1 by ring, show c0 + 2 * (j : ℚ) + 1 + 2 = c0 + 2 * j + 3 by ring,
      show c0 + 2 * (j : ℚ) + 1 + 1 = c0 + 2 * j + 2 by ring] at *
    exact h

/-- ₂F₁ family
      constant coefficient 1 -/
theorem G_const (l a b c : ℚ) :
    constantCoeff (PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval a *
      (ascPochhammer ℚ n).eval b / ((ascPochhammer ℚ n).eval c * (n.factorial : ℚ)))) = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_rescale, coeff_mk]
  simp

/-- ₂F₁, b = 0: G(a, 0, c) = 1 -/
theorem G_zero (l a c : ℚ) :
    PowerSeries.rescale l (PowerSeries.mk fun n => (ascPochhammer ℚ n).eval a *
      (ascPochhammer ℚ n).eval ((0 : ℚ) + ((0 : ℕ) : ℚ)) /
        ((ascPochhammer ℚ n).eval c * (n.factorial : ℚ))) = 1 := by
  ext n
  rw [PowerSeries.coeff_rescale, coeff_mk, coeff_one]
  rcases n with _ | k
  · simp
  · simp

/-- Step 29, every N
      S-fraction, ν's coefficients c_0 = 1, c_(2m - 1) = m/(2m + 1), c_(2m) = (m + 1)/(2m + 1) (`3_0_Foldcyclopedia.lean`:515) -> 2^n/(n + 1)
      Gauss, G(1, 0, 1)(2x) family -/
theorem list_step29_sfractionMoments (N : ℕ) :
    sfractionMoments ((List.range N).map fun k => if k % 2 = 0 then
        ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)) N =
      (List.range N).map fun n : ℕ => (2 : ℚ) ^ n / ((n : ℚ) + 1) := by
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [sfractionMoments_length]; simp
  · intro m hm
    rw [sfractionMoments_length] at hm
    rw [sfractionMoments_coeff _ N
      (fun k => 2 * (if k % 2 = 0 then
          (1 + ((k / 2 : ℕ) : ℚ)) * (1 - 0 + ((k / 2 : ℕ) : ℚ)) / ((1 + k) * (1 + k + 1))
        else (0 + (((k + 1) / 2 : ℕ) : ℚ)) * (1 - 1 + (((k + 1) / 2 : ℕ) : ℚ)) / ((1 + k) * (1 + k + 1))))
      (fun k => PowerSeries.rescale 2 (PowerSeries.mk fun n =>
        (ascPochhammer ℚ n).eval (1 + ((k / 2 : ℕ) : ℚ)) *
          (ascPochhammer ℚ n).eval (0 + (((k + 1) / 2 : ℕ) : ℚ)) /
          ((ascPochhammer ℚ n).eval (1 + (k : ℚ)) * (n.factorial : ℚ))))
      (fun k hk => by
        rw [range_map_getD _ _ hk]
        split_ifs with h
        · have e : ((k / 2 : ℕ) : ℚ) * 2 = (k : ℚ) := by
            exact_mod_cast Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero h)
          have hh : (0 : ℚ) ≤ ((k / 2 : ℕ) : ℚ) := Nat.cast_nonneg _
          push_cast
          rw [← e]
          have h1 : ((k / 2 : ℕ) : ℚ) * 2 + 1 ≠ 0 := by linarith
          have h2 : 1 + ((k / 2 : ℕ) : ℚ) * 2 ≠ 0 := by linarith
          have h3 : 1 + ((k / 2 : ℕ) : ℚ) * 2 + 1 ≠ 0 := by linarith
          field_simp
          ring
        · have e : (((k + 1) / 2 : ℕ) : ℚ) * 2 = (k : ℚ) + 1 := by
            exact_mod_cast Nat.div_mul_cancel (show 2 ∣ k + 1 by omega)
          have hg : (1 : ℚ) ≤ (((k + 1) / 2 : ℕ) : ℚ) := by
            exact_mod_cast (show 1 ≤ (k + 1) / 2 by omega)
          have ek : (k : ℚ) = (((k + 1) / 2 : ℕ) : ℚ) * 2 - 1 := by linarith
          push_cast
          rw [ek]
          have h1 : (((k + 1) / 2 : ℕ) : ℚ) * 2 - 1 + 2 ≠ 0 := by linarith
          have h2 : 1 + ((((k + 1) / 2 : ℕ) : ℚ) * 2 - 1) ≠ 0 := by linarith
          have h3 : 1 + ((((k + 1) / 2 : ℕ) : ℚ) * 2 - 1) + 1 ≠ 0 := by linarith
          field_simp
          ring)
      (fun k => G_const _ _ _ _) (by simpa using G_zero 2 1 1)
      (fun k => G_family 2 1 0 1 one_pos k) m hm, range_map_getD _ _ hm]
    have hP2 : (ascPochhammer ℚ m).eval 2 = ((m + 1).factorial : ℚ) := by
      have h := factorial_mul_ascPochhammer ℚ 1 m
      simp only [Nat.factorial_one, Nat.cast_one, one_mul, one_add_one_eq_two] at h
      rw [h, add_comm 1 m]
    show coeff m (PowerSeries.rescale 2 (PowerSeries.mk fun n =>
        (ascPochhammer ℚ n).eval (1 + ((1 / 2 : ℕ) : ℚ)) *
          (ascPochhammer ℚ n).eval (0 + (((1 + 1) / 2 : ℕ) : ℚ)) /
          ((ascPochhammer ℚ n).eval (1 + ((1 : ℕ) : ℚ)) * (n.factorial : ℚ)))) = _
    have q1 : (1 : ℚ) + ((1 / 2 : ℕ) : ℚ) = 1 := by norm_num
    have q2 : (0 : ℚ) + (((1 + 1) / 2 : ℕ) : ℚ) = 1 := by norm_num
    have q3 : (1 : ℚ) + ((1 : ℕ) : ℚ) = 2 := by norm_num
    rw [PowerSeries.coeff_rescale, coeff_mk, q1, q2, q3, ascPochhammer_eval_one, hP2, Nat.factorial_succ]
    have hm' : ((Nat.factorial m : ℕ) : ℚ) ≠ 0 := by positivity
    push_cast
    field_simp

/-- Step 31, first part, every N
      J-fraction, alphas 0, betas l^2/(4l^2 - 1) (`3_0_Foldcyclopedia.lean`:588) -> (1 + (-1)^n)/(2(n + 1))
      tails: Gauss family G(1/2, 0, 1/2), x -> x^2 -/
theorem list_step31_jacobiMoments (N : ℕ) :
    jacobiMoments ((List.range N).map fun _ => (0 : ℚ))
        ((List.range N).map fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) N =
      (List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1)) := by
  set H : ℕ → ℚ⟦X⟧ := fun k => PowerSeries.rescale 1 (PowerSeries.mk fun n =>
    (ascPochhammer ℚ n).eval (1 / 2 + ((k / 2 : ℕ) : ℚ)) *
      (ascPochhammer ℚ n).eval (0 + (((k + 1) / 2 : ℕ) : ℚ)) /
      ((ascPochhammer ℚ n).eval (1 / 2 + (k : ℚ)) * (n.factorial : ℚ))) with hHdef
  set c : ℕ → ℚ := fun k => 1 * (if k % 2 = 0 then
      (1 / 2 + ((k / 2 : ℕ) : ℚ)) * (1 / 2 - 0 + ((k / 2 : ℕ) : ℚ)) / ((1 / 2 + k) * (1 / 2 + k + 1))
    else (0 + (((k + 1) / 2 : ℕ) : ℚ)) * (1 / 2 - 1 / 2 + (((k + 1) / 2 : ℕ) : ℚ)) /
      ((1 / 2 + k) * (1 / 2 + k + 1))) with hcdef
  have hrel : ∀ k, H k = H (k + 1) - PowerSeries.C (c k) * PowerSeries.X * H (k + 2) :=
    fun k => G_family 1 (1 / 2) 0 (1 / 2) (by norm_num) k
  have hHc : ∀ k, constantCoeff (H k) = 1 := fun k => G_const _ _ _ _
  have hH0 : H 0 = 1 := by rw [hHdef]; simpa using G_zero 1 (1 / 2) (1 / 2)
  have hS := sfraction_tails H c hHc hrel
  have hcv : ∀ s, c s = (((s + 1) ^ 2 : ℕ) : ℚ) / ((4 * (s + 1) ^ 2 - 1 : ℕ) : ℚ) := by
    intro s
    have hsub : ((4 * (s + 1) ^ 2 - 1 : ℕ) : ℚ) = 4 * ((s : ℚ) + 1) ^ 2 - 1 := by
      rw [Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr (by positivity))]; push_cast; ring
    rw [hsub]
    obtain ⟨j, rfl | rfl⟩ := Nat.even_or_odd' s
    · simp only [hcdef, show 2 * j % 2 = 0 by omega, ↓reduceIte, show 2 * j / 2 = j by omega]
      push_cast
      have hj : (0 : ℚ) ≤ j := Nat.cast_nonneg j
      have h1 : 1 / 2 + 2 * (j : ℚ) ≠ 0 := by linarith
      have h2 : 1 / 2 + 2 * (j : ℚ) + 1 ≠ 0 := by linarith
      have h3 : 4 * (2 * (j : ℚ) + 1) ^ 2 - 1 ≠ 0 := by nlinarith
      rw [eq_div_iff h3]
      field_simp
      ring
    · simp only [hcdef, show (2 * j + 1) % 2 = 1 by omega, one_ne_zero, ↓reduceIte,
        show (2 * j + 1 + 1) / 2 = j + 1 by omega]
      push_cast
      have hj : (0 : ℚ) ≤ j := Nat.cast_nonneg j
      have h1 : 1 / 2 + (2 * (j : ℚ) + 1) ≠ 0 := by linarith
      have h2 : 1 / 2 + (2 * (j : ℚ) + 1) + 1 ≠ 0 := by linarith
      have h3 : 4 * (2 * (j : ℚ) + 1 + 1) ^ 2 - 1 ≠ 0 := by nlinarith
      rw [eq_div_iff h3]
      field_simp
      ring
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [jacobiMoments_length]; simp
  · intro m hm
    rw [jacobiMoments_length] at hm
    rw [jacobiMoments_coeff _ _ N (fun _ => 0) (fun t => if t = 0 then 1 else c (t - 1))
      (fun s => PowerSeries.expand 2 two_ne_zero (H (s + 1) * (H s)⁻¹)) rfl
      (fun s hs => by rw [range_map_getD _ _ (by omega)])
      (fun s hs => by
        rw [range_map_getD _ _ (by omega)]
        simp only [Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
        rw [hcv s])
      (fun s => by
        have h := congrArg (PowerSeries.expand 2 two_ne_zero) (hS s)
        simp only [map_mul, map_sub, map_one, PowerSeries.expand_C, PowerSeries.expand_X] at h
        simp only [Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel, map_zero, zero_mul, sub_zero,
          map_mul]
        linear_combination h) m hm, range_map_getD _ _ hm]
    rw [hH0, powerSeries_inv_one, mul_one, PowerSeries.coeff_expand]
    have hcoef : ∀ j, coeff j (H 1) = 1 / (2 * (j : ℚ) + 1) := by
      intro j
      rw [hHdef]
      simp only [show (1 : ℕ) / 2 = 0 from rfl, show (1 + 1) / 2 = 1 from rfl, Nat.cast_zero,
        Nat.cast_one, add_zero, zero_add]
      rw [PowerSeries.coeff_rescale, one_pow, one_mul, coeff_mk, ascPochhammer_eval_one]
      have hs := poch_shift j (1 / 2)
      rw [show (1 / 2 : ℚ) + 1 = 1 / 2 + 1 from rfl] at hs
      have hP : 0 < (ascPochhammer ℚ j).eval (1 / 2 : ℚ) := ascPochhammer_pos j _ (by norm_num)
      have hj : (0 : ℚ) ≤ j := Nat.cast_nonneg j
      have hf : ((j.factorial : ℕ) : ℚ) ≠ 0 := by positivity
      have hP3 : (ascPochhammer ℚ j).eval (1 / 2 + 1 : ℚ) ≠ 0 := by
        have := ascPochhammer_pos j (1 / 2 + 1 : ℚ) (by norm_num); exact ne_of_gt this
      rw [div_eq_div_iff (mul_ne_zero hP3 hf) (by linarith)]
      linear_combination (2 * ((j.factorial : ℕ) : ℚ)) * hs
    by_cases h : m % 2 = 0
    · rw [ite_eq_left (Nat.dvd_of_mod_eq_zero h), hcoef]
      have e : ((m / 2 : ℕ) : ℚ) * 2 = (m : ℚ) := by
        exact_mod_cast Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero h)
      have hp : (-1 : ℚ) ^ m = 1 := Even.neg_one_pow (Nat.even_iff.mpr h)
      rw [hp, ← e]
      have hm0 : (0 : ℚ) ≤ ((m / 2 : ℕ) : ℚ) := Nat.cast_nonneg _
      field_simp
      ring
    · rw [ite_eq_right (fun h' => h (Nat.mod_eq_zero_of_dvd h'))]
      have hp : (-1 : ℚ) ^ m = -1 := Odd.neg_one_pow (Nat.odd_iff.mpr (by omega))
      rw [hp]
      simp

end Gauss

/-- c_nu, 40 terms
      c_0 = 1, c_(2m - 1) = m/(2m + 1), c_(2m) = (m + 1)/(2m + 1) -/
theorem window_c_nu : c_nu = (List.range 40).map fun k => if k % 2 = 0 then
    ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ) := by
  decide +kernel

/-- beta_nu0, 40 terms
      l^2/(4l^2 - 1), l = 1 .. 40 -/
theorem window_beta_nu0 : beta_nu0 = (List.range 40).map fun l =>
    (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ) := by
  decide +kernel

/-- Step 29
      S-fraction, coefficients c_nu = nu, 40 terms. -/
theorem step29_sfractionMoments : sfractionMoments c_nu 40 = nu := by
  rw [window_c_nu, window_nu]; exact list_step29_sfractionMoments 40

/-- G1 = C(2n, n)/2^n: division's letters, every N: alphas 1, betas 1/2, 1/4, 1/4, ... (tails: C(2n, n)/2^n series, C(x/2)²) -/
theorem letters_G1 (N : ℕ) :
    jacobiAlphas ((List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n) =
      (List.range (N / 2)).map (fun _ => ((1 : ℕ) : ℚ)) ∧
    jacobiBetas ((List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n) =
      (List.range ((N - 1) / 2)).map (fun i => if i = 0 then (1 / 2 : ℚ) else 1 / 4) := by
  have hG1c : PowerSeries.constantCoeff (PowerSeries.rescale (1 / 2 : ℚ)
      (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ))) = 1 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.coeff_rescale, PowerSeries.coeff_mk]
    simp
  have hG3c : PowerSeries.constantCoeff (PowerSeries.rescale (1 / 2 : ℚ)
      ((PowerSeries.map (Nat.castRingHom ℚ) PowerSeries.catalanSeries) ^ 2)) = 1 := by
    rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, G3_series_coeff]
    simp [catalan_one]
  obtain ⟨h1, h2⟩ := letters_of_all_tails ((List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n)
    (fun _ => 1) (fun s => if s = 0 then 1 else if s = 1 then 1 / 2 else 1 / 4)
    (fun s => if s = 0 then
        PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ))
      else PowerSeries.rescale (1 / 2 : ℚ) ((PowerSeries.map (Nat.castRingHom ℚ) PowerSeries.catalanSeries) ^ 2))
    (fun s => by
      rcases s with _ | s
      · simp only [zero_add, one_ne_zero, ↓reduceIte]
        exact G1_tail
      · have e2 : (s + 1 + 1 = 1) = False := eq_false (by omega)
        simp only [Nat.add_one_ne_zero, ↓reduceIte, e2]
        exact G3_tail)
    (fun s => by
      by_cases h : s = 0
      · rw [ite_eq_left h]; exact hG1c
      · rw [ite_eq_right h]; exact hG3c)
    (fun s => by rcases s with _ | s <;> simp)
    (fun n hn => by
      rw [List.length_map, List.length_range] at hn
      rw [range_map_getD _ _ hn]
      simp only [↓reduceIte]
      rw [PowerSeries.coeff_rescale, PowerSeries.coeff_mk, one_div, inv_pow, div_eq_inv_mul])
  rw [List.length_map, List.length_range] at h1 h2
  refine ⟨h1.trans (List.map_congr_left fun _ _ => by simp), h2.trans (List.map_congr_left fun s _ => ?_)⟩
  rcases s with _ | s <;> simp

/-- chain, step 40, every K ≥ 1, M ≤ K: unit's G1 (2K terms), division's letters -> J-fraction = unit's G1
      poleAtTwo, letters' betas -> 1, 2, 2, ... (hub: K = 10, M = 9) -/
theorem unit_chain_step40 (K M : ℕ) (hK : 1 ≤ K) (hM : M ≤ K) :
    jacobiMoments
        (jacobiAlphas (divideByTwoPow (centralDiagonal (List.iterate (fun r => polyAdd (0 :: r) r)
          ((SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) (2 * (2 * K))).take 1)
            (2 * (2 * K))).flatten (2 * K))))
        (jacobiBetas (divideByTwoPow (centralDiagonal (List.iterate (fun r => polyAdd (0 :: r) r)
          ((SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) (2 * (2 * K))).take 1)
            (2 * (2 * K))).flatten (2 * K)))) (2 * K) =
      divideByTwoPow (centralDiagonal (List.iterate (fun r => polyAdd (0 :: r) r)
        ((SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) (2 * (2 * K))).take 1)
          (2 * (2 * K))).flatten (2 * K)) ∧
    poleAtTwo (jacobiBetas (divideByTwoPow (centralDiagonal (List.iterate (fun r => polyAdd (0 :: r) r)
        ((SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) (2 * (2 * K))).take 1)
          (2 * (2 * K))).flatten (2 * K)))) M =
      (List.range M).map (fun m => ((if m = 0 then 1 else 2 : ℕ) : ℚ)) := by
  rw [unit_chain_step39 (2 * K) (by omega)]
  obtain ⟨ha, hb⟩ := letters_G1 (2 * K)
  rw [ha, hb, show 2 * K / 2 = K by omega, show (2 * K - 1) / 2 = K - 1 by omega]
  refine ⟨?_, pole_G1 (K - 1) M (by omega)⟩
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [jacobiMoments_length]; simp
  · intro m hm
    rw [jacobiMoments_length] at hm
    rw [jacobiMoments_coeff _ _ (2 * K) (fun _ => 1)
      (fun s => if s = 0 then 1 else if s = 1 then 1 / 2 else 1 / 4)
      (fun s => if s = 0 then
          PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ))
        else PowerSeries.rescale (1 / 2 : ℚ) ((PowerSeries.map (Nat.castRingHom ℚ) PowerSeries.catalanSeries) ^ 2))
      rfl (fun s hs => by
        have hs' : s < K := by omega
        rw [range_map_getD _ _ hs']
        try simp)
      (fun s hs => by
        have hs' : s < K - 1 := by omega
        rw [range_map_getD _ _ hs']
        rcases s with _ | s <;> simp) (fun s => by
        rcases s with _ | s
        · simp only [zero_add, one_ne_zero, ↓reduceIte]
          exact G1_tail
        · have e2 : (s + 1 + 1 = 1) = False := eq_false (by omega)
          simp only [Nat.add_one_ne_zero, ↓reduceIte, e2]
          exact G3_tail) m hm,
      range_map_getD _ _ hm]
    simp only [↓reduceIte]
    rw [PowerSeries.coeff_rescale, PowerSeries.coeff_mk, one_div, inv_pow, div_eq_inv_mul]

/-- chain, step 43, betas, every N ≥ 1: unit's aerated Catalan, division's betas = 1 -/
theorem unit_chain_step43_betas (N : ℕ) (hN : 1 ≤ N) :
    jacobiBetas (jacobiMoments ((List.range N).map fun _ => (0 : ℚ))
        (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N) =
      (List.range ((N - 1) / 2)).map fun _ => (1 : ℚ) := by
  rw [unit_chain_step43 N hN]; exact (letters_aerated N).2

end Origami
/-! # J-fraction series `jacobiSeries al be T`
      constant tail = quadratic
      Euclid's quotients λ_i (z - α_i) = letters
      Catalan family, Motzkin -/

namespace SunyaAxiom.Series

/-! ## 1. J-fraction, power series (new) -/

/-- new
      J-fraction, ℚ⟦X⟧, tail T: 1/(1 - al_0 X - be_0 X²/(1 - al_1 X - be_1 X²/(⋯ T)))
      formula: `Origami.jacobiMoments` docstring (3_0_Foldcyclopedia.lean:162) -/
noncomputable def jacobiSeries : List ℚ → List ℚ → PowerSeries ℚ → PowerSeries ℚ
  | [], _, T => T
  | a :: al, be, T =>
    (1 - PowerSeries.C a * PowerSeries.X - PowerSeries.C (be.headD 0) * PowerSeries.X ^ 2 *
      jacobiSeries al be.tail T)⁻¹

/-- No level
      tail -/
theorem jacobiSeries_nil (be : List ℚ) (T : PowerSeries ℚ) :
    jacobiSeries [] be T = T := rfl

/-- One more outer level
      (1 - α X - β X² × inner)⁻¹ -/
theorem jacobiSeries_cons (a : ℚ) (al be : List ℚ) (T : PowerSeries ℚ) :
    jacobiSeries (a :: al) be T =
      (1 - PowerSeries.C a * PowerSeries.X - PowerSeries.C (be.headD 0) * PowerSeries.X ^ 2 *
        jacobiSeries al be.tail T)⁻¹ := rfl

/-- level's denominator 1 - α X - β X² S
      constant coefficient 1 -/
theorem jacobiLevel_constantCoeff (a b : ℚ) (S : PowerSeries ℚ) :
    PowerSeries.constantCoeff
      (1 - PowerSeries.C a * PowerSeries.X - PowerSeries.C b * PowerSeries.X ^ 2 * S) = 1 := by
  simp

/-- One level
      series × level's denominator = 1 -/
theorem jacobiSeries_cons_mul (a : ℚ) (al be : List ℚ) (T : PowerSeries ℚ) :
    jacobiSeries (a :: al) be T *
      (1 - PowerSeries.C a * PowerSeries.X - PowerSeries.C (be.headD 0) * PowerSeries.X ^ 2 *
        jacobiSeries al be.tail T) = 1 :=
  PowerSeries.inv_mul_cancel _ (by rw [jacobiLevel_constantCoeff]; exact one_ne_zero)

/-- One level
      constant coefficient 1 -/
theorem jacobiSeries_cons_constantCoeff (a : ℚ) (al be : List ℚ) (T : PowerSeries ℚ) :
    PowerSeries.constantCoeff (jacobiSeries (a :: al) be T) = 1 := by
  rw [jacobiSeries_cons, PowerSeries.constantCoeff_inv, jacobiLevel_constantCoeff, inv_one]

/-- truncation
      X^N | T - T' => X^(N + 2|al|) | J(al, be, T) - J(al, be, T')
      every al, be -/
theorem jacobiSeries_sub_dvd (al be : List ℚ) (T T' : PowerSeries ℚ) (N : ℕ)
    (h : PowerSeries.X ^ N ∣ T - T') :
    PowerSeries.X ^ (N + 2 * al.length) ∣ jacobiSeries al be T - jacobiSeries al be T' := by
  induction al generalizing be with
  | nil => simpa [jacobiSeries_nil] using h
  | cons a al ih =>
    obtain ⟨e, he⟩ := ih be.tail
    have h1 := jacobiSeries_cons_mul a al be T
    have h2 := jacobiSeries_cons_mul a al be T'
    set S := jacobiSeries al be.tail T
    set S' := jacobiSeries al be.tail T'
    set F := jacobiSeries (a :: al) be T
    set F' := jacobiSeries (a :: al) be T'
    have key : F - F' = F * F' * (PowerSeries.C (be.headD 0) * PowerSeries.X ^ 2 * (S - S')) := by
      linear_combination F' * h1 - F * h2
    refine ⟨F * F' * PowerSeries.C (be.headD 0) * e, ?_⟩
    rw [key, he, List.length_cons, show N + 2 * (al.length + 1) = (N + 2 * al.length) + 2 by ring, pow_add]
    ring

/-- constant tail (α, β)
      G (1 - α X - β X² G) = 1 => J(α^L, β^L, G) = G
      every L -/
theorem jacobiSeries_replicate_fixed (a b : ℚ) (G : PowerSeries ℚ)
    (hG : G * (1 - PowerSeries.C a * PowerSeries.X - PowerSeries.C b * PowerSeries.X ^ 2 * G) = 1)
    (L : ℕ) : jacobiSeries (List.replicate L a) (List.replicate L b) G = G := by
  induction L with
  | zero => rfl
  | succ L ih =>
    rw [List.replicate_succ, List.replicate_succ, jacobiSeries_cons]
    simp only [List.headD_cons, List.tail_cons]
    rw [ih]
    exact ((PowerSeries.eq_inv_iff_mul_eq_one
      (by rw [jacobiLevel_constantCoeff]; exact one_ne_zero)).mpr hG).symm

/-- Tail 0
      betas, level ≥ |al| - 1: unused
      first |al| - 1 betas equal => same series -/
theorem jacobiSeries_zero_congr (al be be' : List ℚ)
    (h : ∀ i, i + 1 < al.length → be.getD i 0 = be'.getD i 0) :
    jacobiSeries al be 0 = jacobiSeries al be' 0 := by
  induction al generalizing be be' with
  | nil => rfl
  | cons a al ih =>
    rw [jacobiSeries_cons, jacobiSeries_cons]
    cases al with
    | nil => simp [jacobiSeries_nil]
    | cons a' al' =>
      have h0 : be.headD 0 = be'.headD 0 := by
        rw [← getD_zero_headD, ← getD_zero_headD]
        exact h 0 (by simp)
      have ht : jacobiSeries (a' :: al') be.tail 0 = jacobiSeries (a' :: al') be'.tail 0 := by
        refine ih be.tail be'.tail fun i hi => ?_
        rw [Origami.tail_getD, Origami.tail_getD]
        exact h (i + 1) (by simpa using hi)
      rw [h0, ht]

/-! ## 2. jpair, one more outer level; reflected pair = series -/

/-- steps, letters (C α_i, C β_i), i < L + 1: outermost step, inner steps (i + 1) -/
theorem steps_range_succ (α β : ℕ → ℚ) (L : ℕ) (v : Polynomial ℚ × Polynomial ℚ) :
    Pair.steps Polynomial.X ((List.range (L + 1)).map fun i => (Polynomial.C (α i), Polynomial.C (β i))) v =
      Pair.step Polynomial.X (Polynomial.C (α 0)) (Polynomial.C (β 0))
        (Pair.steps Polynomial.X ((List.range L).map fun i =>
          (Polynomial.C (α (i + 1)), Polynomial.C (β (i + 1)))) v) := by
  rw [List.range_succ_eq_map, List.map_cons, List.map_map]
  rfl

/-- steps, letters (C α_i, C β_i)
      first β -> 1, later β_i = be.tail's entry i - 1 => first entry × C β_0 -/
theorem steps_first_beta (al be : List ℚ) (L : ℕ) :
    Pair.steps Polynomial.X ((List.range L).map fun i =>
        (Polynomial.C (al.getD i 0), Polynomial.C (be.getD i 0))) (Pair.crease Pair.given) =
      (Polynomial.C (be.getD 0 0) * (Pair.steps Polynomial.X ((List.range L).map fun i =>
          (Polynomial.C (al.getD i 0), Polynomial.C (if i = 0 then 1 else be.tail.getD (i - 1) 0)))
          (Pair.crease Pair.given)).1,
        (Pair.steps Polynomial.X ((List.range L).map fun i =>
          (Polynomial.C (al.getD i 0), Polynomial.C (if i = 0 then 1 else be.tail.getD (i - 1) 0)))
          (Pair.crease Pair.given)).2) := by
  cases L with
  | zero => simp [Pair.steps, Pair.crease, Pair.given]
  | succ L =>
    rw [steps_range_succ (fun i => al.getD i 0) (fun i => be.getD i 0),
      steps_range_succ (fun i => al.getD i 0) (fun i => if i = 0 then 1 else be.tail.getD (i - 1) 0)]
    have hrest : ((List.range L).map fun i =>
          (Polynomial.C (al.getD (i + 1) 0), Polynomial.C (be.getD (i + 1) 0))) =
        (List.range L).map fun i => (Polynomial.C (al.getD (i + 1) 0),
          Polynomial.C (if i + 1 = 0 then 1 else be.tail.getD (i + 1 - 1) 0)) := by
      refine List.map_congr_left fun i _ => ?_
      cases be <;> simp
    rw [hrest, step_X_C, step_X_C]
    simp

/-- jpair, one more outer level
      (A, B) = (B', (X - α) B' - β_0 A'), (A', B') = jpair al be.tail L
      every L -/
theorem jpair_cons_toPoly (a : ℚ) (al be : List ℚ) (L : ℕ) :
    Prod.map toPoly toPoly (jpair (a :: al) be (L + 1)) =
      ((Prod.map toPoly toPoly (jpair al be.tail L)).2,
        (Polynomial.X - Polynomial.C a) * (Prod.map toPoly toPoly (jpair al be.tail L)).2 -
          Polynomial.C (be.headD 0) * (Prod.map toPoly toPoly (jpair al be.tail L)).1) := by
  rw [toPoly_jpair, toPoly_jpair,
    steps_range_succ (fun i => (a :: al).getD i 0) (fun i => if i = 0 then 1 else be.getD (i - 1) 0)]
  have hin : ((List.range L).map fun i => (Polynomial.C ((a :: al).getD (i + 1) 0),
        Polynomial.C (if i + 1 = 0 then 1 else be.getD (i + 1 - 1) 0))) =
      (List.range L).map fun i => (Polynomial.C (al.getD i 0), Polynomial.C (be.getD i 0)) :=
    List.map_congr_left fun i _ => by simp
  rw [hin, steps_first_beta, step_X_C, getD_zero_headD be]
  simp

/-- jpair al be K, denominator, reflect K
      constant coefficient 1 (monic) -/
theorem jpair_reflect_constantCoeff (al be : List ℚ) (K : ℕ) :
    PowerSeries.constantCoeff
      ((Polynomial.reflect K (toPoly (jpair al be K).2) : Polynomial ℚ) : PowerSeries ℚ) = 1 := by
  obtain ⟨hm, hn, -⟩ := jpair_monic al be K
  have h := hm.coeff_natDegree
  rw [hn] at h
  rw [Polynomial.constantCoeff_coe, Polynomial.coeff_reflect, Polynomial.revAt_zero, h]

/-- jpair al be |al|, polynomials (A, B)
      reflect |al| A = X × reflect |al| B × J(al, be, 0), ℚ⟦X⟧
      every al, be -/
theorem jpair_reflect (al be : List ℚ) :
    ((Polynomial.reflect al.length (toPoly (jpair al be al.length).1) : Polynomial ℚ) : PowerSeries ℚ) =
      PowerSeries.X * ((Polynomial.reflect al.length (toPoly (jpair al be al.length).2) : Polynomial ℚ) :
        PowerSeries ℚ) * jacobiSeries al be 0 := by
  have reflect_succ_of_natDegree_le (f : Polynomial ℚ) (N : ℕ) (h : f.natDegree ≤ N) :
      Polynomial.reflect (N + 1) f = Polynomial.X * Polynomial.reflect N f := by
    have e := Polynomial.reflect_mul (1 : Polynomial ℚ) f (F := 1) (G := N) (by simp) h
    rw [one_mul, add_comm 1 N] at e
    rw [e, Polynomial.reflect_one, pow_one]
  induction al generalizing be with
  | nil =>
    have h := congrArg Prod.fst (toPoly_jpair [] be 0)
    have h1 : toPoly (jpair [] be 0).1 = 0 := by
      simpa [Pair.steps, Pair.crease, Pair.given] using h
    simp only [List.length_nil, h1, Polynomial.reflect_zero, Polynomial.coe_zero, jacobiSeries_nil, mul_zero]
  | cons a al ih =>
    have hc := jpair_cons_toPoly a al be al.length
    have h1 : toPoly (jpair (a :: al) be (al.length + 1)).1 = toPoly (jpair al be.tail al.length).2 :=
      congrArg Prod.fst hc
    have h2 : toPoly (jpair (a :: al) be (al.length + 1)).2 =
        (Polynomial.X - Polynomial.C a) * toPoly (jpair al be.tail al.length).2 -
          Polynomial.C (be.headD 0) * toPoly (jpair al be.tail al.length).1 := congrArg Prod.snd hc
    obtain ⟨_, hn, hlt⟩ := jpair_monic al be.tail al.length
    have hA : (toPoly (jpair al be.tail al.length).1).natDegree ≤ al.length :=
      Polynomial.natDegree_le_of_degree_le hlt.le
    have hmul := jacobiSeries_cons_mul a al be 0
    have ih' := ih be.tail
    rw [List.length_cons, h1, h2, reflect_succ_of_natDegree_le _ _ hn.le, Polynomial.reflect_sub,
      Polynomial.reflect_C_mul, reflect_succ_of_natDegree_le _ _ hA, add_comm al.length 1,
      Polynomial.reflect_mul _ _ (Polynomial.natDegree_X_sub_C_le a) hn.le, Polynomial.reflect_sub,
      Polynomial.reflect_one_X, Polynomial.reflect_C, pow_one]
    simp only [Polynomial.coe_mul, Polynomial.coe_sub, Polynomial.coe_X, Polynomial.coe_C,
      Polynomial.coe_one] at ih' ⊢
    rw [ih']
    set Bs := ((Polynomial.reflect al.length (toPoly (jpair al be.tail al.length).2) : Polynomial ℚ) :
      PowerSeries ℚ)
    linear_combination (-(PowerSeries.X * Bs)) * hmul

/-- bridge
      mom al be m, entry n < m = coefficient n, J(al, be, 0)
      every al, be -/
theorem mom_getD_coeff (al be : List ℚ) (m n : ℕ) (hn : n < m) :
    (Address.mom al be m).getD n 0 = PowerSeries.coeff n (jacobiSeries al be 0) := by
  have hL := jpair_trim_length al be al.length
  have hB : trim (jpair al be al.length).2 ≠ [] := trim_ne_nil_of_length _ _ hL
  have hlt := jpair_trim_lt al be al.length
  refine (read_coeff (jpair al be al.length).1 (jpair al be al.length).2 m n hB hn).trans ?_
  congr 1
  have hR := jpair_reflect al be
  have hc := jpair_reflect_constantCoeff al be al.length
  have hrA := toPoly_reflect (trim (jpair al be al.length).1) al.length (by omega)
  have hrB := toPoly_reflect (trim (jpair al be al.length).2) al.length (by omega)
  rw [toPoly_trim] at hrA hrB
  rw [hL, Nat.sub_self, pow_zero, one_mul] at hrB
  have hexp : (PowerSeries.X : PowerSeries ℚ) *
      PowerSeries.X ^ ((trim (jpair al be al.length).2).length - 1 - (trim (jpair al be al.length).1).length) =
      PowerSeries.X ^ (al.length + 1 - (trim (jpair al be al.length).1).length) := by
    rw [← pow_succ', hL]
    congr 1
    omega
  have hA' : (PowerSeries.X : PowerSeries ℚ) ^ (al.length + 1 - (trim (jpair al be al.length).1).length) *
      toPS (trim (jpair al be al.length).1).reverse =
      ((Polynomial.reflect al.length (toPoly (jpair al be al.length).1) : Polynomial ℚ) : PowerSeries ℚ) := by
    rw [hrA, toPS, Polynomial.coe_mul, Polynomial.coe_pow, Polynomial.coe_X]
  have hB' : toPS (trim (jpair al be al.length).2).reverse =
      ((Polynomial.reflect al.length (toPoly (jpair al be al.length).2) : Polynomial ℚ) : PowerSeries ℚ) := by
    rw [hrB, toPS]
  have hinv := PowerSeries.mul_inv_cancel
    ((Polynomial.reflect al.length (toPoly (jpair al be al.length).2) : Polynomial ℚ) : PowerSeries ℚ)
    (by rw [hc]; exact one_ne_zero)
  apply mul_left_cancel₀ (PowerSeries.X_ne_zero (R := ℚ))
  rw [hB']
  linear_combination
    (((Polynomial.reflect al.length (toPoly (jpair al be al.length).2) : Polynomial ℚ) : PowerSeries ℚ)⁻¹ *
      toPS (trim (jpair al be al.length).1).reverse) * hexp +
    (((Polynomial.reflect al.length (toPoly (jpair al be al.length).2) : Polynomial ℚ) : PowerSeries ℚ)⁻¹) * hA' +
    (((Polynomial.reflect al.length (toPoly (jpair al be al.length).2) : Polynomial ℚ) : PowerSeries ℚ)⁻¹) * hR +
    (PowerSeries.X * jacobiSeries al be 0) * hinv

/-- mom al be m = first m coefficients, J(al, be, 0)
      every al, be, m -/
theorem mom_eq_range_coeff (al be : List ℚ) (m : ℕ) :
    Address.mom al be m = (List.range m).map fun n => PowerSeries.coeff n (jacobiSeries al be 0) := by
  apply eq_of_getD _ _ (by rw [Address.mom_length, List.length_map, List.length_range])
  intro n hn
  rw [Address.mom_length] at hn
  rw [mom_getD_coeff al be m n hn, getD_map_range _ m n hn]

/-- series
      J(al, be, T) = F, m ≤ 2|al| => mom al be m = first m coefficients, F
      every T -/
theorem mom_eq_of_jacobiSeries (al be : List ℚ) (T F : PowerSeries ℚ) (hF : jacobiSeries al be T = F)
    (m : ℕ) (hm : m ≤ 2 * al.length) :
    Address.mom al be m = (List.range m).map fun n => PowerSeries.coeff n F := by
  rw [mom_eq_range_coeff]
  refine List.map_congr_left fun n hn => ?_
  rw [List.mem_range] at hn
  have hd := jacobiSeries_sub_dvd al be 0 T 0 (by simp)
  rw [zero_add, PowerSeries.X_pow_dvd_iff] at hd
  have h := hd n (by omega)
  rw [map_sub, sub_eq_zero] at h
  rw [h, hF]

/-- mom
      first |al| - 1 betas equal => same list
      every m -/
theorem mom_congr_beta (al be be' : List ℚ) (m : ℕ)
    (h : ∀ i, i + 1 < al.length → be.getD i 0 = be'.getD i 0) :
    Address.mom al be m = Address.mom al be' m := by
  rw [mom_eq_range_coeff, mom_eq_range_coeff, jacobiSeries_zero_congr al be be' h]

/-- `Origami.jacobiMoments` al be n = mom (first (n + 1)/2 alphas, 0-padded) be n
      every al, be, n -/
theorem jacobiMoments_eq_mom (al be : List ℚ) (n : ℕ) :
    Origami.jacobiMoments al be n =
      Address.mom ((List.range ((n + 1) / 2)).map fun i => al.getD i 0) be n := by
  have hP : Prod.map toPoly toPoly (jpair al be ((n + 1) / 2)) =
      Prod.map toPoly toPoly (jpair ((List.range ((n + 1) / 2)).map fun i => al.getD i 0) be ((n + 1) / 2)) := by
    have hl : ((List.range ((n + 1) / 2)).map fun i => (Polynomial.C (al.getD i 0),
          Polynomial.C (if i = 0 then 1 else be.getD (i - 1) 0))) =
        (List.range ((n + 1) / 2)).map fun i =>
          (Polynomial.C (((List.range ((n + 1) / 2)).map fun i => al.getD i 0).getD i 0),
            Polynomial.C (if i = 0 then 1 else be.getD (i - 1) 0)) :=
      List.map_congr_left fun i hi => by rw [getD_map_range _ _ i (List.mem_range.mp hi)]
    rw [toPoly_jpair, toPoly_jpair, hl]
  have h1 : toPoly (jpair al be ((n + 1) / 2)).1 =
      toPoly (jpair ((List.range ((n + 1) / 2)).map fun i => al.getD i 0) be ((n + 1) / 2)).1 :=
    congrArg Prod.fst hP
  have h2 : toPoly (jpair al be ((n + 1) / 2)).2 =
      toPoly (jpair ((List.range ((n + 1) / 2)).map fun i => al.getD i 0) be ((n + 1) / 2)).2 :=
    congrArg Prod.snd hP
  obtain ⟨hm, hn, hlt⟩ := jpair_monic al be ((n + 1) / 2)
  obtain ⟨hm', hn', hlt'⟩ := jpair_monic ((List.range ((n + 1) / 2)).map fun i => al.getD i 0) be ((n + 1) / 2)
  show read (jpair al be ((n + 1) / 2)) n = read (jpair ((List.range ((n + 1) / 2)).map fun i => al.getD i 0) be
    ((List.range ((n + 1) / 2)).map fun i => al.getD i 0).length) n
  rw [List.length_map, List.length_range]
  exact read_eq_of_cross (jpair al be ((n + 1) / 2)).1 (jpair al be ((n + 1) / 2)).2
    (jpair ((List.range ((n + 1) / 2)).map fun i => al.getD i 0) be ((n + 1) / 2)).1
    (jpair ((List.range ((n + 1) / 2)).map fun i => al.getD i 0) be ((n + 1) / 2)).2 n hm.ne_zero hm'.ne_zero
    (by rwa [Polynomial.degree_eq_natDegree hm.ne_zero, hn])
    (by rwa [Polynomial.degree_eq_natDegree hm'.ne_zero, hn'])
    (by rw [h1, h2])

/-- mom, no level
      m zeros -/
theorem mom_nil (be : List ℚ) (m : ℕ) :
    Address.mom [] be m = List.replicate m 0 := by
  rw [mom_eq_range_coeff]
  apply eq_of_getD _ _ (by simp)
  intro n hn
  simp only [List.length_map, List.length_range] at hn
  rw [getD_map_range _ m n hn, List.getD_replicate _ hn, jacobiSeries_nil, map_zero]

/-- list × c: entry n = c × entry n -/
theorem getD_map_const_mul (l : List ℚ) (c : ℚ) (n : ℕ) :
    (l.map (c * ·)).getD n 0 = c * l.getD n 0 := by
  rcases Nat.lt_or_ge n l.length with h | h
  · rw [List.getD_eq_getElem _ _ (by simpa using h), List.getElem_map, List.getD_eq_getElem _ _ h]
  · rw [List.getD_eq_default _ _ (by simpa using h), List.getD_eq_default _ _ h, mul_zero]

end SunyaAxiom.Series

namespace Origami

open SunyaAxiom.Series

/-! ## 3. Euclid's division, z → ∞: one step; short, zero lists -/

/-- Steps' run, index unused
      n + 1 steps = n steps, start = first step's state -/
theorem foldl_range_succ_idx {σ : Type*} (F : σ → ℕ → σ) (hidx : ∀ st i j, F st i = F st j)
    (n : ℕ) (st : σ) : (List.range (n + 1)).foldl F st = (List.range n).foldl F (F st 0) := by
  rw [List.range_succ_eq_map, List.foldl_cons, List.foldl_map]
  congr 1
  funext a x
  exact hidx a (Nat.succ x) x

/-- division's run, abstract step F, state (quotients, remainder, stop): unstopped step: remainder ≥ 2 shorter
      |s| = |r| + 2 => run s = (q, r) :: run r -/
theorem foldl_step_cons
    (F : List (List ℚ × List ℚ) × List ℚ × Bool → ℕ → List (List ℚ × List ℚ) × List ℚ × Bool)
    (hstop : ∀ st i, st.2.2 = true → F st i = st)
    (hidx : ∀ st i j, F st i = F st j)
    (hacc : ∀ acc r i, F (acc, r, false) i = (acc ++ (F ([], r, false) i).1, (F ([], r, false) i).2))
    (hprog : ∀ r i, (F ([], r, false) i).2.2 = false → (F ([], r, false) i).2.1.length + 2 ≤ r.length)
    (hshort : ∀ r i, r.length ≤ 1 → (F ([], r, false) i).1 = [] ∧ (F ([], r, false) i).2.2 = true)
    (s r : List ℚ) (q : List ℚ × List ℚ) (hfirst : F ([], s, false) 0 = ([q], r, false))
    (hlen : s.length = r.length + 2) :
    ((List.range s.length).foldl F ([], s, false)).1 =
      q :: ((List.range r.length).foldl F ([], r, false)).1 := by
  have hacc' : ∀ acc X rem b i,
      F (acc ++ X, rem, b) i = (acc ++ (F (X, rem, b) i).1, (F (X, rem, b) i).2) := by
    intro acc X rem b i
    cases b with
    | true => rw [hstop _ i rfl, hstop _ i rfl]
    | false => rw [hacc (acc ++ X), hacc X, List.append_assoc]
  have hrun_acc : ∀ n acc X rem b, (List.range n).foldl F (acc ++ X, rem, b) =
      (acc ++ ((List.range n).foldl F (X, rem, b)).1, ((List.range n).foldl F (X, rem, b)).2) := by
    intro n
    induction n with
    | zero => intro acc X rem b; rfl
    | succ n ih =>
      intro acc X rem b
      rw [List.range_succ, List.foldl_append, List.foldl_append, List.foldl_cons, List.foldl_nil,
        List.foldl_cons, List.foldl_nil, ih]
      exact hacc' acc _ _ _ n
  have hrun_prog : ∀ n rem, ((List.range n).foldl F ([], rem, false)).2.2 = false →
      ((List.range n).foldl F ([], rem, false)).2.1.length + 2 * n ≤ rem.length := by
    intro n
    induction n with
    | zero => intro rem _; simp
    | succ n ih =>
      intro rem h
      rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil] at h ⊢
      have ihn := ih rem
      generalize (List.range n).foldl F ([], rem, false) = R at h ihn ⊢
      obtain ⟨A, rem', b⟩ := R
      cases b with
      | true => rw [hstop _ n rfl] at h; exact absurd h (by simp)
      | false =>
        have hb := ihn rfl
        rw [hacc] at h ⊢
        have hp := hprog rem' n h
        simp only at hb hp ⊢
        omega
  have hstab : ∀ rem, ((List.range (rem.length + 1)).foldl F ([], rem, false)).1 =
      ((List.range rem.length).foldl F ([], rem, false)).1 := by
    intro rem
    rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil]
    have hp := hrun_prog rem.length rem
    generalize (List.range rem.length).foldl F ([], rem, false) = R at hp ⊢
    obtain ⟨A, rem', b⟩ := R
    cases b with
    | true => rw [hstop _ _ rfl]
    | false =>
      have hp' := hp rfl
      simp only at hp'
      rw [hacc]
      simp only
      rw [(hshort rem' rem.length (by omega)).1, List.append_nil]
  rw [show s.length = r.length + 1 + 1 by omega, foldl_range_succ_idx F hidx, hfirst]
  have e := hrun_acc (r.length + 1) [q] [] r false
  rw [List.append_nil] at e
  rw [e]
  simp only
  rw [hstab]
  rfl

/-- Division's run, abstract step F
      stop kept, index unused
      first step stops, nothing appended => run: nothing appended
      every n -/
theorem foldl_step_stop
    (F : List (List ℚ × List ℚ) × List ℚ × Bool → ℕ → List (List ℚ × List ℚ) × List ℚ × Bool)
    (hstop : ∀ st i, st.2.2 = true → F st i = st)
    (hidx : ∀ st i j, F st i = F st j)
    (s r : List ℚ) (hfirst : F ([], s, false) 0 = ([], r, true)) (n : ℕ) :
    ((List.range n).foldl F ([], s, false)).1 = [] := by
  cases n with
  | zero => rfl
  | succ n =>
    rw [foldl_range_succ_idx F hidx, hfirst]
    have key : ∀ l : List ℕ, l.foldl F ([], r, true) = ([], r, true) := by
      intro l
      induction l with
      | nil => rfl
      | cons i l ih => rw [List.foldl_cons, hstop _ _ rfl, ih]
    rw [key]

/-- `crease` = series model's crease: length kept -/
theorem crease_length_hub (u : List ℚ) : (Origami.crease u).length = u.length :=
  SunyaAxiom.Series.crease_length u

/-- Euclid, s_0 ≠ 0, |s| ≥ 2: first quotient [v_1, v_0], remainder v_2, v_3, …
      v = J̇ s
      division s = first step :: division (remainder) -/
theorem division_cons (s : List ℚ) (hs : s.headD 0 ≠ 0) (hl : 2 ≤ s.length) :
    division s = ([(Origami.crease s).getD 1 0, (Origami.crease s).getD 0 0], (Origami.crease s).drop 2) ::
      division ((Origami.crease s).drop 2) := by
  obtain ⟨x, xs, rfl⟩ : ∃ x xs, s = x :: xs := by
    cases s with
    | nil => simp at hl
    | cons x xs => exact ⟨x, xs, rfl⟩
  have hx : x ≠ 0 := hs
  unfold division
  refine foldl_step_cons _ ?_ ?_ ?_ ?_ ?_ (x :: xs) ((Origami.crease (x :: xs)).drop 2) _ ?_ ?_
  · intro st i h
    simp [h]
  · intro st i j
    rfl
  · intro acc r i
    simp only [Bool.false_eq_true, ↓reduceIte]
    rcases hf : List.findIdx? (fun x => x != 0) r with _ | e
    · simp
    · simp only
      split_ifs <;> simp
  · intro r i h
    simp only [Bool.false_eq_true, ↓reduceIte] at h ⊢
    rcases hf : List.findIdx? (fun x => x != 0) r with _ | e
    · simp [hf] at h
    · simp only [hf, List.length_drop] at h ⊢
      by_cases hlt : r.length - e < e + 2
      · simp only [hlt, ↓reduceIte] at h
        exact absurd h (by simp)
      · simp only [hlt, ↓reduceIte, List.length_drop, crease_length_hub]
        omega
  · intro r i hr
    simp only [Bool.false_eq_true, ↓reduceIte]
    rcases hf : List.findIdx? (fun x => x != 0) r with _ | e
    · simp
    · have hlt : r.length - e < e + 2 := by omega
      simp [hlt]
  · simp only [Bool.false_eq_true, ↓reduceIte, List.findIdx?_cons, bne_iff_ne, ne_eq, hx,
      not_false_eq_true, List.drop_zero]
    have hxs : xs ≠ [] := by
      rintro rfl
      simp at hl
    simp [hxs, List.range_succ]
  · rw [List.length_drop, crease_length_hub]
    simp only [List.length_cons] at hl ⊢
    omega

/-- Euclid
      every term 0 => no quotient -/
theorem division_zero (s : List ℚ) (hs : ∀ x ∈ s, x = 0) : division s = [] := by
  unfold division
  refine foldl_step_stop _ ?_ ?_ s s ?_ _
  · intro st i h
    simp [h]
  · intro st i j
    rfl
  · have hn : List.findIdx? (fun x => x != 0) s = none := by
      rw [List.findIdx?_eq_none_iff]
      intro x hxs
      simp [hs x hxs]
    simp [hn]

/-- Euclid
      ≤ 1 term => no quotient -/
theorem division_short (s : List ℚ) (hs : s.length ≤ 1) : division s = [] := by
  unfold division
  refine foldl_step_stop _ ?_ ?_ s s ?_ _
  · intro st i h
    simp [h]
  · intro st i j
    rfl
  · simp only [Bool.false_eq_true, ↓reduceIte]
    rcases hf : List.findIdx? (fun x => x != 0) s with _ | e
    · simp
    · have hlt : s.length - e < e + 2 := by omega
      simp [hlt]

/-! ## 4. Euclid's quotients = J-fraction letters -/

/-- level's denominator 1 - α X - β X² S
      coefficient 0 = 1 -/
theorem jacobiLevel_coeff_zero (a b : ℚ) (S : PowerSeries ℚ) :
    PowerSeries.coeff 0 (1 - PowerSeries.C a * PowerSeries.X - PowerSeries.C b * PowerSeries.X ^ 2 * S) = 1 := by
  rw [PowerSeries.coeff_zero_eq_constantCoeff_apply, jacobiLevel_constantCoeff]

/-- level's denominator 1 - α X - β X² S
      coefficient 1 = -α -/
theorem jacobiLevel_coeff_one (a b : ℚ) (S : PowerSeries ℚ) :
    PowerSeries.coeff 1 (1 - PowerSeries.C a * PowerSeries.X - PowerSeries.C b * PowerSeries.X ^ 2 * S) = -a := by
  rw [map_sub, map_sub, mul_assoc, PowerSeries.coeff_C_mul, PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow_mul',
    PowerSeries.coeff_one, PowerSeries.coeff_one_X]
  simp

/-- level's denominator 1 - α X - β X² S
      coefficient j + 2 = -β S_j -/
theorem jacobiLevel_coeff_add_two (a b : ℚ) (S : PowerSeries ℚ) (j : ℕ) :
    PowerSeries.coeff (j + 2) (1 - PowerSeries.C a * PowerSeries.X - PowerSeries.C b * PowerSeries.X ^ 2 * S) =
      -(b * PowerSeries.coeff j S) := by
  rw [map_sub, map_sub, mul_assoc, PowerSeries.coeff_C_mul, PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow_mul',
    PowerSeries.coeff_one, PowerSeries.coeff_X]
  simp

/-- One step
      c ≠ 0, K ≥ 2: division (c × mom (α :: al) be K) = ([-α/c, 1/c], r) :: division r, r = (-β_0/c) × mom al be.tail (K - 2)
      quotient (z - α)/c -/
theorem division_mom_cons (a : ℚ) (al be : List ℚ) (c : ℚ) (hc : c ≠ 0) (K : ℕ) (hK : 2 ≤ K) :
    division ((Address.mom (a :: al) be K).map (c * ·)) =
      ([-(a / c), 1 / c], (Address.mom al be.tail (K - 2)).map ((-(be.headD 0) / c) * ·)) ::
        division ((Address.mom al be.tail (K - 2)).map ((-(be.headD 0) / c) * ·)) := by
  have hslen : ((Address.mom (a :: al) be K).map (c * ·)).length = K := by
    rw [List.length_map, Address.mom_length]
  have hsn : ∀ n < K, ((Address.mom (a :: al) be K).map (c * ·)).getD n 0 =
      c * PowerSeries.coeff n (jacobiSeries (a :: al) be 0) := by
    intro n hn
    rw [getD_map_const_mul, mom_getD_coeff _ _ _ _ hn]
  have hF0 : PowerSeries.coeff 0 (jacobiSeries (a :: al) be 0) = 1 := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff_apply, jacobiSeries_cons_constantCoeff]
  have hs0 : ((Address.mom (a :: al) be K).map (c * ·)).headD 0 ≠ 0 := by
    rwa [← getD_zero_headD, hsn 0 (by omega), hF0, mul_one]
  have hS : PowerSeries.constantCoeff (toPS ((Address.mom (a :: al) be K).map (c * ·))) ≠ 0 := by
    rwa [toPS_constantCoeff]
  have hcF : PowerSeries.constantCoeff (PowerSeries.C c * jacobiSeries (a :: al) be 0) ≠ 0 := by
    rwa [map_mul, PowerSeries.constantCoeff_C, jacobiSeries_cons_constantCoeff, mul_one]
  obtain ⟨e, he⟩ : PowerSeries.X ^ K ∣ toPS ((Address.mom (a :: al) be K).map (c * ·)) -
      PowerSeries.C c * jacobiSeries (a :: al) be 0 := by
    rw [PowerSeries.X_pow_dvd_iff]
    intro m hm
    rw [map_sub, toPS_coeff, hsn m hm, PowerSeries.coeff_C_mul, sub_self]
  have hmul := jacobiSeries_cons_mul a al be 0
  have hinvF : (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹ =
      PowerSeries.C c⁻¹ * (1 - PowerSeries.C a * PowerSeries.X -
        PowerSeries.C (be.headD 0) * PowerSeries.X ^ 2 * jacobiSeries al be.tail 0) := by
    rw [PowerSeries.inv_eq_iff_mul_eq_one hcF]
    have hcc : PowerSeries.C c⁻¹ * PowerSeries.C c = (1 : PowerSeries ℚ) := by
      rw [← map_mul, inv_mul_cancel₀ hc, map_one]
    linear_combination (PowerSeries.C c⁻¹ * PowerSeries.C c) * hmul + hcc
  have h1 := PowerSeries.mul_inv_cancel _ hS
  have h2 := PowerSeries.mul_inv_cancel _ hcF
  have key : (toPS ((Address.mom (a :: al) be K).map (c * ·)))⁻¹ -
      (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹ =
      PowerSeries.X ^ K * (-((toPS ((Address.mom (a :: al) be K).map (c * ·)))⁻¹ *
        (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹) * e) := by
    linear_combination (-((toPS ((Address.mom (a :: al) be K).map (c * ·)))⁻¹ *
      (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹)) * he +
      (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹ * h1 -
      (toPS ((Address.mom (a :: al) be K).map (c * ·)))⁻¹ * h2
  have hv : ∀ n < K, (Origami.crease ((Address.mom (a :: al) be K).map (c * ·))).getD n 0 =
      c⁻¹ * PowerSeries.coeff n (1 - PowerSeries.C a * PowerSeries.X -
        PowerSeries.C (be.headD 0) * PowerSeries.X ^ 2 * jacobiSeries al be.tail 0) := by
    intro n hn
    have hk := congrArg (PowerSeries.coeff n) key
    rw [map_sub, PowerSeries.coeff_X_pow_mul', ite_eq_right_iff.mpr (fun h => absurd h (by omega)),
      sub_eq_zero, hinvF, PowerSeries.coeff_C_mul] at hk
    rw [← hk]
    exact crease_coeff _ hs0 n (by omega)
  have hv0 : (Origami.crease ((Address.mom (a :: al) be K).map (c * ·))).getD 0 0 = 1 / c := by
    rw [hv 0 (by omega), jacobiLevel_coeff_zero, mul_one, one_div]
  have hv1 : (Origami.crease ((Address.mom (a :: al) be K).map (c * ·))).getD 1 0 = -(a / c) := by
    rw [hv 1 (by omega), jacobiLevel_coeff_one]
    ring
  have hvd : (Origami.crease ((Address.mom (a :: al) be K).map (c * ·))).drop 2 =
      (Address.mom al be.tail (K - 2)).map ((-(be.headD 0) / c) * ·) := by
    apply eq_of_getD _ _ (by rw [List.length_drop, crease_length_hub, hslen, List.length_map,
      Address.mom_length])
    intro j hj
    rw [List.length_drop, crease_length_hub, hslen] at hj
    rw [List.getD_eq_getElem?_getD, List.getElem?_drop, ← List.getD_eq_getElem?_getD,
      show 2 + j = j + 2 by ring, hv (j + 2) (by omega), jacobiLevel_coeff_add_two, getD_map_const_mul,
      mom_getD_coeff _ _ _ _ hj]
    ring
  rw [division_cons _ hs0 (by omega), hv0, hv1, hvd]

/-- Euclid's quotients = letters: λ_0 ≠ 0, λ_(i+1) = -1/(β_i λ_i), β_i ≠ 0 (i + 1 < |al|)
      every K: quotients, (1/λ_0) × mom al be K = [-(λ_i α_i), λ_i] = λ_i (z - α_i), i < min |al| (K/2) -/
theorem continuedFractionOf_mom (al be : List ℚ) (lam : ℕ → ℚ) (h0 : lam 0 ≠ 0)
    (hrec : ∀ i, i + 1 < al.length → lam (i + 1) = -1 / (be.getD i 0 * lam i))
    (hbe : ∀ i, i + 1 < al.length → be.getD i 0 ≠ 0) (K : ℕ) :
    continuedFractionOf ((Address.mom al be K).map ((lam 0)⁻¹ * ·)) =
      (List.range (min al.length (K / 2))).map fun i => [-(lam i * al.getD i 0), lam i] := by
  induction al generalizing be lam K with
  | nil =>
    rw [mom_nil, continuedFractionOf, division_zero _ (fun x hx => by
      obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
      rw [List.eq_of_mem_replicate hy, mul_zero])]
    simp
  | cons a al ih =>
    rcases Nat.lt_or_ge K 2 with hK | hK
    · rw [continuedFractionOf, division_short _ (by rw [List.length_map, Address.mom_length]; omega),
        show K / 2 = 0 by omega]
      simp
    · have hcf : ∀ t, (division t).map Prod.fst = continuedFractionOf t := fun t => rfl
      have hR : (List.range (min (a :: al).length (K / 2))).map
            (fun i => [-(lam i * (a :: al).getD i 0), lam i]) =
          [-(lam 0 * a), lam 0] :: (List.range (min al.length ((K - 2) / 2))).map
            (fun i => [-(lam (i + 1) * al.getD i 0), lam (i + 1)]) := by
        rw [show min (a :: al).length (K / 2) = min al.length ((K - 2) / 2) + 1 by
          rw [List.length_cons]; omega, List.range_succ_eq_map, List.map_cons, List.map_map]
        rfl
      rw [hR]
      show (division ((Address.mom (a :: al) be K).map ((lam 0)⁻¹ * ·))).map Prod.fst = _
      rw [division_mom_cons a al be _ (inv_ne_zero h0) K hK, List.map_cons, hcf]
      refine List.cons_eq_cons.mpr ⟨?_, ?_⟩
      · show [-(a / (lam 0)⁻¹), 1 / (lam 0)⁻¹] = [-(lam 0 * a), lam 0]
        rw [div_inv_eq_mul, one_div, inv_inv, mul_comm]
      · cases al with
        | nil =>
          rw [mom_nil, continuedFractionOf, division_zero _ (fun x hx => by
            obtain ⟨y, hy, rfl⟩ := List.mem_map.mp hx
            rw [List.eq_of_mem_replicate hy, mul_zero])]
          simp
        | cons a' al' =>
          have hb0 : be.getD 0 0 ≠ 0 := hbe 0 (by simp)
          have hlam1 : lam 1 ≠ 0 := by
            rw [hrec 0 (by simp)]
            exact div_ne_zero (by norm_num) (mul_ne_zero hb0 h0)
          have hscale : -(be.headD 0) / (lam 0)⁻¹ = (lam 1)⁻¹ := by
            rw [hrec 0 (by simp), ← getD_zero_headD]
            field_simp
          rw [hscale]
          refine (ih be.tail (fun i => lam (i + 1)) hlam1 ?_ ?_ (K - 2)).trans rfl
          · intro i hi
            show lam (i + 1 + 1) = -1 / (be.tail.getD i 0 * lam (i + 1))
            rw [Origami.tail_getD]
            exact hrec (i + 1) (by simpa using hi)
          · intro i hi
            rw [Origami.tail_getD]
            exact hbe (i + 1) (by simpa using hi)

/-- s_0 = 1: λ_0 = 1 => quotients, mom al be K = [-(λ_i α_i), λ_i], i < min |al| (K/2)
      every K -/
theorem continuedFractionOf_mom_one (al be : List ℚ) (lam : ℕ → ℚ) (h0 : lam 0 = 1)
    (hrec : ∀ i, i + 1 < al.length → lam (i + 1) = -1 / (be.getD i 0 * lam i))
    (hbe : ∀ i, i + 1 < al.length → be.getD i 0 ≠ 0) (K : ℕ) :
    continuedFractionOf (Address.mom al be K) =
      (List.range (min al.length (K / 2))).map fun i => [-(lam i * al.getD i 0), lam i] := by
  have h := continuedFractionOf_mom al be lam (by rw [h0]; exact one_ne_zero) hrec hbe K
  rw [h0, inv_one] at h
  rwa [show (Address.mom al be K).map ((1 : ℚ) * ·) = Address.mom al be K by simp] at h

/-- `leadingScalars be n`, entry i < n = λ_i: λ_0 = 1, λ_(i+1) = -1/(β_i λ_i) -/
theorem leadingScalars_getD (be : List ℚ) (lam : ℕ → ℚ) (h0 : lam 0 = 1)
    (hrec : ∀ i, lam (i + 1) = -1 / (be.getD i 0 * lam i)) (n i : ℕ) (hi : i < n) :
    (leadingScalars be n).getD i 0 = lam i := by
  have key : ∀ m, ((List.range m).foldl
        (fun acc i => acc ++ [-1 / (be.getD i 0 * acc.getD i 0)]) [1]).length = m + 1 ∧
      ∀ i ≤ m, ((List.range m).foldl
        (fun acc i => acc ++ [-1 / (be.getD i 0 * acc.getD i 0)]) [1]).getD i 0 = lam i := by
    intro m
    induction m with
    | zero =>
      refine ⟨rfl, fun i hi => ?_⟩
      obtain rfl : i = 0 := by omega
      simp [h0]
    | succ m ih =>
      obtain ⟨hl, he⟩ := ih
      rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil]
      refine ⟨by rw [List.length_append, hl, List.length_singleton], fun i hi => ?_⟩
      rcases Nat.lt_or_ge i (m + 1) with h | h
      · rw [List.getD_append _ _ _ _ (by omega), he i (by omega)]
      · obtain rfl : i = m + 1 := by omega
        rw [List.getD_append_right _ _ _ _ (by omega), hl, Nat.sub_self, he m le_rfl, hrec m]
        rfl
  unfold leadingScalars
  exact (key (n - 1)).2 i (by omega)

/-- hub's convention (s_0 = 1): quotient i + 1 = λ_(i+1) (z - α_i), λ = `leadingScalars be |al|`
      β_i ≠ 0, i + 1 < |al|
      every K -/
theorem continuedFractionOf_mom_leading (al be : List ℚ)
    (hbe : ∀ i, i + 1 < al.length → be.getD i 0 ≠ 0) (K : ℕ) :
    continuedFractionOf (Address.mom al be K) =
      (List.range (min al.length (K / 2))).map fun i =>
        [-((leadingScalars be al.length).getD i 0 * al.getD i 0), (leadingScalars be al.length).getD i 0] := by
  set lam : ℕ → ℚ := fun i => Nat.rec (motive := fun _ => ℚ) 1 (fun j l => -1 / (be.getD j 0 * l)) i
    with hlam
  have h0 : lam 0 = 1 := rfl
  have hrec : ∀ i, lam (i + 1) = -1 / (be.getD i 0 * lam i) := fun i => rfl
  rw [continuedFractionOf_mom_one al be lam h0 (fun i _ => hrec i) hbe K]
  refine List.map_congr_left fun i hi => ?_
  rw [List.mem_range] at hi
  rw [leadingScalars_getD be lam h0 hrec al.length i (by omega)]

/-- betas ≠ 0, level < |al| - 1: finite check -/
theorem betas_ne_zero_of_all (al be : List ℚ)
    (h : ((List.range (al.length - 1)).all fun i => be.getD i 0 != 0) = true) :
    ∀ i, i + 1 < al.length → be.getD i 0 ≠ 0 := by
  intro i hi
  have := List.all_eq_true.mp h i (List.mem_range.mpr (by omega))
  simpa using this

end Origami

namespace Address

open SunyaAxiom.Series

/-- Catalan series, ℚ
      `Origami.catalanZ` mapped -/
local notation "Cq" => PowerSeries.map (Int.castRingHom ℚ) Origami.catalanZ

/-! ## 5. Catalan family: tails G (1 - α X - β X² G) = 1 -/

/-- C = 1 + X C², ℚ (`Origami.catalanZ_eq`) -/
theorem catalanQ_eq : Cq = 1 + PowerSeries.X * Cq ^ 2 := by
  have h := congrArg (PowerSeries.map (Int.castRingHom ℚ)) Origami.catalanZ_eq
  simpa only [map_add, map_mul, map_pow, map_one, PowerSeries.map_X] using h

/-- C, ℚ
      coefficient n = C(n) -/
theorem catalanQ_coeff (n : ℕ) :
    PowerSeries.coeff n Cq = ((catalan n : ℕ) : ℚ) := by
  rw [PowerSeries.coeff_map, Origami.catalanZ, PowerSeries.coeff_map, PowerSeries.catalanSeries_coeff]
  simp

/-- C², ℚ
      coefficient n = C(n + 1) -/
theorem catalanQ_sq_coeff (n : ℕ) :
    PowerSeries.coeff n (Cq ^ 2) = ((catalan (n + 1) : ℕ) : ℚ) := by
  have h := congrArg (PowerSeries.coeff (n + 1)) catalanQ_eq
  rw [map_add, PowerSeries.coeff_one, PowerSeries.coeff_succ_X_mul, catalanQ_coeff] at h
  simpa using h.symm

/-- tail α = 2, β = 1: C² (1 - 2X - X² C²) = 1 (`Origami.catalan_step_identity`) -/
theorem catalanSq_level :
    Cq ^ 2 * (1 - PowerSeries.C 2 * PowerSeries.X - PowerSeries.C 1 * PowerSeries.X ^ 2 * Cq ^ 2) = 1 := by
  have h := Origami.catalan_step_identity PowerSeries.X Cq catalanQ_eq
  rw [map_one, show PowerSeries.C (2 : ℚ) = 2 from map_ofNat _ 2]
  linear_combination h

/-- level α = 1, β = 1, tail C²: C (1 - X - X² C²) = 1 (`Origami.catalan_first_identity`) -/
theorem catalan_level :
    Cq * (1 - PowerSeries.C 1 * PowerSeries.X - PowerSeries.C 1 * PowerSeries.X ^ 2 * Cq ^ 2) = 1 := by
  have h := Origami.catalan_first_identity PowerSeries.X Cq catalanQ_eq
  rw [map_one]
  linear_combination h

/-- Σ C(2n, n) Xⁿ = d/dX (X C)
      X C = X + (X C)² => B (1 - 2X C) = 1 -/
theorem centralBinomQ_mul :
    (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ)) * (1 - 2 * PowerSeries.X * Cq) = 1 := by
  have hu2 : PowerSeries.X * Cq = PowerSeries.X + (PowerSeries.X * Cq) ^ 2 := by
    linear_combination PowerSeries.X * catalanQ_eq
  have hB : (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ)) =
      PowerSeries.derivative (R := ℚ) (PowerSeries.X * Cq) := by
    ext n
    rw [PowerSeries.coeff_mk, PowerSeries.coeff_derivative, PowerSeries.coeff_succ_X_mul, catalanQ_coeff,
      ← succ_mul_catalan_eq_centralBinom]
    push_cast
    ring
  have hd : PowerSeries.derivative (R := ℚ) (PowerSeries.X * Cq) =
      1 + 2 * (PowerSeries.X * Cq) * PowerSeries.derivative (R := ℚ) (PowerSeries.X * Cq) := by
    conv_lhs => rw [hu2]
    rw [map_add, PowerSeries.derivative_X, PowerSeries.derivative_pow, show (2 - 1 : ℕ) = 1 from rfl, pow_one]
    push_cast
    ring
  rw [hB]
  linear_combination hd

/-- level α = 2, β = 2, tail C²: B (1 - 2X - 2X² C²) = 1 -/
theorem centralBinom_level :
    (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ)) *
      (1 - PowerSeries.C 2 * PowerSeries.X - PowerSeries.C 2 * PowerSeries.X ^ 2 * Cq ^ 2) = 1 := by
  rw [show PowerSeries.C (2 : ℚ) = 2 from map_ofNat _ 2]
  linear_combination centralBinomQ_mul +
    (2 * PowerSeries.X * PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ)) * catalanQ_eq

/-- aerated Catalan A = C(X²): A (1 - 0 X - X² A) = 1 -/
theorem aerated_level :
    PowerSeries.expand 2 two_ne_zero Cq * (1 - PowerSeries.C 0 * PowerSeries.X -
      PowerSeries.C 1 * PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq) = 1 := by
  have h := congrArg (PowerSeries.expand 2 two_ne_zero) catalanQ_eq
  simp only [map_add, map_mul, map_pow, map_one, PowerSeries.expand_X] at h
  rw [map_zero, map_one]
  linear_combination h

/-- aerated Catalan
      coefficient n = C(n/2) (n even), 0 (n odd) -/
theorem aerated_coeff (n : ℕ) : PowerSeries.coeff n (PowerSeries.expand 2 two_ne_zero Cq) =
    if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0 := by
  rw [PowerSeries.coeff_expand, catalanQ_coeff]
  simp only [Nat.dvd_iff_mod_eq_zero]

/-- ωS = A(X/2): ωS (1 - 0 X - X²/4 ωS) = 1 -/
theorem omegaS_level :
    PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.expand 2 two_ne_zero Cq) * (1 - PowerSeries.C 0 * PowerSeries.X -
      PowerSeries.C (1 / 4) * PowerSeries.X ^ 2 *
        PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.expand 2 two_ne_zero Cq)) = 1 := by
  have h := congrArg (PowerSeries.expand 2 two_ne_zero) catalanQ_eq
  simp only [map_add, map_mul, map_pow, map_one, PowerSeries.expand_X] at h
  have h' := congrArg (PowerSeries.rescale (1 / 2 : ℚ)) h
  simp only [map_add, map_mul, map_pow, map_one, PowerSeries.rescale_X] at h'
  have c2 : PowerSeries.C (1 / 2 : ℚ) ^ 2 = PowerSeries.C (1 / 4) := by
    rw [← map_pow]
    norm_num
  rw [map_zero]
  set R := PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.expand 2 two_ne_zero Cq)
  linear_combination h' + (PowerSeries.X ^ 2 * R ^ 2) * c2

/-- G3 = C(X/2)²: G3 (1 - X - X²/4 G3) = 1 -/
theorem G3_level :
    PowerSeries.rescale (1 / 2 : ℚ) (Cq ^ 2) * (1 - PowerSeries.C 1 * PowerSeries.X -
      PowerSeries.C (1 / 4) * PowerSeries.X ^ 2 * PowerSeries.rescale (1 / 2 : ℚ) (Cq ^ 2)) = 1 := by
  have h := congrArg (PowerSeries.rescale (1 / 2 : ℚ))
    (Origami.catalan_step_identity PowerSeries.X Cq catalanQ_eq)
  simp only [map_sub, map_mul, map_pow, map_one, PowerSeries.rescale_X, map_ofNat] at h
  have c1 : PowerSeries.C (1 / 2 : ℚ) * 2 = 1 := by
    rw [← map_ofNat PowerSeries.C 2, ← map_mul]
    norm_num
  have c2 : PowerSeries.C (1 / 2 : ℚ) ^ 2 = PowerSeries.C (1 / 4) := by
    rw [← map_pow]
    norm_num
  rw [map_one, map_pow]
  set R := PowerSeries.rescale (1 / 2 : ℚ) Cq
  linear_combination h + (PowerSeries.X * R ^ 2) * c1 + (PowerSeries.X ^ 2 * R ^ 4) * c2

/-- G1 = B(X/2): G1 (1 - X - X²/2 G3) = 1 -/
theorem G1_level :
    PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ)) *
      (1 - PowerSeries.C 1 * PowerSeries.X - PowerSeries.C (1 / 2) * PowerSeries.X ^ 2 *
        PowerSeries.rescale (1 / 2 : ℚ) (Cq ^ 2)) = 1 := by
  have hb := congrArg (PowerSeries.rescale (1 / 2 : ℚ)) centralBinomQ_mul
  have hc := congrArg (PowerSeries.rescale (1 / 2 : ℚ)) catalanQ_eq
  simp only [map_sub, map_mul, map_pow, map_one, map_add, PowerSeries.rescale_X, map_ofNat] at hb hc
  have c1 : PowerSeries.C (1 / 2 : ℚ) * 2 = 1 := by
    rw [← map_ofNat PowerSeries.C 2, ← map_mul]
    norm_num
  rw [map_one, map_pow]
  set R := PowerSeries.rescale (1 / 2 : ℚ) Cq
  set G := PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ))
  linear_combination hb + (G * PowerSeries.X * R) * c1 + (G * PowerSeries.X) * hc

/-! ## 6. Catalan family: window laws, every length; constant tail, truncation -/

/-- mom
      first |al| - 1 betas equal (finite check) => same list -/
theorem mom_congr_beta_of_all (al be be' : List ℚ) (m : ℕ)
    (h : ((List.range (al.length - 1)).all fun i => be.getD i 0 == be'.getD i 0) = true) :
    mom al be m = mom al be' m := by
  refine mom_congr_beta al be be' m fun i hi => ?_
  have := List.all_eq_true.mp h i (List.mem_range.mpr (by omega))
  simpa using this

/-- ॐ.1.1,(1,2), Catalan
      mom (1, 2, …, 2) (1, …, 1) N = C(n), n < N
      L + 1 levels, N ≤ 2(L + 1)
      every L, N -/
theorem mom_catalan_every (L N : ℕ) (hN : N ≤ 2 * (L + 1)) :
    mom (1 :: List.replicate L 2) (List.replicate (L + 1) 1) N =
      (List.range N).map fun n => ((catalan n : ℕ) : ℚ) := by
  rw [mom_eq_of_jacobiSeries _ _ (Cq ^ 2) Cq ?_ N (by simp only [List.length_cons, List.length_replicate]; omega)]
  · exact List.map_congr_left fun n _ => catalanQ_coeff n
  · rw [show List.replicate (L + 1) (1 : ℚ) = 1 :: List.replicate L 1 from rfl, jacobiSeries_cons]
    simp only [List.headD_cons, List.tail_cons]
    rw [jacobiSeries_replicate_fixed 2 1 _ catalanSq_level L]
    exact (PowerSeries.inv_eq_iff_mul_eq_one
      (by rw [jacobiLevel_constantCoeff]; exact one_ne_zero)).mpr catalan_level

/-- ॐ.1.(2,1), C(n + 1): mom (2, …, 2) (1, …, 1) N = C(n + 1), n < N
      N ≤ 2(L + 1)
      every L, N -/
theorem mom_catalan_succ_every (L N : ℕ) (hN : N ≤ 2 * (L + 1)) :
    mom (List.replicate (L + 1) 2) (List.replicate (L + 1) 1) N =
      (List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ) := by
  rw [mom_eq_of_jacobiSeries _ _ (Cq ^ 2) (Cq ^ 2) (jacobiSeries_replicate_fixed 2 1 _ catalanSq_level (L + 1)) N
    (by simp only [List.length_replicate]; omega)]
  exact List.map_congr_left fun n _ => catalanQ_sq_coeff n

/-- ॐ.1,0|2,3,5.2,2,(2,1), C(2n, n)
      mom (2, …, 2) (2, 1, …, 1) N = C(2n, n), n < N
      N ≤ 2(L + 1)
      every L, N -/
theorem mom_centralBinom_every (L N : ℕ) (hN : N ≤ 2 * (L + 1)) :
    mom (List.replicate (L + 1) 2) (2 :: List.replicate L 1) N =
      (List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) := by
  rw [mom_eq_of_jacobiSeries _ _ (Cq ^ 2) (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ)) ?_ N
    (by simp only [List.length_replicate]; omega)]
  · exact List.map_congr_left fun n _ => PowerSeries.coeff_mk _ _
  · rw [show List.replicate (L + 1) (2 : ℚ) = 2 :: List.replicate L 2 from rfl, jacobiSeries_cons]
    simp only [List.headD_cons, List.tail_cons]
    rw [jacobiSeries_replicate_fixed 2 1 _ catalanSq_level L]
    exact (PowerSeries.inv_eq_iff_mul_eq_one
      (by rw [jacobiLevel_constantCoeff]; exact one_ne_zero)).mpr centralBinom_level

/-- ॐ.(0,1), aerated Catalan
      mom (0, …, 0) (1, …, 1) N = C(n/2) (n even), 0 (n odd), n < N
      N ≤ 2(L + 1)
      every L, N -/
theorem mom_aerated_every (L N : ℕ) (hN : N ≤ 2 * (L + 1)) :
    mom (List.replicate (L + 1) 0) (List.replicate (L + 1) 1) N =
      (List.range N).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0 := by
  rw [mom_eq_of_jacobiSeries _ _ _ _ (jacobiSeries_replicate_fixed 0 1 _ aerated_level (L + 1)) N
    (by simp only [List.length_replicate]; omega)]
  exact List.map_congr_left fun n _ => aerated_coeff n

/-- ॐ.(0,1).0,1/4,…, ωS
      mom (0, …, 0) (1/4, …, 1/4) N = (C(n/2) (n even), 0 (n odd))/2ⁿ, n < N
      N ≤ 2(L + 1)
      every L, N -/
theorem mom_omegaS_every (L N : ℕ) (hN : N ≤ 2 * (L + 1)) :
    mom (List.replicate (L + 1) 0) (List.replicate (L + 1) (1 / 4)) N =
      (List.range N).map fun n => (if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) / 2 ^ n := by
  rw [mom_eq_of_jacobiSeries _ _ _ _ (jacobiSeries_replicate_fixed 0 (1 / 4) _ omegaS_level (L + 1)) N
    (by simp only [List.length_replicate]; omega)]
  exact List.map_congr_left fun n _ => by
    rw [PowerSeries.coeff_rescale, aerated_coeff, one_div, inv_pow, div_eq_inv_mul]

/-- ॐ.1/4×1.1,1/4,…, G3: mom (1, …, 1) (1/4, …, 1/4) N = C(n + 1)/2ⁿ, n < N
      N ≤ 2(L + 1)
      every L, N -/
theorem mom_catalanSuccHalf_every (L N : ℕ) (hN : N ≤ 2 * (L + 1)) :
    mom (List.replicate (L + 1) 1) (List.replicate (L + 1) (1 / 4)) N =
      (List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n := by
  rw [mom_eq_of_jacobiSeries _ _ _ _ (jacobiSeries_replicate_fixed 1 (1 / 4) _ G3_level (L + 1)) N
    (by simp only [List.length_replicate]; omega)]
  exact List.map_congr_left fun n _ => by
    rw [PowerSeries.coeff_rescale, catalanQ_sq_coeff, one_div, inv_pow, div_eq_inv_mul]

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,…, G1: mom (1, …, 1) (1/2, 1/4, …, 1/4) N = C(2n, n)/2ⁿ, n < N
      N ≤ 2(L + 1)
      every L, N -/
theorem mom_centralBinomHalf_every (L N : ℕ) (hN : N ≤ 2 * (L + 1)) :
    mom (List.replicate (L + 1) 1) ((1 / 2) :: List.replicate L (1 / 4)) N =
      (List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n := by
  rw [mom_eq_of_jacobiSeries _ _ (PowerSeries.rescale (1 / 2 : ℚ) (Cq ^ 2))
    (PowerSeries.rescale (1 / 2 : ℚ) (PowerSeries.mk fun n => ((Nat.centralBinom n : ℕ) : ℚ))) ?_ N
    (by simp only [List.length_replicate]; omega)]
  · exact List.map_congr_left fun n _ => by
      rw [PowerSeries.coeff_rescale, PowerSeries.coeff_mk, one_div, inv_pow, div_eq_inv_mul]
  · rw [show List.replicate (L + 1) (1 : ℚ) = 1 :: List.replicate L 1 from rfl, jacobiSeries_cons]
    simp only [List.headD_cons, List.tail_cons]
    rw [jacobiSeries_replicate_fixed 1 (1 / 4) _ G3_level L]
    exact (PowerSeries.inv_eq_iff_mul_eq_one
      (by rw [jacobiLevel_constantCoeff]; exact one_ne_zero)).mpr G1_level

/-! ### Window laws, hub's lengths: every-length law, L = 11 (12 levels), N = 24 -/

/-- ॐ.1,0|2,3,5.2,2,(2,1)
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_8774def2a4c0a410 : (mom [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
      [2, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 24).map (fun m => (1 : Rat) * m) = fc_8774def2a4c0a410_data := by
  rw [mom_congr_beta_of_all _ _ (2 :: List.replicate 11 1) 24 (by decide +kernel),
    show ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List ℚ) = List.replicate (11 + 1) 2 from rfl,
    mom_centralBinom_every 11 24 (by norm_num)]
  simp only [Nat.centralBinom_eq_two_mul_choose, Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.1.1,(1,2)
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_4660df366cb2a7cf : (mom [1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
      [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 24).map (fun m => (1 : Rat) * m) = fc_4660df366cb2a7cf_data := by
  rw [mom_congr_beta_of_all _ _ (List.replicate (11 + 1) 1) 24 (by decide +kernel),
    show ([1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List ℚ) = 1 :: List.replicate 11 2 from rfl,
    mom_catalan_every 11 24 (by norm_num)]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.(0,1)
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_9c31f8246d0a0889 : (mom [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
      [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 24).map (fun m => (1 : Rat) * m) = fc_9c31f8246d0a0889_data := by
  rw [mom_congr_beta_of_all _ _ (List.replicate (11 + 1) 1) 24 (by decide +kernel),
    show ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] : List ℚ) = List.replicate (11 + 1) 0 from rfl,
    mom_aerated_every 11 24 (by norm_num)]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- Catalan check
      alpha 0, beta 1: 1, 0, 1, 0, 2, 0, 5 -/
theorem moments_small :
    mom [0, 0, 0, 0] [1, 1, 1] 7 = [1, 0, 1, 0, 2, 0, 5] := by
  rw [mom_congr_beta_of_all _ _ (List.replicate (3 + 1) 1) 7 (by decide +kernel),
    show ([0, 0, 0, 0] : List ℚ) = List.replicate (3 + 1) 0 from rfl, mom_aerated_every 3 7 (by norm_num)]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.(0,1).0,1/4,0,1/4,0,1/4…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_39b4af439e940e01 : (mom [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
      [1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4] 24).map (fun m => (1 : Rat) * m) = fc_39b4af439e940e01_data := by
  rw [mom_congr_beta_of_all _ _ (List.replicate (11 + 1) (1 / 4)) 24 (by decide +kernel),
    show ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] : List ℚ) = List.replicate (11 + 1) 0 from rfl,
    mom_omegaS_every 11 24 (by norm_num)]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_9b26c7c4d6ada267 : (mom [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
      [1/2, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4] 24).map (fun m => (1 : Rat) * m) = fc_9b26c7c4d6ada267_data := by
  rw [mom_congr_beta_of_all _ _ ((1 / 2) :: List.replicate 11 (1 / 4)) 24 (by decide +kernel),
    show ([1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] : List ℚ) = List.replicate (11 + 1) 1 from rfl,
    mom_centralBinomHalf_every 11 24 (by norm_num)]
  simp only [Nat.centralBinom_eq_two_mul_choose, Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.1/4×1.1,1/4,1,1/4,1,1/4…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_118a069c291bad4b : (mom [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
      [1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4, 1/4] 24).map (fun m => (1 : Rat) * m) = fc_118a069c291bad4b_data := by
  rw [mom_congr_beta_of_all _ _ (List.replicate (11 + 1) (1 / 4)) 24 (by decide +kernel),
    show ([1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] : List ℚ) = List.replicate (11 + 1) 1 from rfl,
    mom_catalanSuccHalf_every 11 24 (by norm_num)]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.1.(2,1)
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_e9a4696cf1dd2dee : (mom [2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]
      [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 24).map (fun m => (1 : Rat) * m) = fc_e9a4696cf1dd2dee_data := by
  rw [mom_congr_beta_of_all _ _ (List.replicate (11 + 1) 1) 24 (by decide +kernel),
    show ([2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2] : List ℚ) = List.replicate (11 + 1) 2 from rfl,
    mom_catalan_succ_every 11 24 (by norm_num)]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

end Address

namespace SunyaAxiom.Series

/-! ## 7. Constant tail = quadratic; moment lists, every length -/

/-- jacobiMoments al be n = mom al' be n: |al'| = (n + 1)/2, entries < (n + 1)/2 equal -/
theorem jacobiMoments_eq_mom_of (al al' be : List ℚ) (n : ℕ) (hlen : al'.length = (n + 1) / 2)
    (h : ∀ i < (n + 1) / 2, al.getD i 0 = al'.getD i 0) :
    Origami.jacobiMoments al be n = Address.mom al' be n := by
  rw [jacobiMoments_eq_mom]
  congr 1
  apply eq_of_getD _ _ (by rw [List.length_map, List.length_range, hlen])
  intro i hi
  rw [List.length_map, List.length_range] at hi
  rw [getD_map_range _ _ i hi, h i hi]

end SunyaAxiom.Series

namespace Address

open SunyaAxiom.Series

/-- Catalan series, ℚ
      `Origami.catalanZ` mapped -/
local notation "Cq" => PowerSeries.map (Int.castRingHom ℚ) Origami.catalanZ

/-! ## 8. Catalan family: Euclid's quotients, every length (quotients, constant tail) -/

/-- (-1)^(i + 1) = -1/(1 × (-1)^i) -/
theorem neg_one_pow_succ_div (i : ℕ) :
    ((-1 : ℚ) ^ (i + 1)) = -1 / (1 * (-1) ^ i) := by
  rcases Nat.even_or_odd i with he | ho
  · rw [he.neg_one_pow, he.add_one.neg_one_pow]
    norm_num
  · rw [ho.neg_one_pow, ho.add_one.neg_one_pow]
    norm_num

/-- ॐ.1.1,(1,2), Catalan
      Euclid's quotients, first N terms: z - 1
      (-1)^i (z - 2), 0 < i < N/2
      every N -/
theorem cf_catalan_every (N : ℕ) :
    Origami.continuedFractionOf ((List.range N).map fun n => ((catalan n : ℕ) : ℚ)) =
      (List.range (N / 2)).map fun i => if i = 0 then [-1, 1] else [2 * (-1) ^ (i + 1), (-1) ^ i] := by
  rw [← mom_catalan_every N N (by omega),
    Origami.continuedFractionOf_mom_one _ _ (fun i => (-1) ^ i) (by simp) (fun i hi => ?_) (fun i hi => ?_) N,
    show min (1 :: List.replicate N (2 : ℚ)).length (N / 2) = N / 2 by
      simp only [List.length_cons, List.length_replicate]; omega]
  · refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    rcases i with _ | i
    · simp
    · rw [List.getD_cons_succ, List.getD_replicate _ (by omega)]
      simp only [Nat.add_one_ne_zero, ↓reduceIte]
      exact List.cons_eq_cons.mpr ⟨by ring, rfl⟩
  · simp only [List.length_cons, List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    exact neg_one_pow_succ_div i
  · simp only [List.length_cons, List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    norm_num

/-- ॐ.1.(2,1), C(n + 1): Euclid's quotients, first N terms: (-1)^i (z - 2), i < N/2
      every N -/
theorem cf_catalan_succ_every (N : ℕ) :
    Origami.continuedFractionOf ((List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ)) =
      (List.range (N / 2)).map fun i => [2 * (-1) ^ (i + 1), (-1) ^ i] := by
  rw [← mom_catalan_succ_every N N (by omega),
    Origami.continuedFractionOf_mom_one _ _ (fun i => (-1) ^ i) (by simp) (fun i hi => ?_) (fun i hi => ?_) N,
    show min (List.replicate (N + 1) (2 : ℚ)).length (N / 2) = N / 2 by
      simp only [List.length_replicate]; omega]
  · refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    rw [List.getD_replicate _ (by omega)]
    exact List.cons_eq_cons.mpr ⟨by ring, rfl⟩
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    exact neg_one_pow_succ_div i
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    norm_num

/-- ॐ.1,0|2,3,5.2,2,(2,1), C(2n, n)
      Euclid's quotients, first N terms: z - 2
      -(z - 2)/2 (i odd), 2(z - 2) (i even), i < N/2
      every N -/
theorem cf_centralBinom_every (N : ℕ) :
    Origami.continuedFractionOf ((List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ)) =
      (List.range (N / 2)).map fun i =>
        if i = 0 then [-2, 1] else if i % 2 = 1 then [1, -1 / 2] else [-4, 2] := by
  rw [← mom_centralBinom_every N N (by omega),
    Origami.continuedFractionOf_mom_one _ _ (fun i => if i = 0 then 1 else if i % 2 = 1 then -1 / 2 else 2)
      (by simp) (fun i hi => ?_) (fun i hi => ?_) N,
    show min (List.replicate (N + 1) (2 : ℚ)).length (N / 2) = N / 2 by
      simp only [List.length_replicate]; omega]
  · refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    rw [List.getD_replicate _ (by omega)]
    rcases i with _ | i
    · norm_num
    · rcases Nat.mod_two_eq_zero_or_one (i + 1) with h | h <;> norm_num [h]
  · simp only [List.length_replicate] at hi
    rcases i with _ | i
    · norm_num
    · rw [List.getD_cons_succ, List.getD_replicate _ (by omega)]
      rcases Nat.mod_two_eq_zero_or_one (i + 1) with h | h
      · have h2 : (i + 1 + 1) % 2 = 1 := by omega
        norm_num [h, h2]
      · have h2 : (i + 1 + 1) % 2 = 0 := by omega
        norm_num [h, h2]
  · simp only [List.length_replicate] at hi
    rcases i with _ | i
    · norm_num
    · rw [List.getD_cons_succ, List.getD_replicate _ (by omega)]
      norm_num

/-- ॐ.(0,1), aerated Catalan
      Euclid's quotients, first N terms: (-1)^i z, i < N/2
      every N -/
theorem cf_aerated_every (N : ℕ) :
    Origami.continuedFractionOf ((List.range N).map fun n =>
      if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) =
      (List.range (N / 2)).map fun i => [0, (-1) ^ i] := by
  rw [← mom_aerated_every N N (by omega),
    Origami.continuedFractionOf_mom_one _ _ (fun i => (-1) ^ i) (by simp) (fun i hi => ?_) (fun i hi => ?_) N,
    show min (List.replicate (N + 1) (0 : ℚ)).length (N / 2) = N / 2 by
      simp only [List.length_replicate]; omega]
  · refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    rw [List.getD_replicate _ (by omega)]
    simp
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    exact neg_one_pow_succ_div i
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    norm_num

/-- ॐ.(0,1).0,1/4,…, ωS
      Euclid's quotients, first N terms: z (i even), -4z (i odd), i < N/2
      every N -/
theorem cf_omegaS_every (N : ℕ) :
    Origami.continuedFractionOf ((List.range N).map fun n =>
      (if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) / 2 ^ n) =
      (List.range (N / 2)).map fun i => if i % 2 = 0 then [0, 1] else [0, -4] := by
  rw [← mom_omegaS_every N N (by omega),
    Origami.continuedFractionOf_mom_one _ _ (fun i => if i % 2 = 0 then 1 else -4) (by simp)
      (fun i hi => ?_) (fun i hi => ?_) N,
    show min (List.replicate (N + 1) (0 : ℚ)).length (N / 2) = N / 2 by
      simp only [List.length_replicate]; omega]
  · refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    rw [List.getD_replicate _ (by omega)]
    rcases Nat.mod_two_eq_zero_or_one i with h | h <;> norm_num [h]
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    rcases Nat.mod_two_eq_zero_or_one i with h | h
    · have h2 : (i + 1) % 2 = 1 := by omega
      norm_num [h, h2]
    · have h2 : (i + 1) % 2 = 0 := by omega
      norm_num [h, h2]
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    norm_num

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,…, G1 = C(2n, n)/2ⁿ: Euclid's quotients, first N terms: z - 1
      -2(z - 1) (i odd), 2(z - 1) (i even), i < N/2
      every N -/
theorem cf_centralBinomHalf_every (N : ℕ) :
    Origami.continuedFractionOf ((List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n) =
      (List.range (N / 2)).map fun i =>
        if i = 0 then [-1, 1] else if i % 2 = 1 then [2, -2] else [-2, 2] := by
  rw [← mom_centralBinomHalf_every N N (by omega),
    Origami.continuedFractionOf_mom_one _ _ (fun i => if i = 0 then 1 else if i % 2 = 1 then -2 else 2)
      (by simp) (fun i hi => ?_) (fun i hi => ?_) N,
    show min (List.replicate (N + 1) (1 : ℚ)).length (N / 2) = N / 2 by
      simp only [List.length_replicate]; omega]
  · refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    rw [List.getD_replicate _ (by omega)]
    rcases i with _ | i
    · norm_num
    · rcases Nat.mod_two_eq_zero_or_one (i + 1) with h | h <;> norm_num [h]
  · simp only [List.length_replicate] at hi
    rcases i with _ | i
    · norm_num
    · rw [List.getD_cons_succ, List.getD_replicate _ (by omega)]
      rcases Nat.mod_two_eq_zero_or_one (i + 1) with h | h
      · have h2 : (i + 1 + 1) % 2 = 1 := by omega
        norm_num [h, h2]
      · have h2 : (i + 1 + 1) % 2 = 0 := by omega
        norm_num [h, h2]
  · simp only [List.length_replicate] at hi
    rcases i with _ | i
    · norm_num
    · rw [List.getD_cons_succ, List.getD_replicate _ (by omega)]
      norm_num

/-- ॐ.1/4×1.1,1/4,…, G3 = C(n + 1)/2ⁿ: Euclid's quotients, first N terms: z - 1 (i even), -4(z - 1) (i odd), i < N/2
      every N -/
theorem cf_catalanSuccHalf_every (N : ℕ) :
    Origami.continuedFractionOf ((List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n) =
      (List.range (N / 2)).map fun i => if i % 2 = 0 then [-1, 1] else [4, -4] := by
  rw [← mom_catalanSuccHalf_every N N (by omega),
    Origami.continuedFractionOf_mom_one _ _ (fun i => if i % 2 = 0 then 1 else -4) (by simp)
      (fun i hi => ?_) (fun i hi => ?_) N,
    show min (List.replicate (N + 1) (1 : ℚ)).length (N / 2) = N / 2 by
      simp only [List.length_replicate]; omega]
  · refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    rw [List.getD_replicate _ (by omega)]
    rcases Nat.mod_two_eq_zero_or_one i with h | h <;> norm_num [h]
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    rcases Nat.mod_two_eq_zero_or_one i with h | h
    · have h2 : (i + 1) % 2 = 1 := by omega
      norm_num [h, h2]
    · have h2 : (i + 1) % 2 = 0 := by omega
      norm_num [h, h2]
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    norm_num

/-! ## 9. Rational objects: Euclid's word ends; every length (quotients, rational series) -/

/-- closed word (al, be), q = letters' quotients: Euclid's quotients, first K terms = q, first K/2
      every K -/
theorem cf_mom_take (al be : List ℚ) (q : List (List ℚ))
    (hbe : ((List.range (al.length - 1)).all fun i => be.getD i 0 != 0) = true)
    (hq : (List.range al.length).map (fun i => [-((Origami.leadingScalars be al.length).getD i 0 * al.getD i 0),
      (Origami.leadingScalars be al.length).getD i 0]) = q) (K : ℕ) :
    Origami.continuedFractionOf (mom al be K) = q.take (K / 2) := by
  rw [Origami.continuedFractionOf_mom_leading al be (Origami.betas_ne_zero_of_all al be hbe) K,
    ← hq, ← List.map_take, List.take_range, min_comm]

/-- ॐ, unit (1, 0, 0, …), m ≥ 2 terms: Euclid's word = [0; z]
      every m -/
theorem unit_word_every (m : ℕ) (hm : 2 ≤ m) :
    Origami.continuedFractionOf (1 :: List.replicate (m - 1) 0) = [[0, 1]] := by
  have h : (1 :: List.replicate (m - 1) (0 : ℚ)) =
      (List.range m).map fun n => if n = 0 then (1 : ℚ) else 0 := by
    have hl : (1 :: List.replicate (m - 1) (0 : ℚ)).length =
        ((List.range m).map fun n => if n = 0 then (1 : ℚ) else 0).length := by
      simp only [List.length_cons, List.length_replicate, List.length_map, List.length_range]
      omega
    apply eq_of_getD _ _ hl
    intro n hn
    simp only [List.length_cons, List.length_replicate] at hn
    rw [getD_map_range _ m n (by omega)]
    rcases n with _ | n
    · rfl
    · rw [List.getD_cons_succ, List.getD_replicate _ (by omega)]
      simp
  rw [h, ← mom_A000007_every, cf_mom_take _ _ Origami.q_A000007 (by decide +kernel) (by decide +kernel)]
  exact List.take_of_length_le (by simp only [Origami.q_A000007, List.length_cons, List.length_nil]; omega)

/-! ## 10. Folds: J-fraction moments, S-fraction, every length; windows -/

/-- fold, G1
      jacobiMoments (1, …, 1) (1/2, 1/4, …, 1/4) N = C(2n, n)/2ⁿ, n < N
      every N -/
theorem fold_51aa751e0c21af2d_every (N : ℕ) :
    Origami.jacobiMoments (List.replicate N 1) ((1 / 2) :: List.replicate (N - 1) (1 / 4)) N =
      (List.range N).map fun n => ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · rw [jacobiMoments_eq_mom, List.range_zero, List.map_nil]
    exact List.eq_nil_of_length_eq_zero (mom_length _ _ 0)
  obtain ⟨L, hL⟩ : ∃ L, (N + 1) / 2 = L + 1 := ⟨(N + 1) / 2 - 1, by omega⟩
  rw [jacobiMoments_eq_mom_of _ (List.replicate (L + 1) 1) _ N (by simp only [List.length_replicate]; omega)
      (fun i hi => by rw [List.getD_replicate _ (by omega), List.getD_replicate _ (by omega)]),
    mom_congr_beta _ _ ((1 / 2) :: List.replicate L (1 / 4)) N (fun i hi => ?_),
    mom_centralBinomHalf_every L N (by omega)]
  simp only [List.length_replicate] at hi
  rcases i with _ | i
  · rfl
  · rw [List.getD_cons_succ, List.getD_cons_succ, List.getD_replicate _ (by omega),
      List.getD_replicate _ (by omega)]

/-- fold, G3
      jacobiMoments (1, …, 1) (1/4, …, 1/4) N = C(n + 1)/2ⁿ, n < N
      every N -/
theorem fold_671c47801391c140_every (N : ℕ) :
    Origami.jacobiMoments (List.replicate N 1) (List.replicate N (1 / 4)) N =
      (List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · rw [jacobiMoments_eq_mom, List.range_zero, List.map_nil]
    exact List.eq_nil_of_length_eq_zero (mom_length _ _ 0)
  obtain ⟨L, hL⟩ : ∃ L, (N + 1) / 2 = L + 1 := ⟨(N + 1) / 2 - 1, by omega⟩
  rw [jacobiMoments_eq_mom_of _ (List.replicate (L + 1) 1) _ N (by simp only [List.length_replicate]; omega)
      (fun i hi => by rw [List.getD_replicate _ (by omega), List.getD_replicate _ (by omega)]),
    mom_congr_beta _ _ (List.replicate (L + 1) (1 / 4)) N (fun i hi => by
      simp only [List.length_replicate] at hi
      rw [List.getD_replicate _ (by omega), List.getD_replicate _ (by omega)]),
    mom_catalanSuccHalf_every L N (by omega)]

/-- fold, ωS
      jacobiMoments (0, …, 0) (1/4, …, 1/4) N = (C(n/2) (n even), 0 (n odd))/2ⁿ, n < N
      every N -/
theorem fold_70d419002029c7ed_every (N : ℕ) :
    Origami.jacobiMoments (List.replicate N 0) (List.replicate N (1 / 4)) N =
      (List.range N).map fun n => (if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) / 2 ^ n := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · rw [jacobiMoments_eq_mom, List.range_zero, List.map_nil]
    exact List.eq_nil_of_length_eq_zero (mom_length _ _ 0)
  obtain ⟨L, hL⟩ : ∃ L, (N + 1) / 2 = L + 1 := ⟨(N + 1) / 2 - 1, by omega⟩
  rw [jacobiMoments_eq_mom_of _ (List.replicate (L + 1) 0) _ N (by simp only [List.length_replicate]; omega)
      (fun i hi => by rw [List.getD_replicate _ (by omega), List.getD_replicate _ (by omega)]),
    mom_congr_beta _ _ (List.replicate (L + 1) (1 / 4)) N (fun i hi => by
      simp only [List.length_replicate] at hi
      rw [List.getD_replicate _ (by omega), List.getD_replicate _ (by omega)]),
    mom_omegaS_every L N (by omega)]

/-- fold ॐ.1 -> ॐ.1.(2,1): S-fraction, coefficients 1, …, 1 (N) = Catalan, n < N
      every N -/
theorem sfraction_ones_every (N : ℕ) :
    Origami.sfractionMoments (List.replicate N 1) N = (List.range N).map fun n => ((catalan n : ℕ) : ℚ) := by
  rcases Nat.eq_zero_or_pos N with rfl | hN
  · unfold Origami.sfractionMoments
    rw [jacobiMoments_eq_mom, List.range_zero, List.map_nil]
    exact List.eq_nil_of_length_eq_zero (mom_length _ _ 0)
  obtain ⟨L, hL⟩ : ∃ L, (N + 1) / 2 = L + 1 := ⟨(N + 1) / 2 - 1, by omega⟩
  unfold Origami.sfractionMoments
  rw [jacobiMoments_eq_mom_of _ (1 :: List.replicate L 2) _ N
      (by simp only [List.length_cons, List.length_replicate]; omega) (fun i hi => by
        rw [getD_map_range _ N i (by omega)]
        rcases i with _ | i
        · simp only [↓reduceIte, List.getD_cons_zero]
          exact List.getD_replicate _ hN
        · simp only [Nat.add_one_ne_zero, ↓reduceIte, List.getD_cons_succ]
          rw [List.getD_replicate _ (by omega), List.getD_replicate _ (by omega),
            List.getD_replicate _ (by omega)]
          norm_num),
    mom_congr_beta _ _ (List.replicate (L + 1) 1) N (fun i hi => by
      simp only [List.length_cons, List.length_replicate] at hi
      rw [getD_map_range _ N i (by omega), List.getD_replicate _ (by omega), List.getD_replicate _ (by omega),
        List.getD_replicate _ (by omega)]
      norm_num), mom_catalan_every L N (by omega)]

/-- Catalan bridge
      C's coefficients, first N = S-fraction, coefficients 1, …, 1 (N)
      every N -/
theorem catalanZ_sfraction_every (N : ℕ) :
    (List.range N).map (fun n => ((PowerSeries.coeff n Origami.catalanZ : ℤ) : ℚ)) =
      Origami.sfractionMoments (List.replicate N 1) N := by
  rw [sfraction_ones_every]
  refine List.map_congr_left fun n _ => ?_
  rw [← catalanQ_coeff, PowerSeries.coeff_map]
  rfl

end Address

namespace Fold

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4… -> ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4….1/2×1/2,1/4,1/2 -/
theorem fc_51aa751e0c21af2d_fold :
    Origami.jacobiMoments (List.replicate 40 1) (Origami.beta_G1.take 40) 40 = Origami.G1.take 40 := by
  rw [show Origami.beta_G1.take 40 = (1 / 2) :: List.replicate (40 - 1) (1 / 4) by decide +kernel,
    Address.fold_51aa751e0c21af2d_every 40]
  simp only [Nat.centralBinom_eq_two_mul_choose, Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.1/4×1.1,1/4,1,1/4,1,1/4… -> ॐ.1/4×1.1,1/4,1,1/4,1,1/4….1/4×1 -/
theorem fc_671c47801391c140_fold :
    Origami.jacobiMoments (List.replicate 40 1) (Origami.beta_G3.take 40) 40 = Origami.G3.take 40 := by
  rw [show Origami.beta_G3.take 40 = List.replicate 40 (1 / 4) by decide +kernel,
    Address.fold_671c47801391c140_every 40]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.(0,1).0,1/4,0,1/4,0,1/4… -> ॐ.(0,1).0,1/4,0,1/4,0,1/4….1/4×1 -/
theorem fc_70d419002029c7ed_fold :
    Origami.jacobiMoments (List.replicate 40 0) (Origami.beta_G3.take 40) 40 = Origami.omegaS.take 40 := by
  rw [show Origami.beta_G3.take 40 = List.replicate 40 (1 / 4) by decide +kernel,
    Address.fold_70d419002029c7ed_every 40]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.1 -> ॐ.1.(2,1) -/
theorem fc_e9a4696cf1dd2dee_fold :
    Origami.sfractionMoments (Origami.A000012.take 40) 40 = 1 :: (Origami.A000108_1.take 39).map (fun a => Origami.A000012.getD 0 0 * a) := by
  rw [show Origami.A000012.take 40 = List.replicate 40 1 by decide +kernel, Address.sfraction_ones_every 40]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

end Fold

namespace Origami

/-! ### Windows, every-length theorem each: Euclid's words `cf_X`, Axiom Ś's unit, root's spine, Catalan -/

/-- A000007, 40 terms
      partial quotients `q_A000007` -/
theorem cf_A000007 : cfQuotientsAre A000007 q_A000007 = true := by
  rw [cfQuotientsAre, show A000007 = (List.range 40).map (fun n => if n = 0 then (1 : ℚ) else 0)
    by decide +kernel, ← Address.mom_A000007_every,
    Address.cf_mom_take _ _ q_A000007 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- ॐ
      root = Axiom Ś's unit, definition -/
theorem unit_is_axiom_word : axiomUnit = A000007 := rfl

/-- ॐ
      root, Axiom Ś's unit = published terms, 40 -/
theorem unit_published : A000007 = A000007_published := by
  decide +kernel

/-- ॐ = ॐ.0.2. Euclid: root's terms = [0; z]
      Axiom Ś's word [0; z], given 1/0, read = root's terms
      z = n, every integer n: integer word [0; n], given: (1, n)
      n = 0: word = J̇ J̇ = given -/
theorem root_is_axiom_unit :
    continuedFractionOf A000007 = [[0, 1]] ∧
    axiomUnit = A000007 ∧
    (∀ n : ℤ, Prod.map (Polynomial.eval n) (Polynomial.eval n)
      (SunyaAxiom.Pair.word [0, (Polynomial.X : Polynomial ℤ)]) =
        SunyaAxiom.M2.act (SunyaAxiom.word [0, n]) SunyaAxiom.Pair.given) ∧
    (∀ n : ℤ, SunyaAxiom.M2.act (SunyaAxiom.word [0, n]) SunyaAxiom.Pair.given = (1, n)) ∧
    SunyaAxiom.word [0, 0] = SunyaAxiom.M2.mul SunyaAxiom.J SunyaAxiom.J ∧
    SunyaAxiom.reduce [SunyaAxiom.Letter.j, SunyaAxiom.Letter.j] = SunyaAxiom.given := by
  have h : A000007 = 1 :: List.replicate (40 - 1) 0 := by decide +kernel
  exact ⟨h ▸ Address.unit_word_every 40 (by norm_num), unit_is_axiom_word, SunyaAxiom.pair_unit_at,
    SunyaAxiom.unit_fraction_pair, by decide, SunyaAxiom.crease_involution⟩

/-- A000012, 40 terms
      partial quotients `q_A000012` -/
theorem cf_A000012 : cfQuotientsAre A000012 q_A000012 = true := by
  rw [cfQuotientsAre, show A000012 = (List.range 40).map (fun _ => (1 : ℚ)) by rw [window_A000012, Nat.cast_one],
    ← Address.mom_A000012_every, Address.cf_mom_take _ _ q_A000012 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000027, 40 terms
      partial quotients `q_A000027` -/
theorem cf_A000027 : cfQuotientsAre A000027 q_A000027 = true := by
  rw [cfQuotientsAre, window_A000027, ← Address.mom_A000027_every,
    Address.cf_mom_take _ _ q_A000027 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000217_1, 40 terms
      partial quotients `q_A000217_1` -/
theorem cf_A000217_1 : cfQuotientsAre A000217_1 q_A000217_1 = true := by
  rw [cfQuotientsAre, window_A000217_1, ← Address.mom_A000217_1_every,
    Address.cf_mom_take _ _ q_A000217_1 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000292_1, 40 terms
      partial quotients `q_A000292_1` -/
theorem cf_A000292_1 : cfQuotientsAre A000292_1 q_A000292_1 = true := by
  rw [cfQuotientsAre, window_A000292_1, ← Address.mom_A000292_1_every,
    Address.cf_mom_take _ _ q_A000292_1 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000332_4, 40 terms
      partial quotients `q_A000332_4` -/
theorem cf_A000332_4 : cfQuotientsAre A000332_4 q_A000332_4 = true := by
  rw [cfQuotientsAre, window_A000332_4, ← Address.mom_A000332_4_every,
    Address.cf_mom_take _ _ q_A000332_4 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A008619, 40 terms
      partial quotients `q_A008619` -/
theorem cf_A008619 : cfQuotientsAre A008619 q_A008619 = true := by
  rw [cfQuotientsAre, window_A008619, ← Address.mom_A008619_every,
    Address.cf_mom_take _ _ q_A008619 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A001399, 40 terms
      partial quotients `q_A001399` -/
theorem cf_A001399 : cfQuotientsAre A001399 q_A001399 = true := by
  rw [cfQuotientsAre, window_A001399, ← Address.mom_A001399_every,
    Address.cf_mom_take _ _ q_A001399 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- oddM, 40 terms
      partial quotients `q_oddM` -/
theorem cf_oddM : cfQuotientsAre oddM q_oddM = true := by
  rw [cfQuotientsAre, show oddM = (List.range 40).map (fun n =>
    if n % 2 = 0 then ((n + 1 : ℕ) : ℚ) else 0) by decide +kernel, ← Address.mom_oddM_every,
    Address.cf_mom_take _ _ q_oddM (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000079, 40 terms
      partial quotients `q_A000079` -/
theorem cf_A000079 : cfQuotientsAre A000079 q_A000079 = true := by
  rw [cfQuotientsAre, window_A000079, ← Address.mom_A000079_every,
    Address.cf_mom_take _ _ q_A000079 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000045_1, 40 terms
      partial quotients `q_A000045_1` -/
theorem cf_A000045_1 : cfQuotientsAre A000045_1 q_A000045_1 = true := by
  rw [cfQuotientsAre, window_A000045_1, ← Address.mom_A000045_1_every,
    Address.cf_mom_take _ _ q_A000045_1 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000984, 40 terms
      partial quotients `q_A000984` -/
theorem cf_A000984 : cfQuotientsAre A000984 q_A000984 = true := by
  rw [cfQuotientsAre, window_A000984, Address.cf_centralBinom_every]
  decide +kernel

/-- A000108, 40 terms
      partial quotients `q_A000108` -/
theorem cf_A000108 : cfQuotientsAre A000108 q_A000108 = true := by
  rw [cfQuotientsAre, window_A000108, Address.cf_catalan_every]
  decide +kernel

/-- A005408, 40 terms
      partial quotients `q_A005408` -/
theorem cf_A005408 : cfQuotientsAre A005408 q_A005408 = true := by
  rw [cfQuotientsAre, window_A005408, ← Address.mom_A005408_every,
    Address.cf_mom_take _ _ q_A005408 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000290_1, 40 terms
      partial quotients `q_A000290_1` -/
theorem cf_A000290_1 : cfQuotientsAre A000290_1 q_A000290_1 = true := by
  rw [cfQuotientsAre, window_A000290_1, ← Address.mom_A000290_1_every,
    Address.cf_mom_take _ _ q_A000290_1 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000108_1, 40 terms
      partial quotients `q_A000108_1` -/
theorem cf_A000108_1 : cfQuotientsAre A000108_1 q_A000108_1 = true := by
  rw [cfQuotientsAre, window_A000108_1, Address.cf_catalan_succ_every]
  decide +kernel

/-- A126120, 40 terms
      partial quotients `q_A126120` -/
theorem cf_A126120 : cfQuotientsAre A126120 q_A126120 = true := by
  rw [cfQuotientsAre, window_A126120, Address.cf_aerated_every]
  decide +kernel

/-- omegaS, 40 terms
      partial quotients `q_omegaS` -/
theorem cf_omegaS : cfQuotientsAre omegaS q_omegaS = true := by
  rw [cfQuotientsAre, show omegaS = (List.range 40).map (fun n =>
      (if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) / 2 ^ n) by
    show divideByTwoPow A126120 = _
    rw [window_A126120]; exact divideByTwoPow_range _ 40, Address.cf_omegaS_every]
  decide +kernel

/-- A040000, 40 terms
      partial quotients `q_A040000` -/
theorem cf_A040000 : cfQuotientsAre A040000 q_A040000 = true := by
  rw [cfQuotientsAre, show A040000 = (List.range 40).map (fun n => if n = 0 then (1 : ℚ) else 2)
    by decide +kernel, ← Address.mom_A040000_every,
    Address.cf_mom_take _ _ q_A040000 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- A000330_1, 40 terms
      partial quotients `q_A000330_1` -/
theorem cf_A000330_1 : cfQuotientsAre A000330_1 q_A000330_1 = true := by
  rw [cfQuotientsAre, show A000330_1 = (List.range 40).map (fun n =>
    ((∑ m ∈ Finset.range (n + 1), (m + 1) ^ 2 : ℕ) : ℚ)) by decide +kernel, ← Address.mom_A000330_1_every,
    Address.cf_mom_take _ _ q_A000330_1 (by decide +kernel) (by decide +kernel)]
  decide +kernel

/-- G1, 40 terms
      partial quotients `q_G1` -/
theorem cf_G1 : cfQuotientsAre G1 q_G1 = true := by
  rw [cfQuotientsAre, show G1 = (List.range 40).map (fun n =>
      ((Nat.centralBinom n : ℕ) : ℚ) / 2 ^ n) by
    simp only [Nat.centralBinom_eq_two_mul_choose, Nat.choose_eq_descFactorial_div_factorial]
    decide +kernel, Address.cf_centralBinomHalf_every]
  decide +kernel

/-- G3, 40 terms
      partial quotients `q_G3` -/
theorem cf_G3 : cfQuotientsAre G3 q_G3 = true := by
  rw [cfQuotientsAre, show G3 = (List.range 40).map (fun n =>
      ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n) by
    simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
      Nat.choose_eq_descFactorial_div_factorial]
    decide +kernel, Address.cf_catalanSuccHalf_every]
  decide +kernel

/-- Root's spine, 18 objects
      object = step's fold, parents
      parents' published terms -> object's published 40 terms, one kernel check each
      second route: steps 09–12 = step 03's object -/
theorem spine_from_axiom_unit :
    A000012 = A000012_published ∧ A000027 = A000027_published ∧ A000041 = A000041_published ∧
    A000217_1 = A000217_1_published ∧ A000292_1 = A000292_1_published ∧ A000332_4 = A000332_4_published ∧
    A008619 = A008619_published ∧ A001399 = A001399_published ∧ A008638 = A008638_published ∧
    A000079 = A000079_published ∧ A000142 = A000142_published ∧ nu = nu_published ∧ nu0 = nu0_published ∧
    A040000 = A040000_published ∧ A005408 = A005408_published ∧ A000290_1 = A000290_1_published ∧
    A000330_1 = A000330_1_published ∧ A001147 = A001147_published ∧
    timesEulerFactors [10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28,
      29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39] A008638 = A000041 := by
  have h12 : A000012 = A000012_published := by
    show binomialTransform A000007 = _; rw [unit_published]; decide +kernel
  have h27 : A000027 = A000027_published := by
    show partialSums A000012 = _; rw [h12]; decide +kernel
  have h41 : A000041 = A000041_published := by
    show eulerTransform A000027 = _; rw [h27]; decide +kernel
  have h217 : A000217_1 = A000217_1_published := by
    show partialSums A000027 = _; rw [h27]; decide +kernel
  have h292 : A000292_1 = A000292_1_published := by
    show partialSums A000217_1 = _; rw [h217]; decide +kernel
  have h332 : A000332_4 = A000332_4_published := by
    show partialSums A000292_1 = _; rw [h292]; decide +kernel
  have h8619 : A008619 = A008619_published := by
    show timesEulerFactors [2] A000012 = _; rw [h12]; decide +kernel
  have h1399 : A001399 = A001399_published := by
    show timesEulerFactors [3] A008619 = _; rw [h8619]; decide +kernel
  have h8638 : A008638 = A008638_published := by
    show timesEulerFactors [4, 5, 6, 7, 8, 9] A001399 = _; rw [h1399]; decide +kernel
  have h79 : A000079 = A000079_published := by
    show binomialTransform A000012 = _; rw [h12]; decide +kernel
  have h142 : A000142 = A000142_published := by
    show partialProducts A000027 = _; rw [h27]; decide +kernel
  have hnu : nu = nu_published := by
    show divideByNPlusOne A000079 = _; rw [h79]; decide +kernel
  have hnu0 : nu0 = nu0_published := by
    show binomialInverse nu = _; rw [hnu]; decide +kernel
  have h40000 : A040000 = A040000_published := by
    show adjacentSums A000012 = _; rw [h12]; decide +kernel
  have h5408 : A005408 = A005408_published := by
    show partialSums A040000 = _; rw [h40000]; decide +kernel
  have h290 : A000290_1 = A000290_1_published := by
    show partialSums A005408 = _; rw [h5408]; decide +kernel
  have h330 : A000330_1 = A000330_1_published := by
    show partialSums A000290_1 = _; rw [h290]; decide +kernel
  have h1147 : A001147 = A001147_published := by
    show partialProducts A005408 = _; rw [h5408]; decide +kernel
  exact ⟨h12, h27, h41, h217, h292, h332, h8619, h1399, h8638, h79, h142, hnu, hnu0, h40000, h5408, h290, h330,
    h1147, step12_timesEulerFactors⟩

/-- Steps 40, 42; ॐ.0,1,0: G1, G3, unit_in
      object = fold, parents
      parents' published terms -> object's published 40 terms, one kernel check each -/
theorem G1_G3_unit_in_published :
    G1 = G1_published ∧ G3 = G3_published ∧ unit_in = unit_in_published := by
  refine ⟨?_, ?_, ?_⟩
  · show jacobiMoments A000012 beta_G1 40 = _; rw [spine_from_axiom_unit.1]; decide +kernel
  · show jacobiMoments A000012 beta_G3 40 = _; rw [spine_from_axiom_unit.1]; decide +kernel
  · show inwardFold A000007 = _; rw [unit_published]; decide +kernel

section CatalanAxiomLink
open PowerSeries

/-- C's coefficients, n < 40 = unit's Catalan (`A000108`: step 24, all-ones S-fraction; Axiom Ś's unit) -/
theorem catalanZ_axiom_window :
    (List.range 40).map (fun n => ((coeff n catalanZ : ℤ) : ℚ)) = A000108 := by
  rw [Address.catalanZ_sfraction_every, show A000108 = sfractionMoments A000012 40 from rfl,
    spine_from_axiom_unit.1, show A000012_published = List.replicate 40 1 by decide +kernel]

end CatalanAxiomLink

end Origami

namespace Origami

open SunyaAxiom.Series

/-! ## 11. Letters, terms' reading (`jacobiCoefficients`): normalized division, every length -/

/-- J̇ (c × mom (α :: al) be K), entry n < K = c⁻¹ × coefficient n, 1 - α X - β_0 X² J(al, be.tail, 0)
      c ≠ 0 -/
theorem crease_mom_cons_getD (a : ℚ) (al be : List ℚ) (c : ℚ) (hc : c ≠ 0) (K n : ℕ) (hn : n < K) :
    (Origami.crease ((Address.mom (a :: al) be K).map (c * ·))).getD n 0 =
      c⁻¹ * PowerSeries.coeff n (1 - PowerSeries.C a * PowerSeries.X -
        PowerSeries.C (be.headD 0) * PowerSeries.X ^ 2 * jacobiSeries al be.tail 0) := by
  have hsn : ∀ n < K, ((Address.mom (a :: al) be K).map (c * ·)).getD n 0 =
      c * PowerSeries.coeff n (jacobiSeries (a :: al) be 0) := by
    intro n hn
    rw [getD_map_const_mul, mom_getD_coeff _ _ _ _ hn]
  have hF0 : PowerSeries.coeff 0 (jacobiSeries (a :: al) be 0) = 1 := by
    rw [PowerSeries.coeff_zero_eq_constantCoeff_apply, jacobiSeries_cons_constantCoeff]
  have hs0 : ((Address.mom (a :: al) be K).map (c * ·)).headD 0 ≠ 0 := by
    rwa [← getD_zero_headD, hsn 0 (by omega), hF0, mul_one]
  have hS : PowerSeries.constantCoeff (toPS ((Address.mom (a :: al) be K).map (c * ·))) ≠ 0 := by
    rwa [toPS_constantCoeff]
  have hcF : PowerSeries.constantCoeff (PowerSeries.C c * jacobiSeries (a :: al) be 0) ≠ 0 := by
    rwa [map_mul, PowerSeries.constantCoeff_C, jacobiSeries_cons_constantCoeff, mul_one]
  obtain ⟨e, he⟩ : PowerSeries.X ^ K ∣ toPS ((Address.mom (a :: al) be K).map (c * ·)) -
      PowerSeries.C c * jacobiSeries (a :: al) be 0 := by
    rw [PowerSeries.X_pow_dvd_iff]
    intro m hm
    rw [map_sub, toPS_coeff, hsn m hm, PowerSeries.coeff_C_mul, sub_self]
  have hmul := jacobiSeries_cons_mul a al be 0
  have hinvF : (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹ =
      PowerSeries.C c⁻¹ * (1 - PowerSeries.C a * PowerSeries.X -
        PowerSeries.C (be.headD 0) * PowerSeries.X ^ 2 * jacobiSeries al be.tail 0) := by
    rw [PowerSeries.inv_eq_iff_mul_eq_one hcF]
    have hcc : PowerSeries.C c⁻¹ * PowerSeries.C c = (1 : PowerSeries ℚ) := by
      rw [← map_mul, inv_mul_cancel₀ hc, map_one]
    linear_combination (PowerSeries.C c⁻¹ * PowerSeries.C c) * hmul + hcc
  have h1 := PowerSeries.mul_inv_cancel _ hS
  have h2 := PowerSeries.mul_inv_cancel _ hcF
  have key : (toPS ((Address.mom (a :: al) be K).map (c * ·)))⁻¹ -
      (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹ =
      PowerSeries.X ^ K * (-((toPS ((Address.mom (a :: al) be K).map (c * ·)))⁻¹ *
        (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹) * e) := by
    linear_combination (-((toPS ((Address.mom (a :: al) be K).map (c * ·)))⁻¹ *
      (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹)) * he +
      (PowerSeries.C c * jacobiSeries (a :: al) be 0)⁻¹ * h1 -
      (toPS ((Address.mom (a :: al) be K).map (c * ·)))⁻¹ * h2
  have hk := congrArg (PowerSeries.coeff n) key
  rw [map_sub, PowerSeries.coeff_X_pow_mul', ite_eq_right_iff.mpr (fun h => absurd h (by omega)),
    sub_eq_zero, hinvF, PowerSeries.coeff_C_mul] at hk
  rw [← hk]
  exact crease_coeff _ hs0 n (by rw [List.length_map, Address.mom_length]; exact hn)

/-- list ÷ d
      entry n = entry n / d -/
theorem getD_map_div_const (l : List ℚ) (d : ℚ) (n : ℕ) :
    (l.map (fun x => x / d)).getD n 0 = l.getD n 0 / d := by
  rcases Nat.lt_or_ge n l.length with h | h
  · rw [List.getD_eq_getElem _ _ (by simpa using h), List.getElem_map, List.getD_eq_getElem _ _ h]
  · rw [List.getD_eq_default _ _ (by simpa using h), List.getD_eq_default _ _ h, zero_div]

/-- letters' run, abstract step F, state (alphas, betas, remainder, stop)
      |s| = |r| + 2 => run s = (α :: alphas r, β :: betas r) -/
theorem foldl_letters_cons
    (F : List ℚ × List ℚ × List ℚ × Bool → ℕ → List ℚ × List ℚ × List ℚ × Bool)
    (hstop : ∀ st i, st.2.2.2 = true → F st i = st)
    (hidx : ∀ st i j, F st i = F st j)
    (hacc : ∀ A B g i, F (A, B, g, false) i =
      (A ++ (F ([], [], g, false) i).1, B ++ (F ([], [], g, false) i).2.1, (F ([], [], g, false) i).2.2))
    (hprog : ∀ g i, (F ([], [], g, false) i).2.2.2 = false →
      (F ([], [], g, false) i).2.2.1.length + 2 ≤ g.length)
    (hshort : ∀ g i, g.length ≤ 1 → (F ([], [], g, false) i).1 = [] ∧ (F ([], [], g, false) i).2.1 = [] ∧
      (F ([], [], g, false) i).2.2.2 = true)
    (s r : List ℚ) (a b : ℚ) (hfirst : F ([], [], s, false) 0 = ([a], [b], r, false))
    (hlen : s.length = r.length + 2) :
    (((List.range s.length).foldl F ([], [], s, false)).1, ((List.range s.length).foldl F ([], [], s, false)).2.1) =
      (a :: ((List.range r.length).foldl F ([], [], r, false)).1,
        b :: ((List.range r.length).foldl F ([], [], r, false)).2.1) := by
  have hacc' : ∀ A X B Y g c i, F (A ++ X, B ++ Y, g, c) i =
      (A ++ (F (X, Y, g, c) i).1, B ++ (F (X, Y, g, c) i).2.1, (F (X, Y, g, c) i).2.2) := by
    intro A X B Y g c i
    cases c with
    | true => rw [hstop _ i rfl, hstop _ i rfl]
    | false => rw [hacc (A ++ X), hacc X, List.append_assoc, List.append_assoc]
  have hrun_acc : ∀ n A X B Y g c, (List.range n).foldl F (A ++ X, B ++ Y, g, c) =
      (A ++ ((List.range n).foldl F (X, Y, g, c)).1, B ++ ((List.range n).foldl F (X, Y, g, c)).2.1,
        ((List.range n).foldl F (X, Y, g, c)).2.2) := by
    intro n
    induction n with
    | zero => intro A X B Y g c; rfl
    | succ n ih =>
      intro A X B Y g c
      rw [List.range_succ, List.foldl_append, List.foldl_append, List.foldl_cons, List.foldl_nil,
        List.foldl_cons, List.foldl_nil, ih]
      exact hacc' A _ B _ _ _ n
  have hrun_prog : ∀ n g, ((List.range n).foldl F ([], [], g, false)).2.2.2 = false →
      ((List.range n).foldl F ([], [], g, false)).2.2.1.length + 2 * n ≤ g.length := by
    intro n
    induction n with
    | zero => intro g _; simp
    | succ n ih =>
      intro g h
      rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil] at h ⊢
      have ihn := ih g
      generalize (List.range n).foldl F ([], [], g, false) = R at h ihn ⊢
      obtain ⟨A, B, g', c⟩ := R
      cases c with
      | true => rw [hstop _ n rfl] at h; exact absurd h (by simp)
      | false =>
        have hb := ihn rfl
        rw [hacc] at h ⊢
        have hp := hprog g' n h
        simp only at hb hp ⊢
        omega
  have hstab : ∀ g, (((List.range (g.length + 1)).foldl F ([], [], g, false)).1,
      ((List.range (g.length + 1)).foldl F ([], [], g, false)).2.1) =
      (((List.range g.length).foldl F ([], [], g, false)).1,
        ((List.range g.length).foldl F ([], [], g, false)).2.1) := by
    intro g
    rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil]
    have hp := hrun_prog g.length g
    generalize (List.range g.length).foldl F ([], [], g, false) = R at hp ⊢
    obtain ⟨A, B, g', c⟩ := R
    cases c with
    | true => rw [hstop _ _ rfl]
    | false =>
      have hp' := hp rfl
      simp only at hp'
      rw [hacc]
      obtain ⟨h1, h2, -⟩ := hshort g' g.length (by omega)
      simp only [h1, h2, List.append_nil]
  rw [show s.length = r.length + 1 + 1 by omega, foldl_range_succ_idx F hidx, hfirst]
  have e := hrun_acc (r.length + 1) [a] [] [b] [] r false
  rw [List.append_nil, List.append_nil] at e
  rw [e]
  simp only
  have hs := hstab r
  simp only [Prod.mk.injEq] at hs
  rw [hs.1, hs.2]
  rfl

/-- Letters' run, abstract step F
      stop kept, index unused
      first step stops, ([α], [], r) => run = ([α], [])
      n ≥ 1 steps -/
theorem foldl_letters_stop
    (F : List ℚ × List ℚ × List ℚ × Bool → ℕ → List ℚ × List ℚ × List ℚ × Bool)
    (hstop : ∀ st i, st.2.2.2 = true → F st i = st)
    (hidx : ∀ st i j, F st i = F st j)
    (s r : List ℚ) (a : ℚ) (hfirst : F ([], [], s, false) 0 = ([a], [], r, true)) (n : ℕ) (hn : 1 ≤ n) :
    (((List.range n).foldl F ([], [], s, false)).1, ((List.range n).foldl F ([], [], s, false)).2.1) =
      ([a], []) := by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := ⟨n - 1, by omega⟩
  rw [foldl_range_succ_idx F hidx, hfirst]
  have key : ∀ l : List ℕ, l.foldl F ([a], [], r, true) = ([a], [], r, true) := by
    intro l
    induction l with
    | nil => rfl
    | cons i l ih => rw [List.foldl_cons, hstop _ _ rfl, ih]
  rw [key]

/-- terms' reading = letters: c ≠ 0, β_i ≠ 0 (i + 1 < |al|), |be| + 1 = |al|, K ≥ 2|al|: `jacobiCoefficients` (c × mom al be K) = (al, be) -/
theorem jacobiCoefficients_mom (al be : List ℚ) (c : ℚ) (hc : c ≠ 0)
    (hbe : ∀ i, i + 1 < al.length → be.getD i 0 ≠ 0) (hlen : be.length + 1 = al.length)
    (K : ℕ) (hK : 2 * al.length ≤ K) :
    jacobiCoefficients ((Address.mom al be K).map (c * ·)) = (al, be) := by
  induction al generalizing be c K with
  | nil => simp at hlen
  | cons a al ih =>
    have hslen : ((Address.mom (a :: al) be K).map (c * ·)).length = K := by
      rw [List.length_map, Address.mom_length]
    have hv := fun n hn => crease_mom_cons_getD a al be c hc K n hn
    have v0 : (Origami.crease ((Address.mom (a :: al) be K).map (c * ·))).getD 0 0 = c⁻¹ := by
      rw [hv 0 (by simp at hK; omega), jacobiLevel_coeff_zero, mul_one]
    have v1 : (Origami.crease ((Address.mom (a :: al) be K).map (c * ·))).getD 1 0 = c⁻¹ * -a := by
      rw [hv 1 (by simp at hK; omega), jacobiLevel_coeff_one]
    unfold jacobiCoefficients
    dsimp only
    cases al with
    | nil =>
      obtain rfl : be = [] := List.eq_nil_of_length_eq_zero (by simpa using hlen)
      have v2 : (Origami.crease ((Address.mom [a] [] K).map (c * ·))).getD 2 0 = 0 := by
        rcases Nat.lt_or_ge 2 K with h2 | h2
        · have h := jacobiLevel_coeff_add_two a (([] : List ℚ).headD 0) (jacobiSeries [] ([] : List ℚ).tail 0) 0
          simp only [zero_add] at h
          rw [hv 2 h2, h, jacobiSeries_nil, map_zero, mul_zero, neg_zero, mul_zero]
        · rw [List.getD_eq_default _ _ (by rw [crease_length_hub, hslen]; exact h2)]
      refine foldl_letters_stop _ ?_ ?_ _ ((Address.mom [a] [] K).map (c * ·)) a ?_ _
        (by rw [hslen]; simp at hK; omega)
      · intro st i h
        obtain ⟨A, B, g, d⟩ := st
        simp only at h
        subst h
        simp
      · intro st i j
        rfl
      · split_ifs with h1 h2
        · simp only [hslen, Bool.false_or, decide_eq_true_eq] at h1
          simp at hK
          omega
        · simp only [List.nil_append, ← getD_zero_headD, v0, v1]
          congr 2
          field_simp
        · exfalso
          simp only [v2, beq_self_eq_true, Bool.or_true, not_true_eq_false] at h2
    | cons a' al' =>
      obtain ⟨b, be', rfl⟩ : ∃ b be', be = b :: be' := by
        cases be with
        | nil => simp at hlen
        | cons b be' => exact ⟨b, be', rfl⟩
      have hb : b ≠ 0 := hbe 0 (by simp)
      have hF'0 : PowerSeries.coeff 0 (jacobiSeries (a' :: al') be' 0) = 1 := by
        rw [PowerSeries.coeff_zero_eq_constantCoeff_apply, jacobiSeries_cons_constantCoeff]
      have v2 : (Origami.crease ((Address.mom (a :: a' :: al') (b :: be') K).map (c * ·))).getD 2 0 =
          c⁻¹ * -b := by
        have h := jacobiLevel_coeff_add_two a b (jacobiSeries (a' :: al') be' 0) 0
        simp only [zero_add] at h
        rw [hv 2 (by simp at hK; omega)]
        simp only [List.headD_cons, List.tail_cons]
        rw [h, hF'0, mul_one]
      have hv2 : c⁻¹ * -b ≠ 0 := mul_ne_zero (inv_ne_zero hc) (neg_ne_zero.mpr hb)
      have hIH := ih be' 1 one_ne_zero (fun i hi => by
          have := hbe (i + 1) (by simpa using hi)
          simpa using this) (by simpa using hlen) (K - 2) (by simp at hK ⊢; omega)
      unfold jacobiCoefficients at hIH
      dsimp only at hIH
      refine (foldl_letters_cons _ ?_ ?_ ?_ ?_ ?_ ((Address.mom (a :: a' :: al') (b :: be') K).map (c * ·))
        ((Address.mom (a' :: al') be' (K - 2)).map (1 * ·)) a b ?_ ?_).trans ?_
      · intro st i h
        obtain ⟨A, B, g, d⟩ := st
        simp only at h
        subst h
        simp
      · intro st i j
        rfl
      · intro A B g i
        split_ifs <;> simp
      · intro g i h
        dsimp only at h ⊢
        split_ifs at h ⊢ with h1 h2
        simp only [List.length_map, List.length_drop, crease_length_hub]
        simp only [Bool.false_or, decide_eq_true_eq] at h1
        omega
      · intro g i hg
        have hg2 : g.length < 2 := by omega
        simp [hg2]
      · split_ifs with h1 h2
        · simp only [hslen, Bool.false_or, decide_eq_true_eq] at h1
          simp at hK
          omega
        · exfalso
          simp only [hslen, v2, Bool.or_eq_true, decide_eq_true_eq, beq_iff_eq] at h2
          simp at hK
          rcases h2 with h2 | h2
          · omega
          · exact hv2 h2
        · simp only [List.nil_append, ← getD_zero_headD, v0, v1, v2, Prod.mk.injEq]
          refine ⟨by congr 1; field_simp, by congr 1; field_simp, ?_, trivial⟩
          apply eq_of_getD _ _ (by
            rw [List.length_map, List.length_drop, crease_length_hub, hslen, List.length_map, Address.mom_length])
          intro j hj
          rw [List.length_map, List.length_drop, crease_length_hub, hslen] at hj
          have h := jacobiLevel_coeff_add_two a b (jacobiSeries (a' :: al') be' 0) j
          rw [getD_map_div_const, List.getD_eq_getElem?_getD, List.getElem?_drop, ← List.getD_eq_getElem?_getD,
            show 2 + j = j + 2 by ring, hv (j + 2) (by omega), getD_map_const_mul, mom_getD_coeff _ _ _ _ hj]
          simp only [List.headD_cons, List.tail_cons]
          rw [h]
          field_simp
      · rw [List.length_map, Address.mom_length, List.length_map, Address.mom_length]
        simp at hK
        omega
      · simp only [Prod.mk.injEq] at hIH ⊢
        exact ⟨by rw [hIH.1], by rw [hIH.2]⟩

end Origami

namespace Address

open SunyaAxiom.Series

/-- Catalan series, ℚ
      `Origami.catalanZ` mapped -/
local notation "Cq" => PowerSeries.map (Int.castRingHom ℚ) Origami.catalanZ

/-! ## 12. Inward fold 1/(1 - x² B): aerated Catalan = fixed point
      iterates, unit start
      every length -/

/-- A = C(X²): A (1 - X² A) = 1 -/
theorem aerated_inward :
    PowerSeries.expand 2 two_ne_zero Cq * (1 - PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq) = 1 := by
  have h := aerated_level
  rw [map_zero, map_one] at h
  linear_combination h

/-- List negated
      entry n = -(entry n) -/
theorem getD_map_neg_entry (l : List ℚ) (n : ℕ) :
    (l.map (fun c => -c)).getD n 0 = -(l.getD n 0) := by
  rcases Nat.lt_or_ge n l.length with h | h
  · rw [List.getD_eq_getElem _ _ (by simpa using h), List.getElem_map, List.getD_eq_getElem _ _ h]
  · rw [List.getD_eq_default _ _ (by simpa using h), List.getD_eq_default _ _ h, neg_zero]

/-- Inward fold, one step
      b = A's coefficients, index < min m |b| => `Fold.inward b` = A's, index < min (m + 2) |b|
      length kept
      A = aerated Catalan -/
theorem inward_step (b : List ℚ) (m : ℕ)
    (hb : ∀ n < min m b.length, b.getD n 0 = PowerSeries.coeff n (PowerSeries.expand 2 two_ne_zero Cq)) :
    (Fold.inward b).length = b.length ∧
      ∀ n < min (m + 2) b.length,
        (Fold.inward b).getD n 0 = PowerSeries.coeff n (PowerSeries.expand 2 two_ne_zero Cq) := by
  have hulen : ((1 :: 0 :: b.map (fun c => -c)).take b.length).length = b.length := by
    rw [List.length_take, List.length_cons, List.length_cons, List.length_map]
    omega
  have hlen : (Fold.inward b).length = b.length := by
    show (Origami.crease ((1 :: 0 :: b.map (fun c => -c)).take b.length)).length = b.length
    rw [Origami.crease_length_hub, hulen]
  refine ⟨hlen, fun n hn => ?_⟩
  have hK : 0 < b.length := by omega
  have hu0 : ((1 :: 0 :: b.map (fun c => -c)).take b.length).headD 0 ≠ 0 := by
    rw [← getD_zero_headD, Origami.take_getD _ hK]
    exact one_ne_zero
  obtain ⟨e, he⟩ : PowerSeries.X ^ (min (m + 2) b.length) ∣
      toPS ((1 :: 0 :: b.map (fun c => -c)).take b.length) -
        (1 - PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq) := by
    rw [PowerSeries.X_pow_dvd_iff]
    intro j hj
    rw [map_sub, toPS_coeff, Origami.take_getD _ (by omega), map_sub, PowerSeries.coeff_one]
    rcases j with _ | _ | j
    · simp
    · simp [PowerSeries.coeff_X_pow_mul']
    · have e2 : PowerSeries.coeff (j + 1 + 1) (PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq) =
          PowerSeries.coeff j (PowerSeries.expand 2 two_ne_zero Cq) := PowerSeries.coeff_X_pow_mul _ 2 j
      rw [e2, List.getD_cons_succ, List.getD_cons_succ, getD_map_neg_entry, hb j (by omega)]
      simp
  have hQ : PowerSeries.constantCoeff (1 - PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq) ≠ 0 := by
    simp
  have hP : PowerSeries.constantCoeff (toPS ((1 :: 0 :: b.map (fun c => -c)).take b.length)) ≠ 0 := by
    rwa [toPS_constantCoeff]
  have hinvQ : (1 - PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq)⁻¹ =
      PowerSeries.expand 2 two_ne_zero Cq :=
    (PowerSeries.inv_eq_iff_mul_eq_one hQ).mpr aerated_inward
  have h1 := PowerSeries.mul_inv_cancel _ hP
  have h2 := PowerSeries.mul_inv_cancel _ hQ
  have key : (toPS ((1 :: 0 :: b.map (fun c => -c)).take b.length))⁻¹ -
      (1 - PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq)⁻¹ =
      PowerSeries.X ^ (min (m + 2) b.length) * (-((toPS ((1 :: 0 :: b.map (fun c => -c)).take b.length))⁻¹ *
        (1 - PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq)⁻¹) * e) := by
    linear_combination (-((toPS ((1 :: 0 :: b.map (fun c => -c)).take b.length))⁻¹ *
      (1 - PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq)⁻¹)) * he +
      (1 - PowerSeries.X ^ 2 * PowerSeries.expand 2 two_ne_zero Cq)⁻¹ * h1 -
      (toPS ((1 :: 0 :: b.map (fun c => -c)).take b.length))⁻¹ * h2
  have hk := congrArg (PowerSeries.coeff n) key
  rw [map_sub, PowerSeries.coeff_X_pow_mul', ite_eq_right_iff.mpr (fun h => absurd h (by omega)),
    sub_eq_zero, hinvQ] at hk
  rw [← hk]
  exact crease_coeff _ hu0 n (by rw [hulen]; omega)

/-- fold ॐ -> ॐ.(0,1), fixed point: inward (aerated Catalan, first K) = same list
      every K -/
theorem inward_aerated_every (K : ℕ) :
    Fold.inward ((List.range K).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) =
      (List.range K).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0 := by
  obtain ⟨hl, he⟩ := inward_step ((List.range K).map fun n =>
    if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) K (fun n hn => by
      simp only [List.length_map, List.length_range] at hn
      rw [getD_map_range _ K n (by omega), aerated_coeff])
  apply eq_of_getD _ _ (by rw [hl])
  intro n hn
  rw [hl, List.length_map, List.length_range] at hn
  rw [he n (by simp only [List.length_map, List.length_range]; omega), getD_map_range _ K n hn, aerated_coeff]

/-- fold ॐ -> ॐ.(0,1), iterates: inward^k (unit, first K) = aerated Catalan, first K
      K ≤ 2k + 2
      every K, k -/
theorem inward_iterate_unit_every (K k : ℕ) (hk : K ≤ 2 * k + 2) :
    Nat.iterate Fold.inward k ((List.range K).map fun n => if n = 0 then (1 : ℚ) else 0) =
      (List.range K).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0 := by
  have key : ∀ j, (Nat.iterate Fold.inward j
      ((List.range K).map fun n => if n = 0 then (1 : ℚ) else 0)).length = K ∧
      ∀ n < min (2 * j + 2) K, (Nat.iterate Fold.inward j
        ((List.range K).map fun n => if n = 0 then (1 : ℚ) else 0)).getD n 0 =
          PowerSeries.coeff n (PowerSeries.expand 2 two_ne_zero Cq) := by
    intro j
    induction j with
    | zero =>
      refine ⟨by simp, fun n hn => ?_⟩
      rw [Function.iterate_zero_apply, getD_map_range _ K n (by omega), aerated_coeff]
      rcases n with _ | _ | n
      · simp
      · simp
      · omega
    | succ j ih =>
      obtain ⟨hl, he⟩ := ih
      rw [Function.iterate_succ_apply']
      obtain ⟨hl', he'⟩ := inward_step _ (2 * j + 2) (by rw [hl]; exact he)
      exact ⟨by rw [hl', hl], fun n hn => he' n (by rw [hl]; omega)⟩
  obtain ⟨hl, he⟩ := key k
  apply eq_of_getD _ _ (by rw [hl]; simp)
  intro n hn
  rw [hl] at hn
  rw [he n (by omega), getD_map_range _ K n hn, aerated_coeff]

end Address

namespace Fold

/-- ॐ -> ॐ.(0,1) -/
theorem fc_9c31f8246d0a0889_fold :
    Nat.iterate inward 21 (Origami.A000007.take 40) = Origami.A126120.take 40 ∧ inward (Origami.A126120.take 40) = Origami.A126120.take 40 := by
  have h1 : Origami.A000007.take 40 = (List.range 40).map fun n => if n = 0 then (1 : ℚ) else 0 := by
    decide +kernel
  have h2 : Origami.A126120.take 40 =
      (List.range 40).map fun n => if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0 := by
    rw [Origami.window_A126120]
    exact List.take_of_length_le (by simp)
  rw [h1, h2]
  exact ⟨Address.inward_iterate_unit_every 40 21 (by norm_num), Address.inward_aerated_every 40⟩

end Fold

namespace SunyaAxiom.Series

/-! ## 14. Binomial transform, series: (1 - X)⁻¹ F(X/(1 - X)); J-fraction: α -> α + 1, β kept -/

/-- X (1 - X)⁻¹
      constant coefficient 0 => substitution -/
theorem hasSubst_shiftX :
    PowerSeries.HasSubst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) :=
  PowerSeries.HasSubst.of_constantCoeff_zero' (by simp)

/-- (1 - X)⁻¹ (X (1 - X)⁻¹)^k
      coefficient n = C(n, k) -/
theorem coeff_binomial_monomial (n k : ℕ) :
    PowerSeries.coeff n ((1 - PowerSeries.X : PowerSeries ℚ)⁻¹ *
      (PowerSeries.X * (1 - PowerSeries.X)⁻¹) ^ k) = (Nat.choose n k : ℚ) := by
  have hc : PowerSeries.constantCoeff ((1 - PowerSeries.X : PowerSeries ℚ) ^ (k + 1)) ≠ 0 := by simp
  have hmk : (PowerSeries.mk fun m => ((Nat.choose (k + m) k : ℕ) : ℚ)) =
      ((1 - PowerSeries.X : PowerSeries ℚ) ^ (k + 1))⁻¹ :=
    (PowerSeries.eq_inv_iff_mul_eq_one hc).mpr (PowerSeries.mk_add_choose_mul_one_sub_pow_eq_one ℚ k)
  have h : (1 - PowerSeries.X : PowerSeries ℚ)⁻¹ * (PowerSeries.X * (1 - PowerSeries.X)⁻¹) ^ k =
      PowerSeries.X ^ k * PowerSeries.mk fun m => ((Nat.choose (k + m) k : ℕ) : ℚ) := by
    rw [hmk, ← PowerSeries.inv_pow]
    ring
  rw [h, PowerSeries.coeff_X_pow_mul', PowerSeries.coeff_mk]
  split_ifs with hk
  · rw [Nat.add_sub_cancel' hk]
  · rw [Nat.choose_eq_zero_of_lt (by omega)]
    simp

/-- Binomial transform, series
      coefficient n, (1 - X)⁻¹ F(X/(1 - X)) = Σ_(k ≤ n) C(n, k) F_k
      every F -/
theorem coeff_binomialSeries (F : PowerSeries ℚ) (n : ℕ) :
    PowerSeries.coeff n ((1 - PowerSeries.X : PowerSeries ℚ)⁻¹ *
      (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) F : PowerSeries ℚ)) =
      ∑ k ∈ Finset.range (n + 1), (Nat.choose n k : ℚ) * PowerSeries.coeff k F := by
  have hs := hasSubst_shiftX
  obtain ⟨G, hG⟩ : PowerSeries.X ^ (n + 1) ∣ F - (PowerSeries.trunc (n + 1) F : PowerSeries ℚ) := by
    rw [PowerSeries.X_pow_dvd_iff]
    intro m hm
    rw [map_sub, Polynomial.coeff_coe, PowerSeries.coeff_trunc]
    simp only [hm, ↓reduceIte, sub_self]
  have hF : F = (PowerSeries.trunc (n + 1) F : PowerSeries ℚ) + PowerSeries.X ^ (n + 1) * G := by
    linear_combination hG
  have hp : (Polynomial.aeval (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹)
        (PowerSeries.trunc (n + 1) F) : PowerSeries ℚ) =
      ∑ k ∈ Finset.range (n + 1), PowerSeries.C (PowerSeries.coeff k F) *
        (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) ^ k := by
    rw [Polynomial.aeval_eq_sum_range' (PowerSeries.natDegree_trunc_lt F n)]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [PowerSeries.coeff_trunc]
    simp only [Finset.mem_range.mp hk, ↓reduceIte]
    rw [PowerSeries.smul_eq_C_mul]
  have hσ : (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) F : PowerSeries ℚ) =
      ∑ k ∈ Finset.range (n + 1), PowerSeries.C (PowerSeries.coeff k F) *
        (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) ^ k +
      (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) ^ (n + 1) *
        (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) G : PowerSeries ℚ) := by
    conv_lhs => rw [hF]
    rw [PowerSeries.subst_add hs, PowerSeries.subst_mul hs, PowerSeries.subst_pow hs, PowerSeries.subst_X hs,
      PowerSeries.subst_coe hs, hp]
  rw [hσ, mul_add, map_add, Finset.mul_sum, map_sum]
  have htail : PowerSeries.coeff n ((1 - PowerSeries.X : PowerSeries ℚ)⁻¹ *
      ((PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) ^ (n + 1) *
        (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) G : PowerSeries ℚ))) = 0 := by
    rw [show (1 - PowerSeries.X : PowerSeries ℚ)⁻¹ *
        ((PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) ^ (n + 1) *
          (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) G : PowerSeries ℚ)) =
        PowerSeries.X ^ (n + 1) * ((1 - PowerSeries.X : PowerSeries ℚ)⁻¹ ^ (n + 2) *
          (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) G : PowerSeries ℚ)) by ring,
      PowerSeries.coeff_X_pow_mul', ite_eq_right_iff.mpr (fun h => absurd h (by omega))]
  rw [htail, add_zero]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [show (1 - PowerSeries.X : PowerSeries ℚ)⁻¹ * (PowerSeries.C (PowerSeries.coeff k F) *
      (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) ^ k) =
      PowerSeries.C (PowerSeries.coeff k F) * ((1 - PowerSeries.X : PowerSeries ℚ)⁻¹ *
        (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) ^ k) by ring,
    PowerSeries.coeff_C_mul, coeff_binomial_monomial]
  ring

/-- J-fraction, binomial transform
      (1 - X)⁻¹ J(al, be, T)(X/(1 - X)) = J(al + 1, be, (1 - X)⁻¹ T(X/(1 - X)))
      α -> α + 1, β kept
      every al, be, T -/
theorem binomialSeries_jacobiSeries (al be : List ℚ) (T : PowerSeries ℚ) :
    (1 - PowerSeries.X : PowerSeries ℚ)⁻¹ *
        (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) (jacobiSeries al be T) :
          PowerSeries ℚ) =
      jacobiSeries (al.map (· + 1)) be ((1 - PowerSeries.X : PowerSeries ℚ)⁻¹ *
        (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) T : PowerSeries ℚ)) := by
  induction al generalizing be with
  | nil => rfl
  | cons a al ih =>
    have subst_shiftX_C (c : ℚ) : (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹)
        (PowerSeries.C c) : PowerSeries ℚ) = PowerSeries.C c := by
      rw [PowerSeries.subst_C]
      rfl
    have hs := hasSubst_shiftX
    have hFD := congrArg (PowerSeries.substAlgHom hs) (jacobiSeries_cons_mul a al be T)
    simp only [map_mul, map_sub, map_one, map_pow, PowerSeries.substAlgHom_X] at hFD
    rw [PowerSeries.coe_substAlgHom, subst_shiftX_C, subst_shiftX_C] at hFD
    rw [List.map_cons, jacobiSeries_cons (a + 1), ← ih be.tail]
    rw [eq_comm, PowerSeries.inv_eq_iff_mul_eq_one (by rw [jacobiLevel_constantCoeff]; exact one_ne_zero)]
    have hw : (1 - PowerSeries.X : PowerSeries ℚ)⁻¹ * (1 - PowerSeries.X) = 1 :=
      PowerSeries.inv_mul_cancel _ (by simp)
    have hC : PowerSeries.C (a + 1) = PowerSeries.C a + (1 : PowerSeries ℚ) := by rw [map_add, map_one]
    rw [hC]
    linear_combination hFD +
      (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) (jacobiSeries (a :: al) be T) :
        PowerSeries ℚ) * hw

/-- Moment lists, binomial transform
      `binomialTransform` (mom al be N) = mom (al + 1) be N
      α -> α + 1, β kept
      every al, be, N -/
theorem binomialTransform_mom (al be : List ℚ) (N : ℕ) :
    Origami.binomialTransform (Address.mom al be N) = Address.mom (al.map (· + 1)) be N := by
  rw [mom_eq_range_coeff, mom_eq_range_coeff, Origami.binomialTransform_range]
  refine List.map_congr_left fun n _ => ?_
  have h := binomialSeries_jacobiSeries al be 0
  have h0 : (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹) (0 : PowerSeries ℚ) :
      PowerSeries ℚ) = 0 := by
    rw [← PowerSeries.coe_substAlgHom hasSubst_shiftX, map_zero]
  rw [h0, mul_zero] at h
  rw [← h, coeff_binomialSeries]

end SunyaAxiom.Series

namespace Address

open SunyaAxiom.Series

/-- Catalan series, ℚ
      `Origami.catalanZ` mapped -/
local notation "Cq" => PowerSeries.map (Int.castRingHom ℚ) Origami.catalanZ

/-- Motzkin series
      binomial transform, aerated Catalan: (1 - X)⁻¹ A(X/(1 - X)) -/
local notation "Mq" => (1 - PowerSeries.X : PowerSeries ℚ)⁻¹ *
  (PowerSeries.subst (PowerSeries.X * (1 - PowerSeries.X : PowerSeries ℚ)⁻¹)
    (PowerSeries.expand 2 two_ne_zero Cq) : PowerSeries ℚ)

/-! ## 15. Motzkin: binomial transform, aerated Catalan; α = 1, β = 1 -/

/-- M(n) = Σ_(k ≤ n) C(n, k) A_k, A = aerated Catalan (`Origami.motzkin`) -/
theorem motzkin_eq_binomial_aerated (n : ℕ) :
    Origami.motzkin n = ∑ k ∈ Finset.range (n + 1), (Nat.choose n k : ℚ) *
      (if k % 2 = 0 then ((catalan (k / 2) : ℕ) : ℚ) else 0) := by
  have h1 : ∑ k ∈ Finset.range (n + 1), (Nat.choose n k : ℚ) *
      (if k % 2 = 0 then ((catalan (k / 2) : ℕ) : ℚ) else 0) =
      ∑ k ∈ Finset.range (2 * n + 2), (Nat.choose n k : ℚ) *
        (if k % 2 = 0 then ((catalan (k / 2) : ℕ) : ℚ) else 0) := by
    apply Finset.sum_subset
    · intro k hk
      simp only [Finset.mem_range] at hk ⊢
      omega
    · intro k _ hk'
      simp only [Finset.mem_range, not_lt] at hk'
      rw [Nat.choose_eq_zero_of_lt (by omega)]
      simp
  have h2 : ∑ k ∈ (Finset.range (n + 1)).image (fun j => 2 * j),
      (Nat.choose n k : ℚ) * (if k % 2 = 0 then ((catalan (k / 2) : ℕ) : ℚ) else 0) =
      ∑ k ∈ Finset.range (2 * n + 2), (Nat.choose n k : ℚ) *
        (if k % 2 = 0 then ((catalan (k / 2) : ℕ) : ℚ) else 0) := by
    apply Finset.sum_subset
    · intro k hk
      simp only [Finset.mem_image, Finset.mem_range] at hk ⊢
      obtain ⟨j, hj, rfl⟩ := hk
      omega
    · intro k hk hk'
      simp only [Finset.mem_range] at hk
      simp only [Finset.mem_image, Finset.mem_range, not_exists, not_and] at hk'
      have hodd : k % 2 = 1 := by
        by_contra h
        exact hk' (k / 2) (by omega) (by omega)
      simp [hodd]
  rw [Finset.sum_image (fun x _ y _ h => by omega)] at h2
  unfold Origami.motzkin
  rw [h1, ← h2]
  refine Finset.sum_congr rfl fun j _ => ?_
  simp only [Nat.mul_mod_right, Nat.mul_div_cancel_left j two_pos, ite_true]

/-- Motzkin series M = (1 - X)⁻¹ A(X/(1 - X)): M (1 - X - X² M) = 1 (`binomialSeries_jacobiSeries`) -/
theorem motzkin_level :
    Mq * (1 - PowerSeries.C 1 * PowerSeries.X - PowerSeries.C 1 * PowerSeries.X ^ 2 * Mq) = 1 := by
  have h := binomialSeries_jacobiSeries [0] [1] (PowerSeries.expand 2 two_ne_zero Cq)
  have hA : jacobiSeries [0] [1] (PowerSeries.expand 2 two_ne_zero Cq) = PowerSeries.expand 2 two_ne_zero Cq :=
    jacobiSeries_replicate_fixed 0 1 _ aerated_level 1
  rw [hA] at h
  simp only [List.map_cons, List.map_nil, zero_add] at h
  have hJ := jacobiSeries_cons_mul 1 [] [1] Mq
  simp only [List.headD_cons, List.tail_cons, jacobiSeries_nil] at hJ
  rw [← h] at hJ
  exact hJ

/-- ॐ.(0,1).(1), Motzkin
      mom (1, …, 1) (1, …, 1) N = M(n), n < N
      N ≤ 2(L + 1)
      every L, N -/
theorem mom_motzkin_every (L N : ℕ) (hN : N ≤ 2 * (L + 1)) :
    mom (List.replicate (L + 1) 1) (List.replicate (L + 1) 1) N = (List.range N).map Origami.motzkin := by
  rw [mom_eq_of_jacobiSeries _ _ _ _ (jacobiSeries_replicate_fixed 1 1 _ motzkin_level (L + 1)) N
    (by simp only [List.length_replicate]; omega)]
  exact List.map_congr_left fun n _ => by
    rw [coeff_binomialSeries, motzkin_eq_binomial_aerated]
    exact Finset.sum_congr rfl fun k _ => by rw [aerated_coeff]

/-- ॐ.(0,1).(1)
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_1d0cb4e0eb914ada : (mom [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
      [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] 24).map (fun m => (1 : Rat) * m) = fc_1d0cb4e0eb914ada_data := by
  rw [mom_congr_beta_of_all _ _ (List.replicate (11 + 1) 1) 24 (by decide +kernel),
    show ([1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] : List ℚ) = List.replicate (11 + 1) 1 from rfl,
    mom_motzkin_every 11 24 (by norm_num)]
  unfold Origami.motzkin
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- ॐ.(0,1).(1), Motzkin
      Euclid's quotients, first N terms: (-1)^i (z - 1), i < N/2
      every N -/
theorem cf_motzkin_every (N : ℕ) :
    Origami.continuedFractionOf ((List.range N).map Origami.motzkin) =
      (List.range (N / 2)).map fun i => [-(-1) ^ i, (-1) ^ i] := by
  rw [← mom_motzkin_every N N (by omega),
    Origami.continuedFractionOf_mom_one _ _ (fun i => (-1) ^ i) (by simp) (fun i hi => ?_) (fun i hi => ?_) N,
    show min (List.replicate (N + 1) (1 : ℚ)).length (N / 2) = N / 2 by
      simp only [List.length_replicate]; omega]
  · refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    rw [List.getD_replicate _ (by omega)]
    simp
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    exact neg_one_pow_succ_div i
  · simp only [List.length_replicate] at hi
    rw [List.getD_replicate _ (by omega)]
    norm_num

end Address

namespace Fold

/-- ॐ.(0,1) -> ॐ.(0,1).(1) -/
theorem fc_1d0cb4e0eb914ada_fold :
    Origami.binomialTransform (Origami.A126120.take 40) = Origami.A001006.take 40 := by
  rw [show Origami.A126120.take 40 = (List.range 40).map (fun n =>
      if n % 2 = 0 then ((catalan (n / 2) : ℕ) : ℚ) else 0) by
      rw [Origami.window_A126120]; exact List.take_of_length_le (by simp),
    show Origami.A001006.take 40 = (List.range 40).map Origami.motzkin by
      rw [Origami.window_A001006]; exact List.take_of_length_le (by simp), Origami.binomialTransform_range]
  exact List.map_congr_left fun n _ => (Address.motzkin_eq_binomial_aerated n).symm

end Fold

namespace Origami

/-- A001006, 40 terms
      partial quotients `q_A001006` -/
theorem cf_A001006 : cfQuotientsAre A001006 q_A001006 = true := by
  rw [cfQuotientsAre, window_A001006, Address.cf_motzkin_every]
  decide +kernel

end Origami
/-! # Denominators' recurrence
      CHARPOLY rows (Laguerre, Legendre)
      letters read back
      truncation
      Padé blocks
      closed-word folds -/

namespace SunyaAxiom.Series

open Polynomial

/-- K + 2 levels, letters a, weights b: steps = (X - a (K + 1)) × (K + 1 levels) - b (K + 1) × (K levels)
      numerator, denominator alike -/
theorem steps_three_term (a b : ℕ → ℚ) (K : ℕ) :
    Pair.steps X ((List.range (K + 2)).map fun i => (C (a i), C (b i))) (Pair.crease Pair.given) =
      ((X - C (a (K + 1))) *
          (Pair.steps X ((List.range (K + 1)).map fun i => (C (a i), C (b i))) (Pair.crease Pair.given)).1 -
          C (b (K + 1)) *
            (Pair.steps X ((List.range K).map fun i => (C (a i), C (b i))) (Pair.crease Pair.given)).1,
        (X - C (a (K + 1))) *
          (Pair.steps X ((List.range (K + 1)).map fun i => (C (a i), C (b i))) (Pair.crease Pair.given)).2 -
          C (b (K + 1)) *
            (Pair.steps X ((List.range K).map fun i => (C (a i), C (b i))) (Pair.crease Pair.given)).2) := by
  have steps_const_linear (ps : List (ℚ × ℚ)) (v : Polynomial ℚ × Polynomial ℚ) :
      Pair.steps X (ps.map fun p => (C p.1, C p.2)) v =
        (v.1 * (Pair.steps X (ps.map fun p => (C p.1, C p.2)) (1, 0)).1 +
            v.2 * (Pair.steps X (ps.map fun p => (C p.1, C p.2)) (0, 1)).1,
          v.1 * (Pair.steps X (ps.map fun p => (C p.1, C p.2)) (1, 0)).2 +
            v.2 * (Pair.steps X (ps.map fun p => (C p.1, C p.2)) (0, 1)).2) := by
    induction ps generalizing v with
    | nil => simp [Pair.steps]
    | cons p ps ih =>
      have steps_cons (l : Polynomial ℚ × Polynomial ℚ) (ls : List (Polynomial ℚ × Polynomial ℚ)) (w) :
          Pair.steps X (l :: ls) w = Pair.step X l.1 l.2 (Pair.steps X ls w) := rfl
      simp only [List.map_cons, steps_cons, step_X_C]
      rw [ih v, ih (1, 0), ih (0, 1)]
      refine Prod.ext ?_ ?_ <;> simp only <;> ring
  have hl : ∀ n, ((List.range n).map fun i => (C (a i), C (b i))) =
      ((List.range n).map fun i => (a i, b i)).map fun p => (C p.1, C p.2) := fun n => by
    rw [List.map_map]; rfl
  have happ : ∀ (l₁ l₂ : List (Polynomial ℚ × Polynomial ℚ)) (v : Polynomial ℚ × Polynomial ℚ),
      Pair.steps X (l₁ ++ l₂) v = Pair.steps X l₁ (Pair.steps X l₂ v) := fun l₁ l₂ v => by
    simp [Pair.steps, List.foldr_append]
  rw [show List.range (K + 2) = List.range (K + 1) ++ [K + 1] from List.range_succ, List.map_append, happ]
  rw [show Pair.steps X ([K + 1].map fun i => (C (a i), C (b i))) (Pair.crease Pair.given) =
      ((C (b (K + 1)) : Polynomial ℚ), X - C (a (K + 1))) by
    simp [Pair.steps, step_X_C, Pair.crease, Pair.given]]
  rw [hl (K + 1), steps_const_linear]
  have h10 : Pair.steps X (((List.range (K + 1)).map fun i => (a i, b i)).map fun p => (C p.1, C p.2))
      (1, 0) = (-(Pair.steps X ((List.range K).map fun i => (C (a i), C (b i))) (Pair.crease Pair.given)).1,
        -(Pair.steps X ((List.range K).map fun i => (C (a i), C (b i))) (Pair.crease Pair.given)).2) := by
    rw [← hl (K + 1), show List.range (K + 1) = List.range K ++ [K] from List.range_succ, List.map_append,
      happ]
    rw [show Pair.steps X ([K].map fun i => (C (a i), C (b i))) ((1, 0) : Polynomial ℚ × Polynomial ℚ) =
        ((0 : Polynomial ℚ), -1) by simp [Pair.steps, step_X_C]]
    rw [hl K, steps_const_linear]
    simp [Pair.crease, Pair.given]
  rw [h10, ← hl (K + 1)]
  simp only [Pair.crease, Pair.given]
  refine Prod.ext ?_ ?_ <;> simp only <;> ring

/-- denominators, coefficients c n j
      c 0 = 1
      c 1 = z - a 0
      c (n + 2) = (z - a (n + 1)) c (n + 1) - b (n + 1) c n
      every n, j -/
theorem steps_coeff_of_rec (a b : ℕ → ℚ) (c : ℕ → ℕ → ℚ)
    (h0 : ∀ j, c 0 j = if j = 0 then 1 else 0)
    (h1 : ∀ j, c 1 j = if j = 1 then 1 else if j = 0 then -a 0 else 0)
    (hs : ∀ n j, c (n + 2) j = (if j = 0 then 0 else c (n + 1) (j - 1)) - a (n + 1) * c (n + 1) j -
      b (n + 1) * c n j) (n j : ℕ) :
    (Pair.steps X ((List.range n).map fun i => (C (a i), C (b i))) (Pair.crease Pair.given)).2.coeff j =
      c n j := by
  induction n using Nat.strong_induction_on generalizing j with
  | _ n ih =>
    rcases n with _ | _ | n
    · simp [Pair.steps, Pair.crease, Pair.given, Polynomial.coeff_one, h0]
    · rw [h1]
      simp only [Pair.steps, Pair.crease, Pair.given]
      rcases j with _ | _ | j <;>
        simp [Pair.step, Pair.place, Pair.shift, Pair.crease, Polynomial.coeff_X, Polynomial.coeff_C]
    · rw [steps_three_term]
      simp only [Polynomial.coeff_sub, sub_mul, Polynomial.coeff_C_mul, ih (n + 1) (by omega),
        ih n (by omega)]
      rw [hs]
      rcases j with _ | j
      · simp [ih (n + 1) (by omega)]
      · simp [Polynomial.coeff_X_mul, ih (n + 1) (by omega)]

/-- jpair, K levels
      trimmed denominator = coefficients 0 .. K, denominator's polynomial -/
theorem jpair_trim_eq_coeff (al be : List ℚ) (K : ℕ) :
    trim (jpair al be K).2 = (List.range (K + 1)).map fun j => (toPoly (jpair al be K).2).coeff j := by
  apply eq_of_getD _ _ (by rw [jpair_trim_length, List.length_map, List.length_range])
  intro n hn
  rw [jpair_trim_length] at hn
  rw [Origami.range_map_getD _ _ hn, ← toPoly_coeff, toPoly_trim]

end SunyaAxiom.Series

namespace Origami

open Polynomial SunyaAxiom.Series

/-- CHARPOLY rows
      T's row i = t i 0 .. t i i (i ≤ R)
      t i j = t i i × coefficient j, det(z - J_i) => true -/
theorem charpolyRowsAre_of_coeff (al be T : List ℚ) (R : ℕ) (t : ℕ → ℕ → ℚ)
    (hT : ∀ i ≤ R, ∀ j ≤ i, T.getD (row0 i + j) 0 = t i j)
    (hrow : ∀ i ≤ R, ∀ j ≤ i, t i j = t i i * (toPoly (jpair al be i).2).coeff j) :
    charpolyRowsAre al be T R = true := by
  unfold charpolyRowsAre
  simp only [List.all_eq_true, List.mem_range]
  intro i hi
  have hrowT : ((List.range (i + 1)).map fun j => T.getD (row0 i + j) 0) =
      (List.range (i + 1)).map (t i) :=
    List.map_congr_left fun j hj => hT i (by omega) j (by rw [List.mem_range] at hj; omega)
  have hD : (charpolyRows al be R).getD i [] = trim (jpair al be i).2 := by
    show (jrows al be R).getD i [] = _
    unfold jrows
    exact range_map_getD _ _ hi
  rw [hrowT, hD, jpair_trim_eq_coeff, List.map_map, range_map_getD _ _ (Nat.lt_succ_self i)]
  apply beq_iff_eq.mpr
  refine List.map_congr_left fun j hj => ?_
  rw [List.mem_range] at hj
  exact hrow i (by omega) j (by omega)

/-! ### Laguerre rows: letters 2k + 1, (k + 1)^2 -/

/-- C(j + d, j) (j + d)!/j! = (j + d)!²/(j!² d!) -/
theorem choose_factorial_div_eq (j d : ℕ) :
    ((Nat.choose (j + d) j : ℕ) : ℚ) * (((j + d).factorial : ℕ) : ℚ) / ((j.factorial : ℕ) : ℚ) =
      (((j + d).factorial : ℕ) : ℚ) ^ 2 / (((j.factorial : ℕ) : ℚ) ^ 2 * ((d.factorial : ℕ) : ℚ)) := by
  rw [Nat.cast_choose ℚ (Nat.le_add_right j d), Nat.add_sub_cancel_left]
  have h1 : ((j.factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h2 : ((d.factorial : ℕ) : ℚ) ≠ 0 := by positivity
  field_simp

/-- F n j = C(n, j) n!/j!: F (n + 2) (j + 1) = F (n + 1) j + (2n + 3) F (n + 1) (j + 1) - (n + 1)^2 F n (j + 1) -/
theorem laguerre_unsigned_rec (n j : ℕ) :
    ((Nat.choose (n + 2) (j + 1) : ℕ) : ℚ) * (((n + 2).factorial : ℕ) : ℚ) / (((j + 1).factorial : ℕ) : ℚ) =
      ((Nat.choose (n + 1) j : ℕ) : ℚ) * (((n + 1).factorial : ℕ) : ℚ) / ((j.factorial : ℕ) : ℚ) +
      (2 * (n : ℚ) + 3) * (((Nat.choose (n + 1) (j + 1) : ℕ) : ℚ) * (((n + 1).factorial : ℕ) : ℚ) /
        (((j + 1).factorial : ℕ) : ℚ)) -
      ((n : ℚ) + 1) ^ 2 * (((Nat.choose n (j + 1) : ℕ) : ℚ) * ((n.factorial : ℕ) : ℚ) /
        (((j + 1).factorial : ℕ) : ℚ)) := by
  rcases Nat.lt_or_ge n (j + 1) with h | h
  · rw [Nat.choose_eq_zero_of_lt h]
    rcases Nat.lt_or_ge (n + 1) (j + 1) with h' | h'
    · rw [Nat.choose_eq_zero_of_lt h']
      rcases Nat.lt_or_ge (n + 2) (j + 1) with h'' | h''
      · rw [Nat.choose_eq_zero_of_lt h'', Nat.choose_eq_zero_of_lt (show n + 1 < j by omega)]
        simp
      · obtain rfl : j = n + 1 := by omega
        rw [Nat.choose_self, Nat.choose_self]
        have h1 : (((n + 1 + 1).factorial : ℕ) : ℚ) ≠ 0 := by positivity
        have h2 : (((n + 1).factorial : ℕ) : ℚ) ≠ 0 := by positivity
        field_simp
        simp
    · obtain rfl : n = j := by omega
      rw [Nat.choose_self]
      have e1 := choose_factorial_div_eq (n + 1) 1
      have e2 := choose_factorial_div_eq n 1
      rw [show n + 1 + 1 = n + 2 by ring] at e1
      rw [e1, e2]
      simp only [Nat.cast_one, Nat.factorial_succ, Nat.cast_mul]
      have h3 : ((n.factorial : ℕ) : ℚ) ≠ 0 := by positivity
      push_cast
      field_simp
      ring
  · obtain ⟨m, rfl⟩ : ∃ m, n = j + 1 + m := ⟨n - (j + 1), by omega⟩
    have e1 := choose_factorial_div_eq (j + 1) (m + 2)
    have e2 := choose_factorial_div_eq j (m + 2)
    have e3 := choose_factorial_div_eq (j + 1) (m + 1)
    have e4 := choose_factorial_div_eq (j + 1) m
    rw [show j + 1 + (m + 2) = j + 1 + m + 2 by ring] at e1
    rw [show j + (m + 2) = j + 1 + m + 1 by ring] at e2
    rw [show j + 1 + (m + 1) = j + 1 + m + 1 by ring] at e3
    rw [e1, e2, e3, e4]
    simp only [Nat.factorial_succ, Nat.cast_mul]
    have h3 : ((m.factorial : ℕ) : ℚ) ≠ 0 := by positivity
    have h4 : ((j.factorial : ℕ) : ℚ) ≠ 0 := by positivity
    have h5 : (((j + 1 + m).factorial : ℕ) : ℚ) ≠ 0 := by positivity
    push_cast
    field_simp
    ring

/-- jpair al be n, letters = a(i) (i < n), weights be's entry i - 1 = b(i) (1 ≤ i < n), b(0) = 1: pair = steps, letters a, weights b -/
theorem toPoly_jpair_of (al be : List ℚ) (a b : ℕ → ℚ) (n : ℕ) (hb0 : b 0 = 1)
    (ha : ∀ i < n, al.getD i 0 = a i) (hb : ∀ i, i + 1 < n → be.getD i 0 = b (i + 1)) :
    Prod.map toPoly toPoly (jpair al be n) =
      SunyaAxiom.Pair.steps X ((List.range n).map fun i => (C (a i), C (b i)))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given) := by
  rw [toPoly_jpair]
  congr 1
  refine List.map_congr_left fun i hi => ?_
  rw [List.mem_range] at hi
  rw [ha i hi]
  rcases i with _ | i
  · simp [hb0]
  · simp only [Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
    rw [hb i hi]

/-- jpair, letters al, be
      al's entry k = 2k + 1, be's entry k = (k + 1)^2 (k < n): denominator n, coefficient j = (-1)^(n + j) C(n, j) n!/j! -/
theorem laguerre_jpair_coeff (al be : List ℚ) (n j : ℕ)
    (ha : ∀ k < n, al.getD k 0 = ((2 * k + 1 : ℕ) : ℚ)) (hb : ∀ k, k + 1 < n → be.getD k 0 = (((k + 1) ^ 2 : ℕ) : ℚ)) :
    (toPoly (jpair al be n).2).coeff j =
      (-1 : ℚ) ^ (n + j) * ((Nat.choose n j : ℕ) : ℚ) * ((n.factorial : ℕ) : ℚ) / ((j.factorial : ℕ) : ℚ) := by
  have h := toPoly_jpair_of al be (fun i => ((2 * i + 1 : ℕ) : ℚ)) (fun i => if i = 0 then 1 else ((i ^ 2 : ℕ) : ℚ))
    n (by simp) ha (fun k hk => by rw [hb k hk]; simp)
  rw [show toPoly (jpair al be n).2 = (Prod.map toPoly toPoly (jpair al be n)).2 from rfl, h]
  refine steps_coeff_of_rec (fun i => ((2 * i + 1 : ℕ) : ℚ)) (fun i => if i = 0 then 1 else ((i ^ 2 : ℕ) : ℚ))
    (fun n j => (-1 : ℚ) ^ (n + j) * ((Nat.choose n j : ℕ) : ℚ) * ((n.factorial : ℕ) : ℚ) /
      ((j.factorial : ℕ) : ℚ)) (fun j => ?_) (fun j => ?_) (fun n j => ?_) n j
  · rcases j with _ | j <;> simp
  · rcases j with _ | _ | j
    · simp
    · simp
    · simp [Nat.choose_eq_zero_of_lt (show 1 < j + 1 + 1 by omega)]
  · simp only [Nat.add_one_ne_zero, ↓reduceIte]
    rcases j with _ | j
    · simp only [Nat.choose_zero_right, Nat.factorial_zero, Nat.cast_one, ↓reduceIte, add_zero,
        Nat.factorial_succ, Nat.cast_mul]
      push_cast
      ring
    · have e := laguerre_unsigned_rec n j
      simp only [Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
      have s1 : (-1 : ℚ) ^ (n + 2 + (j + 1)) = -((-1 : ℚ) ^ (n + j)) := by ring
      have s2 : (-1 : ℚ) ^ (n + 1 + j) = -((-1 : ℚ) ^ (n + j)) := by ring
      have s3 : (-1 : ℚ) ^ (n + 1 + (j + 1)) = (-1 : ℚ) ^ (n + j) := by ring
      have s4 : (-1 : ℚ) ^ (n + (j + 1)) = -((-1 : ℚ) ^ (n + j)) := by ring
      rw [s1, s2, s3, s4]
      push_cast at e ⊢
      linear_combination (-((-1 : ℚ) ^ (n + j))) * e

/-- CHARPOLY, Laguerre, every R
      al's entry k = 2k + 1, be's entry k = (k + 1)^2 (k ≤ R)
      row i = i! L_i(z): T_ij = (-1)^j C(i, j) i!/j! (`origami_concise_cf.tex`:83) => true -/
theorem charpolyRowsAre_laguerre_of (al be : List ℚ) (R : ℕ)
    (ha : ∀ k ≤ R, al.getD k 0 = ((2 * k + 1 : ℕ) : ℚ)) (hb : ∀ k ≤ R, be.getD k 0 = (((k + 1) ^ 2 : ℕ) : ℚ)) :
    charpolyRowsAre al be
      ((List.range (R + 1)).flatMap fun i => (List.range (i + 1)).map fun j =>
        (-1 : ℚ) ^ j * ((Nat.choose i j : ℕ) : ℚ) * ((Nat.factorial i : ℕ) : ℚ) / ((Nat.factorial j : ℕ) : ℚ))
      R = true := by
  refine charpolyRowsAre_of_coeff al be _ R
    (fun i j => (-1 : ℚ) ^ j * ((Nat.choose i j : ℕ) : ℚ) * ((Nat.factorial i : ℕ) : ℚ) /
      ((Nat.factorial j : ℕ) : ℚ)) (fun i hi j hj => triangle_getD _ (by omega) hj) (fun i hi j hj => ?_)
  rw [laguerre_jpair_coeff al be i j (fun k hk => ha k (by omega)) (fun k hk => hb k (by omega)),
    Nat.choose_self, pow_add]
  have hf : ((Nat.factorial i : ℕ) : ℚ) ≠ 0 := by positivity
  rcases neg_one_pow_eq_or ℚ i with h | h <;> rw [h] <;> field_simp <;> ring

/-- step 27's rows, window R = 8: A021009 = rows i! L_i(z)
      every-R law -/
theorem step27_rows : charpolyRowsAre A005408 A000290_1 A021009 8 = true := by
  rw [show A021009 = (List.range 9).flatMap fun i => (List.range (i + 1)).map fun j =>
      (-1 : ℚ) ^ j * ((Nat.choose i j : ℕ) : ℚ) * ((Nat.factorial i : ℕ) : ℚ) / ((Nat.factorial j : ℕ) : ℚ) by
    decide +kernel]
  refine charpolyRowsAre_laguerre_of _ _ 8 (fun k hk => ?_) (fun k hk => ?_)
  · rw [window_A005408]; exact range_map_getD _ _ (by omega)
  · rw [window_A000290_1]; exact range_map_getD _ _ (by omega)

/-! ### Legendre rows: letters 0, l^2/(4l^2 - 1) (`Nucleons.legendreMonic`) -/

/-- `Nucleons.legendreMonic`: m + 1 + 2k... entries, n + 1 entries -/
theorem legendreMonic_length (n : ℕ) :
    (Nucleons.legendreMonic n).length = n + 1 := by
  unfold Nucleons.legendreMonic
  simp

/-- monic Legendre, row m + 2k, coefficient m: (-1)^k (2m + 2k)! (m + 2k)!²/(k! (m + k)! m! (2m + 4k)!) -/
theorem legendreMonic_getD_even (m k : ℕ) :
    (Nucleons.legendreMonic (m + 2 * k)).getD m 0 =
      (-1 : ℚ) ^ k * (((2 * m + 2 * k).factorial : ℕ) : ℚ) * (((m + 2 * k).factorial : ℕ) : ℚ) ^ 2 /
        (((k.factorial : ℕ) : ℚ) * (((m + k).factorial : ℕ) : ℚ) * ((m.factorial : ℕ) : ℚ) *
          (((2 * m + 4 * k).factorial : ℕ) : ℚ)) := by
  unfold Nucleons.legendreMonic
  simp only []
  rw [range_map_getD _ _ (show m < m + 2 * k + 1 by omega), Nat.add_sub_cancel_left,
    ite_eq_right (by omega), Nat.mul_div_cancel_left k two_pos,
    show 2 * (m + 2 * k) - 2 * k = 2 * m + 2 * k by omega, show m + 2 * k - k = m + k by omega,
    Nat.add_sub_cancel, show 2 * (m + 2 * k) = 2 * m + 4 * k by ring, parity_sign]
  have h1 : ((k.factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h2 : (((m + k).factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h3 : ((m.factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h4 : (((2 * m + 4 * k).factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h5 : (((m + 2 * k).factorial : ℕ) : ℚ) ≠ 0 := by positivity
  push_cast
  field_simp

/-- monic Legendre, row n, coefficient j
      n < j | n - j odd => 0 -/
theorem legendreMonic_getD_zero (n j : ℕ) (h : n < j ∨ (n - j) % 2 = 1) :
    (Nucleons.legendreMonic n).getD j 0 = 0 := by
  rcases h with h | h
  · exact List.getD_eq_default _ _ (by rw [legendreMonic_length]; omega)
  · by_cases hj : j < n + 1
    · unfold Nucleons.legendreMonic
      simp only []
      rw [range_map_getD _ _ hj, ite_eq_left h]
    · exact List.getD_eq_default _ _ (by rw [legendreMonic_length]; omega)

/-- monic Legendre coefficients L'(m, k) (row m + 2k, coefficient m): β = (r + 2k + 2)^2/((2r + 4k + 3)(2r + 4k + 5)): L'(r + 1, k + 1) = L'(r, k + 1) - β L'(r + 1, k) -/
theorem legendre_monic_rec (r k : ℕ) :
    (-1 : ℚ) ^ (k + 1) * (((2 * (r + 1) + 2 * (k + 1)).factorial : ℕ) : ℚ) *
        ((((r + 1) + 2 * (k + 1)).factorial : ℕ) : ℚ) ^ 2 /
        ((((k + 1).factorial : ℕ) : ℚ) * ((((r + 1) + (k + 1)).factorial : ℕ) : ℚ) *
          (((r + 1).factorial : ℕ) : ℚ) * (((2 * (r + 1) + 4 * (k + 1)).factorial : ℕ) : ℚ)) =
      (-1 : ℚ) ^ (k + 1) * (((2 * r + 2 * (k + 1)).factorial : ℕ) : ℚ) *
          (((r + 2 * (k + 1)).factorial : ℕ) : ℚ) ^ 2 /
          ((((k + 1).factorial : ℕ) : ℚ) * (((r + (k + 1)).factorial : ℕ) : ℚ) *
            ((r.factorial : ℕ) : ℚ) * (((2 * r + 4 * (k + 1)).factorial : ℕ) : ℚ)) -
        ((r : ℚ) + 2 * k + 2) ^ 2 / ((2 * ((r : ℚ) + 2 * k + 2) - 1) * (2 * ((r : ℚ) + 2 * k + 2) + 1)) *
          ((-1 : ℚ) ^ k * (((2 * (r + 1) + 2 * k).factorial : ℕ) : ℚ) *
            ((((r + 1) + 2 * k).factorial : ℕ) : ℚ) ^ 2 /
            (((k.factorial : ℕ) : ℚ) * ((((r + 1) + k).factorial : ℕ) : ℚ) *
              (((r + 1).factorial : ℕ) : ℚ) * (((2 * (r + 1) + 4 * k).factorial : ℕ) : ℚ))) := by
  rw [show 2 * (r + 1) + 2 * (k + 1) = (2 * r + 2 * k + 2) + 2 by ring,
    show (r + 1) + 2 * (k + 1) = (r + 2 * k + 1) + 2 by ring,
    show (r + 1) + (k + 1) = (r + k + 1) + 1 by ring,
    show 2 * (r + 1) + 4 * (k + 1) = (2 * r + 4 * k + 2) + 4 by ring,
    show 2 * r + 2 * (k + 1) = 2 * r + 2 * k + 2 by ring,
    show r + 2 * (k + 1) = (r + 2 * k + 1) + 1 by ring,
    show r + (k + 1) = r + k + 1 by ring,
    show 2 * r + 4 * (k + 1) = (2 * r + 4 * k + 2) + 2 by ring,
    show 2 * (r + 1) + 2 * k = 2 * r + 2 * k + 2 by ring,
    show (r + 1) + 2 * k = r + 2 * k + 1 by ring,
    show (r + 1) + k = r + k + 1 by ring,
    show 2 * (r + 1) + 4 * k = 2 * r + 4 * k + 2 by ring]
  simp only [Nat.factorial_succ, Nat.cast_mul]
  have h1 : ((k.factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h2 : (((r + k + 1).factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h3 : ((r.factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h4 : (((2 * r + 4 * k + 2).factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h6 : 2 * ((r : ℚ) + 2 * k + 2) - 1 ≠ 0 := by
    have : (0 : ℚ) ≤ r + 2 * k := by positivity
    linarith
  have h7 : 2 * ((r : ℚ) + 2 * k + 2) + 1 ≠ 0 := by
    have : (0 : ℚ) ≤ r + 2 * k := by positivity
    linarith
  push_cast
  field_simp
  ring

/-- monic Legendre, constant terms L'(0, k)
      L'(0, k + 1) = -β L'(0, k), β = (2k + 1)^2/((4k + 1)(4k + 3)) -/
theorem legendre_monic_rec_zero (k : ℕ) :
    (-1 : ℚ) ^ (k + 1) * (((2 * 0 + 2 * (k + 1)).factorial : ℕ) : ℚ) * (((0 + 2 * (k + 1)).factorial : ℕ) : ℚ) ^ 2 /
        ((((k + 1).factorial : ℕ) : ℚ) * (((0 + (k + 1)).factorial : ℕ) : ℚ) * (((0 : ℕ).factorial : ℕ) : ℚ) *
          (((2 * 0 + 4 * (k + 1)).factorial : ℕ) : ℚ)) =
      -(((2 * k : ℕ) : ℚ) + 1) ^ 2 / ((2 * (((2 * k : ℕ) : ℚ) + 1) - 1) * (2 * (((2 * k : ℕ) : ℚ) + 1) + 1)) *
        ((-1 : ℚ) ^ k * (((2 * 0 + 2 * k).factorial : ℕ) : ℚ) * (((0 + 2 * k).factorial : ℕ) : ℚ) ^ 2 /
          (((k.factorial : ℕ) : ℚ) * (((0 + k).factorial : ℕ) : ℚ) * (((0 : ℕ).factorial : ℕ) : ℚ) *
            (((2 * 0 + 4 * k).factorial : ℕ) : ℚ))) := by
  simp only [Nat.mul_zero, Nat.zero_add, Nat.factorial_zero, Nat.cast_one, mul_one]
  rw [show 2 * (k + 1) = 2 * k + 1 + 1 by ring, show 4 * (k + 1) = 4 * k + 1 + 1 + 1 + 1 by ring]
  simp only [Nat.factorial_succ, Nat.cast_mul]
  have h1 : ((k.factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h2 : (((2 * k).factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h3 : (((4 * k).factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h6 : 4 * (k : ℚ) + 1 ≠ 0 := by
    have : (0 : ℚ) ≤ (k : ℚ) := by positivity
    linarith
  have h7 : 4 * (k : ℚ) + 3 ≠ 0 := by
    have : (0 : ℚ) ≤ (k : ℚ) := by positivity
    linarith
  push_cast
  rw [show 2 * (2 * (k : ℚ) + 1) - 1 = 4 * k + 1 by ring, show 2 * (2 * (k : ℚ) + 1) + 1 = 4 * k + 3 by ring]
  field_simp
  ring

/-- monic Legendre, row n
      coefficient n = 1 -/
theorem legendreMonic_getD_self (n : ℕ) :
    (Nucleons.legendreMonic n).getD n 0 = 1 := by
  have h := legendreMonic_getD_even n 0
  simp only [Nat.mul_zero, Nat.add_zero] at h
  rw [h]
  have h1 : ((n.factorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h2 : (((2 * n).factorial : ℕ) : ℚ) ≠ 0 := by positivity
  field_simp
  simp

/-- Legendre letters a = 0, weights i^2/((2i - 1)(2i + 1)) (b 0 = 1): denominator n, coefficient j = `Nucleons.legendreMonic` n's entry j
      every n, j -/
theorem legendre_steps_coeff (n j : ℕ) :
    (SunyaAxiom.Pair.steps X ((List.range n).map fun (i : ℕ) =>
        (C (0 : ℚ), C (if i = 0 then 1 else ((i : ℕ) : ℚ) ^ 2 / ((2 * ((i : ℕ) : ℚ) - 1) * (2 * ((i : ℕ) : ℚ) + 1)))))
        (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2.coeff j = (Nucleons.legendreMonic n).getD j 0 := by
  refine steps_coeff_of_rec (fun _ => (0 : ℚ))
    (fun (i : ℕ) => if i = 0 then 1 else ((i : ℕ) : ℚ) ^ 2 / ((2 * ((i : ℕ) : ℚ) - 1) * (2 * ((i : ℕ) : ℚ) + 1)))
    (fun n j => (Nucleons.legendreMonic n).getD j 0) (fun j => ?_) (fun j => ?_) (fun n j => ?_) n j
  · rcases j with _ | j
    · exact legendreMonic_getD_self 0
    · simp only [Nat.add_one_ne_zero, ↓reduceIte]
      exact legendreMonic_getD_zero 0 (j + 1) (Or.inl (by omega))
  · rcases j with _ | _ | j
    · simp only [↓reduceIte, neg_zero]
      exact legendreMonic_getD_zero 1 0 (Or.inr (by norm_num))
    · exact legendreMonic_getD_self 1
    · simp only [show j + 1 + 1 ≠ 1 by omega, show j + 1 + 1 ≠ 0 by omega, ↓reduceIte]
      exact legendreMonic_getD_zero 1 (j + 1 + 1) (Or.inl (by omega))
  · simp only [zero_mul, sub_zero, Nat.add_one_ne_zero, ↓reduceIte]
    by_cases hj : n + 2 < j
    · rw [legendreMonic_getD_zero (n + 2) j (Or.inl hj), legendreMonic_getD_zero n j (Or.inl (by omega)),
        ite_eq_right (by omega), legendreMonic_getD_zero (n + 1) (j - 1) (Or.inl (by omega))]
      ring
    · by_cases hd : (n + 2 - j) % 2 = 1
      · rw [legendreMonic_getD_zero (n + 2) j (Or.inr hd)]
        have hn : (Nucleons.legendreMonic n).getD j 0 = 0 := by
          by_cases hjn : n < j
          · exact legendreMonic_getD_zero n j (Or.inl hjn)
          · exact legendreMonic_getD_zero n j (Or.inr (by omega))
        rw [hn]
        by_cases hj0 : j = 0
        · rw [ite_eq_left hj0]; ring
        · rw [ite_eq_right hj0, legendreMonic_getD_zero (n + 1) (j - 1) (Or.inr (by omega))]; ring
      · obtain ⟨k, hk⟩ : ∃ k, n + 2 = j + 2 * k := ⟨(n + 2 - j) / 2, by omega⟩
        rcases k with _ | k
        · obtain rfl : j = n + 2 := by omega
          rw [legendreMonic_getD_self, ite_eq_right (by omega), show n + 2 - 1 = n + 1 by omega,
            legendreMonic_getD_self, legendreMonic_getD_zero n (n + 2) (Or.inl (by omega))]
          ring
        · rcases j with _ | r
          · obtain rfl : n = 2 * k := by omega
            rw [ite_eq_left rfl, show 2 * k + 2 = 0 + 2 * (k + 1) by ring, legendreMonic_getD_even,
              show 2 * k = 0 + 2 * k by ring, legendreMonic_getD_even, legendre_monic_rec_zero]
            push_cast
            ring
          · obtain rfl : n = r + 2 * k + 1 := by omega
            rw [ite_eq_right (by omega), Nat.add_sub_cancel,
              show r + 2 * k + 1 + 2 = (r + 1) + 2 * (k + 1) by ring, legendreMonic_getD_even,
              show r + 2 * k + 1 + 1 = r + 2 * (k + 1) by ring, legendreMonic_getD_even,
              show r + 2 * k + 1 = (r + 1) + 2 * k by ring, legendreMonic_getD_even, legendre_monic_rec]
            push_cast
            ring

/-- jpair, letters al, be
      al's entry k = 0, be's entry k = (k + 1)^2/((2k + 1)(2k + 3)) (k < n): trimmed denominator n = `Nucleons.legendreMonic` n -/
theorem legendre_jpair_trim (al be : List ℚ) (n : ℕ) (ha : ∀ k < n, al.getD k 0 = 0)
    (hb : ∀ k, k + 1 < n → be.getD k 0 = ((k : ℚ) + 1) ^ 2 / ((2 * (k : ℚ) + 1) * (2 * (k : ℚ) + 3))) :
    trim (jpair al be n).2 = Nucleons.legendreMonic n := by
  have h := toPoly_jpair_of al be (fun _ => (0 : ℚ))
    (fun (i : ℕ) => if i = 0 then 1 else ((i : ℕ) : ℚ) ^ 2 / ((2 * ((i : ℕ) : ℚ) - 1) * (2 * ((i : ℕ) : ℚ) + 1)))
    n (by simp) ha (fun k hk => by
      rw [hb k hk]
      simp only [Nat.add_one_ne_zero, ↓reduceIte]
      push_cast
      ring_nf)
  rw [jpair_trim_eq_coeff]
  apply eq_of_getD _ _ (by rw [List.length_map, List.length_range, legendreMonic_length])
  intro j hj
  rw [List.length_map, List.length_range] at hj
  rw [range_map_getD _ _ hj, show toPoly (jpair al be n).2 = (Prod.map toPoly toPoly (jpair al be n)).2 from rfl,
    h]
  exact legendre_steps_coeff n j

/-- CHARPOLY, Legendre, every R
      al's entry k = 0, be's entry k = (k + 1)^2/((2k + 1)(2k + 3)) (k ≤ R)
      row i = A001790(i) monic P_i: numerator(C(2i, i)/4^i) × `Nucleons.legendreMonic` i => true -/
theorem charpolyRowsAre_legendre_of (al be : List ℚ) (R : ℕ) (ha : ∀ k ≤ R, al.getD k 0 = 0)
    (hb : ∀ k ≤ R, be.getD k 0 = ((k : ℚ) + 1) ^ 2 / ((2 * (k : ℚ) + 1) * (2 * (k : ℚ) + 3))) :
    charpolyRowsAre al be
      ((List.range (R + 1)).flatMap fun i => (List.range (i + 1)).map fun j =>
        ((((Nat.centralBinom i : ℕ) : ℚ) / 4 ^ i).num : ℚ) * (Nucleons.legendreMonic i).getD j 0)
      R = true := by
  refine charpolyRowsAre_of_coeff al be _ R
    (fun i j => ((((Nat.centralBinom i : ℕ) : ℚ) / 4 ^ i).num : ℚ) * (Nucleons.legendreMonic i).getD j 0)
    (fun i hi j hj => triangle_getD _ (by omega) hj) (fun i hi j hj => ?_)
  rw [← toPoly_trim, legendre_jpair_trim al be i (fun k hk => ha k (by omega)) (fun k hk => hb k (by omega)),
    toPoly_coeff, legendreMonic_getD_self, mul_one]

/-- step 31's rows, window R = 8: A100258 = rows numerator(C(2i, i)/4^i) × monic P_i
      every-R law -/
theorem step31_rows : charpolyRowsAre zeros beta_nu0 A100258 8 = true := by
  rw [show A100258 = (List.range 9).flatMap fun i => (List.range (i + 1)).map fun j =>
      ((((Nat.centralBinom i : ℕ) : ℚ) / 4 ^ i).num : ℚ) * (Nucleons.legendreMonic i).getD j 0 by
    decide +kernel]
  refine charpolyRowsAre_legendre_of _ _ 8 (fun k hk => ?_) (fun k hk => ?_)
  · rw [window_zeros]; exact range_map_getD _ _ (by omega)
  · rw [window_beta_nu0, range_map_getD _ _ (by omega),
      Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr (by positivity))]
    push_cast
    ring

/-- Step 27
      J-fraction, alphas A005408, betas A000290_1 = A000142, 40 terms
      lc(row i) det(z - J_i) = A021009 row i, i = 0 .. 8. -/
theorem step27_charpolyRowsAre :
    jacobiMoments A005408 A000290_1 40 = A000142 /\ charpolyRowsAre A005408 A000290_1 A021009 8 =
      true :=
  ⟨by rw [window_A005408, window_A000290_1, window_A000142]; exact list_step27_jacobiMoments 40, step27_rows⟩

/-- Step 31
      J-fraction, alphas 0, betas beta_nu0 = nu0, 40 terms
      lc(row i) det(z - J_i) = A100258 row i, i = 0 .. 8. -/
theorem step31_charpolyRowsAre :
    jacobiMoments zeros beta_nu0 40 = nu0 /\ charpolyRowsAre zeros beta_nu0 A100258 8 = true :=
  ⟨by rw [window_zeros, window_beta_nu0, window_nu0]; exact list_step31_jacobiMoments 40, step31_rows⟩

end Origami

/-! ## Convergent's error, exact; division's letters, every sequence -/

namespace Origami

open PowerSeries

/-- K levels, tails F(s), s < K: b 0 F 0 × reflect K B - reflect (K - 1) A = (b 0 ⋯ b K) x^(2K) F 0 ⋯ F K, exact -/
theorem steps_error_exact (K : ℕ) : ∀ (a b : ℕ → ℚ) (F : ℕ → ℚ⟦X⟧),
    (∀ s < K, F s * (1 - PowerSeries.C (a s) * PowerSeries.X -
      PowerSeries.C (b (s + 1)) * PowerSeries.X ^ 2 * F (s + 1)) = 1) →
    PowerSeries.C (b 0) * F 0 *
        ((Polynomial.reflect K (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
          ((List.range K).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
          (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2 : Polynomial ℚ) : ℚ⟦X⟧) -
      ((Polynomial.reflect (K - 1) (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
          ((List.range K).map fun i => (Polynomial.C (a i), Polynomial.C (b i)))
          (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).1 : Polynomial ℚ) : ℚ⟦X⟧) =
      PowerSeries.C (∏ i ∈ Finset.range (K + 1), b i) * PowerSeries.X ^ (2 * K) *
        ∏ i ∈ Finset.range (K + 1), F i := by
  induction K with
  | zero =>
    intro a b F _
    simp [SunyaAxiom.Pair.steps, SunyaAxiom.Pair.crease, SunyaAxiom.Pair.given]
  | succ K ih =>
    intro a b F hF
    have hsh := ih (fun i => a (i + 1)) (fun i => b (i + 1)) (fun i => F (i + 1))
      (fun s hs => hF (s + 1) (by omega))
    obtain ⟨h1, _, h3, h4⟩ := steps_degree K (fun i => a (i + 1)) (fun i => b (i + 1))
    have hF0 := hF 0 (Nat.succ_pos K)
    beta_reduce at hsh h1 h3 h4
    rw [steps_succ]
    generalize SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
      ((List.range K).map fun i => (Polynomial.C (a (i + 1)), Polynomial.C (b (i + 1))))
      (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given) = P at hsh h1 h3 h4 ⊢
    have hA1 : Polynomial.reflect (K + 1) P.1 = Polynomial.X ^ 2 * Polynomial.reflect (K - 1) P.1 := by
      rcases Nat.eq_zero_or_pos K with hK | hK
      · subst hK
        rw [h4 rfl]
        simp
      · rw [show K + 1 = K - 1 + 2 by omega]
        exact reflect_add_eq_X_pow_mul P.1 (K - 1) 2 h3
    have hB : Polynomial.reflect (K + 1) ((Polynomial.X - Polynomial.C (a 0)) * P.2 - P.1) =
        (1 - Polynomial.C (a 0) * Polynomial.X) * Polynomial.reflect K P.2 -
          Polynomial.X ^ 2 * Polynomial.reflect (K - 1) P.1 := by
      rw [Polynomial.reflect_sub, hA1, show K + 1 = 1 + K by ring,
        Polynomial.reflect_mul _ _ (Polynomial.natDegree_X_sub_C_le (a 0)) h1, reflect_X_sub_C]
    rw [Nat.add_sub_cancel, Polynomial.reflect_C_mul, hB]
    simp only [Nat.zero_add] at hsh hF0
    rw [Finset.prod_range_succ' b (K + 1), Finset.prod_range_succ' F (K + 1)]
    push_cast
    rw [show 2 * (K + 1) = 2 * K + 2 by ring, pow_add]
    rw [map_mul]
    linear_combination (PowerSeries.X ^ 2 * PowerSeries.C (b 0) * F 0) * hsh +
      (PowerSeries.C (b 0) * ((Polynomial.reflect K P.2 : Polynomial ℚ) : ℚ⟦X⟧)) * hF0

/-- crease, lam × G's first M coefficients, G(0) ≠ 0, lam ≠ 0, n < M: entry n = lam⁻¹ × coefficient n, 1/G -/
theorem crease_range_coeff (G : ℚ⟦X⟧) (lam : ℚ) (hG : constantCoeff G ≠ 0) (hl : lam ≠ 0) (M : ℕ) :
    ∀ n < M, (crease ((List.range M).map fun i => lam * coeff i G)).getD n 0 = lam⁻¹ * coeff n G⁻¹ := by
  intro n hn
  have hg0 : ((List.range M).map fun i => lam * coeff i G).headD 0 ≠ 0 := by
    rw [← SunyaAxiom.Series.getD_zero_headD, range_map_getD _ _ (by omega),
      coeff_zero_eq_constantCoeff_apply]
    exact mul_ne_zero hl hG
  have hCG : constantCoeff (PowerSeries.C lam * G) ≠ 0 := by
    rw [map_mul, constantCoeff_C]
    exact mul_ne_zero hl hG
  have hinv : (PowerSeries.C lam * G)⁻¹ = PowerSeries.C lam⁻¹ * G⁻¹ := by
    rw [PowerSeries.inv_eq_iff_mul_eq_one hCG]
    rw [show PowerSeries.C lam⁻¹ * G⁻¹ * (PowerSeries.C lam * G) =
      PowerSeries.C (lam⁻¹ * lam) * (G⁻¹ * G) by rw [map_mul]; ring, inv_mul_cancel₀ hl, map_one, one_mul,
      PowerSeries.inv_mul_cancel G hG]
  show (SunyaAxiom.Series.crease _).getD n 0 = _
  rw [SunyaAxiom.Series.crease_coeff _ hg0 n (by simpa using hn)]
  rw [inv_congr _ (PowerSeries.C lam * G) M (by rwa [SunyaAxiom.Series.toPS_constantCoeff]) hCG
    (fun k hk => ?_) n hn, hinv, coeff_C_mul]
  rw [SunyaAxiom.Series.toPS_coeff, range_map_getD _ _ hk, coeff_C_mul]

/-- division's letters, every list m = c × F(0)'s coefficients: tails F(s), s < D, b(s + 1) ≠ 0
      stop, depth D
      2D + 1 ≤ |m| => alphas a 0 .. a (min (D + 1) (|m|/2) - 1), betas b 1 .. b D -/
theorem letters_of_tails (m : List ℚ) (c : ℚ) (a b : ℕ → ℚ) (F : ℕ → ℚ⟦X⟧) (D : ℕ) (hc : c ≠ 0)
    (hF : ∀ s < D, F s * (1 - PowerSeries.C (a s) * PowerSeries.X -
      PowerSeries.C (b (s + 1)) * PowerSeries.X ^ 2 * F (s + 1)) = 1)
    (hF0 : ∀ s ≤ D, constantCoeff (F s) = 1)
    (ha : coeff 1 (F D)⁻¹ = -a D) (hbD : coeff 2 (F D)⁻¹ = -b (D + 1))
    (hb : ∀ s < D, b (s + 1) ≠ 0)
    (hm : ∀ n < m.length, m.getD n 0 = c * coeff n (F 0))
    (hstop : b (D + 1) = 0 ∨ m.length ≤ 2 * D + 2) (hlen : 2 * D + 1 ≤ m.length) :
    jacobiCoefficients m =
      ((List.range (min (D + 1) (m.length / 2))).map a, (List.range D).map fun s => b (s + 1)) := by
  have hm' : m = (List.range m.length).map fun n => c * coeff n (F 0) := by
    apply SunyaAxiom.Series.eq_of_getD _ _ (by simp)
    intro n hn
    rw [hm n hn, range_map_getD _ _ hn]
  generalize hL : m.length = L at hm' hstop hlen ⊢
  have hS0 : (fun d : ℕ => ((List.range d).map a, (List.range d).map (fun s => b (s + 1)),
      (List.range (L - 2 * d)).map (fun n => (if d = 0 then c else 1) * coeff n (F d)), false)) 0 =
      (([] : List ℚ), ([] : List ℚ), m, false) := by
    simp only [List.range_zero, List.map_nil, Nat.mul_zero, Nat.sub_zero, ↓reduceIte]
    rw [← hm']
  unfold jacobiCoefficients
  dsimp only
  rw [foldl_iter, List.length_range, hL,
    iter_eq' _ (fun d : ℕ => ((List.range d).map a, (List.range d).map (fun s => b (s + 1)),
        (List.range (L - 2 * d)).map (fun n => (if d = 0 then c else 1) * coeff n (F d)), false))
      ((List.range (min (D + 1) (L / 2))).map a, (List.range D).map (fun s => b (s + 1)),
        (List.range (L - 2 * D)).map (fun n => (if D = 0 then c else 1) * coeff n (F D)), true)
      _ D L (by omega) hS0 ?_ ?_ ?_]
  · intro d hd
    have hlam : (if d = 0 then c else 1) ≠ 0 := by split_ifs <;> simp [hc]
    have hFd : constantCoeff (F d) ≠ 0 := by rw [hF0 d (by omega)]; exact one_ne_zero
    have hv := crease_range_coeff (F d) (if d = 0 then c else 1) hFd hlam (L - 2 * d)
    have hinv : (F d)⁻¹ = 1 - PowerSeries.C (a d) * PowerSeries.X -
        PowerSeries.C (b (d + 1)) * PowerSeries.X ^ 2 * F (d + 1) := by
      rw [PowerSeries.inv_eq_iff_mul_eq_one hFd, mul_comm]
      exact hF d hd
    obtain ⟨c0, c1, c2⟩ := coeff_tailinv (a d) (b (d + 1)) (F (d + 1))
    rw [← hinv] at c0 c1 c2
    have v0 := hv 0 (by omega)
    have v1 := hv 1 (by omega)
    have v2 := hv 2 (by omega)
    rw [c0, mul_one] at v0
    rw [c1] at v1
    rw [c2 0, coeff_zero_eq_constantCoeff_apply, hF0 (d + 1) (by omega), mul_one] at v2
    have hlen' : (crease ((List.range (L - 2 * d)).map fun n => (if d = 0 then c else 1) * coeff n (F d))).length =
        L - 2 * d := by
      show (SunyaAxiom.Series.crease _).length = _
      rw [SunyaAxiom.Series.crease_length]; simp
    dsimp only
    rw [ite_eq_right (by simp only [Bool.false_or, decide_eq_true_eq, List.length_map, List.length_range]; omega)]
    rw [ite_eq_right (by
      simp only [Bool.or_eq_true, decide_eq_true_eq, List.length_map, List.length_range, beq_iff_eq, v2]
      intro h
      rcases h with h | h
      · omega
      · exact mul_ne_zero (inv_ne_zero hlam) (neg_ne_zero.mpr (hb d hd)) h)]
    rw [← SunyaAxiom.Series.getD_zero_headD, v0, v1, v2]
    refine Prod.ext ?_ (Prod.ext ?_ (Prod.ext ?_ rfl))
    · show (List.range d).map a ++ [-((if d = 0 then c else 1)⁻¹ * -a d) / (if d = 0 then c else 1)⁻¹] =
        (List.range (d + 1)).map a
      rw [List.range_succ, List.map_append]
      field_simp
      simp
    · show (List.range d).map (fun s => b (s + 1)) ++
          [-((if d = 0 then c else 1)⁻¹ * -b (d + 1)) / (if d = 0 then c else 1)⁻¹] =
        (List.range (d + 1)).map (fun s => b (s + 1))
      rw [List.range_succ, List.map_append]
      field_simp
      simp
    · show ((crease ((List.range (L - 2 * d)).map fun n => (if d = 0 then c else 1) * coeff n (F d))).drop 2).map
          (fun x => x / ((if d = 0 then c else 1)⁻¹ * -b (d + 1))) =
        (List.range (L - 2 * (d + 1))).map (fun n => (if d + 1 = 0 then c else 1) * coeff n (F (d + 1)))
      apply SunyaAxiom.Series.eq_of_getD _ _ (by rw [List.length_map, List.length_drop, hlen', List.length_map, List.length_range]; omega)
      intro n hn
      rw [List.length_map, List.length_drop, hlen'] at hn
      rw [List.getD_eq_getElem _ _ (by rw [List.length_map, List.length_drop, hlen']; omega), List.getElem_map,
        ← List.getD_eq_getElem _ 0,
        drop_getD, hv (2 + n) (by omega), show 2 + n = n + 2 by ring, c2 n,
        range_map_getD _ _ (by omega), ite_eq_right (Nat.add_one_ne_zero d), one_mul]
      have hbd := hb d hd
      field_simp
  · have hlam : (if D = 0 then c else 1) ≠ 0 := by split_ifs <;> simp [hc]
    have hFD : constantCoeff (F D) ≠ 0 := by rw [hF0 D le_rfl]; exact one_ne_zero
    dsimp only
    rcases Nat.lt_or_ge (L - 2 * D) 2 with h1 | h2
    · rw [ite_eq_left (by simp only [Bool.false_or, decide_eq_true_eq, List.length_map, List.length_range]; omega)]
      refine Prod.ext ?_ (Prod.ext rfl (Prod.ext rfl rfl))
      show (List.range D).map a = (List.range (min (D + 1) (L / 2))).map a
      rw [show min (D + 1) (L / 2) = D by omega]
    · rw [ite_eq_right (by simp only [Bool.false_or, decide_eq_true_eq, List.length_map, List.length_range]; omega)]
      have hv := crease_range_coeff (F D) (if D = 0 then c else 1) hFD hlam (L - 2 * D)
      have v0 := hv 0 (by omega)
      have v1 := hv 1 (by omega)
      rw [coeff_zero_eq_constantCoeff_apply, PowerSeries.constantCoeff_inv, hF0 D le_rfl, inv_one, mul_one] at v0
      rw [ha] at v1
      rw [ite_eq_left (by
        simp only [Bool.or_eq_true, decide_eq_true_eq, List.length_map, List.length_range, beq_iff_eq]
        rcases Nat.lt_or_ge (L - 2 * D) 3 with h3 | h3
        · exact Or.inl h3
        · right
          rw [hv 2 (by omega), hbD]
          rcases hstop with hs | hs
          · rw [hs, neg_zero, mul_zero]
          · omega)]
      rw [← SunyaAxiom.Series.getD_zero_headD, v0, v1]
      refine Prod.ext ?_ (Prod.ext rfl (Prod.ext rfl rfl))
      show (List.range D).map a ++ [-((if D = 0 then c else 1)⁻¹ * -a D) / (if D = 0 then c else 1)⁻¹] =
        (List.range (min (D + 1) (L / 2))).map a
      rw [show min (D + 1) (L / 2) = D + 1 by omega, List.range_succ, List.map_append]
      field_simp
      simp
  · dsimp only
    rw [ite_eq_left (by simp)]

/-- truncation, every list s, s_0 ≠ 0: letters (al, be) = `jacobiCoefficients` s, L levels
      K ≤ |s|, K ≤ 2L (void: 2L + 1) => s_0 × mom al be K = s's first K terms -/
theorem mom_read_agree (s : List ℚ) (hs : s.headD 0 ≠ 0) (K : ℕ) (hKs : K ≤ s.length)
    (hK : K ≤ 2 * (jacobiAlphas s).length ∨
      ((jacobiBetas s).length + 1 = (jacobiAlphas s).length ∧ K ≤ 2 * (jacobiAlphas s).length + 1)) :
    (Address.mom (jacobiAlphas s) (jacobiBetas s) K).map (s.headD 0 * ·) = s.take K := by
  set c := s.headD 0 with hcdef
  obtain ⟨F, hF0def, hFs⟩ : ∃ F : ℕ → ℚ⟦X⟧, F 0 = PowerSeries.C c⁻¹ * SunyaAxiom.Series.toPS s ∧
      ∀ d, F (d + 1) = PowerSeries.mk fun n => -coeff (n + 2) (F d)⁻¹ /
        (if coeff 2 (F d)⁻¹ = 0 then 1 else -coeff 2 (F d)⁻¹) :=
    ⟨fun d => Nat.rec (motive := fun _ => ℚ⟦X⟧) (PowerSeries.C c⁻¹ * SunyaAxiom.Series.toPS s)
      (fun _ g => PowerSeries.mk fun n => -coeff (n + 2) g⁻¹ / (if coeff 2 g⁻¹ = 0 then 1 else -coeff 2 g⁻¹)) d,
      rfl, fun _ => rfl⟩
  obtain ⟨a, hadef⟩ : ∃ a : ℕ → ℚ, ∀ d, a d = -coeff 1 (F d)⁻¹ := ⟨_, fun _ => rfl⟩
  obtain ⟨b, hb0, hbs⟩ : ∃ b : ℕ → ℚ, b 0 = 1 ∧ ∀ d, b (d + 1) = -coeff 2 (F d)⁻¹ :=
    ⟨fun d => if d = 0 then 1 else -coeff 2 (F (d - 1))⁻¹, rfl, fun d => by simp⟩
  obtain ⟨w, hwdef⟩ : ∃ w : ℕ → ℚ, ∀ d, w d = if b d = 0 then 1 else b d := ⟨_, fun _ => rfl⟩
  have hw0 : ∀ d, w d ≠ 0 := fun d => by rw [hwdef]; split_ifs with h <;> simp [h]
  have hwb : ∀ d, b d ≠ 0 → w d = b d := fun d h => by rw [hwdef, ite_eq_right h]
  have hwF : ∀ d, w (d + 1) = if coeff 2 (F d)⁻¹ = 0 then 1 else -coeff 2 (F d)⁻¹ := fun d => by
    by_cases h : coeff 2 (F d)⁻¹ = 0 <;> simp [hwdef, hbs, h]
  have hcc : ∀ d, constantCoeff (F (d + 1)) = b (d + 1) / w (d + 1) := fun d => by
    rw [hFs, ← coeff_zero_eq_constantCoeff_apply, coeff_mk, hbs, hwF]
  have hrel : ∀ d, constantCoeff (F d) = 1 → F d * (1 - PowerSeries.C (a d) * PowerSeries.X -
      PowerSeries.C (w (d + 1)) * PowerSeries.X ^ 2 * F (d + 1)) = 1 := by
    intro d hd
    have hne : constantCoeff (F d) ≠ 0 := by rw [hd]; exact one_ne_zero
    have heq : 1 - PowerSeries.C (a d) * PowerSeries.X -
        PowerSeries.C (w (d + 1)) * PowerSeries.X ^ 2 * F (d + 1) = (F d)⁻¹ := by
      obtain ⟨c0, c1, c2⟩ := coeff_tailinv (a d) (w (d + 1)) (F (d + 1))
      ext n
      rcases n with _ | _ | n
      · rw [c0, coeff_zero_eq_constantCoeff_apply, PowerSeries.constantCoeff_inv, hd, inv_one]
      · rw [c1, hadef, neg_neg]
      · rw [c2 n, hFs, coeff_mk, ← hwF]
        have := hw0 (d + 1)
        field_simp
    rw [heq]
    exact PowerSeries.mul_inv_cancel _ hne
  have hex : ∃ d, b (d + 1) = 0 ∨ s.length ≤ 2 * d + 2 := ⟨s.length, Or.inr (by omega)⟩
  have hDspec := Nat.find_spec hex
  have hbne : ∀ d < Nat.find hex, b (d + 1) ≠ 0 := fun d hd h => Nat.find_min hex hd (Or.inl h)
  have hF1 : ∀ d ≤ Nat.find hex, constantCoeff (F d) = 1 := by
    intro d hd
    induction d with
    | zero =>
      rw [hF0def, map_mul, constantCoeff_C, SunyaAxiom.Series.toPS_constantCoeff, ← hcdef]
      exact inv_mul_cancel₀ hs
    | succ d _ =>
      rw [hcc, hwb _ (hbne d (by omega))]
      exact div_self (hbne d (by omega))
  have hslen : 1 ≤ s.length := by
    rcases s with _ | ⟨x, s⟩
    · exact absurd rfl hs
    · simp
  have hlen : 2 * Nat.find hex + 1 ≤ s.length := by
    rcases Nat.eq_zero_or_pos (Nat.find hex) with h0 | hpos
    · rw [h0]; omega
    · have := Nat.find_min hex (show Nat.find hex - 1 < Nat.find hex by omega)
      push Not at this
      omega
  have hread := letters_of_tails s c a b F (Nat.find hex) hs
    (fun d hd => by
      have h := hrel d (hF1 d (by omega))
      rwa [hwb _ (hbne d hd)] at h)
    hF1 (by rw [hadef, neg_neg]) (by rw [hbs, neg_neg])
    hbne
    (fun n hn => by
      rw [hF0def, coeff_C_mul, SunyaAxiom.Series.toPS_coeff, ← mul_assoc, mul_inv_cancel₀ hs, one_mul])
    hDspec hlen
  have hal : jacobiAlphas s = (List.range (min (Nat.find hex + 1) (s.length / 2))).map a :=
    congrArg Prod.fst hread
  have hbe : jacobiBetas s = (List.range (Nat.find hex)).map fun d => b (d + 1) :=
    congrArg Prod.snd hread
  set D := Nat.find hex with hD
  set L := min (D + 1) (s.length / 2) with hLdef
  have hLlen : (jacobiAlphas s).length = L := by rw [hal, List.length_map, List.length_range]
  have hbelen : (jacobiBetas s).length = D := by rw [hbe, List.length_map, List.length_range]
  rw [hLlen, hbelen] at hK
  rcases Nat.eq_zero_or_pos L with hL0 | hL1
  · have hK0 : K = 0 := by omega
    subst hK0
    rw [List.take_zero]
    exact List.eq_nil_of_length_eq_zero (by rw [List.length_map, Address.mom_length])
  -- pair: letters a, weights w
  have hP := toPoly_jpair_of (jacobiAlphas s) (jacobiBetas s) a w L
    (by rw [hwb 0 (by rw [hb0]; exact one_ne_zero), hb0]) (fun i hi => by rw [hal, range_map_getD _ _ hi])
    (fun i hi => by
      rw [hbe, range_map_getD _ _ (by omega), hwb _ (hbne i (by omega))])
  have hE := steps_error_exact L a w F (fun d hd => hrel d (hF1 d (by omega)))
  obtain ⟨_, hc1, _, _⟩ := steps_degree L a w
  rw [show w 0 = 1 by rw [hwb 0 (by rw [hb0]; exact one_ne_zero), hb0], map_one, one_mul] at hE
  -- error order: 2L, void 2L + 1
  have hdiv : PowerSeries.X ^ K ∣ PowerSeries.C (∏ i ∈ Finset.range (L + 1), w i) *
      PowerSeries.X ^ (2 * L) * ∏ i ∈ Finset.range (L + 1), F i := by
    by_cases hK2 : K ≤ 2 * L
    · exact Dvd.dvd.mul_right (Dvd.dvd.mul_left (pow_dvd_pow _ hK2) _) _
    · have hvoid : D + 1 = L ∧ b (D + 1) = 0 := by
        rcases hK with h | ⟨h1, h2⟩
        · omega
        · refine ⟨by omega, ?_⟩
          rcases hDspec with h | h
          · exact h
          · omega
      have hXF : PowerSeries.X ∣ F L := by
        rw [PowerSeries.X_dvd_iff, ← hvoid.1, hcc, hvoid.2, zero_div]
      have hXP : PowerSeries.X ∣ ∏ i ∈ Finset.range (L + 1), F i :=
        Dvd.dvd.trans hXF (Finset.dvd_prod_of_mem _ (Finset.self_mem_range_succ L))
      rw [mul_assoc]
      refine Dvd.dvd.mul_left ?_ _
      rw [show K = 2 * L + 1 by omega, pow_succ]
      exact mul_dvd_mul_left _ hXP
  have hB0 : constantCoeff (((Polynomial.reflect L (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
      ((List.range L).map fun i => (Polynomial.C (a i), Polynomial.C (w i)))
      (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2 : Polynomial ℚ) : ℚ⟦X⟧)) ≠ 0 := by
    rw [Polynomial.constantCoeff_coe, Polynomial.coeff_reflect, Polynomial.revAt_le (Nat.zero_le _),
      Nat.sub_zero, hc1]
    exact one_ne_zero
  apply SunyaAxiom.Series.eq_of_getD _ _ (by rw [List.length_map, Address.mom_length, List.length_take]; omega)
  intro n hn
  rw [List.length_map, Address.mom_length] at hn
  rw [List.getD_eq_getElem _ _ (by rw [List.length_map, Address.mom_length]; exact hn), List.getElem_map,
    ← List.getD_eq_getElem _ 0, take_getD _ hn]
  show c * (SunyaAxiom.Series.read (SunyaAxiom.Series.jpair (jacobiAlphas s) (jacobiBetas s)
    (jacobiAlphas s).length) K).getD n 0 = _
  rw [hLlen, read_jpair _ _ L K n (by omega) hn,
    show SunyaAxiom.Series.toPoly (SunyaAxiom.Series.jpair (jacobiAlphas s) (jacobiBetas s) L).1 =
      (Prod.map SunyaAxiom.Series.toPoly SunyaAxiom.Series.toPoly
        (SunyaAxiom.Series.jpair (jacobiAlphas s) (jacobiBetas s) L)).1 from rfl,
    show SunyaAxiom.Series.toPoly (SunyaAxiom.Series.jpair (jacobiAlphas s) (jacobiBetas s) L).2 =
      (Prod.map SunyaAxiom.Series.toPoly SunyaAxiom.Series.toPoly
        (SunyaAxiom.Series.jpair (jacobiAlphas s) (jacobiBetas s) L)).2 from rfl, hP]
  generalize ((Polynomial.reflect L (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
      ((List.range L).map fun i => (Polynomial.C (a i), Polynomial.C (w i)))
      (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).2 : Polynomial ℚ) : ℚ⟦X⟧) = Bp at hE hB0 ⊢
  generalize ((Polynomial.reflect (L - 1) (SunyaAxiom.Pair.steps (Polynomial.X : Polynomial ℚ)
      ((List.range L).map fun i => (Polynomial.C (a i), Polynomial.C (w i)))
      (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)).1 : Polynomial ℚ) : ℚ⟦X⟧) = Ap at hE ⊢
  rw [← hE] at hdiv
  obtain ⟨Q, hQ⟩ := hdiv
  have e : Ap = F 0 * Bp - PowerSeries.X ^ K * Q := by linear_combination -hQ
  rw [e, sub_mul, mul_assoc (F 0), PowerSeries.mul_inv_cancel _ hB0, mul_one, map_sub,
    mul_assoc (PowerSeries.X ^ K), coeff_X_pow_mul', ite_eq_right (by omega), sub_zero, hF0def, coeff_C_mul,
    SunyaAxiom.Series.toPS_coeff, ← mul_assoc, mul_inv_cancel₀ hs, one_mul]

/-- Closed word
      window law c × mom al be K = data
      c ≠ 0, |be| + 1 = |al|, every β ≠ 0, K ≥ 2|al| => data's letters = (al, be) ∧ window law -/
theorem fold_of_read (al be data : List ℚ) (c : ℚ) (K : ℕ) (h2 : (Address.mom al be K).map (c * ·) = data)
    (hc : c ≠ 0) (hlen : be.length + 1 = al.length) (hbe : ∀ x ∈ be, x ≠ 0) (hK : 2 * al.length ≤ K) :
    jacobiCoefficients data = (al, be) ∧ (Address.mom al be K).map (c * ·) = data :=
  ⟨by
    rw [← h2]
    exact jacobiCoefficients_mom al be c hc
      (fun i hi => hbe _ (by rw [List.getD_eq_getElem _ _ (by omega)]; exact List.getElem_mem _)) hlen K hK, h2⟩

/-- window law, letters = data's reading: data's letters = (al, be), data_0 = c ≠ 0, |data| = K ≤ 2|al| => c × mom al be K = data -/
theorem window_of_read (data al be : List ℚ) (c : ℚ) (K : ℕ) (h1 : jacobiCoefficients data = (al, be))
    (hc : data.headD 0 = c) (hc0 : c ≠ 0) (hlen : data.length = K) (hK : K ≤ 2 * al.length) :
    (Address.mom al be K).map (c * ·) = data := by
  have hal : jacobiAlphas data = al := congrArg Prod.fst h1
  have hbe : jacobiBetas data = be := congrArg Prod.snd h1
  have h := mom_read_agree data (by rw [hc]; exact hc0) K (by omega) (Or.inl (by rw [hal]; exact hK))
  rw [hal, hbe, hc, List.take_of_length_le (by omega)] at h
  exact h

/-- Padé block, every list s, s_0 ≠ 0: letters (al, be), L levels
      K ≤ 2L (void: 2L + 1) => (first K terms) × x^L det(1/x - J_L) = s_0 × P_L mod x^K -/
theorem pade_of_read (s : List ℚ) (hs : s.headD 0 ≠ 0) (K : ℕ) (hKs : K ≤ s.length)
    (hK : K ≤ 2 * (jacobiAlphas s).length ∨
      ((jacobiBetas s).length + 1 = (jacobiAlphas s).length ∧ K ≤ 2 * (jacobiAlphas s).length + 1)) :
    ∃ e : Polynomial ℚ, SunyaAxiom.Series.toPoly (s.take K) *
        SunyaAxiom.Series.toPoly (Address.charp (jacobiAlphas s) (jacobiBetas s)).reverse =
      Polynomial.C (s.headD 0) * SunyaAxiom.Series.toPoly
        ((SunyaAxiom.Series.trim (SunyaAxiom.Series.jpair (jacobiAlphas s) (jacobiBetas s)
          (jacobiAlphas s).length).1 ++ List.replicate ((jacobiAlphas s).length -
            (SunyaAxiom.Series.trim (SunyaAxiom.Series.jpair (jacobiAlphas s) (jacobiBetas s)
              (jacobiAlphas s).length).1).length) 0).reverse) + Polynomial.X ^ K * e := by
  obtain ⟨e, he⟩ := Address.mom_pade (jacobiAlphas s) (jacobiBetas s) K
  refine ⟨-(Polynomial.C (s.headD 0) * e), ?_⟩
  rw [← mom_read_agree s hs K hKs hK, SunyaAxiom.Series.toPoly_map_mul, he]
  ring

/-- void window, letters = data's reading: |data| = K ≤ 2|al| + 1, void
      Q = c' x^L det(1/x - J) trimmed, P = c' data_0 P_L => Q × data = P mod x^K -/
theorem void_window_of_read (data al be Q P : List ℚ) (c' : ℚ) (K : ℕ)
    (h1 : jacobiCoefficients data = (al, be)) (hK : K ≤ 2 * al.length + 1) (hs : data.headD 0 ≠ 0)
    (hlen : data.length = K) (hv : be.length + 1 = al.length)
    (hQ : Address.trim ((Address.charp al be).reverse.map (· * c')) = Q)
    (hP : SunyaAxiom.Series.trim P = SunyaAxiom.Series.trim
      (((SunyaAxiom.Series.trim (SunyaAxiom.Series.jpair al be al.length).1 ++ List.replicate
        (al.length - (SunyaAxiom.Series.trim (SunyaAxiom.Series.jpair al be al.length).1).length) 0).reverse).map
          ((c' * data.headD 0) * ·)))
    (hQne : Q ≠ []) :
    Address.trim ((Address.charp al be).reverse.map (· * c')) = Q ∧
      (polyMul data Q).take K = (P ++ List.replicate K 0).take K := by
  refine ⟨hQ, ?_⟩
  have hal : jacobiAlphas data = al := congrArg Prod.fst h1
  have hbe : jacobiBetas data = be := congrArg Prod.snd h1
  obtain ⟨e, he⟩ := pade_of_read data hs K (by omega) (Or.inr ⟨by rw [hal, hbe]; exact hv, by rw [hal]; exact hK⟩)
  rw [hal, hbe, List.take_of_length_le (by omega)] at he
  have hQp : SunyaAxiom.Series.toPoly Q =
      Polynomial.C c' * SunyaAxiom.Series.toPoly (Address.charp al be).reverse := by
    rw [← hQ, show Address.trim = SunyaAxiom.Series.trim from rfl, SunyaAxiom.Series.toPoly_trim,
      show ((Address.charp al be).reverse.map (· * c')) = (Address.charp al be).reverse.map (c' * ·) from
        List.map_congr_left fun x _ => mul_comm x c', SunyaAxiom.Series.toPoly_map_mul]
  have hPp := congrArg SunyaAxiom.Series.toPoly hP
  rw [SunyaAxiom.Series.toPoly_trim, SunyaAxiom.Series.toPoly_trim, SunyaAxiom.Series.toPoly_map_mul] at hPp
  refine SunyaAxiom.Series.mul_take_of_mod data Q P K hlen hQne (Polynomial.C c' * e) ?_
  rw [hQp, hPp, map_mul]
  linear_combination Polynomial.C c' * he

end Origami


/-! ## Closed-word folds whole: letters = reading (every K ≥ 2L), window law (every K) -/

namespace Fold

/-- ॐ -> ॐ.2,-1,0 -/
theorem fc_7e2bcc477f6e3397_fold :
    Origami.jacobiCoefficients Address.fc_7e2bcc477f6e3397_data = ([2, 0], [-1]) ∧
    (Address.mom [2, 0] [-1] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_7e2bcc477f6e3397_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_7e2bcc477f6e3397 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.1,1,0 -/
theorem fc_98191cddc4103f21_fold :
    Origami.jacobiCoefficients Address.fc_98191cddc4103f21_data = ([1, 0], [1]) ∧
    (Address.mom [1, 0] [1] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_98191cddc4103f21_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_98191cddc4103f21 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.1,1,1,-1,-1 -/
theorem fc_6ba18e85938de32f_fold :
    Origami.jacobiCoefficients Address.fc_6ba18e85938de32f_data = ([1, 1, -1], [1, -1]) ∧
    (Address.mom [1, 1, -1] [1, -1] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_6ba18e85938de32f_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_6ba18e85938de32f (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.2 -/
theorem fc_7bd26ef3d2fb1dd3_fold :
    Origami.jacobiCoefficients Address.fc_7bd26ef3d2fb1dd3_data = ([2], []) ∧
    (Address.mom [2] [] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_7bd26ef3d2fb1dd3_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_7bd26ef3d2fb1dd3 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.3,-3,-1/3,-1/9,1/3 -/
theorem fc_6bbad133f0ca1498_fold :
    Origami.jacobiCoefficients Address.fc_6bbad133f0ca1498_data = ([3, -1/3, 1/3], [-3, -1/9]) ∧
    (Address.mom [3, -1/3, 1/3] [-3, -1/9] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_6bbad133f0ca1498_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_6bbad133f0ca1498 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.3 -/
theorem fc_220052c56f896edc_fold :
    Origami.jacobiCoefficients Address.fc_220052c56f896edc_data = ([3], []) ∧
    (Address.mom [3] [] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_220052c56f896edc_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_220052c56f896edc (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.4,-7,-8/7,-8/49,1/7 -/
theorem fc_06e55eb03c51f8ab_fold :
    Origami.jacobiCoefficients Address.fc_06e55eb03c51f8ab_data = ([4, -8/7, 1/7], [-7, -8/49]) ∧
    (Address.mom [4, -8/7, 1/7] [-7, -8/49] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_06e55eb03c51f8ab_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_06e55eb03c51f8ab (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.4,-6,-2/3,-5/18,4/15,-3/50… -/
theorem fc_564be8ee90ad24af_fold :
    Origami.jacobiCoefficients Address.fc_564be8ee90ad24af_data = ([4, -2/3, 4/15, 2/5], [-6, -5/18, -3/50]) ∧
    (Address.mom [4, -2/3, 4/15, 2/5] [-6, -5/18, -3/50] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_564be8ee90ad24af_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_564be8ee90ad24af (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.4 -/
theorem fc_4b75b2c24db0aea3_fold :
    Origami.jacobiCoefficients Address.fc_4b75b2c24db0aea3_data = ([4], []) ∧
    (Address.mom [4] [] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_4b75b2c24db0aea3_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_4b75b2c24db0aea3 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.5,-11,-15/11,-49/121,31/539,-176/2401… -/
theorem fc_ae2b9818e018ab0e_fold :
    Origami.jacobiCoefficients Address.fc_ae2b9818e018ab0e_data = ([5, -15/11, 31/539, 15/49], [-11, -49/121, -176/2401]) ∧
    (Address.mom [5, -15/11, 31/539, 15/49] [-11, -49/121, -176/2401] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_ae2b9818e018ab0e_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_ae2b9818e018ab0e (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.5,-10,-1,-1/2,1/5,-7/50… -/
theorem fc_c6660992a2531b93_fold :
    Origami.jacobiCoefficients Address.fc_c6660992a2531b93_data = ([5, -1, 1/5, 13/35, 3/7], [-10, -1/2, -7/50, -2/49]) ∧
    (Address.mom [5, -1, 1/5, 13/35, 3/7] [-10, -1/2, -7/50, -2/49] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_c6660992a2531b93_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_c6660992a2531b93 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.5 -/
theorem fc_822109b6016aa1d7_fold :
    Origami.jacobiCoefficients Address.fc_822109b6016aa1d7_data = ([5], []) ∧
    (Address.mom [5] [] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_822109b6016aa1d7_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_822109b6016aa1d7 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.1,1,0,-1,1,-1… -/
theorem fc_45795df48720ea91_fold :
    Origami.jacobiCoefficients Address.fc_45795df48720ea91_data = ([1, 0, 1, -3, 5/4, 3/4], [1, -1, -1, -4, -1/16]) ∧
    (Address.mom [1, 0, 1, -3, 5/4, 3/4] [1, -1, -1, -4, -1/16] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_45795df48720ea91_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_45795df48720ea91 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.1,1,2 -/
theorem fc_32e51ddc7284c090_fold :
    Origami.jacobiCoefficients Address.fc_32e51ddc7284c090_data = ([1, 2], [1]) ∧
    (Address.mom [1, 2] [1] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_32e51ddc7284c090_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_32e51ddc7284c090 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.2×3,-3,-1/3,-1/9,1/3 -/
theorem fc_22b38da477e713d2_fold :
    Origami.jacobiCoefficients Address.fc_22b38da477e713d2_data = ([3, -1/3, 1/3], [-3, -1/9]) ∧
    (Address.mom [3, -1/3, 1/3] [-3, -1/9] 40).map
      (fun m => (2 : Rat) * m) = Address.fc_22b38da477e713d2_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_22b38da477e713d2 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.3,-4,-1 -/
theorem fc_c87aae48acd64f5e_fold :
    Origami.jacobiCoefficients Address.fc_c87aae48acd64f5e_data = ([3, -1], [-4]) ∧
    (Address.mom [3, -1] [-4] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_c87aae48acd64f5e_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_c87aae48acd64f5e (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.1,1,-1,-1,1 -/
theorem fc_9360ff1a05944f48_fold :
    Origami.jacobiCoefficients Address.fc_9360ff1a05944f48_data = ([1, -1, 1], [1, -1]) ∧
    (Address.mom [1, -1, 1] [1, -1] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_9360ff1a05944f48_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_9360ff1a05944f48 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225… -/
theorem fc_ebbff2f73a7fe732_fold :
    Origami.jacobiCoefficients Address.fc_ebbff2f73a7fe732_data = ([5, -53/16, -397/2160, 4783/39015, -3594/13583, 30/47], [-16, 135/256, -4624/18225, 50760/83521, -289/2209]) ∧
    (Address.mom [5, -53/16, -397/2160, 4783/39015, -3594/13583, 30/47] [-16, 135/256, -4624/18225, 50760/83521, -289/2209] 40).map
      (fun m => (2 : Rat) * m) = Address.fc_ebbff2f73a7fe732_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_ebbff2f73a7fe732 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.2,-2,-1 -/
theorem fc_4d1c1eab982e1d23_fold :
    Origami.jacobiCoefficients Address.fc_4d1c1eab982e1d23_data = ([2, -1], [-2]) ∧
    (Address.mom [2, -1] [-2] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_4d1c1eab982e1d23_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_4d1c1eab982e1d23 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.1/2×1/2,1/4,1/2 -/
theorem fc_a7391091d6de1ee9_fold :
    Origami.jacobiCoefficients Address.fc_a7391091d6de1ee9_data = ([1/2, 1/2], [1/4]) ∧
    (Address.mom [1/2, 1/2] [1/4] 5).map
      (fun m => (1/2 : Rat) * m) = Address.fc_a7391091d6de1ee9_data :=
  Origami.fold_of_read _ _ _ _ 5 (by rw [Address.mom_G1_every]; decide +kernel) (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.1/4×1 -/
theorem fc_21a7ce1c2fbc7fac_fold :
    Origami.jacobiCoefficients Address.fc_21a7ce1c2fbc7fac_data = ([1], []) ∧
    (Address.mom [1] [] 3).map
      (fun m => (1/4 : Rat) * m) = Address.fc_21a7ce1c2fbc7fac_data :=
  Origami.fold_of_read _ _ _ _ 3 (by rw [Address.mom_A000012_every]; decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ -> ॐ.-2,-4,2 -/
theorem fc_473323cfa83d6ec0_fold :
    Origami.jacobiCoefficients Address.fc_473323cfa83d6ec0_data = ([-2, 2], [-4]) ∧
    (Address.mom [-2, 2] [-4] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_473323cfa83d6ec0_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_473323cfa83d6ec0 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

/-- ॐ -> ॐ.0,3,0,-4/3,0,1/3… -/
theorem fc_5ccbb1847230d2b5_fold :
    Origami.jacobiCoefficients Address.fc_5ccbb1847230d2b5_data = ([0, 0, 0, 0], [3, -4/3, 1/3]) ∧
    (Address.mom [0, 0, 0, 0] [3, -4/3, 1/3] 40).map
      (fun m => (1 : Rat) * m) = Address.fc_5ccbb1847230d2b5_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_5ccbb1847230d2b5 (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

end Fold

/-! ## Window laws, depth 12, letters = data's reading: every-list truncation (`mom_read_agree`) -/

namespace Address

open Origami (polyAdd polyMul)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_5fb13fb7f49232b6 : (mom [2, -2, 0, -2, 3/2, 5/2, -2, 0, -2/3, 8/3, 0, -5/2]
      [-4, -1/2, 1/2, -4, -1/4, -4, 1/2, -3/2, 2/9, -3, -2] 24).map (fun m => (1 : Rat) * m) = fc_5fb13fb7f49232b6_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4….-1,-3/2,5/3,5/36,17/15,21/100…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_bab292deea21a0df : (mom [-1, 5/3, 17/15, 37/35, 65/63, 101/99, 145/143, 197/195, 257/255,
    325/323, 401/399, 485/483]
      [-3/2, 5/36, 21/100, 45/196, 77/324, 117/484, 165/676, 221/900, 285/1156, 357/1444, 437/1764] 24).map (fun m => (1 : Rat) * m) = fc_bab292deea21a0df_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_f2bbc733aa0ad32a : (mom [3, -2, -4/5, -28/15, -11/168, -941/1736, 10983/25358,
    -24527/468305, 16230318/9080995, -7117702037/5294997323, -1117892214001/421254391111,
    -852994687110/309868524667]
      [-5, 1, -21/25, -16/9, -2325/3136, -1227/961, -397544/501843, -3243779/7866150,
    -458663871/125801522, -120100782648/445733822689, -8196880848325/4777432261068] 24).map (fun m => (1 : Rat) * m) = fc_f2bbc733aa0ad32a_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.0,1,0.1,0|2,4,5.1,3,-2,-13/3,8/13,-23/507…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_7159c767b3c7c7ba : (mom [1, -2, 8/13, -4240/299, 487057/32936, 896347/10024,
    -1346203/14490, 185776687/68973435, 2594917667666/3376903191537,
    -16175262995473615/64369551204481821, -652701828781453997/643309494607789117,
    1620098134506875210/583623262492009473]
      [3, -13/3, -23/507, -111696/529, -805/2050624, -407583/49, 3731896/11783475,
    -10489322799/97702503382, -4655942099565515/5135517411450498,
    1026487539120730920/1613640375564851209, 1463926878694924221/5129359826630054420] 24).map (fun m => (1 : Rat) * m) = fc_7159c767b3c7c7ba_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.2.1,1/3,1,4/15,1,9/35….1/3,5/9,-1/75,111/625,-1247/6475,12120/67081…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_b09f8694c2c1587c : (mom [1/3, -1/75, -1247/6475, -31033/235431, -99563/1129887,
    -221497/3571139, -1549307/33829575, -9122209/259626975, -11791859/424377103,
    -13768969/611534931, -59255939/3184004103, -238403449/15244598375]
      [5/9, 111/625, 12120/67081, 167240/826281, 334815/1545049, 1862805/8254129,
    32103344/138650625, 114509520/486158401, 88306245/370447009, 242750255/1009523529,
    2430543720/10042244521] 24).map (fun m => (1 : Rat) * m) = fc_b09f8694c2c1587c_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.0,1,0.0,1/3,0,4/15,0,9/35….1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539…: letters -> 24 terms, a(n0) = 1/3
      depth 12 -/
theorem fc_ec79573a28b1bc43 : (mom [4/5, 104/345, 67877/189267, 12414049/29424161,
    25174357/55791127, 45576744/97648775, 1415001064/2973377975, 7704646239/15993843679,
    6594980327/13579047878, 29548209539/60491712994, 105525850391/215132084205,
    517113836347/1050906696315]
      [23/175, 8440/366597, 3250912/82764539, 105351456/2186302051, 625522920/11821025237,
    4061580523/72967629375, 401560781440/6997526504919, 129549948672/2213222511577,
    97620076497/1645184792524, 6779441696720/113143674699991, 27891126103456/462123667228725] 24).map (fun m => (1/3 : Rat) * m) = fc_ec79573a28b1bc43_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2.2,-1,-3,-6,17/6,17/36…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_7621c98a2a7386c7 : (mom [2, -3, 17/6, 197/102, -6812/2261, 1175792/510055,
    211836459/77654915, -97155999047/27724282832, 518525641152183/297474433744592,
    -25612713618233913733/4864548598764756135, 6394641418409423037405836/925022850072710052540045,
    -611345562247383056885655244455/375762283038637847067128118251]
      [-1, -6, 17/36, -798/289, -65195/17689, 5386234/14707225, -2625379640/410022001,
    -4399430755681/1874621012224, -15327678589782360/47204762005031761,
    -17952532532200966174774/501301819236409272225,
    -610915663562978313069878565/1706890420744941876856894729] 24).map (fun m => (1 : Rat) * m) = fc_7621c98a2a7386c7_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_a9fea81747df9e72 : (mom [4, -8/3, -22/21, -16/7, 11/3, -469/258, 203/774, -178/63,
    14813/5558, -497293/1498278, 8270050/7753683, -65286247/32230996]
      [-12, -7/9, 3/49, -21, 86/9, -513/7396, 602/1539, -7146/931, 250971/630436, -3262546/3560769,
    -14801628/16883881] 24).map (fun m => (1 : Rat) * m) = fc_a9fea81747df9e72_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….8,-40,-4,-11/5,-18/11,-509/605…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_134348cafe649bc2 : (mom [8, -4, -18/11, -5996/5599, 2310887/472861, -257660215/45887026,
    18361081263/19797362170, -3174062846126/2978359109115, 721461954134575/436302126142662,
    -405670695407474817/232839708970303370, 258399694703124611554/230686762381952358365,
    -44544566265064865159627/74812451627174946140228]
      [-40, -11/5, -509/605, 51095/259081, -25141546/863041, 1117043535/2439767236,
    -122347999514/160644648025, 23532958558370/55218913869249, -9822823119262205/3447361274206756,
    10246456001314279686/15726326822491323025, -5100097866616124125780/3383904133427957809849] 24).map (fun m => (1 : Rat) * m) = fc_134348cafe649bc2_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…: letters -> 24 terms, a(n0) = 5
      depth 12 -/
theorem fc_b789874e082949b3 : (mom [13/5, -178/105, 1817/777, -83/37, -1/2, 484/199,
    -9002097/4480286, -221685506/151958243, -230371461/113418598, 1453536971/319351618,
    -159751294628/99064415069, 10857231215810/15364924920269]
      [-84/25, 185/441, -9072/1369, 37/216, -199/216, -303939/79202, 21490408/126720049,
    -472906570/182223001, -3591584437/352968020, -21898477082/7223420405,
    4481419977620/47551093857967] 24).map (fun m => (5 : Rat) * m) = fc_b789874e082949b3_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×5/2,-17/4,-93/34,52/289,467/34,-10115/52…: letters -> 24 terms, a(n0) = 2
      depth 12 -/
theorem fc_eb729fa09ae5f58d : (mom [5/2, -93/34, 467/34, -3323/238, -198971/901663,
    17469801812/1737171213, -65570208546527/7723932068103, 111841314107368037/179597842744602996,
    -4122134414785681097/125724536689193755236, -1846954424637224870679372/898924146016687996419511,
    -843154822414703441626764705577/3405931417098199629260809498907,
    268107613232937000037670091430004677/301315667553350098788817895766464093]
      [-17/4, 52/289, -10115/52, 30308/920465, -354679143/574109290, -8934256985465/105128548722,
    -349208896543272/1134974796435769, -29397261099803617273/28419472590764757264,
    -29028258128724964886052/20579072527947352421893,
    -14751458648016676776345714251/53755603595700969439011614293,
    9511292858604793088200389022445414/7984537751510953784226813147512041] 24).map (fun m => (2 : Rat) * m) = fc_eb729fa09ae5f58d_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….8,-40,-4,-11/5,-18/11,-509/605….24,-552,-532/23,129/529,1330/2967,-65665/16641…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_414dc3682a92c06f : (mom [24, -532/23, 1330/2967, -617188/368295, 44703487/68294455,
    -360482607/5261041214, -152755561951/42284290906, 4982576272306/1829109636761,
    -1924333511498687/1769881206017782, 1379640426525458157/931489205243622194,
    643043229274964326666/202129111120425990043, -209690776365551834182973/51734321747319304399060]
      [-552, 129/529, -65665/16641, -3085809/8151025, -627911570/572214241, 22995137695/48370964356,
    -2092403470586/184817615405, 107299819804866/452559954304205,
    -238182489721108735/103825342486313292, -7509882766361413958/75213325266882476547,
    -19250618317538654098740/1629611937141266967001] 24).map (fun m => (1 : Rat) * m) = fc_414dc3682a92c06f_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….240,-55440,-53308/231,-71647/53361,-99706874/16550457,2858176167/5133292609…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_1136f25b3afcea1e : (mom [240, -53308/231, -99706874/16550457,
    -1144135916252/886492414879, -16145214106703551/9252668447833201,
    -219784262035747311751/108727339637067282750,
    247926695075735924762991157/158025595773891938398079250,
    315959806840807065625542368228450/63316824291131708904400097122473,
    -1555641331698292921691778561550326691/648136250101535642440659134505552654,
    -949471132168646520522780373401869560529309/357379951663925180528810489916740284408350,
    -1505335552273536770747632736322264709227039649006/367192865403830801634786860484043667962955127975,
    6779463375239976536844841409635118402318684806365588929/2665789548569188037748500500857280251227356486385913804]
      [-55440, -71647/53361, 2858176167/5133292609, -375047294615497/153092539525249,
    -1798977736499454750/3914515466900715943, -812771839418245481479543/147977467388008338937500,
    59290795619333234695581396750/1181292162404045244894734742001,
    -60460887053848109509067539153135990/3393758433269630442627063120717729,
    -374261191115582479903336895593266927045/123780347645711591857346505965623963204,
    -127179099781883832123619109805763929707708914/1031831242039126813771769197010973431099180625,
    -1498201735423137063412385206010714867221736548639620/130671174616714170497621886070052120754794412735649] 24).map (fun m => (1 : Rat) * m) = fc_1136f25b3afcea1e_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1.1,(1,2).5,17,134/17,4705/289,636166/79985,357139281/22137025…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_d1a78e0aef26a94c : (mom [5, 134/17, 636166/79985, 21304866958/2671447245,
    184788950786199286/23143826803197513,
    565950292160245453949016543246/70838634629821351963676250013,
    7312369557588911505370900580472156804980734/914938803963179537409168870908683797557797,
    2996379347955143158430513459018495690091983618884691170/374825826698462800731557177791786952228109945339092411,
    1173027874583137201688553894541895637455642881360731882007646837374554542/146714246618179226501129345413917579991432732784584698257763031942046173,
    869841739746410995030881973052442931551048630985987974579335957788614644832452228911548335026/108781574570118473940117964069957275194876128882686483079829317316463666557471713131554798627,
    653395182680090093462958203929461048281273470004497465688438786250686918927578395431730269318125585548684406957226/81706207729611498627553480667083709231189680153922739980751474579732309639059857180351355621574565733709930364695,
    113037613576851229851605781367042151368864691737549610932550626561795362013608886101648382938156387467387242677378514846088546588378978/14134317753292157637260348354705736307559769413612967223268544082935120665957415664852035650831277170092688181740855741524055267551515]
      [17, 4705/289, 357139281/22137025, 191781991389485/11928220895277,
    986754146989077335241021/61474940385562669382893,
    48433941904213059949424648195579101537/3020257500300813244968608204592383521,
    270972705035616320954495044214096785671945792689637/16907132557328669038225145972617294111043601086869,
    1486141092781491408982154293212662267249662290357518200734436439/92761974030950344700116949489212497362959005340209375629230167,
    2040430407372426884443169079621709100584089678969433606902878106588688791365680767979/127393402756859652292526390307859984593570900783409565769723812350773830948032693563,
    4462481337424787755398541581776637858602327484237334663501225784441037454240696248631409334463750672545/278666650938101128743506378037841452279070137031269591195540845043120012358200663100108524670574391649,
    383578408484152800026232960083105743372265636052659809727700201114283378020547198334612694580637634912151289645047543666212161/23956596022813336419574260327782881298418594391886101388127507655564585197066788984908070369202363402979211216311191429378225] 24).map (fun m => (1 : Rat) * m) = fc_d1a78e0aef26a94c_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1,0|2,3,5.24,1944,10936/81,25510625/6561,111824536/860625,453188821239/112890625…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_2351247eceb05ee2 : (mom [24, 10936/81, 111824536/860625, 512001545518728/3971672674375,
    260056253748203651015336/2023261616301865817031,
    1616032056639993115752369122004968/12590837141380280239320717518907,
    469992558501359968184326340393792268608448217986456/3664735334777968196726154906845530658915583596401,
    664999835731274451498135925503637283580234941743842608793819239337791032/5187846022762907775097391577607175485208610344024474634816329666774625,
    237992036703064206476681649577577824131576377661987523903692498824030743960743354484555336328/1857244907737506864626949771846091681319260974834866858774369454825869359502508412328110875,
    391201328696597235354132133700224339996717547192122905079335365868116757618327638065749727235475777304092227243352/3053551152348068047637439278042573655395594006089632970214961898654804197171487574566018260063254079010133642717,
    501711088522788160215277998952054114276261124411096827414597944460245464812208508948697318035117414141687984785436664540102981330645797304/3916783286534862458970908703636743032138795634925486019228858991647093337290637203794129715072343759353286415513961610610982837723758621,
    155061668961344510544416268793396027988027460991432107555766835070674238902420689797511942543354983961822040846654739625088766448151570734804213065864914908594400296/1210690917432098176680617611252650237155832503656296018106202969835094567898819054744295109415789357384193325755280366952266438244342893892780778936871111431101811]
      [1944, 25510625/6561, 453188821239/112890625, 566223818382977844375/139729794501333169,
    119198911104928524646403157713/29296454507856457004192769,
    2669661498474362758676717860401176690072247/654756047878354565022334592273796041041,
    10132331285305633291913925702768624407901038668370620059104765625/2481938882758222521731978243617805822336188624546628556940681,
    44304459938803438575931695608667063610743424860106442800867217844340312145760723071/10843839283418292268099480902709814392871389277941373729849615370110499035765625,
    1300332145503354979620269685318093769853090645650198086781443389840810494377704440562639060574984599042625/318093855613614610745302998389553671431305232694783274528481545785413566437604773340370226102071348321,
    119872784946966207060942582071449699550107430317575788280286822669022858174624343541281180211389612628902738670920113308303641/29312652462335502989229991288452452905669277336704152801784518394036192811089661825338269089530735913535369573449960783209,
    2140877526552432656818041421956361314702188017490111483727306411495240632100578528760684863609790445960881883556229291034822995844707242336114240619919655/523364145683884656161812131466735530007768939263261963448226896548959775685805556965052830388300541007541718660084307720718952399516485045231383591649] 24).map (fun m => (1 : Rat) * m) = fc_2351247eceb05ee2_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1.-1,-2,3/2,3/4,-3/2,-2/3…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_546371fca5798fe7 : (mom [-1, 3/2, -3/2, -1, 6/7, 61/35, -71/60, 313/228, -49/38, 1/2,
    -17/10, 1931/730]
      [-2, 3/4, -2/3, -7/3, -15/49, -84/25, 95/144, -624/361, 19/52, 5/13, -949/100] 24).map (fun m => (1 : Rat) * m) = fc_546371fca5798fe7_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1,0|2,3,5.3,-6,-3,1,3,-13…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_8359eae4352147a9 : (mom [3, -3, 3, -3, 3, -3, 3, -3, 3, -3, 3, -3]
      [-6, 1, -13, -1/13, -77/13, 169/77, -1093/77, 77/14209, -85331/14209, 84161/85331,
    -1108133/85331] 24).map (fun m => (1 : Rat) * m) = fc_8359eae4352147a9_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1,0|2,3,5.4,-12,-4,1,4,-21…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_b4b058e224bc9ca5 : (mom [4, -4, 4, -4, 4, -4, 4, -4, 4, -4, 4, -4]
      [-12, 1, -21, -1/21, -251/21, 441/251, -5461/251, 251/114681, -1376423/114681,
    1370711/1376423, -28899171/1376423] 24).map (fun m => (1 : Rat) * m) = fc_b4b058e224bc9ca5_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1,-1,-2,-2,1,-1/2…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_cb0931d74038007e : (mom [1, -2, 1, 0, 3, -3, -2, 43/19, -112/209, 80/11, -84/13,
    -1480/2483]
      [-1, -2, -1/2, -1/2, -8, -1/4, -19/4, -44/361, 57/121, -143/3, 191/507] 24).map (fun m => (1 : Rat) * m) = fc_cb0931d74038007e_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025…: letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_3a9a710535b1b013 : (mom [120, 528760/573, 53702923206536/60978978015,
    24649616822104056751840540968/28267996451772222743149055,
    25501856805541306674707491090114537569167328920/29355805856011053340221853472888057421256701,
    8832588183500394398421442125279148798667542005712611118337741150891215160/10186152406798007903627977392545988486765837138727546827582434120667813,
    62348084652429701168104796449544339259831523043651319264457479324531493957323634088919805137321390697674784997880/71977492046749133154907946102959342904211201629373592486475044029252024561627141686356983992193758504478831089,
    416912573381295215187608570658851169728003815323255863342869622023814529534492713094647388310403281132044644724084066616816302514899032040348056796241735982344/481613446124029613975278943689643679971191470032833984544648820440258775567935410095023818941593623819244522774530947241451971131124090150026867560851390515,
    15977738259279633507721306523521861690986307722090755002814267617266417836062744547571785597893490885938833386270840973987803763477881669297601192299628671428316880216664466675624284690961885196840839324844632/18465229625700478601203281865307012069900051971233979928905000406841811972531360746965157061733114724462297264989646277264598933279574842918980528281775460897595732526477879818909577668550995880884270899205,
    3874086305744808079801679667348900719516414595419894320682220147435644633269964622785687828807365430390665464763149604695580580841279313349019921935965015635674677137432126919542400802629817930651590927555908896504973857630563945520598924794523283370250085583908400760/4478559681449270817888483473684670745884335008294056476590148162327514317184120859478266500416144942910460135090852443516217328151229836712955320455165255974532454282696540201684557812727901433445526650065992454928209910992637142259317333908641035381901427751679773,
    2584356923359564667344765917816404400624438791493488184835576021976267731718087620164390244740642839680098460284168356399627663357419323049465266241629042325694475548594011484213383051710725145089250733611422682970207538993368210148762592448078202475020020004511762261394408552322535199744043735966510761353177413712721240572292581320/2988241420576430956055523922330130844705587245616380692698395475462326514929732750643748775925348795396175320843731575559346272372613445559804767004574700917264826548371553082655918635485760254179771025487596522590306355913194040444068685162835609609436820559269922590105334088402885906970217363778377046610232094292996668677876311,
    413565372713668818639915851012861156134989426147028082064782293993964141889076995507053416853001988132348466955074765841201389196667150629753921798983807519249721846291649420781898606782058555389275374937093259111939804694698922839590101678334352885813067862103749386394470154066602008987883961573938194383930256780950979419407307525408075831969393247901091126595711234881277794605082165933086129543209080/478275186461820190531702812844358264569002391519490106465627073373619014051960804310819922158375064794184669969238345489456309017993153770018853656065820194356657156968297857982619850417410794975996387978676853414144226667811870569406815742753903052791450103866532004250680233753647999624075297900553614105976857005944165767792343817119335287671903415079957041874212499754615207111479386319138915615709]
      [68760, 57360679145/328329, 2059404128143887096351/11325334526508025,
    12984406609142000463169800481469650284255/70556822981880574688789055167267401,
    119748953795742202625086237342314918636974211927992626944613/647328705501483609818486117488833692540419754078008053,
    83519497678556874658475174561191011438078282484443949571394138899117287339383796060890696007323/450243252343565109810797048898382109098050369324423019330446228425708847764088476259005357,
    113310608378774204173262422660983970171209145130904317672542175766859945476936655682389435607909990632543373477707636551562993656360835545/609848664520325818529657654273978479725893392706271454276711456909146683979970602547025410207820544869199300572595124626305821820809,
    70742160046527105596981113217521001381118856535721524456004287561424953020431375554379664359165996691311503033062187921389266310413906923861186645500518195569194534226855272149340162871/380342739079217575473027767668040783878978455156197501866957646757125837191515439138891013525385690147297689229108307091255431166817721319084948622256608215473351601062492833605025,
    48221973803118437322613490939051298465016236944032399228190954637883789809971134002051967197965113344208020557751853042846057467030008341401310071047362096559596662854869509967581924936159188878472806669415056555992806079158469520554259545/259078956051799562174949225263919352691998297354020481410057523464412800503991416508743298161263989394948227801011917597519892468532791892659323272553882186402333243039281571230551946668968040137735940198721949023258297266937893568409,
    4166542206458865044870306854725614971964933967479038785267671130392506977684777567772309929745539759646744844645564691764378778653986669474473870338576178515414586517631493207083602094402406955261461605164014951479177004628182320098257176802426095637173643859227747390424446321470804581800715103731750305/22373938313649083436014565518212933703420523148486038893476845321286726779745567637281781952244876405973863059058666255049387999417403821370539395881078127242323517509793019079551216241795546630447311708745870705487716482585019656261095108436514620192076044320107387185210072807487137153362640841809,
    74350676168070298464799426309217806347007069061487413619048729480976163072366012306337120149811043765175605783415819291118783274528697820729693546107055868501101447417961286969922896698293794600884072420000825279945138155015787808711421824568351807018866368890634367913432750526818268691935047812431221017292507207001957965153269734798135310323900093776501733891872935/399106615137184258158525615301774669781783950233267236931043451648343307039080325220321727293669723524048965207821225105556732434747628594006328895446061464780055840515302492046380685778574910114920301494266741835238921463959633722014774162277388683897696535887525031395958720997773446429512940787229557117143213150418860266619337691757226450287998023558223567169] 24).map (fun m => (1 : Rat) * m) = fc_3a9a710535b1b013_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.-2,-4,2.1/6×1/288,53/2903040,437/45792,41172563/1967816410560,35152528139/3770748009792,784408979083791131875/36915562924736186853347328…: letters -> 24 terms, a(n0) = 1/6
      depth 12 -/
theorem fc_d7fba0e7621d85c6 : (mom [1/288, 437/45792, 35152528139/3770748009792,
    279394902590935203217091101/30085018529656511886526728000,
    9217467649430124740698248650080563850640415205574807/993846840166014529640784959842133453409365908850604000,
    4920670318908634841817756956828399759647091452067603227520513049376371878074877301889/530880463345090830993622960762683472885184712622329842422937298664542499655336613427296,
    137276230985246162720057446072513549499856247847764841965753280983068386654391125382997119596494322306537021182668272980051841/14815293346658587641372845268487363664626245054361096216509562224569034296346351358956570080563303008065856022007598726351800832,
    56384707235616713811248686587652327714685748080478745605749639333992686785333575363705157848144889963481674243759050546491908547890025697183351222869117782699635628537024347/6086410933834170793340528131802159021255009231980294550480212835874418859381788724451183916656920899823498693848184974605753320922979036828105978898686906492182056687040803328,
    88240059489233383621963389015228478685957955656420144798369722091157567390100878467944556243649006685715569627613754163078235671902481016710946336420470185480197183714841677348351280475576070357837651925949935408810607569855197803/9526214828303740954958448505392422840796754596653510864682894996200327996726412954896384807359098314037332754683730797209893207115047830492038397191147369693745428983012570162998401763730197631213978022789306675067704642663350849600,
    142677898322038978417705469323900214973873942031242550266458463765444658772078467815893315343125572886735895226118775909645634035270909663658035553207015867983460303718371328002370579760118483981692263327561257257961535176509931898665193479413453646842374925714595953405689775937543572716735146268639/15404527228740980541773668166442644711717224094065475004455383680472397171775726182497615856236376773034284606779297792637930347476953890191446142119542487532036024121727469189479566270758237600121836062830507115845848301049149445437594697570124977057503689487472874259372504354634246623188524148395200,
    953684102425741921382141144302568530510504368113593252745937373352502779934637030753044082374224607488302138426352673707318078907572791269215286571279601619993591384864045430638710495010596414533427570020924279772625333913407144418688610281364851239285236567637010230263403915353683661047778400056129296180467911514741871518969964572659389454762752974893623412086757022621787/102972793268101273039630919604723453986630935565292691627430492545682204465213289525784120514855656842656441709289197322390151353390813528686234442145779101408181979945751206525424421442893881125954660290287061632207430394867571307327553454059533070123555085583158997410346776453277113667871975857065320311921343065423370983516663557116089462800569295575672536513186917863017728,
    189181920709334700501199424205432502728833812650598373074561281635608293941050571278205606096982203792546905881131856961939667109879855972486568475423750655114898009188475377693538374293383910714913999020738306351222865106465544917344870653692454244028887723254428115733271957385765692672612185866735457181971501699376259195542680893965901106561273046691351129923148688711861339633265762607831120083371520802424266807018658656658415904497327644015702591995749879/20427576615213531493164139043135454581527451811250294088869186768776871739113976485037951526636774913827397420933406087565022090434571473404850728917329458708930648309155621373819819032220075302136591292756847402061864255555446345499387171599602987517044873527233585029182473358332721456165255176315949265713559142932009687750136475297269894584195118166182752775685471747702169709556043960359987574823666595770382806740569340326490586640004354850370242539406716672]
      [53/2903040, 41172563/1967816410560, 784408979083791131875/36915562924736186853347328,
    2792224199253492837493580669368124380771/130841717716933658838009074713044242511000000,
    1643601585803963674970060049169709673232702425623235296300398149333126625/76882631041072827876633977724246499280001962343819816112925710845784686050304,
    31855042134944979164954418478134227095081531120963468881173168644859750963265325576478237961769973285781253/1488767023080538003141706816038463357896587435089833029028416049203313291702263806559337075156334707815951480210,
    83206072511459971610552232273333617002451794911814342803854995526427195457640365829424416819859297566748528902951357902322067717887969559724135282965341/3886740088917417744565252133423884063325885516091364327369081417733740407473894012717254615387718768552412497034090702477795333777748054215726628514927738880,
    4865021484084138043790752101017663515386885029155723135951822937672736961810054470665299322317231329028117304557223907329483573377231792568181414030916910903227751226249493068804404089718527834120104325/227185096774530841826246733506392980933664290714113915372750381505074137045742994100273451301832939063573377597054259242272468665586927007930667404270387393766483532056986083138168362598024154001893742252458,
    18545999020330038397081181937169824878432535459948390486482524372218898014267682321531882868594737122123202988077961873013404506026375255875506256374858501527085258446675445985566249869857285374394679574236624436213701525057077232877535469917465448074746312890823048823/865876076164209288700177115705501881095972971423436343211523944625968036716288317031514947166619130572678644625965803033301236162873629052716788154292893782961891667186892262314035172460530886817964808416143924636599185134330687073083527105080757992283212987820254292480000,
    2234002027343993692404410477936477484406942829298872648826271936314607325976989643820192622570592728179365809565673030797965814625216578982360773721671784980441447917697211598812177612991628053294000778467478692847869049368348711118839079435881955206725081811507920413736110852839476885880404841477681557967162577714513784563931188030510875/104286210217537452351410318516464586862195539265503628728240367476390069210587286846432057188498515815146167891318342240649301638646520053248157688683376006837018015634353665991384467066621018714099641615845961042667647514473197862852250120691754865625814743035835497936575097288913529839039675160920833861145690169226910271010735942982910373976,
    16727487844236725260598583010898198087217917973161398717654940508283560018268903319742455675318464308281794154714421923192865678054979291648788877072862861699538431330082005635646345509988704706912893563575628325842382536477697939219822286596907124966570034067689745678485336725571735588885068662893554269473147584188303831374559524139576953541602364418479955024512664351592540095319147955267669380069167272792495486311333951/780780920519467765667109630506483218443299417079655514016185466518699333377517340934113674259438963976598550334689275621333334542906117298271859933973308398654401556555866819720194012913274755561835507819895473731007915913506752206971623771595353456555925358926971521392312065040318646173075813611954343614395026834297624949115479966762398494010594374704863846044790878862782200046164963048898616237899046556385208804019985776640] 24).map (fun m => (1/6 : Rat) * m) = fc_d7fba0e7621d85c6_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-- ॐ.-2,-4,2.1/3×1/108,43/408240,47/2322,3167863/35980504560,417626071/22067333658,4215743148083092325/48658796502267551844816…: letters -> 24 terms, a(n0) = 1/3
      depth 12 -/
theorem fc_cb1193cd9c37d236 : (mom [1/108, 47/2322, 417626071/22067333658,
    26878560340585293196793/1437537057331019105990790,
    17372249979879830450110002875808128277202717/933049439987556137391225852593274601925775390,
    12200257810369624101595766294962304647015024318095630499185555278676679/656548097783300664584419352538938328781947415400190550008524586135885306,
    18860667740228784210080713342812571040924809134926127825538788077334250337501462584650968948330987471639/1016050083909983686701399522749854577003890229621724597630524373687868499727510710182893026706224325076698,
    54059173199579235321083411587550384345974073508733297343975930988285845930238142746802892081439193804431193183798859368274758492527416203026079/2914101103758688622421047172348472142944166568347272459557537999604375124049820985453972604463949833196428208270050654529099844743169898056676746,
    1001620252504019641314124792256178356914697019409770483130933903623331195751388949127809854600821397563317828473027865173205556914407514714483935100539766712050757031857356182216865709780354951/54015429581325697641956803159406735605688139582324640955159625558218563862260340600002560002549458729360577946196161948249401849414841271835116208740379305923172954018010580014804572220513064570,
    3372273440621152280809644630698016015876514315900843390741874454827805636244648388223388410347880667240816705590605881640061485478361403623932462131916095461824672394245204441616826569498397304085111711621356057732298308127241113444577185417778001210121/181911575310626704302887923297985462110647849230752330591826813845394882817424399842610741341703112208361971319926135871200472111283873399417823081951640313152508918798556643861972972748600017880304296930834270212584430221423250651157764434209816357344230,
    13243141828713062115957565120085250634105366116153998389959340229424991854526243376363032603365832198045252725493442326710704831249002533466139817704984917013831387182413031155439568509544476485260749758094804612991190733283947155287714945366669820986943587660549315937178294602212887874278163421519150886404913871165117/714523050048729994921846784329838276258840882422685890273600619898446917147097494990468721958532376041165825540959783787609700295020003017972817313382263481786615520385100890518166691097666252725923432503126729802277794604871876471061533575528604891776301988693838319624252728079966691950064525837522636311072513172032478,
    2815372554751164024633568674053877493214928227290693099560362427366625830485449565232754892803857636038582269773872857858656949016049407739382281995937669647774857480217535968565632410382656003214222124097881559615617543170270619856925118722355586316756613814561005592316610083843140461620771563281774753543152502050398553196509138201893916292307045558239515259448363244522315085271984392041/151923797580174601976862941081927867331097384359401344782286382996187620016916194793292157103276188833658445353337534870852367158804833860248842429983516710444923749001932598458236855111895788539715589903284739132788969349074841948932758491211448985434918510651008235225964349805385649734941733972604135106924892257865057830613594509642608416221864894483536841516274504351961824151167362600998]
      [43/408240, 3167863/35980504560, 4215743148083092325/48658796502267551844816,
    19540678765349848500866994612367487/226637567565228663395439366038336281200,
    263179440532466636518519690715647393269950097615005938323815/3058864869214508777835459851928443114340304328979731474683585776,
    647720677534187565766882101188479245241847541858675220423235818862779842202243585533646763/7536643949572363088713296824875092136165524104671593748996839890975141222422607377885182189360,
    9924726363420441650320456158275424797523526000702962708642248510840998488856970668384392692633423865251464029764290690400090857/115556383612044358775768916747744938602197171235093355592340584847970876862197072543369123200653377359028827207329533043960892626960,
    14436802067061316372697876595258356861886050928612739260225956338612809406568878961371582578181536957451516152162829408022528159542277022507998974599417647569148061793765/168162563018799776378345358370589351412062580830758164288793733401436646131515818554344226990926116834596764050399693528335888294637021595629154040430102108653125179151225296,
    3825644749045368861105746689026265278550968289902128192146316936746036735810450789226244377188945452204430950605272682365176216721604004328230470405354149033982883774455315165137878993991745932325877274835926520532182242393931/44574594542221647957193659048489930393644905712124401011946350838130251649963386634931046175724805997511890264078711845421077373210747359103739110603148204532258108144212105818905025849899145279114434713155716370501656101697079600,
    7688727343243348634720946238347499227914672270797635195400685729579690068914475874113918999869511494885563342300627748391093505986494100486954887297180171491277271284157122270054882230002430313417377829720354516689903399956360618630388966299353978067534344365349004538252790048212701001075/89603667283043127099922686610892288317294533397620831372022192521877386744941576654369799903220774058638314446069014574370619273350535541039197398007766627497798580210731088794396382516773604334884655125868735831721947390858628491194645522754177373745233473138241414685765413544133976020174768,
    194266620160238029316245362794104943123324177689026113656023442330448394202282079203879288595196721824702465647995903140895885478861621332072576492419537468044386647007644581658292529760382306971138703646012471965874090446757469705513037940539632154183158880493408228801180361430527908338811253037119543239681868581985708900779669243042523857230666259488173043/2264304398289025410100784707523002985400612870772368867411033620526312096282547412025570291961728148739870156457884736783931250055081988333935279792839263519633270838115436353921046473097362440176465543900943588364282822695907619500289709092067628421025908901800368966607231127093336948292241146505822698327282026953931693263535575769766488525962872502466563174320] 24).map (fun m => (1/3 : Rat) * m) = fc_cb1193cd9c37d236_data :=
  Origami.window_of_read _ _ _ _ 24 (by decide +kernel) (by decide +kernel) (by norm_num)
    (by decide +kernel) (by norm_num)

/-! ### Void windows = Padé blocks: data's letters, every list (`Origami.pade_of_read`) -/

/-- ॐ.1.1,1,0,0|3
      void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^5 -/
theorem fc_425a21ed7ad84152 :
    trim ((charp [1, 0] [1]).reverse.map (· * 1)) = [1, -1, -1] ∧
    (polyMul fc_425a21ed7ad84152_data [1, -1, -1]).take 5 = ([1] ++ List.replicate 5 0).take 5 :=
  Origami.void_window_of_read _ _ _ _ _ _ 5 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6
      void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^5 -/
theorem fc_a58ca771106530ff :
    trim ((charp [1, 0] [1]).reverse.map (· * 1)) = [1, -1, -1] ∧
    (polyMul fc_a58ca771106530ff_data [1, -1, -1]).take 5 = ([1] ++ List.replicate 5 0).take 5 :=
  Origami.void_window_of_read _ _ _ _ _ _ 5 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.0,1,0.1,0|2,4,5
      void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^3 -/
theorem fc_91e24b7055219c37 :
    trim ((charp [1] []).reverse.map (· * 1)) = [1, -1] ∧
    (polyMul fc_91e24b7055219c37_data [1, -1]).take 3 = ([1] ++ List.replicate 3 0).take 3 :=
  Origami.void_window_of_read _ _ _ _ _ _ 3 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1,0|2,3,5.1,0|2,6
      void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^3 -/
theorem fc_0e04cd616d5645f4 :
    trim ((charp [1] []).reverse.map (· * 1)) = [1, -1] ∧
    (polyMul fc_0e04cd616d5645f4_data [1, -1]).take 3 = ([1] ++ List.replicate 3 0).take 3 :=
  Origami.void_window_of_read _ _ _ _ _ _ 3 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^3 -/
theorem fc_517788a1087624d4 :
    trim ((charp [1] []).reverse.map (· * 1)) = [1, -1] ∧
    (polyMul fc_517788a1087624d4_data [1, -1]).take 3 = ([1] ++ List.replicate 3 0).take 3 :=
  Origami.void_window_of_read _ _ _ _ _ _ 3 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2.1,0|2,3: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^3 -/
theorem fc_d0f56bc9f95fb106 :
    trim ((charp [1] []).reverse.map (· * 1)) = [1, -1] ∧
    (polyMul fc_d0f56bc9f95fb106_data [1, -1]).take 3 = ([1] ++ List.replicate 3 0).take 3 :=
  Origami.void_window_of_read _ _ _ _ _ _ 3 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.-1×-2,-7,26/7,-4/49,79/7,-126|5,6…: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^9 -/
theorem fc_0ac4d1c5bdd69d45 :
    trim ((charp [-2, 26/7, 79/7, -11] [-7, -4/49, -126]).reverse.map (· * 1)) = [1, -2, 2, -2, 1] ∧
    (polyMul fc_0ac4d1c5bdd69d45_data [1, -2, 2, -2, 1]).take 9 = ([-1, 4, -3, 6] ++ List.replicate 9 0).take 9 :=
  Origami.void_window_of_read fc_0ac4d1c5bdd69d45_data [-2, 26/7, 79/7, -11] [-7, -4/49, -126] [1, -2, 2, -2, 1]
    [-1, 4, -3, 6] 1 9 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^5 -/
theorem fc_027a2919a0af532a :
    trim ((charp [3/2, 1/2] [-1/4]).reverse.map (· * 1)) = [1, -2, 1] ∧
    (polyMul fc_027a2919a0af532a_data [1, -2, 1]).take 5 = ([2, -1] ++ List.replicate 5 0).take 5 :=
  Origami.void_window_of_read fc_027a2919a0af532a_data [3/2, 1/2] [-1/4] [1, -2, 1] [2, -1] 1 5 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^5 -/
theorem fc_0b48b08728bd58d6 :
    trim ((charp [2, -2] [-3]).reverse.map (· * 1)) = [1, 0, -1] ∧
    (polyMul fc_0b48b08728bd58d6_data [1, 0, -1]).take 5 = ([1, 2] ++ List.replicate 5 0).take 5 :=
  Origami.void_window_of_read fc_0b48b08728bd58d6_data [2, -2] [-3] [1, 0, -1] [1, 2] 1 5 (by decide +kernel)
    (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1.1,(1,2).2,0|2,5
      void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^3 -/
theorem fc_ac46834c855d5ae2 :
    trim ((charp [2] []).reverse.map (· * 1)) = [1, -2] ∧
    (polyMul fc_ac46834c855d5ae2_data [1, -2]).take 3 = ([1] ++ List.replicate 3 0).take 3 :=
  Origami.void_window_of_read _ _ _ _ _ _ 3 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1,0|2,3,5.2,2,(2,1).3,0|2,5
      void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^3 -/
theorem fc_dbe82fe9083facd9 :
    trim ((charp [3] []).reverse.map (· * 1)) = [1, -3] ∧
    (polyMul fc_dbe82fe9083facd9_data [1, -3]).take 3 = ([1] ++ List.replicate 3 0).take 3 :=
  Origami.void_window_of_read _ _ _ _ _ _ 3 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1.1,(1,2).-1×3,0|2,5: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^3 -/
theorem fc_2c87dfbdecacc530 :
    trim ((charp [3] []).reverse.map (· * 1)) = [1, -3] ∧
    (polyMul fc_2c87dfbdecacc530_data [1, -3]).take 3 = ([-1] ++ List.replicate 3 0).take 3 :=
  Origami.void_window_of_read _ _ _ _ _ _ 3 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1.1,(1,2).-1×5,-5,0,0|3: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^5 -/
theorem fc_7104821ac067b336 :
    trim ((charp [5, 0] [-5]).reverse.map (· * 1)) = [1, -5, 5] ∧
    (polyMul fc_7104821ac067b336_data [1, -5, 5]).take 5 = ([-1] ++ List.replicate 5 0).take 5 :=
  Origami.void_window_of_read _ _ _ _ _ _ 5 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1.1,(1,2).7,-14,-1/2,-1/4,1/2,0|4
      void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^7 -/
theorem fc_96abc2975683e048 :
    trim ((charp [7, -1/2, 1/2] [-14, -1/4]).reverse.map (· * 1)) = [1, -7, 14, -7] ∧
    (polyMul fc_96abc2975683e048_data [1, -7, 14, -7]).take 7 = ([1] ++ List.replicate 7 0).take 7 :=
  Origami.void_window_of_read _ _ _ _ _ _ 7 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1.1,(1,2).9,-27,-10/9,-73/81,460/657,-243/5329|5…: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^9 -/
theorem fc_570f2062aaa24ff0 :
    trim ((charp [9, -10/9, 460/657, 30/73] [-27, -73/81, -243/5329]).reverse.map (· * 1)) = [1, -9, 27, -30, 9] ∧
    (polyMul fc_570f2062aaa24ff0_data [1, -9, 27, -30, 9]).take 9 = ([1] ++ List.replicate 9 0).take 9 :=
  Origami.void_window_of_read _ _ _ _ _ _ 9 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1.1,(1,2).-1×11,-44,-7/4,-29/16,79/116,-236/841|6…: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^11 -/
theorem fc_f78a6082a6541fd7 :
    trim ((charp [11, -7/4, 79/116, 1307/1711, 18/59] [-44, -29/16, -236/841, -29/3481]).reverse.map (· * 1)) = [1, -11, 44, -77, 55, -11] ∧
    (polyMul fc_f78a6082a6541fd7_data [1, -11, 44, -77, 55, -11]).take 11 = ([-1] ++ List.replicate 11 0).take 11 :=
  Origami.void_window_of_read _ _ _ _ _ _ 11 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1.1,(1,2).-1×13,-65,-12/5,-74/25,223/370,-3555/5476…: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^13 -/
theorem fc_9864bc739444bcb7 :
    trim ((charp [13, -12/5, 223/370, 15463/17538, 12739/18486, 53/234] [-65, -74/25, -3555/5476, -1924/18723, -79/54756]).reverse.map (· * 1)) = [1, -13, 65, -156, 182, -91, 13] ∧
    (polyMul fc_9864bc739444bcb7_data [1, -13, 65, -156, 182, -91, 13]).take 13 = ([-1] ++ List.replicate 13 0).take 13 :=
  Origami.void_window_of_read _ _ _ _ _ _ 13 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

/-- ॐ.1.1,(1,2).15,-90,-55/18,-1405/324,63347/126450,-55249416/49350625…: void window, Q = x^L det(1/x - J), scale 1
      Q * data = P mod x^15 -/
theorem fc_48adbcc885263614 :
    trim ((charp [15, -55/18, 63347/126450, 19654379877/21562619300, 5300207848288655/6004492967148372, 88350141235140307/150254922015150714, 13240173/76808194] [-90, -1405/324, -55249416/49350625, -2748510991305/9421290025744, -147347495226205000/3826857648370407561, -1426095738549/5899498665541636]).reverse.map (· * 1)) = [1, -15, 90, -275, 450, -378, 140, -15] ∧
    (polyMul fc_48adbcc885263614_data [1, -15, 90, -275, 450, -378, 140, -15]).take 15 = ([1] ++ List.replicate 15 0).take 15 :=
  Origami.void_window_of_read _ _ _ _ _ _ 15 (by decide +kernel) (by norm_num)
    (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide +kernel) (by decide)

end Address
/-! # n! family's words, letters
      folds
      polynomial model ℚ[t] (`SeriesT.evalAt`), Narayana
      unit's chain, 40 terms
      Catalan's division
      windows, depth 12 -/

namespace Origami

open SunyaAxiom.Series

/-! ## A. n! family: moments, Euclid's words, letters; every length -/

/-- jacobiMoments al be N = mom (alphas a, (N + 1)/2 levels) (betas b, N entries) N: entries agree -/
theorem jacobiMoments_eq_mom_range (al be : List ℚ) (a b : ℕ → ℚ) (N : ℕ)
    (ha : ∀ i < (N + 1) / 2, al.getD i 0 = a i) (hb : ∀ i, i + 1 < (N + 1) / 2 → be.getD i 0 = b i) :
    jacobiMoments al be N = Address.mom ((List.range ((N + 1) / 2)).map a) ((List.range N).map b) N := by
  rw [jacobiMoments_eq_mom_of al ((List.range ((N + 1) / 2)).map a) be N (by simp)
    (fun i hi => by rw [ha i hi, range_map_getD _ _ hi])]
  apply mom_congr_beta
  intro i hi
  simp only [List.length_map, List.length_range] at hi
  rw [hb i hi, range_map_getD _ _ (by omega)]

/-- n!
      mom (alphas 2k + 1) (betas (k + 1)²) N = 0!, 1!, ..., (N - 1)!
      every N -/
theorem mom_factorial_every (N : ℕ) :
    Address.mom ((List.range ((N + 1) / 2)).map fun k => ((2 * k + 1 : ℕ) : ℚ))
      ((List.range N).map fun k => (((k + 1) ^ 2 : ℕ) : ℚ)) N =
      (List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ) := by
  have h := jacobiMoments_eq_mom_range ((List.range N).map fun k => ((2 * k + 1 : ℕ) : ℚ))
    ((List.range N).map fun k => (((k + 1) ^ 2 : ℕ) : ℚ)) (fun k => ((2 * k + 1 : ℕ) : ℚ))
    (fun k => (((k + 1) ^ 2 : ℕ) : ℚ)) N (fun i hi => range_map_getD _ _ (by omega))
    (fun i hi => range_map_getD _ _ (by omega))
  rw [← h]
  exact list_step27_jacobiMoments N

/-- (2n - 1)!!
      mom (alphas 4k + 1) (betas (2k + 1)(2k + 2)) N = (2n - 1)!!, n < N
      every N -/
theorem mom_doubleFactorial_every (N : ℕ) :
    Address.mom ((List.range ((N + 1) / 2)).map fun k => ((4 * k + 1 : ℕ) : ℚ))
      ((List.range N).map fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ)) N =
      (List.range N).map fun n => ((Nat.doubleFactorial (2 * n - 1) : ℕ) : ℚ) := by
  have h := jacobiMoments_eq_mom_range
    ((List.range N).map fun k => if k = 0 then ((List.range N).map fun k => ((k + 1 : ℕ) : ℚ)).getD 0 0 else
      ((List.range N).map fun k => ((k + 1 : ℕ) : ℚ)).getD (2 * k - 1) 0 +
        ((List.range N).map fun k => ((k + 1 : ℕ) : ℚ)).getD (2 * k) 0)
    ((List.range N).map fun k => ((List.range N).map fun k => ((k + 1 : ℕ) : ℚ)).getD (2 * k) 0 *
      ((List.range N).map fun k => ((k + 1 : ℕ) : ℚ)).getD (2 * k + 1) 0)
    (fun k => ((4 * k + 1 : ℕ) : ℚ)) (fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ)) N
    (fun i hi => by
      rw [range_map_getD _ _ (by omega)]
      rcases i with _ | i
      · simp only [↓reduceIte]
        rw [range_map_getD _ _ (by omega)]
      · simp only [Nat.add_one_ne_zero, ↓reduceIte]
        rw [show 2 * (i + 1) - 1 = 2 * i + 1 by omega, range_map_getD _ _ (by omega),
          range_map_getD _ _ (by omega)]
        push_cast
        ring)
    (fun i hi => by
      rw [range_map_getD _ _ (by omega), range_map_getD _ _ (by omega),
        range_map_getD _ _ (by omega)]
      push_cast
      ring)
  rw [← h]
  exact list_step25_sfractionMoments N

/-- ν = 2^n/(n + 1): mom (alphas 1) (betas l²/(4l² - 1), l = k + 1) N = ν, n < N
      every N -/
theorem mom_nu_every (N : ℕ) :
    Address.mom ((List.range ((N + 1) / 2)).map fun _ => (1 : ℚ))
      ((List.range N).map fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) N =
      (List.range N).map fun n : ℕ => (2 : ℚ) ^ n / ((n : ℚ) + 1) := by
  have hc : ∀ k < N, ((List.range N).map fun k => if k % 2 = 0 then
      ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)).getD k 0 =
      if k % 2 = 0 then ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else
        (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ) :=
    fun k hk => range_map_getD _ _ hk
  have h := jacobiMoments_eq_mom_range
    ((List.range N).map fun k => if k = 0 then ((List.range N).map fun k => if k % 2 = 0 then
      ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)).getD 0 0 else
      ((List.range N).map fun k => if k % 2 = 0 then
        ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)).getD (2 * k - 1) 0 +
      ((List.range N).map fun k => if k % 2 = 0 then
        ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)).getD (2 * k) 0)
    ((List.range N).map fun k => ((List.range N).map fun k => if k % 2 = 0 then
        ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)).getD (2 * k) 0 *
      ((List.range N).map fun k => if k % 2 = 0 then
        ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)).getD (2 * k + 1) 0)
    (fun _ => (1 : ℚ)) (fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) N
    (fun i hi => by
      rw [range_map_getD _ _ (by omega)]
      rcases i with _ | i
      · simp only [↓reduceIte]
        rw [hc 0 (by omega)]
        norm_num
      · simp only [Nat.add_one_ne_zero, ↓reduceIte]
        rw [show 2 * (i + 1) - 1 = 2 * i + 1 by omega, hc _ (by omega), hc _ (by omega),
          ite_eq_right (by omega), ite_eq_left (by omega), show (2 * i + 1 + 1) / 2 = i + 1 by omega,
          show 2 * (i + 1) / 2 = i + 1 by omega]
        push_cast
        have h1 : (2 * (i : ℚ) + 1 + 2) ≠ 0 := by positivity
        field_simp
        ring)
    (fun i hi => by
      rw [range_map_getD _ _ (by omega), hc _ (by omega), hc _ (by omega), ite_eq_left (by omega),
        ite_eq_right (by omega), show 2 * i / 2 = i by omega, show (2 * i + 1 + 1) / 2 = i + 1 by omega,
        Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr (by positivity))]
      push_cast
      rw [div_mul_div_comm]
      congr 1 <;> ring)
  rw [← h]
  exact list_step29_sfractionMoments N

/-- ν₀ = (1 + (-1)^n)/(2(n + 1)): mom (alphas 0) (betas l²/(4l² - 1)) N = ν₀, n < N
      every N -/
theorem mom_nu0_every (N : ℕ) :
    Address.mom ((List.range ((N + 1) / 2)).map fun _ => (0 : ℚ))
      ((List.range N).map fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) N =
      (List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1)) := by
  have h := jacobiMoments_eq_mom_range ((List.range N).map fun _ => (0 : ℚ))
    ((List.range N).map fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ))
    (fun _ => (0 : ℚ)) (fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) N
    (fun i hi => range_map_getD _ _ (by omega)) (fun i hi => range_map_getD _ _ (by omega))
  rw [← h]
  exact list_step31_jacobiMoments N

/-- (n + 1)!: mom (alphas 2k + 2) (betas (k + 1)(k + 2)) N = (n + 1)!, n < N
      every N -/
theorem mom_factorialSucc_every (N : ℕ) :
    Address.mom ((List.range ((N + 1) / 2)).map fun k => ((2 * k + 2 : ℕ) : ℚ))
      ((List.range N).map fun k => (((k + 1) * (k + 2) : ℕ) : ℚ)) N =
      (List.range N).map fun n => (((n + 1).factorial : ℕ) : ℚ) := by
  have hc : ∀ k < N, ((List.range N).map fun k => if k % 2 = 0 then ((k / 2 + 2 : ℕ) : ℚ) else
      (((k + 1) / 2 : ℕ) : ℚ)).getD k 0 = if k % 2 = 0 then ((k / 2 + 2 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) :=
    fun k hk => range_map_getD _ _ hk
  rw [← list_factorialSucc_sfractionMoments N, sfractionMoments]
  refine (jacobiMoments_eq_mom_range _ _ _ _ N (fun i hi => ?_) (fun i hi => ?_)).symm
  · rw [range_map_getD _ _ (by omega)]
    rcases i with _ | i
    · rw [ite_eq_left rfl, hc 0 (by omega)]
      norm_num
    · simp only [Nat.add_one_ne_zero, ↓reduceIte]
      rw [show 2 * (i + 1) - 1 = 2 * i + 1 by omega, show 2 * (i + 1) = 2 * i + 2 by omega,
        hc _ (by omega), hc _ (by omega), ite_eq_right (by omega), ite_eq_left (by omega)]
      exact_mod_cast (show (2 * i + 1 + 1) / 2 + ((2 * i + 2) / 2 + 2) = 2 * (i + 1) + 2 by omega)
  · rw [range_map_getD _ _ (by omega), hc _ (by omega), hc _ (by omega), ite_eq_left (by omega),
      ite_eq_right (by omega)]
    exact_mod_cast (show (2 * i / 2 + 2) * ((2 * i + 1 + 1) / 2) = (i + 1) * (i + 2) by
      rw [show 2 * i / 2 = i by omega, show (2 * i + 1 + 1) / 2 = i + 1 by omega]; ring)

/-- Euclid's word, letters
      mom (alphas a) (betas b) N = x's first N terms
      λ_0 = 1, λ_(i+1) = -1/(b_i λ_i), b_i ≠ 0, i + 1 < (N + 1)/2 => quotient i = λ_i (z - a_i), i < N/2 -/
theorem cf_of_mom_letters (a b lam x : ℕ → ℚ) (N : ℕ)
    (hmom : Address.mom ((List.range ((N + 1) / 2)).map a) ((List.range N).map b) N = (List.range N).map x)
    (h0 : lam 0 = 1) (hrec : ∀ i, i + 1 < (N + 1) / 2 → lam (i + 1) = -1 / (b i * lam i))
    (hb : ∀ i, i + 1 < (N + 1) / 2 → b i ≠ 0) :
    continuedFractionOf ((List.range N).map x) =
      (List.range (N / 2)).map fun i => [-(lam i * a i), lam i] := by
  have hrec' : ∀ i, i + 1 < ((List.range ((N + 1) / 2)).map a).length →
      lam (i + 1) = -1 / (((List.range N).map b).getD i 0 * lam i) := by
    intro i hi
    simp only [List.length_map, List.length_range] at hi
    rw [range_map_getD _ _ (by omega)]
    exact hrec i hi
  have hb' : ∀ i, i + 1 < ((List.range ((N + 1) / 2)).map a).length →
      ((List.range N).map b).getD i 0 ≠ 0 := by
    intro i hi
    simp only [List.length_map, List.length_range] at hi
    rw [range_map_getD _ _ (by omega)]
    exact hb i hi
  rw [← hmom, continuedFractionOf_mom_one _ _ lam h0 hrec' hb' N, List.length_map, List.length_range,
    show min ((N + 1) / 2) (N / 2) = N / 2 by omega]
  refine List.map_congr_left fun i hi => ?_
  rw [List.mem_range] at hi
  rw [range_map_getD _ _ (by omega)]

/-- signs s, magnitudes r
      s₁ s₀ = -1, r₁ r₀ B = 1 => s₁ r₁ (B (s₀ r₀)) = -1 -/
theorem sign_magnitude_rec (s1 s0 r1 r0 B : ℚ) (hs : s1 * s0 = -1) (hr : r1 * r0 * B = 1) :
    s1 * r1 * (B * (s0 * r0)) = -1 := by
  linear_combination (r1 * r0 * B) * hs - hr

/-- (-1)^(i + 1) (-1)^i = -1 -/
theorem neg_one_pow_succ_mul (i : ℕ) : (-1 : ℚ) ^ (i + 1) * (-1) ^ i = -1 := by
  rcases Nat.even_or_odd i with he | ho
  · rw [he.neg_one_pow, he.add_one.neg_one_pow]
    norm_num
  · rw [ho.neg_one_pow, ho.add_one.neg_one_pow]
    norm_num

/-- ((i!!)/((i + 1)!!))² ((i - 1)!!/i!!)² (i + 1)² = 1: (i + 1)!! = (i + 1)(i - 1)!! -/
theorem doubleFactorial_ratio_rec (i : ℕ) :
    ((((i + 1 - 1).doubleFactorial : ℕ) : ℚ) / (((i + 1).doubleFactorial : ℕ) : ℚ)) ^ 2 *
      ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2 *
        (((i + 1) ^ 2 : ℕ) : ℚ) = 1 := by
  rw [Nat.add_sub_cancel, Nat.doubleFactorial_add_one]
  have h1 : (((i - 1).doubleFactorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h2 : ((i.doubleFactorial : ℕ) : ℚ) ≠ 0 := by positivity
  push_cast
  field_simp

/-- n!
      λ_i = (-1)^i ((i - 1)!!/i!!)²
      λ_(i+1) = -1/((i + 1)² λ_i), every i -/
theorem lam_factorial_succ (i : ℕ) :
    (-1 : ℚ) ^ (i + 1) * ((((i + 1 - 1).doubleFactorial : ℕ) : ℚ) / (((i + 1).doubleFactorial : ℕ) : ℚ)) ^ 2 =
      -1 / ((((i + 1) ^ 2 : ℕ) : ℚ) *
        ((-1 : ℚ) ^ i * ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2)) := by
  have h1 : (((i - 1).doubleFactorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h2 : ((i.doubleFactorial : ℕ) : ℚ) ≠ 0 := by positivity
  refine eq_div_of_mul_eq (mul_ne_zero (by positivity)
    (mul_ne_zero (pow_ne_zero _ (by norm_num)) (by positivity))) ?_
  exact sign_magnitude_rec _ _ _ _ _ (neg_one_pow_succ_mul i) (doubleFactorial_ratio_rec i)

/-- n!
      Euclid's quotients, first N terms: λ_i (z - (2i + 1)), λ_i = (-1)^i ((i - 1)!!/i!!)², i < N/2
      every N -/
theorem cf_factorial_every (N : ℕ) :
    continuedFractionOf ((List.range N).map fun n => ((Nat.factorial n : ℕ) : ℚ)) =
      (List.range (N / 2)).map fun i =>
        [-((-1 : ℚ) ^ i * ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2 *
            ((2 * i + 1 : ℕ) : ℚ)),
          (-1 : ℚ) ^ i * ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2] :=
  cf_of_mom_letters (fun k => ((2 * k + 1 : ℕ) : ℚ)) (fun k => (((k + 1) ^ 2 : ℕ) : ℚ))
    (fun i => (-1 : ℚ) ^ i * ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2)
    _ N (mom_factorial_every N) (by norm_num) (fun i _ => lam_factorial_succ i) (fun i _ => by positivity)

/-- ν
      λ_i = (-1)^i (2i + 1) ((i - 1)!!/i!!)²
      λ_(i+1) = -1/(β_i λ_i), β_i = (i + 1)²/(4(i + 1)² - 1) -/
theorem lam_nu_succ (i : ℕ) :
    (-1 : ℚ) ^ (i + 1) * ((2 * (i + 1) + 1 : ℕ) : ℚ) *
        ((((i + 1 - 1).doubleFactorial : ℕ) : ℚ) / (((i + 1).doubleFactorial : ℕ) : ℚ)) ^ 2 =
      -1 / ((((i + 1) ^ 2 : ℕ) : ℚ) / ((4 * (i + 1) ^ 2 - 1 : ℕ) : ℚ) *
        ((-1 : ℚ) ^ i * ((2 * i + 1 : ℕ) : ℚ) *
          ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2)) := by
  have h1 : (((i - 1).doubleFactorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h2 : ((i.doubleFactorial : ℕ) : ℚ) ≠ 0 := by positivity
  have h4 : ((4 * (i + 1) ^ 2 - 1 : ℕ) : ℚ) = ((2 * i + 1 : ℕ) : ℚ) * ((2 * (i + 1) + 1 : ℕ) : ℚ) := by
    rw [Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr (by positivity))]
    push_cast
    ring
  have hr := doubleFactorial_ratio_rec i
  have h5 : ((2 * i + 1 : ℕ) : ℚ) ≠ 0 := by positivity
  have h6 : ((2 * (i + 1) + 1 : ℕ) : ℚ) ≠ 0 := by positivity
  refine eq_div_of_mul_eq (mul_ne_zero (div_ne_zero (by positivity) (by rw [h4]; positivity))
    (mul_ne_zero (mul_ne_zero (pow_ne_zero _ (by norm_num)) h5) (by positivity))) ?_
  rw [h4]
  have key := sign_magnitude_rec ((-1 : ℚ) ^ (i + 1)) ((-1 : ℚ) ^ i)
    (((2 * (i + 1) + 1 : ℕ) : ℚ) * ((((i + 1 - 1).doubleFactorial : ℕ) : ℚ) / (((i + 1).doubleFactorial : ℕ) : ℚ)) ^ 2)
    (((2 * i + 1 : ℕ) : ℚ) * ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2)
    ((((i + 1) ^ 2 : ℕ) : ℚ) / (((2 * i + 1 : ℕ) : ℚ) * ((2 * (i + 1) + 1 : ℕ) : ℚ)))
    (neg_one_pow_succ_mul i) (by
      rw [← hr]
      field_simp)
  linear_combination key

/-- ν
      Euclid's quotients, first N terms: λ_i (z - 1), λ_i = (-1)^i (2i + 1) ((i - 1)!!/i!!)², i < N/2
      every N -/
theorem cf_nu_every (N : ℕ) :
    continuedFractionOf ((List.range N).map fun n : ℕ => (2 : ℚ) ^ n / ((n : ℚ) + 1)) =
      (List.range (N / 2)).map fun i =>
        [-((-1 : ℚ) ^ i * ((2 * i + 1 : ℕ) : ℚ) *
            ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2 * 1),
          (-1 : ℚ) ^ i * ((2 * i + 1 : ℕ) : ℚ) *
            ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2] :=
  cf_of_mom_letters (fun _ => (1 : ℚ)) (fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ))
    (fun i => (-1 : ℚ) ^ i * ((2 * i + 1 : ℕ) : ℚ) *
      ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2)
    _ N (mom_nu_every N) (by norm_num) (fun i _ => lam_nu_succ i)
    (fun i _ => div_ne_zero (by positivity) (by
      rw [Nat.cast_ne_zero]
      have : 1 ≤ (i + 1) ^ 2 := Nat.one_le_iff_ne_zero.mpr (by positivity)
      omega))

/-- ν₀
      Euclid's quotients, first N terms: λ_i z, λ_i = (-1)^i (2i + 1) ((i - 1)!!/i!!)², i < N/2
      every N -/
theorem cf_nu0_every (N : ℕ) :
    continuedFractionOf ((List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1))) =
      (List.range (N / 2)).map fun i =>
        [-((-1 : ℚ) ^ i * ((2 * i + 1 : ℕ) : ℚ) *
            ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2 * 0),
          (-1 : ℚ) ^ i * ((2 * i + 1 : ℕ) : ℚ) *
            ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2] :=
  cf_of_mom_letters (fun _ => (0 : ℚ)) (fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ))
    (fun i => (-1 : ℚ) ^ i * ((2 * i + 1 : ℕ) : ℚ) *
      ((((i - 1).doubleFactorial : ℕ) : ℚ) / ((i.doubleFactorial : ℕ) : ℚ)) ^ 2)
    _ N (mom_nu0_every N) (by norm_num) (fun i _ => lam_nu_succ i)
    (fun i _ => div_ne_zero (by positivity) (by
      rw [Nat.cast_ne_zero]
      have : 1 ≤ (i + 1) ^ 2 := Nat.one_le_iff_ne_zero.mpr (by positivity)
      omega))

/-- (2n - 1)!!
      Euclid's quotients, first N terms: λ_i (z - (4i + 1)), λ = `leadingScalars` (betas (2k + 1)(2k + 2)), i < N/2
      every N -/
theorem cf_doubleFactorial_every (N : ℕ) :
    continuedFractionOf ((List.range N).map fun n => ((Nat.doubleFactorial (2 * n - 1) : ℕ) : ℚ)) =
      (List.range (N / 2)).map fun i =>
        [-((leadingScalars ((List.range N).map fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ)) N).getD i 0 *
            ((4 * i + 1 : ℕ) : ℚ)),
          (leadingScalars ((List.range N).map fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ)) N).getD i 0] := by
  have hL := fun i (hi : i < N) => leadingScalars_getD
    ((List.range N).map fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ))
    (fun i => Nat.rec (motive := fun _ => ℚ) 1 (fun j l => -1 /
      (((List.range N).map fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ)).getD j 0 * l)) i) rfl
    (fun j => rfl) N i hi
  rw [cf_of_mom_letters (fun k => ((4 * k + 1 : ℕ) : ℚ)) (fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ))
    (fun i => Nat.rec (motive := fun _ => ℚ) 1 (fun j l => -1 /
      (((List.range N).map fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ)).getD j 0 * l)) i)
    _ N (mom_doubleFactorial_every N) rfl
    (fun i hi => by
      show -1 / (((List.range N).map fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ)).getD i 0 * _) = _
      rw [range_map_getD _ _ (by omega)])
    (fun i _ => by positivity)]
  refine List.map_congr_left fun i hi => ?_
  rw [List.mem_range] at hi
  rw [hL i (by omega)]

/-- A000142, 40 terms
      partial quotients `q_A000142` -/
theorem cf_A000142 : cfQuotientsAre A000142 q_A000142 = true := by
  rw [cfQuotientsAre, window_A000142, cf_factorial_every]
  decide +kernel

/-- A001147, 40 terms
      partial quotients `q_A001147` -/
theorem cf_A001147 : cfQuotientsAre A001147 q_A001147 = true := by
  rw [cfQuotientsAre, window_A001147, cf_doubleFactorial_every]
  decide +kernel

/-- nu, 40 terms
      partial quotients `q_nu` -/
theorem cf_nu : cfQuotientsAre nu q_nu = true := by
  rw [cfQuotientsAre, window_nu, cf_nu_every]
  decide +kernel

/-- nu0, 40 terms
      partial quotients `q_nu0` -/
theorem cf_nu0 : cfQuotientsAre nu0 q_nu0 = true := by
  rw [cfQuotientsAre, window_nu0, cf_nu0_every]
  decide +kernel

/-! ### Letters, every length: S-fraction families' tails -/

section Letters
open PowerSeries

/-- Division's letters, S-fraction family
      H k = H (k + 1) - c k x H (k + 2), c k ≠ 0
      terms = H 1's coefficients => alphas c 0, c (2s - 1) + c (2s)
      betas c (2s) c (2s + 1) -/
theorem letters_of_sfraction_family (m : List ℚ) (c : ℕ → ℚ) (H : ℕ → ℚ⟦X⟧)
    (hH : ∀ k, constantCoeff (H k) = 1) (hH0 : H 0 = 1)
    (hrel : ∀ k, H k = H (k + 1) - PowerSeries.C (c k) * PowerSeries.X * H (k + 2)) (hc : ∀ k, c k ≠ 0)
    (hm : ∀ n < m.length, m.getD n 0 = coeff n (H 1)) :
    jacobiAlphas m =
        (List.range (m.length / 2)).map (fun s => if s = 0 then c 0 else c (2 * s - 1) + c (2 * s)) ∧
      jacobiBetas m = (List.range ((m.length - 1) / 2)).map (fun s => c (2 * s) * c (2 * s + 1)) := by
  have hS := sfraction_tails H c hH hrel
  have hF := contract (fun k => H (k + 1) * (H k)⁻¹) c hS
  have hS0 : ∀ k, constantCoeff (H (k + 1) * (H k)⁻¹) = 1 := fun k => by
    rw [map_mul, PowerSeries.constantCoeff_inv, hH, hH, inv_one, mul_one]
  obtain ⟨h1, h2⟩ := letters_of_all_tails m
    (fun s => if s = 0 then c 0 else c (2 * s - 1) + c (2 * s))
    (fun t => if t = 0 then 1 else c (2 * t - 2) * c (2 * t - 1))
    (fun s => if s = 0 then (fun k => H (k + 1) * (H k)⁻¹) 0 else
      (fun k => H (k + 1) * (H k)⁻¹) (2 * s - 1) * (fun k => H (k + 1) * (H k)⁻¹) (2 * s)) hF
    (fun s => by
      by_cases h : s = 0
      · rw [ite_eq_left h]; exact hS0 0
      · rw [ite_eq_right h, map_mul, hS0, hS0, mul_one])
    (fun s => by
      simp only [Nat.add_one_ne_zero, ↓reduceIte]
      exact mul_ne_zero (hc _) (hc _))
    (fun n hn => by
      simp only [↓reduceIte, zero_add]
      rw [hH0, powerSeries_inv_one, mul_one]
      exact hm n hn)
  refine ⟨h1, h2.trans (List.map_congr_left fun s _ => ?_)⟩
  simp only [Nat.add_one_ne_zero, ↓reduceIte]
  rw [show 2 * (s + 1) - 2 = 2 * s by omega, show 2 * (s + 1) - 1 = 2 * s + 1 by omega]

/-- Division's letters, alphas 0
      S-fraction family H, c
      terms m = H 1's coefficients, x -> x² => alphas 0, betas c s
      every |m| -/
theorem letters_of_sfraction_expand (m : List ℚ) (c : ℕ → ℚ) (H : ℕ → ℚ⟦X⟧)
    (hH : ∀ k, constantCoeff (H k) = 1) (hH0 : H 0 = 1)
    (hrel : ∀ k, H k = H (k + 1) - PowerSeries.C (c k) * PowerSeries.X * H (k + 2)) (hc : ∀ k, c k ≠ 0)
    (hm : ∀ n < m.length, m.getD n 0 = coeff n (PowerSeries.expand 2 two_ne_zero (H 1))) :
    jacobiAlphas m = (List.range (m.length / 2)).map (fun _ => (0 : ℚ)) ∧
      jacobiBetas m = (List.range ((m.length - 1) / 2)).map c := by
  have hS := sfraction_tails H c hH hrel
  obtain ⟨h1, h2⟩ := letters_of_all_tails m (fun _ => 0) (fun t => if t = 0 then 1 else c (t - 1))
    (fun s => PowerSeries.expand 2 two_ne_zero (H (s + 1) * (H s)⁻¹))
    (fun s => by
      have h := congrArg (PowerSeries.expand 2 two_ne_zero) (hS s)
      simp only [map_mul, map_sub, map_one, PowerSeries.expand_C, PowerSeries.expand_X] at h
      simp only [Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel, map_zero, zero_mul, sub_zero,
        map_mul]
      linear_combination h)
    (fun s => by
      rw [PowerSeries.constantCoeff_expand, map_mul, PowerSeries.constantCoeff_inv, hH, hH, inv_one,
        mul_one])
    (fun s => by
      simp only [Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
      exact hc s)
    (fun n hn => by rw [hm n hn, hH0, powerSeries_inv_one, mul_one])
  exact ⟨h1, h2.trans (List.map_congr_left fun s _ => by simp)⟩

/-- ν's S-fraction coefficient c_k (closed form) = Gauss family's coefficient, G(1, 0, 1), scale 2 -/
theorem cnu_eq_family (k : ℕ) :
    2 * (if k % 2 = 0 then
        (1 + ((k / 2 : ℕ) : ℚ)) * (1 - 0 + ((k / 2 : ℕ) : ℚ)) / ((1 + (k : ℚ)) * (1 + (k : ℚ) + 1))
      else (0 + (((k + 1) / 2 : ℕ) : ℚ)) * (1 - 1 + (((k + 1) / 2 : ℕ) : ℚ)) /
        ((1 + (k : ℚ)) * (1 + (k : ℚ) + 1))) =
      if k % 2 = 0 then ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else
        (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ) := by
  split_ifs with h
  · have e : ((k / 2 : ℕ) : ℚ) * 2 = (k : ℚ) := by
      exact_mod_cast Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero h)
    have hh : (0 : ℚ) ≤ ((k / 2 : ℕ) : ℚ) := Nat.cast_nonneg _
    push_cast
    rw [← e]
    have h1 : ((k / 2 : ℕ) : ℚ) * 2 + 1 ≠ 0 := by linarith
    have h2 : 1 + ((k / 2 : ℕ) : ℚ) * 2 ≠ 0 := by linarith
    have h3 : 1 + ((k / 2 : ℕ) : ℚ) * 2 + 1 ≠ 0 := by linarith
    field_simp
    ring
  · have e : (((k + 1) / 2 : ℕ) : ℚ) * 2 = (k : ℚ) + 1 := by
      exact_mod_cast Nat.div_mul_cancel (show 2 ∣ k + 1 by omega)
    have hg : (1 : ℚ) ≤ (((k + 1) / 2 : ℕ) : ℚ) := by
      exact_mod_cast (show 1 ≤ (k + 1) / 2 by omega)
    have ek : (k : ℚ) = (((k + 1) / 2 : ℕ) : ℚ) * 2 - 1 := by linarith
    push_cast
    rw [ek]
    have h1 : (((k + 1) / 2 : ℕ) : ℚ) * 2 - 1 + 2 ≠ 0 := by linarith
    have h2 : 1 + ((((k + 1) / 2 : ℕ) : ℚ) * 2 - 1) ≠ 0 := by linarith
    have h3 : 1 + ((((k + 1) / 2 : ℕ) : ℚ) * 2 - 1) + 1 ≠ 0 := by linarith
    field_simp
    ring

/-- ν's S-fraction coefficients, closed form
      contraction alphas 1 -/
theorem cnu_alpha (s : ℕ) :
    (if s = 0 then (if 0 % 2 = 0 then ((0 / 2 + 1 : ℕ) : ℚ) / ((0 + 1 : ℕ) : ℚ) else
        (((0 + 1) / 2 : ℕ) : ℚ) / ((0 + 2 : ℕ) : ℚ)) else
      (if (2 * s - 1) % 2 = 0 then (((2 * s - 1) / 2 + 1 : ℕ) : ℚ) / ((2 * s - 1 + 1 : ℕ) : ℚ) else
        (((2 * s - 1 + 1) / 2 : ℕ) : ℚ) / ((2 * s - 1 + 2 : ℕ) : ℚ)) +
      (if (2 * s) % 2 = 0 then ((2 * s / 2 + 1 : ℕ) : ℚ) / ((2 * s + 1 : ℕ) : ℚ) else
        (((2 * s + 1) / 2 : ℕ) : ℚ) / ((2 * s + 2 : ℕ) : ℚ))) = 1 := by
  rcases s with _ | i
  · norm_num
  · simp only [Nat.add_one_ne_zero, ↓reduceIte]
    rw [show 2 * (i + 1) - 1 = 2 * i + 1 by omega, ite_eq_right (by omega), ite_eq_left (by omega),
      show (2 * i + 1 + 1) / 2 = i + 1 by omega, show 2 * (i + 1) / 2 = i + 1 by omega]
    push_cast
    have h1 : (2 * (i : ℚ) + 1 + 2) ≠ 0 := by positivity
    field_simp
    ring

/-- ν's S-fraction coefficients, closed form
      contraction betas (s + 1)²/(4(s + 1)² - 1) -/
theorem cnu_beta (s : ℕ) :
    (if (2 * s) % 2 = 0 then ((2 * s / 2 + 1 : ℕ) : ℚ) / ((2 * s + 1 : ℕ) : ℚ) else
        (((2 * s + 1) / 2 : ℕ) : ℚ) / ((2 * s + 2 : ℕ) : ℚ)) *
      (if (2 * s + 1) % 2 = 0 then ((((2 * s + 1) / 2) + 1 : ℕ) : ℚ) / ((2 * s + 1 + 1 : ℕ) : ℚ) else
        (((2 * s + 1 + 1) / 2 : ℕ) : ℚ) / ((2 * s + 1 + 2 : ℕ) : ℚ)) =
      (((s + 1) ^ 2 : ℕ) : ℚ) / ((4 * (s + 1) ^ 2 - 1 : ℕ) : ℚ) := by
  rw [ite_eq_left (by omega), ite_eq_right (by omega), show 2 * s / 2 = s by omega,
    show (2 * s + 1 + 1) / 2 = s + 1 by omega, Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr (by positivity))]
  push_cast
  rw [div_mul_div_comm]
  congr 1 <;> ring

/-- ν's division letters, every N
      alphas 1, betas l²/(4l² - 1) (Gauss family G(1, 0, 1), scale 2) -/
theorem letters_nu_every (N : ℕ) :
    jacobiAlphas ((List.range N).map fun n : ℕ => (2 : ℚ) ^ n / ((n : ℚ) + 1)) =
      (List.range (N / 2)).map (fun _ => (1 : ℚ)) ∧
    jacobiBetas ((List.range N).map fun n : ℕ => (2 : ℚ) ^ n / ((n : ℚ) + 1)) =
      (List.range ((N - 1) / 2)).map (fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) := by
  obtain ⟨h1, h2⟩ := letters_of_sfraction_family ((List.range N).map fun n : ℕ => (2 : ℚ) ^ n / ((n : ℚ) + 1))
    (fun k => if k % 2 = 0 then ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else
      (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ))
    (fun k => PowerSeries.rescale 2 (PowerSeries.mk fun n =>
      (ascPochhammer ℚ n).eval (1 + ((k / 2 : ℕ) : ℚ)) *
        (ascPochhammer ℚ n).eval (0 + (((k + 1) / 2 : ℕ) : ℚ)) /
        ((ascPochhammer ℚ n).eval (1 + (k : ℚ)) * (n.factorial : ℚ))))
    (fun k => G_const _ _ _ _) (by simpa using G_zero 2 1 1)
    (fun k => (G_family 2 1 0 1 one_pos k).trans (by rw [cnu_eq_family k]))
    (fun k => by
      split_ifs with h
      · positivity
      · exact div_ne_zero (Nat.cast_ne_zero.mpr (by omega)) (by positivity))
    (fun m hm => by
      rw [List.length_map, List.length_range] at hm
      rw [range_map_getD _ _ hm]
      have hP2 : (ascPochhammer ℚ m).eval 2 = ((m + 1).factorial : ℚ) := by
        have h := factorial_mul_ascPochhammer ℚ 1 m
        simp only [Nat.factorial_one, Nat.cast_one, one_mul, one_add_one_eq_two] at h
        rw [h, add_comm 1 m]
      show _ = coeff m (PowerSeries.rescale 2 (PowerSeries.mk fun n =>
          (ascPochhammer ℚ n).eval (1 + ((1 / 2 : ℕ) : ℚ)) *
            (ascPochhammer ℚ n).eval (0 + (((1 + 1) / 2 : ℕ) : ℚ)) /
            ((ascPochhammer ℚ n).eval (1 + ((1 : ℕ) : ℚ)) * (n.factorial : ℚ))))
      have q1 : (1 : ℚ) + ((1 / 2 : ℕ) : ℚ) = 1 := by norm_num
      have q2 : (0 : ℚ) + (((1 + 1) / 2 : ℕ) : ℚ) = 1 := by norm_num
      have q3 : (1 : ℚ) + ((1 : ℕ) : ℚ) = 2 := by norm_num
      rw [PowerSeries.coeff_rescale, coeff_mk, q1, q2, q3, ascPochhammer_eval_one, hP2, Nat.factorial_succ]
      have hm' : ((Nat.factorial m : ℕ) : ℚ) ≠ 0 := by positivity
      push_cast
      field_simp)
  rw [List.length_map, List.length_range] at h1 h2
  exact ⟨h1.trans (List.map_congr_left fun s _ => cnu_alpha s),
    h2.trans (List.map_congr_left fun s _ => cnu_beta s)⟩

/-- ν₀'s division letters, every N
      alphas 0, betas l²/(4l² - 1) (Gauss family G(1/2, 0, 1/2), x -> x²) -/
theorem letters_nu0_every (N : ℕ) :
    jacobiAlphas ((List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1))) =
      (List.range (N / 2)).map (fun _ => (0 : ℚ)) ∧
    jacobiBetas ((List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1))) =
      (List.range ((N - 1) / 2)).map (fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) := by
  set H : ℕ → ℚ⟦X⟧ := fun k => PowerSeries.rescale 1 (PowerSeries.mk fun n =>
    (ascPochhammer ℚ n).eval (1 / 2 + ((k / 2 : ℕ) : ℚ)) *
      (ascPochhammer ℚ n).eval (0 + (((k + 1) / 2 : ℕ) : ℚ)) /
      ((ascPochhammer ℚ n).eval (1 / 2 + (k : ℚ)) * (n.factorial : ℚ))) with hHdef
  set c : ℕ → ℚ := fun k => 1 * (if k % 2 = 0 then
      (1 / 2 + ((k / 2 : ℕ) : ℚ)) * (1 / 2 - 0 + ((k / 2 : ℕ) : ℚ)) / ((1 / 2 + k) * (1 / 2 + k + 1))
    else (0 + (((k + 1) / 2 : ℕ) : ℚ)) * (1 / 2 - 1 / 2 + (((k + 1) / 2 : ℕ) : ℚ)) /
      ((1 / 2 + k) * (1 / 2 + k + 1))) with hcdef
  have hcv : ∀ s, c s = (((s + 1) ^ 2 : ℕ) : ℚ) / ((4 * (s + 1) ^ 2 - 1 : ℕ) : ℚ) := by
    intro s
    have hsub : ((4 * (s + 1) ^ 2 - 1 : ℕ) : ℚ) = 4 * ((s : ℚ) + 1) ^ 2 - 1 := by
      rw [Nat.cast_sub (Nat.one_le_iff_ne_zero.mpr (by positivity))]; push_cast; ring
    rw [hsub]
    obtain ⟨j, rfl | rfl⟩ := Nat.even_or_odd' s
    · simp only [hcdef, show 2 * j % 2 = 0 by omega, ↓reduceIte, show 2 * j / 2 = j by omega]
      push_cast
      have hj : (0 : ℚ) ≤ j := Nat.cast_nonneg j
      have h1 : 1 / 2 + 2 * (j : ℚ) ≠ 0 := by linarith
      have h2 : 1 / 2 + 2 * (j : ℚ) + 1 ≠ 0 := by linarith
      have h3 : 4 * (2 * (j : ℚ) + 1) ^ 2 - 1 ≠ 0 := by nlinarith
      rw [eq_div_iff h3]
      field_simp
      ring
    · simp only [hcdef, show (2 * j + 1) % 2 = 1 by omega, one_ne_zero, ↓reduceIte,
        show (2 * j + 1 + 1) / 2 = j + 1 by omega]
      push_cast
      have hj : (0 : ℚ) ≤ j := Nat.cast_nonneg j
      have h1 : 1 / 2 + (2 * (j : ℚ) + 1) ≠ 0 := by linarith
      have h2 : 1 / 2 + (2 * (j : ℚ) + 1) + 1 ≠ 0 := by linarith
      have h3 : 4 * (2 * (j : ℚ) + 1 + 1) ^ 2 - 1 ≠ 0 := by nlinarith
      rw [eq_div_iff h3]
      field_simp
      ring
  have hcoef : ∀ j, coeff j (H 1) = 1 / (2 * (j : ℚ) + 1) := by
    intro j
    rw [hHdef]
    simp only [show (1 : ℕ) / 2 = 0 from rfl, show (1 + 1) / 2 = 1 from rfl, Nat.cast_zero,
      Nat.cast_one, add_zero, zero_add]
    rw [PowerSeries.coeff_rescale, one_pow, one_mul, coeff_mk, ascPochhammer_eval_one]
    have hs := poch_shift j (1 / 2)
    have hP : 0 < (ascPochhammer ℚ j).eval (1 / 2 : ℚ) := ascPochhammer_pos j _ (by norm_num)
    have hj : (0 : ℚ) ≤ j := Nat.cast_nonneg j
    have hf : ((j.factorial : ℕ) : ℚ) ≠ 0 := by positivity
    have hP3 : (ascPochhammer ℚ j).eval (1 / 2 + 1 : ℚ) ≠ 0 := by
      have := ascPochhammer_pos j (1 / 2 + 1 : ℚ) (by norm_num); exact ne_of_gt this
    rw [div_eq_div_iff (mul_ne_zero hP3 hf) (by linarith)]
    linear_combination (2 * ((j.factorial : ℕ) : ℚ)) * hs
  obtain ⟨h1, h2⟩ := letters_of_sfraction_expand
    ((List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1))) c H
    (fun k => G_const _ _ _ _) (by rw [hHdef]; simpa using G_zero 1 (1 / 2) (1 / 2))
    (fun k => G_family 1 (1 / 2) 0 (1 / 2) (by norm_num) k)
    (fun k => by
      rw [hcv k]
      exact div_ne_zero (by positivity) (by
        rw [Nat.cast_ne_zero]
        have : 1 ≤ (k + 1) ^ 2 := Nat.one_le_iff_ne_zero.mpr (by positivity)
        omega))
    (fun m hm => by
      rw [List.length_map, List.length_range] at hm
      rw [range_map_getD _ _ hm, PowerSeries.coeff_expand]
      by_cases h : m % 2 = 0
      · rw [ite_eq_left (Nat.dvd_of_mod_eq_zero h), hcoef]
        have e : ((m / 2 : ℕ) : ℚ) * 2 = (m : ℚ) := by
          exact_mod_cast Nat.div_mul_cancel (Nat.dvd_of_mod_eq_zero h)
        have hp : (-1 : ℚ) ^ m = 1 := Even.neg_one_pow (Nat.even_iff.mpr h)
        rw [hp, ← e]
        have hm0 : (0 : ℚ) ≤ ((m / 2 : ℕ) : ℚ) := Nat.cast_nonneg _
        field_simp
        ring
      · rw [ite_eq_right (fun h' => h (Nat.mod_eq_zero_of_dvd h'))]
        have hp : (-1 : ℚ) ^ m = -1 := Odd.neg_one_pow (Nat.odd_iff.mpr (by omega))
        rw [hp]
        simp)
  rw [List.length_map, List.length_range] at h1 h2
  exact ⟨h1, h2.trans (List.map_congr_left fun s _ => hcv s)⟩

end Letters

/-! ### Contraction undone; steps 29, 31, every length -/

/-- Contraction undone, first B steps
      al_0 = c 0, be_k = c (2k) c (2k + 1), al_(k+1) = c (2k + 1) + c (2k + 2), c (2k) ≠ 0, k < B => c 0, ..., c (2B) -/
theorem sfractionUncontract_prefix (al be : List ℚ) (c : ℕ → ℚ) (B : ℕ) (h0 : al.getD 0 0 = c 0)
    (hbe : ∀ k < B, be.getD k 0 = c (2 * k) * c (2 * k + 1))
    (hal : ∀ k < B, al.getD (k + 1) 0 = c (2 * k + 1) + c (2 * k + 2))
    (hc : ∀ k < B, c (2 * k) ≠ 0) :
    (List.range B).foldl (fun c' k => c' ++ [be.getD k 0 / c'.getD (2 * k) 0,
      al.getD (k + 1) 0 - be.getD k 0 / c'.getD (2 * k) 0]) [al.getD 0 0] =
      (List.range (2 * B + 1)).map c := by
  induction B with
  | zero => rw [List.range_zero, List.foldl_nil, h0]; rfl
  | succ B ih =>
    rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil,
      ih (fun k hk => hbe k (by omega)) (fun k hk => hal k (by omega)) (fun k hk => hc k (by omega)),
      range_map_getD _ _ (by omega), hbe B (by omega), hal B (by omega),
      mul_div_cancel_left₀ _ (hc B (by omega)), add_sub_cancel_left,
      show 2 * (B + 1) + 1 = 2 * B + 1 + 1 + 1 by ring, List.range_succ (n := 2 * B + 1 + 1),
      List.range_succ (n := 2 * B + 1)]
    simp only [List.map_append, List.map_cons, List.map_nil, List.append_assoc, List.singleton_append]

/-- ν's S-fraction coefficients read back, every 2L terms (L ≥ 1): c_0 .. c_(2L - 2) closed form -/
theorem sfractionCoefficients_nu_every (L : ℕ) (hL : 1 ≤ L) :
    sfractionCoefficients ((List.range (2 * L)).map fun n : ℕ => (2 : ℚ) ^ n / ((n : ℚ) + 1)) =
      (List.range (2 * L - 1)).map fun k => if k % 2 = 0 then ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else
        (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ) := by
  have sfractionUncontract_eq (al be : List ℚ) (c : ℕ → ℚ) (h0 : al.getD 0 0 = c 0)
      (hbe : ∀ k < be.length, be.getD k 0 = c (2 * k) * c (2 * k + 1))
      (hal : ∀ k < be.length, al.getD (k + 1) 0 = c (2 * k + 1) + c (2 * k + 2))
      (hc : ∀ k < be.length, c (2 * k) ≠ 0) : sfractionUncontract al be = (List.range (2 * be.length + 1)).map c :=
    sfractionUncontract_prefix al be c be.length h0 hbe hal hc
  obtain ⟨h1, h2⟩ := letters_nu_every (2 * L)
  rw [sfractionCoefficients, List.length_map, List.length_range, h1, h2, show 2 * L / 2 = L by omega,
    show (2 * L - 1) / 2 = L - 1 by omega,
    sfractionUncontract_eq _ _ (fun k => if k % 2 = 0 then ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else
        (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ))
      (by rw [range_map_getD _ _ (by omega)]; norm_num)
      (fun k hk => by
        simp only [List.length_map, List.length_range] at hk
        rw [range_map_getD _ _ hk, ← cnu_beta k])
      (fun k hk => by
        simp only [List.length_map, List.length_range] at hk
        rw [range_map_getD _ _ (by omega)]
        have h := cnu_alpha (k + 1)
        simp only [Nat.add_one_ne_zero, ↓reduceIte] at h
        rw [show 2 * (k + 1) - 1 = 2 * k + 1 by omega, show 2 * (k + 1) = 2 * k + 2 by omega] at h
        exact h.symm)
      (fun k _ => by
        rw [ite_eq_left (by omega)]
        positivity),
    List.length_map, List.length_range, show 2 * (L - 1) + 1 = 2 * L - 1 by omega]
  exact List.take_of_length_le (by simp)

/-- ν
      S-fraction, first 2L - 1 coefficients (closed form) -> ν, first 2L terms
      every L ≥ 1 -/
theorem sfractionMoments_nu_every (L : ℕ) (hL : 1 ≤ L) :
    sfractionMoments ((List.range (2 * L - 1)).map fun k => if k % 2 = 0 then
        ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)) (2 * L) =
      (List.range (2 * L)).map fun n : ℕ => (2 : ℚ) ^ n / ((n : ℚ) + 1) := by
  have hX : ∀ j < 2 * L - 1, ((List.range (2 * L - 1)).map fun k => if k % 2 = 0 then
      ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)).getD j 0 =
      if j % 2 = 0 then ((j / 2 + 1 : ℕ) : ℚ) / ((j + 1 : ℕ) : ℚ) else
        (((j + 1) / 2 : ℕ) : ℚ) / ((j + 2 : ℕ) : ℚ) := fun j hj => range_map_getD _ _ hj
  show jacobiMoments _ _ (2 * L) = _
  rw [jacobiMoments_eq_mom_range _ _ (fun _ => (1 : ℚ))
    (fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) (2 * L)
    (fun i hi => by
      rw [show (2 * L + 1) / 2 = L by omega] at hi
      rw [range_map_getD _ _ (show i < 2 * L by omega), hX 0 (by omega), hX (2 * i - 1) (by omega),
        hX (2 * i) (by omega)]
      exact cnu_alpha i)
    (fun i hi => by
      rw [show (2 * L + 1) / 2 = L by omega] at hi
      rw [range_map_getD _ _ (show i < 2 * L by omega), hX (2 * i) (by omega), hX (2 * i + 1) (by omega)]
      exact cnu_beta i)]
  exact mom_nu_every (2 * L)

/-- Step 29
      unit's nu, division's S-fraction coefficients = c_nu, 39
      S-fraction -> unit's nu, 40 terms -/
theorem fromUnit_step29_sfractionMoments :
    sfractionCoefficients nu = c_nu.take 39 /\
    sfractionMoments (sfractionCoefficients nu) 40 = nu := by
  rw [window_nu, window_c_nu,
    show (40 : ℕ) = 2 * 20 from rfl, sfractionCoefficients_nu_every 20 (by norm_num), ← List.map_take,
    List.take_range, show min 39 (2 * 20) = 2 * 20 - 1 from rfl]
  exact ⟨rfl, sfractionMoments_nu_every 20 (by norm_num)⟩

/-- Step 31, letters part, every N
      ν₀'s division letters (alphas 0, betas l²/(4l² - 1))
      J-fraction, letters read -> ν₀, first N terms -/
theorem fromUnit_step31_letters_every (N : ℕ) :
    jacobiAlphas ((List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1))) =
      (List.range (N / 2)).map (fun _ => (0 : ℚ)) ∧
    jacobiBetas ((List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1))) =
      (List.range ((N - 1) / 2)).map (fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) ∧
    jacobiMoments (jacobiAlphas ((List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1))))
      (jacobiBetas ((List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1)))) N =
      (List.range N).map fun n : ℕ => (1 + (-1 : ℚ) ^ n) / (2 * ((n : ℚ) + 1)) := by
  obtain ⟨h1, h2⟩ := letters_nu0_every N
  refine ⟨h1, h2, ?_⟩
  rw [h1, h2, jacobiMoments_eq_mom_range _ _ (fun _ => (0 : ℚ))
    (fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) N
    (fun i hi => by
      rcases Nat.lt_or_ge i (N / 2) with h | h
      · rw [range_map_getD _ _ h]
      · rw [List.getD_eq_default _ _ (by simp; omega)])
    (fun i hi => range_map_getD _ _ (by omega))]
  exact mom_nu0_every N

/-- Step 31, unit's ν₀, 40 terms, letters part
      alphas = zeros, 20
      betas = beta_nu0, 19
      J-fraction -> ν₀ (every N: `fromUnit_step31_letters_every`) -/
theorem fromUnit_step31_letters :
    jacobiAlphas nu0 = zeros.take 20 ∧ jacobiBetas nu0 = beta_nu0.take 19 ∧
      jacobiMoments (jacobiAlphas nu0) (jacobiBetas nu0) 40 = nu0 := by
  rw [window_nu0, window_zeros, window_beta_nu0,
    ← List.map_take, List.take_range, ← List.map_take, List.take_range]
  exact fromUnit_step31_letters_every 40

/-! ## B. Folds, every length -/

/-- Binomial transform, geometric
      B(mom [r] [] K) = mom [r + 1] [] K
      Σ_(k ≤ n) C(n, k) r^k = (r + 1)^n
      every r, K -/
theorem binomialTransform_geometric_every (r : ℚ) (K : ℕ) :
    binomialTransform (Address.mom [r] [] K) = Address.mom [r + 1] [] K := by
  rw [binomialTransform_mom]
  rfl

/-- fold ॐ.2,-1,0 -> ॐ.2,-1,0.2×3,-3,-1/3,-1/9,1/3, every K: n(n + 1), n = 1 .. K: 2 × mom
      (n + 1)(n + 2) -/
theorem fold_eb21caafef7b1b76_every (K : ℕ) :
    ((List.range K).map fun n => ((n + 1 : ℕ) : ℚ)).map (fun n => n * (n + 1)) =
      (Address.mom [3, -1/3, 1/3] [-3, -1/9] K).map fun m => 2 * m := by
  rw [Address.mom_A000217_1_every, List.map_map, List.map_map]
  refine List.map_congr_left fun n _ => ?_
  simp only [Function.comp_apply]
  rw [Address.cast_choose_add_two]
  push_cast
  ring

/-- ordered pairs (i, j), i ≠ j, i, j < N: N(N - 1)
      every N -/
theorem offDiag_pairs_length (N : ℕ) :
    (((List.range N).flatMap fun i => (List.range N).map fun j => (i, j)).filter
      fun ij => ij.1 != ij.2).length = N * (N - 1) := by
  rw [List.filter_flatMap, List.length_flatMap]
  have h : ∀ i ∈ List.range N, (((List.range N).map fun j => (i, j)).filter
      fun ij => ij.1 != ij.2).length = N - 1 := by
    intro i hi
    rw [List.filter_map, List.length_map]
    have e : List.filter ((fun ij : ℕ × ℕ => ij.1 != ij.2) ∘ fun j => (i, j)) (List.range N) =
        (List.range N).erase i := by
      rw [List.nodup_range.erase_eq_filter]
      congr 1
      funext j
      simp only [Function.comp_apply]
      exact bne_comm
    rw [e, List.length_erase_of_mem hi, List.length_range]
  rw [List.map_congr_left h, List.map_const', List.length_range, List.sum_const_nat]

section Substitute
open PowerSeries

/-- zipWith (+), n < both lengths: entry n = entries' sum -/
theorem zipWith_add_getD (l₁ l₂ : List ℚ) (n : ℕ) (h₁ : n < l₁.length) (h₂ : n < l₂.length) :
    (List.zipWith (· + ·) l₁ l₂).getD n 0 = l₁.getD n 0 + l₂.getD n 0 := by
  rw [List.getD_eq_getElem _ _ (by rw [List.length_zipWith]; omega), List.getElem_zipWith,
    List.getD_eq_getElem _ _ h₁, List.getD_eq_getElem _ _ h₂]

/-- `Fold.mulTo` K: first K coefficients, product
      every list pair, every K -/
theorem mulTo_eq (K : ℕ) (a b : List ℚ) :
    Fold.mulTo K a b = (List.range K).map fun n => coeff n (toPS a * toPS b) := by
  have pad_length (l : List ℚ) : ((l ++ List.replicate K 0).take K).length = K := by simp
  have pad_getD (l : List ℚ) (n : ℕ) (hn : n < K) : ((l ++ List.replicate K 0).take K).getD n 0 = l.getD n 0 := by
    rw [take_getD _ hn]
    rcases Nat.lt_or_ge n l.length with h | h
    · rw [List.getD_append _ _ _ _ h]
    · rw [List.getD_append_right _ _ _ _ h, List.getD_eq_default l _ h]
      simp
  have key : ∀ l : List ℚ, l.foldr (fun c acc => List.zipWith (· + ·)
      (((b.map fun x => c * x) ++ List.replicate K 0).take K) (((0 :: acc) ++ List.replicate K 0).take K))
      (List.replicate K 0) = (List.range K).map fun n => coeff n (toPS l * toPS b) := by
    intro l
    induction l with
    | nil =>
      rw [List.foldr_nil]
      apply SunyaAxiom.Series.eq_of_getD _ _ (by simp)
      intro n hn
      rw [List.length_replicate] at hn
      rw [List.getD_replicate _ hn, range_map_getD _ _ hn, toPS, toPoly_nil]
      simp
    | cons c l ih =>
      rw [List.foldr_cons, ih]
      apply SunyaAxiom.Series.eq_of_getD _ _ (by simp [List.length_zipWith]; omega)
      intro n hn
      simp only [List.length_zipWith, pad_length, min_self] at hn
      rw [zipWith_add_getD _ _ n (by rw [pad_length]; exact hn) (by rw [pad_length]; exact hn),
        pad_getD _ _ hn, pad_getD _ _ hn, getD_map_const_mul, range_map_getD _ _ hn]
      have hc : toPS (c :: l) = PowerSeries.C c + PowerSeries.X * toPS l := by
        simp [toPS, toPoly_cons]
      rw [hc, add_mul, map_add, PowerSeries.coeff_C_mul, ← toPS_coeff, mul_assoc]
      rcases n with _ | m
      · simp
      · rw [PowerSeries.coeff_succ_X_mul, List.getD_cons_succ, range_map_getD _ _ (by omega)]
  show (a.take K).foldr (fun (c : ℚ) (acc : List ℚ) => List.zipWith (· + ·)
      (((b.map fun x => c * x) ++ List.replicate K 0).take K) (((0 :: acc) ++ List.replicate K 0).take K))
      (List.replicate K (0 : ℚ)) = _
  rw [key]
  refine List.map_congr_left fun n hn => ?_
  rw [List.mem_range] at hn
  rw [mul_comm (toPS (a.take K)), mul_comm (toPS a)]
  exact ps_mul_congr _ _ _ K (fun m hm => by rw [toPS_coeff, toPS_coeff, take_getD _ hm]) n hn

/-- `Fold.substitute` K b g = first K coefficients, Horner b_0 + g (b_1 + g (...))
      every b, g, K -/
theorem substitute_eq (K : ℕ) (b g : List ℚ) :
    Fold.substitute K b g =
      (List.range K).map fun n => coeff n (b.foldr (fun c acc => PowerSeries.C c + toPS g * acc) 0) := by
  induction b with
  | nil =>
    show List.replicate K 0 = _
    apply SunyaAxiom.Series.eq_of_getD _ _ (by simp)
    intro n hn
    rw [List.length_replicate] at hn
    rw [List.getD_replicate _ hn, range_map_getD _ _ hn, List.foldr_nil, map_zero]
  | cons c b ih =>
    show List.zipWith (· + ·) (c :: List.replicate (K - 1) 0) (Fold.mulTo K g (Fold.substitute K b g)) = _
    rw [ih, mulTo_eq, List.foldr_cons]
    rcases Nat.eq_zero_or_pos K with rfl | hK
    · simp
    apply SunyaAxiom.Series.eq_of_getD _ _ (by simp [List.length_zipWith]; omega)
    intro n hn
    simp only [List.length_zipWith, List.length_cons, List.length_replicate, List.length_map,
      List.length_range] at hn
    rw [zipWith_add_getD _ _ n (by simp; omega) (by simp; omega), range_map_getD _ _ (by omega),
      range_map_getD _ _ (by omega), map_add, PowerSeries.coeff_C,
      ps_mul_congr (toPS g) _ (b.foldr (fun c acc => PowerSeries.C c + toPS g * acc) 0) K
        (fun m hm => by rw [toPS_coeff, range_map_getD _ _ hm]) n (by omega)]
    congr 1
    rcases n with _ | m
    · simp
    · rw [List.getD_cons_succ, List.getD_replicate _ (by omega)]
      simp

/-- Horner, K ones
      Σ_(i < K) G^i -/
theorem horner_ones_sum (K : ℕ) (G : ℚ⟦X⟧) :
    (List.replicate K (1 : ℚ)).foldr (fun c acc => PowerSeries.C c + G * acc) 0 =
      ∑ i ∈ Finset.range K, G ^ i := by
  induction K with
  | zero => simp
  | succ K ih =>
    rw [List.replicate_succ, List.foldr_cons, ih, Finset.sum_range_succ', Finset.mul_sum, map_one, pow_zero]
    rw [add_comm]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    ring

/-- Horner, K ones, g_0 = 0: coefficients n < K = (1 - g)⁻¹'s -/
theorem horner_ones_coeff (K : ℕ) (g : List ℚ) (hg : g.headD 0 = 0) (n : ℕ) (hn : n < K) :
    coeff n ((List.replicate K (1 : ℚ)).foldr (fun c acc => PowerSeries.C c + toPS g * acc) 0) =
      coeff n ((1 - toPS g)⁻¹) := by
  have hc : constantCoeff (1 - toPS g) ≠ 0 := by
    rw [map_sub, map_one, toPS_constantCoeff, hg, sub_zero]
    exact one_ne_zero
  obtain ⟨h, hh⟩ : PowerSeries.X ∣ toPS g := by
    rw [PowerSeries.X_dvd_iff, toPS_constantCoeff, hg]
  have hgeo := mul_neg_geom_sum (toPS g) K
  have hsum : (∑ i ∈ Finset.range K, toPS g ^ i) =
      (1 - toPS g)⁻¹ - PowerSeries.X ^ K * ((1 - toPS g)⁻¹ * h ^ K) := by
    have hinv := PowerSeries.inv_mul_cancel (1 - toPS g) hc
    rw [hh] at hgeo hinv ⊢
    linear_combination (1 - PowerSeries.X * h)⁻¹ * hgeo -
      (∑ i ∈ Finset.range K, (PowerSeries.X * h) ^ i) * hinv +
      ((1 - PowerSeries.X * h)⁻¹ * PowerSeries.X ^ K * h ^ K) * hinv -
      ((1 - PowerSeries.X * h)⁻¹ * PowerSeries.X ^ K * h ^ K) * hinv
  rw [horner_ones_sum, hsum, map_sub, PowerSeries.coeff_X_pow_mul', ite_eq_right (by omega), sub_zero]

/-- fold ॐ.1 -> ॐ.1.1,1,1,-1,-1: B(x + x² + x³), B = 1/(1 - x): first K terms = mom [1, 1, -1] [1, -1] K (tribonacci)
      every K -/
theorem fold_aa13aec242d35009_every (K : ℕ) :
    Fold.substitute K (List.replicate K 1) [0, 1, 1, 1] = Address.mom [1, 1, -1] [1, -1] K := by
  have jacobiSeries_trib : jacobiSeries [1, 1, -1] [1, -1] 0 = (1 - toPS [0, 1, 1, 1])⁻¹ := by
    have h0 := jacobiSeries_cons_mul 1 [1, -1] [1, -1] 0
    have h1 := jacobiSeries_cons_mul 1 [-1] [-1] 0
    have h2 := jacobiSeries_cons_mul (-1) [] [] 0
    simp only [List.headD_cons, List.tail_cons, List.headD_nil, List.tail_nil, jacobiSeries_nil, map_one,
      map_neg, map_zero, zero_mul, mul_zero, sub_zero, one_mul] at h0 h1 h2
    have hJ1 : jacobiSeries [1, -1] [-1] 0 = 1 + PowerSeries.X := by
      linear_combination (1 + PowerSeries.X) * h1 -
        jacobiSeries [1, -1] [-1] 0 * PowerSeries.X ^ 2 * h2
    have hg : toPS [0, 1, 1, 1] = PowerSeries.X + PowerSeries.X ^ 2 + PowerSeries.X ^ 3 := by
      simp only [toPS, toPoly_cons, toPoly_nil, map_zero, map_one]
      push_cast
      ring
    rw [PowerSeries.eq_inv_iff_mul_eq_one (by rw [hg]; simp), hg]
    rw [hJ1] at h0
    linear_combination h0
  rw [substitute_eq, mom_eq_range_coeff]
  refine List.map_congr_left fun n hn => ?_
  rw [List.mem_range] at hn
  rw [horner_ones_coeff K _ rfl n hn, jacobiSeries_trib]

/-- fold ॐ.1 -> ॐ.1.1,1,0: B(x + x²), B = 1/(1 - x): first K terms = mom [1, 0] [1] K (F(n + 1))
      every K -/
theorem fold_9d37ec85ac758fb4_every (K : ℕ) :
    Fold.substitute K (List.replicate K 1) [0, 1, 1] = Address.mom [1, 0] [1] K := by
  have jacobiSeries_fib : jacobiSeries [1, 0] [1] 0 = (1 - toPS [0, 1, 1])⁻¹ := by
    have h0 := jacobiSeries_cons_mul 1 [0] [1] 0
    have h1 := jacobiSeries_cons_mul 0 [] [] 0
    simp only [List.headD_cons, List.tail_cons, List.headD_nil, List.tail_nil, jacobiSeries_nil, map_one,
      map_zero, zero_mul, mul_zero, sub_zero, one_mul, mul_one] at h0 h1
    have hg : toPS [0, 1, 1] = PowerSeries.X + PowerSeries.X ^ 2 := by
      simp only [toPS, toPoly_cons, toPoly_nil, map_zero, map_one]
      push_cast
      ring
    rw [PowerSeries.eq_inv_iff_mul_eq_one (by rw [hg]; simp), hg]
    rw [h1] at h0
    linear_combination h0
  rw [substitute_eq, mom_eq_range_coeff]
  refine List.map_congr_left fun n hn => ?_
  rw [List.mem_range] at hn
  rw [horner_ones_coeff K _ rfl n hn, jacobiSeries_fib]

end Substitute

/-- fold ॐ.2.1,1/3,1,4/15,… -> ….-2,-4,2: log derivative, 1 - 2x: entry n = -2 (n + 1) ν_n = -2^(n + 1)
      every K -/
theorem fold_ec69d38dbc85d346_every (K : ℕ) :
    logDerivative (Address.mom [-2, 2] [-4] K) =
      (List.range (K - 1)).map fun n : ℕ => -2 * ((n + 1 : ℕ) : ℚ) * ((2 : ℚ) ^ n / ((n : ℚ) + 1)) := by
  rw [Address.mom_lapse_every]
  have hpl : ((List.range K).map fun n => if n = 0 then (1 : ℚ) else if n = 1 then -2 else 0).length = K := by
    simp
  have hpv : ∀ m < K, ((List.range K).map fun n => if n = 0 then (1 : ℚ) else if n = 1 then -2 else 0).getD m 0 =
      if m = 0 then 1 else if m = 1 then -2 else 0 := fun m hm => range_map_getD _ _ hm
  have key : ∀ n, n + 1 < K → (logDerivative ((List.range K).map fun n =>
      if n = 0 then (1 : ℚ) else if n = 1 then -2 else 0)).getD n 0 = -(2 : ℚ) ^ (n + 1) := by
    intro n
    induction n with
    | zero =>
      intro h
      rw [logDerivative_getD _ 0 (by rw [hpl]; exact h), hpv 1 h]
      norm_num
    | succ m ih =>
      intro h
      rw [logDerivative_getD _ (m + 1) (by rw [hpl]; exact h), hpv (m + 1 + 1) h, Finset.sum_range_succ,
        Finset.sum_eq_zero (fun j hj => by
          rw [Finset.mem_range] at hj
          rw [hpv (m + 1 - j) (by omega), ite_eq_right (by omega), ite_eq_right (by omega), mul_zero]),
        show m + 1 - m = 1 by omega, hpv 1 (by omega), ih (by omega)]
      norm_num
      ring
  apply SunyaAxiom.Series.eq_of_getD _ _
  · rw [logDerivative_length]; simp
  · intro n hn
    rw [logDerivative_length, hpl] at hn
    rw [key n (by omega), range_map_getD _ _ (by omega)]
    have : ((n : ℚ) + 1) ≠ 0 := by positivity
    push_cast
    field_simp
    ring

/-! ## C. Polynomial model, coefficients ∈ ℚ[t]: evaluation bridge -/

/-- new
      coefficients ∈ ℚ[t], t = τ: list, ℚ[t] entries -> list, ℚ entries (`3_0_Foldcyclopedia.lean`:199, `SeriesT`) -/
noncomputable def SeriesT.evalAt (τ : ℚ) (P : List (List ℚ)) : List ℚ := P.map fun p => (toPoly p).eval τ

/-- evaluation
      entry i = polynomial entry i, t = τ
      every i -/
theorem evalAt_getD (τ : ℚ) (P : List (List ℚ)) (i : ℕ) :
    (SeriesT.evalAt τ P).getD i 0 = (toPoly (P.getD i [])).eval τ := by
  unfold SeriesT.evalAt
  rcases Nat.lt_or_ge i P.length with h | h
  · rw [List.getD_eq_getElem _ _ (by simpa using h), List.getElem_map, List.getD_eq_getElem _ _ h]
  · rw [List.getD_eq_default _ _ (by simpa using h), List.getD_eq_default _ _ h, toPoly_nil,
      Polynomial.eval_zero]

/-- evaluation
      length kept -/
theorem evalAt_length (τ : ℚ) (P : List (List ℚ)) :
    (SeriesT.evalAt τ P).length = P.length :=
  List.length_map _

/-- evaluation, sum
      ℚ[t] sum -> ℚ sum -/
theorem evalAt_add (τ : ℚ) (P Q : List (List ℚ)) :
    SeriesT.evalAt τ (SeriesT.add P Q) = add (SeriesT.evalAt τ P) (SeriesT.evalAt τ Q) := by
  induction P generalizing Q with
  | nil => cases Q <;> rfl
  | cons a P ih =>
    cases Q with
    | nil => rfl
    | cons b Q =>
      show (toPoly (add a b)).eval τ :: SeriesT.evalAt τ (SeriesT.add P Q) =
        ((toPoly a).eval τ + (toPoly b).eval τ) :: add (SeriesT.evalAt τ P) (SeriesT.evalAt τ Q)
      rw [toPoly_add, Polynomial.eval_add, ih]

/-- evaluation, entries negated -/
theorem evalAt_neg_map (τ : ℚ) (Q : List (List ℚ)) :
    SeriesT.evalAt τ (Q.map fun c => c.map fun x => -x) = (SeriesT.evalAt τ Q).map fun x => -x := by
  unfold SeriesT.evalAt
  rw [List.map_map, List.map_map]
  refine List.map_congr_left fun c _ => ?_
  simp only [Function.comp_apply]
  rw [toPoly_map_neg, Polynomial.eval_neg]

/-- evaluation, difference -/
theorem evalAt_sub (τ : ℚ) (P Q : List (List ℚ)) :
    SeriesT.evalAt τ (SeriesT.sub P Q) = sub (SeriesT.evalAt τ P) (SeriesT.evalAt τ Q) := by
  induction P generalizing Q with
  | nil =>
    cases Q with
    | nil => rfl
    | cons b Q => exact evalAt_neg_map τ (b :: Q)
  | cons a P ih =>
    cases Q with
    | nil => rfl
    | cons b Q =>
      show (toPoly (sub a b)).eval τ :: SeriesT.evalAt τ (SeriesT.sub P Q) =
        ((toPoly a).eval τ - (toPoly b).eval τ) :: sub (SeriesT.evalAt τ P) (SeriesT.evalAt τ Q)
      rw [toPoly_sub, Polynomial.eval_sub, ih]

/-- evaluation, each coefficient × a -/
theorem evalAt_map_mul (τ : ℚ) (a : List ℚ) (Q : List (List ℚ)) :
    SeriesT.evalAt τ (Q.map (mul a)) = (SeriesT.evalAt τ Q).map ((toPoly a).eval τ * ·) := by
  unfold SeriesT.evalAt
  rw [List.map_map, List.map_map]
  refine List.map_congr_left fun c _ => ?_
  simp only [Function.comp_apply]
  rw [toPoly_mul, Polynomial.eval_mul]

/-- evaluation, product -/
theorem evalAt_mul (τ : ℚ) (P Q : List (List ℚ)) :
    SeriesT.evalAt τ (SeriesT.mul P Q) = mul (SeriesT.evalAt τ P) (SeriesT.evalAt τ Q) := by
  have evalAt_nil_cons (R : List (List ℚ)) : SeriesT.evalAt τ ([] :: R) = 0 :: SeriesT.evalAt τ R := by
    show (toPoly []).eval τ :: _ = _
    rw [toPoly_nil, Polynomial.eval_zero]
    rfl
  have hE : (SeriesT.evalAt τ Q).isEmpty = Q.isEmpty := by unfold SeriesT.evalAt; simp
  unfold SeriesT.mul
  conv_rhs => unfold mul
  rw [hE]
  split_ifs with hQ
  · rfl
  · induction P with
    | nil => rfl
    | cons a P ih =>
      rw [List.foldr_cons, evalAt_add, evalAt_map_mul, evalAt_nil_cons, ih]
      rfl

/-- evaluation, long division's steps, every k -/
theorem evalAt_quotientGo (τ u0 : ℚ) (ut : List (List ℚ)) (k : ℕ) (r : List (List ℚ)) :
    SeriesT.evalAt τ (SeriesT.quotientGo u0 ut k r) =
      quotientGo u0 (SeriesT.evalAt τ ut) k (SeriesT.evalAt τ r) := by
  have toPoly_map_div (u : ℚ) (l : List ℚ) : toPoly (l.map (· / u)) = Polynomial.C u⁻¹ * toPoly l := by
    rw [← toPoly_map_mul]
    congr 1
    refine List.map_congr_left fun x _ => ?_
    rw [div_eq_inv_mul]
  induction k generalizing r with
  | zero => rfl
  | succ k ih =>
    have hh : (SeriesT.evalAt τ r).headD 0 = (toPoly (r.headD [])).eval τ := by
      cases r with
      | nil => simp [SeriesT.evalAt, toPoly_nil]
      | cons a r => rfl
    have hd : (toPoly ((r.headD []).map (· / u0))).eval τ = (SeriesT.evalAt τ r).headD 0 / u0 := by
      rw [toPoly_map_div, Polynomial.eval_mul, Polynomial.eval_C, hh, div_eq_inv_mul]
    have ht : SeriesT.evalAt τ r.tail = (SeriesT.evalAt τ r).tail := by
      unfold SeriesT.evalAt; rw [List.map_tail]
    show (toPoly ((r.headD []).map (· / u0))).eval τ ::
        SeriesT.evalAt τ (SeriesT.quotientGo u0 ut k
          (SeriesT.sub r.tail (ut.map (mul ((r.headD []).map (· / u0)))))) =
      ((SeriesT.evalAt τ r).headD 0 / u0) :: quotientGo u0 (SeriesT.evalAt τ ut) k
        (sub (SeriesT.evalAt τ r).tail ((SeriesT.evalAt τ ut).map (((SeriesT.evalAt τ r).headD 0 / u0) * ·)))
    rw [ih, evalAt_sub, evalAt_map_mul, hd, ht]

/-- evaluation, power series quotient
      u's head polynomial, t = τ: value = constant term -/
theorem evalAt_quotient (τ : ℚ) (p u : List (List ℚ))
    (hu : (toPoly (u.headD [])).eval τ = (u.headD []).headD 0) :
    SeriesT.evalAt τ (SeriesT.quotient p u) = quotient (SeriesT.evalAt τ p) (SeriesT.evalAt τ u) := by
  have hh : (SeriesT.evalAt τ u).headD 0 = (u.headD []).headD 0 := by
    cases u with
    | nil => rfl
    | cons a u => exact hu
  have ht : (SeriesT.evalAt τ u).tail = SeriesT.evalAt τ u.tail := by
    unfold SeriesT.evalAt; rw [List.map_tail]
  unfold SeriesT.quotient quotient
  rw [hh, evalAt_length, evalAt_quotientGo, ht]

section SeriesTSteps
open scoped SeriesT

/-- polynomial image, t = τ, J-fraction's K-level pair = ℚ model's pair, letters t = τ
      every K -/
theorem toPoly_evalAt_jpair (τ : ℚ) (al be : List (List ℚ)) (K : ℕ) :
    Prod.map (fun P => toPoly (SeriesT.evalAt τ P)) (fun P => toPoly (SeriesT.evalAt τ P))
        (SeriesT.jpair al be K) =
      Prod.map toPoly toPoly (jpair (SeriesT.evalAt τ al) (SeriesT.evalAt τ be) K) := by
  rw [toPoly_jpair]
  unfold SeriesT.jpair SunyaAxiom.Pair.steps
  simp only [List.foldr_map]
  induction (List.range K) with
  | nil =>
    show (toPoly (SeriesT.evalAt τ []), toPoly (SeriesT.evalAt τ [[1]])) = ((0 : Polynomial ℚ), (1 : Polynomial ℚ))
    simp [SeriesT.evalAt, toPoly_cons, toPoly_nil]
  | cons i l ih =>
    have hadd (P Q : List (List ℚ)) :
        toPoly (SeriesT.evalAt τ (P + Q)) = toPoly (SeriesT.evalAt τ P) + toPoly (SeriesT.evalAt τ Q) := by
      show toPoly (SeriesT.evalAt τ (SeriesT.add P Q)) = _
      rw [evalAt_add, toPoly_add]
    have hmul (P Q : List (List ℚ)) :
        toPoly (SeriesT.evalAt τ (P * Q)) = toPoly (SeriesT.evalAt τ P) * toPoly (SeriesT.evalAt τ Q) := by
      show toPoly (SeriesT.evalAt τ (SeriesT.mul P Q)) = _
      rw [evalAt_mul, toPoly_mul]
    have hneg (P : List (List ℚ)) : toPoly (SeriesT.evalAt τ (-P)) = -toPoly (SeriesT.evalAt τ P) := by
      show toPoly (SeriesT.evalAt τ (P.map fun c => c.map fun x => -x)) = _
      rw [evalAt_neg_map, toPoly_map_neg]
    have hone : toPoly (SeriesT.evalAt τ (1 : List (List ℚ))) = 1 := by
      show toPoly [(toPoly [1]).eval τ] = 1
      simp [toPoly_cons, toPoly_nil]
    have hstep (z al be : List (List ℚ)) (v : List (List ℚ) × List (List ℚ)) :
        Prod.map (fun P => toPoly (SeriesT.evalAt τ P)) (fun P => toPoly (SeriesT.evalAt τ P))
          (SunyaAxiom.Pair.step z al be v) =
        SunyaAxiom.Pair.step (toPoly (SeriesT.evalAt τ z)) (toPoly (SeriesT.evalAt τ al))
          (toPoly (SeriesT.evalAt τ be))
          (Prod.map (fun P => toPoly (SeriesT.evalAt τ P)) (fun P => toPoly (SeriesT.evalAt τ P)) v) := by
      simp only [SunyaAxiom.Pair.step, SunyaAxiom.Pair.place, SunyaAxiom.Pair.crease, SunyaAxiom.Pair.shift,
        Prod.map, hadd, hmul, hneg, hone]
    rw [List.foldr_cons, List.foldr_cons, hstep, ih]
    congr 1
    · simp [SeriesT.evalAt, toPoly_cons, toPoly_nil]
    · rw [evalAt_getD]
      simp [SeriesT.evalAt, toPoly_cons, toPoly_nil]
    · split_ifs
      · simp [SeriesT.evalAt, toPoly_cons, toPoly_nil]
      · rw [evalAt_getD]
        simp [SeriesT.evalAt, toPoly_cons, toPoly_nil]

end SeriesTSteps

/-- toPoly = 0 <- all entries 0 -/
theorem toPoly_of_all_zero (c : List ℚ) (h : c.all (· == 0) = true) :
    toPoly c = 0 := by
  apply toPoly_eq_zero_of_forall
  intro x hx
  have := List.all_eq_true.mp h x hx
  simpa using this

/-- ℚ[t] trim
      entry i's polynomial kept, every i -/
theorem toPoly_seriesT_trim_getD (P : List (List ℚ)) (i : ℕ) :
    toPoly ((SeriesT.trim P).getD i []) = toPoly (P.getD i []) := by
  have seriesT_trim_append : SeriesT.trim P ++ (P.reverse.takeWhile fun c => c.all (· == 0)).reverse = P := by
    unfold SeriesT.trim
    rw [← List.reverse_append, List.takeWhile_append_dropWhile, List.reverse_reverse]
  conv_rhs => rw [← seriesT_trim_append]
  rcases Nat.lt_or_ge i (SeriesT.trim P).length with h | h
  · rw [List.getD_append _ _ _ _ h]
  · rw [List.getD_append_right _ _ _ _ h, List.getD_eq_default _ _ h, toPoly_nil]
    rcases Nat.lt_or_ge (i - (SeriesT.trim P).length)
      (P.reverse.takeWhile fun c => c.all (· == 0)).reverse.length with h2 | h2
    · rw [List.getD_eq_getElem _ _ h2]
      refine (toPoly_of_all_zero _ ?_).symm
      exact List.mem_takeWhile_imp (p := fun c : List ℚ => c.all (· == 0))
        (List.mem_reverse.mp (List.getElem_mem h2))
    · rw [List.getD_eq_default _ _ h2, toPoly_nil]

/-- ℚ[t] trim, entries ≥ K zero: trim P = trim (first K) -/
theorem seriesT_trim_take (P : List (List ℚ)) (K : ℕ) (h : ∀ i, K ≤ i → toPoly (P.getD i []) = 0) :
    SeriesT.trim P = SeriesT.trim (P.take K) := by
  have all_zero_of_toPoly (c : List ℚ) (h : toPoly c = 0) : c.all (· == 0) = true := by
    rw [List.all_eq_true]
    intro x hx
    obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hx
    rw [← List.getD_eq_getElem _ 0 hi, ← toPoly_coeff, h, Polynomial.coeff_zero]
    simp
  have dropWhile_append_of_all (p : List ℚ → Bool) (S T : List (List ℚ)) (h : ∀ x ∈ S, p x = true) :
      (S ++ T).dropWhile p = T.dropWhile p := by
    induction S with
    | nil => rfl
    | cons x S ih =>
      rw [List.cons_append, List.dropWhile_cons_of_pos (h x List.mem_cons_self)]
      exact ih (fun y hy => h y (List.mem_cons_of_mem _ hy))
  unfold SeriesT.trim
  conv_lhs => rw [← List.take_append_drop K P, List.reverse_append]
  rw [dropWhile_append_of_all _ _ _ (fun c hc => ?_)]
  rw [List.mem_reverse] at hc
  obtain ⟨j, hj, rfl⟩ := List.getElem_of_mem hc
  apply all_zero_of_toPoly
  rw [List.getElem_drop, ← List.getD_eq_getElem _ [] (by simp at hj; omega)]
  exact h _ (by omega)

/-- ℚ[t] trim, last entry's polynomial ≠ 0: list kept -/
theorem seriesT_trim_of_last (P : List (List ℚ)) (x : List ℚ) (hx : toPoly x ≠ 0) :
    SeriesT.trim (P ++ [x]) = P ++ [x] := by
  unfold SeriesT.trim
  rw [List.reverse_append, List.reverse_singleton, List.singleton_append,
    List.dropWhile_cons_of_neg (p := fun c : List ℚ => c.all (· == 0)) (fun h => hx (toPoly_of_all_zero x h)),
    List.reverse_cons, List.reverse_reverse]

/-- ℚ[t] trim
      length ≤ length -/
theorem seriesT_trim_length_le (P : List (List ℚ)) :
    (SeriesT.trim P).length ≤ P.length := by
  unfold SeriesT.trim
  rw [List.length_reverse]
  exact le_trans (List.length_dropWhile_le _ _) (by rw [List.length_reverse])

/-- evaluation, ℚ[t] trim
      entry i = entry i, every i -/
theorem evalAt_seriesT_trim_getD (τ : ℚ) (P : List (List ℚ)) (i : ℕ) :
    (SeriesT.evalAt τ (SeriesT.trim P)).getD i 0 = (SeriesT.evalAt τ P).getD i 0 := by
  rw [evalAt_getD, evalAt_getD, toPoly_seriesT_trim_getD]

/-- ℚ trim
      entry i = entry i, every i -/
theorem trim_getD (l : List ℚ) (i : ℕ) : (trim l).getD i 0 = l.getD i 0 := by
  rw [← toPoly_coeff, ← toPoly_coeff, toPoly_trim]

/-- Zeros appended
      entry i kept, every i -/
theorem append_zeros_getD (l : List ℚ) (n i : ℕ) :
    (l ++ List.replicate n 0).getD i 0 = l.getD i 0 := by
  rcases Nat.lt_or_ge i l.length with h | h
  · rw [List.getD_append _ _ _ _ h]
  · rw [List.getD_append_right _ _ _ _ h, List.getD_eq_default _ _ h]
    simp

/-- evaluation
      first m -/
theorem evalAt_take (τ : ℚ) (l : List (List ℚ)) (m : ℕ) :
    SeriesT.evalAt τ (l.take m) = (SeriesT.evalAt τ l).take m := by
  unfold SeriesT.evalAt; rw [List.map_take]

/-- evaluation
      reversed -/
theorem evalAt_reverse (τ : ℚ) (l : List (List ℚ)) :
    SeriesT.evalAt τ l.reverse = (SeriesT.evalAt τ l).reverse := by
  unfold SeriesT.evalAt; rw [List.map_reverse]

/-- evaluation
      joined -/
theorem evalAt_append (τ : ℚ) (l l' : List (List ℚ)) :
    SeriesT.evalAt τ (l ++ l') = SeriesT.evalAt τ l ++ SeriesT.evalAt τ l' := by
  unfold SeriesT.evalAt; rw [List.map_append]

/-- evaluation
      zero polynomials -> zeros -/
theorem evalAt_replicate_nil (τ : ℚ) (n : ℕ) :
    SeriesT.evalAt τ (List.replicate n []) = List.replicate n 0 := by
  unfold SeriesT.evalAt
  rw [List.map_replicate, toPoly_nil, Polynomial.eval_zero]

/-- evaluation, reading
      commute
      ℚ[t] model's J-fraction, K levels, m terms, t = τ: ℚ model's, letters t = τ
      every al, be, K, m, τ -/
theorem evalAt_read_jpair (τ : ℚ) (al be : List (List ℚ)) (K m : ℕ) :
    SeriesT.evalAt τ (SeriesT.read (SeriesT.jpair al be K) m) =
      read (jpair (SeriesT.evalAt τ al) (SeriesT.evalAt τ be) K) m := by
  have hP := fun τ' => toPoly_evalAt_jpair τ' al be K
  have hA : ∀ τ', toPoly (SeriesT.evalAt τ' (SeriesT.jpair al be K).1) =
      toPoly (jpair (SeriesT.evalAt τ' al) (SeriesT.evalAt τ' be) K).1 := fun τ' => congrArg Prod.fst (hP τ')
  have hB : ∀ τ', toPoly (SeriesT.evalAt τ' (SeriesT.jpair al be K).2) =
      toPoly (jpair (SeriesT.evalAt τ' al) (SeriesT.evalAt τ' be) K).2 := fun τ' => congrArg Prod.snd (hP τ')
  generalize SeriesT.jpair al be K = J at hA hB ⊢
  obtain ⟨A, B⟩ := J
  simp only at hA hB
  have hBK : toPoly (B.getD K []) = 1 := Polynomial.funext fun τ' => by
    rw [← evalAt_getD, ← toPoly_coeff, hB τ', Polynomial.eval_one]
    obtain ⟨hm, hn, _⟩ := jpair_monic (SeriesT.evalAt τ' al) (SeriesT.evalAt τ' be) K
    have h1 := hm.coeff_natDegree
    rw [hn] at h1
    exact h1
  have hBi : ∀ i, K + 1 ≤ i → toPoly (B.getD i []) = 0 := fun i hi => Polynomial.funext fun τ' => by
    rw [← evalAt_getD, ← toPoly_coeff, hB τ', Polynomial.eval_zero]
    obtain ⟨_, hn, _⟩ := jpair_monic (SeriesT.evalAt τ' al) (SeriesT.evalAt τ' be) K
    exact Polynomial.coeff_eq_zero_of_natDegree_lt (by omega)
  have hAi : ∀ i, K ≤ i → toPoly (A.getD i []) = 0 := fun i hi => Polynomial.funext fun τ' => by
    rw [← evalAt_getD, ← toPoly_coeff, hA τ', Polynomial.eval_zero]
    obtain ⟨_, _, hlt⟩ := jpair_monic (SeriesT.evalAt τ' al) (SeriesT.evalAt τ' be) K
    exact Polynomial.coeff_eq_zero_of_degree_lt (lt_of_lt_of_le hlt (by exact_mod_cast hi))
  have hlenB : K < B.length := by
    rcases Nat.lt_or_ge K B.length with h | h
    · exact h
    exfalso
    have h1 := hBK
    rw [List.getD_eq_default _ _ h, toPoly_nil] at h1
    exact zero_ne_one h1
  have hBKe : B.getD K [] = B[K] := List.getD_eq_getElem _ _ hlenB
  have htB : SeriesT.trim B = B.take K ++ [B[K]] := by
    rw [seriesT_trim_take B (K + 1) hBi, List.take_add_one, List.getElem?_eq_getElem hlenB, Option.toList_some]
    exact seriesT_trim_of_last _ _ (by rw [← hBKe, hBK]; exact one_ne_zero)
  have hltB : (SeriesT.trim B).length = K + 1 := by
    rw [htB, List.length_append, List.length_take, List.length_singleton]
    omega
  have hlA : (SeriesT.trim A).length ≤ K := by
    rw [seriesT_trim_take A K hAi]
    exact le_trans (seriesT_trim_length_le _) (List.length_take_le _ _)
  obtain ⟨hm, hn, hlt⟩ := jpair_monic (SeriesT.evalAt τ al) (SeriesT.evalAt τ be) K
  have hneB : toPoly (SeriesT.evalAt τ B) ≠ 0 := by rw [hB τ]; exact hm.ne_zero
  have hsB : (trim (SeriesT.evalAt τ B)).length = K + 1 := by
    have ht := trim_ne_nil_of_toPoly _ hneB
    have hd := toPoly_degree_trim _ ht
    rw [hB τ, Polynomial.degree_eq_natDegree hm.ne_zero, hn] at hd
    have h1 := List.length_pos_of_ne_nil ht
    have h2 : K = (trim (SeriesT.evalAt τ B)).length - 1 := by exact_mod_cast hd
    omega
  have hsA : (trim (SeriesT.evalAt τ A)).length ≤ K := by
    by_cases ht : trim (SeriesT.evalAt τ A) = []
    · rw [ht]; simp
    · have hd := toPoly_degree_trim _ ht
      rw [hA τ] at hd
      rw [hd] at hlt
      have h1 : (trim (SeriesT.evalAt τ A)).length - 1 < K := by exact_mod_cast hlt
      have h2 := List.length_pos_of_ne_nil ht
      omega
  -- ℚ model's read: A/B alone decides
  have hdegA : (toPoly (SeriesT.evalAt τ A)).degree < (toPoly (SeriesT.evalAt τ B)).degree := by
    rwa [hA τ, hB τ, Polynomial.degree_eq_natDegree hm.ne_zero, hn]
  rw [show jpair (SeriesT.evalAt τ al) (SeriesT.evalAt τ be) K =
      ((jpair (SeriesT.evalAt τ al) (SeriesT.evalAt τ be) K).1,
        (jpair (SeriesT.evalAt τ al) (SeriesT.evalAt τ be) K).2) from rfl,
    ← read_eq_of_cross (SeriesT.evalAt τ A) (SeriesT.evalAt τ B) _ _ m hneB hm.ne_zero hdegA
      (by rw [Polynomial.degree_eq_natDegree hm.ne_zero, hn]; exact hlt) (by rw [hA τ, hB τ, mul_comm])]
  -- list equalities
  have hU : SeriesT.evalAt τ (SeriesT.trim B) = trim (SeriesT.evalAt τ B) := by
    apply eq_of_getD _ _ (by rw [evalAt_length, hltB, hsB])
    intro i _
    rw [evalAt_seriesT_trim_getD, trim_getD]
  have hN : SeriesT.evalAt τ (SeriesT.trim A) ++ List.replicate (K - (SeriesT.trim A).length) 0 =
      trim (SeriesT.evalAt τ A) ++ List.replicate (K - (trim (SeriesT.evalAt τ A)).length) 0 := by
    apply eq_of_getD _ _ (by simp only [List.length_append, List.length_replicate, evalAt_length]; omega)
    intro i _
    rw [append_zeros_getD, append_zeros_getD, evalAt_seriesT_trim_getD, trim_getD]
  have hhead : (toPoly (((SeriesT.trim B).reverse ++ List.replicate m []).headD [])).eval τ =
      (((SeriesT.trim B).reverse ++ List.replicate m []).headD []).headD 0 := by
    have hrev : ((SeriesT.trim B).reverse ++ List.replicate m []).headD [] = B[K] := by
      rw [htB, List.reverse_append, List.reverse_singleton, List.singleton_append, List.cons_append]
      rfl
    have h1 : toPoly B[K] = 1 := by rw [← hBKe, hBK]
    rw [hrev, h1, Polynomial.eval_one, ← getD_zero_headD, ← toPoly_coeff, h1, Polynomial.coeff_one_zero]
  show SeriesT.evalAt τ ((SeriesT.quotient ((SeriesT.trim A ++ List.replicate
      ((SeriesT.trim B).length - 1 - (SeriesT.trim A).length) []).reverse)
      ((SeriesT.trim B).reverse ++ List.replicate m [])).take m) =
    (quotient ((trim (SeriesT.evalAt τ A) ++ List.replicate
      ((trim (SeriesT.evalAt τ B)).length - 1 - (trim (SeriesT.evalAt τ A)).length) 0).reverse)
      ((trim (SeriesT.evalAt τ B)).reverse ++ List.replicate m 0)).take m
  rw [evalAt_take, evalAt_quotient τ _ _ hhead, evalAt_reverse, evalAt_append, evalAt_replicate_nil,
    evalAt_append, evalAt_reverse, evalAt_replicate_nil, hU, hltB, hsB, show K + 1 - 1 = K from rfl, hN]

/-! ### Alternating betas x, y, x, ...: J-fraction moments = dressed loops; Narayana -/

section Dressed
open PowerSeries

/-- (1 - c X)^(-(k + 1)): coefficient m = C(k + m, k) c^m -/
theorem coeff_inv_one_sub_C_pow (c : ℚ) (k m : ℕ) :
    coeff m (((1 - PowerSeries.C c * PowerSeries.X)⁻¹) ^ (k + 1)) =
      (((k + m).choose k : ℕ) : ℚ) * c ^ m := by
  have h := congrArg (PowerSeries.rescale c) (PowerSeries.mk_add_choose_mul_one_sub_pow_eq_one ℚ k)
  rw [map_mul, map_pow, map_sub, map_one, PowerSeries.rescale_X] at h
  have hinv : ((1 - PowerSeries.C c * PowerSeries.X)⁻¹) ^ (k + 1) =
      PowerSeries.rescale c (PowerSeries.mk fun n => (((k + n).choose k : ℕ) : ℚ)) := by
    rwa [PowerSeries.inv_pow, eq_comm, PowerSeries.eq_inv_iff_mul_eq_one (by simp)]
  rw [hinv, PowerSeries.coeff_rescale, PowerSeries.coeff_mk]
  ring

/-- dressed loops' series (1 - (x - y) X)⁻¹ C(y X (1 - (x - y) X)⁻²), C = Catalan series: coefficient n = Σ_(k ≤ n) C(n + k, 2k) C_k y^k (x - y)^(n - k) -/
theorem coeff_dressed (x y : ℚ) (n : ℕ) :
    coeff n ((1 - PowerSeries.C (x - y) * PowerSeries.X)⁻¹ *
      PowerSeries.subst (PowerSeries.C y * PowerSeries.X * ((1 - PowerSeries.C (x - y) * PowerSeries.X)⁻¹) ^ 2)
        (PowerSeries.map (Int.castRingHom ℚ) catalanZ)) =
      ∑ k ∈ Finset.range (n + 1), (((n + k).choose (2 * k) : ℕ) : ℚ) * ((catalan k : ℕ) : ℚ) * y ^ k *
        (x - y) ^ (n - k) := by
  set V := (1 - PowerSeries.C (x - y) * PowerSeries.X)⁻¹ with hV
  set W := PowerSeries.C y * PowerSeries.X * V ^ 2 with hW
  set F := PowerSeries.map (Int.castRingHom ℚ) catalanZ with hF
  have hs : PowerSeries.HasSubst W := PowerSeries.HasSubst.of_constantCoeff_zero' (by simp [hW])
  obtain ⟨G, hG⟩ : PowerSeries.X ^ (n + 1) ∣ F - (PowerSeries.trunc (n + 1) F : PowerSeries ℚ) := by
    rw [PowerSeries.X_pow_dvd_iff]
    intro m hm
    rw [map_sub, Polynomial.coeff_coe, PowerSeries.coeff_trunc]
    simp only [hm, ↓reduceIte, sub_self]
  have hFe : F = (PowerSeries.trunc (n + 1) F : PowerSeries ℚ) + PowerSeries.X ^ (n + 1) * G := by
    linear_combination hG
  have hp : (Polynomial.aeval W (PowerSeries.trunc (n + 1) F) : PowerSeries ℚ) =
      ∑ k ∈ Finset.range (n + 1), PowerSeries.C (coeff k F) * W ^ k := by
    rw [Polynomial.aeval_eq_sum_range' (PowerSeries.natDegree_trunc_lt F n)]
    refine Finset.sum_congr rfl fun k hk => ?_
    rw [PowerSeries.coeff_trunc]
    simp only [Finset.mem_range.mp hk, ↓reduceIte]
    rw [PowerSeries.smul_eq_C_mul]
  have hσ : (PowerSeries.subst W F : PowerSeries ℚ) =
      ∑ k ∈ Finset.range (n + 1), PowerSeries.C (coeff k F) * W ^ k + W ^ (n + 1) * PowerSeries.subst W G := by
    conv_lhs => rw [hFe]
    rw [PowerSeries.subst_add hs, PowerSeries.subst_mul hs, PowerSeries.subst_pow hs, PowerSeries.subst_X hs,
      PowerSeries.subst_coe hs, hp]
  rw [hσ, mul_add, map_add, Finset.mul_sum, map_sum]
  have htail : coeff n (V * (W ^ (n + 1) * PowerSeries.subst W G)) = 0 := by
    rw [show V * (W ^ (n + 1) * PowerSeries.subst W G) = PowerSeries.X ^ (n + 1) *
        (V * (PowerSeries.C y * V ^ 2) ^ (n + 1) * PowerSeries.subst W G) by rw [hW]; ring,
      PowerSeries.coeff_X_pow_mul', ite_eq_right (by omega)]
  rw [htail, add_zero]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [Finset.mem_range] at hk
  rw [show V * (PowerSeries.C (coeff k F) * W ^ k) =
      PowerSeries.C (coeff k F * y ^ k) * (PowerSeries.X ^ k * V ^ (2 * k + 1)) by
      rw [hW, map_mul, map_pow]; ring,
    PowerSeries.coeff_C_mul, PowerSeries.coeff_X_pow_mul', ite_eq_left (by omega), hV,
    coeff_inv_one_sub_C_pow, hF, Address.catalanQ_coeff, show 2 * k + (n - k) = n + k by omega]
  ring

/-- alternating S-fraction x, y, x, ...
      tails P, Q
      P(1 - x X Q) = 1, Q(1 - y X P) = 1
      P's coefficients = dressed loops -/
theorem dressed_tails (x y : ℚ) : ∃ P Q : ℚ⟦X⟧,
    (∀ n, coeff n P = ∑ k ∈ Finset.range (n + 1), (((n + k).choose (2 * k) : ℕ) : ℚ) *
      ((catalan k : ℕ) : ℚ) * y ^ k * (x - y) ^ (n - k)) ∧
    P * (1 - PowerSeries.C x * PowerSeries.X * Q) = 1 ∧ Q * (1 - PowerSeries.C y * PowerSeries.X * P) = 1 := by
  set V := (1 - PowerSeries.C (x - y) * PowerSeries.X)⁻¹ with hV
  set W := PowerSeries.C y * PowerSeries.X * V ^ 2 with hW
  have hs : PowerSeries.HasSubst W := PowerSeries.HasSubst.of_constantCoeff_zero' (by simp [hW])
  set S := PowerSeries.subst W (PowerSeries.map (Int.castRingHom ℚ) catalanZ) with hSdef
  have hS : S = 1 + W * S ^ 2 := by
    have h := congrArg (PowerSeries.substAlgHom hs) Address.catalanQ_eq
    simp only [map_add, map_mul, map_pow, map_one, PowerSeries.substAlgHom_X] at h
    rw [PowerSeries.coe_substAlgHom] at h
    exact h
  have hVm : V * (1 - (PowerSeries.C x - PowerSeries.C y) * PowerSeries.X) = 1 := by
    rw [← map_sub]
    exact PowerSeries.inv_mul_cancel _ (by simp)
  have hquad : V * S = 1 + (PowerSeries.C x - PowerSeries.C y) * PowerSeries.X * (V * S) +
      PowerSeries.C y * PowerSeries.X * (V * S) ^ 2 := by
    rw [hW] at hS
    linear_combination S * hVm + hS
  set P := V * S with hP
  have hQ : (1 - PowerSeries.C y * PowerSeries.X * P)⁻¹ * (1 - PowerSeries.C y * PowerSeries.X * P) = 1 :=
    PowerSeries.inv_mul_cancel _ (by simp)
  refine ⟨P, (1 - PowerSeries.C y * PowerSeries.X * P)⁻¹, fun n => coeff_dressed x y n, ?_, hQ⟩
  linear_combination (1 - PowerSeries.C y * PowerSeries.X * P)⁻¹ * hquad + (1 - P) * hQ

/-- J-fraction, alphas 0, betas x, y, x, y, ... (levels used): term m < N = dressed loops, index m/2 (m even), 0 (m odd)
      every al, be, N, x, y -/
theorem alternating_moments (x y : ℚ) (al be : List ℚ) (N : ℕ)
    (ha : ∀ s < (N + 1) / 2, al.getD s 0 = 0)
    (hb : ∀ s, s + 1 < (N + 1) / 2 → be.getD s 0 = if s % 2 = 0 then x else y) (m : ℕ) (hm : m < N) :
    (jacobiMoments al be N).getD m 0 = if m % 2 = 0 then
      ∑ k ∈ Finset.range (m / 2 + 1), (((m / 2 + k).choose (2 * k) : ℕ) : ℚ) * ((catalan k : ℕ) : ℚ) *
        y ^ k * (x - y) ^ (m / 2 - k) else 0 := by
  obtain ⟨P, Q, hcP, hPQ, hQP⟩ := dressed_tails x y
  have e1 := congrArg (PowerSeries.expand 2 two_ne_zero) hPQ
  have e2 := congrArg (PowerSeries.expand 2 two_ne_zero) hQP
  simp only [map_mul, map_sub, map_one, PowerSeries.expand_C, PowerSeries.expand_X] at e1 e2
  rw [jacobiMoments_coeff al be N (fun _ => 0)
    (fun t => if t = 0 then 1 else if (t - 1) % 2 = 0 then x else y)
    (fun t => if t % 2 = 0 then PowerSeries.expand 2 two_ne_zero P else PowerSeries.expand 2 two_ne_zero Q) rfl ha
    (fun s hs => by
      simp only [Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel]
      exact hb s hs)
    (fun s => by
      simp only [Nat.add_one_ne_zero, ↓reduceIte, Nat.add_sub_cancel, map_zero, zero_mul, sub_zero]
      rcases Nat.mod_two_eq_zero_or_one s with h | h
      · rw [ite_eq_left h, ite_eq_left h, ite_eq_right (show ¬ (s + 1) % 2 = 0 by omega)]
        linear_combination e1
      · rw [ite_eq_right (show ¬ s % 2 = 0 by omega), ite_eq_right (show ¬ s % 2 = 0 by omega),
          ite_eq_left (show (s + 1) % 2 = 0 by omega)]
        linear_combination e2)
    m hm]
  simp only [show (0 : ℕ) % 2 = 0 from rfl, ↓reduceIte]
  rw [PowerSeries.coeff_expand]
  by_cases h : m % 2 = 0
  · rw [ite_eq_left (Nat.dvd_of_mod_eq_zero h), ite_eq_left h, hcP]
  · rw [ite_eq_right (fun h' => h (Nat.mod_eq_zero_of_dvd h')), ite_eq_right h]

end Dressed

/-- Σ_(j < n) C(n, j + 1) C(n, j) C(j + 1, i) = C(n, i) C(2n - i, n + 1 - i), i ≤ n (Vandermonde) -/
theorem narayana_binomial_sum (n i : ℕ) (hi : i ≤ n) :
    ∑ j ∈ Finset.range n, n.choose (j + 1) * n.choose j * (j + 1).choose i =
      n.choose i * (2 * n - i).choose (n + 1 - i) := by
  rcases i with _ | i
  · simp only [Nat.choose_zero_right, mul_one, Nat.sub_zero, one_mul]
    have hv := Nat.add_choose_eq n n (n + 1)
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => n.choose a * n.choose b), Finset.sum_range_succ,
      Nat.choose_eq_zero_of_lt (show n < n + 1 by omega), zero_mul, add_zero, Finset.sum_range_succ',
      Nat.sub_zero, Nat.choose_eq_zero_of_lt (show n < n + 1 by omega), mul_zero, add_zero] at hv
    rw [show 2 * n = n + n by ring, hv]
    refine Finset.sum_congr rfl fun j hj => ?_
    rw [Finset.mem_range] at hj
    rw [show n + 1 - (j + 1) = n - j by omega, Nat.choose_symm (by omega)]
  · have hsplit : ∑ j ∈ Finset.range n, n.choose (j + 1) * n.choose j * (j + 1).choose (i + 1) =
        n.choose (i + 1) * ∑ a ∈ Finset.range (n - i), (n - (i + 1)).choose a * n.choose (i + a) := by
      rw [show n = i + (n - i) by omega, Finset.sum_range_add, Finset.sum_eq_zero (fun j hj => by
          rw [Finset.mem_range] at hj
          rw [Nat.choose_eq_zero_of_lt (show j + 1 < i + 1 by omega), mul_zero]), zero_add,
        show i + (n - i) - i = n - i by omega, Finset.mul_sum]
      refine Finset.sum_congr rfl fun a ha => ?_
      rw [Finset.mem_range] at ha
      have hc := @Nat.choose_mul (i + (n - i)) (i + a + 1) (i + 1) (by omega)
      rw [show i + a + 1 - (i + 1) = a by omega] at hc
      rw [mul_right_comm, hc]
      ring
    have hv := Nat.add_choose_eq (n - (i + 1)) n (n - i)
    rw [Finset.Nat.sum_antidiagonal_eq_sum_range_succ (fun a b => (n - (i + 1)).choose a * n.choose b),
      Finset.sum_range_succ, Nat.choose_eq_zero_of_lt (show n - (i + 1) < n - i by omega), zero_mul,
      add_zero] at hv
    rw [hsplit, show 2 * n - (i + 1) = n - (i + 1) + n by omega, show n + 1 - (i + 1) = n - i by omega, hv]
    congr 1
    refine Finset.sum_congr rfl fun a ha => ?_
    rw [Finset.mem_range] at ha
    rw [← Nat.choose_symm (show i + a ≤ n by omega), show n - (i + a) = n - i - a by omega]

/-- Σ_(j < n) N(n, j + 1) C(j + 1, i) = C(2n - i, i) C_(n - i)
      N(n, j + 1) = C(n, j + 1) C(n, j)/n
      i ≤ n, n ≥ 1 -/
theorem narayana_shift_sum (n i : ℕ) (hi : i ≤ n) (hn : 1 ≤ n) :
    ∑ j ∈ Finset.range n, ((n.choose (j + 1) * n.choose j : ℕ) : ℚ) / (n : ℚ) * (((j + 1).choose i : ℕ) : ℚ) =
      (((2 * n - i).choose i : ℕ) : ℚ) * ((catalan (n - i) : ℕ) : ℚ) := by
  have catalan_choose_identity (n i : ℕ) (hi : i ≤ n) (hn : 1 ≤ n) :
      (n : ℚ) * (((2 * n - i).choose i : ℕ) : ℚ) * ((catalan (n - i) : ℕ) : ℚ) =
        ((n.choose i : ℕ) : ℚ) * (((2 * n - i).choose (n + 1 - i) : ℕ) : ℚ) := by
    obtain ⟨m, rfl⟩ : ∃ m, n = i + m := ⟨n - i, by omega⟩
    obtain ⟨p, hp⟩ : ∃ p, i + m = p + 1 := ⟨i + m - 1, by omega⟩
    have hcat : ((m + 1 : ℕ) : ℚ) * ((catalan m : ℕ) : ℚ) =
        ((2 * m).factorial : ℚ) / ((m.factorial : ℚ) * (m.factorial : ℚ)) := by
      have h := succ_mul_catalan_eq_centralBinom m
      rw [Nat.centralBinom_eq_two_mul_choose] at h
      have h' : ((m + 1 : ℕ) : ℚ) * ((catalan m : ℕ) : ℚ) = (((2 * m).choose m : ℕ) : ℚ) := by exact_mod_cast h
      rw [h', Nat.cast_choose ℚ (by omega : m ≤ 2 * m), show 2 * m - m = m by omega]
    have hc : ((catalan m : ℕ) : ℚ) = ((2 * m).factorial : ℚ) / ((m.factorial : ℚ) * (m.factorial : ℚ)) /
        ((m + 1 : ℕ) : ℚ) := by
      rw [← hcat]
      field_simp
    rw [show 2 * (i + m) - i = i + 2 * m by omega, show i + m - i = m by omega,
      show i + m + 1 - i = m + 1 by omega, hc, Nat.cast_choose ℚ (show i ≤ i + 2 * m by omega),
      Nat.cast_choose ℚ (show i ≤ i + m by omega), Nat.cast_choose ℚ (show m + 1 ≤ i + 2 * m by omega),
      show i + 2 * m - i = 2 * m by omega, show i + m - i = m by omega, show i + 2 * m - (m + 1) = p by omega,
      hp, Nat.factorial_succ p, Nat.factorial_succ m]
    have h1 : ((2 * m).factorial : ℚ) ≠ 0 := by positivity
    have h2 : (m.factorial : ℚ) ≠ 0 := by positivity
    have h3 : (i.factorial : ℚ) ≠ 0 := by positivity
    have h4 : (p.factorial : ℚ) ≠ 0 := by positivity
    have h5 : ((i + 2 * m).factorial : ℚ) ≠ 0 := by positivity
    push_cast
    field_simp
  have hn' : (n : ℚ) ≠ 0 := by positivity
  rw [← mul_right_inj' hn', Finset.mul_sum, ← mul_assoc, catalan_choose_identity n i hi hn]
  have h := narayana_binomial_sum n i hi
  have h' : ((∑ j ∈ Finset.range n, n.choose (j + 1) * n.choose j * (j + 1).choose i : ℕ) : ℚ) =
      (((n.choose i * (2 * n - i).choose (n + 1 - i)) : ℕ) : ℚ) := by exact_mod_cast h
  push_cast at h'
  rw [← h']
  refine Finset.sum_congr rfl fun j _ => ?_
  field_simp
  push_cast
  ring

/-- dressed loops = Narayana, every n ≥ 1: Σ_(k ≤ n) C(n + k, 2k) C_k y^k (x - y)^(n - k) = Σ_(j < n) N(n, j + 1) x^(j + 1) y^(n - 1 - j) -/
theorem dressed_eq_narayana (n : ℕ) (hn : 1 ≤ n) (x y : ℚ) :
    ∑ k ∈ Finset.range (n + 1), (((n + k).choose (2 * k) : ℕ) : ℚ) * ((catalan k : ℕ) : ℚ) * y ^ k *
        (x - y) ^ (n - k) =
      ∑ j ∈ Finset.range n, ((n.choose (j + 1) * n.choose j : ℕ) : ℚ) / (n : ℚ) * x ^ (j + 1) *
        y ^ (n - 1 - j) := by
  have hR : ∀ j ∈ Finset.range n, ((n.choose (j + 1) * n.choose j : ℕ) : ℚ) / (n : ℚ) * x ^ (j + 1) *
      y ^ (n - 1 - j) = ∑ i ∈ Finset.range (n + 1), ((n.choose (j + 1) * n.choose j : ℕ) : ℚ) / (n : ℚ) *
        (((j + 1).choose i : ℕ) : ℚ) * ((x - y) ^ i * y ^ (n - i)) := by
    intro j hj
    rw [Finset.mem_range] at hj
    have hx : x ^ (j + 1) = ((x - y) + y) ^ (j + 1) := by ring_nf
    rw [hx, add_pow, Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_congr rfl (g := fun a => ((n.choose (j + 1) * n.choose j : ℕ) : ℚ) / (n : ℚ) *
        (((j + 1).choose a : ℕ) : ℚ) * ((x - y) ^ a * y ^ (n - a))) (fun a ha => by
          rw [Finset.mem_range] at ha
          rw [show n - a = (j + 1 - a) + (n - 1 - j) by omega, pow_add]
          ring)]
    exact Finset.sum_subset (fun a ha => by simp only [Finset.mem_range] at ha ⊢; omega)
      (fun a ha hna => by
        simp only [Finset.mem_range] at ha hna
        rw [Nat.choose_eq_zero_of_lt (show j + 1 < a by omega)]
        simp)
  rw [Finset.sum_congr rfl hR, Finset.sum_comm, ← Finset.sum_range_reflect]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [Finset.mem_range] at hi
  rw [← Finset.sum_mul, narayana_shift_sum n i (by omega) hn, show n + 1 - 1 - i = n - i by omega,
    show n + (n - i) = 2 * n - i by omega, show n - (n - i) = i by omega,
    show 2 * (n - i) = 2 * n - i - i by omega, Nat.choose_symm (show i ≤ 2 * n - i by omega)]
  ring

/-- dressed polynomial = Narayana polynomial, n ≥ 1: Σ_(k ≤ n) C(n + k, 2k) C_k (t - 1)^(n - k) = Σ_(j < n) N(n, j + 1) t^(j + 1) -/
theorem dressed_poly_eq_narayana (n : ℕ) (hn : 1 ≤ n) :
    ∑ k ∈ Finset.range (n + 1), Polynomial.C ((((n + k).choose (2 * k) : ℕ) : ℚ) * ((catalan k : ℕ) : ℚ)) *
        (Polynomial.X - 1) ^ (n - k) =
      ∑ j ∈ Finset.range n, Polynomial.C (((n.choose (j + 1) * n.choose j : ℕ) : ℚ) / (n : ℚ)) *
        Polynomial.X ^ (j + 1) := by
  apply Polynomial.funext
  intro τ
  simp only [Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
    Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_one]
  have h := dressed_eq_narayana n hn τ 1
  simp only [one_pow, mul_one] at h
  exact h

/-- dressed polynomial, coefficient j + 1 = Σ_(k ≤ n) [j + 1 + k ≤ n] C(n + k, 2k) C(n - k, j + 1) (-1)^(n - k - (j + 1)) C_k -/
theorem coeff_dressed_poly (n j : ℕ) :
    (∑ k ∈ Finset.range (n + 1), Polynomial.C ((((n + k).choose (2 * k) : ℕ) : ℚ) * ((catalan k : ℕ) : ℚ)) *
        (Polynomial.X - 1) ^ (n - k)).coeff (j + 1) =
      ∑ k ∈ Finset.range (n + 1), if j + 1 + k ≤ n then
        (((n + k).choose (2 * k) : ℕ) : ℚ) * (((n - k).choose (j + 1) : ℕ) : ℚ) * (-1) ^ (n - k - (j + 1)) *
          ((catalan k : ℕ) : ℚ) else 0 := by
  rw [Polynomial.finsetSum_coeff]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [Polynomial.coeff_C_mul, show (Polynomial.X - 1 : Polynomial ℚ) = Polynomial.X + Polynomial.C (-1) by
    rw [map_neg, map_one, sub_eq_add_neg], Polynomial.coeff_X_add_C_pow]
  split_ifs with h
  · ring
  · rw [Nat.choose_eq_zero_of_lt (show n - k < j + 1 by omega)]
    simp

/-- dressed loops' sum, k ≤ n, [j + 1 + k ≤ n] = N(n, j + 1) = C(n, j + 1) C(n, j)/n, j < n -/
theorem dressed_coeff_narayana (n j : ℕ) (hj : j < n) :
    ∑ k ∈ Finset.range (n + 1), (if j + 1 + k ≤ n then
        (((n + k).choose (2 * k) : ℕ) : ℚ) * (((n - k).choose (j + 1) : ℕ) : ℚ) * (-1) ^ (n - k - (j + 1)) *
          ((catalan k : ℕ) : ℚ) else 0) = ((n.choose (j + 1) * n.choose j : ℕ) : ℚ) / (n : ℚ) := by
  rw [← coeff_dressed_poly, dressed_poly_eq_narayana n (by omega), Polynomial.finsetSum_coeff]
  simp [hj]

/-- foldl, each step joins f i
      acc ++ flatMap f -/
theorem foldl_append_flatMap {α β : Type*} (f : α → List β) (l : List α) (acc : List β) :
    l.foldl (fun acc i => acc ++ f i) acc = acc ++ l.flatMap f := by
  induction l generalizing acc with
  | nil => simp
  | cons a l ih => rw [List.foldl_cons, ih, List.flatMap_cons, List.append_assoc]

/-- Step 45, every R
      dressed loops (Pascal's rows P, rows r < 2R + 1; Catalan c, k ≤ R) -> Narayana's rows, N(r + 1, k + 1) = C(r + 1, k + 1) C(r + 1, k)/(r + 1), R rows -/
theorem dressedLoops_eq_narayana (P c : List ℚ) (R : ℕ)
    (hP : ∀ r k, r < 2 * R + 1 → k ≤ r → P.getD (row0 r + k) 0 = ((r.choose k : ℕ) : ℚ))
    (hc : ∀ k ≤ R, c.getD k 0 = ((catalan k : ℕ) : ℚ)) :
    dressedLoops P c R = (List.range R).flatMap fun r => (List.range (r + 1)).map fun k =>
      ((Nat.choose (r + 1) (k + 1) * Nat.choose (r + 1) k : ℕ) : ℚ) / ((r + 1 : ℕ) : ℚ) := by
  unfold dressedLoops
  rw [foldl_append_flatMap, List.nil_append]
  refine List.flatMap_congr fun i hi => List.map_congr_left fun j hj => ?_
  rw [List.mem_range] at hi hj
  rw [list_sum_range, ← dressed_coeff_narayana (i + 1) j (by omega)]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [Finset.mem_range] at hk
  split_ifs with h
  · rw [hP (i + 1 + k) (2 * k) (by omega) (by omega), hP (i + 1 - k) (j + 1) (by omega) (by omega),
      hc k (by omega)]
  · rfl

/-- Step 43, second part, every R
      alternate betas (t be_0, be_1, t be_2, ...; be_k = 1, k < R): moment m_(2i + 2)'s coefficients t^1 .. t^(i + 1) = Narayana's row N(i + 1, j + 1)
      R rows -/
theorem alternateBetaRows_eq_narayana (be : List ℚ) (R : ℕ) (hbe : ∀ k < R, be.getD k 0 = 1) :
    alternateBetaRows be R = (List.range R).flatMap fun r => (List.range (r + 1)).map fun k =>
      ((Nat.choose (r + 1) (k + 1) * Nat.choose (r + 1) k : ℕ) : ℚ) / ((r + 1 : ℕ) : ℚ) := by
  have evalAt_jacobiMomentsPoly (τ : ℚ) (al be : List (List ℚ)) (n : ℕ) : SeriesT.evalAt τ
      (jacobiMomentsPoly al be n) = jacobiMoments (SeriesT.evalAt τ al) (SeriesT.evalAt τ be) n :=
    evalAt_read_jpair τ al be ((n + 1) / 2) n
  have hpoly : ∀ i < R, toPoly ((jacobiMomentsPoly []
      ((List.range R).map fun k => if k % 2 = 0 then [0, be.getD k 0] else [be.getD k 0])
        (2 * R + 2)).getD (2 * i + 2) []) =
      ∑ k ∈ Finset.range (i + 1 + 1), Polynomial.C ((((i + 1 + k).choose (2 * k) : ℕ) : ℚ) *
        ((catalan k : ℕ) : ℚ)) * (Polynomial.X - 1) ^ (i + 1 - k) := by
    intro i hi
    apply Polynomial.funext
    intro τ
    rw [← evalAt_getD, evalAt_jacobiMomentsPoly, alternating_moments τ 1 _ _ (2 * R + 2) (fun s _ => rfl)
      (fun s hs => by
        rw [evalAt_getD, range_map_getD _ _ (by omega), hbe s (by omega)]
        split_ifs <;> simp [toPoly_cons, toPoly_nil])
      (2 * i + 2) (by omega), ite_eq_left (by omega), show (2 * i + 2) / 2 = i + 1 by omega]
    simp only [Polynomial.eval_finsetSum, Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow,
      Polynomial.eval_sub, Polynomial.eval_X, Polynomial.eval_one, one_pow, mul_one]
  unfold alternateBetaRows
  dsimp only
  rw [foldl_append_flatMap, List.nil_append]
  refine List.flatMap_congr fun i hi => List.map_congr_left fun j hj => ?_
  rw [List.mem_range] at hi hj
  rw [← toPoly_coeff, hpoly i hi, ← dressed_coeff_narayana (i + 1) j (by omega), coeff_dressed_poly]

/-- Step 43
      J-fraction, alphas 0, betas 1 = A126120, 40 terms
      every other beta * t: even moments' coefficients, row order = A001263, 19 rows. -/
theorem step43_alternateBetaRows :
    jacobiMoments zeros ones 40 = A126120 /\ alternateBetaRows ones 19 = A001263 := by
  refine ⟨by rw [window_zeros, window_ones, window_A126120]; exact list_step43_jacobiMoments 40, ?_⟩
  rw [alternateBetaRows_eq_narayana ones 19 (fun k hk => by
    rw [window_ones, range_map_getD _ _ (by omega)]; norm_num), window_A001263]

/-- Step 45
      A000108, each bare loop weighted t - 1, binomials: Pascal's rows A007318 = triangle A001263: row n = coefficients, t^1 .. t^n, sum_k C(n+k, 2k) (t - 1)^(n-k) A000108(k), 19 terms. -/
theorem step45_dressedLoops : dressedLoops A007318 A000108 19 = A001263 := by
  rw [dressedLoops_eq_narayana A007318 A000108 19
    (fun r k hr hk => by rw [window_A007318, triangle_getD _ (by omega) hk])
    (fun k hk => by rw [window_A000108, range_map_getD _ _ (by omega)]), window_A001263]

/-- fold …2,-3,-2,0|3 + …2×3/2,-1/4,1/2,0|3 -> ….1,0|2,3: J-fraction, alphas 0, betas a², b², a², ...
      term 2(n + 1) = Σ_(k ≤ n) N(n + 1, k + 1) a^(2(k + 1)) b^(2(n - k)), Narayana polynomial
      every a, b, L, N, n -/
theorem fold_7d405b3a0e77e4bf_every (a b : ℚ) (L N n : ℕ) (hN : N ≤ 2 * L + 1) (hn : 2 * (n + 1) < N) :
    (jacobiMoments (List.replicate L 0) ((List.range L).map fun k => if k % 2 = 0 then a ^ 2 else b ^ 2) N).getD
        (2 * (n + 1)) 0 =
      ∑ k ∈ Finset.range (n + 1), ((Nat.choose (n + 1) (k + 1) * Nat.choose (n + 1) k : ℕ) : ℚ) /
        ((n + 1 : ℕ) : ℚ) * a ^ (2 * (k + 1)) * b ^ (2 * (n - k)) := by
  rw [alternating_moments (a ^ 2) (b ^ 2) _ _ N
    (fun s _ => by
      rcases Nat.lt_or_ge s L with h | h
      · exact List.getD_replicate _ h
      · exact List.getD_eq_default _ _ (by simpa using h))
    (fun s hs => range_map_getD _ _ (by omega)) _ hn,
    ite_eq_left (by omega), show 2 * (n + 1) / 2 = n + 1 by omega, dressed_eq_narayana (n + 1) (by omega)]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [Finset.mem_range] at hk
  rw [show n + 1 - 1 - k = n - k by omega, ← pow_mul, ← pow_mul]

/-! ### Chain, Axiom Ś's unit, every length: steps 43 (rows), 44, 32, 33, 41, 42, 45 -/

/-- G3 = C(n + 1)/2^n's division letters, every N: alphas 1, betas 1/4 (tail C(x/2)²) -/
theorem letters_G3_every (N : ℕ) :
    jacobiAlphas ((List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n) =
      (List.range (N / 2)).map (fun _ => (1 : ℚ)) ∧
    jacobiBetas ((List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n) =
      (List.range ((N - 1) / 2)).map (fun _ => (1 / 4 : ℚ)) := by
  obtain ⟨h1, h2⟩ := letters_of_all_tails ((List.range N).map fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n)
    (fun _ => 1) (fun _ => 1 / 4)
    (fun _ => PowerSeries.rescale (1 / 2 : ℚ) ((PowerSeries.map (Nat.castRingHom ℚ) PowerSeries.catalanSeries) ^ 2))
    (fun _ => G3_tail)
    (fun _ => by rw [← PowerSeries.coeff_zero_eq_constantCoeff_apply, G3_series_coeff]; simp [catalan_one])
    (fun _ => by norm_num)
    (fun n hn => by
      rw [List.length_map, List.length_range] at hn
      rw [range_map_getD _ _ hn, G3_series_coeff])
  rw [List.length_map, List.length_range] at h1 h2
  exact ⟨h1, h2⟩

/-- J-fraction, prefix A, last level α | α'
      X^(2|A| + 1) ∣ difference
      every be, T -/
theorem jacobiSeries_last_alpha (A be : List ℚ) (a a' : ℚ) (T : PowerSeries ℚ) :
    PowerSeries.X ^ (2 * A.length + 1) ∣ jacobiSeries (A ++ [a]) be T - jacobiSeries (A ++ [a']) be T := by
  induction A generalizing be with
  | nil =>
    simp only [List.nil_append, List.length_nil, mul_zero, zero_add, pow_one]
    rw [PowerSeries.X_dvd_iff, map_sub, jacobiSeries_cons_constantCoeff, jacobiSeries_cons_constantCoeff,
      sub_self]
  | cons c A ih =>
    obtain ⟨e, he⟩ := ih be.tail
    have h1 := jacobiSeries_cons_mul c (A ++ [a]) be T
    have h2 := jacobiSeries_cons_mul c (A ++ [a']) be T
    set S := jacobiSeries (A ++ [a]) be.tail T
    set S' := jacobiSeries (A ++ [a']) be.tail T
    set F := jacobiSeries (c :: (A ++ [a])) be T
    set F' := jacobiSeries (c :: (A ++ [a'])) be T
    have key : F - F' = F * F' * (PowerSeries.C (be.headD 0) * PowerSeries.X ^ 2 * (S - S')) := by
      linear_combination F' * h1 - F * h2
    refine ⟨F * F' * PowerSeries.C (be.headD 0) * e, ?_⟩
    rw [List.cons_append, List.cons_append, key, he, List.length_cons,
      show 2 * (A.length + 1) + 1 = (2 * A.length + 1) + 2 by ring, pow_add]
    ring

/-- first n terms
      alphas i (2i + 1 < n), betas i (2i + 2 < n) alone decide -/
theorem jacobiMoments_congr (al al' be be' : List ℚ) (n : ℕ)
    (ha : ∀ i, 2 * i + 1 < n → al.getD i 0 = al'.getD i 0)
    (hb : ∀ i, 2 * i + 2 < n → be.getD i 0 = be'.getD i 0) :
    jacobiMoments al be n = jacobiMoments al' be' n := by
  rw [jacobiMoments_eq_mom, jacobiMoments_eq_mom,
    mom_congr_beta _ be be' n (fun i hi => hb i (by simp only [List.length_map, List.length_range] at hi; omega))]
  rcases Nat.even_or_odd n with ⟨L, rfl⟩ | ⟨L, rfl⟩
  · congr 1
    refine List.map_congr_left fun i hi => ?_
    rw [List.mem_range] at hi
    exact ha i (by omega)
  · rw [mom_eq_range_coeff, mom_eq_range_coeff, show (2 * L + 1 + 1) / 2 = L + 1 by omega, List.range_succ,
      List.map_append, List.map_append, List.map_singleton, List.map_singleton,
      show (List.range L).map (fun i => al.getD i 0) = (List.range L).map (fun i => al'.getD i 0) from
        List.map_congr_left fun i hi => ha i (by rw [List.mem_range] at hi; omega)]
    refine List.map_congr_left fun m hm => ?_
    rw [List.mem_range] at hm
    have hd := jacobiSeries_last_alpha ((List.range L).map fun i => al'.getD i 0) be' (al.getD L 0)
      (al'.getD L 0) 0
    rw [List.length_map, List.length_range, PowerSeries.X_pow_dvd_iff] at hd
    have h := hd m (by omega)
    rw [map_sub, sub_eq_zero] at h
    exact h

/-- chain, step 43, rows, every N ≥ 1, R ≤ (N - 1)/2: unit's aerated Catalan, division's betas, alternate betas -> Narayana's rows -/
theorem unit_chain_step43_rows (N R : ℕ) (hN : 1 ≤ N) (hR : R ≤ (N - 1) / 2) :
    alternateBetaRows (jacobiBetas (jacobiMoments ((List.range N).map fun _ => (0 : ℚ))
        (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N)) R =
      (List.range R).flatMap fun r => (List.range (r + 1)).map fun k =>
        ((Nat.choose (r + 1) (k + 1) * Nat.choose (r + 1) k : ℕ) : ℚ) / ((r + 1 : ℕ) : ℚ) := by
  rw [unit_chain_step43_betas N hN]
  exact alternateBetaRows_eq_narayana _ R (fun k hk => range_map_getD _ _ (by omega))

/-- chain, step 44, every N ≥ 1, R ≤ (N - 1)/2: row sums -> C(n + 1) -/
theorem unit_chain_step44 (N R : ℕ) (hN : 1 ≤ N) (hR : R ≤ (N - 1) / 2) :
    rowSums (alternateBetaRows (jacobiBetas (jacobiMoments ((List.range N).map fun _ => (0 : ℚ))
        (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N)) R) R =
      (List.range R).map fun n => ((catalan (n + 1) : ℕ) : ℚ) := by
  rw [unit_chain_step43_rows N R hN hR]
  exact list_step44_rowSums R

/-- chain, step 32, every N ≥ 1, R ≤ (N - 1)/2: inverse binomial transform -> Motzkin -/
theorem unit_chain_step32 (N R : ℕ) (hN : 1 ≤ N) (hR : R ≤ (N - 1) / 2) :
    binomialInverse (rowSums (alternateBetaRows (jacobiBetas (jacobiMoments ((List.range N).map fun _ => (0 : ℚ))
        (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N)) R) R) =
      (List.range R).map motzkin := by
  rw [unit_chain_step44 N R hN hR]
  exact list_step32_binomialInverse R

/-- chain, step 41, every N ≥ 1, R ≤ (N - 1)/2: ÷ 2^n -> C(n + 1)/2^n -/
theorem unit_chain_step41 (N R : ℕ) (hN : 1 ≤ N) (hR : R ≤ (N - 1) / 2) :
    divideByTwoPow (rowSums (alternateBetaRows (jacobiBetas (jacobiMoments ((List.range N).map fun _ => (0 : ℚ))
        (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N)) R) R) =
      (List.range R).map fun n => ((catalan (n + 1) : ℕ) : ℚ) / 2 ^ n := by
  rw [unit_chain_step44 N R hN hR]
  exact list_step41_divideByTwoPow R

/-- chain, step 42, every N ≥ 1, R ≤ (N - 1)/2, M ≤ (R - 1)/2 + 1: G3's division letters, J-fraction -> G3
      poleAtTwo, letters' betas -> (m + 1)² -/
theorem unit_chain_step42 (N R M : ℕ) (hN : 1 ≤ N) (hR : R ≤ (N - 1) / 2) (hM : M ≤ (R - 1) / 2 + 1) :
    jacobiMoments
        (jacobiAlphas (divideByTwoPow (rowSums (alternateBetaRows (jacobiBetas (jacobiMoments
          ((List.range N).map fun _ => (0 : ℚ))
          (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N)) R) R)))
        (jacobiBetas (divideByTwoPow (rowSums (alternateBetaRows (jacobiBetas (jacobiMoments
          ((List.range N).map fun _ => (0 : ℚ))
          (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N)) R) R))) R =
      divideByTwoPow (rowSums (alternateBetaRows (jacobiBetas (jacobiMoments ((List.range N).map fun _ => (0 : ℚ))
        (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N)) R) R) ∧
    poleAtTwo (jacobiBetas (divideByTwoPow (rowSums (alternateBetaRows (jacobiBetas (jacobiMoments
        ((List.range N).map fun _ => (0 : ℚ))
        (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) N)) N)) R) R))) M =
      (List.range M).map fun m => (((m + 1) ^ 2 : ℕ) : ℚ) := by
  rw [unit_chain_step41 N R hN hR]
  obtain ⟨h1, h2⟩ := letters_G3_every R
  rw [h1, h2]
  refine ⟨?_, pole_G3 ((R - 1) / 2) M hM⟩
  rw [jacobiMoments_congr _ ((List.range R).map fun _ => ((1 : ℕ) : ℚ)) _
    ((List.range R).map fun _ => (1 / 4 : ℚ)) R
    (fun i hi => by rw [range_map_getD _ _ (by omega), range_map_getD _ _ (by omega)]; norm_num)
    (fun i hi => by rw [range_map_getD _ _ (by omega), range_map_getD _ _ (by omega)])]
  exact (list_step42_poleAtTwo R 0 (by omega)).1

/-- A126120 = inward fold's fixed point, unit start = J-fraction (alphas 0, betas unit's 1), 40 terms -/
theorem fromUnit_A126120_unit :
    A126120 = jacobiMoments ((List.range 40).map fun _ => (0 : ℚ))
      (binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) 40)) 40 := by
  rw [unit_chain_step43 40 (by norm_num)]
  show Nat.iterate Fold.inward 21 (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) 40) = _
  rw [unit_list_every 40 (by norm_num)]
  simp only [Nat.cast_ite, Nat.cast_one, Nat.cast_zero]
  exact Address.inward_iterate_unit_every 40 21 (by norm_num)

/-- Step 43, rows
      A126120, division's betas = A000012, 19
      every other beta * t: A001263 = published, 19 rows -/
theorem fromUnit_step43_alternateBetaRows :
    jacobiBetas A126120 = A000012.take 19 /\ A001263 = A001263_published := by
  refine ⟨?_, ?_⟩
  · rw [fromUnit_A126120_unit, unit_chain_step43_betas 40 (by norm_num),
      show A000012 = binomialTransform (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) 40)
        from rfl, unit_chain_step01 40 (by norm_num)]
    decide +kernel
  · rw [show A001263 = alternateBetaRows (binomialTransform
        (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) 40)) 19 from rfl,
      unit_chain_step01 40 (by norm_num),
      alternateBetaRows_eq_narayana _ 19 (fun k hk => by rw [range_map_getD _ _ (by omega)]; norm_num)]
    simp only [Nat.choose_eq_descFactorial_div_factorial]
    decide +kernel

/-- Step 44
      unit's A001263 -> A000108_1, 19 terms -/
theorem fromUnit_step44_rowSums : fromUnit_A000108_1 = A000108_1.take 19 := by
  rw [show fromUnit_A000108_1 = rowSums (alternateBetaRows (binomialTransform
      (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) 40)) 19) 19 from rfl,
    unit_chain_step01 40 (by norm_num),
    alternateBetaRows_eq_narayana _ 19 (fun k hk => by rw [range_map_getD _ _ (by omega)]; norm_num),
    list_step44_rowSums 19, window_A000108_1, ← List.map_take, List.take_range]
  rfl

/-- Step 32
      unit's A000108_1 -> A001006, 19 terms -/
theorem fromUnit_step32_binomialInverse :
    fromUnit_A001006 = A001006.take 19 := by
  rw [show fromUnit_A001006 = binomialInverse fromUnit_A000108_1 from rfl, fromUnit_step44_rowSums,
    window_A000108_1, window_A001006, ← List.map_take, List.take_range, ← List.map_take, List.take_range]
  exact list_step32_binomialInverse 19

/-- Step 33
      unit's A001006 -> A126120, 19 terms -/
theorem fromUnit_step33_binomialInverse :
    binomialInverse fromUnit_A001006 = A126120.take 19 := by
  rw [fromUnit_step32_binomialInverse, window_A001006, fromUnit_A126120_unit, unit_chain_step43 40 (by norm_num),
    ← List.map_take, List.take_range, ← List.map_take, List.take_range]
  exact list_step33_binomialInverse 19

/-- Step 41
      unit's A000108_1 -> G3, 19 terms -/
theorem fromUnit_step41_divideByTwoPow :
    divideByTwoPow fromUnit_A000108_1 = G3.take 19 := by
  rw [fromUnit_step44_rowSums, window_A000108_1, window_G3, ← List.map_take, List.take_range,
    ← List.map_take, List.take_range]
  exact list_step41_divideByTwoPow 19

/-- Step 42
      G3, division's letters
      J-fraction -> G3, 40 terms
      `poleAtTwo` betas = A000290_1, 20 terms -/
theorem fromUnit_step42_poleAtTwo :
    jacobiMoments (jacobiAlphas G3) (jacobiBetas G3) 40 = G3 /\
    poleAtTwo (jacobiBetas G3) 20 = A000290_1.take 20 := by
  rw [window_G3, window_A000290_1, ← List.map_take, List.take_range,
    ← unit_chain_step41 81 40 (by norm_num) (by norm_num)]
  exact unit_chain_step42 81 40 20 (by norm_num) (by norm_num) (by norm_num)

/-- Step 45
      unit's Meru, unit's A000108 -> unit's A001263, 19 rows -/
alias fromUnit_step45_dressedLoops := step45_dressedLoops

/-! ## D. Unit's chain, 40 terms: windows, every-length chain each; Catalan's division -/

/-- ॐ.1,0|2,3,5
      unit's binomial rows = published A007318, 40 rows -/
theorem fromUnit_A007318_binomialRows : A007318 = A007318_published := by
  decide +kernel

/-- ॐ.0,1,0.1,0|2,4,5
      unit's inward fold, (n + 1) × = oddM
      step 13's product = published A000009, 40 terms -/
theorem fromUnit_A000009_inwardFold : A000009 = A000009_published := by
  decide +kernel

/-- Step 04
      unit's A000041 -> A000203, 39 terms -/
theorem fromUnit_step04_logDerivative : fromUnit_A000203 = A000203.take 39 := by
  rw [window_A000203, ← List.map_take, List.take_range]
  exact unit_chain_step04 40 (by norm_num)

/-- Step 05
      unit's A000203 -> unit's A000027, 39 terms -/
theorem fromUnit_step05_moebiusInversion :
    moebiusInversion fromUnit_A000203 = A000027.take 39 := by
  rw [show A000027 = partialSums (binomialTransform
      (SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) 40)) from rfl,
    unit_chain_step02 40 (by norm_num), ← List.map_take, List.take_range]
  exact (congrArg moebiusInversion (unit_chain_step04 40 (by norm_num))).trans (list_step05_moebiusInversion 39)

/-- Step 14
      unit's A000009 -> A000593, 39 terms -/
theorem fromUnit_step14_logDerivative : fromUnit_A000593 = A000593.take 39 := by
  have hl : A000007.length = 40 := SunyaAxiom.Series.read_length _ 40
  rw [window_A000593, ← List.map_take, List.take_range]
  show logDerivative (eulerTransform ((List.range 40).map fun n => ((n + 1 : ℕ) : ℚ) *
    (crease ((1 :: 0 :: A000007.map (fun c => -c)).take A000007.length)).getD n 0)) = _
  rw [hl]
  exact unit_chain_step14 40 (by norm_num)

/-- Step 15
      unit's A000593 -> oddM, 39 terms -/
theorem fromUnit_step15_moebiusInversion : fromUnit_oddM = oddM.take 39 := by
  rw [show fromUnit_oddM = moebiusInversion fromUnit_A000593 from rfl, fromUnit_step14_logDerivative,
    window_A000593, window_oddM, ← List.map_take, List.take_range, ← List.map_take, List.take_range]
  exact list_step15_moebiusInversion 39

/-- Step 13
      unit's oddM -> A000009, 39 terms -/
theorem fromUnit_step13_eulerTransform :
    eulerTransform fromUnit_oddM = A000009.take 39 := by
  rw [fromUnit_step15_moebiusInversion, window_oddM, window_A000009, ← List.map_take, List.take_range,
    ← List.map_take, List.take_range]
  exact list_step13_eulerTransform 39 (by norm_num)

/-- Step 17
      unit's Meru, antidiagonal sums = published A000045_1, 40 terms -/
theorem fromUnit_step17_antidiagonalSums : A000045_1 = A000045_1_published := by
  rw [window_A000045_1]; decide +kernel

/-- Step 18
      unit's Meru -> A000984, 20 terms -/
theorem fromUnit_step18_centralDiagonal :
    fromUnit_A000984 = A000984.take 20 := by
  rw [window_A000984_20]
  exact unit_chain_step18 20 (by norm_num)

/-- Step 24
      S-fraction, coefficients unit's A000012 = published A000108, 40 terms -/
theorem fromUnit_step24_sfractionMoments : A000108 = A000108_published := by
  show sfractionMoments A000012 40 = _; rw [spine_from_axiom_unit.1]; decide +kernel

/-- Step 19
      unit's A000984 -> unit's A000108, 20 terms -/
theorem fromUnit_step19_divideByNPlusOne :
    divideByNPlusOne fromUnit_A000984 = A000108.take 20 := by
  rw [window_A000108, ← List.map_take, List.take_range]
  exact (congrArg divideByNPlusOne (unit_chain_step18 20 (by norm_num))).trans (list_step19_divideByNPlusOne 20)

/-- Step 21
      unit's A000142, division's alphas = unit's A005408, 20 terms -/
alias fromUnit_step21_jacobiAlphas := step21_jacobiAlphas

/-- Step 23
      unit's A000142, division's betas = unit's A000290_1, 19 terms -/
alias fromUnit_step23_jacobiBetas := step23_jacobiBetas

/-- Step 25
      S-fraction, coefficients unit's A000027 -> unit's A001147, 40 terms -/
theorem fromUnit_step25_sfractionMoments :
    sfractionMoments A000027 40 = A001147 :=
  (congrArg (sfractionMoments · 40) (unit_chain_step02 40 (by norm_num))).trans ((list_step25_sfractionMoments 40).trans
    ((congrArg partialProducts (unit_chain_step36 40 (by norm_num))).trans (list_step22_partialProducts 40)).symm)

/-- Step 26
      S-fraction, coefficients unit's A008619 -> unit's A000142, 40 terms -/
theorem fromUnit_step26_sfractionMoments :
    sfractionMoments A008619 40 = A000142 :=
  (congrArg (sfractionMoments · 40) ((congrArg (timesEulerFactors [2]) (unit_chain_step01 40 (by norm_num))).trans
    (list_step09_timesEulerFactors 40))).trans
    ((list_step26_sfractionMoments 40).trans (unit_chain_step20 40 (by norm_num)).symm)

/-- Step 27
      J-fraction, letters unit's A005408, A000290_1 -> unit's A000142, 40 terms
      rows A021009 -/
alias fromUnit_step27_charpolyRowsAre := step27_charpolyRowsAre

/-- Step 31
      unit's nu0, division's letters: alphas 0, betas beta_nu0
      J-fraction -> unit's nu0, 40 terms
      rows A100258 -/
theorem fromUnit_step31_charpolyRowsAre :
    jacobiAlphas nu0 = zeros.take 20 /\ jacobiBetas nu0 = beta_nu0.take 19 /\
    jacobiMoments (jacobiAlphas nu0) (jacobiBetas nu0) 40 = nu0 /\
    charpolyRowsAre (jacobiAlphas nu0) (jacobiBetas nu0) A100258 8 = true := by
  obtain ⟨h1, h2, h3⟩ := fromUnit_step31_letters
  refine ⟨h1, h2, h3, ?_⟩
  rw [h1, h2]
  decide +kernel

/-- Step 43, terms
      inward fold's fixed point, unit start = published A126120, 40 terms -/
theorem fromUnit_step43_jacobiMoments : A126120 = A126120_published := by
  rw [fromUnit_A126120_unit, unit_chain_step43 40 (by norm_num)]
  simp only [catalan_eq_centralBinom_div, Nat.centralBinom_eq_two_mul_choose,
    Nat.choose_eq_descFactorial_div_factorial]
  decide +kernel

/-- Step 34
      A126120 ÷ 2^n = published omegaS, 40 terms -/
theorem fromUnit_step34_divideByTwoPow : omegaS = omegaS_published := by
  show divideByTwoPow A126120 = _; rw [fromUnit_step43_jacobiMoments]; decide +kernel

/-- Step 39
      unit's A000984 -> G1, 20 terms -/
theorem fromUnit_step39_divideByTwoPow :
    divideByTwoPow fromUnit_A000984 = G1.take 20 := by
  rw [window_G1, ← List.map_take, List.take_range]
  exact unit_chain_step39 20 (by norm_num)

/-- Step 40
      G1, division's letters
      J-fraction -> G1, 40 terms
      `poleAtTwo` betas = A040000, 20 terms -/
theorem fromUnit_step40_poleAtTwo :
    jacobiMoments (jacobiAlphas G1) (jacobiBetas G1) 40 = G1 /\
    poleAtTwo (jacobiBetas G1) 20 = A040000.take 20 := by
  rw [window_G1, window_A040000, ← List.map_take, List.take_range, show (40 : ℕ) = 2 * 20 from rfl,
    ← unit_chain_step39 (2 * 20) (by norm_num)]
  exact unit_chain_step40 20 20 (by norm_num) (by norm_num)

/-- Euclid's division (Axiom Ś's crease), unit's Catalan, 40 terms: 20 steps
      quotient 1 = z - 1, quotient k + 1 = (-1)^k (z - 2)
      remainder k + 1 = (-1)^(k + 1) C·C, 38 - 2k terms -/
theorem catalan_division_axiom_window :
    division A000108 =
      (List.range 20).map (fun k =>
        (if k = 0 then [-1, 1] else [2 * (-1) ^ (k + 1), (-1) ^ k],
          ((polyMul A000108 A000108).take (38 - 2 * k)).map (fun a => (-1) ^ (k + 1) * a))) := by
  rw [fromUnit_step24_sfractionMoments]
  decide +kernel

end Origami

namespace Fold

open Origami

/-- ॐ.2 -> ॐ.2.3 -/
theorem fc_5c5c74002555c741_fold :
    Origami.binomialTransform (Origami.A000079.take 32) = fc_220052c56f896edc_t.take 32 := by
  rw [window_A000079, ← List.map_take, List.take_range, ← Address.mom_A000079_every, binomialTransform_geometric_every,
    show (2 : ℚ) + 1 = 3 by norm_num, Address.mom_pow3_every]
  decide +kernel

/-- ॐ.3 -> ॐ.3.4 -/
theorem fc_971316938c7caae2_fold :
    Origami.binomialTransform (fc_220052c56f896edc_t.take 32) = fc_4b75b2c24db0aea3_t.take 32 := by
  rw [show Fold.fc_220052c56f896edc_t.take 32 = (List.range 32).map fun n => ((3 ^ n : ℕ) : ℚ) by
    decide +kernel, ← Address.mom_pow3_every, binomialTransform_geometric_every, show (3 : ℚ) + 1 = 4 by norm_num,
    Address.mom_pow4_every]
  decide +kernel

/-- ॐ.4 -> ॐ.4.5 -/
theorem fc_d1e3b9bc038c056e_fold :
    Origami.binomialTransform (fc_4b75b2c24db0aea3_t.take 32) = fc_822109b6016aa1d7_t.take 32 := by
  rw [show Fold.fc_4b75b2c24db0aea3_t.take 32 = (List.range 32).map fun n => ((4 ^ n : ℕ) : ℚ) by
    decide +kernel, ← Address.mom_pow4_every, binomialTransform_geometric_every, show (4 : ℚ) + 1 = 5 by norm_num,
    Address.mom_pow5_every]
  decide +kernel

/-- ॐ.2,-1,0 -> ॐ.2,-1,0.2×3,-3,-1/3,-1/9,1/3 -/
theorem fc_eb21caafef7b1b76_fold :
    (Origami.A000027.take 32).map (fun n => n * (n + 1)) = fc_22b38da477e713d2_t.take 32 ∧
    (List.range 32).all (fun k => (((((List.range (k + 2)).flatMap fun i => (List.range (k + 2)).map fun j => (i, j)).filter
      fun ij => ij.1 != ij.2).length : Nat) : Rat) == fc_22b38da477e713d2_t.getD k 0) = true := by
  refine ⟨?_, ?_⟩
  · rw [window_A000027, ← List.map_take, List.take_range, fold_eb21caafef7b1b76_every,
      Address.mom_A000217_1_every]
    decide +kernel
  · simp only [offDiag_pairs_length]
    decide +kernel

/-- ॐ.1 -> ॐ.1.1,1,1,-1,-1 -/
theorem fc_aa13aec242d35009_fold :
    substitute 32 (Origami.A000012.take 32) [0, 1, 1, 1] = fc_6ba18e85938de32f_t.take 32 := by
  rw [show A000012.take 32 = List.replicate 32 1 by decide +kernel, fold_aa13aec242d35009_every,
    Address.mom_trib_every]
  decide +kernel

/-- ॐ.1 -> ॐ.1.1,1,0 -/
theorem fc_9d37ec85ac758fb4_fold :
    substitute 40 (Origami.A000012.take 40) [0, 1, 1] = Origami.A000045_1.take 40 := by
  rw [show A000012.take 40 = List.replicate 40 1 by decide +kernel, fold_9d37ec85ac758fb4_every,
    Address.mom_A000045_1_every]
  decide +kernel

/-- ॐ.2.1,1/3,1,4/15,1,9/35… -> ॐ.2.1,1/3,1,4/15,1,9/35….-2,-4,2 -/
theorem fc_ec69d38dbc85d346_fold :
    fc_473323cfa83d6ec0_t.getD 0 0 = 1 ∧ Origami.logDerivative (fc_473323cfa83d6ec0_t.take 40) = (List.range 39).map (fun n => -2 * ((n + 1 : Nat) : Rat) * Origami.nu.getD n 0) := by
  refine ⟨by decide +kernel, ?_⟩
  rw [show Fold.fc_473323cfa83d6ec0_t.take 40 = Address.mom [-2, 2] [-4] 40 by
    rw [Address.mom_lapse_every]; decide +kernel, fold_ec69d38dbc85d346_every, window_nu]
  refine List.map_congr_left fun n hn => ?_
  rw [List.mem_range] at hn
  rw [range_map_getD _ _ (by omega)]

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3, ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3 -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3.1,0|2,3 -/
theorem fc_7d405b3a0e77e4bf_fold :
    (List.range 40).all (fun i => let a := fc_027a2919a0af532a_t.getD i 0; let b := fc_0b48b08728bd58d6_t.getD i 0;
      let m := Origami.jacobiMoments (List.replicate 20 0) ((List.range 20).map fun k => if k % 2 = 0 then a ^ 2 else b ^ 2) 39;
      (List.range 19).all fun n => m.getD (2 * (n + 1)) 0 ==
        ((List.range (n + 1)).map fun k => Origami.A001263.getD ((n + 1) * n / 2 + k) 0 * a ^ (2 * (k + 1)) * b ^ (2 * (n - k))).sum) = true := by
  refine List.all_eq_true.mpr fun i _ => List.all_eq_true.mpr fun n hn => ?_
  rw [List.mem_range] at hn
  rw [beq_iff_eq, fold_7d405b3a0e77e4bf_every _ _ 20 39 n (by norm_num) (by omega), window_A001263,
    list_sum_range]
  refine Finset.sum_congr rfl fun k hk => ?_
  rw [Finset.mem_range] at hk
  rw [show (n + 1) * n / 2 = row0 n by rw [row0, mul_comm], triangle_getD _ (by omega) (by omega)]

end Fold

namespace Address

/-! ## E. Windows, depth 12: n!, (2n - 1)!!, ν, ν₀, (n + 1)!; every-length law, N = 24 -/

/-- ॐ.1,1,-1,-1,1.1,1,3,4,5,9…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_a51c736d77ac7606 : (mom [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23]
      [1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 121] 24).map (fun m => (1 : Rat) * m) = fc_a51c736d77ac7606_data := by
  rw [mom_congr_beta_of_all _ _ ((List.range 24).map fun k => (((k + 1) ^ 2 : ℕ) : ℚ)) 24 (by decide +kernel),
    show ([1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23] : List ℚ) =
      (List.range ((24 + 1) / 2)).map fun k => ((2 * k + 1 : ℕ) : ℚ) by decide +kernel,
    Origami.mom_factorial_every]
  decide +kernel

/-- ॐ.2,-1,0.1,2,5,12,9,30…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_ead222adfa619582 : (mom [1, 5, 9, 13, 17, 21, 25, 29, 33, 37, 41, 45]
      [2, 12, 30, 56, 90, 132, 182, 240, 306, 380, 462] 24).map (fun m => (1 : Rat) * m) = fc_ead222adfa619582_data := by
  rw [mom_congr_beta_of_all _ _ ((List.range 24).map fun k => (((2 * k + 1) * (2 * k + 2) : ℕ) : ℚ)) 24
      (by decide +kernel),
    show ([1, 5, 9, 13, 17, 21, 25, 29, 33, 37, 41, 45] : List ℚ) =
      (List.range ((24 + 1) / 2)).map fun k => ((4 * k + 1 : ℕ) : ℚ) by decide +kernel,
    Origami.mom_doubleFactorial_every]
  decide +kernel

/-- ॐ.2.1,1/3,1,4/15,1,9/35…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_b1d671d7c5b48c8f : (mom [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]
      [1/3, 4/15, 9/35, 16/63, 25/99, 36/143, 49/195, 64/255, 81/323, 100/399, 121/483] 24).map (fun m => (1 : Rat) * m) = fc_b1d671d7c5b48c8f_data := by
  rw [mom_congr_beta_of_all _ _
      ((List.range 24).map fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) 24
      (by decide +kernel),
    show ([1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1] : List ℚ) = (List.range ((24 + 1) / 2)).map fun _ => (1 : ℚ) by
      decide +kernel,
    Origami.mom_nu_every]
  decide +kernel

/-- ॐ.0,1,0.0,1/3,0,4/15,0,9/35…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_0e9360b3ff014138 : (mom [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]
      [1/3, 4/15, 9/35, 16/63, 25/99, 36/143, 49/195, 64/255, 81/323, 100/399, 121/483] 24).map (fun m => (1 : Rat) * m) = fc_0e9360b3ff014138_data := by
  rw [mom_congr_beta_of_all _ _
      ((List.range 24).map fun l => (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)) 24
      (by decide +kernel),
    show ([0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] : List ℚ) = (List.range ((24 + 1) / 2)).map fun _ => (0 : ℚ) by
      decide +kernel,
    Origami.mom_nu0_every]
  decide +kernel

/-- ॐ.1,1,-1,-1,1.2,2,4,6,6,12…
      letters -> 24 terms, a(n0) = 1
      depth 12 -/
theorem fc_db864ea463f8ed90 : (mom [2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24]
      [2, 6, 12, 20, 30, 42, 56, 72, 90, 110, 132] 24).map (fun m => (1 : Rat) * m) = fc_db864ea463f8ed90_data := by
  rw [mom_congr_beta_of_all _ _ ((List.range 24).map fun k => (((k + 1) * (k + 2) : ℕ) : ℚ)) 24
      (by decide +kernel),
    show ([2, 4, 6, 8, 10, 12, 14, 16, 18, 20, 22, 24] : List ℚ) =
      (List.range ((24 + 1) / 2)).map fun k => ((2 * k + 2 : ℕ) : ℚ) by decide +kernel,
    Origami.mom_factorialSucc_every]
  decide +kernel

end Address
/-! # Hankel determinants (`Address.hdet` = determinant), Euclid's division, convergents, every list
      zero crease ⟺ Hankel zero
      nodes -/

/-! ## 1. Fraction-free elimination = determinant -/

namespace Address

/-- new
      minor, rows Rs, columns Cs, order k: det(A(Rs_a, Cs_b))_(a,b<k) -/
def selMinor {R : Type*} [CommRing R] (A : ℕ → ℕ → R) (k : ℕ) (Rs Cs : List ℕ) : R :=
  (Matrix.of fun a b : Fin k => A (Rs.getD a 0) (Cs.getD b 0)).det

/-- new
      complement entry, pivot block P × C, order t: A(r, d) - Σ_(x,y) A(r, C_x) G⁻¹(x, y) A(P_y, d) -/
noncomputable def schurAt (A : ℕ → ℕ → ℚ) (t : ℕ) (P C : List ℕ) (r d : ℕ) : ℚ :=
  A r d - ∑ x : Fin t, ∑ y : Fin t, A r (C.getD x 0) *
    (Matrix.of fun x y : Fin t => A (P.getD x 0) (C.getD y 0))⁻¹ x y * A (P.getD y 0) d

/-- Schur
      pivot minor P × C ≠ 0, |P| = |C| = t => minor (P ++ R) × (C ++ D), order t + n = pivot minor × det(complement entries) -/
theorem selMinor_append_schur (A : ℕ → ℕ → ℚ) (t n : ℕ) (P C R D : List ℕ) (hP : P.length = t)
    (hC : C.length = t) (hq : selMinor A t P C ≠ 0) :
    selMinor A (t + n) (P ++ R) (C ++ D) =
      selMinor A t P C * (Matrix.of fun a b : Fin n => schurAt A t P C (R.getD a 0) (D.getD b 0)).det := by
  unfold selMinor at hq ⊢
  set G0 : Matrix (Fin t) (Fin t) ℚ := Matrix.of fun x y => A (P.getD x 0) (C.getD y 0) with hG0
  have hu : IsUnit G0.det := isUnit_iff_ne_zero.mpr hq
  let _inst : Invertible G0 := G0.invertibleOfIsUnitDet hu
  have hblk : (Matrix.of fun a b : Fin (t + n) => A ((P ++ R).getD a 0) ((C ++ D).getD b 0)).submatrix
      finSumFinEquiv finSumFinEquiv = Matrix.fromBlocks G0
        (Matrix.of fun (x : Fin t) (b : Fin n) => A (P.getD x 0) (D.getD b 0))
        (Matrix.of fun (a : Fin n) (y : Fin t) => A (R.getD a 0) (C.getD y 0))
        (Matrix.of fun (a : Fin n) (b : Fin n) => A (R.getD a 0) (D.getD b 0)) := by
    ext i j
    rcases i with x | a <;> rcases j with y | b
    · rw [Matrix.submatrix_apply, Matrix.fromBlocks_apply₁₁, finSumFinEquiv_apply_left,
        finSumFinEquiv_apply_left, Matrix.of_apply, hG0, Matrix.of_apply, Fin.val_castAdd, Fin.val_castAdd,
        List.getD_append _ _ _ _ (by omega), List.getD_append _ _ _ _ (by omega)]
    · rw [Matrix.submatrix_apply, Matrix.fromBlocks_apply₁₂, finSumFinEquiv_apply_left,
        finSumFinEquiv_apply_right, Matrix.of_apply, Matrix.of_apply, Fin.val_castAdd, Fin.val_natAdd,
        List.getD_append _ _ _ _ (by omega), List.getD_append_right _ _ _ _ (by omega), hC,
        Nat.add_sub_cancel_left]
    · rw [Matrix.submatrix_apply, Matrix.fromBlocks_apply₂₁, finSumFinEquiv_apply_right,
        finSumFinEquiv_apply_left, Matrix.of_apply, Matrix.of_apply, Fin.val_natAdd, Fin.val_castAdd,
        List.getD_append_right _ _ _ _ (by omega), List.getD_append _ _ _ _ (by omega), hP,
        Nat.add_sub_cancel_left]
    · rw [Matrix.submatrix_apply, Matrix.fromBlocks_apply₂₂, finSumFinEquiv_apply_right,
        finSumFinEquiv_apply_right, Matrix.of_apply, Matrix.of_apply, Fin.val_natAdd, Fin.val_natAdd,
        List.getD_append_right _ _ _ _ (by omega), List.getD_append_right _ _ _ _ (by omega), hP, hC,
        Nat.add_sub_cancel_left, Nat.add_sub_cancel_left]
  rw [← Matrix.det_submatrix_equiv_self (finSumFinEquiv (m := t) (n := n)), hblk, Matrix.det_fromBlocks₁₁,
    Matrix.invOf_eq_nonsing_inv]
  congr 2
  ext a b
  simp only [schurAt, Matrix.sub_apply, Matrix.mul_apply, Matrix.of_apply, Finset.sum_mul, hG0]
  rw [Finset.sum_comm]

/-- Bordered minor
      (P ++ [r]) × (C ++ [d]), order t + 1 = pivot minor × complement entry (r, d) -/
theorem selMinor_bordered (A : ℕ → ℕ → ℚ) (t : ℕ) (P C : List ℕ) (r d : ℕ) (hP : P.length = t)
    (hC : C.length = t) (hq : selMinor A t P C ≠ 0) :
    selMinor A (t + 1) (P ++ [r]) (C ++ [d]) = selMinor A t P C * schurAt A t P C r d := by
  rw [selMinor_append_schur A t 1 P C [r] [d] hP hC hq, Matrix.det_fin_one]
  rfl

/-- Integer minor, read
      cast = minor, cast entries -/
theorem selMinor_cast (A : ℕ → ℕ → ℤ) (k : ℕ) (Rs Cs : List ℕ) :
    ((selMinor A k Rs Cs : ℤ) : ℚ) = selMinor (fun i j => (A i j : ℚ)) k Rs Cs := by
  have key := RingHom.map_det (Int.castRingHom ℚ) (Matrix.of fun a b : Fin k => A (Rs.getD a 0) (Cs.getD b 0))
  rw [Int.coe_castRingHom] at key
  beta_reduce at key
  unfold selMinor
  rw [key]
  rfl

/-- Sylvester, integers
      pivot minor ≠ 0 => M(ρ, d₁) M(r, d₂) - M(r, d₁) M(ρ, d₂) = pivot minor × minor (P ++ [ρ, r]) × (C ++ [d₁, d₂]) -/
theorem selMinor_sylvester_int (A : ℕ → ℕ → ℤ) (t : ℕ) (P C : List ℕ) (ρ r d₁ d₂ : ℕ) (hP : P.length = t)
    (hC : C.length = t) (hq : selMinor A t P C ≠ 0) :
    selMinor A (t + 1) (P ++ [ρ]) (C ++ [d₁]) * selMinor A (t + 1) (P ++ [r]) (C ++ [d₂]) -
        selMinor A (t + 1) (P ++ [r]) (C ++ [d₁]) * selMinor A (t + 1) (P ++ [ρ]) (C ++ [d₂]) =
      selMinor A t P C * selMinor A (t + 2) (P ++ [ρ, r]) (C ++ [d₁, d₂]) := by
  have selMinor_sylvester (A : ℕ → ℕ → ℚ) (hq : selMinor A t P C ≠ 0) :
      selMinor A (t + 1) (P ++ [ρ]) (C ++ [d₁]) * selMinor A (t + 1) (P ++ [r]) (C ++ [d₂]) -
          selMinor A (t + 1) (P ++ [r]) (C ++ [d₁]) * selMinor A (t + 1) (P ++ [ρ]) (C ++ [d₂]) =
        selMinor A t P C * selMinor A (t + 2) (P ++ [ρ, r]) (C ++ [d₁, d₂]) := by
    rw [selMinor_bordered A t P C ρ d₁ hP hC hq, selMinor_bordered A t P C r d₂ hP hC hq,
      selMinor_bordered A t P C r d₁ hP hC hq, selMinor_bordered A t P C ρ d₂ hP hC hq,
      selMinor_append_schur A t 2 P C [ρ, r] [d₁, d₂] hP hC hq, Matrix.det_fin_two]
    simp only [Matrix.of_apply, Fin.val_zero, Fin.val_one, List.getD_cons_zero, List.getD_cons_succ]
    ring
  apply Int.cast_injective (α := ℚ)
  push_cast
  simp only [selMinor_cast]
  refine selMinor_sylvester _ ?_
  rw [← selMinor_cast]
  exact_mod_cast hq

/-- Zero column
      pivot minor ≠ 0, every bordered minor (P ++ [R_a]) × (C ++ [d₀]) = 0, a ≤ n => minor (P ++ R) × (C ++ d₀ :: D), order t + n + 1 = 0 -/
theorem selMinor_zero_column (A : ℕ → ℕ → ℤ) (t n : ℕ) (P C R D : List ℕ) (d₀ : ℕ) (hP : P.length = t)
    (hC : C.length = t) (hq : selMinor A t P C ≠ 0)
    (hz : ∀ a < n + 1, selMinor A (t + 1) (P ++ [R.getD a 0]) (C ++ [d₀]) = 0) :
    selMinor A (t + (n + 1)) (P ++ R) (C ++ d₀ :: D) = 0 := by
  have hq' : selMinor (fun i j => (A i j : ℚ)) t P C ≠ 0 := by
    rw [← selMinor_cast]; exact_mod_cast hq
  have hcol : ∀ a : Fin (n + 1), (Matrix.of fun a b : Fin (n + 1) =>
      schurAt (fun i j => (A i j : ℚ)) t P C (R.getD a 0) ((d₀ :: D).getD b 0)) a 0 = 0 := by
    intro a
    simp only [Matrix.of_apply, Fin.val_zero, List.getD_cons_zero]
    have h := congrArg (fun x : ℤ => (x : ℚ)) (hz a a.2)
    simp only [selMinor_cast, Int.cast_zero] at h
    rw [selMinor_bordered _ t P C _ d₀ hP hC hq'] at h
    exact (mul_eq_zero.mp h).resolve_left hq'
  apply Int.cast_injective (α := ℚ)
  rw [selMinor_cast, Int.cast_zero, selMinor_append_schur _ t (n + 1) P C R (d₀ :: D) hP hC hq',
    Matrix.det_eq_zero_of_column_eq_zero 0 hcol, mul_zero]

/-- Adjacent rows exchanged
      minor negated
      |L| + 2 ≤ N -/
theorem selMinor_swap {R : Type*} [CommRing R] (A : ℕ → ℕ → R) (N : ℕ) (L L' : List ℕ) (x y : ℕ)
    (Cs : List ℕ) (hN : L.length + 2 ≤ N) :
    selMinor A N (L ++ x :: y :: L') Cs = -selMinor A N (L ++ y :: x :: L') Cs := by
  unfold selMinor
  have hij : (⟨L.length, by omega⟩ : Fin N) ≠ ⟨L.length + 1, by omega⟩ := by
    simp [Fin.ext_iff]
  have hM : (Matrix.of fun a b : Fin N => A ((L ++ x :: y :: L').getD a 0) (Cs.getD b 0)) =
      (Matrix.of fun a b : Fin N => A ((L ++ y :: x :: L').getD a 0) (Cs.getD b 0)).submatrix
        (Equiv.swap ⟨L.length, by omega⟩ ⟨L.length + 1, by omega⟩) id := by
    ext a b
    simp only [Matrix.submatrix_apply, Matrix.of_apply, id_eq]
    congr 1
    have hs : ((Equiv.swap (⟨L.length, by omega⟩ : Fin N) ⟨L.length + 1, by omega⟩ a : Fin N) : ℕ) =
        if (a : ℕ) = L.length then L.length + 1 else if (a : ℕ) = L.length + 1 then L.length else a := by
      rw [Equiv.swap_apply_def]
      split_ifs <;> simp_all [Fin.ext_iff]
    rw [hs]
    split_ifs with h1 h2
    · rw [h1, List.getD_append_right _ _ _ _ le_rfl, List.getD_append_right _ _ _ _ (by omega),
        Nat.sub_self, show L.length + 1 - L.length = 0 + 1 by omega, List.getD_cons_zero,
        List.getD_cons_succ, List.getD_cons_zero]
    · rw [h2, List.getD_append_right _ _ _ _ (by omega), List.getD_append_right _ _ _ _ le_rfl,
        Nat.sub_self, show L.length + 1 - L.length = 0 + 1 by omega, List.getD_cons_zero,
        List.getD_cons_succ, List.getD_cons_zero]
    · rcases Nat.lt_or_ge (a : ℕ) L.length with hlt | hge
      · rw [List.getD_append _ _ _ _ hlt, List.getD_append _ _ _ _ hlt]
      · obtain ⟨k, hk⟩ : ∃ k, (a : ℕ) - L.length = k + 2 := ⟨(a : ℕ) - L.length - 2, by omega⟩
        rw [List.getD_append_right _ _ _ _ hge, List.getD_append_right _ _ _ _ hge, hk,
          List.getD_cons_succ, List.getD_cons_succ, List.getD_cons_succ, List.getD_cons_succ]
  rw [hM, Matrix.det_permute, Equiv.Perm.sign_swap hij]
  simp

/-- row ρ, position |P| + |R1| -> |P|: minor × (-1)^|R1|
      |P| + |R1| + 1 ≤ N -/
theorem selMinor_move {R : Type*} [CommRing R] (A : ℕ → ℕ → R) (N : ℕ) (Cs : List ℕ) (ρ : ℕ)
    (R2 : List ℕ) : ∀ (R1 P : List ℕ), P.length + R1.length + 1 ≤ N →
    selMinor A N (P ++ R1 ++ ρ :: R2) Cs = (-1) ^ R1.length * selMinor A N (P ++ ρ :: (R1 ++ R2)) Cs := by
  intro R1
  induction R1 with
  | nil => intro P _; simp
  | cons y R1 ih =>
    intro P hN
    have e1 : P ++ y :: R1 ++ ρ :: R2 = (P ++ [y]) ++ R1 ++ ρ :: R2 := by simp
    rw [e1, ih (P ++ [y]) (by rw [List.length_append, List.length_singleton]; simp at hN; omega)]
    have e2 : P ++ [y] ++ ρ :: (R1 ++ R2) = P ++ y :: ρ :: (R1 ++ R2) := by simp
    rw [e2, selMinor_swap A N P (R1 ++ R2) y ρ Cs (by simp at hN; omega), List.length_cons, pow_succ,
      List.cons_append]
    ring

/-- row R_i, position |P| + i -> |P|: minor × (-1)^i
      i < |R|, |P| + |R| ≤ N -/
theorem selMinor_eraseIdx {R : Type*} [CommRing R] (A : ℕ → ℕ → R) (N : ℕ) (Cs P Rs : List ℕ) (i : ℕ)
    (hi : i < Rs.length) (hN : P.length + Rs.length ≤ N) :
    selMinor A N (P ++ Rs) Cs = (-1) ^ i * selMinor A N (P ++ Rs.getD i 0 :: Rs.eraseIdx i) Cs := by
  have h1 : Rs = Rs.take i ++ Rs.getD i 0 :: Rs.drop (i + 1) := by
    rw [List.getD_eq_getElem _ _ hi, ← List.drop_eq_getElem_cons hi, List.take_append_drop]
  have hlen : (Rs.take i).length = i := by rw [List.length_take]; omega
  have key := selMinor_move A N Cs (Rs.getD i 0) (Rs.drop (i + 1)) (Rs.take i) P (by omega)
  rw [List.append_assoc, ← h1, hlen, ← List.eraseIdx_eq_take_drop_succ] at key
  exact key

/-- fraction-free elimination, state
      pivots P (t = |P|), rows Rs (n = |Rs|)
      q = pivot minor ≠ 0 => detGo n rows q s = s × minor (P ++ Rs) × (0, …, t + n - 1) -/
theorem detGo_rows (A : ℕ → ℕ → ℤ) (n : ℕ) : ∀ (P Rs : List ℕ) (F : ℕ → List ℤ) (q s : ℤ),
    Rs.length = n →
    (∀ r, F r = (List.range n).map fun j =>
      selMinor A (P.length + 1) (P ++ [r]) (List.range P.length ++ [P.length + j])) →
    q = selMinor A P.length P (List.range P.length) → q ≠ 0 →
    detGo n (Rs.map F) q s = s * selMinor A (P.length + n) (P ++ Rs) (List.range (P.length + n)) := by
  induction n with
  | zero =>
    intro P Rs F q s hR _ hqdef _
    rw [List.length_eq_zero_iff.mp hR, detGo, hqdef, List.append_nil, Nat.add_zero]
  | succ n ih =>
    intro P Rs F q s hR hF hqdef hq
    have hqsel : selMinor A P.length P (List.range P.length) ≠ 0 := by rw [← hqdef]; exact hq
    have hFr : ∀ r, F r = selMinor A (P.length + 1) (P ++ [r]) (List.range P.length ++ [P.length]) ::
        (List.range n).map fun j =>
          selMinor A (P.length + 1) (P ++ [r]) (List.range P.length ++ [P.length + (j + 1)]) := by
      intro r
      rw [hF r, List.range_succ_eq_map, List.map_cons, List.map_map]
      rfl
    rw [detGo]
    split
    next hnone =>
      have hz : ∀ a < n + 1,
          selMinor A (P.length + 1) (P ++ [Rs.getD a 0]) (List.range P.length ++ [P.length]) = 0 := by
        intro a ha
        have hmem : Rs.getD a 0 ∈ Rs := by
          rw [List.getD_eq_getElem _ _ (by omega)]; exact List.getElem_mem _
        have h := List.findIdx?_eq_none_iff.mp hnone _ (List.mem_map_of_mem hmem)
        rw [hFr] at h
        simpa using h
      have hne : (Rs.map F).isEmpty = false := by
        cases Rs with
        | nil => simp at hR
        | cons _ _ => rfl
      rw [hne]
      simp only [Bool.false_eq_true, ↓reduceIte]
      have hcols : List.range (P.length + (n + 1)) =
          List.range P.length ++ P.length :: (List.range n).map fun j => P.length + (j + 1) := by
        rw [List.range_add, List.range_succ_eq_map]
        simp [Function.comp_def]
      rw [hcols, selMinor_zero_column A P.length n P (List.range P.length) Rs _ P.length rfl
        List.length_range hqsel hz, mul_zero]
    next i hsome =>
      obtain ⟨hi, hpiv, -⟩ := List.findIdx?_eq_some_iff_getElem.mp hsome
      have hi' : i < Rs.length := by rwa [List.length_map] at hi
      have hgetD : (Rs.map F).getD i [] = F (Rs.getD i 0) := by
        rw [List.getD_eq_getElem _ _ hi, List.getElem_map, List.getD_eq_getElem _ _ hi']
      have hpiv' : selMinor A (P.length + 1) (P ++ [Rs.getD i 0]) (List.range P.length ++ [P.length]) ≠ 0 := by
        rw [List.getElem_map, ← List.getD_eq_getElem _ 0 hi', hFr] at hpiv
        simpa using hpiv
      rw [hgetD, List.eraseIdx_map, List.map_map]
      have hlen : (Rs.eraseIdx i).length = n := by rw [List.length_eraseIdx_of_lt hi', hR]; rfl
      have hPl : (P ++ [Rs.getD i 0]).length = P.length + 1 := by simp
      refine (ih (P ++ [Rs.getD i 0]) (Rs.eraseIdx i) _ _ _ hlen ?_ ?_ ?_).trans ?_
      · intro r
        rw [Function.comp_apply, hFr r, hFr (Rs.getD i 0)]
        simp only [List.tail_cons, List.headD_cons, List.zip_map', List.map_map]
        rw [hPl]
        refine List.map_congr_left fun j _ => ?_
        simp only [Function.comp_apply]
        rw [selMinor_sylvester_int A P.length P (List.range P.length) (Rs.getD i 0) r P.length
          (P.length + (j + 1)) rfl List.length_range hqsel, ← hqdef, Int.mul_ediv_cancel_left _ hq]
        have e1 : P ++ [Rs.getD i 0, r] = P ++ [Rs.getD i 0] ++ [r] := by simp
        have e2 : List.range P.length ++ [P.length, P.length + (j + 1)] =
            List.range (P.length + 1) ++ [P.length + 1 + j] := by
          rw [List.range_succ]; simp; omega
        rw [e1, e2]
      · rw [hFr, List.headD_cons, hPl, List.range_succ]
      · rw [hFr, List.headD_cons]; exact hpiv'
      · rw [hPl, show P.length + 1 + n = P.length + (n + 1) by ring, List.append_assoc,
          List.singleton_append, selMinor_eraseIdx A (P.length + (n + 1)) (List.range (P.length + (n + 1))) P Rs i
            hi' (by omega)]
        rcases Nat.even_or_odd i with he | ho
        · rw [he.neg_one_pow, ite_eq_left (Nat.even_iff.mp he)]; ring
        · rw [ho.neg_one_pow, ite_eq_right (by rw [Nat.odd_iff.mp ho]; decide)]; ring

/-- `detGo` = determinant: hdet s k = det(s_(i+j))_(i,j<k), integers
      index ≥ |s|: entry 0
      every list s, every order k -/
theorem hdet_eq_hankel_det (s : List ℤ) (k : ℕ) :
    hdet s k = (Matrix.of fun i j : Fin k => s.getD ((i : ℕ) + (j : ℕ)) 0).det := by
  have h := detGo_rows (fun i j => s.getD (i + j) 0) k [] (List.range k)
    (fun i => (List.range k).map fun j => s.getD (i + j) 0) 1 1 List.length_range ?_ ?_ one_ne_zero
  · simp only [List.length_nil, Nat.zero_add, List.nil_append, one_mul] at h
    unfold hdet
    rw [h]
    unfold selMinor
    refine congrArg Matrix.det ?_
    ext i j
    rw [Matrix.of_apply, Matrix.of_apply, List.getD_eq_getElem _ _ (by simp), List.getElem_range,
      List.getD_eq_getElem _ _ (by simp), List.getElem_range]
  · intro r
    refine List.map_congr_left fun j _ => ?_
    unfold selMinor
    rw [Matrix.det_fin_one]
    simp
  · unfold selMinor
    simp

end Address

/-! ## 2. Euclid's division, every first nonzero index -/

namespace Origami

open SunyaAxiom.Series

/-- Division's run, abstract step F
      stop kept, index unused, quotients appended
      unstopped step: remainder ≥ 2 shorter
      length ≤ 1: stop, nothing appended => run, |rem| + d steps = run, |rem| steps -/
theorem foldl_run_stable
    (F : List (List ℚ × List ℚ) × List ℚ × Bool → ℕ → List (List ℚ × List ℚ) × List ℚ × Bool)
    (hstop : ∀ st i, st.2.2 = true → F st i = st)
    (hacc : ∀ acc r i, F (acc, r, false) i = (acc ++ (F ([], r, false) i).1, (F ([], r, false) i).2))
    (hprog : ∀ r i, (F ([], r, false) i).2.2 = false → (F ([], r, false) i).2.1.length + 2 ≤ r.length)
    (hshort : ∀ r i, r.length ≤ 1 → (F ([], r, false) i).1 = [] ∧ (F ([], r, false) i).2.2 = true)
    (rem : List ℚ) (d : ℕ) :
    ((List.range (rem.length + d)).foldl F ([], rem, false)).1 =
      ((List.range rem.length).foldl F ([], rem, false)).1 := by
  have hrun_prog : ∀ n, ((List.range n).foldl F ([], rem, false)).2.2 = false →
      ((List.range n).foldl F ([], rem, false)).2.1.length + 2 * n ≤ rem.length := by
    intro n
    induction n with
    | zero => intro _; simp
    | succ n ih =>
      intro h
      rw [List.range_succ, List.foldl_append, List.foldl_cons, List.foldl_nil] at h ⊢
      generalize hR : (List.range n).foldl F ([], rem, false) = R at h ih ⊢
      obtain ⟨A, rem', b⟩ := R
      cases b with
      | true => rw [hstop _ n rfl] at h; exact absurd h (by simp)
      | false =>
        have hb := ih rfl
        rw [hacc] at h ⊢
        have hp := hprog rem' n h
        simp only at hb hp ⊢
        omega
  induction d with
  | zero => rfl
  | succ d ih =>
    rw [← ih, show rem.length + (d + 1) = (rem.length + d) + 1 by ring, List.range_succ, List.foldl_append,
      List.foldl_cons, List.foldl_nil]
    have hp := hrun_prog (rem.length + d)
    generalize (List.range (rem.length + d)).foldl F ([], rem, false) = R at hp ⊢
    obtain ⟨A, rem', b⟩ := R
    cases b with
    | true => rw [hstop _ _ rfl]
    | false =>
      have hp' := hp rfl
      simp only at hp'
      rw [hacc]
      simp only
      rw [(hshort rem' _ (by omega)).1, List.append_nil]

/-- Division's run, abstract step F
      first step ([(q, r)], r), |r| < |s| => run s = (q, r) :: run r -/
theorem foldl_run_cons
    (F : List (List ℚ × List ℚ) × List ℚ × Bool → ℕ → List (List ℚ × List ℚ) × List ℚ × Bool)
    (hstop : ∀ st i, st.2.2 = true → F st i = st)
    (hidx : ∀ st i j, F st i = F st j)
    (hacc : ∀ acc r i, F (acc, r, false) i = (acc ++ (F ([], r, false) i).1, (F ([], r, false) i).2))
    (hprog : ∀ r i, (F ([], r, false) i).2.2 = false → (F ([], r, false) i).2.1.length + 2 ≤ r.length)
    (hshort : ∀ r i, r.length ≤ 1 → (F ([], r, false) i).1 = [] ∧ (F ([], r, false) i).2.2 = true)
    (s r : List ℚ) (q : List ℚ × List ℚ) (hfirst : F ([], s, false) 0 = ([q], r, false))
    (hlen : r.length + 1 ≤ s.length) :
    ((List.range s.length).foldl F ([], s, false)).1 =
      q :: ((List.range r.length).foldl F ([], r, false)).1 := by
  have hacc' : ∀ acc X rem b i,
      F (acc ++ X, rem, b) i = (acc ++ (F (X, rem, b) i).1, (F (X, rem, b) i).2) := by
    intro acc X rem b i
    cases b with
    | true => rw [hstop _ i rfl, hstop _ i rfl]
    | false => rw [hacc (acc ++ X), hacc X, List.append_assoc]
  have hrun_acc : ∀ n acc X rem b, (List.range n).foldl F (acc ++ X, rem, b) =
      (acc ++ ((List.range n).foldl F (X, rem, b)).1, ((List.range n).foldl F (X, rem, b)).2) := by
    intro n
    induction n with
    | zero => intro acc X rem b; rfl
    | succ n ih =>
      intro acc X rem b
      rw [List.range_succ, List.foldl_append, List.foldl_append, List.foldl_cons, List.foldl_nil,
        List.foldl_cons, List.foldl_nil, ih]
      exact hacc' acc _ _ _ n
  obtain ⟨d, hd⟩ : ∃ d, s.length = (r.length + d) + 1 := ⟨s.length - r.length - 1, by omega⟩
  rw [hd, foldl_range_succ_idx F hidx, hfirst]
  have e := hrun_acc (r.length + d) [q] [] r false
  rw [List.append_nil] at e
  rw [e]
  simp only
  rw [foldl_run_stable F hstop hacc hprog hshort r d]
  rfl

/-- first nonzero index e
      findIdx? = e -/
theorem findIdx_lead (s : List ℚ) (e : ℕ) (hz : ∀ m < e, s.getD m 0 = 0) (he : s.getD e 0 ≠ 0) :
    s.findIdx? (fun x => x != 0) = some e := by
  have hel : e < s.length := by
    by_contra h
    exact he (List.getD_eq_default _ _ (by omega))
  rw [List.findIdx?_eq_some_iff_getElem]
  refine ⟨hel, ?_, fun j hj => ?_⟩
  · rw [← List.getD_eq_getElem _ 0 hel]; simpa using he
  · rw [← List.getD_eq_getElem _ 0 (by omega), hz j hj]; simp

/-- Euclid, first nonzero index e, |s| ≥ 2e + 2: first quotient degree e + 1, coefficients v_(e+1-m), v = J̇(s.drop e)
      remainder v_(e+2), …
      division s = step :: division (remainder) -/
theorem division_lead (s : List ℚ) (e : ℕ) (hz : ∀ m < e, s.getD m 0 = 0) (he : s.getD e 0 ≠ 0)
    (hl : 2 * e + 2 ≤ s.length) :
    division s = ((List.range (e + 2)).map (fun m => (Origami.crease (s.drop e)).getD (e + 1 - m) 0),
        (Origami.crease (s.drop e)).drop (e + 2)) :: division ((Origami.crease (s.drop e)).drop (e + 2)) := by
  have hf := findIdx_lead s e hz he
  unfold division
  refine foldl_run_cons _ ?_ ?_ ?_ ?_ ?_ s ((Origami.crease (s.drop e)).drop (e + 2)) _ ?_ ?_
  · intro st i h
    simp [h]
  · intro st i j
    rfl
  · intro acc r i
    simp only [Bool.false_eq_true, ↓reduceIte]
    rcases hf : List.findIdx? (fun x => x != 0) r with _ | e
    · simp
    · simp only
      split_ifs <;> simp
  · intro r i h
    simp only [Bool.false_eq_true, ↓reduceIte] at h ⊢
    rcases hf : List.findIdx? (fun x => x != 0) r with _ | e
    · simp [hf] at h
    · simp only [hf, List.length_drop] at h ⊢
      by_cases hlt : r.length - e < e + 2
      · simp only [hlt, ↓reduceIte] at h
        exact absurd h (by simp)
      · simp only [hlt, ↓reduceIte, List.length_drop, crease_length_hub]
        omega
  · intro r i hr
    simp only [Bool.false_eq_true, ↓reduceIte]
    rcases hf : List.findIdx? (fun x => x != 0) r with _ | e
    · simp
    · have hlt : r.length - e < e + 2 := by omega
      simp [hlt]
  · simp only [Bool.false_eq_true, ↓reduceIte, hf, List.length_drop]
    rw [ite_eq_right (by omega)]
    simp
  · rw [List.length_drop, crease_length_hub, List.length_drop]
    omega

/-- Euclid, first nonzero index e, |s| < 2e + 2: no quotient -/
theorem division_lead_stop (s : List ℚ) (e : ℕ) (hz : ∀ m < e, s.getD m 0 = 0) (he : s.getD e 0 ≠ 0)
    (hl : s.length < 2 * e + 2) : division s = [] := by
  have hf := findIdx_lead s e hz he
  unfold division
  refine foldl_step_stop _ ?_ ?_ s s ?_ _
  · intro st i h
    simp [h]
  · intro st i j
    rfl
  · simp only [Bool.false_eq_true, ↓reduceIte, hf, List.length_drop]
    rw [ite_eq_left (by omega)]

/-- Division's cases
      no quotient | first nonzero index e, |s| ≥ 2e + 2, quotient degree e + 1, remainder -/
theorem division_cases (s : List ℚ) : division s = [] ∨ ∃ e, (∀ m < e, s.getD m 0 = 0) ∧ s.getD e 0 ≠ 0 ∧
    2 * e + 2 ≤ s.length ∧
    division s = ((List.range (e + 2)).map (fun m => (Origami.crease (s.drop e)).getD (e + 1 - m) 0),
        (Origami.crease (s.drop e)).drop (e + 2)) :: division ((Origami.crease (s.drop e)).drop (e + 2)) := by
  by_cases hall : ∀ x ∈ s, x = 0
  · exact Or.inl (division_zero s hall)
  · have hex : ∃ m, s.getD m 0 ≠ 0 := by
      push Not at hall
      obtain ⟨x, hx, hx0⟩ := hall
      obtain ⟨m, hm, rfl⟩ := List.getElem_of_mem hx
      exact ⟨m, by rw [List.getD_eq_getElem _ _ hm]; exact hx0⟩
    have hz : ∀ m < Nat.find hex, s.getD m 0 = 0 := fun m hm => by
      have := Nat.find_min hex hm
      push Not at this
      exact this
    have he := Nat.find_spec hex
    by_cases hl : 2 * Nat.find hex + 2 ≤ s.length
    · exact Or.inr ⟨Nat.find hex, hz, he, hl, division_lead s _ hz he hl⟩
    · exact Or.inl (division_lead_stop s _ hz he (by omega))

/-- Euclid's quotients, cases
      none | first nonzero index e, |s| ≥ 2e + 2: quotients = quotient, degree e + 1 :: remainder's quotients -/
theorem cf_cases (s : List ℚ) : continuedFractionOf s = [] ∨ ∃ e, (∀ m < e, s.getD m 0 = 0) ∧
    s.getD e 0 ≠ 0 ∧ 2 * e + 2 ≤ s.length ∧
    continuedFractionOf s = (List.range (e + 2)).map (fun m => (Origami.crease (s.drop e)).getD (e + 1 - m) 0) ::
      continuedFractionOf ((Origami.crease (s.drop e)).drop (e + 2)) := by
  rcases division_cases s with h | ⟨e, hz, he, hl, h⟩
  · left
    rw [continuedFractionOf, h]
    rfl
  · right
    exact ⟨e, hz, he, hl, by rw [continuedFractionOf, h, List.map_cons]; rfl⟩

/-- hub's J̇ = series model's J̇ -/
theorem crease_eq_series (u : List ℚ) :
    Origami.crease u = SunyaAxiom.Series.crease u := rfl

/-- range n, indicator l ≤ c, c < n: sum = sum, range (c + 1) -/
theorem sum_range_ite_le (g : ℕ → ℚ) (c n : ℕ) (hc : c < n) :
    ∑ l ∈ Finset.range n, (if l ≤ c then g l else 0) = ∑ l ∈ Finset.range (c + 1), g l := by
  obtain ⟨d, rfl⟩ : ∃ d, n = c + 1 + d := ⟨n - (c + 1), by omega⟩
  rw [Finset.sum_range_add, Finset.sum_eq_zero (s := Finset.range d) (fun t _ => ite_eq_right (by omega)),
    add_zero]
  exact Finset.sum_congr rfl fun l hl => ite_eq_left (by rw [Finset.mem_range] at hl; omega)

/-- convolution
      s_m = 0 (m < e), s_e ≠ 0, v = J̇(s.drop e): Σ_(m ≤ x) s_m v_(x-m) = [x = e], x < |s| -/
theorem lead_convolution (s : List ℚ) (e : ℕ) (hz : ∀ m < e, s.getD m 0 = 0) (he : s.getD e 0 ≠ 0)
    (x : ℕ) (hx : x < s.length) :
    ∑ m ∈ Finset.range (x + 1), s.getD m 0 * (Origami.crease (s.drop e)).getD (x - m) 0 =
      if x = e then 1 else 0 := by
  have hu0 : (s.drop e).headD 0 ≠ 0 := by rw [← getD_zero_headD, drop_getD, Nat.add_zero]; exact he
  rcases Nat.lt_or_ge x e with hxe | hxe
  · rw [Finset.sum_eq_zero (fun m hm => by rw [hz m (by rw [Finset.mem_range] at hm; omega), zero_mul]),
      ite_eq_right (by omega)]
  · rw [show x + 1 = e + (x - e + 1) by omega, Finset.sum_range_add,
      Finset.sum_eq_zero (fun m hm => by rw [hz m (Finset.mem_range.mp hm), zero_mul]), zero_add]
    have hmul : PowerSeries.coeff (x - e) (toPS (s.drop e) * (toPS (s.drop e))⁻¹) =
        if x = e then 1 else 0 := by
      rw [PowerSeries.mul_inv_cancel _ (by rwa [toPS_constantCoeff]), PowerSeries.coeff_one]
      by_cases h : x = e
      · rw [ite_eq_left (by omega), ite_eq_left h]
      · rw [ite_eq_right (by omega), ite_eq_right h]
    rw [← hmul, PowerSeries.coeff_mul, Finset.Nat.sum_antidiagonal_eq_sum_range_succ
      (fun i j => PowerSeries.coeff i (toPS (s.drop e)) * PowerSeries.coeff j (toPS (s.drop e))⁻¹)]
    refine Finset.sum_congr rfl fun t ht => ?_
    rw [Finset.mem_range] at ht
    rw [toPS_coeff, drop_getD, crease_eq_series, ← crease_coeff _ hu0 _ (by rw [List.length_drop]; omega),
      show x - (e + t) = x - e - t by omega]

/-- Hankel zeros, leading zeros
      s_m = 0 (m < e), 1 ≤ k ≤ e => det(s_(a+b))_(a,b<k) = 0 -/
theorem hankel_det_lead_zero (s : List ℚ) (e k : ℕ) (hz : ∀ m < e, s.getD m 0 = 0) (hk1 : 1 ≤ k)
    (hk : k ≤ e) : (Matrix.of fun a b : Fin k => s.getD ((a : ℕ) + (b : ℕ)) 0).det = 0 :=
  Matrix.det_eq_zero_of_row_eq_zero ⟨0, by omega⟩ fun b => by
    rw [Matrix.of_apply, Fin.val_mk, Nat.zero_add]
    exact hz _ (by have := b.2; omega)

/-- Hankel step
      s_m = 0 (m < e), s_e ≠ 0, 2(e + 1 + j) ≤ |s|, r = (J̇(s.drop e)).drop (e + 2) => det(s)_(e+1+j) = 0 ↔ det(r)_j = 0 -/
theorem hankel_det_lead (s : List ℚ) (e j : ℕ) (hz : ∀ m < e, s.getD m 0 = 0) (he : s.getD e 0 ≠ 0)
    (hN : 2 * (e + 1 + j) ≤ s.length) :
    (Matrix.of fun a b : Fin (e + 1 + j) => s.getD ((a : ℕ) + (b : ℕ)) 0).det = 0 ↔
      (Matrix.of fun a b : Fin j =>
        ((Origami.crease (s.drop e)).drop (e + 2)).getD ((a : ℕ) + (b : ℕ)) 0).det = 0 := by
  have hu0 : (s.drop e).headD 0 ≠ 0 := by rw [← getD_zero_headD, drop_getD, Nat.add_zero]; exact he
  have hconv := lead_convolution s e hz he
  have hv0 : (Origami.crease (s.drop e)).getD 0 0 ≠ 0 := by
    rw [crease_eq_series, crease_coeff _ hu0 0 (by rw [List.length_drop]; omega),
      PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.constantCoeff_inv, toPS_constantCoeff]
    exact inv_ne_zero hu0
  set v := Origami.crease (s.drop e) with hvdef
  set H : Matrix (Fin (e + 1 + j)) (Fin (e + 1 + j)) ℚ :=
    Matrix.of fun a b => s.getD ((a : ℕ) + (b : ℕ)) 0 with hH
  set T : Matrix (Fin (e + 1 + j)) (Fin (e + 1 + j)) ℚ :=
    Matrix.of fun l c => if (l : ℕ) ≤ c then v.getD ((c : ℕ) - l) 0 else 0 with hT
  have hTdet : T.det = v.getD 0 0 ^ (e + 1 + j) := by
    rw [Matrix.det_of_isUpperTriangular (fun l c hcl => by
      have hcl' : (c : ℕ) < l := hcl
      simp only [hT, Matrix.of_apply]
      exact ite_eq_right (by omega))]
    simp [hT]
  have hHT : ∀ a c : Fin (e + 1 + j), (H * T) a c = (if (a : ℕ) + c = e then 1 else 0) -
      ∑ m ∈ Finset.range a, s.getD m 0 * v.getD ((a : ℕ) + c - m) 0 := by
    intro a c
    have ha := a.2
    have hc := c.2
    have h1 : (H * T) a c =
        ∑ l ∈ Finset.range ((c : ℕ) + 1), s.getD ((a : ℕ) + l) 0 * v.getD ((c : ℕ) - l) 0 := by
      rw [Matrix.mul_apply]
      simp only [hH, hT, Matrix.of_apply, mul_ite, mul_zero]
      rw [Fin.sum_univ_eq_sum_range
        (fun l => if l ≤ (c : ℕ) then s.getD ((a : ℕ) + l) 0 * v.getD ((c : ℕ) - l) 0 else 0),
        sum_range_ite_le _ _ _ c.2]
    have h2 := Finset.sum_range_add (fun m => s.getD m 0 * v.getD ((a : ℕ) + c - m) 0) a ((c : ℕ) + 1)
    rw [← Nat.add_assoc, hconv _ (by omega)] at h2
    have h3 : ∑ x ∈ Finset.range ((c : ℕ) + 1),
        s.getD ((a : ℕ) + x) 0 * v.getD ((a : ℕ) + c - ((a : ℕ) + x)) 0 =
        ∑ l ∈ Finset.range ((c : ℕ) + 1), s.getD ((a : ℕ) + l) 0 * v.getD ((c : ℕ) - l) 0 :=
      Finset.sum_congr rfl fun l _ => by rw [show (a : ℕ) + c - ((a : ℕ) + l) = (c : ℕ) - l by omega]
    rw [h3] at h2
    rw [h1]
    linarith
  have hblk : (H * T).submatrix finSumFinEquiv finSumFinEquiv = Matrix.fromBlocks
      (Matrix.of fun (a c : Fin (e + 1)) => if (a : ℕ) + c = e then (1 : ℚ) else 0) 0
      (Matrix.of fun (a : Fin j) (c : Fin (e + 1)) => (H * T) (Fin.natAdd (e + 1) a) (Fin.castAdd j c))
      ((Matrix.of fun (a t : Fin j) => if (t : ℕ) ≤ a then -(s.getD (e + ((a : ℕ) - t)) 0) else 0) *
        Matrix.of fun (t c : Fin j) => (v.drop (e + 2)).getD ((t : ℕ) + c) 0) := by
    ext i k
    rcases i with a | a <;> rcases k with c | c
    · have ha := a.2
      rw [Matrix.submatrix_apply, finSumFinEquiv_apply_left, finSumFinEquiv_apply_left, hHT,
        Matrix.fromBlocks_apply₁₁, Matrix.of_apply, Fin.val_castAdd, Fin.val_castAdd,
        Finset.sum_eq_zero (fun m hm => by rw [hz m (by rw [Finset.mem_range] at hm; omega), zero_mul]),
        sub_zero]
    · have ha := a.2
      rw [Matrix.submatrix_apply, finSumFinEquiv_apply_left, finSumFinEquiv_apply_right, hHT,
        Matrix.fromBlocks_apply₁₂, Matrix.zero_apply, Fin.val_castAdd, Fin.val_natAdd,
        Finset.sum_eq_zero (fun m hm => by rw [hz m (by rw [Finset.mem_range] at hm; omega), zero_mul]),
        sub_zero, ite_eq_right (by omega)]
    · rw [Matrix.submatrix_apply, finSumFinEquiv_apply_right, finSumFinEquiv_apply_left,
        Matrix.fromBlocks_apply₂₁, Matrix.of_apply]
    · have ha := a.2
      have hc := c.2
      rw [Matrix.submatrix_apply, finSumFinEquiv_apply_right, finSumFinEquiv_apply_right, hHT,
        Matrix.fromBlocks_apply₂₂, Fin.val_natAdd, Fin.val_natAdd, ite_eq_right (by omega), zero_sub,
        Matrix.mul_apply]
      simp only [Matrix.of_apply, ite_mul, zero_mul, neg_mul]
      rw [Fin.sum_univ_eq_sum_range (fun t => if t ≤ (a : ℕ) then
          -(s.getD (e + ((a : ℕ) - t)) 0 * (v.drop (e + 2)).getD (t + c) 0) else 0) j,
        sum_range_ite_le _ _ _ a.2, Finset.sum_neg_distrib, neg_inj,
        show e + 1 + (a : ℕ) = e + ((a : ℕ) + 1) by ring, Finset.sum_range_add,
        Finset.sum_eq_zero (fun m hm => by rw [hz m (Finset.mem_range.mp hm), zero_mul]), zero_add,
        ← Finset.sum_range_reflect]
      refine Finset.sum_congr rfl fun t ht => ?_
      rw [Finset.mem_range] at ht
      rw [drop_getD]
      congr 2
      omega
  have hdet := congrArg Matrix.det hblk
  rw [Matrix.det_submatrix_equiv_self, Matrix.det_fromBlocks_zero₁₂, Matrix.det_mul, Matrix.det_mul] at hdet
  have hA : (Matrix.of fun (a c : Fin (e + 1)) => if (a : ℕ) + c = e then (1 : ℚ) else 0).det ≠ 0 := by
    have hsq : (Matrix.of fun (a c : Fin (e + 1)) => if (a : ℕ) + c = e then (1 : ℚ) else 0) *
        (Matrix.of fun (a c : Fin (e + 1)) => if (a : ℕ) + c = e then (1 : ℚ) else 0) = 1 := by
      ext a c
      have ha := a.2
      have hc := c.2
      rw [Matrix.mul_apply, Matrix.one_apply]
      simp only [Matrix.of_apply, ite_mul, one_mul, zero_mul]
      rw [Finset.sum_eq_single ⟨e - (a : ℕ), by omega⟩ ?_ (by simp)]
      · dsimp only
        rw [ite_eq_left (by omega)]
        by_cases hac : a = c
        · rw [ite_eq_left (by rw [← hac]; omega), ite_eq_left hac]
        · rw [ite_eq_right (fun h => hac (Fin.ext (by omega))), ite_eq_right hac]
      · intro l _ hl
        exact ite_eq_right (fun h => hl (Fin.ext (by dsimp only; omega)))
    have h1 := congrArg Matrix.det hsq
    rw [Matrix.det_mul, Matrix.det_one] at h1
    intro h0
    rw [h0, zero_mul] at h1
    exact zero_ne_one h1
  have hL : (Matrix.of fun (a t : Fin j) => if (t : ℕ) ≤ a then -(s.getD (e + ((a : ℕ) - t)) 0) else 0).det =
      (-(s.getD e 0)) ^ j := by
    rw [Matrix.det_of_isLowerTriangular _ (fun a t hta => by
      have hta' : (a : ℕ) < t := hta
      simp only [Matrix.of_apply]
      exact ite_eq_right (by omega))]
    simp
  rw [hL, hTdet] at hdet
  have hvn : v.getD 0 0 ^ (e + 1 + j) ≠ 0 := pow_ne_zero _ hv0
  have hsn : (-(s.getD e 0)) ^ j ≠ 0 := pow_ne_zero _ (neg_ne_zero.mpr he)
  constructor
  · intro h0
    rw [h0, zero_mul] at hdet
    rcases mul_eq_zero.mp hdet.symm with h | h
    · exact absurd h hA
    · rcases mul_eq_zero.mp h with h' | h'
      · exact absurd h' hsn
      · exact h'
  · intro h0
    rw [h0, mul_zero, mul_zero] at hdet
    rcases mul_eq_zero.mp hdet with h | h
    · exact h
    · exact absurd h hvn

/-- Euclid's division, no quotient, 1 ≤ k, 2k ≤ |s| => det(s_(i+j))_(i,j<k) = 0 -/
theorem hankel_det_zero_of_cf_nil (s : List ℚ) (h : continuedFractionOf s = []) (k : ℕ) (hk1 : 1 ≤ k)
    (hk : 2 * k ≤ s.length) : (Matrix.of fun a b : Fin k => s.getD ((a : ℕ) + (b : ℕ)) 0).det = 0 := by
  have cf_nil_cases : (∀ m < s.length, s.getD m 0 = 0) ∨
      ∃ e, (∀ m < e, s.getD m 0 = 0) ∧ s.getD e 0 ≠ 0 ∧ s.length < 2 * e + 2 := by
    by_cases hall : ∀ m < s.length, s.getD m 0 = 0
    · exact Or.inl hall
    · push Not at hall
      obtain ⟨m0, -, hm0'⟩ := hall
      have hex : ∃ m, s.getD m 0 ≠ 0 := ⟨m0, hm0'⟩
      have hz : ∀ m < Nat.find hex, s.getD m 0 = 0 := fun m hm => by
        have := Nat.find_min hex hm
        push Not at this
        exact this
      have he := Nat.find_spec hex
      refine Or.inr ⟨Nat.find hex, hz, he, ?_⟩
      by_contra hl
      have h2 := division_lead s _ hz he (by omega)
      rw [continuedFractionOf, h2] at h
      simp at h
  rcases cf_nil_cases with hall | ⟨e, hz, -, hl⟩
  · exact hankel_det_lead_zero s s.length k hall hk1 (by omega)
  · exact hankel_det_lead_zero s e k hz hk1 (by omega)

end Origami

/-! ## 3. Orders reached; zero crease = Hankel zero -/

namespace Address

/-- Orders reached, run, start (acc, c)
      acc ++ (orders reached + c)
      running sum c + total -/
theorem reached_foldl (qs : List (List ℚ)) : ∀ (acc : List ℕ) (c : ℕ),
    qs.foldl (fun (st : List ℕ × ℕ) q => (st.1 ++ [st.2 + (q.length - 1)], st.2 + (q.length - 1))) (acc, c) =
      (acc ++ ((qs.foldl (fun (st : List ℕ × ℕ) q => (st.1 ++ [st.2 + (q.length - 1)], st.2 + (q.length - 1)))
        ([], 0)).1.map (· + c)), c + (qs.foldl (fun (st : List ℕ × ℕ) q =>
          (st.1 ++ [st.2 + (q.length - 1)], st.2 + (q.length - 1))) ([], 0)).2) := by
  induction qs with
  | nil => intro acc c; simp
  | cons q qs ih =>
    intro acc c
    rw [List.foldl_cons, List.foldl_cons]
    dsimp only
    rw [ih (acc ++ [c + (q.length - 1)]) (c + (q.length - 1)),
      ih ([] ++ [0 + (q.length - 1)]) (0 + (q.length - 1))]
    simp only [List.nil_append, Nat.zero_add, List.map_cons, List.map_map, List.append_assoc,
      List.singleton_append, Prod.mk.injEq]
    refine ⟨?_, by omega⟩
    congr 2
    · omega
    · refine List.map_congr_left fun x _ => ?_
      simp only [Function.comp_apply]
      omega

/-- Orders reached, q :: qs
      deg q :: (orders reached, qs) + deg q -/
theorem reached_cons (q : List ℚ) (qs : List (List ℚ)) :
    reached (q :: qs) = (q.length - 1) :: (reached qs).map (· + (q.length - 1)) := by
  unfold reached
  rw [List.foldl_cons, reached_foldl]
  simp

/-- last order reached, q :: qs = deg q + last order reached, qs -/
theorem reached_cons_last (q : List ℚ) (qs : List (List ℚ)) :
    (reached (q :: qs)).getLast?.getD 0 = (q.length - 1) + (reached qs).getLast?.getD 0 := by
  rw [reached_cons, List.getLast?_cons, Option.getD_some, List.getLast?_map]
  cases (reached qs).getLast? <;> simp [Nat.add_comm]

/-- No quotient
      no order reached -/
theorem reached_nil : reached [] = [] := rfl

/-- zero crease = Hankel zero, every list s ∈ ℚ: 1 ≤ k, 2k ≤ |s| => det(s_(i+j))_(i,j<k) = 0 ↔ k ∉ orders reached (Euclid's division, s) -/
theorem hankel_det_eq_zero_iff_not_reached : ∀ (N : ℕ) (s : List ℚ), s.length = N → ∀ k : ℕ, 1 ≤ k →
    2 * k ≤ N →
    ((Matrix.of fun a b : Fin k => s.getD ((a : ℕ) + (b : ℕ)) 0).det = 0 ↔
      k ∉ reached (Origami.continuedFractionOf s)) := by
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro s hs k hk1 hk
    rcases Origami.cf_cases s with h | ⟨e, hz, he, hl, h⟩
    · refine iff_of_true (Origami.hankel_det_zero_of_cf_nil s h k hk1 (by omega)) ?_
      rw [h, reached_nil]
      simp
    · rw [h, reached_cons, List.length_map, List.length_range, show e + 2 - 1 = e + 1 by omega]
      have hrl : ((Origami.crease (s.drop e)).drop (e + 2)).length = N - 2 * e - 2 := by
        rw [List.length_drop, Origami.crease_length_hub, List.length_drop]
        omega
      rcases Nat.lt_or_ge k (e + 1) with hke | hke
      · rw [iff_true_intro (Origami.hankel_det_lead_zero s e k hz hk1 (by omega)), true_iff]
        simp only [List.mem_cons, List.mem_map, not_or, not_exists, not_and]
        exact ⟨by omega, fun x _ => by omega⟩
      · rcases Nat.eq_or_lt_of_le hke with hk' | hk'
        · subst hk'
          have h0 := (Origami.hankel_det_lead s e 0 hz he (by omega)).not.mpr
            (by rw [Matrix.det_fin_zero]; exact one_ne_zero)
          refine iff_of_false h0 ?_
          simp
        · obtain ⟨j, rfl⟩ : ∃ j, k = e + 1 + j := ⟨k - (e + 1), by omega⟩
          rw [Origami.hankel_det_lead s e j hz he (by omega),
            ih _ (by omega) _ hrl j (by omega) (by omega)]
          simp only [List.mem_cons, List.mem_map, not_or, not_exists, not_and]
          constructor
          · intro hj
            exact ⟨by omega, fun x hx hxe => hj (by rw [show j = x by omega]; exact hx)⟩
          · intro hj hjm
            exact hj.2 j hjm (by omega)

/-- integer list s
      hdet s k = 0 ↔ det(s_(i+j))_(i,j<k) = 0, entries cast ∈ ℚ -/
theorem hdet_eq_zero_iff_cast (s : List ℤ) (k : ℕ) :
    hdet s k = 0 ↔
      (Matrix.of fun a b : Fin k => (s.map fun x : ℤ => (x : ℚ)).getD ((a : ℕ) + (b : ℕ)) 0).det = 0 := by
  rw [hdet_eq_hankel_det]
  have key := RingHom.map_det (Int.castRingHom ℚ) (Matrix.of fun a b : Fin k => s.getD ((a : ℕ) + (b : ℕ)) 0)
  rw [Int.coe_castRingHom] at key
  beta_reduce at key
  have hM : (Int.castRingHom ℚ).mapMatrix (Matrix.of fun a b : Fin k => s.getD ((a : ℕ) + (b : ℕ)) 0) =
      Matrix.of fun a b : Fin k => (s.map fun x : ℤ => (x : ℚ)).getD ((a : ℕ) + (b : ℕ)) 0 := by
    ext a b
    rw [RingHom.mapMatrix_apply, Matrix.map_apply, Matrix.of_apply, Matrix.of_apply, eq_intCast]
    by_cases hn : (a : ℕ) + (b : ℕ) < s.length
    · rw [List.getD_eq_getElem _ _ hn, List.getD_eq_getElem _ _ (by rw [List.length_map]; exact hn),
        List.getElem_map]
    · rw [List.getD_eq_default _ _ (by omega), List.getD_eq_default _ _ (by rw [List.length_map]; omega),
        Int.cast_zero]
  rw [hM] at key
  rw [← key, Int.cast_eq_zero]

/-- integers
      every integer list s, 1 ≤ k, 2k ≤ |s| => hdet s k = 0 ↔ k ∉ orders reached (Euclid's division, s) -/
theorem hdet_eq_zero_iff_not_reached (s : List ℤ) (k : ℕ) (hk1 : 1 ≤ k) (hk : 2 * k ≤ s.length) :
    hdet s k = 0 ↔ k ∉ reached (Origami.continuedFractionOf (s.map fun x : ℤ => (x : ℚ))) := by
  rw [hdet_eq_zero_iff_cast]
  exact hankel_det_eq_zero_iff_not_reached _ _ rfl k hk1 (by rw [List.length_map]; exact hk)

/-- window
      2K ≤ |s| => Hankel zeros, orders 1..K = orders skipped, 1..K -/
theorem hdet_zeros_eq_skipped (s : List ℤ) (K : ℕ) (hK : 2 * K ≤ s.length) :
    ((List.range K).map (· + 1)).filter (fun k => hdet s k == 0) =
      skipped (Origami.continuedFractionOf (s.map fun x : ℤ => (x : ℚ))) K := by
  unfold skipped
  refine List.filter_congr fun k hk => ?_
  obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hk
  rw [List.mem_range] at hi
  have h := hdet_eq_zero_iff_not_reached s (i + 1) (by omega) (by omega)
  rw [Bool.eq_iff_iff, beq_iff_eq, h]
  simp

end Address

/-! ## 5. Convergent's terms -/

namespace Node

open SunyaAxiom.Series

/-- read (A, B), B ≠ 0, deg A < deg B = d, n < m: entry n = coefficient n, reflect (d - 1) A / reflect d B, power series -/
theorem read_getD_reflect (A B : List ℚ) (m n : ℕ) (hB : toPoly B ≠ 0)
    (hAB : (toPoly A).degree < (toPoly B).degree) (hn : n < m) :
    (read (A, B) m).getD n 0 = PowerSeries.coeff n
      (((Polynomial.reflect ((toPoly B).natDegree - 1) (toPoly A) : Polynomial ℚ) : PowerSeries ℚ) *
        ((Polynomial.reflect (toPoly B).natDegree (toPoly B) : Polynomial ℚ) : PowerSeries ℚ)⁻¹) := by
  have htB := trim_ne_nil_of_toPoly B hB
  have hlt := trim_length_lt_of_degree A B hB hAB
  have hd : (toPoly B).natDegree = (trim B).length - 1 :=
    Polynomial.natDegree_eq_of_degree_eq_some (toPoly_degree_trim B htB)
  rw [read_coeff A B m n htB hn, hd]
  have h1 : ((Polynomial.reflect ((trim B).length - 1) (toPoly B) : Polynomial ℚ) : PowerSeries ℚ) =
      toPS (trim B).reverse := by
    rw [← toPoly_trim B, toPoly_reflect _ _ (by omega),
      show (trim B).length - 1 + 1 - (trim B).length = 0 by omega, pow_zero, one_mul]
    rfl
  have h2 : ((Polynomial.reflect ((trim B).length - 1 - 1) (toPoly A) : Polynomial ℚ) : PowerSeries ℚ) =
      PowerSeries.X ^ ((trim B).length - 1 - (trim A).length) * toPS (trim A).reverse := by
    by_cases hA : trim A = []
    · rw [← toPoly_trim A, hA]
      simp [toPoly_nil, toPS]
    · have hAl := List.length_pos_of_ne_nil hA
      rw [← toPoly_trim A, toPoly_reflect _ _ (by omega), Polynomial.coe_mul, Polynomial.coe_pow,
        Polynomial.coe_X, show (trim B).length - 1 - 1 + 1 - (trim A).length =
          (trim B).length - 1 - (trim A).length by omega]
      rfl
  rw [h1, h2]

/-- word q :: qs
      pair (A, B) = (B', A' + q B'), (A', B') = pair, qs
      polynomials -/
theorem toPoly_cf_cons (q : List ℚ) (qs : List (List ℚ)) :
    toPoly (cf (q :: qs)).1 = toPoly (cf qs).2 ∧
      toPoly (cf (q :: qs)).2 = toPoly (cf qs).1 + toPoly q * toPoly (cf qs).2 := by
  have h1 := toPoly_cf (q :: qs)
  have h2 := toPoly_cf qs
  rw [List.map_cons] at h1
  have h3 : SunyaAxiom.Pair.crease (SunyaAxiom.Pair.word (toPoly q :: qs.map toPoly)) =
      SunyaAxiom.Pair.crease (SunyaAxiom.Pair.shift (toPoly q) (Prod.map toPoly toPoly (cf qs))) := by
    rw [h2]
    rfl
  rw [h3] at h1
  exact ⟨congrArg Prod.fst h1, congrArg Prod.snd h1⟩

/-- word, no quotient
      pair (0, 1), polynomials -/
theorem toPoly_cf_nil :
    toPoly (cf ([] : List (List ℚ))).1 = 0 ∧
    toPoly (cf ([] : List (List ℚ))).2 = 1 := by
  have h := toPoly_cf []
  exact ⟨congrArg Prod.fst h, congrArg Prod.snd h⟩

/-- remainder, steps x :: D, start s = remainder, steps D, start x's remainder -/
theorem rest_cons (x : List ℚ × List ℚ) (D : List (List ℚ × List ℚ)) (s : List ℚ) :
    ((x :: D).getLast?.map Prod.snd).getD s = (D.getLast?.map Prod.snd).getD x.2 := by
  rw [List.getLast?_cons]
  cases D.getLast? <;> simp

/-- word, Euclid's first j quotients, pair (A, B), L = last order reached, 2L + M ≤ |s|, remainder's first M entries 0 => X^(2L + M) | reflect (L - 1) A - reflect L B × s -/
theorem cf_take_series : ∀ (N : ℕ) (s : List ℚ), s.length = N → ∀ (j : ℕ) (A B : Polynomial ℚ) (L : ℕ),
    toPoly (cf ((Origami.continuedFractionOf s).take j)).1 = A →
    toPoly (cf ((Origami.continuedFractionOf s).take j)).2 = B →
    (Address.reached ((Origami.continuedFractionOf s).take j)).getLast?.getD 0 = L →
    B ≠ 0 ∧ A.degree < B.degree ∧ B.natDegree = L ∧ 2 * L ≤ N ∧
      ∀ M : ℕ, 2 * L + M ≤ N →
        (∀ n < M, ((((Origami.division s).take j).getLast?.map Prod.snd).getD s).getD n 0 = 0) →
        PowerSeries.X ^ (2 * L + M) ∣ ((Polynomial.reflect (L - 1) A : Polynomial ℚ) : PowerSeries ℚ) -
          ((Polynomial.reflect L B : Polynomial ℚ) : PowerSeries ℚ) * toPS s := by
  have hnil : ∀ (N : ℕ) (s : List ℚ) (A B : Polynomial ℚ) (L : ℕ),
      toPoly (cf ([] : List (List ℚ))).1 = A → toPoly (cf ([] : List (List ℚ))).2 = B →
      (Address.reached []).getLast?.getD 0 = L →
      B ≠ 0 ∧ A.degree < B.degree ∧ B.natDegree = L ∧ 2 * L ≤ N ∧
        ∀ M : ℕ, 2 * L + M ≤ N →
          (∀ n < M, ((([] : List (List ℚ × List ℚ)).getLast?.map Prod.snd).getD s).getD n 0 = 0) →
          PowerSeries.X ^ (2 * L + M) ∣ ((Polynomial.reflect (L - 1) A : Polynomial ℚ) : PowerSeries ℚ) -
            ((Polynomial.reflect L B : Polynomial ℚ) : PowerSeries ℚ) * toPS s := by
    intro N s A B L hA hB hL
    rw [toPoly_cf_nil.1] at hA
    rw [toPoly_cf_nil.2] at hB
    rw [Address.reached_nil] at hL
    subst hA hB
    simp only [List.getLast?_nil, Option.getD_none] at hL
    subst hL
    refine ⟨one_ne_zero, by simp, by simp, by omega, fun M _ hρ => ?_⟩
    simp only [List.getLast?_nil, Option.map_none, Option.getD_none] at hρ
    rw [Nat.mul_zero, Nat.zero_add, PowerSeries.X_pow_dvd_iff]
    intro n hn
    simpa [toPS_coeff] using hρ n hn
  intro N
  induction N using Nat.strong_induction_on with
  | _ N ih =>
    intro s hs j A B L hA hB hL
    rcases Origami.division_cases s with h | ⟨e, hz, he, hl, h⟩
    · have hc : Origami.continuedFractionOf s = [] := by rw [Origami.continuedFractionOf, h]; rfl
      rw [hc, List.take_nil] at hA hB hL
      rw [h, List.take_nil]
      exact hnil N s A B L hA hB hL
    · have hc : Origami.continuedFractionOf s =
          (List.range (e + 2)).map (fun m => (Origami.crease (s.drop e)).getD (e + 1 - m) 0) ::
            Origami.continuedFractionOf ((Origami.crease (s.drop e)).drop (e + 2)) := by
        rw [Origami.continuedFractionOf, h, List.map_cons]; rfl
      cases j with
      | zero =>
        rw [List.take_zero] at hA hB hL
        rw [List.take_zero]
        exact hnil N s A B L hA hB hL
      | succ j =>
        rw [h, List.take_succ_cons, rest_cons]
        rw [hc, List.take_succ_cons] at hA hB hL
        rw [(toPoly_cf_cons _ _).1] at hA
        rw [(toPoly_cf_cons _ _).2] at hB
        rw [Address.reached_cons_last, List.length_map, List.length_range,
          show e + 2 - 1 = e + 1 by omega] at hL
        have hu0 : (s.drop e).headD 0 ≠ 0 := by
          rw [← getD_zero_headD, Origami.drop_getD, Nat.add_zero]; exact he
        have hulen : (s.drop e).length = N - e := by rw [List.length_drop, hs]
        have hvlen : (Origami.crease (s.drop e)).length = N - e := by
          rw [Origami.crease_length_hub, hulen]
        have hrl : ((Origami.crease (s.drop e)).drop (e + 2)).length = N - 2 * e - 2 := by
          rw [List.length_drop, hvlen]; omega
        have hv0 : (Origami.crease (s.drop e)).getD 0 0 ≠ 0 := by
          rw [Origami.crease_eq_series, crease_coeff _ hu0 0 (by omega),
            PowerSeries.coeff_zero_eq_constantCoeff_apply, PowerSeries.constantCoeff_inv, toPS_constantCoeff]
          exact inv_ne_zero hu0
        obtain ⟨hB'ne, hA'B', hB'deg, hL'N, hdiv'⟩ := ih _ (by omega) _ hrl j _ _ _ rfl rfl rfl
        generalize toPoly (cf ((Origami.continuedFractionOf
          ((Origami.crease (s.drop e)).drop (e + 2))).take j)).1 = A' at hA hB hA'B' hdiv'
        generalize toPoly (cf ((Origami.continuedFractionOf
          ((Origami.crease (s.drop e)).drop (e + 2))).take j)).2 = B' at hA hB hB'ne hA'B' hB'deg hdiv'
        generalize (Address.reached ((Origami.continuedFractionOf
          ((Origami.crease (s.drop e)).drop (e + 2))).take j)).getLast?.getD 0 = L' at hL hB'deg hL'N hdiv'
        set v := Origami.crease (s.drop e) with hvdef
        set Q := toPoly ((List.range (e + 2)).map fun m => v.getD (e + 1 - m) 0) with hQdef
        have hQc : Q.coeff (e + 1) ≠ 0 := by
          rwa [hQdef, toPoly_coeff, Origami.range_map_getD _ _ (by omega), Nat.sub_self]
        have hQdeg : Q.natDegree = e + 1 :=
          Polynomial.natDegree_eq_of_le_of_coeff_ne_zero
            ((toPoly_natDegree_le _).trans (by simp)) hQc
        have hQne : Q ≠ 0 := fun h0 => hQc (by rw [h0, Polynomial.coeff_zero])
        have hQrefl : Polynomial.reflect (e + 1) Q = toPoly (v.take (e + 2)) := by
          ext i
          rw [Polynomial.coeff_reflect, hQdef, toPoly_coeff, toPoly_coeff]
          by_cases hi : i ≤ e + 1
          · rw [Polynomial.revAt_le hi, Origami.range_map_getD _ _ (by omega),
              Origami.take_getD _ (by omega), show e + 1 - (e + 1 - i) = i by omega]
          · rw [Polynomial.revAt_eq_self_of_lt (by omega), List.getD_eq_default _ _ (by simp; omega),
              List.getD_eq_default _ _ (by simp; omega)]
        have hV : ((Polynomial.reflect (e + 1) Q : Polynomial ℚ) : PowerSeries ℚ) +
            PowerSeries.X ^ (e + 2) * toPS (v.drop (e + 2)) = toPS v := by
          unfold toPS
          rw [hQrefl, toPoly_take_drop v (e + 2) (by omega)]
          push_cast
          ring
        have hS : toPS s = PowerSeries.X ^ e * toPS (s.drop e) := by
          have h0 : toPoly (s.take e) = 0 := toPoly_eq_zero_of_forall _ fun x hx => by
            obtain ⟨i, hi, rfl⟩ := List.getElem_of_mem hx
            rw [List.length_take] at hi
            rw [List.getElem_take, ← List.getD_eq_getElem _ 0 (by omega)]
            exact hz i (by omega)
          unfold toPS
          rw [toPoly_take_drop s e (by omega), h0, zero_add]
          push_cast
          ring
        obtain ⟨E, hE⟩ := crease_spec (s.drop e) hu0
        have hUV : (1 : PowerSeries ℚ) = toPS (s.drop e) * toPS v +
            PowerSeries.X ^ (s.drop e).length * (E : PowerSeries ℚ) := by
          have h1 := congrArg (fun f : Polynomial ℚ => (f : PowerSeries ℚ)) hE
          simp only [Polynomial.coe_one, Polynomial.coe_add, Polynomial.coe_mul, Polynomial.coe_pow,
            Polynomial.coe_X] at h1
          rw [h1, hvdef, Origami.crease_eq_series]
          rfl
        have hA'lt : A'.degree < (L' : WithBot ℕ) := by
          rw [← hB'deg, ← Polynomial.degree_eq_natDegree hB'ne]; exact hA'B'
        have hQB : (Q * B').degree = ((e + 1 + L' : ℕ) : WithBot ℕ) := by
          rw [Polynomial.degree_eq_natDegree (mul_ne_zero hQne hB'ne),
            Polynomial.natDegree_mul hQne hB'ne, hQdeg, hB'deg]
        have hAQB : A'.degree < (Q * B').degree := by
          rw [hQB]; exact lt_of_lt_of_le hA'lt (by exact_mod_cast (by omega : L' ≤ e + 1 + L'))
        have hBdeg : (A' + Q * B').degree = ((e + 1 + L' : ℕ) : WithBot ℕ) := by
          rw [Polynomial.degree_add_eq_right_of_degree_lt hAQB, hQB]
        have hBne : A' + Q * B' ≠ 0 := by
          intro h0
          rw [h0, Polynomial.degree_zero] at hBdeg
          exact WithBot.bot_ne_coe hBdeg
        have hBnat : (A' + Q * B').natDegree = e + 1 + L' :=
          Polynomial.natDegree_eq_of_degree_eq_some hBdeg
        subst hA hB hL
        refine ⟨hBne, ?_, hBnat, by omega, fun M hM hρ => ?_⟩
        · rw [hBdeg, Polynomial.degree_eq_natDegree hB'ne, hB'deg]
          exact_mod_cast (by omega : L' < e + 1 + L')
        obtain ⟨K, hK⟩ := hdiv' M (by omega) hρ
        have hr1 : Polynomial.reflect (e + 1 + L' - 1) B' =
            Polynomial.X ^ e * Polynomial.reflect L' B' := by
          rw [show e + 1 + L' - 1 = L' + e by omega]
          exact Origami.reflect_add_eq_X_pow_mul B' L' e (by omega)
        have hr2 : Polynomial.reflect (e + 1 + L') (Q * B') =
            Polynomial.reflect (e + 1) Q * Polynomial.reflect L' B' :=
          Polynomial.reflect_mul Q B' (by omega) (by omega)
        have hr3 : Polynomial.reflect (e + 1 + L') A' =
            Polynomial.X ^ (e + 2) * Polynomial.reflect (L' - 1) A' := by
          by_cases hA'0 : A' = 0
          · rw [hA'0, Polynomial.reflect_zero, Polynomial.reflect_zero, mul_zero]
          · have hnat : A'.natDegree < L' := (Polynomial.natDegree_lt_iff_degree_lt hA'0).mpr hA'lt
            rw [show e + 1 + L' = L' - 1 + (e + 2) by omega]
            exact Origami.reflect_add_eq_X_pow_mul A' (L' - 1) (e + 2) (by omega)
        rw [hr1, Polynomial.reflect_add, hr2, hr3]
        push_cast
        obtain ⟨t, ht⟩ : ∃ t, e + (s.drop e).length = 2 * (e + 1 + L') + M + t :=
          ⟨e + (s.drop e).length - (2 * (e + 1 + L') + M), by rw [hulen]; omega⟩
        have hp1 : (PowerSeries.X : PowerSeries ℚ) ^ (2 * (e + 1 + L') + M) * PowerSeries.X ^ t =
            PowerSeries.X ^ e * PowerSeries.X ^ (s.drop e).length := by
          rw [← pow_add, ← pow_add, ht]
        have hp2 : (PowerSeries.X : PowerSeries ℚ) ^ (2 * (e + 1 + L') + M) =
            PowerSeries.X ^ e * PowerSeries.X ^ (e + 2) * PowerSeries.X ^ (2 * L' + M) := by
          rw [← pow_add, ← pow_add]
          congr 1
          omega
        refine ⟨PowerSeries.X ^ t * ((Polynomial.reflect L' B' : Polynomial ℚ) : PowerSeries ℚ) *
          (E : PowerSeries ℚ) - K * toPS (s.drop e), ?_⟩
        linear_combination
          (-(PowerSeries.X ^ (e + 2) * ((Polynomial.reflect (L' - 1) A' : Polynomial ℚ) : PowerSeries ℚ) +
            ((Polynomial.reflect (e + 1) Q : Polynomial ℚ) : PowerSeries ℚ) *
              ((Polynomial.reflect L' B' : Polynomial ℚ) : PowerSeries ℚ))) * hS +
          (-(PowerSeries.X ^ (e + 2) * PowerSeries.X ^ e * toPS (s.drop e))) * hK +
          (-(((Polynomial.reflect L' B' : Polynomial ℚ) : PowerSeries ℚ) * PowerSeries.X ^ e *
            toPS (s.drop e))) * hV +
          (PowerSeries.X ^ e * ((Polynomial.reflect L' B' : Polynomial ℚ) : PowerSeries ℚ)) * hUV +
          (-(((Polynomial.reflect L' B' : Polynomial ℚ) : PowerSeries ℚ) * (E : PowerSeries ℚ))) * hp1 +
          (K * toPS (s.drop e)) * hp2

/-- remainder
      Euclid's first j quotients' word (start 0/1, 1/0), L = last order reached, m ≤ |s|
      remainder ρ, step j, ρ's first m - 2L entries 0 => word's first m terms = s's first m -/
theorem wordOnGiven_take_continuedFractionOf_rest (s : List ℚ) (j m : ℕ) (hm : m ≤ s.length)
    (hρ : ∀ n < m - 2 * (Address.reached ((Origami.continuedFractionOf s).take j)).getLast?.getD 0,
      ((((Origami.division s).take j).getLast?.map Prod.snd).getD s).getD n 0 = 0) :
    wordOnGiven ((Origami.continuedFractionOf s).take j) m = s.take m := by
  obtain ⟨hB, hAB, hdeg, hlen, hdiv⟩ := cf_take_series s.length s rfl j _ _ _ rfl rfl rfl
  obtain ⟨K, hK⟩ := hdiv _ (by omega) hρ
  unfold wordOnGiven Origami.convergents
  apply eq_of_getD _ _ (by rw [read_length, List.length_take]; omega)
  intro n hn
  rw [read_length] at hn
  rw [read_getD_reflect _ _ m n hB hAB hn, hdeg, Origami.take_getD _ hn]
  generalize (Address.reached ((Origami.continuedFractionOf s).take j)).getLast?.getD 0 = L at hdeg hlen hK ⊢
  generalize toPoly (cf ((Origami.continuedFractionOf s).take j)).1 = A at hAB hK ⊢
  generalize toPoly (cf ((Origami.continuedFractionOf s).take j)).2 = B at hB hAB hdeg hK ⊢
  have hB0 : PowerSeries.constantCoeff ((Polynomial.reflect L B : Polynomial ℚ) : PowerSeries ℚ) ≠ 0 := by
    rw [Polynomial.constantCoeff_coe, Polynomial.coeff_reflect, Polynomial.revAt_le (Nat.zero_le _),
      Nat.sub_zero, ← hdeg, Polynomial.coeff_natDegree]
    exact Polynomial.leadingCoeff_ne_zero.mpr hB
  have e1 : ((Polynomial.reflect (L - 1) A : Polynomial ℚ) : PowerSeries ℚ) =
      ((Polynomial.reflect L B : Polynomial ℚ) : PowerSeries ℚ) * toPS s +
        PowerSeries.X ^ (2 * L + (m - 2 * L)) * K := by
    linear_combination hK
  rw [e1, add_mul, mul_comm ((Polynomial.reflect L B : Polynomial ℚ) : PowerSeries ℚ) (toPS s), mul_assoc,
    PowerSeries.mul_inv_cancel _ hB0, mul_one, map_add, mul_assoc, PowerSeries.coeff_X_pow_mul',
    ite_eq_right (by omega), add_zero, toPS_coeff]

/-- Euclid's first j quotients' word (start 0/1, 1/0), m ≤ 2 × last order reached => word's first m terms = s's first m
      every list s, every j -/
theorem wordOnGiven_take_continuedFractionOf (s : List ℚ) (j m : ℕ)
    (hm : m ≤ 2 * (Address.reached ((Origami.continuedFractionOf s).take j)).getLast?.getD 0) :
    wordOnGiven ((Origami.continuedFractionOf s).take j) m = s.take m := by
  have hlen := (cf_take_series s.length s rfl j _ _ _ rfl rfl rfl).2.2.2.1
  exact wordOnGiven_take_continuedFractionOf_rest s j m (by omega) fun n hn => absurd hn (by omega)

/-- Whole word
      m ≤ 2 × last order reached => word's first m terms = s's first m
      every list s -/
theorem wordOnGiven_continuedFractionOf (s : List ℚ) (m : ℕ)
    (hm : m ≤ 2 * (Address.reached (Origami.continuedFractionOf s)).getLast?.getD 0) :
    wordOnGiven (Origami.continuedFractionOf s) m = s.take m := by
  have h := wordOnGiven_take_continuedFractionOf s (Origami.continuedFractionOf s).length m
    (by rwa [List.take_of_length_le (le_refl _)])
  rwa [List.take_of_length_le (le_refl _)] at h

/-- Whole word, remainder
      m ≤ |s|
      division's last remainder ρ (none: s), ρ's first m - 2L entries 0, L = last order reached => word's first m terms = s's first m -/
theorem wordOnGiven_continuedFractionOf_rest (s : List ℚ) (m : ℕ) (hm : m ≤ s.length)
    (hρ : ∀ n < m - 2 * (Address.reached (Origami.continuedFractionOf s)).getLast?.getD 0,
      (((Origami.division s).getLast?.map Prod.snd).getD s).getD n 0 = 0) :
    wordOnGiven (Origami.continuedFractionOf s) m = s.take m := by
  have hlen : (Origami.continuedFractionOf s).length = (Origami.division s).length := List.length_map _
  have h := wordOnGiven_take_continuedFractionOf_rest s (Origami.continuedFractionOf s).length m hm
    (by rwa [List.take_of_length_le (le_refl _), hlen, List.take_of_length_le (le_refl _)])
  rwa [List.take_of_length_le (le_refl _)] at h

end Node

/-! ## 6. Zero-crease windows: Hankel zeros (hub) + zero crease = Hankel zero
      bound 2K ≤ 32 label terms -/

namespace Address

/-- ॐ.2,-1,0.1,1,0,0|3
      division's word skips orders 3
      no other order ≤ 3: zero crease = Hankel zero -/
theorem fc_3846c615de7c14f3_crease :
    skipped (Origami.continuedFractionOf (fc_425a21ed7ad84152_terms.map fun x => (x : Rat))) 3 = [3] :=
  (hdet_zeros_eq_skipped fc_425a21ed7ad84152_terms 3 (by decide +kernel)).symm.trans
    fc_3846c615de7c14f3_zeros

/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6
      division's word skips orders 3, 6
      no other order ≤ 6: zero crease = Hankel zero -/
theorem fc_a58ca771106530ff_crease :
    skipped (Origami.continuedFractionOf (fc_a58ca771106530ff_terms.map fun x => (x : Rat))) 6 = [3, 6] :=
  (hdet_zeros_eq_skipped fc_a58ca771106530ff_terms 6 (by decide +kernel)).symm.trans
    fc_a58ca771106530ff_zeros

/-- ॐ.0,3,0,-4/3,0,1/3….1,0|2,4,5
      division's word skips orders 2, 4, 5
      no other order ≤ 5: zero crease = Hankel zero -/
theorem fc_42e24c4306baef14_crease :
    skipped (Origami.continuedFractionOf (fc_91e24b7055219c37_terms.map fun x => (x : Rat))) 5 = [2, 4, 5] :=
  (hdet_zeros_eq_skipped fc_91e24b7055219c37_terms 5 (by decide +kernel)).symm.trans
    fc_42e24c4306baef14_zeros

/-- ॐ.1,0|2,3,5
      division's word skips orders 2, 3, 5
      no other order ≤ 5: zero crease = Hankel zero -/
theorem fc_618426fff905e8ff_crease :
    skipped (Origami.continuedFractionOf (fc_618426fff905e8ff_terms.map fun x => (x : Rat))) 5 = [2, 3, 5] :=
  (hdet_zeros_eq_skipped fc_618426fff905e8ff_terms 5 (by decide +kernel)).symm.trans
    fc_618426fff905e8ff_zeros

/-- ॐ.(0,1).1,0|2,3
      division's word skips orders 2, 3
      no other order ≤ 3: zero crease = Hankel zero -/
theorem fc_acd5a1c54cd23304_crease :
    skipped (Origami.continuedFractionOf (fc_acd5a1c54cd23304_terms.map fun x => (x : Rat))) 3 = [2, 3] :=
  (hdet_zeros_eq_skipped fc_acd5a1c54cd23304_terms 3 (by decide +kernel)).symm.trans
    fc_acd5a1c54cd23304_zeros

/-- ॐ.1,0|2,3,5.1,0|2,6
      division's word skips orders 2, 6
      no other order ≤ 6: zero crease = Hankel zero -/
theorem fc_0e04cd616d5645f4_crease :
    skipped (Origami.continuedFractionOf (fc_0e04cd616d5645f4_terms.map fun x => (x : Rat))) 6 = [2, 6] :=
  (hdet_zeros_eq_skipped fc_0e04cd616d5645f4_terms 6 (by decide +kernel)).symm.trans
    fc_0e04cd616d5645f4_zeros

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2: division's word skips orders 2
      no other order ≤ 2: zero crease = Hankel zero -/
theorem fc_517788a1087624d4_crease :
    skipped (Origami.continuedFractionOf (fc_517788a1087624d4_terms.map fun x => (x : Rat))) 2 = [2] :=
  (hdet_zeros_eq_skipped fc_517788a1087624d4_terms 2 (by decide +kernel)).symm.trans
    fc_517788a1087624d4_zeros

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2.1,0|2,3: division's word skips orders 2, 3
      no other order ≤ 3: zero crease = Hankel zero -/
theorem fc_d0f56bc9f95fb106_crease :
    skipped (Origami.continuedFractionOf (fc_d0f56bc9f95fb106_terms.map fun x => (x : Rat))) 3 = [2, 3] :=
  (hdet_zeros_eq_skipped fc_d0f56bc9f95fb106_terms 3 (by decide +kernel)).symm.trans
    fc_d0f56bc9f95fb106_zeros

/-- ॐ.2,-1,0.1,2,5,12,9,30….1,1,-2,0|3
      division's word skips orders 3
      no other order ≤ 3: zero crease = Hankel zero -/
theorem fc_56fd90302f35a5b6_crease :
    skipped (Origami.continuedFractionOf (fc_56fd90302f35a5b6_terms.map fun x => (x : Rat))) 3 = [3] :=
  (hdet_zeros_eq_skipped fc_56fd90302f35a5b6_terms 3 (by decide +kernel)).symm.trans
    fc_56fd90302f35a5b6_zeros

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.-1×-2,-7,26/7,-4/49,79/7,-126|5,6…: division's word skips orders 5, 6
      no other order ≤ 6: zero crease = Hankel zero -/
theorem fc_0ac4d1c5bdd69d45_crease :
    skipped (Origami.continuedFractionOf (fc_0ac4d1c5bdd69d45_terms.map fun x => (x : Rat))) 6 = [5, 6] :=
  (hdet_zeros_eq_skipped fc_0ac4d1c5bdd69d45_terms 6 (by decide +kernel)).symm.trans
    fc_0ac4d1c5bdd69d45_zeros

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3: division's word skips orders 3
      no other order ≤ 3: zero crease = Hankel zero -/
theorem fc_027a2919a0af532a_crease :
    skipped (Origami.continuedFractionOf (fc_027a2919a0af532a_terms.map fun x => (x : Rat))) 3 = [3] :=
  (hdet_zeros_eq_skipped fc_027a2919a0af532a_terms 3 (by decide +kernel)).symm.trans
    fc_027a2919a0af532a_zeros

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3: division's word skips orders 3
      no other order ≤ 3: zero crease = Hankel zero -/
theorem fc_0b48b08728bd58d6_crease :
    skipped (Origami.continuedFractionOf (fc_0b48b08728bd58d6_terms.map fun x => (x : Rat))) 3 = [3] :=
  (hdet_zeros_eq_skipped fc_0b48b08728bd58d6_terms 3 (by decide +kernel)).symm.trans
    fc_0b48b08728bd58d6_zeros

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3.0×|1: division's word skips orders 1
      no other order ≤ 1: zero crease = Hankel zero -/
theorem fc_bc4fc2c36e9665a4_crease :
    skipped (Origami.continuedFractionOf (fc_bc4fc2c36e9665a4_terms.map fun x => (x : Rat))) 1 = [1] :=
  (hdet_zeros_eq_skipped fc_bc4fc2c36e9665a4_terms 1 (by decide +kernel)).symm.trans
    fc_bc4fc2c36e9665a4_zeros

/-- ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025….0×|1,2,3,4,5,6: division's word skips orders 1, 2, 3, 4, 5, 6
      no other order ≤ 6: zero crease = Hankel zero -/
theorem fc_1a38ea1ac203827a_crease :
    skipped (Origami.continuedFractionOf (fc_1a38ea1ac203827a_terms.map fun x => (x : Rat))) 6 = [1, 2, 3, 4, 5, 6] :=
  (hdet_zeros_eq_skipped fc_1a38ea1ac203827a_terms 6 (by decide +kernel)).symm.trans
    fc_1a38ea1ac203827a_zeros

/-- ॐ.1.1,(1,2).2,0|2,5
      division's word skips orders 2, 5
      no other order ≤ 5: zero crease = Hankel zero -/
theorem fc_ac46834c855d5ae2_crease :
    skipped (Origami.continuedFractionOf (fc_ac46834c855d5ae2_terms.map fun x => (x : Rat))) 5 = [2, 5] :=
  (hdet_zeros_eq_skipped fc_ac46834c855d5ae2_terms 5 (by decide +kernel)).symm.trans
    fc_ac46834c855d5ae2_zeros

/-- ॐ.1,0|2,3,5.2,2,(2,1).3,0|2,5
      division's word skips orders 2, 5
      no other order ≤ 5: zero crease = Hankel zero -/
theorem fc_dbe82fe9083facd9_crease :
    skipped (Origami.continuedFractionOf (fc_dbe82fe9083facd9_terms.map fun x => (x : Rat))) 5 = [2, 5] :=
  (hdet_zeros_eq_skipped fc_dbe82fe9083facd9_terms 5 (by decide +kernel)).symm.trans
    fc_dbe82fe9083facd9_zeros

/-- ॐ.1.1,(1,2).-1×3,0|2,5: division's word skips orders 2, 5
      no other order ≤ 5: zero crease = Hankel zero -/
theorem fc_2c87dfbdecacc530_crease :
    skipped (Origami.continuedFractionOf (fc_2c87dfbdecacc530_terms.map fun x => (x : Rat))) 5 = [2, 5] :=
  (hdet_zeros_eq_skipped fc_2c87dfbdecacc530_terms 5 (by decide +kernel)).symm.trans
    fc_2c87dfbdecacc530_zeros

/-- ॐ.1.1,(1,2).-1×5,-5,0,0|3: division's word skips orders 3
      no other order ≤ 3: zero crease = Hankel zero -/
theorem fc_7104821ac067b336_crease :
    skipped (Origami.continuedFractionOf (fc_7104821ac067b336_terms.map fun x => (x : Rat))) 3 = [3] :=
  (hdet_zeros_eq_skipped fc_7104821ac067b336_terms 3 (by decide +kernel)).symm.trans
    fc_7104821ac067b336_zeros

/-- ॐ.1.1,(1,2).7,-14,-1/2,-1/4,1/2,0|4
      division's word skips orders 4
      no other order ≤ 4: zero crease = Hankel zero -/
theorem fc_96abc2975683e048_crease :
    skipped (Origami.continuedFractionOf (fc_96abc2975683e048_terms.map fun x => (x : Rat))) 4 = [4] :=
  (hdet_zeros_eq_skipped fc_96abc2975683e048_terms 4 (by decide +kernel)).symm.trans
    fc_96abc2975683e048_zeros

/-- ॐ.1.1,(1,2).9,-27,-10/9,-73/81,460/657,-243/5329|5…: division's word skips orders 5
      no other order ≤ 5: zero crease = Hankel zero -/
theorem fc_570f2062aaa24ff0_crease :
    skipped (Origami.continuedFractionOf (fc_570f2062aaa24ff0_terms.map fun x => (x : Rat))) 5 = [5] :=
  (hdet_zeros_eq_skipped fc_570f2062aaa24ff0_terms 5 (by decide +kernel)).symm.trans
    fc_570f2062aaa24ff0_zeros

/-- ॐ.1.1,(1,2).-1×11,-44,-7/4,-29/16,79/116,-236/841|6…: division's word skips orders 6
      no other order ≤ 6: zero crease = Hankel zero -/
theorem fc_f78a6082a6541fd7_crease :
    skipped (Origami.continuedFractionOf (fc_f78a6082a6541fd7_terms.map fun x => (x : Rat))) 6 = [6] :=
  (hdet_zeros_eq_skipped fc_f78a6082a6541fd7_terms 6 (by decide +kernel)).symm.trans
    fc_f78a6082a6541fd7_zeros

end Address

/-! ## 7. Node windows: convergent's terms (m = 2 × last order reached), J̇ J̇ = identity
      word = Euclid's quotients -/

namespace Node

open SunyaAxiom.Series

/-- ॐ.1.1,1,0,0|3
      word(0/1, 1/0) = 38 terms
      J̇ J̇ = identity -/
theorem fc_425a21ed7ad84152_node :
    wordOnGiven Origami.q_A000041 38 = Origami.A000041.take 38 ∧
    Origami.crease (Origami.crease Origami.A000041) = Origami.A000041 := by
  have hq : Origami.continuedFractionOf Origami.A000041 = Origami.q_A000041 := beq_iff_eq.mp Origami.cf_A000041
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25…
      word(0/1, 1/0) = 22 terms
      J̇ J̇ = identity -/
theorem fc_f2bbc733aa0ad32a_node :
    wordOnGiven Origami.q_A000203 22 = Origami.A000203.take 22 ∧
    Origami.crease (Origami.crease Origami.A000203) = Origami.A000203 := by
  have hq : (Origami.continuedFractionOf Origami.A000203).take Origami.q_A000203.length = Origami.q_A000203 :=
    beq_iff_eq.mp Origami.cf_A000203
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_take_continuedFractionOf _ _ _ (by rw [hq]; decide +kernel)

/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6
      word(0/1, 1/0) = 36 terms
      J̇ J̇ = identity -/
theorem fc_a58ca771106530ff_node :
    wordOnGiven Origami.q_A008638 36 = Origami.A008638.take 36 ∧
    Origami.crease (Origami.crease Origami.A008638) = Origami.A008638 := by
  have hq : (Origami.continuedFractionOf Origami.A008638).take Origami.q_A008638.length = Origami.q_A008638 :=
    beq_iff_eq.mp Origami.cf_A008638
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_take_continuedFractionOf _ _ _ (by rw [hq]; decide +kernel)

/-- ॐ.0,1,0.1,0|2,4,5
      word(0/1, 1/0) = 38 terms
      J̇ J̇ = identity -/
theorem fc_91e24b7055219c37_node :
    wordOnGiven Origami.q_A000009 38 = Origami.A000009.take 38 ∧
    Origami.crease (Origami.crease Origami.A000009) = Origami.A000009 := by
  have hq : Origami.continuedFractionOf Origami.A000009 = Origami.q_A000009 := beq_iff_eq.mp Origami.cf_A000009
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.0,1,0.1,0|2,4,5.1,3,-2,-13/3,8/13,-23/507…
      word(0/1, 1/0) = 18 terms
      J̇ J̇ = identity -/
theorem fc_7159c767b3c7c7ba_node :
    wordOnGiven Origami.q_A000593 18 = Origami.A000593.take 18 ∧
    Origami.crease (Origami.crease Origami.A000593) = Origami.A000593 := by
  have hq : (Origami.continuedFractionOf Origami.A000593).take Origami.q_A000593.length = Origami.q_A000593 :=
    beq_iff_eq.mp Origami.cf_A000593
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_take_continuedFractionOf _ _ _ (by rw [hq]; decide +kernel)

/-- ॐ.1,0|2,3,5.2,2,(2,1)
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_8774def2a4c0a410_node :
    wordOnGiven Origami.q_A000984 40 = Origami.A000984.take 40 ∧
    Origami.crease (Origami.crease Origami.A000984) = Origami.A000984 := by
  have hq : Origami.continuedFractionOf Origami.A000984 = Origami.q_A000984 := beq_iff_eq.mp Origami.cf_A000984
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.1.1,(1,2)
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_4660df366cb2a7cf_node :
    wordOnGiven Origami.q_A000108 40 = Origami.A000108.take 40 ∧
    Origami.crease (Origami.crease Origami.A000108) = Origami.A000108 := by
  have hq : Origami.continuedFractionOf Origami.A000108 = Origami.q_A000108 := beq_iff_eq.mp Origami.cf_A000108
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.1,1,-1,-1,1.1,1,3,4,5,9…
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_a51c736d77ac7606_node :
    wordOnGiven Origami.q_A000142 40 = Origami.A000142.take 40 ∧
    Origami.crease (Origami.crease Origami.A000142) = Origami.A000142 := by
  have hq : Origami.continuedFractionOf Origami.A000142 = Origami.q_A000142 := beq_iff_eq.mp Origami.cf_A000142
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.2,-1,0.1,2,5,12,9,30…
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_ead222adfa619582_node :
    wordOnGiven Origami.q_A001147 40 = Origami.A001147.take 40 ∧
    Origami.crease (Origami.crease Origami.A001147) = Origami.A001147 := by
  have hq : Origami.continuedFractionOf Origami.A001147 = Origami.q_A001147 := beq_iff_eq.mp Origami.cf_A001147
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.2.1,1/3,1,4/15,1,9/35…
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_b1d671d7c5b48c8f_node :
    wordOnGiven Origami.q_nu 40 = Origami.nu.take 40 ∧
    Origami.crease (Origami.crease Origami.nu) = Origami.nu := by
  have hq : Origami.continuedFractionOf Origami.nu = Origami.q_nu := beq_iff_eq.mp Origami.cf_nu
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.0,1,0.0,1/3,0,4/15,0,9/35…
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_0e9360b3ff014138_node :
    wordOnGiven Origami.q_nu0 40 = Origami.nu0.take 40 ∧
    Origami.crease (Origami.crease Origami.nu0) = Origami.nu0 := by
  have hq : Origami.continuedFractionOf Origami.nu0 = Origami.q_nu0 := beq_iff_eq.mp Origami.cf_nu0
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.1.(2,1)
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_e9a4696cf1dd2dee_node :
    wordOnGiven Origami.q_A000108_1 40 = Origami.A000108_1.take 40 ∧
    Origami.crease (Origami.crease Origami.A000108_1) = Origami.A000108_1 := by
  have hq : Origami.continuedFractionOf Origami.A000108_1 = Origami.q_A000108_1 :=
    beq_iff_eq.mp Origami.cf_A000108_1
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.(0,1).(1)
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_1d0cb4e0eb914ada_node :
    wordOnGiven Origami.q_A001006 40 = Origami.A001006.take 40 ∧
    Origami.crease (Origami.crease Origami.A001006) = Origami.A001006 := by
  have hq : Origami.continuedFractionOf Origami.A001006 = Origami.q_A001006 := beq_iff_eq.mp Origami.cf_A001006
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.(0,1)
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_9c31f8246d0a0889_node :
    wordOnGiven Origami.q_A126120 40 = Origami.A126120.take 40 ∧
    Origami.crease (Origami.crease Origami.A126120) = Origami.A126120 := by
  have hq : Origami.continuedFractionOf Origami.A126120 = Origami.q_A126120 := beq_iff_eq.mp Origami.cf_A126120
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.(0,1).0,1/4,0,1/4,0,1/4…
      word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_39b4af439e940e01_node :
    wordOnGiven Origami.q_omegaS 40 = Origami.omegaS.take 40 ∧
    Origami.crease (Origami.crease Origami.omegaS) = Origami.omegaS := by
  have hq : Origami.continuedFractionOf Origami.omegaS = Origami.q_omegaS := beq_iff_eq.mp Origami.cf_omegaS
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4…: word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_9b26c7c4d6ada267_node :
    wordOnGiven Origami.q_G1 40 = Origami.G1.take 40 ∧
    Origami.crease (Origami.crease Origami.G1) = Origami.G1 := by
  have hq : Origami.continuedFractionOf Origami.G1 = Origami.q_G1 := beq_iff_eq.mp Origami.cf_G1
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-- ॐ.1/4×1.1,1/4,1,1/4,1,1/4…: word(0/1, 1/0) = 40 terms
      J̇ J̇ = identity -/
theorem fc_118a069c291bad4b_node :
    wordOnGiven Origami.q_G3 40 = Origami.G3.take 40 ∧
    Origami.crease (Origami.crease Origami.G3) = Origami.G3 := by
  have hq : Origami.continuedFractionOf Origami.G3 = Origami.q_G3 := beq_iff_eq.mp Origami.cf_G3
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf _ _ (by rw [hq]; decide +kernel)

/-! ### Closed words: remainder 0 => convergent's terms, remainder form, every window term -/

/-- ॐ
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_15275231f3c4420a_node :
    wordOnGiven Origami.q_A000007 40 = Origami.A000007.take 40 ∧
    Origami.crease (Origami.crease Origami.A000007) = Origami.A000007 := by
  have hq : Origami.continuedFractionOf Origami.A000007 = Origami.q_A000007 := beq_iff_eq.mp Origami.cf_A000007
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.1
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_b7b79e297b41e924_node :
    wordOnGiven Origami.q_A000012 40 = Origami.A000012.take 40 ∧
    Origami.crease (Origami.crease Origami.A000012) = Origami.A000012 := by
  have hq : Origami.continuedFractionOf Origami.A000012 = Origami.q_A000012 := beq_iff_eq.mp Origami.cf_A000012
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.2,-1,0
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_7e2bcc477f6e3397_node :
    wordOnGiven Origami.q_A000027 40 = Origami.A000027.take 40 ∧
    Origami.crease (Origami.crease Origami.A000027) = Origami.A000027 := by
  have hq : Origami.continuedFractionOf Origami.A000027 = Origami.q_A000027 := beq_iff_eq.mp Origami.cf_A000027
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.3,-3,-1/3,-1/9,1/3
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_6bbad133f0ca1498_node :
    wordOnGiven Origami.q_A000217_1 40 = Origami.A000217_1.take 40 ∧
    Origami.crease (Origami.crease Origami.A000217_1) = Origami.A000217_1 := by
  have hq : Origami.continuedFractionOf Origami.A000217_1 = Origami.q_A000217_1 :=
    beq_iff_eq.mp Origami.cf_A000217_1
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.4,-6,-2/3,-5/18,4/15,-3/50…
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_564be8ee90ad24af_node :
    wordOnGiven Origami.q_A000292_1 40 = Origami.A000292_1.take 40 ∧
    Origami.crease (Origami.crease Origami.A000292_1) = Origami.A000292_1 := by
  have hq : Origami.continuedFractionOf Origami.A000292_1 = Origami.q_A000292_1 :=
    beq_iff_eq.mp Origami.cf_A000292_1
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.5,-10,-1,-1/2,1/5,-7/50…
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_c6660992a2531b93_node :
    wordOnGiven Origami.q_A000332_4 40 = Origami.A000332_4.take 40 ∧
    Origami.crease (Origami.crease Origami.A000332_4) = Origami.A000332_4 := by
  have hq : Origami.continuedFractionOf Origami.A000332_4 = Origami.q_A000332_4 :=
    beq_iff_eq.mp Origami.cf_A000332_4
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.1,1,-1,-1,1
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_9360ff1a05944f48_node :
    wordOnGiven Origami.q_A008619 40 = Origami.A008619.take 40 ∧
    Origami.crease (Origami.crease Origami.A008619) = Origami.A008619 := by
  have hq : Origami.continuedFractionOf Origami.A008619 = Origami.q_A008619 := beq_iff_eq.mp Origami.cf_A008619
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.1,1,0,-1,1,-1…
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_45795df48720ea91_node :
    wordOnGiven Origami.q_A001399 40 = Origami.A001399.take 40 ∧
    Origami.crease (Origami.crease Origami.A001399) = Origami.A001399 := by
  have hq : Origami.continuedFractionOf Origami.A001399 = Origami.q_A001399 := beq_iff_eq.mp Origami.cf_A001399
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.0,3,0,-4/3,0,1/3…
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_5ccbb1847230d2b5_node :
    wordOnGiven Origami.q_oddM 40 = Origami.oddM.take 40 ∧
    Origami.crease (Origami.crease Origami.oddM) = Origami.oddM := by
  have hq : Origami.continuedFractionOf Origami.oddM = Origami.q_oddM := beq_iff_eq.mp Origami.cf_oddM
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.2
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_7bd26ef3d2fb1dd3_node :
    wordOnGiven Origami.q_A000079 40 = Origami.A000079.take 40 ∧
    Origami.crease (Origami.crease Origami.A000079) = Origami.A000079 := by
  have hq : Origami.continuedFractionOf Origami.A000079 = Origami.q_A000079 := beq_iff_eq.mp Origami.cf_A000079
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.1,1,0
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_98191cddc4103f21_node :
    wordOnGiven Origami.q_A000045_1 40 = Origami.A000045_1.take 40 ∧
    Origami.crease (Origami.crease Origami.A000045_1) = Origami.A000045_1 := by
  have hq : Origami.continuedFractionOf Origami.A000045_1 = Origami.q_A000045_1 :=
    beq_iff_eq.mp Origami.cf_A000045_1
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.3,-4,-1
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_c87aae48acd64f5e_node :
    wordOnGiven Origami.q_A005408 40 = Origami.A005408.take 40 ∧
    Origami.crease (Origami.crease Origami.A005408) = Origami.A005408 := by
  have hq : Origami.continuedFractionOf Origami.A005408 = Origami.q_A005408 := beq_iff_eq.mp Origami.cf_A005408
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.4,-7,-8/7,-8/49,1/7
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_06e55eb03c51f8ab_node :
    wordOnGiven Origami.q_A000290_1 40 = Origami.A000290_1.take 40 ∧
    Origami.crease (Origami.crease Origami.A000290_1) = Origami.A000290_1 := by
  have hq : Origami.continuedFractionOf Origami.A000290_1 = Origami.q_A000290_1 :=
    beq_iff_eq.mp Origami.cf_A000290_1
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.2,-2,-1
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_4d1c1eab982e1d23_node :
    wordOnGiven Origami.q_A040000 40 = Origami.A040000.take 40 ∧
    Origami.crease (Origami.crease Origami.A040000) = Origami.A040000 := by
  have hq : Origami.continuedFractionOf Origami.A040000 = Origami.q_A040000 := beq_iff_eq.mp Origami.cf_A040000
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

/-- ॐ.5,-11,-15/11,-49/121,31/539,-176/2401…
      word(0/1, 1/0) = 40 terms, closed word
      J̇ J̇ = identity -/
theorem fc_ae2b9818e018ab0e_node :
    wordOnGiven Origami.q_A000330_1 40 = Origami.A000330_1.take 40 ∧
    Origami.crease (Origami.crease Origami.A000330_1) = Origami.A000330_1 := by
  have hq : Origami.continuedFractionOf Origami.A000330_1 = Origami.q_A000330_1 :=
    beq_iff_eq.mp Origami.cf_A000330_1
  refine ⟨?_, series_crease_crease _ (by decide +kernel)⟩
  rw [← hq]
  exact wordOnGiven_continuedFractionOf_rest _ _ (by decide +kernel) (by decide +kernel)

end Node

/-! # Address section, moved part
Address section's declarations citing moved windows: rows' aliases, folds, nodes. -/

namespace Address

open Origami (polyAdd polyMul)

/-- ॐ.1.1,1,0,0|3
      division's word skips orders 3
      no other order ≤ 3: zero crease = Hankel zero -/
alias fc_425a21ed7ad84152_crease := fc_3846c615de7c14f3_crease

/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6.1,1,0,0|3
      division's word skips orders 3
      no other order ≤ 3: zero crease = Hankel zero -/
alias fc_51407692203cc330_crease := fc_3846c615de7c14f3_crease

/-- ॐ.0,1,0.1,0|2,4,5
      division's word skips orders 2, 4, 5
      no other order ≤ 5: zero crease = Hankel zero -/
alias fc_91e24b7055219c37_crease := fc_42e24c4306baef14_crease

/-- ॐ.1,0|2,3,5.1,0|2,3
      division's word skips orders 2, 3
      no other order ≤ 3: zero crease = Hankel zero -/
alias fc_02ba68339ddf206f_crease := fc_acd5a1c54cd23304_crease

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3.1,0|2,3: division's word skips orders 2, 3
      no other order ≤ 3: zero crease = Hankel zero -/
alias fc_7d405b3a0e77e4bf_crease := fc_acd5a1c54cd23304_crease

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….1.1.1,0|2,6: division's word skips orders 2, 6
      no other order ≤ 6: zero crease = Hankel zero -/
alias fc_ce76232da9c3d2fe_crease := fc_0e04cd616d5645f4_crease

end Address

namespace Proved

/-- ॐ.1
      `Origami.step01_binomialTransform` -/
alias fc_b7b79e297b41e924_Origami_step01_binomialTransform := Origami.step01_binomialTransform

/-- ॐ.1.2,-1,0
      `Origami.step02_partialSums` -/
alias fc_3d8172727659608d_Origami_step02_partialSums := Origami.step02_partialSums

/-- ॐ.2,-1,0.1,1,0,0|3
      `Origami.step03_eulerTransform` -/
alias fc_3846c615de7c14f3_Origami_step03_eulerTransform := Origami.step03_eulerTransform

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25…
      `Origami.step04_logDerivative` -/
alias fc_f2bbc733aa0ad32a_Origami_step04_logDerivative := Origami.step04_logDerivative

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….2,-1,0
      `Origami.step05_moebiusInversion` -/
alias fc_43cbb7d4a052de64_Origami_step05_moebiusInversion := Origami.step05_moebiusInversion

/-- ॐ.2,-1,0.3,-3,-1/3,-1/9,1/3
      `Origami.step06_partialSums` -/
alias fc_7125d3d1ff12c172_Origami_step06_partialSums := Origami.step06_partialSums

/-- ॐ.3,-3,-1/3,-1/9,1/3.4,-6,-2/3,-5/18,4/15,-3/50…
      `Origami.step07_partialSums` -/
alias fc_cce1c97e62d227aa_Origami_step07_partialSums := Origami.step07_partialSums

/-- ॐ.4,-6,-2/3,-5/18,4/15,-3/50….5,-10,-1,-1/2,1/5,-7/50…: `Origami.step08_partialSums` -/
alias fc_d4b12d59ddc574f8_Origami_step08_partialSums := Origami.step08_partialSums

/-- ॐ.1.1,1,-1,-1,1
      `Origami.step09_timesEulerFactors` -/
alias fc_8e3d9dd3142f148c_Origami_step09_timesEulerFactors := Origami.step09_timesEulerFactors

/-- ॐ.1,1,-1,-1,1.1,1,0,-1,1,-1…
      `Origami.step10_timesEulerFactors` -/
alias fc_e6fbe5b7b6845433_Origami_step10_timesEulerFactors := Origami.step10_timesEulerFactors

/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6
      `Origami.step11_timesEulerFactors` -/
alias fc_a58ca771106530ff_Origami_step11_timesEulerFactors := Origami.step11_timesEulerFactors

/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6.1,1,0,0|3
      `Origami.step12_timesEulerFactors` -/
alias fc_51407692203cc330_Origami_step12_timesEulerFactors := Origami.step12_timesEulerFactors

/-- ॐ.0,3,0,-4/3,0,1/3….1,0|2,4,5
      `Origami.step13_eulerTransform` -/
alias fc_42e24c4306baef14_Origami_step13_eulerTransform := Origami.step13_eulerTransform

/-- ॐ.0,1,0.1,0|2,4,5.1,3,-2,-13/3,8/13,-23/507…
      `Origami.step14_logDerivative` -/
alias fc_7159c767b3c7c7ba_Origami_step14_logDerivative := Origami.step14_logDerivative

/-- ॐ.0,1,0.1,0|2,4,5.1,3,-2,-13/3,8/13,-23/507….0,3,0,-4/3,0,1/3…: `Origami.step15_moebiusInversion` -/
alias fc_52063c1948345066_Origami_step15_moebiusInversion := Origami.step15_moebiusInversion

/-- ॐ.1.2
      `Origami.step16_binomialTransform` -/
alias fc_d426e4f2d725070f_Origami_step16_binomialTransform := Origami.step16_binomialTransform

/-- ॐ.1,0|2,3,5.1,1,0
      `Origami.step17_antidiagonalSums` -/
alias fc_3299ff066e7876c8_Origami_step17_antidiagonalSums := Origami.step17_antidiagonalSums

/-- ॐ.1,0|2,3,5.2,2,(2,1)
      `Origami.step18_centralDiagonal` -/
alias fc_8774def2a4c0a410_Origami_step18_centralDiagonal := Origami.step18_centralDiagonal

/-- ॐ.1,0|2,3,5.2,2,(2,1).1,(1,2)
      `Origami.step19_divideByNPlusOne` -/
alias fc_7a3f4ebefdbe5edc_Origami_step19_divideByNPlusOne := Origami.step19_divideByNPlusOne

/-- ॐ.2,-1,0.1,1,3,4,5,9…
      `Origami.step20_partialProducts` -/
alias fc_24e59e28b3fe4185_Origami_step20_partialProducts := Origami.step20_partialProducts

/-- ॐ.1,1,-1,-1,1.1,1,3,4,5,9….3,-4,-1
      `Origami.step21_jacobiAlphas` -/
alias fc_c22b9a9a325422cf_Origami_step21_jacobiAlphas := Origami.step21_jacobiAlphas

/-- ॐ.3,-4,-1.1,2,5,12,9,30…
      `Origami.step22_partialProducts` -/
alias fc_48863e144795bbbc_Origami_step22_partialProducts := Origami.step22_partialProducts

/-- ॐ.1,1,-1,-1,1.1,1,3,4,5,9….4,-7,-8/7,-8/49,1/7
      `Origami.step23_jacobiBetas` -/
alias fc_8f47ac224eea0ef8_Origami_step23_jacobiBetas := Origami.step23_jacobiBetas

/-- ॐ.1.1,(1,2)
      `Origami.step24_sfractionMoments` -/
alias fc_4660df366cb2a7cf_Origami_step24_sfractionMoments := Origami.step24_sfractionMoments

/-- ॐ.2,-1,0.1,2,5,12,9,30…
      `Origami.step25_sfractionMoments` -/
alias fc_ead222adfa619582_Origami_step25_sfractionMoments := Origami.step25_sfractionMoments

/-- ॐ.1,1,-1,-1,1.1,1,3,4,5,9…
      `Origami.step26_sfractionMoments` -/
alias fc_a51c736d77ac7606_Origami_step26_sfractionMoments := Origami.step26_sfractionMoments

/-- ॐ.3,-4,-1.1,1,3,4,5,9…
      `Origami.step27_charpolyRowsAre` -/
alias fc_224c59806dcc8b19_Origami_step27_charpolyRowsAre := Origami.step27_charpolyRowsAre

/-- ॐ.3,-4,-1.1,-2,-5/2,1/4,27/2,-184…
      `Origami.step27_charpolyRowsAre` -/
alias fc_7f6784b2f0fad2af_Origami_step27_charpolyRowsAre := Origami.step27_charpolyRowsAre

/-- ॐ.2.1,1/3,1,4/15,1,9/35…
      `Origami.step28_divideByNPlusOne` -/
alias fc_b1d671d7c5b48c8f_Origami_step28_divideByNPlusOne := Origami.step28_divideByNPlusOne

/-- ॐ.2.1,1/3,1,4/15,1,9/35….1/3,5/9,-1/75,111/625,-1247/6475,12120/67081….1,1/3,1,4/15,1,9/35…: `Origami.step29_sfractionMoments` -/
alias fc_29b650de48f6715d_Origami_step29_sfractionMoments := Origami.step29_sfractionMoments

/-- ॐ.2.1,1/3,1,4/15,1,9/35….0,1/3,0,4/15,0,9/35…
      `Origami.step30_binomialInverse` -/
alias fc_82ee3c3e8b6271d9_Origami_step30_binomialInverse := Origami.step30_binomialInverse

/-- ॐ.0,1,0.0,1/3,0,4/15,0,9/35….1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539….0,1/3,0,4/15,0,9/35…: `Origami.step31_charpolyRowsAre` -/
alias fc_7f94671030168207_Origami_step31_charpolyRowsAre := Origami.step31_charpolyRowsAre

/-- ॐ.0,1,0.0,1/3,0,4/15,0,9/35….1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539….0,1,-1,-2,-1,-7/2…: `Origami.step31_charpolyRowsAre` -/
alias fc_25d415a9f8afc61b_Origami_step31_charpolyRowsAre := Origami.step31_charpolyRowsAre

/-- ॐ.1.1,(1,2).(1)
      `Origami.step32_binomialInverse` -/
alias fc_7b1665781a45a622_Origami_step32_binomialInverse := Origami.step32_binomialInverse

/-- ॐ.(0,1).(1).(0,1)
      `Origami.step33_binomialInverse` -/
alias fc_8a784cc5646ee302_Origami_step33_binomialInverse := Origami.step33_binomialInverse

/-- ॐ.(0,1).0,1/4,0,1/4,0,1/4…
      `Origami.step34_divideByTwoPow` -/
alias fc_39b4af439e940e01_Origami_step34_divideByTwoPow := Origami.step34_divideByTwoPow

/-- ॐ.1.2,-2,-1
      `Origami.step35_adjacentSums` -/
alias fc_8bc1ce4a3d8cba37_Origami_step35_adjacentSums := Origami.step35_adjacentSums

/-- ॐ.2,-2,-1.3,-4,-1
      `Origami.step36_partialSums` -/
alias fc_9b076224ad1b44d1_Origami_step36_partialSums := Origami.step36_partialSums

/-- ॐ.3,-4,-1.4,-7,-8/7,-8/49,1/7
      `Origami.step37_partialSums` -/
alias fc_ae36b88cb7ce21bb_Origami_step37_partialSums := Origami.step37_partialSums

/-- ॐ.4,-7,-8/7,-8/49,1/7.5,-11,-15/11,-49/121,31/539,-176/2401…: `Origami.step38_partialSums` -/
alias fc_4b1a794c9eec8c36_Origami_step38_partialSums := Origami.step38_partialSums

/-- ॐ.1,0|2,3,5.2,2,(2,1).1,1/2,1,1/4,1,1/4…
      `Origami.step39_divideByTwoPow` -/
alias fc_2e9f28a9f11d22a0_Origami_step39_divideByTwoPow := Origami.step39_divideByTwoPow

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4…: `Origami.step40_poleAtTwo` -/
alias fc_9b26c7c4d6ada267_Origami_step40_poleAtTwo := Origami.step40_poleAtTwo

/-- ॐ.1/2×1/2,1/4,1/2.2,-2,-1: `Origami.step40_poleAtTwo` -/
alias fc_dcd7aa278f50b61d_Origami_step40_poleAtTwo := Origami.step40_poleAtTwo

/-- ॐ.1.1,(1,2).1,1/4,1,1/4,1,1/4…
      `Origami.step41_divideByTwoPow` -/
alias fc_4159093e9b1c5a3b_Origami_step41_divideByTwoPow := Origami.step41_divideByTwoPow

/-- ॐ.1/4×1.1,1/4,1,1/4,1,1/4…: `Origami.step42_poleAtTwo` -/
alias fc_118a069c291bad4b_Origami_step42_poleAtTwo := Origami.step42_poleAtTwo

/-- ॐ.1/4×1.4,-7,-8/7,-8/49,1/7: `Origami.step42_poleAtTwo` -/
alias fc_1c6dbde24348fdce_Origami_step42_poleAtTwo := Origami.step42_poleAtTwo

/-- ॐ.(0,1).1,0|2,3
      `Origami.step43_alternateBetaRows` -/
alias fc_acd5a1c54cd23304_Origami_step43_alternateBetaRows := Origami.step43_alternateBetaRows

/-- ॐ.(0,1).1,0|2,3.(2,1)
      `Origami.step44_rowSums` -/
alias fc_be6d1c41a801695e_Origami_step44_rowSums := Origami.step44_rowSums

/-- ॐ.1,0|2,3,5.1,0|2,3
      `Origami.step45_dressedLoops` -/
alias fc_02ba68339ddf206f_Origami_step45_dressedLoops := Origami.step45_dressedLoops

end Proved

/-! # Axiom Verification Report: every theorem's axioms ⊆ `propext`, `Classical.choice`, `Quot.sound`
      one line each theorem -/

#axiom_report
