/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
import OrigamiArithmetica.«0_0_Sunya»

/-!
# Origami Arithmetica · Twistor

Twistor theory: listed numbers, verified
record: imported: `3_0_Foldcyclopedia.lean`; no statement restated

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«1_2_Twistor»
  output: axiom report alone
  error: false statement

## Lineage
  imports: 0_0_Sunya
  next: 3_0_Foldcyclopedia

## Proved
  hydrogen states
  radial recurrences
  integer quaternions, each norm, Hopf circles
  single photon's congruence
  shadow's shells

## Twistor
  (omega, pi): Penrose's twistor (1967)
  lock (m, n): pair's real spin-vector
  helicity omega.pi

## Root
  `0_0_Sunya.lean`'s steps, start 0 = J̇(1/0)

## Sections
  1  operations: quaternion (a, b, c, d), norm n: two two-square sums; Gaussian integers
  2  listed numbers: lists, stated values
  3  states: hydrogen states drawn; oscillator's shells
  4  radial recurrences: generalized Laguerre weight, J-fraction
  5  quaternions, circles: each count, two ways
  6  single photon: norm-25 quaternions' circles; congruence; twist; motion
  7  shadow's shells: form (1) + 3(-1)'s null directions
  8  axiom verification report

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

namespace Twistor

/-! ### 1. Operations
Quaternion (a, b, c, d), norm n: two two-square sums, s, n - s;
Gaussian integers: each sum. -/

/-- J-fraction 1/(1 - al[0] x - be[0] x^2/(1 - al[1] x - …)), first n terms: `0_0_Sunya.lean`'s steps, start 0 = J̇(1/0) -/
def jacobiMoments (al be : List Rat) (n : Nat) : List Rat := SunyaAxiom.Series.jacobiMoments al be n

/-- Coordinate's sign choices
      0: one
      otherwise two -/
def wt (v : Nat) : Nat := if v = 0 then 1 else 2

/-- theta series sum_(|a| <= m) q^(a^2), q = 2^32: one integer
      each coefficient = one base-2^32 digit -/
def line (m : Nat) : Nat := ((List.range (m + 1)).map fun a => wt a * 2 ^ (32 * (a * a))).sum

/-- q^n coefficient, such integer
      `line m`'s k-th power: coefficient total (2m + 1)^k
      total < 2^32: no digit carries -/
def digit (x n : Nat) : Nat := (x >>> (32 * n)) % 2 ^ 32

/-- Bits set
      squares <= m^2 -/
def squareBits (m : Nat) : Nat := ((List.range (m + 1)).map fun d => 2 ^ (d * d)).sum

/-- coordinate size's both signs
      0: one -/
def signs (v : Nat) : List Int := if v = 0 then [0] else [(v : Int), -(v : Int)]

/-- integer points (a, b), |a|, |b| <= m, a^2 + b^2 = s -/
def circleOf (s m : Nat) : List (Prod Int Int) :=
  (List.range (m + 1)).flatMap fun a =>
    if a * a <= s && (squareBits m).testBit (s - a * a) then
      (List.range (m + 1)).flatMap fun b =>
        if a * a + b * b = s then (signs a).flatMap fun x => (signs b).map fun y => (x, y) else []
    else []

/-- values s
      s, n - s both two-square sums -/
def splits (n m : Nat) : List Nat :=
  (List.range (n + 1)).filter fun s => digit (line m ^ 2) s != 0 && digit (line m ^ 2) (n - s) != 0

/-- norm-n quaternion (a, b, c, d), a^2 + b^2 = s -> image's index: e = 1: left circle's point (2s - n, y, z), y = 2(ac + bd), z = 2(bc - ad)
      e = -1: right circle's, d negated
      index 2 (y + n) + [z < 0] -/
def imagesAt (e : Int) (n m s : Nat) : List Nat :=
  (circleOf s m).flatMap fun p => (circleOf (n - s) m).map fun q =>
    2 * (2 * (p.1 * q.1 + e * p.2 * q.2) + (n : Int)).toNat
      + (if 2 * (p.2 * q.1 - e * p.1 * q.2) < 0 then 1 else 0)

/-- One pass, indices
      T counts each (one base-256 digit each index)
      U lists each index once -/
def tally : List Nat -> Nat -> List Nat -> Prod Nat (List Nat)
  | [], T, U => (T, U)
  | k :: ks, T, U =>
    if (T >>> (8 * k)) % 256 = 0 then tally ks (T + 1 <<< (8 * k)) (k :: U)
    else tally ks (T + 1 <<< (8 * k)) U

/-- norm n
      quaternions, circles, pole's fibre (s = n), occurring fibre sizes, ascending, each < 256 (one base-256 tally digit) -/
def hopfCounts (e : Int) (n m : Nat) : List Nat :=
  let Ks := (splits n m).map (imagesAt e n m)
  let Ts := Ks.map fun K => tally K 0 []
  let bits := (Ts.map fun t => (t.2.map fun k => 1 <<< ((t.1 >>> (8 * k)) % 256)).foldr Nat.lor 0).foldr
    Nat.lor 0
  [(Ks.map List.length).sum, (Ts.map fun t => t.2.length).sum, (circleOf n m).length] ++
    (List.range 256).filter fun v => bits.testBit v

/-- norm-n quaternions, every one -/
def quats (n m : Nat) : List (Prod Int (Prod Int (Prod Int Int))) :=
  (splits n m).flatMap fun s => (circleOf s m).flatMap fun p => (circleOf (n - s) m).map fun q =>
    (p.1, p.2, q.1, q.2)

/-- states (n, l, m), n <= N, l <= min(n - 1, N - n), |m| <= l, counted -/
def states (N : Nat) : Nat :=
  ((List.range N).map fun i =>
    ((List.range (min i (N - (i + 1)) + 1)).map fun l => 2 * l + 1).sum).sum

/-- radial recurrence's J-fraction, K terms
      alpha_k = 2k + a + 1, beta_k = (k + 1)(k + 1 + a) -/
def radialAlpha (a K : Nat) : List Rat := (List.range K).map fun k => ((2 * k + a + 1 : Nat) : Rat)
def radialBeta (a K : Nat) : List Rat :=
  (List.range K).map fun k => (((k + 1) * (k + 1 + a) : Nat) : Rat)

/-- weight x^a * e^(-x)'s moments (k + a)!/a!, k < n -/
def radialMoments (a n : Nat) : List Rat :=
  (List.range n).map fun k => (((k + a).factorial / a.factorial : Nat) : Rat)

/-- 1 + q + ... + q^m, q = 2^32, one integer -/
def geo (m : Nat) : Nat := ((List.range (m + 1)).map fun i => 2 ^ (32 * i)).sum


/-! ### 2. Listed numbers
Lists, stated values. -/

/-- Norm 250
      quaternions, circles, pole's circle, fibre sizes -/
def hopf_250 : List Rat := [3744, 750, 16, 4, 8, 12, 16]
/-- Norm 500
      norm 250's counts -/
def hopf_500 : List Rat := hopf_250
/-- Norm 1000
      norm 250's counts -/
def hopf_1000 : List Rat := hopf_250
/-- Norm 2000
      norm 250's counts -/
def hopf_2000 : List Rat := hopf_250
/-- quaternions, each norm -/
def hopf_r4 : List Rat := [3744, 3744, 3744, 3744]
/-- pole's circle, each norm -/
def hopf_r2 : List Rat := [16, 16, 16, 16]
/-- Single photon, norm 25
      quaternions, circles, pole's circle -/
def photon_counts : List Rat := [248, 50, 12]
/-- first alpha, a = 1 -/
def radial_alpha_1 : List Rat := [2, 4, 6]
/-- first beta, a = 1 -/
def radial_beta_1 : List Rat := [2, 6, 12]
/-- first alpha, a = 3 -/
def radial_alpha_3 : List Rat := [4, 6, 8]
/-- first beta, a = 3 -/
def radial_beta_3 : List Rat := [4, 10, 18]
/-- first alpha, a = 5 -/
def radial_alpha_5 : List Rat := [6, 8, 10]
/-- first beta, a = 5 -/
def radial_beta_5 : List Rat := [6, 14, 24]
/-- null directions, shells t = 1..24: r_3(t^2) -/
def shells_count : List Rat := [6, 6, 30, 6, 30, 30, 54, 6, 102, 30, 78, 30, 78, 54, 150, 6, 102, 102,
    126, 30, 270, 78, 150, 30]
/-- r_3(n), n = 0..12 -/
def three_squares : List Rat := [1, 6, 12, 8, 6, 24, 24, 0, 12, 30, 24, 24, 8]

/-! ### 3. States
Hydrogen states drawn; oscillator's shells. -/

/-- {states, N = 21} -> 891 states, n <= 21, l <= min(n - 1, 21 - n), |m| <= l -/
theorem tw_states : states 21 = 891 := by
  decide +kernel

/-- {Mathlib} -> (2k + 1)(2k + 2)(2k + 3)/6 = C(2k + 3, 3), oscillator's shell N = 2k, every k -/
theorem all_tw_shell_states (k : Nat) :
    6 * Nat.choose (2 * k + 3) 3 = (2 * k + 1) * (2 * k + 2) * (2 * k + 3) := by
  have h3 := Nat.add_one_mul_choose_eq (2 * k + 2) 2
  have h2 := Nat.add_one_mul_choose_eq (2 * k + 1) 1
  have h1 : Nat.choose (2 * k + 1) 1 = 2 * k + 1 := Nat.choose_one_right _
  rw [h1] at h2
  have e3 : Nat.choose (2 * k + 3) 3 * 3 = (2 * k + 3) * Nat.choose (2 * k + 2) 2 := h3.symm
  have e2 : Nat.choose (2 * k + 2) 2 * 2 = (2 * k + 2) * (2 * k + 1) := h2.symm
  calc 6 * Nat.choose (2 * k + 3) 3 = 2 * (Nat.choose (2 * k + 3) 3 * 3) := by ring
    _ = (2 * k + 3) * (Nat.choose (2 * k + 2) 2 * 2) := by rw [e3]; ring
    _ = _ := by rw [e2]; ring

/-- {geo, k < 21} -> degree-N monomials, N = 2k, x_1, ..., x_4: C(N + 3, 3), N <= 40
      equal degree, both pairs (circle's invariant part): (k + 1)^2 -/
theorem tw_oscillator_shells :
    (List.range 21).all (fun k => digit (geo 40 ^ 4) (2 * k) == Nat.choose (2 * k + 3) 3 &&
      digit (geo 20 ^ 2) k * digit (geo 20 ^ 2) k == (k + 1) ^ 2) = true := by
  decide +kernel


/-! ### 4. Radial recurrences
Generalized Laguerre weight x^a * e^(-x), a = 2l + 1: J-fraction. -/

/-- {radialAlpha, radialBeta} -> listed first alpha, beta, l = 0, 1, 2 = law's values -/
theorem tw_rails_letters :
    radialAlpha 1 3 = radial_alpha_1 /\ radialBeta 1 3 = radial_beta_1 /\
    radialAlpha 3 3 = radial_alpha_3 /\ radialBeta 3 3 = radial_beta_3 /\
    radialAlpha 5 3 = radial_alpha_5 /\ radialBeta 5 3 = radial_beta_5 := by
  decide +kernel

/-- {radialAlpha, radialBeta, jacobiMoments, depth 15} -> J-fraction, depth 15: first 30 series coefficients = weight's moments (k + a)!/a! -/
theorem tw_rails :
    [1, 3, 5].all (fun a =>
      jacobiMoments (radialAlpha a 15) (radialBeta a 14) 30 == radialMoments a 30) = true := by
  decide +kernel


/-! ### 5. Quaternions, circles
Each count, two ways: series coefficient, enumeration. -/

/-- each norm n, box m
      m^2 <= n < (m + 1)^2 -/
def hopf_boxes : List (Prod Nat Nat) := [(250, 15), (500, 22), (1000, 31), (2000, 44)]
/-- {line, digit, hopf_boxes} -> theta series' fourth power, q^n coefficient = listed count
      square's q^n coefficient = pole's circle -/
theorem tw_r4_series :
    hopf_boxes.map (fun b => ((digit (line b.2 ^ 4) b.1 : Nat) : Rat)) = hopf_r4 /\
    hopf_boxes.map (fun b => ((digit (line b.2 ^ 2) b.1 : Nat) : Rat)) = hopf_r2 /\
    hopf_boxes.all (fun b => b.2 * b.2 <= b.1 && b.1 < (b.2 + 1) * (b.2 + 1) &&
      (2 * b.2 + 1) ^ 4 < 2 ^ 32) = true := by
  decide +kernel

/-- {every (a, b, c, d)} -> left circle's image: sphere, radius n
      y^2 + z^2 = 4 s (n - s) -/
theorem all_tw_image (a b c d : Int) :
    (a ^ 2 + b ^ 2 - c ^ 2 - d ^ 2) ^ 2 + (2 * (a * c + b * d)) ^ 2 + (2 * (b * c - a * d)) ^ 2
      = (a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2) ^ 2 /\
    (2 * (a * c + b * d)) ^ 2 + (2 * (b * c - a * d)) ^ 2 = 4 * (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) := by
  exact And.intro (by ring) (by ring)

/-- {hopfCounts, hopf_250} -> 3744 norm-250 quaternions: 750 left circles
      16 quaternions, pole's circle
      fibre sizes 4, 8, 12, 16 -/
theorem tw_fibres_250 :
    (hopfCounts 1 250 15).map (fun v => (v : Rat)) = hopf_250 := by
  decide +kernel

/-- {hopfCounts, hopf_500} -> 3744 norm-500 quaternions: 750 left circles
      16 quaternions, pole's circle
      fibre sizes 4, 8, 12, 16 -/
theorem tw_fibres_500 :
    (hopfCounts 1 500 22).map (fun v => (v : Rat)) = hopf_500 := by
  decide +kernel

/-- {hopfCounts, hopf_1000} -> 3744 norm-1000 quaternions: 750 left circles
      16 quaternions, pole's circle
      fibre sizes 4, 8, 12, 16 -/
theorem tw_fibres_1000 :
    (hopfCounts 1 1000 31).map (fun v => (v : Rat)) = hopf_1000 := by
  decide +kernel

/-- {hopfCounts, hopf_2000} -> 3744 norm-2000 quaternions: 750 left circles
      16 quaternions, pole's circle
      fibre sizes 4, 8, 12, 16 -/
theorem tw_fibres_2000 :
    (hopfCounts 1 2000 44).map (fun v => (v : Rat)) = hopf_2000 := by
  decide +kernel


/-! ### 6. Single photon
Norm-25 quaternions' circles; congruence; twist; motion. -/

/-- rays' direction, point (X, Y, Z)/D, t = 0, doubled, · D^2: omega omega-bar, spinor omega(x) = omega - i x pi, x^(AA') = [[t + z, x + iy], [x - iy, t - z]] -/
def W (X Y Z D : Rat) : Prod Rat (Prod Rat Rat) :=
  (2 * (X * Z - D * Y), 2 * (D * X + Y * Z), D ^ 2 + Z ^ 2 - Y ^ 2 - X ^ 2)

/-- W's mirror, y -> -y -/
def WR (X Y Z D : Rat) : Prod Rat (Prod Rat Rat) :=
  ((W X (-Y) Z D).1, -(W X (-Y) Z D).2.1, (W X (-Y) Z D).2.2)

/-- left circle's tangent, point (X, Y, Z)/D
      stereographic chart S^3 -> (a, b, c)/(1 - d) -/
def pushL (X Y Z D : Rat) : Prod Rat (Prod Rat Rat) :=
  let E := X ^ 2 + Y ^ 2 + Z ^ 2 + D ^ 2
  let u := X ^ 2 + Y ^ 2 + Z ^ 2 - D ^ 2
  (-(2 * Y * D) * (E - u) + 2 * X * D * (2 * Z * D), 2 * X * D * (E - u) + 2 * Y * D * (2 * Z * D),
    -u * (E - u) + 2 * Z * D * (2 * Z * D))

/-- right circle's tangent, same chart -/
def pushR (X Y Z D : Rat) : Prod Rat (Prod Rat Rat) :=
  let E := X ^ 2 + Y ^ 2 + Z ^ 2 + D ^ 2
  let u := X ^ 2 + Y ^ 2 + Z ^ 2 - D ^ 2
  (-(2 * Y * D) * (E - u) + 2 * X * D * (-(2 * Z * D)),
    2 * X * D * (E - u) + 2 * Y * D * (-(2 * Z * D)),
    u * (E - u) + 2 * Z * D * (-(2 * Z * D)))

def cross (p q : Prod Rat (Prod Rat Rat)) : Prod Rat (Prod Rat Rat) :=
  (p.2.1 * q.2.2 - p.2.2 * q.2.1, p.2.2 * q.1 - p.1 * q.2.2, p.1 * q.2.1 - p.2.1 * q.1)

/-- F . (2 curl F), point (x, y, z)
      central differences, step 1
      exact, quadratic F -/
def twist2 (F : Rat -> Rat -> Rat -> Prod Rat (Prod Rat Rat)) (x y z : Rat) : Rat :=
  (F x y z).1 * ((F x (y + 1) z).2.2 - (F x (y - 1) z).2.2
      - ((F x y (z + 1)).2.1 - (F x y (z - 1)).2.1))
    + (F x y z).2.1 * ((F x y (z + 1)).1 - (F x y (z - 1)).1
      - ((F (x + 1) y z).2.2 - (F (x - 1) y z).2.2))
    + (F x y z).2.2 * ((F (x + 1) y z).2.1 - (F (x - 1) y z).2.1
      - ((F x (y + 1) z).1 - (F x (y - 1) z).1))

/-- Spinor omega, point (t, x, y, z), * D
      two pairs -/
def omegaAt (t x y z D : Rat) : Prod (Prod Rat Rat) (Prod Rat Rat) := ((D, -(t + z)), (-y, -x))

/-- {quats, hopfCounts, photon_counts, norm 25} -> 248 quaternions
      12: pole's circle
      50 left, 50 right circles
      first coordinates' fourth powers' sum = n^2 r_4/8 + (-209) -/
theorem tw_photon :
    ((hopfCounts 1 25 5).take 3).map (fun v => (v : Rat)) = photon_counts /\
    ((hopfCounts (-1) 25 5).take 3).map (fun v => (v : Rat)) = photon_counts /\
    (quats 25 5).length = 248 /\
    ((quats 25 5).map fun q => q.1 ^ 4).sum = 25 ^ 2 * 248 / 8 + (-209) := by
  decide +kernel

/-- {W, pushL, every rational point} -> left circles' tangents parallel rays -/
theorem all_tw_tangent (X Y Z D : Rat) :
    cross (pushL X Y Z D) (W X Y Z D) = (0, 0, 0) := by
  simp only [cross, pushL, W, Prod.mk.injEq]
  exact And.intro (by ring) (And.intro (by ring) (by ring))

/-- {WR, pushR, every rational point} -> right circles' tangents parallel mirror's rays -/
theorem all_tw_mirror (X Y Z D : Rat) :
    cross (pushR X Y Z D) (WR X Y Z D) = (0, 0, 0) := by
  simp only [cross, pushR, WR, W, Prod.mk.injEq]
  exact And.intro (by ring) (And.intro (by ring) (by ring))

/-- {W, WR, twist2, every point} -> W . curl W = 4 (1 + |x|^2): right-handed, every point
      mirror: opposite sign -/
theorem all_tw_twist (x y z : Rat) :
    twist2 (fun a b c => W a b c 1) x y z = 8 * (1 + x ^ 2 + y ^ 2 + z ^ 2) /\
    twist2 (fun a b c => WR a b c 1) x y z = -8 * (1 + x ^ 2 + y ^ 2 + z ^ 2) := by
  simp only [twist2, WR, W]
  exact And.intro (by ring) (by ring)

/-- {omegaAt, every (t, x, y, z)} -> step (1, 0, 0, -1) keeps omega, every point
      reading: congruence moves, own axis, speed c
      step (1, 0, 0, 1) changes omega (origin) -/
theorem all_tw_moves_at_c (t x y z D : Rat) :
    omegaAt (t + 1) x y (z - 1) D = omegaAt t x y z D /\
    Ne (omegaAt 1 0 0 1 D) (omegaAt 0 0 0 0 D) := by
  have h : t + 1 + (z - 1) = t + z := by ring
  refine And.intro (by simp only [omegaAt, h]) ?_
  intro hh
  have h2 := congrArg (fun r => r.1.2) hh
  norm_num [omegaAt] at h2


/-! ### 7. Shadow's shells
Form (1) + 3(-1)'s null directions, series coefficients. -/

/-- {line, digit, t <= 24} -> null directions, shell t = theta series' cube's q^(t^2) coefficient
      cube's first coefficients: r_3(n), three_squares -/
theorem tw_shells_r3 :
    (List.range 24).map (fun i => ((digit (line 24 ^ 3) ((i + 1) * (i + 1)) : Nat) : Rat))
      = shells_count /\
    (List.range 13).map (fun n => ((digit (line 24 ^ 3) n : Nat) : Rat)) = three_squares := by
  decide +kernel

/-- shadow's radius r, r^2 = 27: six places, truncated: 649519/125000 < r < 5196153/1000000
      squares, ℚ -/
theorem tw_sqrt27 :
    (649519/125000 : Rat) ^ 2 < 27 /\ (27 : Rat) < (5196153/1000000) ^ 2 := by
  norm_num

end Twistor


/-! ### 8. Axiom Verification Report
Axioms: subset {`propext`, `Classical.choice`, `Quot.sound`}; one kernel line each theorem. -/

#axiom_report
