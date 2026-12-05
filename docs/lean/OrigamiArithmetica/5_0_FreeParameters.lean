/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
/-
# Origami Arithmetica · Free parameters

Standard Model, Table 1 lines 1–37, each line's arithmetic
Lean 4 theorems
proof file: `free_parameters.pdf`
lines 38–48, ΛCDM: `6_0_BigBang.lean`

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«5_0_FreeParameters»
  output: axiom report alone
  error: false statement

## Lineage
  imports: 4_0_EveryLength
  next: 6_0_BigBang

## Terms
  lock      (m, n), Gaussian integer m + ni
  word      Euclid's division's quotients
  spinor    (a, b), a² + b² = p
  reading   rule, lock ↦ fraction
            ratio m/n; angle n²/(m² + n²); coupling 2mn/(m² + n²); Z pole (m − n)/(4m)

## One block each table line
  lock's word (remainder 0)
  reading, cross-multiplied
  printed letters' word
  given: letters = Axiom Ś's word, given 1/0 (`0_0_Sunya.lean`)
  spinors' product = lock
  norm = factors' product

## Lock derived
  1σ window = input (`input_<row>_window`)
  window = row's formula, printed values' ends (`input_<row>_printed`)
  fraction tree's descent = least window fraction (`<row>_descent`, `0_0_Sunya.lean`)
  Z pole: joint rule `zpole_joint`
  ckm_13: joint rule, sin 2β exact: one radical √(N₁₃ N_δ), signs, squares (`ckm_13_joint`)

## β block
  one-loop slopes, QCD, QED; photon loop law
  `alpha_mz_os`, `alpha_mz`: running's decision
  chain: seed `A000012`; crease J̇ (A₂ = 2 − J̇); `4_0_EveryLength.lean`'s steps 18, 36
  running's brackets: computed here, depth 8, ⊂ typed brackets
    `running_os_inside`, `running_ms_inside`, `running_fit_inside`
    three S-fractions, chain's letters: ln (`c_nu` halved), π (`beta_nu0`), √ (seed `A000012`)
    truncations interlace, every depth (`0_0_Sunya.lean`'s `sTrunc_between`)
    reading: fractions = ln, π, √; interval steps carry inclusion; one-loop function rising

## Imported
  spin rule (Gross 1998)
  input: charges, colours, masses, hadrons
  input, running: c, R∞, A_r(e), h/m, A_r (Cs, Rb), M_Z, MS-bar shift, two-loop, three-loop terms
  input, windows: printed values, standard uncertainties

## Sections
  0_0_Sunya.lean  rule, every lock; each later coupling line: one instance
  alpha        lock (1150813, 4199), 1/alpha = 662194096285/4832263787
  alpha_mz     lock (1791, 7), 1/alpha = 1603865/12537
  alpha_mz_os  lock (2063, 8), 1/alpha = 4256033/33008
  sw_onshell   lock (69, 37), sin^2 theta = 1369/6130
  sw_msbar     lock (31, 17), sin^2 theta = 289/1250
  zpole        lock (230, 17), sin^2 theta_eff = 213/920
  alpha_s      lock (17, 1), alpha_s = 17/145
  beta         one-loop slopes, QCD, QED; photon loop law; running α
  lambda       lock (77, 5), lambda = 385/2977
  y_e          lock (1362849, 2), y = 5451396/1857357396805
  y_mu         lock (105459, 32), y = 6749376/11121601705
  y_tau        lock (3723, 19), y = 70737/6930545
  y_u          lock (156147, 1), y = 156147/12190942805
  y_d          lock (73000, 1), y = 146000/5329000001
  y_s          lock (3721, 1), y = 3721/6922921
  y_c          lock (273, 1), y = 273/37265
  y_b          lock (333, 4), y = 2664/110905
  y_t          lock (8, 7), y = 112/113
  ckm_12       lock (13, 3), sin^2 theta = 9/178
  ckm_23       lock (24, 1), sin^2 theta = 1/577
  ckm_13       lock (266, 1), sin^2 theta = 1/70757; joint rule
  pmns_12      lock (3, 2), sin^2 theta = 4/13
  pmns_23      lock (10, 11), sin^2 theta = 121/221
  pmns_13      lock (20, 3), sin^2 theta = 9/409
  dm2_ratio    lock (1, 32), x = 1/32
  nu_scale     lock (7009145198050, 1), y = 14018290396100/49128116407347373723802501
  mu_e         lock (183817, 889), x = 183817/889
  tau_e        lock (6955, 2), x = 6955/2
  d_u          lock (9, 4), x = 9/4
  proton       lock (8310427, 4526), x = 8310427/4526
  spinors      each odd prime factor p, once: Hermite–Serret's descent; each spinor's norm
  factors      each factor prime (35)
  printed      each window = row's formula, printed values' ends
  last         aliases, statements `free_parameters.pdf` cites (`0_0_Sunya.lean`, `4_0_EveryLength.lean`)
  checksum     every theorem's axioms

## Proof style
  `decide`: kernel evaluates closed integer statement
  `norm_num`: primes

## Workflow Delineation
* Author: Sambuddha Sarkar.
  Computation, Śūnya conjecture and axiom, and the methodology. Definitions, theorems and kernel
  checks formulated, reviewed and validated.
* AI assistance:
  Principal investigation within bounded searches.
  Text, code and computation runs drafted and executed under the author's review.
-/
import OrigamiArithmetica.«4_0_EveryLength»

namespace FreeParameters

open AlphaRoutes (rootNegOne spinorOf spinorZ spinorConj gprod primeFactorsList_of euclidWord gmul treeDescend windowFrom ratioSide angleSide zpoleSide couplingSide ratio_least angle_least
  zpole_least coupling_least locksInside zShiftHolds)

/-! ## 0_0_Sunya.lean: rule, every lock; each later coupling line: one instance -/

/-- t = 1: loop's rule y = (α/2)(1 + y²), every lock (m, n), y = n/m, α/2 = mn/(m² + n²) -/
alias loop_rule := AlphaRoutes.loop_rule

/-! ## factors are prime -/

/-- 2 is prime -/
theorem prime_2 : Nat.Prime 2 := by norm_num

/-- 5 is prime -/
theorem prime_5 : Nat.Prime 5 := by norm_num

/-- 13 is prime -/
theorem prime_13 : Nat.Prime 13 := by norm_num

/-- 17 is prime -/
theorem prime_17 : Nat.Prime 17 := by norm_num

/-- 29 is prime -/
theorem prime_29 : Nat.Prime 29 := by norm_num

/-- 41 is prime -/
theorem prime_41 : Nat.Prime 41 := by norm_num

/-- 53 is prime -/
theorem prime_53 : Nat.Prime 53 := by norm_num

/-- 89 is prime -/
theorem prime_89 : Nat.Prime 89 := by norm_num

/-- 113 is prime -/
theorem prime_113 : Nat.Prime 113 := by norm_num

/-- 173 is prime -/
theorem prime_173 : Nat.Prime 173 := by norm_num

/-- 229 is prime -/
theorem prime_229 : Nat.Prime 229 := by norm_num

/-- 257 is prime -/
theorem prime_257 : Nat.Prime 257 := by norm_num

/-- 293 is prime -/
theorem prime_293 : Nat.Prime 293 := by norm_num

/-- 353 is prime -/
theorem prime_353 : Nat.Prime 353 := by norm_num

/-- 409 is prime -/
theorem prime_409 : Nat.Prime 409 := by norm_num

/-- 449 is prime -/
theorem prime_449 : Nat.Prime 449 := by norm_num

/-- 541 is prime -/
theorem prime_541 : Nat.Prime 541 := by norm_num

/-- 577 is prime -/
theorem prime_577 : Nat.Prime 577 := by norm_num

/-- 613 is prime -/
theorem prime_613 : Nat.Prime 613 := by norm_num

/-- 617 is prime -/
theorem prime_617 : Nat.Prime 617 := by norm_num

/-- 1237 is prime -/
theorem prime_1237 : Nat.Prime 1237 := by norm_num

/-- 1721 is prime -/
theorem prime_1721 : Nat.Prime 1721 := by norm_num

/-- 2473 is prime -/
theorem prime_2473 : Nat.Prime 2473 := by norm_num

/-- 18869 is prime -/
theorem prime_18869 : Nat.Prime 18869 := by norm_num

/-- 26153 is prime -/
theorem prime_26153 : Nat.Prime 26153 := by norm_num

/-- 44221 is prime -/
theorem prime_44221 : Nat.Prime 44221 := by norm_num

/-- 53189 is prime -/
theorem prime_53189 : Nat.Prime 53189 := by norm_num

/-- 248657 is prime -/
theorem prime_248657 : Nat.Prime 248657 := by norm_num

/-- 446561 is prime -/
theorem prime_446561 : Nat.Prime 446561 := by norm_num

/-- 664381 is prime -/
theorem prime_664381 : Nat.Prime 664381 := by norm_num

/-- 2189521 is prime -/
theorem prime_2189521 : Nat.Prime 2189521 := by norm_num

/-- 6922921 is prime -/
theorem prime_6922921 : Nat.Prime 6922921 := by norm_num

set_option maxRecDepth 1000000 in
/-- 2438188561 is prime -/
theorem prime_2438188561 : Nat.Prime 2438188561 := by norm_num

set_option maxRecDepth 1000000 in
/-- 5611348693 is prime -/
theorem prime_5611348693 : Nat.Prime 5611348693 := by norm_num

set_option maxRecDepth 1000000 in
/-- 132438819257 is prime -/
theorem prime_132438819257 : Nat.Prime 132438819257 := by norm_num

/-! ## alpha: lock (1150813, 4199), 1/alpha = 662194096285/4832263787 -/

/-- alpha
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_alpha_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((62500000000000000000000000000000000,
    22040360846869270272607932020652305384961601),
    (3906250000000000000000000000000000, 1377522551240548413753920903899273466119441))

/-- alpha
      window's lock = fraction tree's descent = least window fraction: (1150813, 4199) -/
theorem alpha_descent :
    treeDescend (couplingSide input_alpha_window.1 input_alpha_window.2) 1000 (1, 1) (1, 0) = (1150813, 4199) ∧
      IsLeast (windowFrom (couplingSide input_alpha_window.1 input_alpha_window.2) 1 1) (1150813, 4199) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (1150813, 4199)
      word, remainder 0 -/
theorem alpha_lock :
    euclidWord 16 1150813 4199 = [274, 14, 1, 1, 1, 2, 2, 2, 1, 1, 2] := by decide

/-- lock (1150813, 4199) = Axiom Ś's word, given 1/0 -/
alias alpha_lock_given := AlphaRoutes.node_given

/-- Coupling's rule, inverted
      (m^2 + n^2)/(2mn) = 662194096285/4832263787, cross-multiplied -/
theorem alpha_reading :
    662194096285 * (2 * 1150813 * 4199) = 4832263787 * (1150813 ^ 2 + 4199 ^ 2) := by decide

/-- Euclid, 662194096285/4832263787
      row's 20 printed letters -/
theorem alpha_word :
    euclidWord 25 662194096285 4832263787 = [137, 27, 1, 3, 1, 1, 18, 1, 1, 1, 2, 5, 1, 2, 247, 1, 4, 1, 1, 2] := by decide

/-- 662194096285/4832263787 = Axiom Ś's word, given 1/0 -/
alias alpha_word_given := AlphaRoutes.node_inv_given

/-- Brahmagupta
      lock (1150813, 4199) = spinor product -/
alias alpha_spinors := AlphaRoutes.node_factors

/-- Lock's norm
      prime factors -/
theorem alpha_norm :
    (1150813 ^ 2 + 4199 ^ 2 : ℕ).primeFactorsList = [2, 5, 132438819257] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_5, prime_132438819257⟩ (by decide)

/-! ## alpha_mz: lock (1791, 7), 1/alpha = 1603865/12537 -/

/-- alpha_mz
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_alpha_mz_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((62500000000, 16744733753910427521),
    (62500000000, 16736358900912649441))

/-- alpha_mz
      window's lock = fraction tree's descent = least window fraction: (1791, 7) -/
theorem alpha_mz_descent :
    treeDescend (couplingSide input_alpha_mz_window.1 input_alpha_mz_window.2) 1000 (1, 1) (1, 0) = (1791, 7) ∧
      IsLeast (windowFrom (couplingSide input_alpha_mz_window.1 input_alpha_mz_window.2) 1 1) (1791, 7) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (1791, 7)
      word, remainder 0 -/
theorem alpha_mz_lock : euclidWord 8 1791 7 = [255, 1, 6] := by decide

/-- lock (1791, 7) = Axiom Ś's word, given 1/0 -/
theorem alpha_mz_lock_given :
    SunyaAxiom.Pair.word ([255, 1, 6] : List ℕ) = (1791, 7) := by decide

/-- Coupling's rule, inverted
      (m^2 + n^2)/(2mn) = 1603865/12537, cross-multiplied -/
theorem alpha_mz_reading :
    1603865 * (2 * 1791 * 7) = 12537 * (1791 ^ 2 + 7 ^ 2) := by decide

/-- Euclid, 1603865/12537
      row's 11 printed letters -/
theorem alpha_mz_word :
    euclidWord 16 1603865 12537 = [127, 1, 13, 2, 1, 1, 5, 1, 5, 1, 3] := by decide

/-- 1603865/12537 = Axiom Ś's word, given 1/0 -/
theorem alpha_mz_word_given :
    SunyaAxiom.Pair.word ([127, 1, 13, 2, 1, 1, 5, 1, 5, 1, 3] : List ℕ) = (1603865, 12537) := by decide

/-- Brahmagupta
      lock (1791, 7) = spinor product -/
theorem alpha_mz_spinors :
    gprod [spinorZ 2, spinorConj 5, spinorConj 17, spinorConj 18869] = (1791, 7) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem alpha_mz_norm :
    (1791 ^ 2 + 7 ^ 2 : ℕ).primeFactorsList = [2, 5, 17, 18869] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_5, prime_17, prime_18869⟩ (by decide)

/-! ## alpha_mz_os: lock (2063, 8), 1/alpha = 4256033/33008 -/

/-- alpha_mz_os
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_alpha_mz_os_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((390625, 108038894718976),
    (62500000000, 17272286867802939921))

/-- alpha_mz_os
      window's lock = fraction tree's descent = least window fraction: (2063, 8) -/
theorem alpha_mz_os_descent :
    treeDescend (couplingSide input_alpha_mz_os_window.1 input_alpha_mz_os_window.2) 1000 (1, 1) (1, 0) = (2063, 8) ∧
      IsLeast (windowFrom (couplingSide input_alpha_mz_os_window.1 input_alpha_mz_os_window.2) 1 1) (2063, 8) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (2063, 8)
      word, remainder 0 -/
theorem alpha_mz_os_lock : euclidWord 8 2063 8 = [257, 1, 7] := by decide

/-- lock (2063, 8) = Axiom Ś's word, given 1/0 -/
theorem alpha_mz_os_lock_given :
    SunyaAxiom.Pair.word ([257, 1, 7] : List ℕ) = (2063, 8) := by decide

/-- Coupling's rule, inverted
      (m^2 + n^2)/(2mn) = 4256033/33008, cross-multiplied -/
theorem alpha_mz_os_reading :
    4256033 * (2 * 2063 * 8) = 33008 * (2063 ^ 2 + 8 ^ 2) := by decide

/-- Euclid, 4256033/33008
      row's 10 printed letters -/
theorem alpha_mz_os_word :
    euclidWord 15 4256033 33008 = [128, 1, 15, 1, 1, 19, 1, 8, 1, 4] := by decide

/-- 4256033/33008 = Axiom Ś's word, given 1/0 -/
theorem alpha_mz_os_word_given :
    SunyaAxiom.Pair.word ([128, 1, 15, 1, 1, 19, 1, 8, 1, 4] : List ℕ) = (4256033, 33008) := by decide

/-- Brahmagupta
      lock (2063, 8) = spinor product -/
theorem alpha_mz_os_spinors :
    gprod [spinorZ 1721, spinorConj 2473] = (2063, 8) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem alpha_mz_os_norm :
    (2063 ^ 2 + 8 ^ 2 : ℕ).primeFactorsList = [1721, 2473] :=
  primeFactorsList_of (by decide) ⟨prime_1721, prime_2473⟩ (by decide)

/-! ## sw_onshell: lock (69, 37), sin^2 theta = 1369/6130 -/

/-- sw_onshell
      1σ window, sin²θ = n²/(m² + n²): low end, high end
      input -/
def input_sw_onshell_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((185549931077, 831486835881),
    (185870397897, 831559786201))

/-- sw_onshell
      window's lock = fraction tree's descent = least window fraction: (69, 37) -/
theorem sw_onshell_descent :
    treeDescend (angleSide input_sw_onshell_window.1 input_sw_onshell_window.2) 1000 (0, 1) (1, 0) = (69, 37) ∧
      IsLeast (windowFrom (angleSide input_sw_onshell_window.1 input_sw_onshell_window.2) 0 1) (69, 37) :=
  angle_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (69, 37)
      word, remainder 0 -/
theorem sw_onshell_lock : euclidWord 10 69 37 = [1, 1, 6, 2, 2] := by decide

/-- lock (69, 37) = Axiom Ś's word, given 1/0 -/
theorem sw_onshell_lock_given :
    SunyaAxiom.Pair.word ([1, 1, 6, 2, 2] : List ℕ) = (69, 37) := by decide

/-- Angle's rule
      n^2/(m^2 + n^2) = 1369/6130, cross-multiplied -/
theorem sw_onshell_reading :
    1369 * (69 ^ 2 + 37 ^ 2) = 6130 * 37 ^ 2 := by decide

/-- Euclid, 1369/6130
      row's 10 printed letters -/
theorem sw_onshell_word :
    euclidWord 15 1369 6130 = [0, 4, 2, 10, 1, 2, 1, 1, 2, 3] := by decide

/-- 1369/6130 = Axiom Ś's word, given 1/0 -/
theorem sw_onshell_word_given :
    SunyaAxiom.Pair.word ([0, 4, 2, 10, 1, 2, 1, 1, 2, 3] : List ℕ) = (1369, 6130) := by decide

/-- Brahmagupta
      lock (69, 37) = spinor product -/
theorem sw_onshell_spinors :
    gprod [spinorZ 2, spinorZ 5, spinorConj 613] = (69, 37) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem sw_onshell_norm :
    (69 ^ 2 + 37 ^ 2 : ℕ).primeFactorsList = [2, 5, 613] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_5, prime_613⟩ (by decide)

/-! ## sw_msbar: lock (31, 17), sin^2 theta = 289/1250 -/

/-- sw_msbar
      1σ window, sin²θ = n²/(m² + n²): low end, high end
      input -/
def input_sw_msbar_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((5779, 25000),
    (2891, 12500))

/-- sw_msbar
      window's lock = fraction tree's descent = least window fraction: (31, 17) -/
theorem sw_msbar_descent :
    treeDescend (angleSide input_sw_msbar_window.1 input_sw_msbar_window.2) 1000 (0, 1) (1, 0) = (31, 17) ∧
      IsLeast (windowFrom (angleSide input_sw_msbar_window.1 input_sw_msbar_window.2) 0 1) (31, 17) :=
  angle_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (31, 17)
      word, remainder 0 -/
theorem sw_msbar_lock : euclidWord 10 31 17 = [1, 1, 4, 1, 2] := by decide

/-- lock (31, 17) = Axiom Ś's word, given 1/0 -/
theorem sw_msbar_lock_given :
    SunyaAxiom.Pair.word ([1, 1, 4, 1, 2] : List ℕ) = (31, 17) := by decide

/-- Angle's rule
      n^2/(m^2 + n^2) = 289/1250, cross-multiplied -/
theorem sw_msbar_reading : 289 * (31 ^ 2 + 17 ^ 2) = 1250 * 17 ^ 2 := by decide

/-- Euclid, 289/1250
      row's 6 printed letters -/
theorem sw_msbar_word :
    euclidWord 11 289 1250 = [0, 4, 3, 13, 2, 3] := by decide

/-- 289/1250 = Axiom Ś's word, given 1/0 -/
theorem sw_msbar_word_given :
    SunyaAxiom.Pair.word ([0, 4, 3, 13, 2, 3] : List ℕ) = (289, 1250) := by decide

/-- Brahmagupta
      lock (31, 17) = spinor product -/
theorem sw_msbar_spinors :
    gprod [spinorZ 2, spinorConj 5, spinorConj 5, spinorConj 5, spinorConj 5, (0, 1)] = (31, 17) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem sw_msbar_norm :
    (31 ^ 2 + 17 ^ 2 : ℕ).primeFactorsList = [2, 5, 5, 5, 5] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_5, prime_5, prime_5, prime_5⟩ (by decide)

/-! ## zpole: lock (230, 17), sin^2 theta_eff = 213/920 -/

/-- zpole
      1σ window, sin²θ_eff = (m − n)/(4m): low end, high end
      input -/
def input_zpole_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((5787, 25000),
    (579, 2500))

/-- zpole
      window's lock = fraction tree's descent = least window fraction: (27, 2)
      row's lock: joint rule -/
theorem zpole_descent :
    treeDescend (zpoleSide input_zpole_window.1 input_zpole_window.2) 1000 (0, 1) (1, 0) = (27, 2) ∧
      IsLeast (windowFrom (zpoleSide input_zpole_window.1 input_zpole_window.2) 0 1) (27, 2) :=
  zpole_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- zpole
      PDG's second link, effective = MS-bar + shift
      shift's 1σ window
      input -/
def input_zpole_shift : (ℕ × ℕ) × (ℕ × ℕ) := ((63, 200000), (13, 40000))

/-- zpole
      window's reduced fractions, height m·n ≤ 3910 (row's lock's height): 9 -/
theorem zpole_inside :
    locksInside (zpoleSide input_zpole_window.1 input_zpole_window.2) 3910 = [(27, 2), (95, 7), (122, 9), (149, 11), (163, 12), (176, 13), (203, 15), (217, 16), (230, 17)] := by
  decide +kernel

/-- zpole
      row's lock = first window lock, height order, shift held: sin²θ_eff − vm ∈ shift's window, vm = sw_msbar's lock (31, 17)'s sin²θ = 17²/(31² + 17²): (230, 17) -/
theorem zpole_joint : (locksInside (zpoleSide input_zpole_window.1 input_zpole_window.2) 3910).find?
    (zShiftHolds (17 ^ 2, 31 ^ 2 + 17 ^ 2) input_zpole_shift.1 input_zpole_shift.2) = some (230, 17) := by
  rw [zpole_inside]
  decide +kernel

/-- Euclid, lock (230, 17)
      word, remainder 0 -/
theorem zpole_lock : euclidWord 9 230 17 = [13, 1, 1, 8] := by decide

/-- lock (230, 17) = Axiom Ś's word, given 1/0 -/
theorem zpole_lock_given :
    SunyaAxiom.Pair.word ([13, 1, 1, 8] : List ℕ) = (230, 17) := by decide

/-- Z pole's rule
      (m - n)/(4m) = 213/920, cross-multiplied -/
theorem zpole_reading : 213 * (4 * 230) = 920 * (230 - 17) := by decide

/-- Same lock's coupling
      2mn/(m^2 + n^2) = 7820/53189, cross-multiplied -/
theorem zpole_asymmetry :
    7820 * (230 ^ 2 + 17 ^ 2) = 53189 * (2 * 230 * 17) := by decide

/-- Euclid, 213/920
      row's 7 printed letters -/
theorem zpole_word : euclidWord 12 213 920 = [0, 4, 3, 7, 1, 1, 4] := by decide

/-- 213/920 = Axiom Ś's word, given 1/0 -/
theorem zpole_word_given :
    SunyaAxiom.Pair.word ([0, 4, 3, 7, 1, 1, 4] : List ℕ) = (213, 920) := by decide

/-- Brahmagupta
      lock (230, 17) = spinor product -/
theorem zpole_spinors :
    gprod [spinorZ 53189] = (230, 17) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem zpole_norm :
    (230 ^ 2 + 17 ^ 2 : ℕ).primeFactorsList = [53189] :=
  primeFactorsList_of (by decide) prime_53189 (by decide)

/-! ## alpha_s: lock (17, 1), alpha_s = 17/145 -/

/-- alpha_s
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_alpha_s_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((1880301880081, 10000000000000000),
    (1998607065841, 10000000000000000))

/-- alpha_s
      window's lock = fraction tree's descent = least window fraction: (17, 1) -/
theorem alpha_s_descent :
    treeDescend (couplingSide input_alpha_s_window.1 input_alpha_s_window.2) 1000 (1, 1) (1, 0) = (17, 1) ∧
      IsLeast (windowFrom (couplingSide input_alpha_s_window.1 input_alpha_s_window.2) 1 1) (17, 1) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (17, 1)
      word, remainder 0 -/
theorem alpha_s_lock : euclidWord 6 17 1 = [17] := by decide

/-- lock (17, 1) = Axiom Ś's word, given 1/0 -/
theorem alpha_s_lock_given :
    SunyaAxiom.Pair.word ([17] : List ℕ) = (17, 1) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 17/145, cross-multiplied -/
theorem alpha_s_reading :
    17 * (17 ^ 2 + 1 ^ 2) = 145 * (2 * 17 * 1) := by decide

/-- Euclid, 17/145
      row's 5 printed letters -/
theorem alpha_s_word : euclidWord 10 17 145 = [0, 8, 1, 1, 8] := by decide

/-- 17/145 = Axiom Ś's word, given 1/0 -/
theorem alpha_s_word_given :
    SunyaAxiom.Pair.word ([0, 8, 1, 1, 8] : List ℕ) = (17, 145) := by decide

/-- Brahmagupta
      lock (17, 1) = spinor product -/
theorem alpha_s_spinors :
    gprod [spinorZ 2, spinorZ 5, spinorZ 29, (0, -1)] = (17, 1) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem alpha_s_norm :
    (17 ^ 2 + 1 ^ 2 : ℕ).primeFactorsList = [2, 5, 29] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_5, prime_29⟩ (by decide)

/-! ## beta: one-loop slopes, QCD, QED
      photon loop law
      running α, `alpha_mz_os`, `alpha_mz`: seed `A000012`, crease J̇ (A₂ = 2 − J̇), steps 18, 36
      input: charges, colours, masses, hadrons (two printed evaluations: 0.02760, 0.02783)
      compared: PDG's direct MS-bar 127.930(8) ⊂ running's bracket
      running's brackets computed: `running_os_inside`, `running_ms_inside`, `running_fit_inside` -/

open SunyaAxiom in
/-- Cartan matrix A₂ := 2 − J
      J = `0_0_Sunya.lean`'s crease = Dynkin adjacency: ((2, −1), (−1, 2)) = simple roots' Gram matrix -/
def cartanA2 : M2 := ⟨2 * M2.one.a - J.a, 2 * M2.one.b - J.b, 2 * M2.one.c - J.c, 2 * M2.one.d - J.d⟩

open SunyaAxiom in
/-- adjugate A₂ := 2 + J: ((2, 1), (1, 2)) = det A₂ · A₂⁻¹: fundamental weights' Gram matrix, scaled -/
def adjA2 : M2 := ⟨2 * M2.one.a + J.a, 2 * M2.one.b + J.b, 2 * M2.one.c + J.c, 2 * M2.one.d + J.d⟩

/-- det A₂ = 3 -/
theorem cartan_det : cartanA2.det = 3 := by decide

/-- A₂ · adj A₂ = det A₂ · I
      = (2 − J)(2 + J) = 4 − J J, J J = 1 (`J_mul_J`) -/
theorem cartan_inverse :
    SunyaAxiom.M2.mul cartanA2 adjA2 = ⟨cartanA2.det, 0, 0, cartanA2.det⟩ := by decide

/-- A₂ = 2 − J, adj A₂ = 2 + J: J = `0_0_Sunya.lean`'s crease = A₂'s Dynkin adjacency
      entries ((2, −1), (−1, 2)), ((2, 1), (1, 2)) -/
theorem cartan_crease :
    cartanA2 = ⟨2, -1, -1, 2⟩ ∧
    adjA2 = ⟨2, 1, 1, 2⟩ := by decide

/-- chain
      adj A₂ = 2 + J = 2 × 2 Jacobi matrix, letters α = 2, β = 1 = Catalan's tail (`4_0_EveryLength.lean`'s step 24: seed's S-fraction)
      corner, powers k = 0 … 3 = `A000108`.drop 1: 1, 2, 5, 14 -/
theorem cartan_catalan :
    (List.range 4).map (fun k => ((SunyaAxiom.M2.pow adjA2 k).a : ℚ)) = (Origami.A000108.drop 1).take 4 := by
  decide +kernel

/-- 2 × 2 edge, k = 4: corner 41, Catalan 42 -/
theorem cartan_catalan_edge :
    (SunyaAxiom.M2.pow adjA2 4).a = 41 ∧
    Origami.A000108.getD 5 0 = 42 := by decide +kernel

/-- Gram form
      uᵀ g v -/
def gram (g : SunyaAxiom.M2) (u v : ℤ × ℤ) : ℤ := u.1 * (g.a * v.1 + g.b * v.2) + u.2 * (g.c * v.1 + g.d * v.2)

/-- A₂'s positive roots, simple-root coordinates
      α₁, α₂, α₁ + α₂ -/
def posRootsA2 : List (ℤ × ℤ) := [(1, 0), (0, 1), (1, 1)]

/-- Every root
      norm 2 -/
theorem root_norms :
    posRootsA2.map (fun r => gram cartanA2 r r) = [2, 2, 2] := by decide

/-- index
      T(R) = Σ weights' norms / (2 rank), rank 2
      adjoint: weights = roots, both signs: C_A = T(adj) -/
def casimirA2 : ℚ := ((2 * (posRootsA2.map (fun r => gram cartanA2 r r)).sum : ℤ) : ℚ) / (2 * 2)

/-- adjoint's index = 3 = det A₂
      reading: C_A(SU(3)) -/
theorem casimir_su3 : casimirA2 = 3 ∧ casimirA2 = (cartanA2.det : ℚ) := by
  unfold casimirA2; rw [root_norms, cartan_det]; norm_num

/-- fundamental's weights, fundamental-weight coordinates: ω₁, ω₁ − α₁, ω₁ − α₁ − α₂ -/
def weightsFund : List (ℤ × ℤ) := [(1, 0), (-1, 1), (0, -1)]

/-- simple roots = A₂'s rows: weights = ω₁ − rows, one row each step -/
theorem weights_chain : weightsFund = [(1, 0), (1 - cartanA2.a, 0 - cartanA2.b),
    (1 - cartanA2.a - cartanA2.c, 0 - cartanA2.b - cartanA2.d)] := by decide

/-- Each weight
      norm × det A₂ = 2 => norm = (A₂⁻¹)₁₁ = 2/3 -/
theorem weight_norms :
    weightsFund.map (fun w => gram adjA2 w w) = [2, 2, 2] := by decide

/-- chain
      weights' Gram matrix × det A₂ = 3 I − u uᵀ
      u = seed `A000012`'s first 3 terms: 2-simplex -/
theorem weights_simplex : weightsFund.map (fun u => weightsFund.map (fun v => ((gram adjA2 u v : ℤ) : ℚ))) =
    (List.range 3).map (fun i => (List.range 3).map (fun j =>
      (if i = j then (3 : ℚ) else 0) - Origami.A000012.getD i 0 * Origami.A000012.getD j 0)) := by decide +kernel

/-- Fundamental's index
      Σ weights' norms / (2 rank) -/
def indexFund : ℚ := (((weightsFund.map (fun w => gram adjA2 w w)).sum : ℤ) : ℚ) / (cartanA2.det : ℚ) / (2 * 2)

/-- fundamental's index = 1/2
      reading: T_F(SU(3)) -/
theorem index_fundamental : indexFund = 1 / 2 := by
  unfold indexFund; rw [weight_norms, cartan_det]; norm_num

/-- Beta weight B(a, b) := 1 / ((a + b + 1) C(a + b, a)) = Euler B(a + 1, b + 1)
      reading: ∫₀¹ zᵃ (1 − z)ᵇ dz -/
def betaInt (a b : ℕ) : ℚ := 1 / ((a + b + 1 : ℚ) * (Nat.choose (a + b) a))

/-- chain
      diagonal B(k, k) = 1 / ((2k + 1) C(2k, k))
      2k + 1: `A005408`, step 36
      C(2k, k): `A000984`, step 18 -/
theorem beta_central :
    ∀ k : ℕ, betaInt k k = 1 / ((2 * k + 1 : ℚ) * Nat.centralBinom k) := by
  intro k
  simp only [betaInt, Nat.centralBinom, two_mul]

/-- Screening weight
      2 B(1, 1) = 1/3 -/
theorem beta_weight :
    2 * betaInt 1 1 = 1 / 3 := by norm_num [betaInt, Nat.choose]

/-- spin rule (imported: Gross 1998 §3.4; Nielsen 1981): field, spin s, multiplicity m, unit index: (−1)^(2s) m ((2s)² − 2 B(1, 1)) -/
def spinWeight (twoS m : ℕ) : ℚ := (-1) ^ twoS * m * ((twoS : ℚ) ^ 2 - 2 * betaInt 1 1)

/-- vector, m = 1: 11/3 -/
theorem weight_vector :
    spinWeight 2 1 = 11 / 3 := by unfold spinWeight; rw [beta_weight]; norm_num
/-- Dirac fermion, m = 2: two Weyl components: −4/3 -/
theorem weight_dirac :
    spinWeight 1 2 = -4 / 3 := by unfold spinWeight; rw [beta_weight]; norm_num
/-- complex scalar, m = 1: −1/3 = −2 B(1, 1) -/
theorem weight_scalar :
    spinWeight 0 1 = -1 / 3 ∧
    spinWeight 0 1 = -(2 * betaInt 1 1) := by
  unfold spinWeight; rw [beta_weight]; norm_num

/-- one-loop slope
      b₀ = Σ fields' weight × index
      convention: β(g) = −b₀ g³ / (16 π²) -/
def b0 (cA tF nf tS ns : ℚ) : ℚ := spinWeight 2 1 * cA + spinWeight 1 2 * tF * nf + spinWeight 0 1 * tS * ns

/-- slope, A₂'s two indices
      b₀ = 11 − 2 n_f / 3
      reading: QCD, n_f quark flavours -/
theorem b0_qcd : ∀ nf : ℚ, b0 casimirA2 indexFund nf 0 0 = 11 - 2 / 3 * nf := by
  intro nf
  unfold b0
  rw [weight_vector, weight_dirac, weight_scalar.1, casimir_su3.1, index_fundamental]
  ring

/-- Six flavours
      b₀ = 7 -/
theorem b0_qcd_six :
    b0 casimirA2 indexFund 6 0 0 = 7 := by rw [b0_qcd]; norm_num

/-- b₀ > 0 <=> n_f ≤ 16
      reading: asymptotic freedom -/
theorem qcd_free : ∀ nf : ℕ, 0 < b0 casimirA2 indexFund nf 0 0 ↔ nf ≤ 16 := by
  intro nf
  rw [b0_qcd]
  constructor
  · intro h
    by_contra hc
    have : (17 : ℚ) ≤ nf := by exact_mod_cast (show 17 ≤ nf by omega)
    linarith
  · intro h
    have : (nf : ℚ) ≤ 16 := by exact_mod_cast h
    linarith

/-- No vector, one Dirac fermion, index 1
      b₀ = −4/3
      reading: QED, unit charge
      compared: Baikov, Chetyrkin, Kühn, Rittinger 2012, one loop -/
theorem b0_qed : b0 0 1 1 0 0 = -4 / 3 := by
  unfold b0; rw [weight_vector, weight_dirac, weight_scalar.1]; norm_num

/-- chain
      photon loop, unit charge: moments m_j = 30 · 4^j / ((j + 1) A005408(j + 2) A000984(j + 2))
      steps 36, 18
      reading: ∫₀¹ xʲ √(1 − x) (1 + x/2) dx, x = 4m²/s -/
def photonMoments : List ℚ := (List.range 8).map (fun (j : ℕ) =>
  30 * 4 ^ j / (((j : ℚ) + 1) * (Origami.A005408.getD (j + 2) 0 * Origami.A000984.getD (j + 2) 0)))

/-- first 8 moments -/
theorem photon_moments :
    photonMoments = [1, 3/7, 16/63, 40/231, 128/1001, 128/1287, 4096/51051, 3072/46189] := by
  decide +kernel

/-- photon loop, unit charge: moment j, every j
      m_j = 30 · 4^j · B(j + 2, j + 2) / (j + 1) -/
def photonMoment (j : ℕ) : ℚ := 30 * 4 ^ j * betaInt (j + 2) (j + 2) / (j + 1)

/-- first 8 moments = chain's `photonMoments` -/
theorem photon_moment_first :
    (List.range 8).map photonMoment = photonMoments := by
  rw [photon_moments]
  decide +kernel

/-- J-fraction letters, `3_0_Foldcyclopedia.lean`'s fold (`jacobiCoefficients`), 8 moments: α₀ .. α₃, β₁ .. β₃ -/
theorem photon_letters : Origami.jacobiAlphas photonMoments = [3/7, 1161/2387, 330177/666655, 3308403/6648955] ∧
    Origami.jacobiBetas photonMoments = [31/441, 875840/13604877, 3146283/49686325] := by decide +kernel

/-- Photon loop law, t
      velocity, x = 1 − t²: integer polynomial identity (i) -/
theorem law_i :
    ∀ t : ℤ, 3 * t - t ^ 3 - 2 = -((t - 1) ^ 2 * (t + 2)) := by intro t; ring
/-- identity (ii) -/
theorem law_ii :
    ∀ t : ℤ, t * (1 - t) * (t + 2) = (1 + t) * (2 - t ^ 2) - 2 := by intro t; ring
/-- identity (iii)
      next coefficient 1 − 1/2 = 1/2 -/
theorem law_iii : ∀ t : ℤ, t * (t + 2) = (1 + t) ^ 2 - 1 := by intro t; ring
/-- identity (iv), lower
      reading: 0 ≤ 1 − R
      inequality: `law_iv_lower_holds` -/
theorem law_iv_lower :
    ∀ x : ℤ, (1 - x) * (2 + x) ^ 2 - 4 = -(x ^ 2 * (3 + x)) := by intro x; ring
/-- identity (iv), upper
      reading: 1 − R ≤ x²
      inequality: `law_iv_upper_holds` -/
theorem law_iv_upper :
    ∀ x : ℤ, (2 + x) ^ 2 - (4 - 4 * x) * (1 + x) ^ 2 = x ^ 2 * (5 + 4 * x) := by intro x; ring

/-- inequality (iv), lower, 0 ≤ x
      (1 − x)(2 + x)² ≤ 4
      reading: R² ≤ 1, R² = (1 − x)(1 + x/2)² -/
theorem law_iv_lower_holds : ∀ x : ℚ, 0 ≤ x → (1 - x) * (2 + x) ^ 2 ≤ 4 := by
  intro x hx
  have h : (1 - x) * (2 + x) ^ 2 - 4 = -(x ^ 2 * (3 + x)) := by ring
  have h2 : 0 ≤ x ^ 2 * (3 + x) := mul_nonneg (sq_nonneg x) (by linarith)
  linarith

/-- inequality (iv), upper, 0 ≤ x
      (4 − 4x)(1 + x)² ≤ (2 + x)²
      reading: (1 − x²)² ≤ R², x ≤ 1 -/
theorem law_iv_upper_holds :
    ∀ x : ℚ, 0 ≤ x → (4 - 4 * x) * (1 + x) ^ 2 ≤ (2 + x) ^ 2 := by
  intro x hx
  have h : (2 + x) ^ 2 - (4 - 4 * x) * (1 + x) ^ 2 = x ^ 2 * (5 + 4 * x) := by ring
  have h2 : 0 ≤ x ^ 2 * (5 + 4 * x) := mul_nonneg (sq_nonneg x) (by linarith)
  linarith

/-- Law constant
      −(2 B(0, 0) − B(2, 0)) = −5/3
      reading: −∫₀¹ (2 − t²) dt, B(a, 0) = ∫₀¹ zᵃ dz -/
theorem law_constant :
    -(2 * betaInt 0 0 - betaInt 2 0) = -5 / 3 := by norm_num [betaInt, Nat.choose]

/-- light fermions e, μ, τ, u, d, s, c, b
      N_c Q² (charges, colours: input, measured) -/
def lightNcQ2 : List ℚ := [1, 1, 1, 3 * (2 / 3) ^ 2, 3 * (1 / 3) ^ 2, 3 * (1 / 3) ^ 2, 3 * (2 / 3) ^ 2, 3 * (1 / 3) ^ 2]

/-- Σ N_c Q² = 20/3 -/
theorem light_sum : lightNcQ2.sum = 20 / 3 := by norm_num [lightNcQ2]

/-- unit charge −5/3, summed
      (1/3) (5/3) (20/3) = 100/27, PDG eq. 10.21's fermion term -/
theorem msbar_term :
    (1 / 3 : ℚ) * (5 / 3) * lightNcQ2.sum = 100 / 27 := by rw [light_sum]; norm_num

/-- α(M_Z), `alpha_mz_os`, running: 1/α ∈ [128.9237, 128.9513] => α = [0; 128, 1, …] -/
theorem alpha_mz_os_running : ∀ y : ℚ, 1289237 / 10000 ≤ y → y ≤ 1289513 / 10000 →
    128 < y ∧ y < 129 ∧ 1 / 2 < y - 128 ∧ y - 128 < 1 := by
  intro y h1 h2
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- `alpha_mz_os`'s fraction 4256033/33008 ∈ running's bracket -/
theorem alpha_mz_os_inside :
    (1289237 : ℚ) / 10000 ≤ 4256033 / 33008 ∧
    (4256033 : ℚ) / 33008 ≤ 1289513 / 10000 := by
  norm_num

/-- α(M_Z), `alpha_mz` (MS-bar), running, PDG eq. 10.21 route
      hadrons 0.02783 ± 0.00006 (PDG 2024: MS-bar value's input): 1/α ∈ [127.9207, 127.9390] => α = [0; 127, 1, …] -/
theorem alpha_mz_running : ∀ y : ℚ, 1279207 / 10000 ≤ y → y ≤ 1279390 / 10000 →
    127 < y ∧ y < 128 ∧ 1 / 2 < y - 127 ∧ y - 127 < 1 := by
  intro y h1 h2
  exact ⟨by linarith, by linarith, by linarith, by linarith⟩

/-- `alpha_mz`'s fraction 1603865/12537 ∈ running's bracket -/
theorem alpha_mz_inside :
    (1279207 : ℚ) / 10000 ≤ 1603865 / 12537 ∧
    (1603865 : ℚ) / 12537 ≤ 1279390 / 10000 := by
  norm_num

/-- PDG's direct MS-bar interval 127.930 ± 0.008 ⊂ running's bracket -/
theorem alpha_mz_pdg :
    (1279207 : ℚ) / 10000 ≤ (127930 - 8) / 1000 ∧
    (127930 + 8 : ℚ) / 1000 ≤ 1279390 / 10000 := by
  norm_num

/-- hadrons, two printed inputs
      0.02760 (fit; `alpha_mz_os` bracket's), 0.02783 (MS-bar value's)
      difference 23/100000
      MS-bar bracket, fit's input: [127.9468, 127.9760]
      127.9390 < 127.9468: brackets disjoint -/
theorem alpha_mz_hadrons :
    (2783 : ℚ) / 100000 - 2760 / 100000 = 23 / 100000 ∧
    (1279390 : ℚ) / 10000 < 1279468 / 10000 := by
  norm_num

/-! ### Running α: three S-fractions, letters every index
      ln(1 + u) = u S(u): letters `Origami.c_nu` halved
      π = 4 S(1): letters `Origami.beta_nu0`
      √(1 + u) = 1 + (u/2) S(u/4): letters 1, seed `Origami.A000012`
      bracket, depth n: truncations n, n + 1 (`SunyaAxiom.Pair.sEnds`)
      n ≤ m => bracket m ⊂ bracket n (`SunyaAxiom.Pair.sEnds_nested`)
      reading: three fractions = ln, π, √; no real number here -/

/-- c_nu's closed form, every index k
      c_(2m) = (m + 1)/(2m + 1), c_(2m−1) = m/(2m + 1) -/
def nuLetter (k : ℕ) : ℚ :=
  if k % 2 = 0 then ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ)
  else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)

/-- beta_nu0's closed form, every index k
      (k + 1)²/(4(k + 1)² − 1) -/
def nu0Beta (k : ℕ) : ℚ := (((k + 1) ^ 2 : ℕ) : ℚ) / ((4 * (k + 1) ^ 2 - 1 : ℕ) : ℚ)

/-- Seed's letter, every index k
      1 = `Origami.A000012`'s term -/
def seedLetter (_ : ℕ) : ℚ := 1

/-- c_nu's closed form, first 40 = `Origami.c_nu` -/
theorem nuLetter_list : (List.range 40).map nuLetter = Origami.c_nu := rfl

/-- beta_nu0's closed form, first 40 = `Origami.beta_nu0` -/
theorem nu0Beta_list : (List.range 40).map nu0Beta = Origami.beta_nu0 := rfl

/-- Seed's letter, first 40 = `Origami.A000012` -/
theorem seedLetter_list : (List.range 40).map seedLetter = Origami.A000012 := by
  rw [Origami.window_A000012]
  exact List.map_congr_left fun _ _ => Nat.cast_one.symm

/-- c_nu's closed form > 0, every index -/
theorem nuLetter_pos (k : ℕ) : 0 < nuLetter k := by
  unfold nuLetter
  split_ifs with h
  · positivity
  · exact div_pos (by exact_mod_cast (show 0 < (k + 1) / 2 by omega)) (by positivity)

/-- beta_nu0's closed form > 0, every index -/
theorem nu0Beta_pos (k : ℕ) : 0 < nu0Beta k := by
  unfold nu0Beta
  have h : 0 < (k + 1) ^ 2 := by positivity
  exact div_pos (by exact_mod_cast h) (by exact_mod_cast (show 0 < 4 * (k + 1) ^ 2 - 1 by omega))

/-- Seed's letter > 0, every index -/
theorem seedLetter_pos (k : ℕ) : 0 < seedLetter k := zero_lt_one

/-- ln(1 + u) bracket, depth n, u ≥ 0
      u S(u), letters nuLetter k / 2 -/
def lnAtom (u : ℚ) (n : ℕ) : ℚ × ℚ :=
  (SunyaAxiom.Pair.sEnds (fun k => nuLetter k / 2) u n).map (u * ·) (u * ·)

/-- π bracket, depth n
      4 S(1), letters nu0Beta -/
def piAtom (n : ℕ) : ℚ × ℚ := (SunyaAxiom.Pair.sEnds nu0Beta 1 n).map (4 * ·) (4 * ·)

/-- √(1 + u) bracket, depth n, u ≥ 0
      1 + (u/2) S(u/4), letters 1: seed's fraction -/
def sqrtAtom (u : ℚ) (n : ℕ) : ℚ × ℚ :=
  (SunyaAxiom.Pair.sEnds seedLetter (u / 4) n).map (1 + u / 2 * ·) (1 + u / 2 * ·)

/-- ln(1 + u) brackets nested, u ≥ 0
      n ≤ m => bracket m ⊂ bracket n -/
theorem lnAtom_nested (u : ℚ) (hu : 0 ≤ u) :
    ∀ n m : ℕ, n ≤ m →
      (lnAtom u n).1 ≤ (lnAtom u m).1 ∧ (lnAtom u m).2 ≤ (lnAtom u n).2 := by
  intro n m h
  have e := SunyaAxiom.Pair.sEnds_nested (fun k => nuLetter k / 2)
    (fun k => (div_pos (nuLetter_pos k) two_pos).le) u hu n m h
  exact ⟨mul_le_mul_of_nonneg_left e.1 hu, mul_le_mul_of_nonneg_left e.2 hu⟩

/-- π brackets nested
      n ≤ m => bracket m ⊂ bracket n -/
theorem piAtom_nested :
    ∀ n m : ℕ, n ≤ m →
      (piAtom n).1 ≤ (piAtom m).1 ∧ (piAtom m).2 ≤ (piAtom n).2 := by
  intro n m h
  have e := SunyaAxiom.Pair.sEnds_nested nu0Beta (fun k => (nu0Beta_pos k).le) 1 zero_le_one n m h
  exact ⟨mul_le_mul_of_nonneg_left e.1 (by norm_num), mul_le_mul_of_nonneg_left e.2 (by norm_num)⟩

/-- √(1 + u) brackets nested, u ≥ 0
      n ≤ m => bracket m ⊂ bracket n -/
theorem sqrtAtom_nested (u : ℚ) (hu : 0 ≤ u) :
    ∀ n m : ℕ, n ≤ m →
      (sqrtAtom u n).1 ≤ (sqrtAtom u m).1 ∧ (sqrtAtom u m).2 ≤ (sqrtAtom u n).2 := by
  intro n m h
  have e := SunyaAxiom.Pair.sEnds_nested seedLetter (fun k => (seedLetter_pos k).le) (u / 4)
    (div_nonneg hu (by norm_num)) n m h
  have h2 : 0 ≤ u / 2 := div_nonneg hu (by norm_num)
  exact ⟨add_le_add le_rfl (mul_le_mul_of_nonneg_left e.1 h2),
    add_le_add le_rfl (mul_le_mul_of_nonneg_left e.2 h2)⟩

/-- x = 2^k y, 1 ≤ y < 2, x ≥ 1
      fuel: halvings -/
def lnHalve : ℕ → ℚ → ℕ × ℚ
  | 0, x => (0, x)
  | f + 1, x => if 2 ≤ x then (lnHalve f (x / 2)).map (· + 1) id else (0, x)

/-- ln x bracket, depth n, x ≥ 1
      x = 2^k (1 + u): k ln 2 + ln(1 + u), ln 2 = lnAtom 1
      fuel: x's numerator -/
def lnGe1 (x : ℚ) (n : ℕ) : ℚ × ℚ :=
  let r := lnHalve x.num.natAbs x
  (r.1 * (lnAtom 1 n).1 + (lnAtom (r.2 - 1) n).1, r.1 * (lnAtom 1 n).2 + (lnAtom (r.2 - 1) n).2)

/-- x = 4^k y, 1 ≤ y < 4, x ≥ 1
      fuel: quarterings -/
def sqrtQuarter : ℕ → ℚ → ℕ × ℚ
  | 0, x => (0, x)
  | f + 1, x => if 4 ≤ x then (sqrtQuarter f (x / 4)).map (· + 1) id else (0, x)

/-- √x bracket, depth n, x ≥ 1
      x = 4^k (1 + u): 2^k √(1 + u)
      fuel: x's numerator -/
def sqrtGe1 (x : ℚ) (n : ℕ) : ℚ × ℚ :=
  let r := sqrtQuarter x.num.natAbs x
  (sqrtAtom (r.2 - 1) n).map (2 ^ r.1 * ·) (2 ^ r.1 * ·)

/-- √x bracket, depth n
      x < 1: 1/√(1/x)
      refused: x ≤ 0 -/
def sqrtIv (x : ℚ) (n : ℕ) : Option (ℚ × ℚ) :=
  if 1 ≤ x then some (sqrtGe1 x n)
  else if 0 < x then some (1 / (sqrtGe1 (1 / x) n).2, 1 / (sqrtGe1 (1 / x) n).1)
  else none

/-! ### Running α(0) → α(M_Z): inputs, steps
      input: (value, standard uncertainty); 0 = none printed
      reading: interval steps carry inclusion; Re F rising, s/m² -/

/-- c, m/s
      exact (SI)
      input -/
def input_c : ℚ × ℚ := (299792458, 0)

/-- R∞, m⁻¹
      CODATA 2022
      input -/
def input_R_inf : ℚ × ℚ := (10973731568157 / 10 ^ 6, 12 / 10 ^ 6)

/-- A_r(e)
      CODATA 2022
      input -/
def input_Ar_e : ℚ × ℚ := (5485799090441 / 10 ^ 16, 97 / 10 ^ 16)

/-- h/m(¹³³Cs), m² s⁻¹
      Parker 2018
      input -/
def input_hm_Cs : ℚ × ℚ := (30023694721 / 10 ^ 19, 12 / 10 ^ 19)

/-- A_r(¹³³Cs)
      input -/
def input_Ar_Cs : ℚ × ℚ := (1329054519585 / 10 ^ 10, 86 / 10 ^ 10)

/-- h/m(⁸⁷Rb), m² s⁻¹
      Morel 2020
      input -/
def input_hm_Rb : ℚ × ℚ := (459135925890 / 10 ^ 20, 65 / 10 ^ 20)

/-- A_r(⁸⁷Rb)
      input -/
def input_Ar_Rb : ℚ × ℚ := (869091805291 / 10 ^ 10, 65 / 10 ^ 10)

/-- m_e, GeV
      PDG 2026
      input -/
def input_m_e : ℚ × ℚ := (51099895069 / 10 ^ 14, 16 / 10 ^ 14)

/-- m_μ, GeV
      input -/
def input_m_mu : ℚ × ℚ := (1056583755 / 10 ^ 10, 23 / 10 ^ 10)

/-- m_τ, GeV
      input -/
def input_m_tau : ℚ × ℚ := (177693 / 10 ^ 5, 9 / 10 ^ 5)

/-- M_Z, GeV
      Breit-Wigner
      input -/
def input_M_Z : ℚ × ℚ := (911879 / 10 ^ 4, 20 / 10 ^ 4)

/-- Δα_had⁽⁵⁾(M_Z²), PDG 2026 fit
      `alpha_mz_os` bracket's
      input -/
def input_had5 : ℚ × ℚ := (69 / 2500, 1 / 10000)

/-- Δα_had⁽⁵⁾(M_Z²), PDG 2024: direct MS-bar value's
      MS-bar bracket's
      input -/
def input_had5_ms : ℚ × ℚ := (2783 / 100000, 3 / 50000)

/-- MS-bar shift
      PDG eq. 10.21, two errors added
      input -/
def input_msbar : ℚ × ℚ := (7123 / 1000000, 3 / 500000)

/-- Two loops × 10⁴, e
      Steinhauser 1998 Table 1, uncertainty none printed
      input -/
def input_two_e : ℚ × ℚ := (37983 / 100000, 0)

/-- Two loops × 10⁴, μ
      input -/
def input_two_mu : ℚ × ℚ := (59 / 250, 0)

/-- Two loops × 10⁴, τ
      input -/
def input_two_tau : ℚ × ℚ := (8017 / 50000, 0)

/-- Three loops × 10⁴, leptons summed
      input -/
def input_three : ℚ × ℚ := (1063 / 100000, 0)

/-- Interval [lo, hi] -/
structure Iv where
  lo : ℚ
  hi : ℚ

/-- Sum -/
def Iv.add (a b : Iv) : Iv := ⟨a.lo + b.lo, a.hi + b.hi⟩

/-- Difference -/
def Iv.sub (a b : Iv) : Iv := ⟨a.lo - b.hi, a.hi - b.lo⟩

/-- Product
      least, greatest end product -/
def Iv.mul (a b : Iv) : Iv :=
  let p := [a.lo * b.lo, a.lo * b.hi, a.hi * b.lo, a.hi * b.hi]
  ⟨p.foldl min (a.lo * b.lo), p.foldl max (a.lo * b.lo)⟩

/-- Point x -/
def Iv.pt (x : ℚ) : Iv := ⟨x, x⟩

/-- Hull -/
def Iv.hull (a b : Iv) : Iv := ⟨min a.lo b.lo, max a.hi b.hi⟩

/-- Value ± uncertainty -/
def Iv.pm (x : ℚ × ℚ) : Iv := ⟨x.1 - x.2, x.1 + x.2⟩

/-- Box end s
      value + s × uncertainty -/
def endv (x : ℚ × ℚ) (s : ℤ) : ℚ := x.1 + s * x.2

/-- α², end s: −1 low, +1 high
      2 R∞ A_r(X) (h/m)(X) / (c A_r(e)), A_r(e): end −s -/
def alpha2 (hm arx : ℚ × ℚ) (s : ℤ) : ℚ :=
  2 * endv input_R_inf s * endv arx s * endv hm s / (endv input_c (-s) * endv input_Ar_e (-s))

/-- 1/α(0) = √(1/α²)
      low end ← α²'s high end -/
def invAlpha0 (hm arx : ℚ × ℚ) (n : ℕ) : Option Iv := do
  let lo ← sqrtIv (1 / alpha2 hm arx 1) n
  let hi ← sqrtIv (1 / alpha2 hm arx (-1)) n
  pure ⟨lo.1, hi.2⟩

/-- One-loop function, timelike, 0 < b² < 1
      −8/3 + b² + (b/2)(3 − b²) ln((1 + b)/(1 − b)), b = √(b²)
      b² ← b's bracket squared
      refused: b's bracket ⊄ (0, 1) -/
def oneLoop (b2 : ℚ) (n : ℕ) : Option Iv := do
  let b ← sqrtIv b2 n
  guard (0 < b.1 ∧ b.2 < 1)
  let bb := Iv.mul ⟨b.1, b.2⟩ ⟨b.1, b.2⟩
  let l1 := lnGe1 ((1 + b.1) / (1 - b.1)) n
  let l2 := lnGe1 ((1 + b.2) / (1 - b.2)) n
  pure (Iv.sub (Iv.add bb (Iv.mul (Iv.mul ⟨b.1 / 2, b.2 / 2⟩ (Iv.sub (Iv.pt 3) bb)) ⟨l1.1, l2.2⟩))
    (Iv.pt (8 / 3)))

/-- b² = 1 − 4m²/s, least s/m²
      mass's high end, M_Z's low end -/
def b2Lo (m : ℚ × ℚ) : ℚ := 1 - 4 * (m.1 + m.2) ^ 2 / (input_M_Z.1 - input_M_Z.2) ^ 2

/-- b² = 1 − 4m²/s, greatest s/m²
      mass's low end, M_Z's high end -/
def b2Hi (m : ℚ × ℚ) : ℚ := 1 - 4 * (m.1 - m.2) ^ 2 / (input_M_Z.1 + input_M_Z.2) ^ 2

/-- Lepton, Z: one-loop bracket
      low end ← b2Lo, high end ← b2Hi
      reading: Re F rising, s/m² -/
def oneBox (m : ℚ × ℚ) (n : ℕ) : Option Iv := do
  let a ← oneLoop (b2Lo m) n
  let b ← oneLoop (b2Hi m) n
  pure ⟨a.lo, b.hi⟩

/-- One recoil measurement → M_Z, depth n
      y = 1/α(0) → α(0)/(3π) → leptons: one + two + three loops → hadrons
      onshell: y (1 − Δ), Δ = leptons + `input_had5`
      MS-bar: y (1 − Δ̂), Δ̂ = leptons + `input_had5_ms` + `input_msbar`
      MS-bar, fit's hadrons: y (1 − Δ̃), Δ̃ = leptons + `input_had5` + `input_msbar` -/
def carried (hm arx : ℚ × ℚ) (n : ℕ) : Option (Iv × Iv × Iv) := do
  let y ← invAlpha0 hm arx n
  let p := piAtom n
  let k : Iv := ⟨1 / (3 * y.hi * p.2), 1 / (3 * y.lo * p.1)⟩
  let oe ← oneBox input_m_e n
  let om ← oneBox input_m_mu n
  let ot ← oneBox input_m_tau n
  let s := Iv.add (Iv.add oe om) ot
  let two := Iv.mul (Iv.add (Iv.add (Iv.pm input_two_e) (Iv.pm input_two_mu)) (Iv.pm input_two_tau))
    (Iv.pt (1 / 10 ^ 4))
  let three := Iv.mul (Iv.pm input_three) (Iv.pt (1 / 10 ^ 4))
  let lep := Iv.add (Iv.add ⟨k.lo * s.lo, k.hi * s.hi⟩ two) three
  let D := Iv.add lep (Iv.pm input_had5)
  let Sm := Iv.add (Iv.add lep (Iv.pm input_had5_ms)) (Iv.pm input_msbar)
  let Sf := Iv.add D (Iv.pm input_msbar)
  pure (⟨y.lo * (1 - D.hi), y.hi * (1 - D.lo)⟩, ⟨y.lo * (1 - Sm.hi), y.hi * (1 - Sm.lo)⟩,
    ⟨y.lo * (1 - Sf.hi), y.hi * (1 - Sf.lo)⟩)

/-- Onshell, MS-bar, MS-bar (fit's hadrons) brackets, depth n
      hull: Cs, Rb measurements
      refused => [0, 0] each -/
def running (n : ℕ) : Iv × Iv × Iv :=
  match carried input_hm_Cs input_Ar_Cs n, carried input_hm_Rb input_Ar_Rb n with
  | some a, some b => (a.1.hull b.1, a.2.1.hull b.2.1, a.2.2.hull b.2.2)
  | _, _ => (⟨0, 0⟩, ⟨0, 0⟩, ⟨0, 0⟩)

/-- α = 1/y, Euclid's first three quotients
      α's low end = 1/(y's high end), α's high end = 1/(y's low end) -/
def alphaWords (v : Iv) : List ℕ × List ℕ :=
  (euclidWord 3 v.hi.den v.hi.num.natAbs, euclidWord 3 v.lo.den v.lo.num.natAbs)

/-- Onshell bracket 1/α(M_Z), depth 8
      ⊂ [128.9237, 128.9513] = `alpha_mz_os_running`'s bracket -/
theorem running_os_inside :
    1289237 / 10000 ≤ (running 8).1.lo ∧
    (running 8).1.hi ≤ 1289513 / 10000 := by
  decide +kernel

/-- MS-bar bracket 1/α̂(M_Z), depth 8
      ⊂ [127.9207, 127.9390] = `alpha_mz_running`'s bracket -/
theorem running_ms_inside :
    1279207 / 10000 ≤ (running 8).2.1.lo ∧
    (running 8).2.1.hi ≤ 1279390 / 10000 := by
  decide +kernel

/-- MS-bar bracket, fit's hadrons, depth 8
      ⊂ [127.9468, 127.9760] = `alpha_mz_hadrons`'s bracket -/
theorem running_fit_inside :
    1279468 / 10000 ≤ (running 8).2.2.lo ∧
    (running 8).2.2.hi ≤ 1279760 / 10000 := by
  decide +kernel

/-- α = 1/y, y ∈ bracket, depth 8: Euclid's first three quotients, both ends
      onshell: [0; 128, 1, …]
      MS-bar: [0; 127, 1, …] -/
theorem running_words :
    alphaWords (running 8).1 = ([0, 128, 1], [0, 128, 1]) ∧
    alphaWords (running 8).2.1 = ([0, 127, 1], [0, 127, 1]) := by
  decide +kernel

/-! ## lambda: lock (77, 5), lambda = 385/2977 -/

/-- lambda
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_lambda_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((43147249910180429363659245735570858645191193163662992927281,
    156250000000000000000000000000000000000000000000000000000000000),
    (170932032663680558325901980949192359429399341335247258401,
    610351562500000000000000000000000000000000000000000000000000))

/-- lambda
      window's lock = fraction tree's descent = least window fraction: (77, 5) -/
theorem lambda_descent :
    treeDescend (couplingSide input_lambda_window.1 input_lambda_window.2) 1000 (1, 1) (1, 0) = (77, 5) ∧
      IsLeast (windowFrom (couplingSide input_lambda_window.1 input_lambda_window.2) 1 1) (77, 5) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (77, 5)
      word, remainder 0 -/
theorem lambda_lock : euclidWord 8 77 5 = [15, 2, 2] := by decide

/-- lock (77, 5) = Axiom Ś's word, given 1/0 -/
theorem lambda_lock_given :
    SunyaAxiom.Pair.word ([15, 2, 2] : List ℕ) = (77, 5) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 385/2977, cross-multiplied -/
theorem lambda_reading :
    385 * (77 ^ 2 + 5 ^ 2) = 2977 * (2 * 77 * 5) := by decide

/-- Euclid, 385/2977
      row's 10 printed letters -/
theorem lambda_word :
    euclidWord 15 385 2977 = [0, 7, 1, 2, 1, 2, 1, 4, 2, 2] := by decide

/-- 385/2977 = Axiom Ś's word, given 1/0 -/
theorem lambda_word_given :
    SunyaAxiom.Pair.word ([0, 7, 1, 2, 1, 2, 1, 4, 2, 2] : List ℕ) = (385, 2977) := by decide

/-- Brahmagupta
      lock (77, 5) = spinor product -/
theorem lambda_spinors :
    gprod [spinorZ 2, spinorConj 13, spinorConj 229] = (77, 5) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem lambda_norm :
    (77 ^ 2 + 5 ^ 2 : ℕ).primeFactorsList = [2, 13, 229] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_13, prime_229⟩ (by decide)

/-! ## y_e: lock (1362849, 2), y = 5451396/1857357396805 -/

/-- y_e
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_y_e_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((927595423467517914789083383498422076886508615067661314521,
    12500000000000000000000000000000000000000000000000000000000000000000000000000000),
    (1484155735137213585452327230228318023236380467924436801,
    20000000000000000000000000000000000000000000000000000000000000000000000000000))

/-- y_e
      window's lock = fraction tree's descent = least window fraction: (1362849, 2) -/
theorem y_e_descent :
    treeDescend (couplingSide input_y_e_window.1 input_y_e_window.2) 1000 (1, 1) (1, 0) = (1362849, 2) ∧
      IsLeast (windowFrom (couplingSide input_y_e_window.1 input_y_e_window.2) 1 1) (1362849, 2) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (1362849, 2)
      word, remainder 0 -/
theorem y_e_lock : euclidWord 7 1362849 2 = [681424, 2] := by decide

/-- lock (1362849, 2) = Axiom Ś's word, given 1/0 -/
theorem y_e_lock_given :
    SunyaAxiom.Pair.word ([681424, 2] : List ℕ) = (1362849, 2) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 5451396/1857357396805, cross-multiplied -/
theorem y_e_reading :
    5451396 * (1362849 ^ 2 + 2 ^ 2) = 1857357396805 * (2 * 1362849 * 2) := by decide

/-- Euclid, 5451396/1857357396805
      row's 7 printed letters -/
theorem y_e_word :
    euclidWord 12 5451396 1857357396805 = [0, 340712, 3, 1, 85177, 3, 5] := by decide

/-- 5451396/1857357396805 = Axiom Ś's word, given 1/0 -/
theorem y_e_word_given :
    SunyaAxiom.Pair.word ([0, 340712, 3, 1, 85177, 3, 5] : List ℕ) = (5451396, 1857357396805) := by decide

/-- Brahmagupta
      lock (1362849, 2) = spinor product -/
theorem y_e_spinors :
    gprod [spinorZ 5, spinorZ 53, spinorZ 353, spinorZ 449, spinorZ 44221, (0, -1)] = (1362849, 2) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem y_e_norm :
    (1362849 ^ 2 + 2 ^ 2 : ℕ).primeFactorsList = [5, 53, 353, 449, 44221] :=
  primeFactorsList_of (by decide) ⟨prime_5, prime_53, prime_353, prime_449, prime_44221⟩ (by decide)

/-! ## y_mu: lock (105459, 32), y = 6749376/11121601705 -/

/-- y_mu
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_y_mu_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((662299272203988425570826090053711704497507980761,
    4882812500000000000000000000000000000000000000000000000000000),
    (10596812005173352983336541025495266253634243277921,
    78125000000000000000000000000000000000000000000000000000000000))

/-- y_mu
      window's lock = fraction tree's descent = least window fraction: (105459, 32) -/
theorem y_mu_descent :
    treeDescend (couplingSide input_y_mu_window.1 input_y_mu_window.2) 1000 (1, 1) (1, 0) = (105459, 32) ∧
      IsLeast (windowFrom (couplingSide input_y_mu_window.1 input_y_mu_window.2) 1 1) (105459, 32) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (105459, 32)
      word, remainder 0 -/
theorem y_mu_lock : euclidWord 10 105459 32 = [3295, 1, 1, 2, 6] := by decide

/-- lock (105459, 32) = Axiom Ś's word, given 1/0 -/
theorem y_mu_lock_given :
    SunyaAxiom.Pair.word ([3295, 1, 1, 2, 6] : List ℕ) = (105459, 32) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 6749376/11121601705, cross-multiplied -/
theorem y_mu_reading :
    6749376 * (105459 ^ 2 + 32 ^ 2) = 11121601705 * (2 * 105459 * 32) := by decide

/-- Euclid, 6749376/11121601705
      row's 20 printed letters -/
theorem y_mu_word :
    euclidWord 25 6749376 11121601705 = [0, 1647, 1, 3, 1, 12, 1, 1, 1, 7, 1, 1, 4, 2, 1, 1, 4, 3, 2, 2] := by decide

/-- 6749376/11121601705 = Axiom Ś's word, given 1/0 -/
theorem y_mu_word_given :
    SunyaAxiom.Pair.word ([0, 1647, 1, 3, 1, 12, 1, 1, 1, 7, 1, 1, 4, 2, 1, 1, 4, 3, 2, 2] : List ℕ) = (6749376, 11121601705) := by decide

/-- Brahmagupta
      lock (105459, 32) = spinor product -/
theorem y_mu_spinors :
    gprod [spinorZ 5, spinorConj 17, spinorZ 293, spinorConj 446561] = (105459, 32) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem y_mu_norm :
    (105459 ^ 2 + 32 ^ 2 : ℕ).primeFactorsList = [5, 17, 293, 446561] :=
  primeFactorsList_of (by decide) ⟨prime_5, prime_17, prime_293, prime_446561⟩ (by decide)

/-! ## y_tau: lock (3723, 19), y = 70737/6930545 -/

/-- y_tau
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_y_tau_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((529702336862387839875683571656121,
    48828125000000000000000000000000000000000),
    (8478689640584516448938134993404081, 781250000000000000000000000000000000000000))

/-- y_tau
      window's lock = fraction tree's descent = least window fraction: (3723, 19) -/
theorem y_tau_descent :
    treeDescend (couplingSide input_y_tau_window.1 input_y_tau_window.2) 1000 (1, 1) (1, 0) = (3723, 19) ∧
      IsLeast (windowFrom (couplingSide input_y_tau_window.1 input_y_tau_window.2) 1 1) (3723, 19) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (3723, 19)
      word, remainder 0 -/
theorem y_tau_lock : euclidWord 8 3723 19 = [195, 1, 18] := by decide

/-- lock (3723, 19) = Axiom Ś's word, given 1/0 -/
theorem y_tau_lock_given :
    SunyaAxiom.Pair.word ([195, 1, 18] : List ℕ) = (3723, 19) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 70737/6930545, cross-multiplied -/
theorem y_tau_reading :
    70737 * (3723 ^ 2 + 19 ^ 2) = 6930545 * (2 * 3723 * 19) := by decide

/-- Euclid, 70737/6930545
      row's 10 printed letters -/
theorem y_tau_word :
    euclidWord 15 70737 6930545 = [0, 97, 1, 41, 12, 2, 4, 1, 2, 4] := by decide

/-- 70737/6930545 = Axiom Ś's word, given 1/0 -/
theorem y_tau_word_given :
    SunyaAxiom.Pair.word ([0, 97, 1, 41, 12, 2, 4, 1, 2, 4] : List ℕ) = (70737, 6930545) := by decide

/-- Brahmagupta
      lock (3723, 19) = spinor product -/
theorem y_tau_spinors :
    gprod [spinorZ 2, spinorZ 5, spinorConj 53, spinorZ 26153, (0, -1)] = (3723, 19) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem y_tau_norm :
    (3723 ^ 2 + 19 ^ 2 : ℕ).primeFactorsList = [2, 5, 53, 26153] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_5, prime_53, prime_26153⟩ (by decide)

/-! ## y_u: lock (156147, 1), y = 156147/12190942805 -/

/-- y_u
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_y_u_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((259575505787847459189001,
    12500000000000000000000000000000000000000000),
    (336433249482786874444321, 12500000000000000000000000000000000000000000))

/-- y_u
      window's lock = fraction tree's descent = least window fraction: (156147, 1) -/
theorem y_u_descent :
    treeDescend (couplingSide input_y_u_window.1 input_y_u_window.2) 1000 (1, 1) (1, 0) = (156147, 1) ∧
      IsLeast (windowFrom (couplingSide input_y_u_window.1 input_y_u_window.2) 1 1) (156147, 1) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (156147, 1)
      word, remainder 0 -/
theorem y_u_lock : euclidWord 6 156147 1 = [156147] := by decide

/-- lock (156147, 1) = Axiom Ś's word, given 1/0 -/
theorem y_u_lock_given :
    SunyaAxiom.Pair.word ([156147] : List ℕ) = (156147, 1) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 156147/12190942805, cross-multiplied -/
theorem y_u_reading :
    156147 * (156147 ^ 2 + 1 ^ 2) = 12190942805 * (2 * 156147 * 1) := by decide

/-- Euclid, 156147/12190942805
      row's 5 printed letters -/
theorem y_u_word :
    euclidWord 10 156147 12190942805 = [0, 78073, 1, 1, 78073] := by decide

/-- 156147/12190942805 = Axiom Ś's word, given 1/0 -/
theorem y_u_word_given :
    SunyaAxiom.Pair.word ([0, 78073, 1, 1, 78073] : List ℕ) = (156147, 12190942805) := by decide

/-- Brahmagupta
      lock (156147, 1) = spinor product -/
theorem y_u_spinors :
    gprod [spinorZ 2, spinorZ 5, spinorZ 2438188561, (0, -1)] = (156147, 1) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem y_u_norm :
    (156147 ^ 2 + 1 ^ 2 : ℕ).primeFactorsList = [2, 5, 2438188561] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_5, prime_2438188561⟩ (by decide)

/-! ## y_d: lock (73000, 1), y = 146000/5329000001 -/

/-- y_d
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_y_d_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((6251763326610287681483401,
    12500000000000000000000000000000000000000000),
    (7042923550835973720548721, 12500000000000000000000000000000000000000000))

/-- y_d
      window's lock = fraction tree's descent = least window fraction: (73000, 1) -/
theorem y_d_descent :
    treeDescend (couplingSide input_y_d_window.1 input_y_d_window.2) 1000 (1, 1) (1, 0) = (73000, 1) ∧
      IsLeast (windowFrom (couplingSide input_y_d_window.1 input_y_d_window.2) 1 1) (73000, 1) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (73000, 1)
      word, remainder 0 -/
theorem y_d_lock : euclidWord 6 73000 1 = [73000] := by decide

/-- lock (73000, 1) = Axiom Ś's word, given 1/0 -/
theorem y_d_lock_given :
    SunyaAxiom.Pair.word ([73000] : List ℕ) = (73000, 1) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 146000/5329000001, cross-multiplied -/
theorem y_d_reading :
    146000 * (73000 ^ 2 + 1 ^ 2) = 5329000001 * (2 * 73000 * 1) := by decide

/-- Euclid, 146000/5329000001
      row's 3 printed letters -/
theorem y_d_word :
    euclidWord 8 146000 5329000001 = [0, 36500, 146000] := by decide

/-- 146000/5329000001 = Axiom Ś's word, given 1/0 -/
theorem y_d_word_given :
    SunyaAxiom.Pair.word ([0, 36500, 146000] : List ℕ) = (146000, 5329000001) := by decide

/-- Brahmagupta
      lock (73000, 1) = spinor product -/
theorem y_d_spinors :
    gprod [spinorConj 13, spinorZ 617, spinorConj 664381] = (73000, 1) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem y_d_norm :
    (73000 ^ 2 + 1 ^ 2 : ℕ).primeFactorsList = [13, 617, 664381] :=
  primeFactorsList_of (by decide) ⟨prime_13, prime_617, prime_664381⟩ (by decide)

/-! ## y_s: lock (3721, 1), y = 3721/6922921 -/

/-- y_s
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_y_s_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((6144439410080271499505881, 78125000000000000000000000000000000000),
    (25493114999633893730001, 305175781250000000000000000000000000))

/-- y_s
      window's lock = fraction tree's descent = least window fraction: (3721, 1) -/
theorem y_s_descent :
    treeDescend (couplingSide input_y_s_window.1 input_y_s_window.2) 1000 (1, 1) (1, 0) = (3721, 1) ∧
      IsLeast (windowFrom (couplingSide input_y_s_window.1 input_y_s_window.2) 1 1) (3721, 1) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (3721, 1)
      word, remainder 0 -/
theorem y_s_lock : euclidWord 6 3721 1 = [3721] := by decide

/-- lock (3721, 1) = Axiom Ś's word, given 1/0 -/
theorem y_s_lock_given :
    SunyaAxiom.Pair.word ([3721] : List ℕ) = (3721, 1) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 3721/6922921, cross-multiplied -/
theorem y_s_reading :
    3721 * (3721 ^ 2 + 1 ^ 2) = 6922921 * (2 * 3721 * 1) := by decide

/-- Euclid, 3721/6922921
      row's 5 printed letters -/
theorem y_s_word :
    euclidWord 10 3721 6922921 = [0, 1860, 1, 1, 1860] := by decide

/-- 3721/6922921 = Axiom Ś's word, given 1/0 -/
theorem y_s_word_given :
    SunyaAxiom.Pair.word ([0, 1860, 1, 1, 1860] : List ℕ) = (3721, 6922921) := by decide

/-- Brahmagupta
      lock (3721, 1) = spinor product -/
theorem y_s_spinors :
    gprod [spinorZ 2, spinorConj 6922921] = (3721, 1) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem y_s_norm :
    (3721 ^ 2 + 1 ^ 2 : ℕ).primeFactorsList = [2, 6922921] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_6922921⟩ (by decide)

/-! ## y_c: lock (273, 1), y = 273/37265 -/

/-- y_c
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_y_c_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((13755093048266843661054116121, 4882812500000000000000000000000000000),
    (226395152025428680313134721841, 78125000000000000000000000000000000000))

/-- y_c
      window's lock = fraction tree's descent = least window fraction: (273, 1) -/
theorem y_c_descent :
    treeDescend (couplingSide input_y_c_window.1 input_y_c_window.2) 1000 (1, 1) (1, 0) = (273, 1) ∧
      IsLeast (windowFrom (couplingSide input_y_c_window.1 input_y_c_window.2) 1 1) (273, 1) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (273, 1)
      word, remainder 0 -/
theorem y_c_lock : euclidWord 6 273 1 = [273] := by decide

/-- lock (273, 1) = Axiom Ś's word, given 1/0 -/
theorem y_c_lock_given :
    SunyaAxiom.Pair.word ([273] : List ℕ) = (273, 1) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 273/37265, cross-multiplied -/
theorem y_c_reading :
    273 * (273 ^ 2 + 1 ^ 2) = 37265 * (2 * 273 * 1) := by decide

/-- Euclid, 273/37265
      row's 5 printed letters -/
theorem y_c_word : euclidWord 10 273 37265 = [0, 136, 1, 1, 136] := by decide

/-- 273/37265 = Axiom Ś's word, given 1/0 -/
theorem y_c_word_given :
    SunyaAxiom.Pair.word ([0, 136, 1, 1, 136] : List ℕ) = (273, 37265) := by decide

/-- Brahmagupta
      lock (273, 1) = spinor product -/
theorem y_c_spinors :
    gprod [spinorZ 2, spinorConj 5, spinorConj 29, spinorZ 257] = (273, 1) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem y_c_norm :
    (273 ^ 2 + 1 ^ 2 : ℕ).primeFactorsList = [2, 5, 29, 257] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_5, prime_29, prime_257⟩ (by decide)

/-! ## y_b: lock (333, 4), y = 2664/110905 -/

/-- y_b
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_y_b_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((259575505787847459189001, 781250000000000000000000000000),
    (40064953287322435657201, 119209289550781250000000000000))

/-- y_b
      window's lock = fraction tree's descent = least window fraction: (333, 4) -/
theorem y_b_descent :
    treeDescend (couplingSide input_y_b_window.1 input_y_b_window.2) 1000 (1, 1) (1, 0) = (333, 4) ∧
      IsLeast (windowFrom (couplingSide input_y_b_window.1 input_y_b_window.2) 1 1) (333, 4) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (333, 4)
      word, remainder 0 -/
theorem y_b_lock : euclidWord 7 333 4 = [83, 4] := by decide

/-- lock (333, 4) = Axiom Ś's word, given 1/0 -/
theorem y_b_lock_given :
    SunyaAxiom.Pair.word ([83, 4] : List ℕ) = (333, 4) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 2664/110905, cross-multiplied -/
theorem y_b_reading :
    2664 * (333 ^ 2 + 4 ^ 2) = 110905 * (2 * 333 * 4) := by decide

/-- Euclid, 2664/110905
      row's 12 printed letters -/
theorem y_b_word :
    euclidWord 17 2664 110905 = [0, 41, 1, 1, 1, 2, 2, 4, 2, 2, 2, 2] := by decide

/-- 2664/110905 = Axiom Ś's word, given 1/0 -/
theorem y_b_word_given :
    SunyaAxiom.Pair.word ([0, 41, 1, 1, 1, 2, 2, 4, 2, 2, 2, 2] : List ℕ) = (2664, 110905) := by decide

/-- Brahmagupta
      lock (333, 4) = spinor product -/
theorem y_b_spinors :
    gprod [spinorZ 5, spinorZ 41, spinorZ 541, (0, -1)] = (333, 4) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem y_b_norm :
    (333 ^ 2 + 4 ^ 2 : ℕ).primeFactorsList = [5, 41, 541] :=
  primeFactorsList_of (by decide) ⟨prime_5, prime_41, prime_541⟩ (by decide)

/-! ## y_t: lock (8, 7), y = 112/113 -/

/-- y_t
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_y_t_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((11998366302135913840274917649161, 12500000000000000000000000000000),
    (12149488270523149315482897296641, 12500000000000000000000000000000))

/-- y_t
      window's lock = fraction tree's descent = least window fraction: (8, 7) -/
theorem y_t_descent :
    treeDescend (couplingSide input_y_t_window.1 input_y_t_window.2) 1000 (1, 1) (1, 0) = (8, 7) ∧
      IsLeast (windowFrom (couplingSide input_y_t_window.1 input_y_t_window.2) 1 1) (8, 7) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (8, 7)
      word, remainder 0 -/
theorem y_t_lock : euclidWord 7 8 7 = [1, 7] := by decide

/-- lock (8, 7) = Axiom Ś's word, given 1/0 -/
theorem y_t_lock_given :
    SunyaAxiom.Pair.word ([1, 7] : List ℕ) = (8, 7) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 112/113, cross-multiplied -/
theorem y_t_reading : 112 * (8 ^ 2 + 7 ^ 2) = 113 * (2 * 8 * 7) := by decide

/-- Euclid, 112/113
      row's 3 printed letters -/
theorem y_t_word : euclidWord 8 112 113 = [0, 1, 112] := by decide

/-- 112/113 = Axiom Ś's word, given 1/0 -/
theorem y_t_word_given :
    SunyaAxiom.Pair.word ([0, 1, 112] : List ℕ) = (112, 113) := by decide

/-- Brahmagupta
      lock (8, 7) = spinor product -/
theorem y_t_spinors :
    gprod [spinorZ 113] = (8, 7) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem y_t_norm :
    (8 ^ 2 + 7 ^ 2 : ℕ).primeFactorsList = [113] :=
  primeFactorsList_of (by decide) prime_113 (by decide)

/-! ## ckm_12: lock (13, 3), sin^2 theta = 9/178 -/

/-- ckm_12
      1σ window, sin²θ = n²/(m² + n²): low end, high end
      input -/
def input_ckm_12_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((503957601, 10000000000),
    (20403289, 400000000))

/-- ckm_12
      window's lock = fraction tree's descent = least window fraction: (13, 3) -/
theorem ckm_12_descent :
    treeDescend (angleSide input_ckm_12_window.1 input_ckm_12_window.2) 1000 (0, 1) (1, 0) = (13, 3) ∧
      IsLeast (windowFrom (angleSide input_ckm_12_window.1 input_ckm_12_window.2) 0 1) (13, 3) :=
  angle_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (13, 3)
      word, remainder 0 -/
theorem ckm_12_lock : euclidWord 7 13 3 = [4, 3] := by decide

/-- lock (13, 3) = Axiom Ś's word, given 1/0 -/
theorem ckm_12_lock_given :
    SunyaAxiom.Pair.word ([4, 3] : List ℕ) = (13, 3) := by decide

/-- Angle's rule
      n^2/(m^2 + n^2) = 9/178, cross-multiplied -/
theorem ckm_12_reading : 9 * (13 ^ 2 + 3 ^ 2) = 178 * 3 ^ 2 := by decide

/-- Euclid, 9/178
      row's 5 printed letters -/
theorem ckm_12_word : euclidWord 10 9 178 = [0, 19, 1, 3, 2] := by decide

/-- 9/178 = Axiom Ś's word, given 1/0 -/
theorem ckm_12_word_given :
    SunyaAxiom.Pair.word ([0, 19, 1, 3, 2] : List ℕ) = (9, 178) := by decide

/-- Brahmagupta
      lock (13, 3) = spinor product -/
theorem ckm_12_spinors :
    gprod [spinorZ 2, spinorConj 89] = (13, 3) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem ckm_12_norm :
    (13 ^ 2 + 3 ^ 2 : ℕ).primeFactorsList = [2, 89] :=
  primeFactorsList_of (by decide) ⟨prime_2, prime_89⟩ (by decide)

/-! ## ckm_23: lock (24, 1), sin^2 theta = 1/577 -/

/-- ckm_23
      1σ window, sin²θ = n²/(m² + n²): low end, high end
      input -/
def input_ckm_23_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((10609, 6250000),
    (182329, 100000000))

/-- ckm_23
      window's lock = fraction tree's descent = least window fraction: (24, 1) -/
theorem ckm_23_descent :
    treeDescend (angleSide input_ckm_23_window.1 input_ckm_23_window.2) 1000 (0, 1) (1, 0) = (24, 1) ∧
      IsLeast (windowFrom (angleSide input_ckm_23_window.1 input_ckm_23_window.2) 0 1) (24, 1) :=
  angle_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (24, 1)
      word, remainder 0 -/
theorem ckm_23_lock : euclidWord 6 24 1 = [24] := by decide

/-- lock (24, 1) = Axiom Ś's word, given 1/0 -/
theorem ckm_23_lock_given :
    SunyaAxiom.Pair.word ([24] : List ℕ) = (24, 1) := by decide

/-- Angle's rule
      n^2/(m^2 + n^2) = 1/577, cross-multiplied -/
theorem ckm_23_reading : 1 * (24 ^ 2 + 1 ^ 2) = 577 * 1 ^ 2 := by decide

/-- Euclid, 1/577
      row's 2 printed letters -/
theorem ckm_23_word : euclidWord 7 1 577 = [0, 577] := by decide

/-- 1/577 = Axiom Ś's word, given 1/0 -/
theorem ckm_23_word_given :
    SunyaAxiom.Pair.word ([0, 577] : List ℕ) = (1, 577) := by decide

/-- Brahmagupta
      lock (24, 1) = spinor product -/
theorem ckm_23_spinors :
    gprod [spinorZ 577] = (24, 1) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem ckm_23_norm :
    (24 ^ 2 + 1 ^ 2 : ℕ).primeFactorsList = [577] :=
  primeFactorsList_of (by decide) prime_577 (by decide)

/-! ## ckm_13: lock (266, 1), sin^2 theta = 1/70757 -/

/-- ckm_13
      1σ window, sin²θ = n²/(m² + n²): low end, high end
      input -/
def input_ckm_13_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((529, 39062500),
    (14830201, 1000000000000))

/-- ckm_13
      window's lock = fraction tree's descent = least window fraction: (260, 1)
      row's lock: joint rule -/
theorem ckm_13_descent :
    treeDescend (angleSide input_ckm_13_window.1 input_ckm_13_window.2) 1000 (0, 1) (1, 0) = (260, 1) ∧
      IsLeast (windowFrom (angleSide input_ckm_13_window.1 input_ckm_13_window.2) 0 1) (260, 1) :=
  angle_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (266, 1)
      word, remainder 0 -/
theorem ckm_13_lock : euclidWord 6 266 1 = [266] := by decide

/-- lock (266, 1) = Axiom Ś's word, given 1/0 -/
theorem ckm_13_lock_given :
    SunyaAxiom.Pair.word ([266] : List ℕ) = (266, 1) := by decide

/-- Angle's rule
      n^2/(m^2 + n^2) = 1/70757, cross-multiplied -/
theorem ckm_13_reading : 1 * (266 ^ 2 + 1 ^ 2) = 70757 * 1 ^ 2 := by decide

/-- Euclid, 1/70757
      row's 2 printed letters -/
theorem ckm_13_word : euclidWord 7 1 70757 = [0, 70757] := by decide

/-- 1/70757 = Axiom Ś's word, given 1/0 -/
theorem ckm_13_word_given :
    SunyaAxiom.Pair.word ([0, 70757] : List ℕ) = (1, 70757) := by decide

/-- Brahmagupta
      lock (266, 1) = spinor product -/
theorem ckm_13_spinors :
    gprod [spinorZ 173, spinorConj 409] = (266, 1) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem ckm_13_norm :
    (266 ^ 2 + 1 ^ 2 : ℕ).primeFactorsList = [173, 409] :=
  primeFactorsList_of (by decide) ⟨prime_173, prime_409⟩ (by decide)

/-! ### ckm_13, joint rule: first window lock, height order, direct sin 2β window held
      one radical √(N₁₃ N_δ): signs, squares
      every step exact ℤ -/

/-- tan β, defining form
      a = s₁₂c₂₃, b = c₁₂s₂₃s₁₃, p = s₁₂s₂₃, q = c₁₂c₂₃s₁₃
      t₁ = b sin δ/(a + b cos δ), t₂ = q sin δ/(p − q cos δ)
      (t₁ + t₂)/(1 − t₁t₂) -/
def tanBetaOf {K : Type} [Field K] (s12 c12 s23 c23 s13 sd cd : K) : K :=
  (c12 * s23 * s13 * sd / (s12 * c23 + c12 * s23 * s13 * cd) +
      c12 * c23 * s13 * sd / (s12 * s23 - c12 * c23 * s13 * cd)) /
    (1 - c12 * s23 * s13 * sd / (s12 * c23 + c12 * s23 * s13 * cd) *
      (c12 * c23 * s13 * sd / (s12 * s23 - c12 * c23 * s13 * cd)))

/-- tan β reduced, every field
      s₂₃² + c₂₃² = 1, sin²δ + cos²δ = 1
      => s₁₂c₁₂s₁₃ sin δ / (s₂₃c₂₃ (s₁₂² − c₁₂²s₁₃²) + s₁₂c₁₂s₁₃ (s₂₃² − c₂₃²) cos δ) -/
theorem tan_beta_reduced {K : Type} [Field K] (s12 c12 s23 c23 s13 sd cd : K)
    (hs : s23 ^ 2 + c23 ^ 2 = 1) (hd : sd ^ 2 + cd ^ 2 = 1)
    (h1 : s12 * c23 + c12 * s23 * s13 * cd ≠ 0) (h2 : s12 * s23 - c12 * c23 * s13 * cd ≠ 0) :
    tanBetaOf s12 c12 s23 c23 s13 sd cd =
      s12 * c12 * s13 * sd /
        (s23 * c23 * (s12 ^ 2 - c12 ^ 2 * s13 ^ 2) + s12 * c12 * s13 * (s23 ^ 2 - c23 ^ 2) * cd) := by
  unfold tanBetaOf
  have e1 : c12 * s23 * s13 * sd / (s12 * c23 + c12 * s23 * s13 * cd) +
      c12 * c23 * s13 * sd / (s12 * s23 - c12 * c23 * s13 * cd) =
      s12 * c12 * s13 * sd / ((s12 * c23 + c12 * s23 * s13 * cd) * (s12 * s23 - c12 * c23 * s13 * cd)) := by
    rw [div_add_div _ _ h1 h2]
    congr 1
    linear_combination (s12 * c12 * s13 * sd) * hs
  have e2 : 1 - c12 * s23 * s13 * sd / (s12 * c23 + c12 * s23 * s13 * cd) *
      (c12 * c23 * s13 * sd / (s12 * s23 - c12 * c23 * s13 * cd)) =
      (s23 * c23 * (s12 ^ 2 - c12 ^ 2 * s13 ^ 2) + s12 * c12 * s13 * (s23 ^ 2 - c23 ^ 2) * cd) /
        ((s12 * c23 + c12 * s23 * s13 * cd) * (s12 * s23 - c12 * c23 * s13 * cd)) := by
    rw [div_mul_div_comm, one_sub_div (mul_ne_zero h1 h2)]
    congr 1
    linear_combination (-(c12 ^ 2 * s13 ^ 2 * s23 * c23)) * hd
  rw [e1, e2, div_div_div_cancel_right₀ (mul_ne_zero h1 h2)]

/-- reduced form, locks (m, n), roots r² = N, every field
      s = n/r, c = m/r, phase (x, y)/r_δ
      => U / (V₀ + V₁ r₁₃ r_δ), N₁₃ = r₁₃², N₂₃ = r₂₃² -/
theorem tan_beta_surds {K : Type} [Field K] (m12 n12 m23 n23 n13 x y r12 r23 r13 rd : K)
    (hr12 : r12 ≠ 0) (hr23 : r23 ≠ 0) (hr13 : r13 ≠ 0) (hrd : rd ≠ 0) :
    n12 / r12 * (m12 / r12) * (n13 / r13) * (y / rd) /
      (n23 / r23 * (m23 / r23) * ((n12 / r12) ^ 2 - (m12 / r12) ^ 2 * (n13 / r13) ^ 2) +
        n12 / r12 * (m12 / r12) * (n13 / r13) * ((n23 / r23) ^ 2 - (m23 / r23) ^ 2) * (x / rd)) =
    m12 * n12 * n13 * y * r13 ^ 2 * r23 ^ 2 /
      (m12 * n12 * n13 * (n23 ^ 2 - m23 ^ 2) * x * r13 ^ 2 +
        m23 * n23 * (n12 ^ 2 * r13 ^ 2 - m12 ^ 2 * n13 ^ 2) * (r13 * rd)) := by
  have hC : r12 ^ 2 * r23 ^ 2 * r13 ^ 3 * rd ≠ 0 :=
    mul_ne_zero (mul_ne_zero (mul_ne_zero (pow_ne_zero 2 hr12) (pow_ne_zero 2 hr23)) (pow_ne_zero 3 hr13)) hrd
  have hD : n23 / r23 * (m23 / r23) * ((n12 / r12) ^ 2 - (m12 / r12) ^ 2 * (n13 / r13) ^ 2) +
        n12 / r12 * (m12 / r12) * (n13 / r13) * ((n23 / r23) ^ 2 - (m23 / r23) ^ 2) * (x / rd) =
      (m12 * n12 * n13 * (n23 ^ 2 - m23 ^ 2) * x * r13 ^ 2 +
        m23 * n23 * (n12 ^ 2 * r13 ^ 2 - m12 ^ 2 * n13 ^ 2) * (r13 * rd)) /
        (r12 ^ 2 * r23 ^ 2 * r13 ^ 3 * rd) := by
    field_simp
    ring
  have hN : n12 / r12 * (m12 / r12) * (n13 / r13) * (y / rd) =
      m12 * n12 * n13 * y * r13 ^ 2 * r23 ^ 2 / (r12 ^ 2 * r23 ^ 2 * r13 ^ 3 * rd) := by
    field_simp
  rw [hD, hN, div_div_div_cancel_right₀ hC]

/-- sign, P + Q √R: −1, 0, 1
      P Q ≥ 0: sign (P + Q R)
      P > 0 > Q: sign (P² − Q² R)
      P < 0 < Q: sign (Q² R − P²) -/
def surdSign (P Q : ℤ) (R : ℕ) : ℤ :=
  if 0 ≤ P * Q then Int.sign (P + Q * R)
  else if 0 < P then Int.sign (P * P - Q * Q * R)
  else Int.sign (Q * Q * R - P * P)

/-- tan β = U / (V₀ + V₁ √R): (U, V₀, V₁, R)
      locks (m, n): sin θ = n/√N, cos θ = m/√N, N = m² + n²
      phase (x, y): cos δ = x/√N_δ, sin δ = y/√N_δ
      U = m₁₂ n₁₂ n₁₃ y N₁₃ N₂₃
      V₀ = m₁₂ n₁₂ n₁₃ (n₂₃² − m₂₃²) x N₁₃
      V₁ = m₂₃ n₂₃ (n₁₂² N₁₃ − m₁₂² n₁₃²)
      R = N₁₃ N_δ
      `tan_beta_reduced`, `tan_beta_surds`: r₁₃² = N₁₃, r₂₃² = N₂₃, r₁₃ r_δ = √R -/
def betaParts (l12 l23 l13 zc : ℕ × ℕ) : ℤ × ℤ × ℤ × ℕ :=
  (((l12.1 * l12.2 * l13.2 * zc.2 * (l13.1 ^ 2 + l13.2 ^ 2) * (l23.1 ^ 2 + l23.2 ^ 2) : ℕ) : ℤ),
    ((l12.1 * l12.2 * l13.2 * zc.1 * (l13.1 ^ 2 + l13.2 ^ 2) : ℕ) : ℤ) * ((l23.2 : ℤ) ^ 2 - (l23.1 : ℤ) ^ 2),
    ((l23.1 * l23.2 : ℕ) : ℤ) *
      ((l12.2 : ℤ) ^ 2 * ((l13.1 ^ 2 + l13.2 ^ 2 : ℕ) : ℤ) - (l12.1 : ℤ) ^ 2 * (l13.2 : ℤ) ^ 2),
    (l13.1 ^ 2 + l13.2 ^ 2) * (zc.1 ^ 2 + zc.2 ^ 2))

/-- 0 < tan β < 1
      0 < U, 0 < V₀ + V₁ √R, 0 < (V₀ − U) + V₁ √R
      rule's guard -/
def betaRises (l12 l23 l13 zc : ℕ × ℕ) : Bool :=
  match betaParts l12 l23 l13 zc with
  | (U, V0, V1, R) => decide (0 < U) && decide (surdSign V0 V1 R = 1) && decide (surdSign (V0 - U) V1 R = 1)

/-- Joint condition
      0 < tan β < 1
      lo ≤ sin 2β ≤ hi, sin 2β = 2 U D / (D² + U²), D = V₀ + V₁ √R
      cross-multiplied: P + Q √R ≥ 0, twice -/
def sin2bHolds (lo hi : ℚ) (l12 l23 l13 zc : ℕ × ℕ) : Bool :=
  match betaParts l12 l23 l13 zc with
  | (U, V0, V1, R) =>
    betaRises l12 l23 l13 zc &&
      decide (surdSign (2 * lo.den * U * V0 - lo.num * (V0 ^ 2 + V1 ^ 2 * R + U ^ 2))
        (2 * lo.den * U * V1 - 2 * lo.num * V0 * V1) R ≠ -1) &&
      decide (surdSign (hi.num * (V0 ^ 2 + V1 ^ 2 * R + U ^ 2) - 2 * hi.den * U * V0)
        (2 * hi.num * V0 * V1 - 2 * hi.den * U * V1) R ≠ -1)

/-- ckm_13
      window's reduced fractions, height m·n ≤ 266 (row's lock's height): 7 -/
theorem ckm_13_inside : locksInside (angleSide input_ckm_13_window.1 input_ckm_13_window.2) 266 =
    [(260, 1), (261, 1), (262, 1), (263, 1), (264, 1), (265, 1), (266, 1)] := by
  decide +kernel

/-- ckm_13
      each window lock, height ≤ 266: 0 < tan β < 1
      ckm_12 (13, 3), ckm_23 (24, 1), phase 3 + 7i -/
theorem ckm_13_rises : (locksInside (angleSide input_ckm_13_window.1 input_ckm_13_window.2) 266).all
    (fun t ↦ betaRises (13, 3) (24, 1) t (3, 7)) = true := by
  decide +kernel

/-- ckm_13
      row's lock = first window lock, height order, direct sin 2β window [699/1000, 721/1000] held
      ckm_12 lock (13, 3), ckm_23 lock (24, 1), phase 3 + 7i: (266, 1) -/
theorem ckm_13_joint : (locksInside (angleSide input_ckm_13_window.1 input_ckm_13_window.2) 266).find?
    (fun t ↦ sin2bHolds (699 / 1000) (721 / 1000) (13, 3) (24, 1) t (3, 7)) = some (266, 1) := by
  decide +kernel

/-! ## pmns_12: lock (3, 2), sin^2 theta = 4/13 -/

/-- pmns_12
      1σ window, sin²θ = n²/(m² + n²): low end, high end
      input -/
def input_pmns_12_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((59, 200),
    (319, 1000))

/-- pmns_12
      window's lock = fraction tree's descent = least window fraction: (3, 2) -/
theorem pmns_12_descent :
    treeDescend (angleSide input_pmns_12_window.1 input_pmns_12_window.2) 1000 (0, 1) (1, 0) = (3, 2) ∧
      IsLeast (windowFrom (angleSide input_pmns_12_window.1 input_pmns_12_window.2) 0 1) (3, 2) :=
  angle_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (3, 2)
      word, remainder 0 -/
theorem pmns_12_lock : euclidWord 7 3 2 = [1, 2] := by decide

/-- lock (3, 2) = Axiom Ś's word, given 1/0 -/
theorem pmns_12_lock_given :
    SunyaAxiom.Pair.word ([1, 2] : List ℕ) = (3, 2) := by decide

/-- Angle's rule
      n^2/(m^2 + n^2) = 4/13, cross-multiplied -/
theorem pmns_12_reading : 4 * (3 ^ 2 + 2 ^ 2) = 13 * 2 ^ 2 := by decide

/-- Euclid, 4/13
      row's 3 printed letters -/
theorem pmns_12_word : euclidWord 8 4 13 = [0, 3, 4] := by decide

/-- 4/13 = Axiom Ś's word, given 1/0 -/
theorem pmns_12_word_given :
    SunyaAxiom.Pair.word ([0, 3, 4] : List ℕ) = (4, 13) := by decide

/-- Brahmagupta
      lock (3, 2) = spinor product -/
theorem pmns_12_spinors :
    gprod [spinorZ 13] = (3, 2) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem pmns_12_norm :
    (3 ^ 2 + 2 ^ 2 : ℕ).primeFactorsList = [13] :=
  primeFactorsList_of (by decide) prime_13 (by decide)

/-! ## pmns_23: lock (10, 11), sin^2 theta = 121/221 -/

/-- pmns_23
      1σ window, sin²θ = n²/(m² + n²): low end, high end
      input -/
def input_pmns_23_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((103, 200),
    (551, 1000))

/-- pmns_23
      window's lock = fraction tree's descent = least window fraction: (10, 11) -/
theorem pmns_23_descent :
    treeDescend (angleSide input_pmns_23_window.1 input_pmns_23_window.2) 1000 (0, 1) (1, 0) = (10, 11) ∧
      IsLeast (windowFrom (angleSide input_pmns_23_window.1 input_pmns_23_window.2) 0 1) (10, 11) :=
  angle_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (10, 11)
      word, remainder 0 -/
theorem pmns_23_lock : euclidWord 8 10 11 = [0, 1, 10] := by decide

/-- lock (10, 11) = Axiom Ś's word, given 1/0 -/
theorem pmns_23_lock_given :
    SunyaAxiom.Pair.word ([0, 1, 10] : List ℕ) = (10, 11) := by decide

/-- Angle's rule
      n^2/(m^2 + n^2) = 121/221, cross-multiplied -/
theorem pmns_23_reading : 121 * (10 ^ 2 + 11 ^ 2) = 221 * 11 ^ 2 := by decide

/-- Euclid, 121/221
      row's 7 printed letters -/
theorem pmns_23_word :
    euclidWord 12 121 221 = [0, 1, 1, 4, 1, 3, 5] := by decide

/-- 121/221 = Axiom Ś's word, given 1/0 -/
theorem pmns_23_word_given :
    SunyaAxiom.Pair.word ([0, 1, 1, 4, 1, 3, 5] : List ℕ) = (121, 221) := by decide

/-- Brahmagupta
      lock (10, 11) = spinor product -/
theorem pmns_23_spinors :
    gprod [spinorZ 13, spinorZ 17] = (10, 11) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem pmns_23_norm :
    (10 ^ 2 + 11 ^ 2 : ℕ).primeFactorsList = [13, 17] :=
  primeFactorsList_of (by decide) ⟨prime_13, prime_17⟩ (by decide)

/-! ## pmns_13: lock (20, 3), sin^2 theta = 9/409 -/

/-- pmns_13
      1σ window, sin²θ = n²/(m² + n²): low end, high end
      input -/
def input_pmns_13_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((21, 1000),
    (14, 625))

/-- pmns_13
      window's lock = fraction tree's descent = least window fraction: (20, 3) -/
theorem pmns_13_descent :
    treeDescend (angleSide input_pmns_13_window.1 input_pmns_13_window.2) 1000 (0, 1) (1, 0) = (20, 3) ∧
      IsLeast (windowFrom (angleSide input_pmns_13_window.1 input_pmns_13_window.2) 0 1) (20, 3) :=
  angle_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (20, 3)
      word, remainder 0 -/
theorem pmns_13_lock : euclidWord 8 20 3 = [6, 1, 2] := by decide

/-- lock (20, 3) = Axiom Ś's word, given 1/0 -/
theorem pmns_13_lock_given :
    SunyaAxiom.Pair.word ([6, 1, 2] : List ℕ) = (20, 3) := by decide

/-- Angle's rule
      n^2/(m^2 + n^2) = 9/409, cross-multiplied -/
theorem pmns_13_reading : 9 * (20 ^ 2 + 3 ^ 2) = 409 * 3 ^ 2 := by decide

/-- Euclid, 9/409
      row's 4 printed letters -/
theorem pmns_13_word : euclidWord 9 9 409 = [0, 45, 2, 4] := by decide

/-- 9/409 = Axiom Ś's word, given 1/0 -/
theorem pmns_13_word_given :
    SunyaAxiom.Pair.word ([0, 45, 2, 4] : List ℕ) = (9, 409) := by decide

/-- Brahmagupta
      lock (20, 3) = spinor product -/
theorem pmns_13_spinors :
    gprod [spinorZ 409] = (20, 3) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem pmns_13_norm :
    (20 ^ 2 + 3 ^ 2 : ℕ).primeFactorsList = [409] :=
  primeFactorsList_of (by decide) prime_409 (by decide)

/-! ## dm2_ratio: lock (1, 32), x = 1/32 -/

/-- dm2_ratio
      1σ window, x = m/n: low end, high end
      input -/
def input_dm2_ratio_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((743, 24680),
    (111, 3460))

/-- dm2_ratio
      window's lock = fraction tree's descent = least window fraction: (1, 32) -/
theorem dm2_ratio_descent :
    treeDescend (ratioSide input_dm2_ratio_window.1 input_dm2_ratio_window.2) 1000 (0, 1) (1, 0) = (1, 32) ∧
      IsLeast (windowFrom (ratioSide input_dm2_ratio_window.1 input_dm2_ratio_window.2) 0 1) (1, 32) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (1, 32) = row's fraction
      Euclid: 2 letters, remainder 0 -/
theorem dm2_ratio_word : euclidWord 7 1 32 = [0, 32] := by decide

/-- 1/32 = Axiom Ś's word, given 1/0 -/
theorem dm2_ratio_word_given :
    SunyaAxiom.Pair.word ([0, 32] : List ℕ) = (1, 32) := by decide

/-! ## nu_scale: lock (7009145198050, 1), y = 14018290396100/49128116407347373723802501 -/

/-- nu_scale
      1σ window, coupling⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_nu_scale_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((199511002451025104161,
    31250000000000000000000000000000000000000000000000000000000000000000000),
    (51790462116957548209, 7812500000000000000000000000000000000000000000000000000000000000000000))

/-- nu_scale
      window's lock = fraction tree's descent = least window fraction: (7009145198050, 1) -/
theorem nu_scale_descent :
    treeDescend (couplingSide input_nu_scale_window.1 input_nu_scale_window.2) 1000 (1, 1) (1, 0) = (7009145198050, 1) ∧
      IsLeast (windowFrom (couplingSide input_nu_scale_window.1 input_nu_scale_window.2) 1 1) (7009145198050, 1) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (7009145198050, 1)
      word, remainder 0 -/
theorem nu_scale_lock :
    euclidWord 6 7009145198050 1 = [7009145198050] := by decide

/-- lock (7009145198050, 1) = Axiom Ś's word, given 1/0 -/
theorem nu_scale_lock_given :
    SunyaAxiom.Pair.word ([7009145198050] : List ℕ) = (7009145198050, 1) := by decide

/-- Coupling's rule
      2mn/(m^2 + n^2) = 14018290396100/49128116407347373723802501, cross-multiplied -/
theorem nu_scale_reading :
    14018290396100 * (7009145198050 ^ 2 + 1 ^ 2) = 49128116407347373723802501 * (2 * 7009145198050 * 1) := by decide

/-- Euclid, 14018290396100/49128116407347373723802501: row's 3 printed letters -/
theorem nu_scale_word :
    euclidWord 8 14018290396100 49128116407347373723802501 = [0, 3504572599025, 14018290396100] := by decide

/-- 14018290396100/49128116407347373723802501 = Axiom Ś's word, given 1/0 -/
theorem nu_scale_word_given :
    SunyaAxiom.Pair.word ([0, 3504572599025, 14018290396100] : List ℕ) = (14018290396100, 49128116407347373723802501) := by decide

/-- Brahmagupta
      lock (7009145198050, 1) = spinor product -/
theorem nu_scale_spinors :
    gprod [spinorZ 13, spinorZ 1237, spinorZ 248657, spinorZ 2189521, spinorConj 5611348693, (0, -1)] = (7009145198050, 1) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem nu_scale_norm :
    (7009145198050 ^ 2 + 1 ^ 2 : ℕ).primeFactorsList = [13, 1237, 248657, 2189521, 5611348693] :=
  primeFactorsList_of (by decide) ⟨prime_13, prime_1237, prime_248657, prime_2189521, prime_5611348693⟩ (by decide)

/-! ## mu_e: lock (183817, 889), x = 183817/889 -/

/-- mu_e
      1σ window, x = m/n: low end, high end
      input -/
def input_mu_e_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((2113167464000, 10219979017),
    (10565837780000, 51099895053))

/-- mu_e
      window's lock = fraction tree's descent = least window fraction: (183817, 889) -/
theorem mu_e_descent :
    treeDescend (ratioSide input_mu_e_window.1 input_mu_e_window.2) 1000 (0, 1) (1, 0) = (183817, 889) ∧
      IsLeast (windowFrom (ratioSide input_mu_e_window.1 input_mu_e_window.2) 0 1) (183817, 889) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (183817, 889) = row's fraction
      Euclid: 7 letters, remainder 0 -/
theorem mu_e_word :
    euclidWord 12 183817 889 = [206, 1, 3, 3, 5, 1, 10] := by decide

/-- 183817/889 = Axiom Ś's word, given 1/0 -/
theorem mu_e_word_given :
    SunyaAxiom.Pair.word ([206, 1, 3, 3, 5, 1, 10] : List ℕ) = (183817, 889) := by decide

/-! ## tau_e: lock (6955, 2), x = 6955/2 -/

/-- tau_e
      1σ window, x = m/n: low end, high end
      input -/
def input_tau_e_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((35536800000000, 10219979017),
    (59234000000000, 17033298351))

/-- tau_e
      window's lock = fraction tree's descent = least window fraction: (6955, 2) -/
theorem tau_e_descent :
    treeDescend (ratioSide input_tau_e_window.1 input_tau_e_window.2) 1000 (0, 1) (1, 0) = (6955, 2) ∧
      IsLeast (windowFrom (ratioSide input_tau_e_window.1 input_tau_e_window.2) 0 1) (6955, 2) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (6955, 2) = row's fraction
      Euclid: 2 letters, remainder 0 -/
theorem tau_e_word : euclidWord 7 6955 2 = [3477, 2] := by decide

/-- 6955/2 = Axiom Ś's word, given 1/0 -/
theorem tau_e_word_given :
    SunyaAxiom.Pair.word ([3477, 2] : List ℕ) = (6955, 2) := by decide

/-! ## d_u: lock (9, 4), x = 9/4 -/

/-- d_u
      1σ window, x = m/n: low end, high end
      input -/
def input_d_u_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((463, 223),
    (477, 209))

/-- d_u
      window's lock = fraction tree's descent = least window fraction: (9, 4) -/
theorem d_u_descent :
    treeDescend (ratioSide input_d_u_window.1 input_d_u_window.2) 1000 (0, 1) (1, 0) = (9, 4) ∧
      IsLeast (windowFrom (ratioSide input_d_u_window.1 input_d_u_window.2) 0 1) (9, 4) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (9, 4) = row's fraction
      Euclid: 2 letters, remainder 0 -/
theorem d_u_word : euclidWord 7 9 4 = [2, 4] := by decide

/-- 9/4 = Axiom Ś's word, given 1/0 -/
theorem d_u_word_given :
    SunyaAxiom.Pair.word ([2, 4] : List ℕ) = (9, 4) := by decide

/-! ## proton: lock (8310427, 4526), x = 8310427/4526 -/

/-- proton
      1σ window, x = m/n: low end, high end
      input -/
def input_proton_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((918076336697, 500000000),
    (918076336729, 500000000))

/-- proton
      window's lock = fraction tree's descent = least window fraction: (8310427, 4526) -/
theorem proton_descent :
    treeDescend (ratioSide input_proton_window.1 input_proton_window.2) 1000 (0, 1) (1, 0) = (8310427, 4526) ∧
      IsLeast (windowFrom (ratioSide input_proton_window.1 input_proton_window.2) 0 1) (8310427, 4526) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (8310427, 4526) = row's fraction
      Euclid: 8 letters, remainder 0 -/
theorem proton_word :
    euclidWord 13 8310427 4526 = [1836, 6, 1, 1, 4, 1, 1, 34] := by decide

/-- 8310427/4526 = Axiom Ś's word, given 1/0 -/
theorem proton_word_given :
    SunyaAxiom.Pair.word ([1836, 6, 1, 1, 4, 1, 1, 34] : List ℕ) = (8310427, 4526) := by decide

/-! ## spinors: each odd prime factor p, once: r = rootNegOne p, r² ≡ −1 (p)
      Hermite–Serret's descent (`AlphaRoutes.spinorOf`: Euclid (p, r), stop: remainder < √p) = spinor (a, b), a² + b² = p -/

/-- spinor (1, 1), norm 2
      p = 2 alone, no odd root -/
theorem spinor_2 : (1 : Nat) ^ 2 + 1 ^ 2 = 2 := by decide

/-- spinor (2, 1), norm 5
      Hermite–Serret's descent -/
theorem spinor_5 :
    (rootNegOne 5 ^ 2 + 1) % 5 = 0 ∧
    spinorOf 5 = (2, 1) ∧
    (2 : Nat) ^ 2 + 1 ^ 2 = 5 := by decide +kernel

/-- spinor (3, 2), norm 13 -/
theorem spinor_13 :
    (rootNegOne 13 ^ 2 + 1) % 13 = 0 ∧
    spinorOf 13 = (3, 2) ∧
    (3 : Nat) ^ 2 + 2 ^ 2 = 13 := by decide +kernel

/-- spinor (4, 1), norm 17
      Hermite–Serret's descent -/
theorem spinor_17 :
    (rootNegOne 17 ^ 2 + 1) % 17 = 0 ∧
    spinorOf 17 = (4, 1) ∧
    (4 : Nat) ^ 2 + 1 ^ 2 = 17 := by decide +kernel

/-- spinor (5, 2), norm 29
      Hermite–Serret's descent -/
theorem spinor_29 :
    (rootNegOne 29 ^ 2 + 1) % 29 = 0 ∧
    spinorOf 29 = (5, 2) ∧
    (5 : Nat) ^ 2 + 2 ^ 2 = 29 := by decide +kernel

/-- spinor (5, 4), norm 41
      Hermite–Serret's descent -/
theorem spinor_41 :
    (rootNegOne 41 ^ 2 + 1) % 41 = 0 ∧
    spinorOf 41 = (5, 4) ∧
    (5 : Nat) ^ 2 + 4 ^ 2 = 41 := by decide +kernel

/-- spinor (7, 2), norm 53
      Hermite–Serret's descent -/
theorem spinor_53 :
    (rootNegOne 53 ^ 2 + 1) % 53 = 0 ∧
    spinorOf 53 = (7, 2) ∧
    (7 : Nat) ^ 2 + 2 ^ 2 = 53 := by decide +kernel

/-- spinor (8, 5), norm 89
      Hermite–Serret's descent -/
theorem spinor_89 :
    (rootNegOne 89 ^ 2 + 1) % 89 = 0 ∧
    spinorOf 89 = (8, 5) ∧
    (8 : Nat) ^ 2 + 5 ^ 2 = 89 := by decide +kernel

/-- spinor (8, 7), norm 113 -/
theorem spinor_113 :
    (rootNegOne 113 ^ 2 + 1) % 113 = 0 ∧
    spinorOf 113 = (8, 7) ∧
    (8 : Nat) ^ 2 + 7 ^ 2 = 113 := by decide +kernel

/-- spinor (13, 2), norm 173
      Hermite–Serret's descent -/
theorem spinor_173 :
    (rootNegOne 173 ^ 2 + 1) % 173 = 0 ∧
    spinorOf 173 = (13, 2) ∧
    (13 : Nat) ^ 2 + 2 ^ 2 = 173 := by decide +kernel

/-- spinor (15, 2), norm 229
      Hermite–Serret's descent -/
theorem spinor_229 :
    (rootNegOne 229 ^ 2 + 1) % 229 = 0 ∧
    spinorOf 229 = (15, 2) ∧
    (15 : Nat) ^ 2 + 2 ^ 2 = 229 := by decide +kernel

/-- spinor (16, 1), norm 257
      Hermite–Serret's descent -/
theorem spinor_257 :
    (rootNegOne 257 ^ 2 + 1) % 257 = 0 ∧
    spinorOf 257 = (16, 1) ∧
    (16 : Nat) ^ 2 + 1 ^ 2 = 257 := by decide +kernel

/-- spinor (17, 2), norm 293
      Hermite–Serret's descent -/
theorem spinor_293 :
    (rootNegOne 293 ^ 2 + 1) % 293 = 0 ∧
    spinorOf 293 = (17, 2) ∧
    (17 : Nat) ^ 2 + 2 ^ 2 = 293 := by decide +kernel

/-- spinor (17, 8), norm 353
      Hermite–Serret's descent -/
theorem spinor_353 :
    (rootNegOne 353 ^ 2 + 1) % 353 = 0 ∧
    spinorOf 353 = (17, 8) ∧
    (17 : Nat) ^ 2 + 8 ^ 2 = 353 := by decide +kernel

/-- spinor (20, 3), norm 409 -/
theorem spinor_409 :
    (rootNegOne 409 ^ 2 + 1) % 409 = 0 ∧
    spinorOf 409 = (20, 3) ∧
    (20 : Nat) ^ 2 + 3 ^ 2 = 409 := by decide +kernel

/-- spinor (20, 7), norm 449
      Hermite–Serret's descent -/
theorem spinor_449 :
    (rootNegOne 449 ^ 2 + 1) % 449 = 0 ∧
    spinorOf 449 = (20, 7) ∧
    (20 : Nat) ^ 2 + 7 ^ 2 = 449 := by decide +kernel

/-- spinor (21, 10), norm 541
      Hermite–Serret's descent -/
theorem spinor_541 :
    (rootNegOne 541 ^ 2 + 1) % 541 = 0 ∧
    spinorOf 541 = (21, 10) ∧
    (21 : Nat) ^ 2 + 10 ^ 2 = 541 := by decide +kernel

/-- spinor (24, 1), norm 577 -/
theorem spinor_577 :
    (rootNegOne 577 ^ 2 + 1) % 577 = 0 ∧
    spinorOf 577 = (24, 1) ∧
    (24 : Nat) ^ 2 + 1 ^ 2 = 577 := by decide +kernel

/-- spinor (18, 17), norm 613
      Hermite–Serret's descent -/
theorem spinor_613 :
    (rootNegOne 613 ^ 2 + 1) % 613 = 0 ∧
    spinorOf 613 = (18, 17) ∧
    (18 : Nat) ^ 2 + 17 ^ 2 = 613 := by decide +kernel

/-- spinor (19, 16), norm 617
      Hermite–Serret's descent -/
theorem spinor_617 :
    (rootNegOne 617 ^ 2 + 1) % 617 = 0 ∧
    spinorOf 617 = (19, 16) ∧
    (19 : Nat) ^ 2 + 16 ^ 2 = 617 := by decide +kernel

/-- spinor (34, 9), norm 1237
      Hermite–Serret's descent -/
theorem spinor_1237 :
    (rootNegOne 1237 ^ 2 + 1) % 1237 = 0 ∧
    spinorOf 1237 = (34, 9) ∧
    (34 : Nat) ^ 2 + 9 ^ 2 = 1237 := by decide +kernel

/-- spinor (40, 11), norm 1721
      Hermite–Serret's descent -/
theorem spinor_1721 :
    (rootNegOne 1721 ^ 2 + 1) % 1721 = 0 ∧
    spinorOf 1721 = (40, 11) ∧
    (40 : Nat) ^ 2 + 11 ^ 2 = 1721 := by decide +kernel

/-- spinor (48, 13), norm 2473
      Hermite–Serret's descent -/
theorem spinor_2473 :
    (rootNegOne 2473 ^ 2 + 1) % 2473 = 0 ∧
    spinorOf 2473 = (48, 13) ∧
    (48 : Nat) ^ 2 + 13 ^ 2 = 2473 := by decide +kernel

/-- spinor (137, 10), norm 18869
      Hermite–Serret's descent -/
theorem spinor_18869 :
    (rootNegOne 18869 ^ 2 + 1) % 18869 = 0 ∧
    spinorOf 18869 = (137, 10) ∧
    (137 : Nat) ^ 2 + 10 ^ 2 = 18869 := by decide +kernel

/-- spinor (133, 92), norm 26153
      Hermite–Serret's descent -/
theorem spinor_26153 :
    (rootNegOne 26153 ^ 2 + 1) % 26153 = 0 ∧
    spinorOf 26153 = (133, 92) ∧
    (133 : Nat) ^ 2 + 92 ^ 2 = 26153 := by decide +kernel

/-- spinor (210, 11), norm 44221
      Hermite–Serret's descent -/
theorem spinor_44221 :
    (rootNegOne 44221 ^ 2 + 1) % 44221 = 0 ∧
    spinorOf 44221 = (210, 11) ∧
    (210 : Nat) ^ 2 + 11 ^ 2 = 44221 := by decide +kernel

/-- spinor (230, 17), norm 53189 -/
theorem spinor_53189 :
    (rootNegOne 53189 ^ 2 + 1) % 53189 = 0 ∧
    spinorOf 53189 = (230, 17) ∧
    (230 : Nat) ^ 2 + 17 ^ 2 = 53189 := by decide +kernel

/-- spinor (361, 344), norm 248657
      Hermite–Serret's descent -/
theorem spinor_248657 :
    (rootNegOne 248657 ^ 2 + 1) % 248657 = 0 ∧
    spinorOf 248657 = (361, 344) ∧
    (361 : Nat) ^ 2 + 344 ^ 2 = 248657 := by decide +kernel

/-- spinor (631, 220), norm 446561
      Hermite–Serret's descent -/
theorem spinor_446561 :
    (rootNegOne 446561 ^ 2 + 1) % 446561 = 0 ∧
    spinorOf 446561 = (631, 220) ∧
    (631 : Nat) ^ 2 + 220 ^ 2 = 446561 := by decide +kernel

/-- spinor (810, 91), norm 664381
      Hermite–Serret's descent -/
theorem spinor_664381 :
    (rootNegOne 664381 ^ 2 + 1) % 664381 = 0 ∧
    spinorOf 664381 = (810, 91) ∧
    (810 : Nat) ^ 2 + 91 ^ 2 = 664381 := by decide +kernel

/-- spinor (1464, 215), norm 2189521
      Hermite–Serret's descent -/
theorem spinor_2189521 :
    (rootNegOne 2189521 ^ 2 + 1) % 2189521 = 0 ∧
    spinorOf 2189521 = (1464, 215) ∧
    (1464 : Nat) ^ 2 + 215 ^ 2 = 2189521 := by decide +kernel

/-- spinor (1861, 1860), norm 6922921
      Hermite–Serret's descent -/
theorem spinor_6922921 :
    (rootNegOne 6922921 ^ 2 + 1) % 6922921 = 0 ∧
    spinorOf 6922921 = (1861, 1860) ∧
    (1861 : Nat) ^ 2 + 1860 ^ 2 = 6922921 := by decide +kernel

/-- spinor (46844, 15615), norm 2438188561
      Hermite–Serret's descent -/
theorem spinor_2438188561 :
    (rootNegOne 2438188561 ^ 2 + 1) % 2438188561 = 0 ∧
    spinorOf 2438188561 = (46844, 15615) ∧
    (46844 : Nat) ^ 2 + 15615 ^ 2 = 2438188561 := by decide +kernel

/-- spinor (73657, 13638), norm 5611348693
      Hermite–Serret's descent -/
theorem spinor_5611348693 :
    (rootNegOne 5611348693 ^ 2 + 1) % 5611348693 = 0 ∧
    spinorOf 5611348693 = (73657, 13638) ∧
    (73657 : Nat) ^ 2 + 13638 ^ 2 = 5611348693 := by decide +kernel

/-- spinor (344824, 116341), norm 132438819257 -/
theorem spinor_132438819257 :
    (rootNegOne 132438819257 ^ 2 + 1) % 132438819257 = 0 ∧
    spinorOf 132438819257 = (344824, 116341) ∧
    (344824 : Nat) ^ 2 + 116341 ^ 2 = 132438819257 :=
  ⟨AlphaRoutes.sqrt_neg_one, AlphaRoutes.hermite_serret, AlphaRoutes.spinor_norm⟩

/-! ## gauge locks: shared spinors
      (2 + i) ∣ m + ni ⟺ 5 ∣ m − 2n; (2 − i) ∣ m + ni ⟺ 5 ∣ m + 2n
      first window lock, height order, 10 ∣ m² + n²: alpha_mz_os, zpole -/

/-- (2 + i) ∣ m + ni ⟺ 5 ∣ m − 2n -/
theorem recoil_dvd_iff (m n : ℤ) :
    (∃ q : ℤ × ℤ, gmul (2, 1) q = (m, n)) ↔ (5 : ℤ) ∣ m - 2 * n := by
  constructor
  · rintro ⟨⟨a, b⟩, h⟩
    simp only [gmul, Prod.mk.injEq] at h
    obtain ⟨h1, h2⟩ := h
    exact ⟨-b, by omega⟩
  · rintro ⟨k, hk⟩
    exact ⟨(2 * k + n, -k), by simp only [gmul, Prod.mk.injEq]; constructor <;> omega⟩

/-- (2 − i) ∣ m + ni ⟺ 5 ∣ m + 2n -/
theorem recoil_conj_dvd_iff (m n : ℤ) :
    (∃ q : ℤ × ℤ, gmul (2, -1) q = (m, n)) ↔ (5 : ℤ) ∣ m + 2 * n := by
  constructor
  · rintro ⟨⟨a, b⟩, h⟩
    simp only [gmul, Prod.mk.injEq] at h
    obtain ⟨h1, h2⟩ := h
    exact ⟨b, by omega⟩
  · rintro ⟨k, hk⟩
    exact ⟨(2 * k - n, k), by simp only [gmul, Prod.mk.injEq]; constructor <;> omega⟩

/-- 5 ∣ m − 2n, 5 ∣ m + 2n ⟹ 5 ∣ m, 5 ∣ n -/
theorem recoil_one_side (m n : ℤ) (h1 : (5 : ℤ) ∣ m - 2 * n) (h2 : (5 : ℤ) ∣ m + 2 * n) :
    (5 : ℤ) ∣ m ∧
    (5 : ℤ) ∣ n := by
  omega

/-- 10 ∣ m² + n²
      locks: alpha, alpha_mz, sw_onshell, sw_msbar, alpha_s
      picks: (2837, 11), (257, 19) -/
theorem gauge_class :
    (1150813 ^ 2 + 4199 ^ 2) % 10 = 0 ∧
    (1791 ^ 2 + 7 ^ 2) % 10 = 0 ∧
    (69 ^ 2 + 37 ^ 2) % 10 = 0 ∧
    (31 ^ 2 + 17 ^ 2) % 10 = 0 ∧
    (17 ^ 2 + 1 ^ 2) % 10 = 0 ∧
    (2837 ^ 2 + 11 ^ 2) % 10 = 0 ∧
    (257 ^ 2 + 19 ^ 2) % 10 = 0 := by
  decide

/-- 10 ∤ m² + n²
      own locks (2063, 8), (27, 2); zpole row lock (230, 17) -/
theorem gauge_outside :
    (2063 ^ 2 + 8 ^ 2) % 10 ≠ 0 ∧
    (27 ^ 2 + 2 ^ 2) % 10 ≠ 0 ∧
    (230 ^ 2 + 17 ^ 2) % 10 ≠ 0 := by
  decide

/-- recoil's sign
      (2 + i): alpha, sw_onshell, alpha_s, pick (2837, 11)
      (2 − i): alpha_mz, sw_msbar, pick (257, 19) -/
theorem gauge_recoil_signs :
    (5 : ℤ) ∣ 1150813 - 2 * 4199 ∧
    (5 : ℤ) ∣ 69 - 2 * 37 ∧
    (5 : ℤ) ∣ 17 - 2 * 1 ∧
    (5 : ℤ) ∣ 2837 - 2 * 11 ∧
    (5 : ℤ) ∣ 1791 + 2 * 7 ∧
    (5 : ℤ) ∣ 31 + 2 * 17 ∧
    (5 : ℤ) ∣ 257 + 2 * 19 := by
  decide

/-- A_LR, SLD
      1σ window, A⁴ = (2mn)⁴/(m² + n²)⁴: low end, high end
      input -/
def input_asym_lr_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((3098761560243441, 6250000000000000000),
    (3473490875996241, 6250000000000000000))

/-- A_LR, SLD
      window's lock = fraction tree's descent = least window fraction: (13, 1) -/
theorem asym_lr_descent :
    treeDescend (couplingSide input_asym_lr_window.1 input_asym_lr_window.2) 1000 (1, 1) (1, 0) = (13, 1) ∧
      IsLeast (windowFrom (couplingSide input_asym_lr_window.1 input_asym_lr_window.2) 1 1) (13, 1) :=
  coupling_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Coupling's rule
      2mn/(m^2 + n^2) = 13/85, cross-multiplied -/
theorem asym_lr_reading : 13 * (13 ^ 2 + 1 ^ 2) = 85 * (2 * 13 * 1) := by decide

/-- Brahmagupta
      lock (13, 1) = spinor product -/
theorem asym_lr_spinors :
    gprod [spinorZ 2, spinorConj 5, spinorConj 17] = (13, 1) := by decide +kernel

/-- Brahmagupta
      (13 + i)(137 − 10i) = 1791 + 7i: A_LR's lock ∣ alpha_mz's lock -/
theorem contain_alpha_mz : gmul (13, 1) (137, -10) = (1791, 7) := by decide

/-- alpha_mz_os
      side(257, 1) = −1, side(258, 1) = 1 -/
theorem pick_os_window_ends :
    couplingSide input_alpha_mz_os_window.1 input_alpha_mz_os_window.2 257 1 = -1 ∧
    couplingSide input_alpha_mz_os_window.1 input_alpha_mz_os_window.2 258 1 = 1 := by
  decide

/-- alpha_mz_os
      window lock, q ≤ p ⟹ 257q < p < 258q
      AlphaRoutes.couplingSide_mono -/
theorem pick_os_window_strip {p q : ℕ} (hq : 0 < q) (hqp : q ≤ p)
    (hin : couplingSide input_alpha_mz_os_window.1 input_alpha_mz_os_window.2 p q = 0) :
    257 * q < p ∧ p < 258 * q := by
  obtain ⟨h257, h258⟩ := pick_os_window_ends
  constructor
  · by_contra hc
    have hm := AlphaRoutes.couplingSide_mono input_alpha_mz_os_window.1 input_alpha_mz_os_window.2 hq one_pos hqp
      (show p * 1 ≤ 257 * q by omega)
    rw [h257, hin] at hm
    omega
  · by_contra hc
    have hm := AlphaRoutes.couplingSide_mono input_alpha_mz_os_window.1 input_alpha_mz_os_window.2 one_pos hq
      (show 1 ≤ 258 by omega) (show 258 * q ≤ p * 1 by omega)
    rw [h258, hin] at hm
    omega

/-- alpha_mz_os
      q ≤ 11, 257q < p < 258q, window lock, 10 ∣ p² + q² ⟹ 2837·11 ≤ p·q -/
theorem pick_os_strip_check :
    ∀ q ∈ List.range 12, ∀ p ∈ List.range' (257 * q + 1) (q - 1), couplingSide input_alpha_mz_os_window.1 input_alpha_mz_os_window.2 p q = 0 → (p ^ 2 + q ^ 2) % 10 = 0 → 2837 * 11 ≤ p * q := by
  decide +kernel

/-- alpha_mz_os
      (2837, 11) ∈ window, 10 ∣ m² + n²
      least height p·q: window locks, 10 ∣ m² + n², x ≥ 1 -/
theorem pick_alpha_mz_os :
    couplingSide input_alpha_mz_os_window.1 input_alpha_mz_os_window.2 2837 11 = 0 ∧
    (2837 ^ 2 + 11 ^ 2) % 10 = 0 ∧
    ∀ p q : ℕ, 0 < q → q ≤ p → couplingSide input_alpha_mz_os_window.1 input_alpha_mz_os_window.2 p q = 0 → (p ^ 2 + q ^ 2) % 10 = 0 → 2837 * 11 ≤ p * q := by
  refine ⟨by decide, by decide, fun p q hq hqp hin hcls ↦ ?_⟩
  obtain ⟨hlo, hhi⟩ := pick_os_window_strip hq hqp hin
  by_contra hlt
  have hlt' : p * q < 2837 * 11 := Nat.lt_of_not_le hlt
  have hq11 : q ≤ 11 := by
    by_contra h12
    have h1 : 257 * q ≤ p := le_of_lt hlo
    have h2 : 12 ≤ q := by omega
    have : 257 * 144 ≤ p * q := by nlinarith
    linarith
  have hmem_q : q ∈ List.range 12 := List.mem_range.mpr (by omega)
  have hmem_p : p ∈ List.range' (257 * q + 1) (q - 1) := List.mem_range'_1.mpr ⟨by omega, by omega⟩
  exact hlt (pick_os_strip_check q hmem_q p hmem_p hin hcls)

/-- Coupling's rule, inverted
      (m^2 + n^2)/(2mn) = 4024345/31207, cross-multiplied -/
theorem pick_os_reading :
    4024345 * (2 * 2837 * 11) = 31207 * (2837 ^ 2 + 11 ^ 2) := by decide

/-- Brahmagupta
      pick (2837, 11) = spinor product -/
theorem pick_os_spinors :
    gprod [spinorZ 2, spinorZ 5, spinorConj 13, spinorZ 101, spinorConj 613] = (2837, 11) := by decide +kernel

/-- Brahmagupta
      (69 + 37i)(32 − 17i) = 2837 + 11i: sw_onshell's lock ∣ pick (2837, 11) -/
theorem contain_pick_os : gmul (69, 37) (32, -17) = (2837, 11) := by decide

/-- zpole
      first window lock, height order, 10 ∣ m² + n²: (257, 19) -/
theorem pick_zpole :
    (locksInside (zpoleSide input_zpole_window.1 input_zpole_window.2) 4883).find? (fun t ↦ (t.1 ^ 2 + t.2 ^ 2) % 10 == 0) = some (257, 19) := by
  decide +kernel

/-- zpole
      pick (257, 19): sin²θ_eff − vm ∈ shift's window, vm = sw_msbar's lock (31, 17)'s sin²θ -/
theorem pick_zpole_link :
    zShiftHolds (17 ^ 2, 31 ^ 2 + 17 ^ 2) input_zpole_shift.1 input_zpole_shift.2 (257, 19) = true := by
  decide

/-- Effective angle's rule
      (m − n)/(4m) = 119/514, cross-multiplied -/
theorem pick_zpole_reading : 119 * (4 * 257) = 514 * (257 - 19) := by decide

/-- Brahmagupta
      pick (257, 19) = spinor product -/
theorem pick_zpole_spinors :
    gprod [spinorZ 2, spinorConj 5, spinorConj 29, spinorZ 229] = (257, 19) := by decide +kernel

/-- Brahmagupta
      (1 + 17i)(2 − 15i) = 257 + 19i: optical depth's lock (1, 17), 6_0_BigBang.lean ∣ pick (257, 19) -/
theorem contain_pick_zpole : gmul (1, 17) (2, -15) = (257, 19) := by decide

/-! ## printed: each window = row's formula, printed values' ends
      input: (value, standard uncertainty); two-sided: (value, −, +)
      `input_<row>_printed`: kernel evaluates formula, compares window -/

/-- Fraction's pair, lowest terms
      (numerator, denominator) -/
def fracOf (q : ℚ) : ℕ × ℕ := (q.num.natAbs, q.den)

/-- input (value, uncertainty)
      low end: value − uncertainty -/
def lowEnd (v : ℚ × ℚ) : ℚ := v.1 - v.2

/-- input (value, uncertainty)
      high end: value + uncertainty -/
def highEnd (v : ℚ × ℚ) : ℚ := v.1 + v.2

/-- 1/α
      CODATA 2022
      input -/
def input_alpha_inv : ℚ × ℚ := (137035999177 / 10 ^ 9, 21 / 10 ^ 9)

/-- 1/α(M_Z), MS-bar, five flavours
      PDG 2025, electroweak review
      input -/
def input_alpha_inv_mz : ℚ × ℚ := (127930 / 10 ^ 3, 8 / 10 ^ 3)

/-- 1/α(M_Z), shell scheme
      Davier 2019, eq. 9
      input -/
def input_alpha_inv_mz_os : ℚ × ℚ := (128947 / 10 ^ 3, 13 / 10 ^ 3)

/-- M_W, GeV
      PDG 2026
      input -/
def input_M_W : ℚ × ℚ := (803625 / 10 ^ 4, 77 / 10 ^ 4)

/-- sin²θ_W(M_Z), MS-bar
      PDG 2026, Table 1.1
      input -/
def input_s2_msbar : ℚ × ℚ := (23122 / 10 ^ 5, 6 / 10 ^ 5)

/-- sin²θ_eff, SM fit
      PDG 2026, Table 10.2
      input -/
def input_s2_eff : ℚ × ℚ := (23154 / 10 ^ 5, 6 / 10 ^ 5)

/-- α_s(M_Z)
      PDG 2026, Table 1.1
      input -/
def input_alpha_s : ℚ × ℚ := (1180 / 10 ^ 4, 9 / 10 ^ 4)

/-- G_F, GeV⁻²
      PDG 2026, Table 1.1
      input -/
def input_G_F : ℚ × ℚ := (11663785 / 10 ^ 12, 6 / 10 ^ 12)

/-- m_H, GeV
      PDG 2026
      input -/
def input_m_H : ℚ × ℚ := (12513 / 10 ^ 2, 11 / 10 ^ 2)

/-- m_u, GeV
      printed MeV
      MS-bar, 2 GeV
      PDG 2026
      input -/
def input_m_u : ℚ × ℚ := (216 / 10 ^ 5, 7 / 10 ^ 5)

/-- m_d, GeV
      printed MeV
      MS-bar, 2 GeV
      PDG 2026
      input -/
def input_m_d : ℚ × ℚ := (470 / 10 ^ 5, 7 / 10 ^ 5)

/-- m_s, GeV
      printed MeV
      MS-bar, 2 GeV
      PDG 2026
      input -/
def input_m_s : ℚ × ℚ := (929 / 10 ^ 4, 7 / 10 ^ 4)

/-- m_c, GeV
      MS-bar, m_c
      PDG 2026
      input -/
def input_m_c : ℚ × ℚ := (12729 / 10 ^ 4, 45 / 10 ^ 4)

/-- m_b, GeV
      MS-bar, m_b
      PDG 2026
      input -/
def input_m_b : ℚ × ℚ := (4186 / 10 ^ 3, 6 / 10 ^ 3)

/-- m_t, GeV
      direct measurements
      PDG 2026
      input -/
def input_m_t : ℚ × ℚ := (17260 / 10 ^ 2, 27 / 10 ^ 2)

/-- sin θ₁₂, CKM
      PDG 2026, CKM review, eq. 12.28
      input -/
def input_ckm_s12 : ℚ × ℚ := (22517 / 10 ^ 5, 68 / 10 ^ 5)

/-- sin θ₂₃, CKM
      (value, −, +)
      PDG 2026, CKM review, eq. 12.28
      input -/
def input_ckm_s23 : ℚ × ℚ × ℚ := (4189 / 10 ^ 5, 69 / 10 ^ 5, 81 / 10 ^ 5)

/-- sin θ₁₃, CKM
      (value, −, +)
      PDG 2026, CKM review, eq. 12.28
      input -/
def input_ckm_s13 : ℚ × ℚ × ℚ := (3763 / 10 ^ 6, 83 / 10 ^ 6, 88 / 10 ^ 6)

/-- sin²θ₁₂, PMNS
      PDG 2026, leptons summary
      input -/
def input_pmns_s2_12 : ℚ × ℚ := (307 / 10 ^ 3, 12 / 10 ^ 3)

/-- sin²θ₂₃, PMNS, normal order
      PDG 2026, leptons summary
      input -/
def input_pmns_s2_23 : ℚ × ℚ := (533 / 10 ^ 3, 18 / 10 ^ 3)

/-- sin²θ₁₃, PMNS
      PDG 2026, leptons summary
      input -/
def input_pmns_s2_13 : ℚ × ℚ := (217 / 10 ^ 4, 7 / 10 ^ 4)

/-- Δm²₂₁, eV²
      PDG 2026, leptons summary
      input -/
def input_dm2_21 : ℚ × ℚ := (760 / 10 ^ 7, 17 / 10 ^ 7)

/-- Δm²₃₂, eV², normal order
      PDG 2026, leptons summary
      input -/
def input_dm2_32 : ℚ × ℚ := (2445 / 10 ^ 6, 23 / 10 ^ 6)

/-- m_p/m_e
      CODATA 2022
      input -/
def input_mp_me : ℚ × ℚ := (1836152673426 / 10 ^ 9, 32 / 10 ^ 9)

/-- A_LR, SLD
      PDG 2026, Table 10.3
      input -/
def input_A_LR : ℚ × ℚ := (15138 / 10 ^ 5, 216 / 10 ^ 5)

/-- alpha
      window = printed 1/α's ends, coupling⁴: (1/high)⁴, (1/low)⁴ -/
theorem input_alpha_printed :
    input_alpha_window =
      (fracOf ((1 / highEnd input_alpha_inv) ^ 4),
        fracOf ((1 / lowEnd input_alpha_inv) ^ 4)) := by
  decide +kernel

/-- alpha_mz
      window = printed 1/α's ends, coupling⁴: (1/high)⁴, (1/low)⁴ -/
theorem input_alpha_mz_printed :
    input_alpha_mz_window =
      (fracOf ((1 / highEnd input_alpha_inv_mz) ^ 4),
        fracOf ((1 / lowEnd input_alpha_inv_mz) ^ 4)) := by
  decide +kernel

/-- alpha_mz_os
      window = printed 1/α's ends, coupling⁴: (1/high)⁴, (1/low)⁴ -/
theorem input_alpha_mz_os_printed :
    input_alpha_mz_os_window =
      (fracOf ((1 / highEnd input_alpha_inv_mz_os) ^ 4),
        fracOf ((1 / lowEnd input_alpha_inv_mz_os) ^ 4)) := by
  decide +kernel

/-- sw_onshell
      window = 1 − M_W²/M_Z², printed ends: M_W high, M_Z low | M_W low, M_Z high -/
theorem input_sw_onshell_printed :
    input_sw_onshell_window =
      (fracOf (1 - highEnd input_M_W ^ 2 / lowEnd input_M_Z ^ 2),
        fracOf (1 - lowEnd input_M_W ^ 2 / highEnd input_M_Z ^ 2)) := by
  decide +kernel

/-- sw_msbar
      window = printed ends -/
theorem input_sw_msbar_printed :
    input_sw_msbar_window =
      (fracOf (lowEnd input_s2_msbar),
        fracOf (highEnd input_s2_msbar)) := by
  decide +kernel

/-- zpole
      window = printed ends -/
theorem input_zpole_printed :
    input_zpole_window =
      (fracOf (lowEnd input_s2_eff),
        fracOf (highEnd input_s2_eff)) := by
  decide +kernel

/-- alpha_s
      window = printed ends' fourth powers -/
theorem input_alpha_s_printed :
    input_alpha_s_window =
      (fracOf (lowEnd input_alpha_s ^ 4),
        fracOf (highEnd input_alpha_s ^ 4)) := by
  decide +kernel

/-- lambda
      window = λ⁴ = (G_F m_H²)⁴/4, printed ends: low, low | high, high -/
theorem input_lambda_printed :
    input_lambda_window =
      (fracOf ((lowEnd input_G_F * lowEnd input_m_H ^ 2) ^ 4 / 4),
        fracOf ((highEnd input_G_F * highEnd input_m_H ^ 2) ^ 4 / 4)) := by
  decide +kernel

/-- y_e
      window = y⁴ = 8 G_F² m⁴, printed ends: low, low | high, high -/
theorem input_y_e_printed :
    input_y_e_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * lowEnd input_m_e ^ 4),
        fracOf (8 * highEnd input_G_F ^ 2 * highEnd input_m_e ^ 4)) := by
  decide +kernel

/-- y_mu
      window = y⁴ = 8 G_F² m⁴, printed ends: low, low | high, high -/
theorem input_y_mu_printed :
    input_y_mu_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * lowEnd input_m_mu ^ 4),
        fracOf (8 * highEnd input_G_F ^ 2 * highEnd input_m_mu ^ 4)) := by
  decide +kernel

/-- y_tau
      window = y⁴ = 8 G_F² m⁴, printed ends: low, low | high, high -/
theorem input_y_tau_printed :
    input_y_tau_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * lowEnd input_m_tau ^ 4),
        fracOf (8 * highEnd input_G_F ^ 2 * highEnd input_m_tau ^ 4)) := by
  decide +kernel

/-- y_u
      window = y⁴ = 8 G_F² m⁴, printed ends: low, low | high, high -/
theorem input_y_u_printed :
    input_y_u_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * lowEnd input_m_u ^ 4),
        fracOf (8 * highEnd input_G_F ^ 2 * highEnd input_m_u ^ 4)) := by
  decide +kernel

/-- y_d
      window = y⁴ = 8 G_F² m⁴, printed ends: low, low | high, high -/
theorem input_y_d_printed :
    input_y_d_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * lowEnd input_m_d ^ 4),
        fracOf (8 * highEnd input_G_F ^ 2 * highEnd input_m_d ^ 4)) := by
  decide +kernel

/-- y_s
      window = y⁴ = 8 G_F² m⁴, printed ends: low, low | high, high -/
theorem input_y_s_printed :
    input_y_s_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * lowEnd input_m_s ^ 4),
        fracOf (8 * highEnd input_G_F ^ 2 * highEnd input_m_s ^ 4)) := by
  decide +kernel

/-- y_c
      window = y⁴ = 8 G_F² m⁴, printed ends: low, low | high, high -/
theorem input_y_c_printed :
    input_y_c_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * lowEnd input_m_c ^ 4),
        fracOf (8 * highEnd input_G_F ^ 2 * highEnd input_m_c ^ 4)) := by
  decide +kernel

/-- y_b
      window = y⁴ = 8 G_F² m⁴, printed ends: low, low | high, high -/
theorem input_y_b_printed :
    input_y_b_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * lowEnd input_m_b ^ 4),
        fracOf (8 * highEnd input_G_F ^ 2 * highEnd input_m_b ^ 4)) := by
  decide +kernel

/-- y_t
      window = y⁴ = 8 G_F² m⁴, printed ends: low, low | high, high -/
theorem input_y_t_printed :
    input_y_t_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * lowEnd input_m_t ^ 4),
        fracOf (8 * highEnd input_G_F ^ 2 * highEnd input_m_t ^ 4)) := by
  decide +kernel

/-- ckm_12
      window = printed ends' squares -/
theorem input_ckm_12_printed :
    input_ckm_12_window =
      (fracOf (lowEnd input_ckm_s12 ^ 2),
        fracOf (highEnd input_ckm_s12 ^ 2)) := by
  decide +kernel

/-- ckm_23
      window = printed ends' squares -/
theorem input_ckm_23_printed :
    input_ckm_23_window =
      (fracOf ((input_ckm_s23.1 - input_ckm_s23.2.1) ^ 2),
        fracOf ((input_ckm_s23.1 + input_ckm_s23.2.2) ^ 2)) := by
  decide +kernel

/-- ckm_13
      window = printed ends' squares -/
theorem input_ckm_13_printed :
    input_ckm_13_window =
      (fracOf ((input_ckm_s13.1 - input_ckm_s13.2.1) ^ 2),
        fracOf ((input_ckm_s13.1 + input_ckm_s13.2.2) ^ 2)) := by
  decide +kernel

/-- pmns_12
      window = printed ends -/
theorem input_pmns_12_printed :
    input_pmns_12_window =
      (fracOf (lowEnd input_pmns_s2_12),
        fracOf (highEnd input_pmns_s2_12)) := by
  decide +kernel

/-- pmns_23
      window = printed ends -/
theorem input_pmns_23_printed :
    input_pmns_23_window =
      (fracOf (lowEnd input_pmns_s2_23),
        fracOf (highEnd input_pmns_s2_23)) := by
  decide +kernel

/-- pmns_13
      window = printed ends -/
theorem input_pmns_13_printed :
    input_pmns_13_window =
      (fracOf (lowEnd input_pmns_s2_13),
        fracOf (highEnd input_pmns_s2_13)) := by
  decide +kernel

/-- dm2_ratio
      window = Δm²₂₁/Δm²₃₂, printed ends: low/high | high/low -/
theorem input_dm2_ratio_printed :
    input_dm2_ratio_window =
      (fracOf (lowEnd input_dm2_21 / highEnd input_dm2_32),
        fracOf (highEnd input_dm2_21 / lowEnd input_dm2_32)) := by
  decide +kernel

/-- nu_scale
      window = 8 G_F² (Δm²₃₂)², Δm² GeV², printed ends: low, low | high, high -/
theorem input_nu_scale_printed :
    input_nu_scale_window =
      (fracOf (8 * lowEnd input_G_F ^ 2 * (lowEnd input_dm2_32 / 10 ^ 18) ^ 2),
        fracOf (8 * highEnd input_G_F ^ 2 * (highEnd input_dm2_32 / 10 ^ 18) ^ 2)) := by
  decide +kernel

/-- mu_e
      window = m_μ/m_e, printed ends: low/high | high/low -/
theorem input_mu_e_printed :
    input_mu_e_window =
      (fracOf (lowEnd input_m_mu / highEnd input_m_e),
        fracOf (highEnd input_m_mu / lowEnd input_m_e)) := by
  decide +kernel

/-- tau_e
      window = m_τ/m_e, printed ends: low/high | high/low -/
theorem input_tau_e_printed :
    input_tau_e_window =
      (fracOf (lowEnd input_m_tau / highEnd input_m_e),
        fracOf (highEnd input_m_tau / lowEnd input_m_e)) := by
  decide +kernel

/-- d_u
      window = m_d/m_u, printed ends: low/high | high/low -/
theorem input_d_u_printed :
    input_d_u_window =
      (fracOf (lowEnd input_m_d / highEnd input_m_u),
        fracOf (highEnd input_m_d / lowEnd input_m_u)) := by
  decide +kernel

/-- proton
      window = printed ends -/
theorem input_proton_printed :
    input_proton_window =
      (fracOf (lowEnd input_mp_me),
        fracOf (highEnd input_mp_me)) := by
  decide +kernel

/-- asym_lr
      window = printed ends' fourth powers -/
theorem input_asym_lr_printed :
    input_asym_lr_window =
      (fracOf (lowEnd input_A_LR ^ 4),
        fracOf (highEnd input_A_LR ^ 4)) := by
  decide +kernel

/-! ## 0_0_Sunya.lean: statements free_parameters.pdf cites: aliases; statement: 0_0_Sunya.lean -/

/-- Node squared, Z[i]
      (m + ni)² = (m² − n²) + 2mn·i = 2 * flagpole's legs (662176464684, 4832263787), Pythagorean triple -/
alias tri_square := AlphaRoutes.tri_square

/-- edge lock (1, 1)
      α = 1
      tail step's discriminant (z − 2)² − 4 = 0, z = 4/α² = 4 -/
alias edge_lock := AlphaRoutes.edge_lock

/-- lock (1150813, 4199), Euclid's division
      274 word, remainder 0 -/
alias node_word := AlphaRoutes.node_word

/-- coupling = word's downstream reading: 1/α = (m² + n²)/(2mn) = 662194096285/4832263787, cross-multiplied -/
alias node_inv_frac := AlphaRoutes.node_inv_frac

/-- Brahmagupta
      lock is edge (1, 1) times self-recoil (2, 1) times one prime spinor -/
alias node_factors := AlphaRoutes.node_factors

/-- Euclid (P, r), stop
      remainder < √P: prime spinor, norm alone -/
alias hermite_serret := AlphaRoutes.hermite_serret

/-- self-recoil lock (2, 1)
      α = 4/5, s·C(s²/4) = 1, C = 5/4 = 1 + u·C², u = s²/4 -/
alias recoil_lock := AlphaRoutes.recoil_lock

/-- Flagpole's legs, 1/α's numerator
      1 − α² = (662176464684/662194096285)²
      (1 − t)·y² = 1, t = α² (central binomials' equation): root 662194096285/662176464684 -/
alias lor_pythagoras := AlphaRoutes.lor_pythagoras

/-- binding + inverse Lorentz factor = 1: 17631601 + 662176464684 = 662194096285, 17631601 = 4199² -/
alias bind_sum := AlphaRoutes.bind_sum

/-! ## 4_0_EveryLength.lean: statement free_parameters.pdf cites: alias
      statement: 4_0_EveryLength.lean -/

/-- Step 18
      triangle A007318, diagonal T(2n, n) = A000984, 20 terms. -/
alias step18_centralDiagonal := Origami.step18_centralDiagonal

end FreeParameters

/-! ## checksum: every theorem's axioms -/

#axiom_report
