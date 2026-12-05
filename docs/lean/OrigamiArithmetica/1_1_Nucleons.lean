/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
import OrigamiArithmetica.«0_0_Sunya»

/-!
# Origami Arithmetica · Nucleons

Nucleons: listed numbers, verified
record: cited: `3_0_Foldcyclopedia.lean`, `6_0_BigBang.lean`

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«1_1_Nucleons»
  output: axiom report alone
  error: false statement

## Lineage
  imports: 0_0_Sunya
  next: 2_1_Electrons, 3_0_Foldcyclopedia

## Proved
  3D harmonic oscillator's shells, split 2(N + 1) + N(N + 1), closures
  Laguerre, Legendre polynomials, recurrences

## Derived, no input
  (n+1)!'s J-fraction, alpha_N = 2(N + 1), beta_N = N(N + 1)
  onset N = 3
  closures = magic numbers

## Compared last
  measured magic numbers (`input_*`)

## Root
  `0_0_Sunya.lean`'s steps, start 0 = J̇(1/0) (`nuc_factorial_letters`)

## Sections
  1  operations: polynomials = `Rat` coefficient lists; J-fraction lists `al`, `be`; rows, terms
  2  listed numbers: lists, stated values; input: stated, never derived
  3  shells: 3D harmonic oscillator's shell N = 2n + l
  4  closures: closed form; j = l + 1/2, j = l - 1/2 branches
  5  factors: radial, generalized Laguerre; angular, Legendre
  6  axiom verification report

## Acknowledgments
  sequence names: On-Line Encyclopedia of Integer Sequences (OEIS)

## Workflow Delineation
* Author: Sambuddha Sarkar.
  Computation, Śūnya conjecture and axiom, and the methodology. Definitions, theorems and kernel
  checks formulated, reviewed and validated.
* AI assistance:
  Principal investigation within bounded searches.
  Text, code and computation runs drafted and executed under the author's review.
-/

namespace Nucleons

/-! ### 1. Operations: polynomials = `Rat` coefficient lists, low degree first
      J-fraction lists `al`, `be`
      rows, terms: `0_0_Sunya.lean`'s steps, start 0 = J̇(1/0) -/

/-- det(z - J_i), i = 0..R, low first: D_(i+1) = (z - alpha_i) D_i - b_i D_(i-1)
      J: Jacobi matrix, diagonal alphas, sub · super = betas -/
def charpolyRows (al be : List Rat) (R : Nat) : List (List Rat) := SunyaAxiom.Series.jrows al be R

/-- J-fraction 1/(1 - al[0] x - be[0] x^2/(1 - al[1] x - be[1] x^2/(1 - ...))), first n terms: steps' pair, read -/
def jacobiMoments (al be : List Rat) (n : Nat) : List Rat := SunyaAxiom.Series.jacobiMoments al be n

/-- generalized Laguerre polynomial L_k^(a)(x)'s coefficients, low degree first, constant term 1: c_(i+1) = -c_i (k - i)/((a + i + 1)(i + 1)) -/
def lagCoeffs (k : Nat) (a : Rat) : List Rat :=
  ((List.range k).foldl (fun (st : Prod (List Rat) Rat) i =>
    let c := -st.2 * ((k - i : Nat) : Rat) / ((a + (i : Rat) + 1) * ((i + 1 : Nat) : Rat))
    (st.1 ++ [c], c)) ([1], 1)).1

/-- same polynomial, monic -/
def lagMonic (k : Nat) (a : Rat) : List Rat :=
  (lagCoeffs k a).map fun c => c / (lagCoeffs k a).getLast!

/-- weight x^a * e^(-x)'s J-fraction
      alpha_k = 2k + a + 1, beta_k = (k + 1)(k + 1 + a) -/
def lagAlpha (a : Rat) (K : Nat) : List Rat := (List.range K).map fun k => 2 * (k : Rat) + a + 1
def lagBeta (a : Rat) (K : Nat) : List Rat := (List.range K).map fun k => ((k : Rat) + 1) * ((k : Rat)
    + 1 + a)

/-- Coefficients nonzero, signs alternating
      every real root positive (Descartes' sign rule) -/
def alternates (P : List Rat) : Bool :=
  (List.range (P.length - 1)).all fun i => decide (P.getD i 0 * P.getD (i + 1) 0 < 0)

/-- degree-L monic Legendre polynomial's coefficients, low degree first: 2^L P_L(x) = sum_k (-1)^k (2L - 2k)!/(k! (L - k)! (L - 2k)!) x^(L - 2k) -/
def legendreMonic (L : Nat) : List Rat :=
  let lead := (((2 * L).factorial : Nat) : Rat) / ((L.factorial * L.factorial : Nat) : Rat)
  (List.range (L + 1)).map fun j =>
    if (L - j) % 2 = 1 then 0 else
      let k := (L - j) / 2
      (if k % 2 = 0 then 1 else -1) * (((2 * L - 2 * k).factorial : Nat) : Rat)
        / ((k.factorial * (L - k).factorial * (L - 2 * k).factorial : Nat) : Rat) / lead

/-- Legendre weight's J-fraction
      alpha_k = 0, beta_k = (k + 1)^2/((2k + 1)(2k + 3)) -/
def legendreAlpha (K : Nat) : List Rat := List.replicate K 0
def legendreBeta (K : Nat) : List Rat :=
  (List.range K).map fun k => (((k + 1) * (k + 1) : Nat) : Rat) / (((2 * k + 1) * (2 * k + 3) : Nat) :
      Rat)

/-- length-k vectors, entries -1, 0, 1, sum s, norm q, counted
      every integer vector, norm <= 2: included -/
def vectors : Nat -> Int -> Nat -> Nat
  | 0, s, q => if s = 0 && q = 0 then 1 else 0
  | k + 1, s, q => vectors k s q + (if q = 0 then 0 else vectors k (s - 1) (q - 1) + vectors k (s + 1)
      (q - 1))

/-- Weyl's dimension formula, SU(3), highest weight (a, b) -/
def weylA2 (a b : Nat) : Nat := (a + 1) * (b + 1) * (a + b + 2) / 2


/-! ### 2. Listed numbers
Lists, stated values; input: stated, never derived. -/

/-- input, compared last
      7 measured magic numbers
      nuc_branches derives same values -/
def input_nuc_closures : List Rat := [2, 8, 20, 28, 50, 82, 126]
/-- input, compared last
      further closures, cited sources -/
def input_nuc_sourced : List Rat := [184, 258, 350]
/-- input, compared last
      nonrelativistic shell model's closures, protons' closures
      rule gives none -/
def input_nuc_not_given : List Rat := [196, 272, 318, 114, 164]
/-- Onset shell
      first N, beta_N = N(N + 1) > alpha_N = 2(N + 1) -/
def nuc_crossing : Nat := 3

/-- closure, shell N, j = l + 1/2 branch: N < onset: every shell <= N
      onset <= N: shells < N, N's j = N + 1/2 level -/
def closure (N : Nat) : Nat :=
  if N < nuc_crossing then 2 * Nat.choose (N + 3) 3 else 2 * Nat.choose (N + 2) 3 + 2 * (N + 1)

/-- j = l - 1/2 branch: onset <= N: full closure less shell N's j = N - 1/2 level (2N states) -/
def antiClosure (N : Nat) : Nat :=
  if N < nuc_crossing then 2 * Nat.choose (N + 3) 3 else 2 * Nat.choose (N + 3) 3 - 2 * N

/-- rule's closures, same places, inputs paired -/
def closures_sourced : List Rat := [2, 8, 20, 28, 50, 82, 126, 184, 258, 350]
/-- 1/alpha = p/q: p -/
def alpha_inv_num : Nat := 662194096285

/-- 1/alpha = p/q: q -/
def alpha_inv_den : Nat := 4832263787

/-- stated bound = protons' ceiling (reading): Z <= proton_last -/
def proton_last : Nat := 137


/-! ### 3. Shells
3D harmonic oscillator's shell N = 2n + l. -/

/-- {every N} -> shell's states split: top orbital's j = N + 1/2 level, rest: (N + 1)(N + 2) = 2(N + 1) + N(N + 1) -/
theorem all_nuc_regrouping (N : Nat) :
    (N + 1) * (N + 2) = 2 * (N + 1) + N * (N + 1) := by
  ring

/-- {every l} -> orbital's levels j = l +- 1/2: 2l + 2, 2l states
      total 2(2l + 1) -/
theorem all_nuc_seats_split (l : Nat) :
    (2 * l + 2) + 2 * l = 2 * (2 * l + 1) := by
  ring

/-- {weylA2, every N} -> SU(3)'s shell: Weyl's formula, (N, 0) = (N + 1)(N + 2)/2 -/
theorem all_nuc_shell (N : Nat) : weylA2 N 0 = (N + 1) * (N + 2) / 2 := by
  simp [weylA2]

/-- {vectors, weylA2} -> SU(3): 6 roots (norm-2 vectors), rank 2, 6 + 2 = 8 generators
      Weyl's dimension formula, (1, 1): 8 -/
theorem nuc_octet : vectors 3 0 2 = 6 /\ 6 + 2 = 8 /\ weylA2 1 1 = 8 := by
  decide +kernel

/-- {N <= 21} -> each shell: (N + 1)(N + 2)/2 states, 2n + l = N, |m| <= l -/
theorem nuc_shell_states :
    (List.range 22).all (fun N =>
      ((List.range (N / 2 + 1)).map (fun n => 2 * (N - 2 * n) + 1)).sum == (N + 1) * (N + 2) / 2) =
          true := by
  decide +kernel

/-- {N <= 21} -> 22 full shells: 2024 orbitals, 4048 states each nucleon species
      C(21 + 3, 3), 2 C(21 + 3, 3) -/
theorem nuc_figures :
    ((List.range 22).map (fun N => (N + 1) * (N + 2) / 2)).sum = 2024 /\ (21 + 1) * (21 + 2) * (21 + 3)
        / 6 = 2024 /\
    (21 + 1) * (21 + 2) * (21 + 3) / 3 = 4048 := by
  decide +kernel


/-! ### 4. Closures
Closed form; j = l + 1/2, j = l - 1/2 branches. -/

/-- {every N} -> states, shells < N: N(N + 1)(N + 2)/3
      next j = l + 1/2 level added: closure -/
theorem all_nuc_closed_form (N : Nat) :
    3 * ((Finset.range N).sum fun M => (M + 1) * (M + 2)) = N * (N + 1) * (N + 2) := by
  induction N with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, Nat.mul_add, ih]; ring

/-- {closure, antiClosure, nuc_crossing, input_nuc_closures, closures_sourced} -> onset: first N, beta_N > alpha_N
      j = l + 1/2 branch: 7 measured magic numbers (compared last)
      j = l - 1/2 branch: none -/
theorem nuc_branches :
    2 * (nuc_crossing + 1) < nuc_crossing * (nuc_crossing + 1) /\
    (List.range nuc_crossing).all (fun N => N * (N + 1) <= 2 * (N + 1)) = true /\
    (List.range 10).map (fun N => (closure N : Rat)) = closures_sourced /\
    closures_sourced.take 7 = input_nuc_closures /\ closures_sourced.drop 7 = input_nuc_sourced /\
    (List.range 7).map (fun N => (antiClosure N : Rat)) != input_nuc_closures := by
  decide +kernel

/-- {closure, nuc_crossing, N <= 21} -> rule's closures, top shell N = 21 included: every other-scheme value absent -/
theorem nuc_not_given :
    input_nuc_not_given.all (fun v => (List.range 22).all fun N => (closure N : Rat) != v) = true := by
  decide +kernel

/-- {alpha_inv_num, alpha_inv_den, proton_last} -> Dirac factor gamma_1 = sqrt(1 - (Z alpha)^2): real, Z = proton_last
      not real, Z = proton_last + 1: protons' ceiling (reading) -/
theorem nuc_proton_edge :
    proton_last ^ 2 * alpha_inv_den ^ 2 < alpha_inv_num ^ 2 /\
    Not ((proton_last + 1) ^ 2 * alpha_inv_den ^ 2 < alpha_inv_num ^ 2) := by
  decide +kernel

/-- {closure, nuc_crossing} -> closure, shell 21 + 1: closed form, N = 21 -/
theorem nuc_top_closure :
    closure (21 + 1) = (21 + 1) * (21 + 2) * (21 + 3) / 3 + 2 * (21 + 2) := by
  decide +kernel


/-! ### 5. Factors
Radial: generalized Laguerre, half-integer a = l + 1/2. Angular: Legendre. -/

/-- {lagAlpha, lagBeta, charpolyRows, lagMonic, l <= 21} -> a = l + 1/2, J-fraction alpha_k = 2k + a + 1, beta_k = (k + 1)(k + 1 + a): determinants = monic L_n^(a), n <= (top - l)/2 -/
theorem nuc_laguerre_half :
    (List.range 22).all (fun l =>
      let a : Rat := (l : Rat) + 1 / 2
      let K := (21 - l) / 2
      charpolyRows (lagAlpha a K) (lagBeta a K) K == (List.range (K + 1)).map (fun k => lagMonic k a))
          = true := by
  decide +kernel

/-- {lagAlpha, lagBeta, jacobiMoments} -> same alpha_k, beta_k: J-fraction's terms = weight's moments (a + 1)(a + 2)...(a + k) -/
theorem nuc_moments :
    (List.range 22).all (fun l =>
      let a : Rat := (l : Rat) + 1 / 2
      let K := (21 - l) / 2 + 1
      jacobiMoments (lagAlpha a K) (lagBeta a K) (2 * K) ==
        (List.range (2 * K)).map (fun k => ((List.range k).map (fun i => a + (i : Rat) + 1)).prod)) =
            true := by
  decide +kernel

/-- {lagAlpha, lagBeta, jacobiMoments} -> (n + 1)!'s J-fraction: alpha_N = 2(N + 1), beta_N = N(N + 1) (list's entry N - 1): steps (crease, shift, place), start 0 = J̇(1/0)
      40 terms -/
theorem nuc_factorial_letters :
    lagAlpha 1 20 = (List.range 20).map (fun N => 2 * ((N : Rat) + 1)) /\
    lagBeta 1 20 = (List.range 20).map (fun N => ((N : Rat) + 1) * ((N : Rat) + 2)) /\
    jacobiMoments (lagAlpha 1 20) (lagBeta 1 20) 40 =
      (List.range 40).map (fun n => (((n + 1).factorial : Nat) : Rat)) := by
  decide +kernel

/-- {lagCoeffs, l <= 21, n <= (21 - l)/2} -> L_n^(l + 1/2): degree n, signs alternating
      reading: no negative root, n real roots (radial nodes) -/
theorem nuc_nodes :
    (List.range 22).all (fun l => (List.range ((21 - l) / 2 + 1)).all (fun n =>
      alternates (lagCoeffs n ((l : Rat) + 1 / 2)))) = true := by
  decide +kernel

/-- {charpolyRows, legendreAlpha, legendreBeta, l <= 21} -> J-fraction alpha_k = 0, beta_k = (k + 1)^2/((2k + 1)(2k + 3)): determinants = monic Legendre polynomials, l <= 21 -/
theorem nuc_legendre_rows :
    charpolyRows (legendreAlpha 21) (legendreBeta 21) 21 = (List.range 22).map legendreMonic := by
  decide +kernel

end Nucleons


/-! ### 6. Axiom Verification Report
Axioms: subset {`propext`, `Classical.choice`, `Quot.sound`}; one kernel line each theorem. -/

#axiom_report
