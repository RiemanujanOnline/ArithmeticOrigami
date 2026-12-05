/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
/-
# Origami Arithmetica · First fold, curvature

First fold: static spherical form's curvature, f = 1 - 2/r
Lean 4 theorems

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«1_4_FirstFoldCurvature»
  output: axiom report alone
  error: false statement

## Lineage
  imports: 0_0_Sunya
  next: 3_0_Foldcyclopedia

## Form
  -f dt^2 + dr^2/f + r^2 (dy^2/(1 - y^2) + (1 - y^2) dphi^2)
  y = cos theta, f = 1 - 2/r (G = c = M = 1)
  2-jets: value, first, second derivatives, (r, y)
  exact: no sampled point, no prime

## Root
  `0_0_Sunya.lean`
  f = pair's value, point r: crease, place -2, shift 1

## Sections
  J  2-jets' arithmetic
  M  metric's four components
  G  connection
  R  Ricci = 0, 16 components, every rational r, y
  K  Kretschmann scalar, K r^6 = 48
  T  controls: flat form K = 0; charged form: no vacuum

## Workflow Delineation
* Author: Sambuddha Sarkar.
  Computation, Śūnya conjecture and axiom, and the methodology. Definitions, theorems and kernel
  checks formulated, reviewed and validated.
* AI assistance:
  Principal investigation within bounded searches.
  Text, code and computation runs drafted and executed under the author's review.
-/
import OrigamiArithmetica.«0_0_Sunya»

namespace FirstFoldCurvature

/-! ## J. 2-jets, arithmetic -/

/-- 2-jet, (r, y)
      value, two first derivatives, three second derivatives -/
@[ext]
structure Jet where
  v : ℚ
  d1 : ℚ
  d2 : ℚ
  d11 : ℚ
  d12 : ℚ
  d22 : ℚ

namespace Jet

/-- constant -/
def const (c : ℚ) : Jet := ⟨c, 0, 0, 0, 0, 0⟩

/-- negative -/
def neg (f : Jet) : Jet := ⟨-f.v, -f.d1, -f.d2, -f.d11, -f.d12, -f.d22⟩

/-- difference -/
def sub (f g : Jet) : Jet := ⟨f.v - g.v, f.d1 - g.d1, f.d2 - g.d2, f.d11 - g.d11, f.d12 - g.d12, f.d22 - g.d22⟩

/-- product
      Leibniz's rule, second order -/
def mul (f g : Jet) : Jet :=
  ⟨f.v * g.v, f.d1 * g.v + f.v * g.d1, f.d2 * g.v + f.v * g.d2,
   f.d11 * g.v + 2 * (f.d1 * g.d1) + f.v * g.d11,
   f.d12 * g.v + f.d1 * g.d2 + f.d2 * g.d1 + f.v * g.d12,
   f.d22 * g.v + 2 * (f.d2 * g.d2) + f.v * g.d22⟩

/-- inverse
      quotient rule, second order -/
def inv (f : Jet) : Jet :=
  ⟨f.v⁻¹, -(f.d1 * f.v⁻¹ ^ 2), -(f.d2 * f.v⁻¹ ^ 2),
   2 * (f.d1 * f.d1 * f.v⁻¹ ^ 3) - f.d11 * f.v⁻¹ ^ 2,
   2 * (f.d1 * f.d2 * f.v⁻¹ ^ 3) - f.d12 * f.v⁻¹ ^ 2,
   2 * (f.d2 * f.d2 * f.v⁻¹ ^ 3) - f.d22 * f.v⁻¹ ^ 2⟩

/-- sum
      difference, negative -/
instance : Add Jet := ⟨fun f g => sub f (neg g)⟩

/-- product -/
instance : Mul Jet := ⟨mul⟩

/-- pair (numerator, denominator)
      value, numerator × 1/denominator -/
def value (c : Jet × Jet) : Jet := mul c.1 (inv c.2)

end Jet

/-! ## M. metric's four components -/

/-- coordinate r, jet -/
def R (r : ℚ) : Jet := ⟨r, 1, 0, 0, 0, 0⟩

/-- coordinate y, jet -/
def Y (y : ℚ) : Jet := ⟨y, 0, 1, 0, 0, 0⟩

/-- f = 1 - 2/r: point r, `0_0_Sunya.lean`'s pair action: crease, place -2, shift 1
      pair's value -/
def lapse (r : ℚ) : Jet :=
  Jet.value (SunyaAxiom.Pair.shift (Jet.const 1) (SunyaAxiom.Pair.place (Jet.const (-2))
    (SunyaAxiom.Pair.crease (R r, Jet.const 1))))

/-- 1 - y^2 -/
def W (y : ℚ) : Jet := Jet.sub (Jet.const 1) (Jet.mul (Y y) (Y y))

/-- Form's four components
      -f, 1/f, r^2/(1 - y^2), r^2 (1 - y^2) -/
def g0 (r : ℚ) : Jet := Jet.neg (lapse r)
def g1 (r : ℚ) : Jet := Jet.inv (lapse r)
def g2 (r y : ℚ) : Jet := Jet.mul (Jet.mul (R r) (R r)) (Jet.inv (W y))
def g3 (r y : ℚ) : Jet := Jet.mul (Jet.mul (R r) (R r)) (W y)

/-- metric, (t, r, y, phi), diagonal -/
def metric (r y : ℚ) : Fin 4 → Jet := ![g0 r, g1 r, g2 r y, g3 r y]

/-- f, jet, closed form -/
theorem lapse_eq (r : ℚ) (hr : r ≠ 0) :
    lapse r = ⟨(r - 2) / r, 2 / r ^ 2, 0, -(4 / r ^ 3), 0, 0⟩ := by
  show Jet.mul (Jet.sub (Jet.mul (Jet.const (-2)) (Jet.const 1)) (Jet.neg (Jet.mul (Jet.const 1) (R r))))
    (Jet.inv (R r)) = _
  ext
  all_goals simp only [R, Jet.sub, Jet.neg, Jet.mul, Jet.inv, Jet.const]
  all_goals (try field_simp)
  all_goals (try ring)

/-- 1 - y^2, jet, closed form -/
theorem W_eq (y : ℚ) : W y = ⟨1 - y ^ 2, 0, -(2 * y), 0, 0, -2⟩ := by
  ext
  all_goals simp only [W, Y, Jet.sub, Jet.mul, Jet.const]
  all_goals (try ring)

/-- four components, closed form -/
theorem g0_eq (r : ℚ) (hr : r ≠ 0) :
    g0 r = ⟨-((r - 2) / r), -(2 / r ^ 2), 0, 4 / r ^ 3, 0, 0⟩ := by
  rw [g0, lapse_eq r hr]
  ext
  all_goals simp only [Jet.neg]
  all_goals (try ring)

theorem g1_eq (r : ℚ) (hr : r ≠ 0) (hr2 : r - 2 ≠ 0) :
    g1 r = ⟨r / (r - 2), -(2 / (r - 2) ^ 2), 0, 4 / (r - 2) ^ 3, 0, 0⟩ := by
  rw [g1, lapse_eq r hr]
  ext
  all_goals simp only [Jet.inv]
  all_goals (try field_simp)
  all_goals (try ring)

theorem g2_eq (r y : ℚ) (hy : 1 - y ^ 2 ≠ 0) :
    g2 r y = ⟨r ^ 2 / (1 - y ^ 2), 2 * r / (1 - y ^ 2), 2 * r ^ 2 * y / (1 - y ^ 2) ^ 2, 2 / (1 - y ^ 2),
      4 * r * y / (1 - y ^ 2) ^ 2, r ^ 2 * (2 / (1 - y ^ 2) ^ 2 + 8 * y ^ 2 / (1 - y ^ 2) ^ 3)⟩ := by
  rw [g2, W_eq y]
  ext
  all_goals simp only [Jet.mul, Jet.inv, R]
  all_goals (try field_simp)
  all_goals (try ring)

theorem g3_eq (r y : ℚ) :
    g3 r y = ⟨r ^ 2 * (1 - y ^ 2), 2 * r * (1 - y ^ 2), -(2 * r ^ 2 * y), 2 * (1 - y ^ 2), -(4 * r * y), -(2 * r ^ 2)⟩ := by
  rw [g3, W_eq y]
  ext
  all_goals simp only [Jet.mul, R]
  all_goals (try ring)

/-! ## G. connection -/

/-- jet's derivative, coordinate c
      own two first derivatives: (value, d/dr, d/dy) -/
def dJet (f : Jet) (c : Fin 4) : ℚ × ℚ × ℚ :=
  if c.val = 1 then (f.d1, f.d11, f.d12) else if c.val = 2 then (f.d2, f.d12, f.d22) else (0, 0, 0)

/-- Diagonal metric's connection
      each component's (value, d/dr, d/dy) -/
def gam (G : Fin 4 → Jet) (l mu nu : Fin 4) : ℚ × ℚ × ℚ :=
  let s : ℚ × ℚ × ℚ := (if l = nu then dJet (G l) mu else 0) + (if l = mu then dJet (G l) nu else 0)
    - (if mu = nu then dJet (G mu) l else 0)
  let gi := Jet.inv (G l)
  (1 / 2 * (gi.v * s.1), 1 / 2 * (gi.d1 * s.1 + gi.v * s.2.1), 1 / 2 * (gi.d2 * s.1 + gi.v * s.2.2))

/-- Form's connection, closed form
      fourteen components, rest 0 -/
def gamClosed (r y : ℚ) (l mu nu : Fin 4) : ℚ × ℚ × ℚ :=
  if l.val = 0 then
    (if (mu.val = 0 ∧ nu.val = 1) ∨ (mu.val = 1 ∧ nu.val = 0) then
      (1 / (r * (r - 2)), -((2 * r - 2) / (r ^ 2 * (r - 2) ^ 2)), 0)
    else (0, 0, 0))
  else if l.val = 1 then
    (if mu.val = 0 ∧ nu.val = 0 then ((r - 2) / r ^ 3, (6 - 2 * r) / r ^ 4, 0)
    else if mu.val = 1 ∧ nu.val = 1 then (-(1 / (r * (r - 2))), (2 * r - 2) / (r ^ 2 * (r - 2) ^ 2), 0)
    else if mu.val = 2 ∧ nu.val = 2 then
      (-((r - 2) / (1 - y ^ 2)), -(1 / (1 - y ^ 2)), -(2 * y * (r - 2) / (1 - y ^ 2) ^ 2))
    else if mu.val = 3 ∧ nu.val = 3 then (-((r - 2) * (1 - y ^ 2)), -(1 - y ^ 2), 2 * y * (r - 2))
    else (0, 0, 0))
  else if l.val = 2 then
    (if (mu.val = 1 ∧ nu.val = 2) ∨ (mu.val = 2 ∧ nu.val = 1) then (1 / r, -(1 / r ^ 2), 0)
    else if mu.val = 2 ∧ nu.val = 2 then (y / (1 - y ^ 2), 0, (1 + y ^ 2) / (1 - y ^ 2) ^ 2)
    else if mu.val = 3 ∧ nu.val = 3 then (y * (1 - y ^ 2), 0, 1 - 3 * y ^ 2)
    else (0, 0, 0))
  else
    (if (mu.val = 1 ∧ nu.val = 3) ∨ (mu.val = 3 ∧ nu.val = 1) then (1 / r, -(1 / r ^ 2), 0)
    else if (mu.val = 2 ∧ nu.val = 3) ∨ (mu.val = 3 ∧ nu.val = 2) then
      (-(y / (1 - y ^ 2)), 0, -((1 + y ^ 2) / (1 - y ^ 2) ^ 2))
    else (0, 0, 0))

/-- connection, metric's jets = closed form, all 64 components -/
theorem gam_eq (r y : ℚ) (hr : r ≠ 0) (hr2 : r - 2 ≠ 0) (hy : 1 - y ^ 2 ≠ 0) (l mu nu : Fin 4) :
    gam (metric r y) l mu nu = gamClosed r y l mu nu := by
  fin_cases l <;> fin_cases mu <;> fin_cases nu <;>
    simp [gam, dJet, gamClosed, metric, g0_eq r hr, g1_eq r hr hr2, g2_eq r y hy, g3_eq r y, Jet.inv]
  all_goals (repeat' apply And.intro)
  all_goals (try field_simp)
  all_goals (try ring)

/-! ## R. Ricci = 0 -/

/-- connection component's derivative, coordinate c -/
def dgam (G : Fin 4 → Jet) (l mu nu c : Fin 4) : ℚ :=
  if c.val = 1 then (gam G l mu nu).2.1 else if c.val = 2 then (gam G l mu nu).2.2 else 0

/-- diagonal metric's Ricci tensor
      connection, connection's derivatives -/
def ricci (G : Fin 4 → Jet) (mu nu : Fin 4) : ℚ :=
  ∑ l : Fin 4, (dgam G l mu nu l - dgam G l mu l nu)
    + ∑ l : Fin 4, ∑ s : Fin 4, ((gam G l l s).1 * (gam G s mu nu).1 - (gam G l nu s).1 * (gam G s mu l).1)

set_option maxHeartbeats 2000000 in
/-- Ricci = 0: all 16 components, every rational r, y, form defined -/
theorem ricci_zero (r y : ℚ) (hr : r ≠ 0) (hr2 : r - 2 ≠ 0) (hy : 1 - y ^ 2 ≠ 0) (mu nu : Fin 4) :
    ricci (metric r y) mu nu = 0 := by
  simp only [ricci, dgam, gam_eq r y hr hr2 hy]
  fin_cases mu <;> fin_cases nu <;> simp [gamClosed, Fin.sum_univ_four]
  all_goals (try field_simp)
  all_goals (try ring)

/-! ## K. Kretschmann scalar -/

/-- Riemann tensor, first index raised
      connection, derivatives -/
def riem (G : Fin 4 → Jet) (rho sig mu nu : Fin 4) : ℚ :=
  dgam G rho nu sig mu - dgam G rho mu sig nu
    + ∑ l : Fin 4, ((gam G rho mu l).1 * (gam G l nu sig).1 - (gam G rho nu l).1 * (gam G l mu sig).1)

/-- diagonal metric's Kretschmann scalar
      Riemann tensor, self-contraction -/
def kretschmann (G : Fin 4 → Jet) : ℚ :=
  ∑ rho : Fin 4, ∑ sig : Fin 4, ∑ mu : Fin 4, ∑ nu : Fin 4,
    (G rho).v * (Jet.inv (G sig)).v * (Jet.inv (G mu)).v * (Jet.inv (G nu)).v * riem G rho sig mu nu ^ 2

set_option maxHeartbeats 8000000 in
/-- Kretschmann scalar = 48/r^6: K r^6 = 48, every rational r, y, form defined -/
theorem kretschmann_eq (r y : ℚ) (hr : r ≠ 0) (hr2 : r - 2 ≠ 0) (hy : 1 - y ^ 2 ≠ 0) :
    kretschmann (metric r y) * r ^ 6 = 48 := by
  simp only [kretschmann, riem, dgam, gam_eq r y hr hr2 hy]
  simp [gamClosed, metric, g0_eq r hr, g1_eq r hr hr2, g2_eq r y hy, g3_eq r y, Jet.inv, Fin.sum_univ_four]
  field_simp
  ring

/-! ## T. Controls: same definitions, flat form; non-vacuum form -/

/-- Flat space
      f = 1 -/
def flat (r y : ℚ) : Fin 4 → Jet := ![Jet.neg (Jet.const 1), Jet.inv (Jet.const 1), g2 r y, g3 r y]

/-- Charged form
      f = 1 - 2/r + 1/r^2 -/
def charged (r y : ℚ) : Fin 4 → Jet :=
  ![Jet.neg (Jet.sub (lapse r) (Jet.neg (Jet.mul (Jet.inv (R r)) (Jet.inv (R r))))),
    Jet.inv (Jet.sub (lapse r) (Jet.neg (Jet.mul (Jet.inv (R r)) (Jet.inv (R r))))), g2 r y, g3 r y]

set_option maxHeartbeats 8000000 in
/-- control
      flat space: Kretschmann scalar 0, r = 3, y = 1/2 -/
theorem flat_kretschmann : kretschmann (flat 3 (1 / 2)) = 0 := by
  norm_num [kretschmann, riem, dgam, gam, dJet, flat, g2, g3, R, W, Y, Jet.sub, Jet.neg, Jet.mul, Jet.inv, Jet.const,
    Fin.sum_univ_four]

set_option maxHeartbeats 8000000 in
/-- control
      charged form, no vacuum: Ricci's tt component ≠ 0, r = 3, y = 1/2 -/
theorem charged_ricci : ricci (charged 3 (1 / 2)) 0 0 ≠ 0 := by
  have h := lapse_eq (3 : ℚ) (by norm_num)
  norm_num [ricci, dgam, gam, dJet, charged, h, g2, g3, R, W, Y, Jet.sub, Jet.neg, Jet.mul, Jet.inv, Jet.const,
    Fin.sum_univ_four]

/-- control
      three conditions hold together, r = 3, y = 1/2 => earlier theorems not empty -/
theorem defined_somewhere :
    (3 : ℚ) ≠ 0 ∧
    (3 : ℚ) - 2 ≠ 0 ∧
    1 - (1 / 2 : ℚ) ^ 2 ≠ 0 := by norm_num

end FirstFoldCurvature

#axiom_report
