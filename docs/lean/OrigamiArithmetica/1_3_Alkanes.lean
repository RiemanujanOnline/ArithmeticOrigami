/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
/-
# Origami Arithmetica · Alkanes

Arithmetic Chemistry: alkanes' counts, shapes
Lean 4 theorems
record: cited: `3_0_Foldcyclopedia.lean`

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«1_3_Alkanes»
  output: axiom report alone
  error: false statement

## Lineage
  imports: 0_0_Sunya
  next: 3_0_Foldcyclopedia

## Sections
  A  crease's three acts: `0_0_Sunya.lean`'s theorems, aliases
  B  saturated compounds, crease = operator: alkyl radicals, alkanes, one oxygen, one nitrogen
  C  OEIS b-files A000598, A000602, A000642 compared
  D  diamond lattice: rooted lattice-site trees ≤ 6 carbons; first shapeless alkane 14 carbons
  E  carbon's four lobes
  N  Apollonian packing = carbon cloud's reading; A042944 compared last

## Proof style
  `decide +kernel` evaluates each closed integer statement

## Workflow Delineation
* Author: Sambuddha Sarkar.
  Computation, Śūnya conjecture and axiom, and the methodology. Definitions, theorems and kernel
  checks formulated, reviewed and validated.
* AI assistance:
  Principal investigation within bounded searches.
  Text, code and computation runs drafted and executed under the author's review.
-/
import OrigamiArithmetica.«0_0_Sunya»

namespace Alkanes

/-! ## A. Crease's three acts: 0_0_Sunya.lean's theorems, aliases; statement: 0_0_Sunya.lean -/

/-- Crease closes
      0 = J(1/0), given -> zero (SunyaAxiom `zero_is_crease`)
      reading: hydrogen closes free bond, radical equation's constant 1 -/
alias crease_closes := SunyaAxiom.zero_is_crease

/-- Crease merges
      interior zero joins neighbours, [.., a, 0, b, ..] = [.., a + b, ..] (SunyaAxiom `zero_quotient_merges`)
      reading: two-ended bridge joins two radicals, one molecule -/
alias crease_merges := SunyaAxiom.zero_quotient_merges

/-- crease = own inverse, J J = I (SunyaAxiom `J_mul_J`)
      reading: bond, both ends' readings = one bond -/
alias crease_involution := SunyaAxiom.J_mul_J

/-- only self-inverse partial quotient
      Q(a)² = I iff a = 0 (SunyaAxiom `quotient_involution_iff`) -/
alias quotient_involution_iff := SunyaAxiom.quotient_involution_iff

/-! ## B. Counts: each atom branches (valence)
      hydrogen = constant 1
      carbon Z(S_3), Z(S_4)
      oxygen Z(S_2)
      nitrogen Z(S_3)
      terms truncated -/

/-- product's first n terms -/
def smul (n : ℕ) (f g : List ℤ) : List ℤ :=
  (List.range n).map fun k => ((List.range (k + 1)).map fun i => f.getD i 0 * g.getD (k - i) 0).sum

/-- f(x^s), first n terms -/
def ssub (n s : ℕ) (f : List ℤ) : List ℤ :=
  (List.range n).map fun k => if k % s = 0 then f.getD (k / s) 0 else 0

/-- scaled lists' sum, each term -/
def scomb (n : ℕ) (ts : List (ℤ × List ℤ)) : List ℤ :=
  (List.range n).map fun k => (ts.map fun t => t.1 * t.2.getD k 0).sum

/-- S_2's cycle index, f
      (f² + f(x²))/2: unordered pairs -/
def zS2 (n : ℕ) (f : List ℤ) : List ℤ :=
  (scomb n [(1, smul n f f), (1, ssub n 2 f)]).map (· / 2)

/-- S_3's cycle index, f
      (f³ + 3 f f(x²) + 2 f(x³))/6: unordered triples -/
def zS3 (n : ℕ) (f : List ℤ) : List ℤ :=
  (scomb n [(1, smul n (smul n f f) f), (3, smul n f (ssub n 2 f)), (2, ssub n 3 f)]).map (· / 6)

/-- S_4's cycle index, f
      (f⁴ + 6 f² f(x²) + 3 f(x²)² + 8 f f(x³) + 6 f(x⁴))/24: unordered quadruples -/
def zS4 (n : ℕ) (f : List ℤ) : List ℤ :=
  (scomb n [(1, smul n (smul n f f) (smul n f f)), (6, smul n (smul n f f) (ssub n 2 f)), (3, ssub n 2 (smul n f f)),
    (8, smul n f (ssub n 3 f)), (6, ssub n 4 f)]).map (· / 24)

/-- radical equation R = 1 + x Z(S_3)(R), one pass
      constant 1 = hydrogen -/
def radStep (n : ℕ) (R : List ℤ) : List ℤ := (1 :: zS3 n R).take n

/-- k-carbon alkyl radicals, k < n: n passes, start 0
      each pass fixes one more term -/
def radicals (n : ℕ) : List ℤ := (radStep n)^[n] (List.replicate n 0)

/-- Otter
      carbon-rooted molecules x Z(S_4)(R) - carbon-carbon bonds (P² - P(x²))/2, P = R - 1
      P(x²): bonds some symmetry reverses -/
def alkanes (n : ℕ) : List ℤ :=
  List.zipWith (· - ·) ((0 :: zS4 n (radicals n)).take n)
    ((scomb n [(1, smul n (0 :: (radicals n).tail) (0 :: (radicals n).tail)), (-1, ssub n 2 (0 :: (radicals n).tail))]).map (· / 2))

/-- one oxygen, centre
      two radical branches: Z(S_2)(R): alcohols, ethers -/
def oneO (n : ℕ) : List ℤ := zS2 n (radicals n)

/-- one nitrogen, centre
      three radical branches: Z(S_3)(R): amines -/
def oneN (n : ℕ) : List ℤ := zS3 n (radicals n)

/-! ## C. OEIS b-files' first terms, compared -/

/-- A000598
      rooted trees, ≤ 3 children = alkyl radicals, a(0) first -/
def A000598 : List ℤ := [1, 1, 1, 2, 4, 8, 17, 39, 89, 211, 507, 1238, 3057, 7639]

/-- A000602
      alkanes, a(0) first (file's a(0) = 1; count here: no 0-carbon molecule) -/
def A000602 : List ℤ := [1, 1, 1, 1, 2, 3, 5, 9, 18, 35, 75, 159, 355]

/-- A000642
      acetylene series, carbon content, offset a(1) first -/
def A000642 : List ℤ := [0, 1, 1, 2, 3, 7, 14, 32, 72, 171, 405, 989, 2426, 6045, 15167]

/-- radical equation's fixed point = A000598, first 14 terms -/
theorem radicals_are_A000598 : radicals 14 = A000598 := by decide +kernel

/-- Otter's count = A000602, one carbon onward, 12 terms -/
theorem alkanes_are_A000602 :
    (alkanes 13).tail = A000602.tail := by decide +kernel

/-- k-carbon oxygen compounds = (k + 2)-carbon alkynes: oxygen, triple bond: both two-ended bridges -/
theorem oxygen_is_alkynes :
    oneO 13 = (A000642.drop 1).take 13 := by decide +kernel

/-- k-carbon amines = (k + 1)-carbon radicals: nitrogen stands, radical's root carbon's place -/
theorem nitrogen_is_radicals : oneN 13 = (radicals 14).tail := by decide +kernel

/-- control
      valence decides match
      valence-3 centre ≠ acetylene series -/
theorem valence_decides :
    oneN 13 ≠ (A000642.drop 1).take 13 := by decide +kernel

/-! ## D. Diamond lattice's shapes: every staggered n-carbon shape, carbon-rooted -/

/-- lattice site -/
abbrev Site := Int × Int × Int

/-- lattice's four bond directions -/
def dirs : List Site := [(1, 1, 1), (1, -1, -1), (-1, 1, -1), (-1, -1, 1)]

/-- site, coordinate sum 0 mod 4
      bonds, four directions
      site, sum 3: negatives -/
def sgn (p : Site) : Int := if (p.1 + p.2.1 + p.2.2) % 4 = 0 then 1 else -1

def nbrs (p : Site) : List Site := dirs.map fun d => (p.1 + sgn p * d.1, p.2.1 + sgn p * d.2.1, p.2.2 + sgn p * d.2.2)

def bump : List Nat → Nat → List Nat
  | [], _ => []
  | a :: as, 0 => (a + 1) :: as
  | a :: as, k + 1 => a :: bump as k

/-- Redelmeier's enumeration
      every lattice-site tree holding origin, each once
      ring closure never added
      sizes ≤ `n` sites -/
def grow (n : Nat) : Nat → List Site → List Site → List Site → List Nat → List Nat
  | 0, _, _, _, acc => acc
  | f + 1, tree, seen, untried, acc =>
    let acc := bump acc (tree.length - 1)
    if n ≤ tree.length then acc else
    untried.tails.foldl (fun acc t =>
      match t with
      | [] => acc
      | s :: rest =>
        if ((nbrs s).filter fun q => tree.contains q).length = 1 then
          let new := (nbrs s).filter fun q => !(tree.contains q) && !(seen.contains q)
          grow n f (s :: tree) (seen ++ new) (rest ++ new) acc
        else acc) acc

def rooted (n : Nat) : List Nat :=
  grow n (n + 1) [(0, 0, 0)] ((0, 0, 0) :: nbrs (0, 0, 0)) (nbrs (0, 0, 0)) (List.replicate n 0)

set_option maxRecDepth 100000 in
/-- Rooted shapes, 1–6 carbons, diamond lattice
      1, 4, 18, 88, 455, 2376 -/
theorem rooted_shapes :
    rooted 6 = [1, 4, 18, 88, 455, 2376] := by decide +kernel

set_option maxRecDepth 100000 in
/-- 2 * each count = n's multiple: two sublattices' swap
      each shape counted once, each carbon -/
theorem rooted_shapes_swap :
    (List.range 6).all (fun i => (2 * (rooted 6).getD i 0) % (i + 1) == 0) = true := by decide +kernel

/-- 3-tert-butyl-2,2,5,5-tetramethylhexane's carbons, bonds: hexane chain 0–5
      methyls 6, 7 (carbon 1), 8, 9 (carbon 4)
      tert-butyl carbon 10 (carbon 2), methyls 11, 12, 13
      each bond's first carbon placed earlier, carbon 1 first -/
def c14 : List (Nat × Nat) := [(1, 2), (1, 7), (1, 0), (1, 6), (2, 3), (3, 4), (4, 8), (4, 5), (4, 9), (2, 10), (10, 12), (10, 11), (10, 13)]

/-- placement holds site s? -/
def held (p : List (Nat × Site)) (s : Site) : Bool := p.any fun q => q.2 == s

/-- one bond (a, b), every way
      each placement, carbon b added, each free lattice neighbour, a's site
      two unbonded carbons, bond distance: dropped -/
def placeBond (ps : List (List (Nat × Site))) (e : Nat × Nat) : List (List (Nat × Site)) :=
  ps.flatMap fun p => match p.lookup e.1 with
    | none => []
    | some sa => ((nbrs sa).filter fun s => !held p s && (nbrs s).all fun t => t == sa || !held p t).map fun s => (e.2, s) :: p

/-- Tree's carbons, lattice sites, every placement
      carbon r = origin
      bonded carbons: bond distance
      no site twice
      no unbonded pair, bond distance: strain-free staggered shapes -/
def placements (r : Nat) (tree : List (Nat × Nat)) : List (List (Nat × Site)) := tree.foldl placeBond [[(r, (0, 0, 0))]]

set_option maxRecDepth 100000 in
/-- First alkane, no strain-free shape, 14 carbons
      3-tert-butyl-2,2,5,5-tetramethylhexane, C₁₄H₃₀: no placement, carbon 1 = origin, first bond: each four directions tried -/
theorem no_shape_at_fourteen : placements 1 c14 = [] := by decide +kernel

set_option maxRecDepth 100000 in
/-- Search works
      same tree, last methyl removed, 13 carbons: 1728 placements, carbon 1 first -/
theorem thirteen_carbons_place :
    (placements 1 c14.dropLast).length = 1728 := by decide +kernel

/-! ## E. Carbon's four lobes: hydrogen atom's n = 2 shell, lattice's bond directions, h_d = (-2s + d.2p)/2 -/

/-- integer dot product -/
def vdot (a b : List Int) : Int := (List.zipWith (· * ·) a b).sum

def D4 : List (List Int) := [[1, 1, 1], [1, -1, -1], [-1, 1, -1], [-1, -1, 1]]

/-- Four lobes orthonormal
      (1, d) / 2's Gram matrix = (1 + d_i . d_j) / 4, 1 + d_i . d_j = 4 delta_ij -/
theorem lobes_orthonormal :
    ∀ a ∈ D4, ∀ b ∈ D4, 1 + vdot a b = if a = b then 4 else 0 := by decide +kernel

/-- four lobes' sum = sphere: Σ d = 0, Σ d d^T = 4 I (Unsold's sum; here: integer identity) -/
theorem lobes_sphere : (∀ i ∈ [0, 1, 2], (D4.map fun d => d.getD i 0).sum = 0) ∧
    (∀ i ∈ [0, 1, 2], ∀ j ∈ [0, 1, 2], (D4.map fun d => d.getD i 0 * d.getD j 0).sum = if i = j then 4 else 0) := by decide +kernel

def momAux : List Int → Nat → Int
  | [], _ => 0
  | c :: cs, k => c * (k.factorial : Int) + momAux cs (k + 1)

/-- radial weight's integral, e^-r, ascending integer coefficients: Σ c_k k! -/
def mom (p : List Int) : Int := momAux p 0

/-- 2s's weight r^2 (2 - r)^2
      mass 8
      2p's r^4: mass 24 => 2s, 2p_x share one normalisation (3 * 8 = 24)
      lobe's radius: sum, mass 32: 2s draw 1/4, 2p draw 3/4 -/
theorem radial_masses :
    mom [0, 0, 4, -4, 1] = 8 ∧
    mom [0, 0, 0, 0, 1] = 24 ∧
    3 * 8 = 24 ∧
    mom [0, 0, 4, -4, 2] = 32 := by decide +kernel

/-- lobe's bond-side share
      front - back = 24 sqrt 3 / 64 => exactly 1/2 + 3 sqrt(3)/16 -/
theorem bond_side_share :
    2 * mom [0, 0, 0, -2, 1] = 24 ∧
    2 * 8 + 2 * 24 = 64 ∧
    24 * 16 = 3 * 2 * 64 := by decide +kernel

/-- sp^k, (-s + sqrt(k) p)/sqrt(1 + k): total 16 + 16 k: share 1/2 + 3 sqrt(k) / (4 (1 + k)) -/
theorem share_sp_k :
    ∀ k ∈ ([1, 2, 3] : List Int), 2 * 8 + 2 * k * mom [0, 0, 0, 0, 1] / 3 = 16 + 16 * k := by decide +kernel

/-- control
      2s positive, nucleus: front - back = -24 sqrt 3, every lobe backwards -/
theorem inner_positive_backwards :
    2 * mom [0, 0, 0, 2, -1] = -24 := by decide +kernel

def pderivAux : List Int → Int → List Int
  | [], _ => []
  | c :: cs, k => k * c :: pderivAux cs (k + 1)

def polyDerivative (p : List Int) : List Int := pderivAux (p.drop 1) 1

def polySub (a b : List Int) : List Int := (List.range (max a.length b.length)).map fun i => a.getD i 0 - b.getD i 0

/-- Lobe's radial peak
      (P e^-r)' = (P' - P) e^-r, P' - P = -2 r (r^3 - 6 r^2 + 8 r - 4) -/
theorem radial_peak_poly :
    polySub (polyDerivative [0, 0, 4, -4, 2]) [0, 0, 4, -4, 2] = (0 :: [-4, 8, -6, 1]).map (· * (-2)) := by decide +kernel

def cubic (a b : Int) : Int := a ^ 3 - 6 * a ^ 2 * b + 8 * a * b ^ 2 - 4 * b ^ 3

/-- root ∈ (4.38297, 4.38299): cubic's sign change there (integer evaluation) -/
theorem radial_peak_bracket :
    cubic 438297 100000 < 0 ∧
    0 < cubic 438299 100000 := by decide +kernel

/-- cubic's discriminant = -176 < 0: one real root -/
theorem radial_peak_discriminant :
    18 * 1 * (-6) * 8 * (-4) - 4 * (-6) ^ 3 * (-4) + (-6) ^ 2 * 8 ^ 2 - 4 * 1 * 8 ^ 3 - 27 * 1 ^ 2 * (-4) ^ 2 = (-176 : Int) := by decide +kernel

/-! ## N. Apollonian packing = carbon cloud's reading: bond path = four-letter word, Descartes form's reflections
      root (−1, 2, 2, 3)
      curvatures, A042944 compared last -/

/-- Descartes form, Q(b) = 2 Σ bᵢ² − (Σ bᵢ)²: Q(b) = 0 is Descartes' relation (Σb)² = 2 Σb² -/
def dform (b : List ℤ) : ℤ := 2 * (b.map fun x => x * x).sum - b.sum * b.sum

/-- polarisation P(x, y) = 2 Σ xᵢyᵢ − Σx Σy: w = x + iy: 2 Σw² − (Σw)² = Q(x) − Q(y) + 2i P(x, y) -/
def dpolar (x y : List ℤ) : ℤ := 2 * (List.zipWith (· * ·) x y).sum - x.sum * y.sum

/-- letter i, reflection Sᵢ
      bᵢ ↦ 2 Σ_{j ≠ i} bⱼ − bᵢ, other three kept -/
def refl (i : Nat) (b : List ℤ) : List ℤ := b.set i (2 * (b.sum - b.getD i 0) - b.getD i 0)

/-- Root's curvatures
      outer circle, two halves, one third -/
def rootB : List ℤ := [-1, 2, 2, 3]

/-- root's curvature-centres w = b z, Gaussian integers (re, im) -/
def rootW : List (ℤ × ℤ) := [(0, 0), (1, 0), (-1, 0), (0, 2)]

/-- Gaussian integer's square
      (re² − im², 2 re im) -/
def gsq (w : ℤ × ℤ) : ℤ × ℤ := (w.1 * w.1 - w.2 * w.2, 2 * w.1 * w.2)

/-- Gaussian integer list's sum -/
def gsum (ws : List (ℤ × ℤ)) : ℤ × ℤ := ((ws.map Prod.fst).sum, (ws.map Prod.snd).sum)

/-- root holds Descartes' relation, (Σb)² = 2 Σb² -/
theorem root_descartes :
    rootB.sum * rootB.sum = 2 * (rootB.map fun x => x * x).sum := by decide

/-- centres
      complex Descartes relation (Σw)² = 2 Σw², Gaussian integers = pairs -/
theorem root_complex_descartes :
    gsq (gsum rootW) = (2 * (gsum (rootW.map gsq)).1, 2 * (gsum (rootW.map gsq)).2) := by decide

/-- lattice projection M b = Σ bᵢ dᵢ
      M's columns: section E's four bond directions -/
def shadow (b : List ℤ) : List ℤ := [0, 1, 2].map fun k => (List.zipWith (fun x d => x * d.getD k 0) b D4).sum

/-- Descartes form = -1/2 * Minkowski form (time Σb, space M b): 2 Q(b) = |M b|² − (Σb)², every integer 4-vector -/
theorem descartes_is_minkowski (a b c d : ℤ) :
    2 * dform [a, b, c, d] = vdot (shadow [a, b, c, d]) (shadow [a, b, c, d]) - [a, b, c, d].sum ^ 2 := by
  simp [dform, shadow, vdot, D4]
  ring

/-- each letter keeps form, every integer 4-vector -/
theorem reflections_keep_form (i : Nat) (a b c d : ℤ) :
    dform (refl i [a, b, c, d]) = dform [a, b, c, d] := by
  rcases i with _ | _ | _ | _ | i <;> simp [refl, dform] <;> ring

/-- each letter keeps polarisation, every integer 4-vector pair -/
theorem reflections_keep_polar (i : Nat) (a b c d e f g h : ℤ) :
    dpolar (refl i [a, b, c, d]) (refl i [e, f, g, h]) = dpolar [a, b, c, d] [e, f, g, h] := by
  rcases i with _ | _ | _ | _ | i <;> simp [refl, dpolar] <;> ring

/-- each letter = own inverse, Sᵢ Sᵢ = 1, every integer 4-vector -/
theorem reflections_involutions (i : Nat) (a b c d : ℤ) :
    refl i (refl i [a, b, c, d]) = [a, b, c, d] := by
  rcases i with _ | _ | _ | _ | i <;> simp [refl] <;> ring

/-- Bond path's quadruple
      word's letters applied, word order -/
def walk (word : List Nat) (b : List ℤ) : List ℤ := word.foldl (fun b i => refl i b) b

/-- Every word
      form, polarisation keep values -/
theorem paths_keep_forms (word : List Nat) : ∀ x y : List ℤ, x.length = 4 → y.length = 4 →
    dform (walk word x) = dform x ∧ dpolar (walk word x) (walk word y) = dpolar x y := by
  induction word with
  | nil => intro x y _ _; exact ⟨rfl, rfl⟩
  | cons i w ih =>
    intro x y hx hy
    match x, y, hx, hy with
    | [a, b, c, d], [e, f, g, h], _, _ =>
      obtain ⟨h1, h2⟩ := ih (refl i [a, b, c, d]) (refl i [e, f, g, h]) (by simp [refl]) (by simp [refl])
      exact ⟨h1.trans (reflections_keep_form i a b c d), h2.trans (reflections_keep_polar i a b c d e f g h)⟩

/-- every bond path, any length, holds both relations: curvatures: Descartes'
      centres: complex relation -/
theorem every_path_descartes (word : List Nat) :
    dform (walk word rootB) = 0 ∧ dform (walk word (rootW.map Prod.fst)) = dform (walk word (rootW.map Prod.snd)) ∧
      dpolar (walk word (rootW.map Prod.fst)) (walk word (rootW.map Prod.snd)) = 0 := by
  obtain ⟨h1, _⟩ := paths_keep_forms word rootB rootB rfl rfl
  obtain ⟨h2, h3⟩ := paths_keep_forms word (rootW.map Prod.fst) (rootW.map Prod.snd) rfl rfl
  obtain ⟨h4, _⟩ := paths_keep_forms word (rootW.map Prod.snd) (rootW.map Prod.snd) rfl rfl
  refine ⟨h1.trans (by decide), ?_, h3.trans (by decide)⟩
  rw [h2, h4]
  decide

/-- Root's first bond
      S₁ … S₄ place circles, curvatures 15, 6, 6, 3 -/
theorem depth_one :
    [0, 1, 2, 3].map (fun i => (refl i rootB).getD i 0) = [15, 6, 6, 3] := by decide

/-- Lattice bond path
      quadruple's three coordinate lists (curvatures, centres' real, imaginary parts), Z⁴ point, visited points, last letter (start: 4) -/
structure BondPath where
  b : List ℤ
  re : List ℤ
  im : List ℤ
  x : List ℤ
  seen : List (List ℤ)
  last : Nat

/-- every path + one bond, step d: letter i: point + eᵢ (d odd), point − eᵢ (d even)
      visited points excluded -/
def extend (d : Nat) (p : BondPath) : List BondPath :=
  [0, 1, 2, 3].filterMap fun i =>
    let y := p.x.set i (p.x.getD i 0 + if d % 2 = 1 then 1 else -1)
    if i = p.last ∨ p.seen.contains y then none else some ⟨refl i p.b, refl i p.re, refl i p.im, y, y :: p.seen, i⟩

/-- paths, 1–`fuel` bonds, each level: level's count
      each path's circle = (b, re, im), entry last letter replaced -/
def circlesAux : Nat → Nat → List BondPath → List Nat × List (ℤ × ℤ × ℤ) → List Nat × List (ℤ × ℤ × ℤ)
  | 0, _, _, acc => acc
  | f + 1, d, front, acc =>
    let next := front.flatMap (extend d)
    circlesAux f (d + 1) next (acc.1 ++ [next.length], acc.2 ++ next.map fun p => (p.b.getD p.last 0, p.re.getD p.last 0, p.im.getD p.last 0))

/-- root, zero bonds -/
def rootPath : BondPath := ⟨rootB, rootW.map Prod.fst, rootW.map Prod.snd, [0, 0, 0, 0], [[0, 0, 0, 0]], 4⟩

/-- circle's three integers = one natural number
      distinct numbers => distinct circles -/
def circleKey (c : ℤ × ℤ × ℤ) : Nat := ((c.1 + 2 ^ 20).toNat * 2 ^ 21 + (c.2.1 + 2 ^ 20).toNat) * 2 ^ 21 + (c.2.2 + 2 ^ 20).toNat

/-- One path, one circle
      4, 12, 36, 108, 324 lattice paths, 1–5 bonds: 484 circles, all distinct
      stated bound only -/
theorem one_path_one_circle : (circlesAux 5 1 [rootPath] ([], [])).1 = [4, 12, 36, 108, 324] ∧
    (circlesAux 5 1 [rootPath] ([], [])).2.Nodup :=
  ⟨by decide +kernel, List.Nodup.of_map circleKey (by decide +kernel)⟩

/-- packing's search, curvature ≤ `bound`, each level: each quadruple, every letter save last-used
      kept: placed circle's curvature ≤ bound
      placed curvatures = one natural number's bits -/
def packAux (bound : Nat) : Nat → List (List ℤ × Nat) → Nat → List (List ℤ × Nat) × Nat
  | 0, front, acc => (front, acc)
  | f + 1, front, acc =>
    let next := front.flatMap fun (q, last) => ([0, 1, 2, 3].filter (· ≠ last)).filterMap fun i =>
      if (refl i q).getD i 0 ≤ (bound : ℤ) then some (refl i q, i) else none
    packAux bound f next (next.foldl (fun (s : Nat) (p : List ℤ × Nat) => s ||| 1 <<< (p.1.getD p.2 0).toNat) acc)

/-- root's search
      positive curvatures 2, 3 placed first -/
def packRun (bound fuel : Nat) : List (List ℤ × Nat) × Nat :=
  packAux bound fuel [(rootB, 4)] (rootB.foldl (fun (s : Nat) (c : ℤ) => if 0 < c then s ||| 1 <<< c.toNat else s) 0)

/-- input, compared last
      OEIS A042944, (−1, 2, 2, 3) packing's curvatures: b-file's first 129 terms, a(1) = −1 first, every term ≤ 400 -/
def A042944 : List ℤ := [-1, 2, 3, 6, 11, 14, 15, 18, 23, 26, 27, 30, 35, 38, 39, 42, 47, 50, 51, 54, 59, 62, 63, 66, 71, 74, 75, 83, 86,
  87, 90, 95, 98, 99, 102, 107, 110, 111, 114, 119, 122, 123, 126, 131, 134, 135, 138, 143, 146, 147, 150, 155, 158, 162, 167, 170, 171, 174,
  179, 182, 183, 186, 191, 194, 195, 198, 203, 206, 210, 215, 218, 219, 222, 227, 230, 231, 234, 239, 242, 251, 254, 255, 258, 263, 266, 267,
  270, 275, 278, 279, 282, 287, 290, 291, 294, 299, 302, 303, 306, 311, 314, 315, 318, 323, 326, 327, 330, 335, 338, 339, 347, 350, 351, 354,
  359, 362, 363, 366, 371, 374, 375, 378, 383, 386, 387, 390, 395, 398, 399]

/-- packing's curvatures ≤ 400, increasing order = A042944's terms ≤ 400, 128 / 128
      search exhausted, open set empty => fuel truncates nothing (comparison: input's range) -/
theorem packing_is_A042944 : (packRun 400 20).1 = [] ∧
    (List.range 401).filter (fun v => (packRun 400 20).2.testBit v) = (A042944.filter fun v => decide (0 < v ∧ v ≤ 400)).map Int.toNat := by
  decide +kernel

end Alkanes

#axiom_report
