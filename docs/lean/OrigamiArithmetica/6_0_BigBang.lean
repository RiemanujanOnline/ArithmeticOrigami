/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
/-
# Origami Arithmetica · Big Bang

Big Bang / ΛCDM, Table 1 lines 38–48, epochs, shell closures, first fold
Lean 4 theorems
proof file: `bigbang_fold.pdf`

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«6_0_BigBang»
  output: axiom report alone
  error: false statement

## Lineage
  imports: 5_0_FreeParameters
  next: —

## Stated here, once
  Table 1's ΛCDM lines (namespace FreeParameters)
    each word = Axiom Ś's word, given 1/0
  shell closures (EuclidSelection): (n+1)!'s division, running read
    onset every odd N ≥ 3, readout never 34
    `onset_fold` = Axiom Ś's fold
  nuclear closures' Foldcyclopedia window, fold, every length (Address, Fold)
  helium fraction 8/33 ∈ interval, simplest fraction there (AgeClocks)

## Aliases (namespace BigBang)
  cited theorems' files: `0_0_Sunya.lean`, `5_0_FreeParameters.lean`,
    `3_0_Foldcyclopedia.lean`, `4_0_EveryLength.lean`, `1_1_Nucleons.lean`, `2_1_Electrons.lean`

## Sections
  01     Big Bang · t = 0
  02     primordial fluctuations · Δ²R, ns: cos_As, cos_ns
  03     hot plasma · radiation era
  04     nucleosynthesis · BBN: shell closures; nuclear closures' window, fold;
         helium-4 mass fraction; cos_Yp, cos_eta
  05     matter–radiation equality · zeq: cos_ob, cos_oc
  06     last scattering · z*
  07     dark ages, first stars · zre: cos_tau
  08     elements · stars forge
  09     chemistry · lane C
  10     biology · lane B: no statement
  11     Λ era, today · Ω, H₀, T₀: cos_h, cos_ol, cos_T0
  Printed values · ΛCDM windows: `input_<row>_printed`
  First fold
  checksum: every theorem's axioms

## Proof style
  `decide +kernel`, `decide`
  `norm_num`
  `omega`, `simp`, Mathlib

## Workflow Delineation
* Author: Sambuddha Sarkar.
  Computation, Śūnya conjecture and axiom, and the methodology. Definitions, theorems and kernel
  checks formulated, reviewed and validated.
* AI assistance:
  Principal investigation within bounded searches.
  Text, code and computation runs drafted and executed under the author's review.
-/
import OrigamiArithmetica.«5_0_FreeParameters»

open AlphaRoutes (spinorZ spinorConj gprod primeFactorsList_of euclidWord gmul treeDescend windowFrom ratioSide angleSide ratio_least angle_least)

/-! # 01 Big Bang · t = 0 -/

/-! ## 4_0_EveryLength.lean -/

namespace BigBang

/-- Step 28
      A000079 / (n + 1) = nu, 40 terms. -/
alias step28_divideByNPlusOne := Origami.step28_divideByNPlusOne

/-- Step 40
      J-fraction, alphas 1, betas beta_G1 = G1, 40 terms
      `poleAtTwo` betas = A040000, 20 terms. -/
alias step40_poleAtTwo := Origami.step40_poleAtTwo

end BigBang

/-! # 02 Primordial fluctuations · Δ²R, ns -/

namespace FreeParameters

/-! ## cos_As: lock (1, 469815645), x = 1/469815645 -/

/-- cos_As
      1σ window, x = m/n: low end, high end
      printed: ln(10¹⁰ A_s) = 3.044 ± 0.014 (PDG 2026, Table 2.1)
      ends: exp(printed ends)/10¹⁰, bracketed, rounded outward, 90 places
      input -/
def input_cos_As_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((2069723258938950304362313983661566243227183038366822556134253338643303676648298611,
    1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000),
    (2128494467439464130701587908588998035505389982684359087803460821482759429048335313,
    1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000))

/-- cos_As
      window's lock = fraction tree's descent = least window fraction: (1, 469815645) -/
theorem cos_As_descent :
    treeDescend (ratioSide input_cos_As_window.1 input_cos_As_window.2) 1000 (0, 1) (1, 0) = (1, 469815645) ∧
      IsLeast (windowFrom (ratioSide input_cos_As_window.1 input_cos_As_window.2) 0 1) (1, 469815645) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (1, 469815645) = row's fraction
      Euclid: 2 letters, remainder 0 -/
theorem cos_As_word : euclidWord 7 1 469815645 = [0, 469815645] := by decide

/-- 1/469815645 = Axiom Ś's word, given 1/0 -/
theorem cos_As_word_given :
    SunyaAxiom.Pair.word ([0, 469815645] : List ℕ) = (1, 469815645) := by decide

/-! ## cos_ns: lock (25, 26), x = 25/26 -/

/-- cos_ns
      1σ window, x = m/n: low end, high end
      input -/
def input_cos_ns_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((961, 1000),
    (969, 1000))

/-- cos_ns
      window's lock = fraction tree's descent = least window fraction: (25, 26) -/
theorem cos_ns_descent :
    treeDescend (ratioSide input_cos_ns_window.1 input_cos_ns_window.2) 1000 (0, 1) (1, 0) = (25, 26) ∧
      IsLeast (windowFrom (ratioSide input_cos_ns_window.1 input_cos_ns_window.2) 0 1) (25, 26) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (25, 26) = row's fraction
      Euclid: 3 letters, remainder 0 -/
theorem cos_ns_word : euclidWord 8 25 26 = [0, 1, 25] := by decide

/-- 25/26 = Axiom Ś's word, given 1/0 -/
theorem cos_ns_word_given :
    SunyaAxiom.Pair.word ([0, 1, 25] : List ℕ) = (25, 26) := by decide

end FreeParameters

/-! # 03 Hot plasma · radiation era -/

/-! ## 4_0_EveryLength.lean -/

namespace BigBang

/-- Step 18
      triangle A007318, diagonal T(2n, n) = A000984, 20 terms. -/
alias step18_centralDiagonal := Origami.step18_centralDiagonal

end BigBang

/-! # 04 Nucleosynthesis · BBN -/

/-! ## shell closures: (n+1)!'s division, running read -/

namespace EuclidSelection

/-! ### States -/

/-- states, oscillator shell N -/
def shell (N : ℕ) : ℕ := (N + 1) * (N + 2)

/-- states, j = N + 1/2 level: 2j + 1 -/
def top (N : ℕ) : ℕ := 2 * (N + 1)

/-- states, shell N less j = N + 1/2 level -/
def rest (N : ℕ) : ℕ := N * (N + 1)

/-- shell = top + rest -/
theorem shell_split (N : ℕ) : shell N = top N + rest N := by
  unfold shell top rest; ring

/-! ### Division rest / top -/

/-- N = 2k: quotient k, remainder 0 -/
theorem rest_top_even (k : ℕ) :
    rest (2 * k) / top (2 * k) = k ∧
    rest (2 * k) % top (2 * k) = 0 := by
  have h : 0 < top (2 * k) := by unfold top; omega
  exact (Nat.div_mod_unique h).2 ⟨by unfold rest top; ring, h⟩

/-- N = 2k + 1: quotient k, remainder 2k + 2 -/
theorem rest_top_odd (k : ℕ) :
    rest (2 * k + 1) / top (2 * k + 1) = k ∧ rest (2 * k + 1) % top (2 * k + 1) = 2 * k + 2 := by
  have h : 0 < top (2 * k + 1) := by unfold top; omega
  exact (Nat.div_mod_unique h).2 ⟨by unfold rest top; ring, by unfold top; omega⟩

/-! ### Onset -/

/-- 1 ≤ quotient, remainder ≠ 0 iff 3 ≤ N, N odd -/
theorem onset_euclid (N : ℕ) :
    (1 ≤ rest N / top N ∧ rest N % top N ≠ 0) ↔ (3 ≤ N ∧ N % 2 = 1) := by
  rcases Nat.even_or_odd' N with ⟨k, rfl | rfl⟩
  · rw [(rest_top_even k).1, (rest_top_even k).2]; omega
  · rw [(rest_top_odd k).1, (rest_top_odd k).2]; omega

/-- division rest/top = Axiom Ś's fold, every N: Euclid's quotients = word, given 1/0: pair (rest, top) back, gcd's multiple
      word's first letter = quotient -/
theorem onset_fold (N : ℕ) :
    ((SunyaAxiom.Pair.word (AlphaRoutes.euclidWord (top N + 1) (rest N) (top N))).1 * Nat.gcd (rest N) (top N),
      (SunyaAxiom.Pair.word (AlphaRoutes.euclidWord (top N + 1) (rest N) (top N))).2 * Nat.gcd (rest N) (top N))
        = (rest N, top N) ∧
    (AlphaRoutes.euclidWord (top N + 1) (rest N) (top N)).head? = some (rest N / top N) :=
  ⟨AlphaRoutes.euclid_solve _ _ _ (Nat.lt_succ_self _), by
    have h : top N = (2 * N + 1) + 1 := by unfold top; ring
    rw [h]; rfl⟩

/-- top < rest iff 3 ≤ N -/
theorem onset_seats (N : ℕ) : top N < rest N ↔ 3 ≤ N := by
  unfold top rest
  constructor
  · intro h
    by_contra hn
    have hlt : N < 3 := by omega
    interval_cases N <;> omega
  · intro h
    nlinarith [Nat.mul_le_mul_right (N + 1) h]

/-! ### Shell closures, onset k -/

/-- states added, closure N, onset k -/
def group (k N : ℕ) : ℕ := if N < k then shell N else if N = k then top N else rest (N - 1) + top N

/-- closure N, onset k
      group k 0 + ... + group k N -/
def closure (k N : ℕ) : ℕ := ((List.range (N + 1)).map (group k)).sum

/-- oscillator closure N
      shell 0 + ... + shell N -/
def osc (N : ℕ) : ℕ := ((List.range (N + 1)).map shell).sum

theorem closure_succ (k N : ℕ) :
    closure k (N + 1) = closure k N + group k (N + 1) := by
  unfold closure
  rw [List.range_succ, List.map_append, List.sum_append]
  simp

theorem osc_succ (N : ℕ) : osc (N + 1) = osc N + shell (N + 1) := by
  unfold osc
  rw [List.range_succ, List.map_append, List.sum_append]
  simp

/-- 3 ≤ N: closure 3 N + rest N = osc N -/
theorem closure_osc (N : ℕ) (h : 3 ≤ N) : closure 3 N + rest N = osc N := by
  induction N, h using Nat.le_induction with
  | base => decide
  | succ n hn ih =>
    have e1 := closure_succ 3 n
    have e2 := osc_succ n
    have e3 : group 3 (n + 1) = rest n + top (n + 1) := by
      have h1 : ¬ (n + 1 < 3) := by omega
      have h2 : ¬ (n + 1 = 3) := by omega
      simp [group, h1, h2]
    have e4 := shell_split (n + 1)
    omega

/-! ### Coefficient stream -/

/-- Coefficient order
      alpha_0, beta_0, alpha_1, beta_1, ... -/
def stream (k : ℕ) : ℕ := if k % 2 = 0 then top (k / 2) else rest (k / 2)

/-- Running sum
      stream 0 + ... + stream k -/
def run : ℕ → ℕ
  | 0 => stream 0
  | k + 1 => run k + stream (k + 1)

theorem run_succ (k : ℕ) : run (k + 1) = run k + stream (k + 1) := rfl

theorem stream_even (N : ℕ) : stream (2 * N) = top N := by
  have h1 : (2 * N) % 2 = 0 := by omega
  have h2 : (2 * N) / 2 = N := by omega
  simp [stream, h1, h2]

theorem stream_odd (N : ℕ) : stream (2 * N + 1) = rest N := by
  have h1 : (2 * N + 1) % 2 = 1 := by omega
  have h2 : (2 * N + 1) / 2 = N := by omega
  simp [stream, h1, h2]

/-- sum, last term beta_N = osc N -/
theorem run_odd (N : ℕ) : run (2 * N + 1) = osc N := by
  induction N with
  | zero => decide
  | succ n ih =>
    have e : 2 * (n + 1) + 1 = 2 * n + 1 + 1 + 1 := by ring
    have s1 : stream (2 * n + 1 + 1) = top (n + 1) := by
      have h := stream_even (n + 1)
      rwa [show 2 * (n + 1) = 2 * n + 1 + 1 by ring] at h
    have s2 : stream (2 * n + 1 + 1 + 1) = rest (n + 1) := by
      have h := stream_odd (n + 1)
      rwa [show 2 * (n + 1) + 1 = 2 * n + 1 + 1 + 1 by ring] at h
    rw [e, run_succ, run_succ, ih, s1, s2, osc_succ, shell_split (n + 1)]
    ring

/-- 3 ≤ N: closure 3 N = sum, last term alpha_N -/
theorem closure_cut (N : ℕ) (h : 3 ≤ N) : closure 3 N = run (2 * N) := by
  have e1 : run (2 * N + 1) = run (2 * N) + stream (2 * N + 1) := run_succ (2 * N)
  have e2 := stream_odd N
  have e3 := run_odd N
  have e4 := closure_osc N h
  omega

theorem run_mono (k : ℕ) : run k ≤ run (k + 1) := by
  rw [run_succ]; exact Nat.le_add_right _ _

/-- 34 (j = l - 1/2 branch, fourth closure): no running sum -/
theorem off_stream : ∀ k, run k ≠ 34 := by
  intro k
  by_cases h : k ≤ 6
  · interval_cases k <;> decide
  · have h7 : run 7 ≤ run k := monotone_nat_of_le_succ run_mono (by omega)
    have h40 : run 7 = 40 := by decide
    omega

/-! ### Closures: J-fraction, running read -/

/-- closure N
      running sum, last term beta_N (beta_N ≤ alpha_N) | alpha_N (otherwise) -/
def readout (N : ℕ) : ℕ := if rest N ≤ top N then run (2 * N + 1) else run (2 * N)

/-- beta_N ≤ alpha_N iff N < 3 -/
theorem rest_le_top (N : ℕ) : rest N ≤ top N ↔ N < 3 := by
  rw [← not_lt, onset_seats]
  exact not_le

/-- readout N = closure 3 N, every N -/
theorem readout_closure (N : ℕ) : readout N = closure 3 N := by
  by_cases h : N < 3
  · have hle : rest N ≤ top N := (rest_le_top N).2 h
    simp only [readout, hle, ↓reduceIte]
    interval_cases N <;> decide
  · have hnle : ¬ rest N ≤ top N := fun h' => h ((rest_le_top N).1 h')
    simp only [readout, hnle, ↓reduceIte]
    exact (closure_cut N (by omega)).symm

/-- First 7 readouts
      published closures, compared last -/
theorem readout_published :
    (List.range 7).map readout = [2, 8, 20, 28, 50, 82, 126] := by decide +kernel

/-- readout ≠ 34, every N -/
theorem readout_not_34 (N : ℕ) : readout N ≠ 34 := by
  unfold readout
  split
  · exact off_stream _
  · exact off_stream _

end EuclidSelection

namespace BigBang

/-! ## every N: onset, readout = closure, readout never 34; later closures: instances -/

/-- onset, every N
      1 ≤ quotient, remainder ≠ 0 iff N odd, 3 ≤ N -/
alias onset_euclid := EuclidSelection.onset_euclid

/-- readout = closure, every N -/
alias readout_closure := EuclidSelection.readout_closure

/-- readout is never 34, every N -/
alias readout_not_34 := EuclidSelection.readout_not_34

/-! ## 1_1_Nucleons.lean: two branches; measured closures compared last -/

open Nucleons in
/-- {closure, antiClosure, nuc_crossing, input_nuc_closures, closures_sourced} -> onset: first N, beta_N > alpha_N
      j = l + 1/2 branch: 7 measured magic numbers (compared last)
      j = l - 1/2 branch: none -/
theorem nuc_branches :
    2 * (nuc_crossing + 1) < nuc_crossing * (nuc_crossing + 1) /\
    (List.range nuc_crossing).all (fun N => N * (N + 1) <= 2 * (N + 1)) = true /\
    (List.range 10).map (fun N => (Nucleons.closure N : Rat)) = closures_sourced /\
    closures_sourced.take 7 = input_nuc_closures /\ closures_sourced.drop 7 = input_nuc_sourced /\
    (List.range 7).map (fun N => (antiClosure N : Rat)) != input_nuc_closures := Nucleons.nuc_branches

/-- Nucleons' closure = Euclid selection's closure, onset 3: every shell N -/
theorem closure_nucleons (N : ℕ) :
    EuclidSelection.closure 3 N = Nucleons.closure N := by
  rcases Nat.lt_or_ge N 3 with h | h
  · interval_cases N <;> decide
  · induction N, h using Nat.le_induction with
    | base => decide
    | succ m hm ih =>
      have hg : EuclidSelection.group 3 (m + 1) = EuclidSelection.rest m + EuclidSelection.top (m + 1) := by
        simp [EuclidSelection.group, show ¬ (m + 1 < 3) by omega, show m + 1 ≠ 3 by omega]
      have hc : Nat.choose (m + 1 + 2) 3 = Nat.choose (m + 2) 3 + Nat.choose (m + 2) 2 := by
        rw [show m + 1 + 2 = (m + 2) + 1 from rfl, Nat.choose_succ_succ' (m + 2) 2, Nat.add_comm]
      have h2 : 2 * Nat.choose (m + 2) 2 = (m + 2) * (m + 1) := by
        rw [Nat.choose_two_right]
        show 2 * ((m + 2) * (m + 1) / 2) = (m + 2) * (m + 1)
        refine Nat.mul_div_cancel' ?_
        rw [Nat.mul_comm]
        exact (Nat.even_mul_succ_self (m + 1)).two_dvd
      rw [EuclidSelection.closure_succ, ih, hg]
      unfold Nucleons.closure Nucleons.nuc_crossing EuclidSelection.rest EuclidSelection.top
      simp only [show ¬ (m < 3) by omega, show ¬ (m + 1 < 3) by omega, ↓reduceIte]
      rw [hc]
      nlinarith [h2]

/-! ## 3_0_Foldcyclopedia.lean: H, He, seats, closure 2 -/

/-- every element, Z ≤ 137: address, position j = 1 … L: carbon: closures' address, 2, 4
      silicon: 3, 4
      Z = 137: 8, 19, period length 50. Z ≤ 118: (N, j) = section G's element ID -/
alias address_map_places := PeriodicTable.address_map_places

/-- every element's valence = distance, nearest closure = min(j, L − j), L period's length, Z = 1 … 118 -/
alias valence_from_seat := PeriodicTable.valence_from_seat

end BigBang

/-! ## nuclear closures' window, fold (Foldcyclopedia's address ॐ.2×4,-6,1/3,…), every length: closure 3's step m(m + 1) + 2(m + 2)
      moments = closure 3 n/2 -/

namespace Address

/-- nuclear closures, 3 ≤ m: closure 3 (m + 1) = closure 3 m + m(m + 1) + 2(m + 2) (`EuclidSelection.closure`) -/
theorem closure_three_succ (m : ℕ) (hm : 3 ≤ m) :
    ((EuclidSelection.closure 3 (m + 1) : ℕ) : ℚ) =
      ((EuclidSelection.closure 3 m : ℕ) : ℚ) + (m : ℚ) * ((m : ℚ) + 1) + 2 * ((m : ℚ) + 2) := by
  have h1 := EuclidSelection.closure_succ 3 m
  have h2 : EuclidSelection.group 3 (m + 1) = EuclidSelection.rest m + EuclidSelection.top (m + 1) := by
    simp [EuclidSelection.group, show ¬ (m + 1 < 3) by omega, show m + 1 ≠ 3 by omega]
  rw [h2] at h1
  unfold EuclidSelection.rest EuclidSelection.top at h1
  rw [h1]
  push_cast
  ring

/-- ॐ.2×4,-6,1/3,…, nuclear closures: mom K = closure 3 n/2 (`EuclidSelection.closure`), n < K
      every K -/
theorem mom_nuclear_every (K : ℕ) :
    mom [4, 1/3, -1151/339, 305743/152663, -4096537/19501685, 20771507/38916760, 1983/2696]
      [-6, -113/18, -4053/25538, -3262310/1825201, 3642296/208369225, -389745/7268416] K =
      (List.range K).map fun n => ((EuclidSelection.closure 3 n : ℕ) : ℚ) / 2 := by
  refine mom_eq_of_rec _ _ _ (fun k => ?_) (by decide +kernel) K
  rw [show charp [4, 1/3, -1151/339, 305743/152663, -4096537/19501685, 20771507/38916760, 1983/2696]
      [-6, -113/18, -4053/25538, -3262310/1825201, 3642296/208369225, -389745/7268416] =
      [0, 0, 0, 1, -4, 6, -4, 1] by decide +kernel]
  simp only [List.length_cons, List.length_nil, zero_add, Finset.sum_range_succ, Finset.sum_range_zero,
    List.getD_cons_zero, List.getD_cons_succ, add_zero, zero_mul]
  have s3 : ((EuclidSelection.closure 3 (k + 4) : ℕ) : ℚ) = ((EuclidSelection.closure 3 (k + 3) : ℕ) : ℚ) +
      ((k + 3 : ℕ) : ℚ) * (((k + 3 : ℕ) : ℚ) + 1) + 2 * (((k + 3 : ℕ) : ℚ) + 2) :=
    closure_three_succ (k + 3) (by omega)
  have s4 : ((EuclidSelection.closure 3 (k + 5) : ℕ) : ℚ) = ((EuclidSelection.closure 3 (k + 4) : ℕ) : ℚ) +
      ((k + 4 : ℕ) : ℚ) * (((k + 4 : ℕ) : ℚ) + 1) + 2 * (((k + 4 : ℕ) : ℚ) + 2) :=
    closure_three_succ (k + 4) (by omega)
  have s5 : ((EuclidSelection.closure 3 (k + 6) : ℕ) : ℚ) = ((EuclidSelection.closure 3 (k + 5) : ℕ) : ℚ) +
      ((k + 5 : ℕ) : ℚ) * (((k + 5 : ℕ) : ℚ) + 1) + 2 * (((k + 5 : ℕ) : ℚ) + 2) :=
    closure_three_succ (k + 5) (by omega)
  have s6 : ((EuclidSelection.closure 3 (k + 7) : ℕ) : ℚ) = ((EuclidSelection.closure 3 (k + 6) : ℕ) : ℚ) +
      ((k + 6 : ℕ) : ℚ) * (((k + 6 : ℕ) : ℚ) + 1) + 2 * (((k + 6 : ℕ) : ℚ) + 2) :=
    closure_three_succ (k + 6) (by omega)
  push_cast at s3 s4 s5 s6
  linear_combination (1 / 2 : ℚ) * (-s3 + 3 * s4 - 3 * s5 + s6)

/-- ॐ.2×4,-6,1/3,-113/18,-1151/339,-4053/25538… window data, first 40 terms, n0 = 0 -/
def fc_db7656d144527e8e_data : List Rat := Fold.fc_db7656d144527e8e_t_published
/-- ॐ.2×4,-6,1/3,-113/18,-1151/339,-4053/25538…: letters -> 40 terms, a(n0) = 2
      depth 7 -/
theorem fc_db7656d144527e8e : (mom [4, 1/3, -1151/339, 305743/152663, -4096537/19501685,
    20771507/38916760, 1983/2696]
      [-6, -113/18, -4053/25538, -3262310/1825201, 3642296/208369225, -389745/7268416] 40).map (fun m => (2 : Rat) * m) = fc_db7656d144527e8e_data := by
  rw [mom_nuclear_every]; decide +kernel

/-- Nuclear closures 2, 8, 20, 28, …
      letters, first K terms' reading
      K ≥ 14 -/
theorem letters_nuclear_every (K : ℕ) (hK : 14 ≤ K) :
    Origami.jacobiCoefficients ((List.range K).map fun n => ((EuclidSelection.closure 3 n : ℕ) : ℚ)) =
      ([4, 1/3, -1151/339, 305743/152663, -4096537/19501685, 20771507/38916760, 1983/2696],
        [-6, -113/18, -4053/25538, -3262310/1825201, 3642296/208369225, -389745/7268416]) := by
  have h : ((List.range K).map fun n => ((EuclidSelection.closure 3 n : ℕ) : ℚ)) =
      (mom [4, 1/3, -1151/339, 305743/152663, -4096537/19501685, 20771507/38916760, 1983/2696]
        [-6, -113/18, -4053/25538, -3262310/1825201, 3642296/208369225, -389745/7268416] K).map (2 * ·) := by
    rw [mom_nuclear_every, List.map_map]
    refine List.map_congr_left fun n _ => ?_
    simp only [Function.comp_apply]
    ring
  rw [h]
  exact Origami.jacobiCoefficients_mom _ _ 2 two_ne_zero
    (Origami.betas_ne_zero_of_all [4, 1/3, -1151/339, 305743/152663, -4096537/19501685, 20771507/38916760, 1983/2696]
      [-6, -113/18, -4053/25538, -3262310/1825201, 3642296/208369225, -389745/7268416] (by decide +kernel))
    rfl K (by simpa using hK)

end Address

namespace Fold

/-- ॐ -> ॐ.2×4,-6,1/3,-113/18,-1151/339,-4053/25538… -/
theorem fc_db7656d144527e8e_fold :
    Origami.jacobiCoefficients Address.fc_db7656d144527e8e_data = ([4, 1/3, -1151/339, 305743/152663, -4096537/19501685, 20771507/38916760, 1983/2696], [-6, -113/18, -4053/25538, -3262310/1825201, 3642296/208369225, -389745/7268416]) ∧
    (Address.mom [4, 1/3, -1151/339, 305743/152663, -4096537/19501685, 20771507/38916760, 1983/2696] [-6, -113/18, -4053/25538, -3262310/1825201, 3642296/208369225, -389745/7268416] 40).map
      (fun m => (2 : Rat) * m) = Address.fc_db7656d144527e8e_data :=
  Origami.fold_of_read _ _ _ _ 40 Address.fc_db7656d144527e8e (by norm_num) (by decide +kernel)
    (by decide +kernel) (by decide)

end Fold

namespace AgeClocks

/-! ## Helium-4 mass fraction: 8/33, window's simplest rational -/

/-- 8/33 ∈ Y_p window [2415/10000, 2481/10000]: 2415 * 33 ≤ 10000 * 8, 10000 * 8 ≤ 2481 * 33 -/
theorem helium_lock :
    (2415 : ℕ) * 33 ≤ 10000 * 8 ∧
    (10000 : ℕ) * 8 ≤ 2481 * 33 := by norm_num

/-- Smallest denominator
      no p/q, 0 < q < 33, p ≤ q, ∈ window -/
theorem helium_simplest :
    ∀ q < 33, ∀ p ≤ q, 0 < q → ¬(2415 * q ≤ 10000 * p ∧ 10000 * p ≤ 2481 * q) := by
  decide

end AgeClocks

namespace FreeParameters

/-! ## cos_Yp: lock (8, 33), x = 8/33 -/

/-- cos_Yp
      1σ window, x = m/n: low end, high end
      input -/
def input_cos_Yp_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((483, 2000),
    (2481, 10000))

/-- cos_Yp
      window's lock = fraction tree's descent = least window fraction: (8, 33) -/
theorem cos_Yp_descent :
    treeDescend (ratioSide input_cos_Yp_window.1 input_cos_Yp_window.2) 1000 (0, 1) (1, 0) = (8, 33) ∧
      IsLeast (windowFrom (ratioSide input_cos_Yp_window.1 input_cos_Yp_window.2) 0 1) (8, 33) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (8, 33) = row's fraction
      Euclid: 3 letters, remainder 0 -/
theorem cos_Yp_word : euclidWord 8 8 33 = [0, 4, 8] := by decide

/-- 8/33 = Axiom Ś's word, given 1/0 -/
theorem cos_Yp_word_given :
    SunyaAxiom.Pair.word ([0, 4, 8] : List ℕ) = (8, 33) := by decide

/-! ## cos_eta: lock (1, 1623376624), x = 1/1623376624 -/

/-- cos_eta
      1σ window, x = m/n: low end, high end
      input -/
def input_cos_eta_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((37, 62500000000),
    (77, 125000000000))

/-- cos_eta
      window's lock = fraction tree's descent = least window fraction: (1, 1623376624) -/
theorem cos_eta_descent :
    treeDescend (ratioSide input_cos_eta_window.1 input_cos_eta_window.2) 1000 (0, 1) (1, 0) = (1, 1623376624) ∧
      IsLeast (windowFrom (ratioSide input_cos_eta_window.1 input_cos_eta_window.2) 0 1) (1, 1623376624) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (1, 1623376624) = row's fraction
      Euclid: 2 letters, remainder 0 -/
theorem cos_eta_word : euclidWord 7 1 1623376624 = [0, 1623376624] := by decide

/-- 1/1623376624 = Axiom Ś's word, given 1/0 -/
theorem cos_eta_word_given :
    SunyaAxiom.Pair.word ([0, 1623376624] : List ℕ) = (1, 1623376624) := by decide

end FreeParameters

/-! # 05 Matter–radiation equality · zeq -/

namespace FreeParameters

/-! ## cos_ob: lock (1, 45), x = 1/45 -/

/-- cos_ob
      1σ window, x = m/n: low end, high end
      input -/
def input_cos_ob_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((1111, 50000),
    (563, 25000))

/-- cos_ob
      window's lock = fraction tree's descent = least window fraction: (1, 45) -/
theorem cos_ob_descent :
    treeDescend (ratioSide input_cos_ob_window.1 input_cos_ob_window.2) 1000 (0, 1) (1, 0) = (1, 45) ∧
      IsLeast (windowFrom (ratioSide input_cos_ob_window.1 input_cos_ob_window.2) 0 1) (1, 45) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (1, 45) = row's fraction
      Euclid: 2 letters, remainder 0 -/
theorem cos_ob_word : euclidWord 7 1 45 = [0, 45] := by decide

/-- 1/45 = Axiom Ś's word, given 1/0 -/
theorem cos_ob_word_given :
    SunyaAxiom.Pair.word ([0, 45] : List ℕ) = (1, 45) := by decide

/-! ## cos_oc: lock (3, 25), x = 3/25 -/

/-- cos_oc
      1σ window, x = m/n: low end, high end
      input -/
def input_cos_oc_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((297, 2500),
    (303, 2500))

/-- cos_oc
      window's lock = fraction tree's descent = least window fraction: (3, 25) -/
theorem cos_oc_descent :
    treeDescend (ratioSide input_cos_oc_window.1 input_cos_oc_window.2) 1000 (0, 1) (1, 0) = (3, 25) ∧
      IsLeast (windowFrom (ratioSide input_cos_oc_window.1 input_cos_oc_window.2) 0 1) (3, 25) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (3, 25) = row's fraction
      Euclid: 3 letters, remainder 0 -/
theorem cos_oc_word : euclidWord 8 3 25 = [0, 8, 3] := by decide

/-- 3/25 = Axiom Ś's word, given 1/0 -/
theorem cos_oc_word_given :
    SunyaAxiom.Pair.word ([0, 8, 3] : List ℕ) = (3, 25) := by decide

end FreeParameters

/-! # 06 Last scattering · z* -/

/-! ## 4_0_EveryLength.lean -/

namespace BigBang

/-- Step 26
      S-fraction, coefficients c_tt = A000142, 40 terms. -/
alias step26_sfractionMoments := Origami.step26_sfractionMoments

/-- Step 24
      S-fraction, coefficients c_a = A000108, 40 terms. -/
alias step24_sfractionMoments := Origami.step24_sfractionMoments

/-- Step 31
      J-fraction, alphas 0, betas beta_nu0 = nu0, 40 terms
      lc(row i) det(z - J_i) = A100258 row i, i = 0 .. 8. -/
alias step31_charpolyRowsAre := Origami.step31_charpolyRowsAre

/-! ## 5_0_FreeParameters.lean -/

/-- spinor (5, 2), norm 29 -/
alias spinor_29 := FreeParameters.spinor_29

end BigBang

/-! # 07 Dark ages, first stars · zre -/

namespace FreeParameters

/-! ## cos_tau: lock (1, 17), x = 1/17 -/

/-- cos_tau
      1σ window, x = m/n: low end, high end
      input -/
def input_cos_tau_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((47, 1000),
    (61, 1000))

/-- cos_tau
      window's lock = fraction tree's descent = least window fraction: (1, 17) -/
theorem cos_tau_descent :
    treeDescend (ratioSide input_cos_tau_window.1 input_cos_tau_window.2) 1000 (0, 1) (1, 0) = (1, 17) ∧
      IsLeast (windowFrom (ratioSide input_cos_tau_window.1 input_cos_tau_window.2) 0 1) (1, 17) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (1, 17) = row's fraction
      Euclid: 2 letters, remainder 0 -/
theorem cos_tau_word : euclidWord 7 1 17 = [0, 17] := by decide

/-- 1/17 = Axiom Ś's word, given 1/0 -/
theorem cos_tau_word_given :
    SunyaAxiom.Pair.word ([0, 17] : List ℕ) = (1, 17) := by decide

end FreeParameters

/-! # 08 Elements · stars forge -/

/-! ## 2_1_Electrons.lean: n + l order's closures -/

namespace BigBang

/-- {closure_list} -> order, n + l ≤ 8: shell closures 2, 10, 18, 36, 54, 86, 118 = running sums, period lengths 2 A008619(i + 1)^2
      reading: noble gases' atomic numbers -/
alias el_closures := Electrons.el_closures

/-! ## 3_0_Foldcyclopedia.lean -/

/-- closures = running sums, periods' lengths -/
alias closes_are_period_sums := PeriodicTable.closes_are_period_sums

end BigBang

/-! # 09 Chemistry · lane C -/

/-! ## 4_0_EveryLength.lean -/

namespace BigBang

/-- Step 43
      J-fraction, alphas 0, betas 1 = A126120, 40 terms
      every other beta * t: even moments' coefficients, row order = A001263, 19 rows. -/
alias step43_alternateBetaRows := Origami.step43_alternateBetaRows

end BigBang

/-! # 10 Biology · lane B: no statement -/

/-! # 11 Λ era, today · Ω, H₀, T₀ -/

namespace FreeParameters

/-! ## cos_h: lock (1, 8429203911621286861613845026784597785325762090048547658556865), x = 1/8429203911621286861613845026784597785325762090048547658556865 -/

/-- cos_h
      1σ window, x = m/n: low end, high end
      ends rounded outward, 90 places: `input_cos_h_printed`
      input -/
def input_cos_h_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((58442640230876190612726647897,
    500000000000000000000000000000000000000000000000000000000000000000000000000000000000000000),
    (11863516537087289006617684077,
    100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000))

/-- cos_h
      window's lock = fraction tree's descent = least window fraction: (1, 8429203911621286861613845026784597785325762090048547658556865) -/
theorem cos_h_descent :
    treeDescend (ratioSide input_cos_h_window.1 input_cos_h_window.2) 1000 (0, 1) (1, 0) = (1, 8429203911621286861613845026784597785325762090048547658556865) ∧
      IsLeast (windowFrom (ratioSide input_cos_h_window.1 input_cos_h_window.2) 0 1) (1, 8429203911621286861613845026784597785325762090048547658556865) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (1, 8429203911621286861613845026784597785325762090048547658556865) = row's fraction
      Euclid: 2 letters, remainder 0 -/
theorem cos_h_word :
    euclidWord 7 1 8429203911621286861613845026784597785325762090048547658556865 = [0, 8429203911621286861613845026784597785325762090048547658556865] := by decide

/-- 1/8429203911621286861613845026784597785325762090048547658556865 = Axiom Ś's word, given 1/0 -/
theorem cos_h_word_given :
    SunyaAxiom.Pair.word ([0, 8429203911621286861613845026784597785325762090048547658556865] : List ℕ) = (1, 8429203911621286861613845026784597785325762090048547658556865) := by decide

/-! ## cos_ol: lock (16, 11), sin^2 theta = 121/377 -/

/-- cos_ol
      1σ window, sin²θ = n²/(m² + n²): low end, high end
      input -/
def input_cos_ol_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((77, 250),
    (161, 500))

/-- cos_ol
      window's lock = fraction tree's descent = least window fraction: (16, 11) -/
theorem cos_ol_descent :
    treeDescend (angleSide input_cos_ol_window.1 input_cos_ol_window.2) 1000 (0, 1) (1, 0) = (16, 11) ∧
      IsLeast (windowFrom (angleSide input_cos_ol_window.1 input_cos_ol_window.2) 0 1) (16, 11) :=
  angle_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Euclid, lock (16, 11)
      word, remainder 0 -/
theorem cos_ol_lock : euclidWord 8 16 11 = [1, 2, 5] := by decide

/-- lock (16, 11) = Axiom Ś's word, given 1/0 -/
theorem cos_ol_lock_given :
    SunyaAxiom.Pair.word ([1, 2, 5] : List ℕ) = (16, 11) := by decide

/-- Angle's rule
      n^2/(m^2 + n^2) = 121/377, cross-multiplied -/
theorem cos_ol_reading : 121 * (16 ^ 2 + 11 ^ 2) = 377 * 11 ^ 2 := by decide

/-- Euclid, 121/377
      row's 7 printed letters -/
theorem cos_ol_word : euclidWord 12 121 377 = [0, 3, 8, 1, 1, 1, 4] := by decide

/-- 121/377 = Axiom Ś's word, given 1/0 -/
theorem cos_ol_word_given :
    SunyaAxiom.Pair.word ([0, 3, 8, 1, 1, 1, 4] : List ℕ) = (121, 377) := by decide

/-- Brahmagupta
      lock (16, 11) = spinor product -/
theorem cos_ol_spinors :
    gprod [spinorConj 13, spinorConj 29, (0, 1)] = (16, 11) := by decide +kernel

/-- Lock's norm
      prime factors -/
theorem cos_ol_norm :
    (16 ^ 2 + 11 ^ 2 : ℕ).primeFactorsList = [13, 29] :=
  primeFactorsList_of (by decide) ⟨prime_13, prime_29⟩ (by decide)

/-! ## cos_T0: lock (1, 51970498757072662968265955773072), x = 1/51970498757072662968265955773072 -/

/-- cos_T0
      1σ window, x = m/n: low end, high end
      ends rounded outward, 90 places: `input_cos_T0_printed`
      input -/
def input_cos_T0_window : (ℕ × ℕ) × (ℕ × ℕ) :=
  ((19232774571972402407552195192608373598120662676962893408241,
    1000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000),
    (3848337129394626186756149143833973397213376164728900147079,
    200000000000000000000000000000000000000000000000000000000000000000000000000000000000000000))

/-- cos_T0
      window's lock = fraction tree's descent = least window fraction: (1, 51970498757072662968265955773072) -/
theorem cos_T0_descent :
    treeDescend (ratioSide input_cos_T0_window.1 input_cos_T0_window.2) 1000 (0, 1) (1, 0) = (1, 51970498757072662968265955773072) ∧
      IsLeast (windowFrom (ratioSide input_cos_T0_window.1 input_cos_T0_window.2) 0 1) (1, 51970498757072662968265955773072) :=
  ratio_least _ _ (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- lock (1, 51970498757072662968265955773072) = row's fraction
      Euclid: 2 letters, remainder 0 -/
theorem cos_T0_word :
    euclidWord 7 1 51970498757072662968265955773072 = [0, 51970498757072662968265955773072] := by decide

/-- 1/51970498757072662968265955773072 = Axiom Ś's word, given 1/0 -/
theorem cos_T0_word_given :
    SunyaAxiom.Pair.word ([0, 51970498757072662968265955773072] : List ℕ) = (1, 51970498757072662968265955773072) := by decide

end FreeParameters

/-! ## 0_0_Sunya.lean -/

namespace BigBang

/-- Node squared, Z[i]
      (m + ni)² = (m² − n²) + 2mn·i = 2 * flagpole's legs (662176464684, 4832263787), Pythagorean triple -/
alias tri_square := AlphaRoutes.tri_square

end BigBang

/-! # Printed values · ΛCDM windows
      each window = row's formula, printed values' ends
      `input_<row>_printed`: kernel evaluates formula, compares window
      cos_As: exp's bracket, no rational formula, no theorem -/

namespace FreeParameters

/-- 90 places, floor -/
def down90 (q : ℚ) : ℚ := (Rat.floor (q * 10 ^ 90) : ℚ) / 10 ^ 90

/-- 90 places, floor + 1 -/
def up90 (q : ℚ) : ℚ := ((Rat.floor (q * 10 ^ 90) + 1 : ℤ) : ℚ) / 10 ^ 90

/-- Ω_b h²
      PDG 2026, Table 2.1
      input -/
def input_cos_ob : ℚ × ℚ := (2237 / 10 ^ 5, 15 / 10 ^ 5)

/-- Ω_c h²
      PDG 2026, Table 2.1
      input -/
def input_cos_oc : ℚ × ℚ := (1200 / 10 ^ 4, 12 / 10 ^ 4)

/-- τ
      PDG 2026, Table 2.1
      input -/
def input_cos_tau : ℚ × ℚ := (54 / 10 ^ 3, 7 / 10 ^ 3)

/-- n_s
      PDG 2026, Table 2.1
      input -/
def input_cos_ns : ℚ × ℚ := (965 / 10 ^ 3, 4 / 10 ^ 3)

/-- Y_p
      PDG 2026, Table 2.1
      input -/
def input_cos_Yp : ℚ × ℚ := (2448 / 10 ^ 4, 33 / 10 ^ 4)

/-- η
      PDG 2026, Table 2.1
      input -/
def input_cos_eta : ℚ × ℚ := (604 / 10 ^ 12, 12 / 10 ^ 12)

/-- Ω_Λ
      PDG 2026, Table 2.1
      input -/
def input_cos_ol : ℚ × ℚ := (685 / 10 ^ 3, 7 / 10 ^ 3)

/-- T₀, K
      PDG 2026, Table 2.1
      input -/
def input_cos_T0 : ℚ × ℚ := (27255 / 10 ^ 4, 6 / 10 ^ 4)

/-- h
      PDG 2026, Table 2.1
      input -/
def input_cos_h : ℚ × ℚ := (674 / 10 ^ 3, 5 / 10 ^ 3)

/-- M_P, GeV
      PDG 2026, Table 2.1
      input -/
def input_M_P : ℚ × ℚ := (12208900000000000000, 140000000000000)

/-- k/e, eV/K
      exact (SI)
      input -/
def input_k_e : ℚ × ℚ := (1380649 / 1602176634 / 10, 0)

/-- ħ, GeV s
      exact (SI), digits cut: low end, high end
      input -/
def input_hbar_ends : ℚ × ℚ := (6582119569 / 10 ^ 34, 6582119570 / 10 ^ 34)

/-- parsec, m
      exact, digits cut: low end, high end
      input -/
def input_parsec_ends : ℚ × ℚ := (30856775814900000, 30856775815000000)

/-- cos_ns
      window = printed ends -/
theorem input_cos_ns_printed :
    input_cos_ns_window =
      (fracOf (lowEnd input_cos_ns),
        fracOf (highEnd input_cos_ns)) := by
  decide +kernel

/-- cos_Yp
      window = printed ends -/
theorem input_cos_Yp_printed :
    input_cos_Yp_window =
      (fracOf (lowEnd input_cos_Yp),
        fracOf (highEnd input_cos_Yp)) := by
  decide +kernel

/-- cos_eta
      window = printed ends -/
theorem input_cos_eta_printed :
    input_cos_eta_window =
      (fracOf (lowEnd input_cos_eta),
        fracOf (highEnd input_cos_eta)) := by
  decide +kernel

/-- cos_ob
      window = printed ends -/
theorem input_cos_ob_printed :
    input_cos_ob_window =
      (fracOf (lowEnd input_cos_ob),
        fracOf (highEnd input_cos_ob)) := by
  decide +kernel

/-- cos_oc
      window = printed ends -/
theorem input_cos_oc_printed :
    input_cos_oc_window =
      (fracOf (lowEnd input_cos_oc),
        fracOf (highEnd input_cos_oc)) := by
  decide +kernel

/-- cos_tau
      window = printed ends -/
theorem input_cos_tau_printed :
    input_cos_tau_window =
      (fracOf (lowEnd input_cos_tau),
        fracOf (highEnd input_cos_tau)) := by
  decide +kernel

/-- cos_h
      window = H₀ ħ/M_P, H₀ = 100 h km/s/Mpc
      printed ends: h low, parsec high, ħ low, M_P high | reverse
      90 places: floor | floor + 1 (outward) -/
theorem input_cos_h_printed :
    input_cos_h_window =
      (fracOf (down90
          (lowEnd input_cos_h * 10 ^ 5 / (10 ^ 6 * input_parsec_ends.2) * input_hbar_ends.1
            / highEnd input_M_P)),
        fracOf (up90
          (highEnd input_cos_h * 10 ^ 5 / (10 ^ 6 * input_parsec_ends.1) * input_hbar_ends.2
            / lowEnd input_M_P))) := by
  decide +kernel

/-- cos_ol
      window = 1 − Ω_Λ, printed ends: high | low -/
theorem input_cos_ol_printed :
    input_cos_ol_window =
      (fracOf (1 - highEnd input_cos_ol),
        fracOf (1 - lowEnd input_cos_ol)) := by
  decide +kernel

/-- cos_T0
      window = k T₀/(e M_P 10⁹), printed ends: T₀ low, M_P high | T₀ high, M_P low
      90 places: floor | floor + 1 (outward) -/
theorem input_cos_T0_printed :
    input_cos_T0_window =
      (fracOf (down90 (lowEnd input_cos_T0 * input_k_e.1 / (highEnd input_M_P * 10 ^ 9))),
        fracOf (up90 (highEnd input_cos_T0 * input_k_e.1 / (lowEnd input_M_P * 10 ^ 9)))) := by
  decide +kernel

end FreeParameters

/-! # First fold -/

/-! ## 4_0_EveryLength.lean -/

namespace BigBang

/-- Step 1
      binomial transform, A000007 -> A000012, 40 terms. -/
alias step01_binomialTransform := Origami.step01_binomialTransform

end BigBang

/-! ## checksum: every theorem's axioms -/

#axiom_report
