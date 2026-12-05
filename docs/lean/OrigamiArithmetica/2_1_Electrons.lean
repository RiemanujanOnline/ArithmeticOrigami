/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
import OrigamiArithmetica.«1_1_Nucleons»

/-!
# Origami Arithmetica · Electrons

Electrons: listed numbers, verified
record: cited: `3_0_Foldcyclopedia.lean`, `6_0_BigBang.lean`

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«2_1_Electrons»
  output: axiom report alone
  error: false statement

## Lineage
  imports: 1_1_Nucleons
  next: 3_0_Foldcyclopedia

## Proved
  hydrogen's shells, n + l order (Madelung's rule), closures (reading: noble gases), valences
  Laguerre, Legendre polynomials
  exact <r>, <r^2>, <1/r>
  Dirac 1s bound Z alpha < 1, last element
  emission lines' exact ratios

## Root
  `0_0_Sunya.lean`'s steps, start 0 = J̇(1/0)
  J-fractions, polynomials: `1_1_Nucleons.lean`'s

## Sections
  1  operations: polynomials = `Rat` coefficient lists; J-fraction rows; Laguerre, Legendre
  2  listed numbers: lists, stated values
  3  shells: shell n, orbitals l < n, |m| <= l
  4  n + l order: subshell order (Madelung's rule); period closes
  5  edge: Dirac 1s factor gamma_1 = sqrt(1 - (Z alpha)^2)
  6  radial factor: generalized Laguerre polynomials, exact observables
  7  angular factor: Legendre polynomials, recurrence
  8  lines: frequencies, exact rationals
  9  axiom verification report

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

namespace Electrons

/-! ### 1. Operations: polynomials = `Rat` coefficient lists
      J-fraction rows: `0_0_Sunya.lean`'s steps, start 0 = J̇(1/0)
      Laguerre, Legendre: `1_1_Nucleons.lean`'s, same names -/

export Nucleons (charpolyRows lagCoeffs lagMonic lagAlpha lagBeta alternates legendreMonic legendreAlpha
  legendreBeta)

/-- Polynomial product
      `0_0_Sunya.lean`'s series model -/
def polyMul (a b : List Rat) : List Rat := SunyaAxiom.Series.mul a b

/-- sum_t c_t (m + t)!/m!, Horner's rule -/
def gammaSum : List Rat -> Nat -> Rat
  | [], _ => 0
  | c :: cs, m => c + ((m + 1 : Nat) : Rat) * gammaSum cs (m + 1)

/-- state (n, l)
      rho = 2r/n, radial weight rho^(2l + 2) e^(-rho) P(rho)^2, P = L_(n-l-1)^(2l+1)
      <r>, <r^2>, <1/r> -/
def observables (n l : Nat) : Bool :=
  let P := lagCoeffs (n - l - 1) ((2 * l + 1 : Nat) : Rat)
  let S := polyMul P P
  let m := 2 * l + 2
  let g := fun j => gammaSum S j
  let N0 : Rat := n
  let L2 : Rat := ((l * (l + 1) : Nat) : Rat)
  N0 / 2 * ((m + 1 : Nat) : Rat) * g (m + 1) == (3 * N0 ^ 2 - L2) / 2 * g m &&
    N0 ^ 2 / 4 * ((m + 1 : Nat) : Rat) * ((m + 2 : Nat) : Rat) * g (m + 2) == N0 ^ 2 * (5 * N0 ^ 2 + 1
        - 3 * L2) / 2 * g m &&
    2 / N0 * g (m - 1) == (1 / N0 ^ 2) * (m : Rat) * g m

/-- line's frequency, level i -> level j, hartree: (1/j^2 - 1/i^2)/2 -/
def lineNu (i j : Nat) : Rat := (1 / ((j * j : Nat) : Rat) - 1 / ((i * i : Nat) : Rat)) / 2


/-! ### 2. Listed numbers
Lists, stated values. -/

/-- shells' closures, stated values -/
def shell_list : List Rat := [2, 10, 28]
/-- n + l order's closures, stated values -/
def closure_list : List Rat := [2, 10, 18, 36, 54, 86, 118]
/-- valences, stated values, (Z, valence)
      H, C, N, O, Si, Ge -/
def valence_list : List (Prod Nat Nat) := [(1, 1), (6, 4), (7, 3), (8, 2), (14, 4), (32, 4)]
/-- admitted subshells (n, l), listed order -/
def admitted_list : List (Prod Nat Nat) := [(1, 0), (2, 0), (2, 1), (3, 0), (3, 1), (4, 0), (3, 2),
    (4, 1), (5, 0), (4, 2), (5, 1), (6, 0), (4, 3), (5, 2), (6, 1), (7, 0), (5, 3), (6, 2), (7, 1),
    (8, 0), (5, 4)]
export Nucleons (alpha_inv_num alpha_inv_den)

/-- Last listed element
      Z <= edge_last -/
def edge_last : Nat := 137

/-- listed last Z, gamma_1 >= 1/2 -/
def edge_half : Nat := 118

/-- Listed last period 8
      states -/
def period_seats : Nat := 50

/-- last period's states filled, last element -/
def period_filled : Nat := 19

/-- lines' levels (i, j), file's order -/
def line_levels : List (Prod Nat Nat) := [(2, 1), (3, 1), (3, 2), (4, 2), (4, 3)]
/-- same-medium line pairs, file places -/
def line_pairs : List (Prod Nat Nat) := [(0, 1), (2, 3), (2, 4), (3, 4)]
/-- Each pair's exact ratio
      second's frequency / first's -/
def line_ratios : List Rat := [32/27, 27/20, 7/20, 7/27]

/-! ### 3. Shells
Shell n: orbitals l < n, |m| <= l. -/

/-- {every n} -> sum_(l < n) (2l + 1) = n^2: n^2 orbitals each shell, 2 n^2 electrons (spin) -/
theorem all_el_shell (n : Nat) :
    (Finset.range n).sum (fun l => 2 * l + 1) = n ^ 2 := by
  induction n with
  | zero => simp
  | succ n ih => rw [Finset.sum_range_succ, ih]; ring

/-- {shell_list} -> closures, 2 n^2 running sums: 2, 10, 28 -/
theorem el_shell_closures :
    (List.range 3).map (fun i => ((((List.range (i + 1)).map (fun n => 2 * (n + 1) ^ 2)).sum : Nat) :
        Rat)) = shell_list := by
  decide +kernel

/-- {admitted_list} -> shells n <= 5: whole, admitted list (every l < n)
      shell 6: not whole
      5 whole shells: 55 orbitals, 110 electrons -/
theorem el_full_shells :
    ((List.range 5).all fun i => (List.range (i + 1)).all fun l => admitted_list.contains (i + 1, l)) =
        true /\
    ((List.range 6).all fun l => admitted_list.contains (6, l)) = false /\
    ((List.range 5).map (fun i => (i + 1) ^ 2)).sum = 55 /\ 2 * 55 = 110 := by
  decide +kernel


/-! ### 4. n + l order
Subshell order: n + l, n next (Madelung's rule); period closes: each s subshell's start. -/

/-- A008619
      m's partitions, parts 1, 2: floor(m/2) + 1 -/
def A008619 (m : Nat) : Nat := m / 2 + 1

/-- subshell (n, l) electrons
      2(2l + 1) -/
def seats (q : Prod Nat Nat) : Nat := 2 * (2 * q.2 + 1)

/-- group n + l = k, n order: subshells (k - l, l), l < A008619(k - 1) -/
def group (k : Nat) : List (Prod Nat Nat) :=
  ((List.range (A008619 (k - 1))).map (fun l => (k - l, l))).reverse

/-- order (n + l, n): groups k = 1, ..., K -/
def order (K : Nat) : List (Prod Nat Nat) := (List.range K).flatMap (fun k => group (k + 1))

/-- Order's closures
      electron count, each s subshell's start, first omitted -/
def closures (o : List (Prod Nat Nat)) : List Nat :=
  ((List.range o.length).filter (fun j => 0 < j && (o.getD j (0, 0)).2 == 0)).map
    (fun j => ((o.take j).map seats).sum)

/-- z's valence
      distance, nearest closure (0 included) -/
def valence (cs : List Nat) (z : Nat) : Nat :=
  ((0 :: cs).map (fun c => (z - c) + (c - z))).foldl min z

/-- {every k >= 1} -> subshells l < n, n + l = k: exactly l < A008619(k - 1) -/
theorem all_el_group (k l : Nat) (hk : 0 < k) :
    l < k - l <-> l < A008619 (k - 1) := by
  unfold A008619
  omega

/-- {every k} -> group n + l = k: 2 A008619(k - 1)^2 electrons -/
theorem all_el_group_seats (k : Nat) :
    ((group k).map seats).sum = 2 * A008619 (k - 1) ^ 2 := by
  have key : forall m : Nat, ((List.range m).map (fun l => 2 * (2 * l + 1))).sum = 2 * m ^ 2 := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [List.range_succ, List.map_append, List.sum_append, ih]
      simp
      ring
  unfold group
  rw [List.map_reverse, List.sum_reverse, List.map_map]
  exact key _

/-- {closure_list} -> order, n + l <= 8: shell closures 2, 10, 18, 36, 54, 86, 118 = running sums, period lengths 2 A008619(i + 1)^2
      reading: noble gases' atomic numbers -/
theorem el_closures :
    (closures (order 8)).map (fun z => (z : Rat)) = closure_list /\
      (List.range 7).map (fun i =>
        ((((List.range (i + 1)).map fun j => 2 * A008619 (j + 1) ^ 2).sum : Nat) : Rat))
          = closure_list := by
  decide +kernel

/-- {valence_list} -> each listed valence = element's distance, nearest closure (0, order's closures) -/
theorem el_valence :
    valence_list.all (fun q => valence (closures (order 8)) q.1 == q.2) = true := by
  decide +kernel

/-- {admitted_list, seats, order, edge_last} -> 21 admitted subshells = order's first 21, fewest holding edge_last electrons
      orbitals, 2l + 1 each: 69 -/
theorem el_states :
    admitted_list = (order 9).take 21 /\ (((order 9).take 20).map seats).sum < edge_last /\
    edge_last <= (admitted_list.map seats).sum /\ (admitted_list.map (fun q => 2 * q.2 + 1)).sum = 69
        := by
  decide +kernel

/-- {closure_list, order, period_seats, period_filled, edge_last} -> order, n + l <= 9: closures closure_list, period 8's closure next (period_seats states)
      edge_last: period 8, period_filled states filled -/
theorem el_period_cut :
    (closures (order 9)).map (fun z => (z : Rat)) = closure_list ++ [((closure_list.getLast! : Rat) +
        period_seats)] /\
    (closures (order 9)).length = 8 /\ 2 * A008619 8 ^ 2 = period_seats /\
    ((closures (order 9)).getD 6 0) + period_filled = edge_last /\ period_filled < period_seats := by
  decide +kernel


/-! ### 5. Edge
Dirac 1s factor gamma_1 = sqrt(1 - (Z alpha)^2), stated 1/alpha = p/q: real iff Z^2 q^2 < p^2;
gamma_1 >= 1/2 iff 4 Z^2 q^2 <= 3 p^2. -/

/-- {alpha_inv_num, alpha_inv_den, edge_last} -> gamma_1: real, Z = edge_last
      not real, Z = edge_last + 1: Dirac 1s bound Z alpha < 1
      level real, every element <= last -/
theorem el_edge :
    edge_last ^ 2 * alpha_inv_den ^ 2 < alpha_inv_num ^ 2 /\
    Not ((edge_last + 1) ^ 2 * alpha_inv_den ^ 2 < alpha_inv_num ^ 2) := by
  decide +kernel

/-- {alpha_inv_num, alpha_inv_den, edge_half} -> gamma_1 >= 1/2: Z = edge_half
      gamma_1 < 1/2: Z = edge_half + 1 -/
theorem el_half_edge :
    4 * edge_half ^ 2 * alpha_inv_den ^ 2 <= 3 * alpha_inv_num ^ 2 /\
    Not (4 * (edge_half + 1) ^ 2 * alpha_inv_den ^ 2 <= 3 * alpha_inv_num ^ 2) := by
  decide +kernel


/-! ### 6. Radial factor
Generalized Laguerre polynomials, exact observables. -/

/-- {charpolyRows, lagAlpha, lagBeta, lagMonic, admitted_list} -> each admitted (n, l), J-fraction alpha_k = 2k + 2l + 2, beta_k = (k + 1)(k + 2l + 2): determinants = monic Laguerre polynomials -/
theorem el_laguerre_rows :
    admitted_list.all (fun q =>
      let a : Rat := ((2 * q.2 + 1 : Nat) : Rat)
      let K := q.1 - q.2 - 1
      charpolyRows (lagAlpha a K) (lagBeta a K) K == (List.range (K + 1)).map (fun k => lagMonic k a))
          = true := by
  decide +kernel

/-- {observables, admitted_list} -> every admitted (n, l): <r> = (3n^2 - l(l + 1))/2, <r^2> = n^2 (5n^2 + 1 - 3l(l + 1))/2, <1/r> = 1/n^2 (virial theorem, E = -1/(2n^2)) -/
theorem el_observables :
    admitted_list.all (fun q => observables q.1 q.2) = true := by
  decide +kernel

/-- {lagCoeffs, admitted_list} -> L_(n-l-1)^(2l+1): degree n - l - 1, signs alternating => no negative root
      n - l - 1 real roots -/
theorem el_nodes :
    admitted_list.all (fun q =>
      (lagCoeffs (q.1 - q.2 - 1) ((2 * q.2 + 1 : Nat) : Rat)).length == q.1 - q.2 &&
        alternates (lagCoeffs (q.1 - q.2 - 1) ((2 * q.2 + 1 : Nat) : Rat))) = true := by
  decide +kernel


/-! ### 7. Angular factor
Legendre polynomials, recurrence. -/

/-- {charpolyRows, legendreAlpha, legendreBeta, l <= 4} -> J-fraction alpha_k = 0, beta_k = (k + 1)^2/((2k + 1)(2k + 3)): determinants = monic Legendre polynomials -/
theorem el_legendre_rows :
    charpolyRows (legendreAlpha 4) (legendreBeta 4) 4 = (List.range 5).map legendreMonic := by
  decide +kernel


/-! ### 8. Lines
Frequencies: exact rationals, hartree => every ratio exact. -/

/-- {lineNu, line_levels, line_pairs, line_ratios} -> each same-medium pair's exact ratio
      ratio alone exact
      no absolute wavelength derived -/
theorem el_line_ratios :
    line_pairs.map (fun q =>
      lineNu (line_levels.getD q.2 (0, 0)).1 (line_levels.getD q.2 (0, 0)).2 /
        lineNu (line_levels.getD q.1 (0, 0)).1 (line_levels.getD q.1 (0, 0)).2) = line_ratios := by
  decide +kernel

/-- {every 0 < j < i} -> emission line's frequency: positive -/
theorem all_el_line_positive (i j : Nat) (hj : 0 < j) (hij : j < i) :
    0 < lineNu i j := by
  have hji : (0 : Rat) < ((j * j : Nat) : Rat) := by exact_mod_cast Nat.mul_pos hj hj
  have hle : ((j * j : Nat) : Rat) < ((i * i : Nat) : Rat) := by exact_mod_cast Nat.mul_lt_mul'' hij hij
  have h := one_div_lt_one_div_of_lt hji hle
  unfold lineNu
  linarith

end Electrons


/-! ### 9. Axiom Verification Report
Axioms: subset {`propext`, `Classical.choice`, `Quot.sound`}; one kernel line each theorem. -/

#axiom_report
