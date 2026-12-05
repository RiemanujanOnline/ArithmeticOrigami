/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
/-
# Origami Arithmetica · Foldcyclopedia

Foldcyclopedia: unit's folds, step order; elements
Lean 4 theorems
proof file: `foldcyclopedia.pdf`
cited: `bigbang_fold.pdf`, `6_0_BigBang.lean`

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«3_0_Foldcyclopedia»
  output: axiom report alone
  error: false statement

## Lineage
  imports: 0_0_Sunya, 1_1_Nucleons, 2_1_Electrons,
           1_2_Twistor, 1_3_Alkanes, 1_4_FirstFoldCurvature
  next: 4_0_EveryLength

## Root, division
  root ॐ = ॐ.0.2, axiom's unit
  first fold: one shift removed (`first_fold_is_shift`)
  division: `division`; J̇ inverts, shift removes quotient, remainders kept
  word = quotients
  Axiom Ś's pair action (`0_0_Sunya.lean`):
    `convergents`, `crease`, `jacobiMoments`, `charpolyRows`,
    `jacobiMomentsPoly`, `polyAdd`, `polyMul` = series model's
  windows, folds, nodes, every-length laws: `4_0_EveryLength.lean`, same names

## Sections
  Unit's folds (namespace Origami)
    1   operations: sequence = first terms' list, `Rat`
    2   objects: root = Axiom Ś's unit; letters: closed forms
    2b  chain, builder's block: objects = steps' folds, parents; published terms `X_published`
    2c  triangles, quotient lists
    3   kernel-evaluated fractions, relations: root ॐ; root's chain; `cf_X`: Euclid's leading quotients
    4   universal index identities (Mathlib): `all_*`, every index, closed form
    5   algebraic atoms, arbitrary field
    6   Catalan's division, every k
    7   Catalan's kept remainders, every k
  Elements (namespace PeriodicTable)
    G   addresses, closures 2, 10, 18, 36, 54, 86, 118
    M   places, blocks, periods, closed form
    O   one-electron ion's lines, sizes
    P   address map, Z = 1 … 137, hypergraph
    Q   explored table
    R   gnomon squares
  Axiom Verification Report
  Addresses (builder's section)
    1   moments
    2   windows
    3   void windows
    4   Hankel zeros
    5   address law
    6   letter strings
    7   row theorems (Proved); descents
    8   folds (Fold)
    9   hypergraph (Node)

## Proof style
  `decide +kernel`: closed integer statements
  laws, every n: induction, omega, ring

## Acknowledgments
  sequence identifiers (`A000012`, ...): On-Line Encyclopedia of Integer Sequences (OEIS)

## Workflow Delineation
* Author: Sambuddha Sarkar.
  Computation, Śūnya conjecture and axiom, and the methodology. Definitions, theorems and kernel
  checks formulated, reviewed and validated.
* AI assistance:
  Principal investigation within bounded searches.
  Text, code and computation runs drafted and executed under the author's review.
-/
import OrigamiArithmetica.«0_0_Sunya»
import OrigamiArithmetica.«1_1_Nucleons»
import OrigamiArithmetica.«2_1_Electrons»
import OrigamiArithmetica.«1_2_Twistor»
import OrigamiArithmetica.«1_3_Alkanes»
import OrigamiArithmetica.«1_4_FirstFoldCurvature»

/-! # Unit's folds -/

namespace Origami

open scoped BigOperators

/-! ### 1. Operations: sequence = first terms' list, `Rat`
      `f[n]`: `n`-th listed term (0-indexed) -/

/-- PSUM
      t[n] = f[0] + ... + f[n] -/
def partialSums (f : List Rat) : List Rat := (f.scanl (fun a b => a + b) 0).tail

/-- ADJACENT_SUMS
      t[n] = f[n] + f[n-1] -/
def adjacentSums (f : List Rat) : List Rat :=
  (List.range f.length).map fun n => f.getD n 0 + (if n = 0 then 0 else f.getD (n - 1) 0)

/-- times e_k = 1/(1 - x^k): t[n] = f[n] + t[n-k] -/
def timesEulerFactor (k : Nat) (f : List Rat) : List Rat :=
  f.foldl (fun acc v => acc ++ [v + (if k <= acc.length then acc.getD (acc.length - k) 0 else 0)]) []

/-- EULER_FACTORS
      * e_k, each listed k -/
def timesEulerFactors (ks : List Nat) (f : List Rat) : List Rat :=
  ks.foldl (fun s k => timesEulerFactor k s) f

/-- EULER
      sum t[n] x^n = prod_n (1 - x^n)^(-c(n)), c(n) = f[n-1]/n nonnegative integer -/
def eulerTransform (f : List Rat) : List Rat :=
  (List.range f.length).foldl
    (fun s i => Nat.iterate (timesEulerFactor (i + 1)) (f.getD i 0 / ((i + 1 : Nat) : Rat)).num.toNat s)
    (1 :: List.replicate (f.length - 1) 0)

/-- LOG_DERIVATIVE
      sum t[n-1] x^n = x F'(x)/F(x), F = sum f[n] x^n, f[0] = 1 -/
def logDerivative (p : List Rat) : List Rat :=
  (List.range (p.length - 1)).foldl
    (fun s i =>
      s ++ [((i + 1 : Nat) : Rat) * p.getD (i + 1) 0
        - ((List.range i).map (fun j => s.getD j 0 * p.getD (i - j) 0)).sum]) []

/-- Moebius function, 1..n
      sum_(d|m) mu(d) = [m = 1] -/
def moebiusMu (n : Nat) : List Rat :=
  (List.range n).foldl
    (fun s i =>
      s ++ [if i = 0 then 1 else
        -((((List.range i).filter (fun j => (i + 1) % (j + 1) = 0)).map (fun j => s.getD j 0)).sum)]) []

/-- MOBIUS
      t[n-1] = sum_(d|n) mu(n/d) f[d-1] -/
def moebiusInversion (f : List Rat) : List Rat :=
  let mu := moebiusMu f.length
  (List.range f.length).map fun i =>
    (((List.range (i + 1)).filter (fun j => (i + 1) % (j + 1) = 0)).map
      (fun j => mu.getD ((i + 1) / (j + 1) - 1) 0 * f.getD j 0)).sum

/-- polynomials, low-first
      `0_0_Sunya.lean`'s series model, sum -/
def polyAdd (a b : List Rat) : List Rat := SunyaAxiom.Series.add a b

/-- product -/
def polyMul (a b : List Rat) : List Rat := SunyaAxiom.Series.mul a b

/-- C(r, k), first n rows -/
def pascal (n : Nat) : List (List Rat) :=
  (List.range n).foldl (fun acc _ =>
    acc ++ [match acc.getLast? with | none => [1] | some r => polyAdd (0 :: r) r]) []

/-- BINOMIAL
      t[n] = sum_k C(n,k) f[k] -/
def binomialTransform (f : List Rat) : List Rat :=
  let P := pascal f.length
  (List.range f.length).map fun n =>
    ((List.range (n + 1)).map fun k => (P.getD n []).getD k 0 * f.getD k 0).sum

/-- BINOMIALi
      t[n] = sum_k (-1)^(n-k) C(n,k) f[k] -/
def binomialInverse (f : List Rat) : List Rat :=
  let P := pascal f.length
  (List.range f.length).map fun n =>
    ((List.range (n + 1)).map fun k =>
      (if (n - k) % 2 = 0 then 1 else -1) * (P.getD n []).getD k 0 * f.getD k 0).sum

/-- DIV_TWO_POW
      t[n] = f[n]/2^n -/
def divideByTwoPow (f : List Rat) : List Rat :=
  (List.range f.length).map fun n => f.getD n 0 / ((2 ^ n : Nat) : Rat)

/-- DIV_N_PLUS_ONE
      t[n] = f[n]/(n+1) -/
def divideByNPlusOne (f : List Rat) : List Rat :=
  (List.range f.length).map fun n => f.getD n 0 / ((n + 1 : Nat) : Rat)

/-- PARTIAL_PRODUCTS
      t[n] = f[0] f[1] ... f[n-1] -/
def partialProducts (f : List Rat) : List Rat := (f.scanl (fun a b => a * b) 1).take f.length

/-- triangle, row order
      row m starts, index m(m+1)/2 -/
def row0 (m : Nat) : Nat := m * (m + 1) / 2

/-- ANTIDIAGONAL_SUMS, line 2k + m = n: t[n] = sum_k T(n-k, k) -/
def antidiagonalSums (T : List Rat) (n : Nat) : List Rat :=
  (List.range n).map fun m => ((List.range (m / 2 + 1)).map fun k => T.getD (row0 (m - k) + k) 0).sum

/-- CENTRAL_DIAGONAL, line k = m: t[n] = T(2n, n) -/
def centralDiagonal (T : List Rat) (n : Nat) : List Rat :=
  (List.range n).map fun m => T.getD (row0 (2 * m) + m) 0

/-- J-fraction 1/(1 - al[0] x - be[0] x²/(1 - al[1] x - …)), first n terms: `0_0_Sunya.lean`'s steps, start 0 = J̇(1/0) -/
def jacobiMoments (al be : List Rat) (n : Nat) : List Rat := SunyaAxiom.Series.jacobiMoments al be n

/-- S-fraction 1/(1 - c[0] x/(1 - c[1] x/(1 - …))), first n terms
      contraction alpha_0 = c[0], alpha_k = c[2k-1] + c[2k], beta_k = c[2k-2] c[2k-1] -/
def sfractionMoments (c : List Rat) (n : Nat) : List Rat :=
  jacobiMoments
    ((List.range n).map fun k => if k = 0 then c.getD 0 0 else c.getD (2 * k - 1) 0 + c.getD (2 * k) 0)
    ((List.range n).map fun k => c.getD (2 * k) 0 * c.getD (2 * k + 1) 0) n

/-- det(z - J_i), i = 0..R, low-first: D_(i+1) = (z - alpha_i) D_i - beta_i D_(i-1): `0_0_Sunya.lean`'s steps' denominators -/
def charpolyRows (al be : List Rat) (R : Nat) : List (List Rat) := SunyaAxiom.Series.jrows al be R

/-- CHARPOLY
      triangle T, row i = lc(row i) det(z - J_i), i = 0..R -/
def charpolyRowsAre (al be T : List Rat) (R : Nat) : Bool :=
  let D := charpolyRows al be R
  (List.range (R + 1)).all fun i =>
    let row := (List.range (i + 1)).map fun j => T.getD (row0 i + j) 0
    row == (D.getD i []).map fun c => row.getD i 0 * c

/-- lambda_1 = 1, lambda_(i+1) = -1/(beta_i lambda_i) -/
def leadingScalars (be : List Rat) (n : Nat) : List Rat :=
  (List.range (n - 1)).foldl (fun acc i => acc ++ [-1 / (be.getD i 0 * acc.getD i 0)]) [1]

/-- POLE_AT_TWO, alpha = 1 => q_i(2) = lambda_i: t[m] = (-1)^m q_(m+1)(2) B_m(2)^2, B_m = q_m(2) B_(m-1) + B_(m-2) -/
def poleAtTwo (be : List Rat) (n : Nat) : List Rat :=
  let lam := leadingScalars be n
  ((List.range n).foldl
    (fun (st : Prod (List Rat) (Prod Rat Rat)) m =>
      let q := lam.getD m 0
      (st.1 ++ [(if m % 2 = 0 then 1 else -1) * q * st.2.1 * st.2.1], q * st.2.1 + st.2.2, st.2.1))
    ([], 1, 0)).1

namespace SeriesT

/-- sum, Q[t][z]
      coefficient pairs, `0_0_Sunya.lean`'s sum
      longer list's tail kept -/
def add : List (List Rat) → List (List Rat) → List (List Rat)
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => SunyaAxiom.Series.add a b :: add p q

/-- product, Q[t][z]
      each coefficient × q (`0_0_Sunya.lean`'s product), shifted, summed -/
def mul (p q : List (List Rat)) : List (List Rat) :=
  if q.isEmpty then [] else p.foldr (fun c acc => add (q.map (SunyaAxiom.Series.mul c)) ([] :: acc)) []

/-- difference, Q[t][z]
      coefficient pairs, `0_0_Sunya.lean`'s difference -/
def sub : List (List Rat) → List (List Rat) → List (List Rat)
  | p, [] => p
  | [], q => q.map fun c => c.map (- ·)
  | a :: p, b :: q => SunyaAxiom.Series.sub a b :: sub p q

/-- trailing zero coefficients dropped -/
def trim (p : List (List Rat)) : List (List Rat) := (p.reverse.dropWhile fun c => c.all (· == 0)).reverse

/-- long division's steps, u_0 ∈ Q, u_0 ≠ 0: coefficient = remainder's head / u_0
      next remainder: tail - coefficient × u's tail -/
def quotientGo (u0 : Rat) (ut : List (List Rat)) : Nat → List (List Rat) → List (List Rat)
  | 0, _ => []
  | k + 1, r => (r.headD []).map (· / u0) ::
      quotientGo u0 ut k (sub r.tail (ut.map (SunyaAxiom.Series.mul ((r.headD []).map (· / u0)))))

/-- power series quotient p/u, u_0 ∈ Q, u_0 ≠ 0
      u's length -/
def quotient (p u : List (List Rat)) : List (List Rat) := quotientGo ((u.headD []).headD 0) u.tail u.length p

scoped instance : Add (List (List Rat)) := ⟨add⟩
scoped instance : Mul (List (List Rat)) := ⟨mul⟩
scoped instance : Neg (List (List Rat)) := ⟨fun p => p.map fun c => c.map fun x => -x⟩
scoped instance : One (List (List Rat)) := ⟨[[1]]⟩
scoped instance : Zero (List (List Rat)) := ⟨[]⟩

/-- J-fraction's K-level pair, letters ∈ Q[t]: `0_0_Sunya.lean`'s steps S_0 ∘ … ∘ S_(K-1) (`Pair.step`), start 0 = J̇(1/0) -/
def jpair (al be : List (List Rat)) (K : Nat) : List (List Rat) × List (List Rat) :=
  (List.range K).foldr
    (fun i v => SunyaAxiom.Pair.step ([[], [1]] : List (List Rat)) [al.getD i []]
      [if i = 0 then [1] else be.getD (i - 1) []] v)
    (SunyaAxiom.Pair.crease SunyaAxiom.Pair.given)

/-- pair (A, B), polynomials, z -> terms ∈ Q[t]: A(z)/B(z) = sum t_n z^(-n-1), m terms -/
def read (c : List (List Rat) × List (List Rat)) (m : Nat) : List (List Rat) :=
  (quotient ((trim c.1 ++ List.replicate ((trim c.2).length - 1 - (trim c.1).length) []).reverse)
    ((trim c.2).reverse ++ List.replicate m [])).take m

end SeriesT

/-- J-fraction's first n terms, coefficients ∈ Q[t], low-first: `0_0_Sunya.lean`'s steps, level (n + 1)/2's pair (`SeriesT.jpair`), read -/
def jacobiMomentsPoly (al be : List (List Rat)) (n : Nat) : List (List Rat) :=
  SeriesT.read (SeriesT.jpair al be ((n + 1) / 2)) n

/-- ALTERNATE_BETA
      alpha = 0, betas be, every other one · t: row i = moment m_(2i+2)'s coefficients t^1 … t^(i+1), i < R -/
def alternateBetaRows (be : List Rat) (R : Nat) : List Rat :=
  let m := jacobiMomentsPoly []
    ((List.range R).map fun k => if k % 2 = 0 then [0, be.getD k 0] else [be.getD k 0]) (2 * R + 2)
  (List.range R).foldl (fun acc i =>
    acc ++ (List.range (i + 1)).map fun j => (m.getD (2 * i + 2) []).getD (j + 1) 0) []

/-- ROW_SUMS
      t[i] = triangle T's row i sum, i < R -/
def rowSums (T : List Rat) (R : Nat) : List Rat :=
  (List.range R).map fun i => ((List.range (i + 1)).map fun j => T.getD (row0 i + j) 0).sum

/-- DRESSED_LOOPS
      row i = coefficients t^1 … t^(i+1), Σ_k C(i+1+k, 2k) (t − 1)^(i+1−k) c_k, i < R -/
def dressedLoops (P c : List Rat) (R : Nat) : List Rat :=
  (List.range R).foldl (fun acc i =>
    acc ++ (List.range (i + 1)).map fun j =>
      ((List.range (i + 2)).map fun k =>
        if j + 1 + k <= i + 1 then
          P.getD (row0 (i + 1 + k) + 2 * k) 0 * P.getD (row0 (i + 1 - k) + (j + 1)) 0 *
            (-1) ^ (i + 1 - k - (j + 1)) * c.getD k 0
        else 0).sum) []

/-- [0; q_1, ..., q_i]
      A_i, B_i: Axiom Ś's word, polynomial quotients, given 1/0 (`0_0_Sunya.lean`, `Pair.word`): empty tail = given
      each quotient: crease, shift -/
def convergents (qs : List (List Rat)) : Prod (List Rat) (List Rat) := SunyaAxiom.Series.cf qs


/-- J̇, series
      u = pair (u, 1)
      Axiom Ś's crease = exchange (`0_0_Sunya.lean`, `Pair.crease`)
      value 1/u -/
def crease (u : List Rat) : List Rat := SunyaAxiom.Series.crease u

/-- Euclid's division, F = Σ s_n z^(-n-1) = [0; q_1, q_2, …]: steps (quotient, remainder kept)
      J̇: w = 1/z
      shift: quotient, degree e + 1
      stop: first undecided quotient -/
def division (s : List Rat) : List (Prod (List Rat) (List Rat)) :=
  ((List.range s.length).foldl
    (fun (st : Prod (List (Prod (List Rat) (List Rat))) (Prod (List Rat) Bool)) _ =>
    if st.2.2 then st else
    match st.2.1.findIdx? (fun x => x != 0) with
    | none => (st.1, st.2.1, true)
    | some e =>
      let u := st.2.1.drop e
      if u.length < e + 2 then (st.1, st.2.1, true) else
      let v := crease u
      (st.1 ++ [((List.range (e + 2)).map fun m => v.getD (e + 1 - m) 0, v.drop (e + 2))],
        v.drop (e + 2), false))
    ([], s, false)).1

/-- [0; q_1, q_2, ...]
      `division` quotients -/
def continuedFractionOf (s : List Rat) : List (List Rat) := (division s).map Prod.fst

/-- Euclid's algorithm, terms s
      quotients = qs -/
def cfQuotientsAre (s : List Rat) (qs : List (List Rat)) : Bool := continuedFractionOf s == qs

/-- Euclid's algorithm, terms s
      first quotients = qs -/
def cfLeadingQuotients (s : List Rat) (qs : List (List Rat)) : Bool :=
  (continuedFractionOf s).take qs.length == qs

/-- J-fraction coefficients, terms-decided
      Σ m_n z^(-n-1) = m_0/(z − alpha_0 − beta_1 G)
      each depth reads two more terms
      stop: missing term | beta = 0 -/
def jacobiCoefficients (m : List Rat) : Prod (List Rat) (List Rat) :=
  let r := (List.range m.length).foldl
    (fun (st : Prod (List Rat) (Prod (List Rat) (Prod (List Rat) Bool))) _ =>
    if st.2.2.2 || st.2.2.1.length < 2 then (st.1, st.2.1, st.2.2.1, true) else
    let g := st.2.2.1
    let v := crease g
    let al := st.1 ++ [-(v.getD 1 0) / v.headD 0]
    if g.length < 3 || v.getD 2 0 == 0 then (al, st.2.1, g, true) else
    (al, st.2.1 ++ [-(v.getD 2 0) / v.headD 0], (v.drop 2).map (fun x => x / v.getD 2 0), false))
    ([], [], m, false)
  (r.1, r.2.1)

/-- alphas terms decide, alpha_0 first -/
def jacobiAlphas (m : List Rat) : List Rat := (jacobiCoefficients m).1

/-- betas terms decide, beta_1 first -/
def jacobiBetas (m : List Rat) : List Rat := (jacobiCoefficients m).2

/-- relation b_i a_i a_(i+1) == s_i, i < n (0-indexed) -/
def betaRelation (b a s : List Rat) (n : Nat) : Bool :=
  (List.range n).all fun i => b.getD i 0 * (a.getD i 0 * a.getD (i + 1) 0) == s.getD i 0

/-- INWARD
      1/(1 - x^2 B(x)), B's terms
      same length -/
def inwardFold (b : List Rat) : List Rat := crease ((1 :: 0 :: b.map (fun c => -c)).take b.length)

/-! ### 2. Objects: root = Axiom Ś's unit
      letters: closed forms
      chain, builder's block: object = step's fold, parents, published terms `X_published`
      triangles: published, rows checked
      quotient lists -/

/-- Axiom Ś's unit
      word [0; z], given 1/0, read: 40 terms (`0_0_Sunya.lean`) -/
def axiomUnit : List Rat := SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[0, 1]]) 40

/-- ॐ
      root = Axiom Ś's unit
      published terms: `A000007_published` -/
def A000007 : List Rat := axiomUnit

/-- letters 0, 40 -/
def zeros : List Rat := List.replicate 40 0

/-- nu's S-fraction coefficients
      c_0 = 1, c_(2m-1) = m/(2m + 1), c_(2m) = (m + 1)/(2m + 1)
      contracted, alpha_k = 1, beta_l = c_(2l-2) c_(2l-1) = l^2/(4l^2 - 1) -/
def c_nu : List Rat := (List.range 40).map fun k => if k % 2 = 0 then
    ((k / 2 + 1 : ℕ) : ℚ) / ((k + 1 : ℕ) : ℚ) else (((k + 1) / 2 : ℕ) : ℚ) / ((k + 2 : ℕ) : ℚ)

/-- beta_l = l^2/(4l^2 - 1), l = 1 .. 40: nu0's J-fraction betas (alphas 0)
      monic Legendre polynomials' recurrence, P_(l+1) = z P_l - beta_l P_(l-1) -/
def beta_nu0 : List Rat := (List.range 40).map fun l =>
    (((l + 1) ^ 2 : ℕ) : ℚ) / ((4 * (l + 1) ^ 2 - 1 : ℕ) : ℚ)

/-- beta_nu0 again
      nu's J-fraction: alpha = 1, same betas
      nu0's: alpha = 0, same betas
      measure moved -1: every alpha lowered 1, every beta kept -/
def beta_nu : List Rat := beta_nu0

/-- G1's J-fraction betas (alphas 1)
      1/2, 1/4, 1/4, … -/
def beta_G1 : List Rat := (List.range 40).map fun i => if i = 0 then (1 / 2 : ℚ) else 1 / 4

/-- G3's J-fraction betas (alphas 1)
      1/4 -/
def beta_G3 : List Rat := (List.range 40).map fun _ => (1 / 4 : ℚ)

/-! ### 2b. Chain, builder's block: object = step's fold, parents
      published terms `X_published`
      comparison: `4_0_EveryLength.lean` -/

/-- ॐ
      root's published terms, 40 -/
def A000007_published : List Rat := [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- ॐ.1,0|2,3,5, fold
      binomial rows: first row = unit's first term
      row = previous row + previous row shifted
      40 rows -/
def A007318 : List Rat := (List.iterate (fun r => polyAdd (0 :: r) r) (A000007.take 1) 40).flatten
/-- A007318
      published terms, 820 -/
def A007318_published : List Rat := [1, 1, 1, 1, 2, 1, 1, 3, 3, 1, 1, 4, 6, 4, 1, 1, 5, 10, 10, 5,
    1, 1, 6, 15, 20, 15, 6, 1, 1, 7, 21, 35, 35, 21, 7, 1, 1, 8, 28, 56, 70, 56, 28, 8, 1, 1, 9, 36,
    84, 126, 126, 84, 36, 9, 1, 1, 10, 45, 120, 210, 252, 210, 120, 45, 10, 1, 1, 11, 55, 165, 330,
    462, 462, 330, 165, 55, 11, 1, 1, 12, 66, 220, 495, 792, 924, 792, 495, 220, 66, 12, 1, 1, 13,
    78, 286, 715, 1287, 1716, 1716, 1287, 715, 286, 78, 13, 1, 1, 14, 91, 364, 1001, 2002, 3003,
    3432, 3003, 2002, 1001, 364, 91, 14, 1, 1, 15, 105, 455, 1365, 3003, 5005, 6435, 6435, 5005,
    3003, 1365, 455, 105, 15, 1, 1, 16, 120, 560, 1820, 4368, 8008, 11440, 12870, 11440, 8008, 4368,
    1820, 560, 120, 16, 1, 1, 17, 136, 680, 2380, 6188, 12376, 19448, 24310, 24310, 19448, 12376,
    6188, 2380, 680, 136, 17, 1, 1, 18, 153, 816, 3060, 8568, 18564, 31824, 43758, 48620, 43758,
    31824, 18564, 8568, 3060, 816, 153, 18, 1, 1, 19, 171, 969, 3876, 11628, 27132, 50388, 75582,
    92378, 92378, 75582, 50388, 27132, 11628, 3876, 969, 171, 19, 1, 1, 20, 190, 1140, 4845, 15504,
    38760, 77520, 125970, 167960, 184756, 167960, 125970, 77520, 38760, 15504, 4845, 1140, 190, 20,
    1, 1, 21, 210, 1330, 5985, 20349, 54264, 116280, 203490, 293930, 352716, 352716, 293930, 203490,
    116280, 54264, 20349, 5985, 1330, 210, 21, 1, 1, 22, 231, 1540, 7315, 26334, 74613, 170544,
    319770, 497420, 646646, 705432, 646646, 497420, 319770, 170544, 74613, 26334, 7315, 1540, 231,
    22, 1, 1, 23, 253, 1771, 8855, 33649, 100947, 245157, 490314, 817190, 1144066, 1352078, 1352078,
    1144066, 817190, 490314, 245157, 100947, 33649, 8855, 1771, 253, 23, 1, 1, 24, 276, 2024, 10626,
    42504, 134596, 346104, 735471, 1307504, 1961256, 2496144, 2704156, 2496144, 1961256, 1307504,
    735471, 346104, 134596, 42504, 10626, 2024, 276, 24, 1, 1, 25, 300, 2300, 12650, 53130, 177100,
    480700, 1081575, 2042975, 3268760, 4457400, 5200300, 5200300, 4457400, 3268760, 2042975,
    1081575, 480700, 177100, 53130, 12650, 2300, 300, 25, 1, 1, 26, 325, 2600, 14950, 65780, 230230,
    657800, 1562275, 3124550, 5311735, 7726160, 9657700, 10400600, 9657700, 7726160, 5311735,
    3124550, 1562275, 657800, 230230, 65780, 14950, 2600, 325, 26, 1, 1, 27, 351, 2925, 17550,
    80730, 296010, 888030, 2220075, 4686825, 8436285, 13037895, 17383860, 20058300, 20058300,
    17383860, 13037895, 8436285, 4686825, 2220075, 888030, 296010, 80730, 17550, 2925, 351, 27, 1,
    1, 28, 378, 3276, 20475, 98280, 376740, 1184040, 3108105, 6906900, 13123110, 21474180, 30421755,
    37442160, 40116600, 37442160, 30421755, 21474180, 13123110, 6906900, 3108105, 1184040, 376740,
    98280, 20475, 3276, 378, 28, 1, 1, 29, 406, 3654, 23751, 118755, 475020, 1560780, 4292145,
    10015005, 20030010, 34597290, 51895935, 67863915, 77558760, 77558760, 67863915, 51895935,
    34597290, 20030010, 10015005, 4292145, 1560780, 475020, 118755, 23751, 3654, 406, 29, 1, 1, 30,
    435, 4060, 27405, 142506, 593775, 2035800, 5852925, 14307150, 30045015, 54627300, 86493225,
    119759850, 145422675, 155117520, 145422675, 119759850, 86493225, 54627300, 30045015, 14307150,
    5852925, 2035800, 593775, 142506, 27405, 4060, 435, 30, 1, 1, 31, 465, 4495, 31465, 169911,
    736281, 2629575, 7888725, 20160075, 44352165, 84672315, 141120525, 206253075, 265182525,
    300540195, 300540195, 265182525, 206253075, 141120525, 84672315, 44352165, 20160075, 7888725,
    2629575, 736281, 169911, 31465, 4495, 465, 31, 1, 1, 32, 496, 4960, 35960, 201376, 906192,
    3365856, 10518300, 28048800, 64512240, 129024480, 225792840, 347373600, 471435600, 565722720,
    601080390, 565722720, 471435600, 347373600, 225792840, 129024480, 64512240, 28048800, 10518300,
    3365856, 906192, 201376, 35960, 4960, 496, 32, 1, 1, 33, 528, 5456, 40920, 237336, 1107568,
    4272048, 13884156, 38567100, 92561040, 193536720, 354817320, 573166440, 818809200, 1037158320,
    1166803110, 1166803110, 1037158320, 818809200, 573166440, 354817320, 193536720, 92561040,
    38567100, 13884156, 4272048, 1107568, 237336, 40920, 5456, 528, 33, 1, 1, 34, 561, 5984, 46376,
    278256, 1344904, 5379616, 18156204, 52451256, 131128140, 286097760, 548354040, 927983760,
    1391975640, 1855967520, 2203961430, 2333606220, 2203961430, 1855967520, 1391975640, 927983760,
    548354040, 286097760, 131128140, 52451256, 18156204, 5379616, 1344904, 278256, 46376, 5984, 561,
    34, 1, 1, 35, 595, 6545, 52360, 324632, 1623160, 6724520, 23535820, 70607460, 183579396,
    417225900, 834451800, 1476337800, 2319959400, 3247943160, 4059928950, 4537567650, 4537567650,
    4059928950, 3247943160, 2319959400, 1476337800, 834451800, 417225900, 183579396, 70607460,
    23535820, 6724520, 1623160, 324632, 52360, 6545, 595, 35, 1, 1, 36, 630, 7140, 58905, 376992,
    1947792, 8347680, 30260340, 94143280, 254186856, 600805296, 1251677700, 2310789600, 3796297200,
    5567902560, 7307872110, 8597496600, 9075135300, 8597496600, 7307872110, 5567902560, 3796297200,
    2310789600, 1251677700, 600805296, 254186856, 94143280, 30260340, 8347680, 1947792, 376992,
    58905, 7140, 630, 36, 1, 1, 37, 666, 7770, 66045, 435897, 2324784, 10295472, 38608020,
    124403620, 348330136, 854992152, 1852482996, 3562467300, 6107086800, 9364199760, 12875774670,
    15905368710, 17672631900, 17672631900, 15905368710, 12875774670, 9364199760, 6107086800,
    3562467300, 1852482996, 854992152, 348330136, 124403620, 38608020, 10295472, 2324784, 435897,
    66045, 7770, 666, 37, 1, 1, 38, 703, 8436, 73815, 501942, 2760681, 12620256, 48903492,
    163011640, 472733756, 1203322288, 2707475148, 5414950296, 9669554100, 15471286560, 22239974430,
    28781143380, 33578000610, 35345263800, 33578000610, 28781143380, 22239974430, 15471286560,
    9669554100, 5414950296, 2707475148, 1203322288, 472733756, 163011640, 48903492, 12620256,
    2760681, 501942, 73815, 8436, 703, 38, 1, 1, 39, 741, 9139, 82251, 575757, 3262623, 15380937,
    61523748, 211915132, 635745396, 1676056044, 3910797436, 8122425444, 15084504396, 25140840660,
    37711260990, 51021117810, 62359143990, 68923264410, 68923264410, 62359143990, 51021117810,
    37711260990, 25140840660, 15084504396, 8122425444, 3910797436, 1676056044, 635745396, 211915132,
    61523748, 15380937, 3262623, 575757, 82251, 9139, 741, 39, 1]

/-- ॐ.(0,1), fold
      fixed point, inward fold: 21 = 40/2 + 1 iterations, unit start
      each iteration fixes two terms -/
def A126120 : List Rat := Nat.iterate inwardFold 21 A000007
/-- A126120
      published terms, 40 -/
def A126120_published : List Rat := [1, 0, 1, 0, 2, 0, 5, 0, 14, 0, 42, 0, 132, 0, 429, 0, 1430, 0,
    4862, 0, 16796, 0, 58786, 0, 208012, 0, 742900, 0, 2674440, 0, 9694845, 0, 35357670, 0,
    129644790, 0, 477638700, 0, 1767263190, 0]

/-- ॐ.0,1,0, fold
      inward: 1/(1 - x^2 B), B = unit -/
def unit_in : List Rat := inwardFold A000007
/-- unit_in
      published terms, 40 -/
def unit_in_published : List Rat := [1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1,
    0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0, 1, 0]

/-- Step 01
      A000007 -/
def A000012 : List Rat := binomialTransform A000007
/-- letters ones = A000012 -/
def ones : List Rat := A000012
/-- letters c_a = A000012 -/
def c_a : List Rat := A000012
/-- A000012
      published terms, 40 -/
def A000012_published : List Rat := [1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1,
    1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1]

/-- ॐ.0,1,0.1,0|2,4,5, fold
      prod_k (1 - x^k)^(-b(k - 1)), b = unit's inward fold -/
def A000009 : List Rat :=
  eulerTransform ((List.range 40).map fun n => ((n + 1 : Nat) : Rat) * unit_in.getD n 0)
/-- A000009
      published terms, 40 -/
def A000009_published : List Rat := [1, 1, 1, 2, 2, 3, 4, 5, 6, 8, 10, 12, 15, 18, 22, 27, 32, 38,
    46, 54, 64, 76, 89, 104, 122, 142, 165, 192, 222, 256, 296, 340, 390, 448, 512, 585, 668, 760,
    864, 982]

/-- Step 02
      A000012 -/
def A000027 : List Rat := partialSums A000012
/-- letters c_t = A000027 -/
def c_t : List Rat := A000027
/-- A000027
      published terms, 40 -/
def A000027_published : List Rat := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18,
    19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40]

/-- Step 09
      A000012 -/
def A008619 : List Rat := timesEulerFactors [2] A000012
/-- letters c_tt = A008619 -/
def c_tt : List Rat := A008619
/-- A008619
      published terms, 40 -/
def A008619_published : List Rat := [1, 1, 2, 2, 3, 3, 4, 4, 5, 5, 6, 6, 7, 7, 8, 8, 9, 9, 10, 10,
    11, 11, 12, 12, 13, 13, 14, 14, 15, 15, 16, 16, 17, 17, 18, 18, 19, 19, 20, 20]

/-- Step 16
      A000012 -/
def A000079 : List Rat := binomialTransform A000012
/-- A000079
      published terms, 40 -/
def A000079_published : List Rat := [1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192,
    16384, 32768, 65536, 131072, 262144, 524288, 1048576, 2097152, 4194304, 8388608, 16777216,
    33554432, 67108864, 134217728, 268435456, 536870912, 1073741824, 2147483648, 4294967296,
    8589934592, 17179869184, 34359738368, 68719476736, 137438953472, 274877906944, 549755813888]

/-- Step 17
      A007318 -/
def A000045_1 : List Rat := antidiagonalSums A007318 40
/-- A000045_1
      published terms, 40 -/
def A000045_1_published : List Rat := [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 610,
    987, 1597, 2584, 4181, 6765, 10946, 17711, 28657, 46368, 75025, 121393, 196418, 317811, 514229,
    832040, 1346269, 2178309, 3524578, 5702887, 9227465, 14930352, 24157817, 39088169, 63245986,
    102334155]

/-- Step 24
      A000012 -/
def A000108 : List Rat := sfractionMoments A000012 40
/-- A000108
      published terms, 40 -/
def A000108_published : List Rat := [1, 1, 2, 5, 14, 42, 132, 429, 1430, 4862, 16796, 58786, 208012,
    742900, 2674440, 9694845, 35357670, 129644790, 477638700, 1767263190, 6564120420, 24466267020,
    91482563640, 343059613650, 1289904147324, 4861946401452, 18367353072152, 69533550916004,
    263747951750360, 1002242216651368, 3814986502092304, 14544636039226909, 55534064877048198,
    212336130412243110, 812944042149730764, 3116285494907301262, 11959798385860453492,
    45950804324621742364, 176733862787006701400, 680425371729975800390]

/-- Step 34
      A126120 -/
def omegaS : List Rat := divideByTwoPow A126120
/-- omegaS
      published terms, 40 -/
def omegaS_published : List Rat := [1, 0, 1/4, 0, 1/8, 0, 5/64, 0, 7/128, 0, 21/512, 0, 33/1024, 0,
    429/16384, 0, 715/32768, 0, 2431/131072, 0, 4199/262144, 0, 29393/2097152, 0, 52003/4194304, 0,
    185725/16777216, 0, 334305/33554432, 0, 9694845/1073741824, 0, 17678835/2147483648, 0,
    64822395/8589934592, 0, 119409675/17179869184, 0, 883631595/137438953472, 0]

/-- Step 35
      A000012 -/
def A040000 : List Rat := adjacentSums A000012
/-- A040000
      published terms, 40 -/
def A040000_published : List Rat := [1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2,
    2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2]

/-- Step 40
      beta_G1 -/
def G1 : List Rat := jacobiMoments A000012 beta_G1 40
/-- G1
      published terms, 40 -/
def G1_published : List Rat := [1, 1, 3/2, 5/2, 35/8, 63/8, 231/16, 429/16, 6435/128, 12155/128,
    46189/256, 88179/256, 676039/1024, 1300075/1024, 5014575/2048, 9694845/2048, 300540195/32768,
    583401555/32768, 2268783825/65536, 4418157975/65536, 34461632205/262144, 67282234305/262144,
    263012370465/524288, 514589420475/524288, 8061900920775/4194304, 15801325804719/4194304,
    61989816618513/8388608, 121683714103007/8388608, 956086325095055/33554432,
    1879204156221315/33554432, 7391536347803839/67108864, 14544636039226909/67108864,
    916312070471295267/2147483648, 1804857108504066435/2147483648, 7113260368810144185/4294967296,
    14023284727082855679/4294967296, 110628135069209194801/17179869184,
    218266320541953276229/17179869184, 861577581086657669325/34359738368,
    1701063429324939500975/34359738368]

/-- Step 42
      beta_G3 -/
def G3 : List Rat := jacobiMoments A000012 beta_G3 40
/-- G3
      published terms, 40 -/
def G3_published : List Rat := [1, 1, 5/4, 7/4, 21/8, 33/8, 429/64, 715/64, 2431/128, 4199/128,
    29393/512, 52003/512, 185725/1024, 334305/1024, 9694845/16384, 17678835/16384, 64822395/32768,
    119409675/32768, 883631595/131072, 1641030105/131072, 6116566755/262144, 11435320455/262144,
    171529806825/2097152, 322476036831/2097152, 1215486600363/4194304, 2295919134019/4194304,
    17383387729001/16777216, 32968493968795/16777216, 125280277081421/33554432,
    238436656380769/33554432, 14544636039226909/1073741824, 27767032438524099/1073741824,
    106168065206121555/2147483648, 203236010537432691/2147483648, 1558142747453650631/8589934592,
    2989949596465113373/8589934592, 11487701081155435591/17179869184,
    22091732848375837675/17179869184, 340212685864987900195/137438953472,
    655531760569123027205/137438953472]

/-- Step 43
      A126120 -/
def A001263 : List Rat := alternateBetaRows A000012 19
/-- A001263
      published terms, 190 -/
def A001263_published : List Rat := [1, 1, 1, 1, 3, 1, 1, 6, 6, 1, 1, 10, 20, 10, 1, 1, 15, 50, 50,
    15, 1, 1, 21, 105, 175, 105, 21, 1, 1, 28, 196, 490, 490, 196, 28, 1, 1, 36, 336, 1176, 1764,
    1176, 336, 36, 1, 1, 45, 540, 2520, 5292, 5292, 2520, 540, 45, 1, 1, 55, 825, 4950, 13860,
    19404, 13860, 4950, 825, 55, 1, 1, 66, 1210, 9075, 32670, 60984, 60984, 32670, 9075, 1210, 66,
    1, 1, 78, 1716, 15730, 70785, 169884, 226512, 169884, 70785, 15730, 1716, 78, 1, 1, 91, 2366,
    26026, 143143, 429429, 736164, 736164, 429429, 143143, 26026, 2366, 91, 1, 1, 105, 3185, 41405,
    273273, 1002001, 2147145, 2760615, 2147145, 1002001, 273273, 41405, 3185, 105, 1, 1, 120, 4200,
    63700, 496860, 2186184, 5725720, 9202050, 9202050, 5725720, 2186184, 496860, 63700, 4200, 120,
    1, 1, 136, 5440, 95200, 866320, 4504864, 14158144, 27810640, 34763300, 27810640, 14158144,
    4504864, 866320, 95200, 5440, 136, 1, 1, 153, 6936, 138720, 1456560, 8836464, 32821152,
    77364144, 118195220, 118195220, 77364144, 32821152, 8836464, 1456560, 138720, 6936, 153, 1, 1,
    171, 8721, 197676, 2372112, 16604784, 71954064, 200443464, 367479684, 449141836, 367479684,
    200443464, 71954064, 16604784, 2372112, 197676, 8721, 171, 1]

/-- Step 03
      A000027 -/
def A000041 : List Rat := eulerTransform A000027
/-- A000041
      published terms, 40 -/
def A000041_published : List Rat := [1, 1, 2, 3, 5, 7, 11, 15, 22, 30, 42, 56, 77, 101, 135, 176,
    231, 297, 385, 490, 627, 792, 1002, 1255, 1575, 1958, 2436, 3010, 3718, 4565, 5604, 6842, 8349,
    10143, 12310, 14883, 17977, 21637, 26015, 31185]

/-- Step 06
      A000027 -/
def A000217_1 : List Rat := partialSums A000027
/-- A000217_1
      published terms, 40 -/
def A000217_1_published : List Rat := [1, 3, 6, 10, 15, 21, 28, 36, 45, 55, 66, 78, 91, 105, 120,
    136, 153, 171, 190, 210, 231, 253, 276, 300, 325, 351, 378, 406, 435, 465, 496, 528, 561, 595,
    630, 666, 703, 741, 780, 820]

/-- Step 10
      A008619 -/
def A001399 : List Rat := timesEulerFactors [3] A008619
/-- A001399
      published terms, 40 -/
def A001399_published : List Rat := [1, 1, 2, 3, 4, 5, 7, 8, 10, 12, 14, 16, 19, 21, 24, 27, 30, 33,
    37, 40, 44, 48, 52, 56, 61, 65, 70, 75, 80, 85, 91, 96, 102, 108, 114, 120, 127, 133, 140, 147]

/-- Step 20
      A000027 -/
def A000142 : List Rat := partialProducts A000027
/-- A000142
      published terms, 40 -/
def A000142_published : List Rat := [1, 1, 2, 6, 24, 120, 720, 5040, 40320, 362880, 3628800,
    39916800, 479001600, 6227020800, 87178291200, 1307674368000, 20922789888000, 355687428096000,
    6402373705728000, 121645100408832000, 2432902008176640000, 51090942171709440000,
    1124000727777607680000, 25852016738884976640000, 620448401733239439360000,
    15511210043330985984000000, 403291461126605635584000000, 10888869450418352160768000000,
    304888344611713860501504000000, 8841761993739701954543616000000,
    265252859812191058636308480000000, 8222838654177922817725562880000000,
    263130836933693530167218012160000000, 8683317618811886495518194401280000000,
    295232799039604140847618609643520000000, 10333147966386144929666651337523200000000,
    371993326789901217467999448150835200000000, 13763753091226345046315979581580902400000000,
    523022617466601111760007224100074291200000000, 20397882081197443358640281739902897356800000000]

/-- Step 28
      A000079
      nu_n = 2^n/(n + 1) = (1/2) integral_0^2 t^n dt: moments, density 1/2, [0, 2]
      unit mass, point 2 (A000079), spread evenly, [0, 2] -/
def nu : List Rat := divideByNPlusOne A000079
/-- nu
      published terms, 40 -/
def nu_published : List Rat := [1, 1, 4/3, 2, 16/5, 16/3, 64/7, 16, 256/9, 256/5, 1024/11, 512/3,
    4096/13, 4096/7, 16384/15, 2048, 65536/17, 65536/9, 262144/19, 131072/5, 1048576/21, 1048576/11,
    4194304/23, 1048576/3, 16777216/25, 16777216/13, 67108864/27, 33554432/7, 268435456/29,
    268435456/15, 1073741824/31, 67108864, 4294967296/33, 4294967296/17, 17179869184/35,
    8589934592/9, 68719476736/37, 68719476736/19, 274877906944/39, 68719476736/5]

/-- Step 36
      A040000 -/
def A005408 : List Rat := partialSums A040000
/-- A005408
      published terms, 40 -/
def A005408_published : List Rat := [1, 3, 5, 7, 9, 11, 13, 15, 17, 19, 21, 23, 25, 27, 29, 31, 33,
    35, 37, 39, 41, 43, 45, 47, 49, 51, 53, 55, 57, 59, 61, 63, 65, 67, 69, 71, 73, 75, 77, 79]

/-- Step 07
      A000217_1 -/
def A000292_1 : List Rat := partialSums A000217_1
/-- A000292_1
      published terms, 40 -/
def A000292_1_published : List Rat := [1, 4, 10, 20, 35, 56, 84, 120, 165, 220, 286, 364, 455, 560,
    680, 816, 969, 1140, 1330, 1540, 1771, 2024, 2300, 2600, 2925, 3276, 3654, 4060, 4495, 4960,
    5456, 5984, 6545, 7140, 7770, 8436, 9139, 9880, 10660, 11480]

/-- Step 11
      A001399 -/
def A008638 : List Rat := timesEulerFactors [4, 5, 6, 7, 8, 9] A001399
/-- A008638
      published terms, 40 -/
def A008638_published : List Rat := [1, 1, 2, 3, 5, 7, 11, 15, 22, 30, 41, 54, 73, 94, 123, 157,
    201, 252, 318, 393, 488, 598, 732, 887, 1076, 1291, 1549, 1845, 2194, 2592, 3060, 3589, 4206,
    4904, 5708, 6615, 7657, 8824, 10156, 11648]

/-- Step 22
      A005408 -/
def A001147 : List Rat := partialProducts A005408
/-- A001147
      published terms, 40 -/
def A001147_published : List Rat := [1, 1, 3, 15, 105, 945, 10395, 135135, 2027025, 34459425,
    654729075, 13749310575, 316234143225, 7905853580625, 213458046676875, 6190283353629375,
    191898783962510625, 6332659870762850625, 221643095476699771875, 8200794532637891559375,
    319830986772877770815625, 13113070457687988603440625, 563862029680583509947946875,
    25373791335626257947657609375, 1192568192774434123539907640625,
    58435841445947272053455474390625, 2980227913743310874726229193921875,
    157952079428395476360490147277859375, 8687364368561751199826958100282265625,
    495179769008019818390136611716089140625, 29215606371473169285018060091249259296875,
    1782151988659863326386101665566204817109375, 112275575285571389562324404930670903477890625,
    7297912393562140321551086320493608726062890625,
    488960130368663401543922783473071784646213671875,
    33738248995437774706530672059641953140588743359375,
    2395415678676082004163677716234578672981800778515625,
    174865344543353986303948473285124243127671456831640625,
    13114900840751548972796135496384318234575359262373046875,
    1009847364737869270905302433221592504062302663202724609375]

/-- Step 30
      nu
      nu0 = B⁻¹ nu, nu0_n = (1 + (−1)^n)/(2(n + 1)) = (1/2) ∫_(−1)^1 x^n dx: uniform measure [−1, 1] -/
def nu0 : List Rat := binomialInverse nu
/-- nu0
      published terms, 40 -/
def nu0_published : List Rat := [1, 0, 1/3, 0, 1/5, 0, 1/7, 0, 1/9, 0, 1/11, 0, 1/13, 0, 1/15, 0,
    1/17, 0, 1/19, 0, 1/21, 0, 1/23, 0, 1/25, 0, 1/27, 0, 1/29, 0, 1/31, 0, 1/33, 0, 1/35, 0, 1/37,
    0, 1/39, 0]

/-- Step 37
      A005408 -/
def A000290_1 : List Rat := partialSums A005408
/-- A000290_1
      published terms, 40 -/
def A000290_1_published : List Rat := [1, 4, 9, 16, 25, 36, 49, 64, 81, 100, 121, 144, 169, 196,
    225, 256, 289, 324, 361, 400, 441, 484, 529, 576, 625, 676, 729, 784, 841, 900, 961, 1024, 1089,
    1156, 1225, 1296, 1369, 1444, 1521, 1600]

/-- Step 08
      A000292_1 -/
def A000332_4 : List Rat := partialSums A000292_1
/-- A000332_4
      published terms, 40 -/
def A000332_4_published : List Rat := [1, 5, 15, 35, 70, 126, 210, 330, 495, 715, 1001, 1365, 1820,
    2380, 3060, 3876, 4845, 5985, 7315, 8855, 10626, 12650, 14950, 17550, 20475, 23751, 27405,
    31465, 35960, 40920, 46376, 52360, 58905, 66045, 73815, 82251, 91390, 101270, 111930, 123410]

/-- Step 38
      A000290_1 -/
def A000330_1 : List Rat := partialSums A000290_1
/-- A000330_1
      published terms, 40 -/
def A000330_1_published : List Rat := [1, 5, 14, 30, 55, 91, 140, 204, 285, 385, 506, 650, 819,
    1015, 1240, 1496, 1785, 2109, 2470, 2870, 3311, 3795, 4324, 4900, 5525, 6201, 6930, 7714, 8555,
    9455, 10416, 11440, 12529, 13685, 14910, 16206, 17575, 19019, 20540, 22140]

/-- A000203
      published terms, 40
      unit's chain prefix: `fromUnit_A000203` (step 04, `4_0_EveryLength.lean`) -/
def A000203 : List Rat := [1, 3, 4, 7, 6, 12, 8, 15, 13, 18, 12, 28, 14, 24, 24, 31, 18, 39, 20, 42,
    32, 36, 24, 60, 31, 42, 40, 56, 30, 72, 32, 63, 48, 54, 48, 91, 38, 60, 56, 90]
/-- Step 04
      A000041
      chain's own terms, prefix -/
def fromUnit_A000203 : List Rat := logDerivative A000041

/-- A000593
      published terms, 40
      unit's chain prefix: `fromUnit_A000593` (step 14, `4_0_EveryLength.lean`) -/
def A000593 : List Rat := [1, 1, 4, 1, 6, 4, 8, 1, 13, 6, 12, 4, 14, 8, 24, 1, 18, 13, 20, 6, 32,
    12, 24, 4, 31, 14, 40, 8, 30, 24, 32, 1, 48, 18, 48, 13, 38, 20, 56, 6]
/-- Step 14
      A000009
      chain's own terms, prefix -/
def fromUnit_A000593 : List Rat := logDerivative A000009

/-- oddM
      published terms, 40
      unit's chain prefix: `fromUnit_oddM` (step 15, `4_0_EveryLength.lean`) -/
def oddM : List Rat := [1, 0, 3, 0, 5, 0, 7, 0, 9, 0, 11, 0, 13, 0, 15, 0, 17, 0, 19, 0, 21, 0, 23,
    0, 25, 0, 27, 0, 29, 0, 31, 0, 33, 0, 35, 0, 37, 0, 39, 0]
/-- Step 15
      A000593
      chain's own terms, prefix -/
def fromUnit_oddM : List Rat := moebiusInversion fromUnit_A000593

/-- A000984
      published terms, 40
      unit's chain prefix: `fromUnit_A000984` (step 18, `4_0_EveryLength.lean`) -/
def A000984 : List Rat := [1, 2, 6, 20, 70, 252, 924, 3432, 12870, 48620, 184756, 705432, 2704156,
    10400600, 40116600, 155117520, 601080390, 2333606220, 9075135300, 35345263800, 137846528820,
    538257874440, 2104098963720, 8233430727600, 32247603683100, 126410606437752, 495918532948104,
    1946939425648112, 7648690600760440, 30067266499541040, 118264581564861424, 465428353255261088,
    1832624140942590534, 7219428434016265740, 28453041475240576740, 112186277816662845432,
    442512540276836779204, 1746130564335626209832, 6892620648693261354600, 27217014869199032015600]
/-- Step 18
      A007318
      chain's own terms, prefix -/
def fromUnit_A000984 : List Rat := centralDiagonal A007318 20

/-- A000108_1
      published terms, 40
      unit's chain prefix: `fromUnit_A000108_1` (step 44, `4_0_EveryLength.lean`) -/
def A000108_1 : List Rat := [1, 2, 5, 14, 42, 132, 429, 1430, 4862, 16796, 58786, 208012, 742900,
    2674440, 9694845, 35357670, 129644790, 477638700, 1767263190, 6564120420, 24466267020,
    91482563640, 343059613650, 1289904147324, 4861946401452, 18367353072152, 69533550916004,
    263747951750360, 1002242216651368, 3814986502092304, 14544636039226909, 55534064877048198,
    212336130412243110, 812944042149730764, 3116285494907301262, 11959798385860453492,
    45950804324621742364, 176733862787006701400, 680425371729975800390, 2622127042276492108820]
/-- Step 44
      A001263
      chain's own terms, prefix -/
def fromUnit_A000108_1 : List Rat := rowSums A001263 19

/-- A001006
      published terms, 40
      unit's chain prefix: `fromUnit_A001006` (step 32, `4_0_EveryLength.lean`) -/
def A001006 : List Rat := [1, 1, 2, 4, 9, 21, 51, 127, 323, 835, 2188, 5798, 15511, 41835, 113634,
    310572, 853467, 2356779, 6536382, 18199284, 50852019, 142547559, 400763223, 1129760415,
    3192727797, 9043402501, 25669818476, 73007772802, 208023278209, 593742784829, 1697385471211,
    4859761676391, 13933569346707, 40002464776083, 114988706524270, 330931069469828,
    953467954114363, 2750016719520991, 7939655757745265, 22944749046030949]
/-- Step 32
      A000108
      chain's own terms, prefix -/
def fromUnit_A001006 : List Rat := binomialInverse fromUnit_A000108_1

/-! ### 2c. Triangles, quotient lists -/

/-- A021009
      published, 9 rows
      row i = lc · det(z − Jᵢ), letters A005408, A000290_1 (`EveryLength.step27_rows`) -/
def A021009 : List Rat := [1, 1, -1, 2, -4, 1, 6, -18, 9, -1, 24, -96, 72, -16, 1, 120, -600, 600,
    -200, 25, -1, 720, -4320, 5400, -2400, 450, -36, 1, 5040, -35280, 52920, -29400, 7350, -882, 49,
    -1, 40320, -322560, 564480, -376320, 117600, -18816, 1568, -64, 1]
/-- A100258
      published, 9 rows
      row i = lc · det(z − Jᵢ), letters zeros, beta_nu0 (`EveryLength.step31_rows`) -/
def A100258 : List Rat := [1, 0, 1, -1, 0, 3, 0, -3, 0, 5, 3, 0, -30, 0, 35, 0, 15, 0, -70, 0, 63,
    -5, 0, 105, 0, -315, 0, 231, 0, -35, 0, 315, 0, -693, 0, 429, 35, 0, -1260, 0, 6930, 0, -12012,
    0, 6435]

def q_A000007 : List (List Rat) := [
    [0, 1]]
def q_A000012 : List (List Rat) := [
    [-1, 1]]
def q_A000027 : List (List Rat) := [
    [-2, 1],
    [0, 1]]
def q_A000041 : List (List Rat) := [
    [-1, 1],
    [0, -1],
    [1, 0, -1],
    [1, 1],
    [0, 1],
    [-1, 1, -1],
    [1, 1, 1],
    [-1, 1],
    [1, 1],
    [-1, 1],
    [-2, -1],
    [1/3, -1/3],
    [9, -9],
    [-1/12, -1/6],
    [-4, 8],
    [1/16, 1/16]]
def q_A000203 : List (List Rat) := [
    [-3, 1],
    [2/5, 1/5],
    [-4, -5],
    [-4/9, -5/21],
    [-99/640, -189/80],
    [-120448/389205, -7168/12555],
    [203554215/342591488, -4021785/2931712],
    [-525171339136/10896832071225, -8757494912/9516883905],
    [265288574562870599325/56324728904284266272, -37430618164657875/14203689044076224],
    [-1603610550621987600285059184256/11461971561339804516917500276125,
      -1786845699759514063212928/17168072221324896338134125],
    [-4271082921840884283101814881179968363675375/45135502311023122834251266982627638281216,
      -2550796819803992569681060487283387375/71533855670776954792011732757224448]]
def q_A000217_1 : List (List Rat) := [
    [-3, 1],
    [1/9, 1/3],
    [-9, 27]]
def q_A000292_1 : List (List Rat) := [
    [-4, 1],
    [1/9, 1/6],
    [-144/25, 108/5],
    [-25/81, 125/162]]
def q_A000332_4 : List (List Rat) := [
    [-5, 1],
    [1/10, 1/10],
    [-4, 20],
    [-13/98, 5/14],
    [-147/5, 343/5]]
def q_A008619 : List (List Rat) := [
    [-1, 1],
    [-1, -1],
    [1, -1]]
def q_A001399 : List (List Rat) := [
    [-1, 1],
    [0, -1],
    [1, -1],
    [-3, -1],
    [5/16, -1/4],
    [48, -64]]
def q_A008638 : List (List Rat) := [
    [-1, 1],
    [0, -1],
    [1, 0, -1],
    [1, 1],
    [-19/8, -1/4, -1/2],
    [2200/3721, -16/61],
    [1760033/1280, 226981/1280],
    [-89600/124612569, 12800/124612569],
    [-14579670573/20480, 1121513121/5120],
    [17518592/10844408817225, 16384/36760707855],
    [1310755259197794575/37704318976, 355455622342375/12427264],
    [-34949754544570368/1688673637189525944105625, 3574840742912/420800806675685508125],
    [1298590026998745451017225625/93589693719199112,
      -6776647306041567613695873125/2039060561031061504],
    [5307964186963519505645568/679867140978620270844038471265625,
      18017139117270459449344/135973428195724054168807694253125],
    [-2410657271537749248092562198528814015625/18995204811290386818066717147136,
      3399335704893101354220192356328125/1417975874237861064352546816],
    [-566271502253158561774403690021092524032/406024891160240237321245744804896181031640625,
      254459763652046021814821742903033856/2626989636062864261034593552008593359375]]
def q_oddM : List (List Rat) := [
    [0, 1],
    [0, -1/3],
    [0, -9/4],
    [0, 4/3]]
def q_A000009 : List (List Rat) := [
    [-1, 1],
    [0, -1, -1],
    [1, -1, 1, -1],
    [1, 1, 1],
    [-1, 1],
    [1, 1, 1],
    [-1, 1],
    [-3, -2, -1],
    [1/4, -1/4],
    [16, -16],
    [3/4, 1/4],
    [-5/4, 1/2],
    [4, -8]]
def q_A000593 : List (List Rat) := [
    [-1, 1],
    [-2/3, -1/3],
    [72/169, -9/13],
    [-716560/1587, -2197/69],
    [257653153/117135744128, -12167/81798704],
    [104994272841900416/68561045, -167738385591296/9794435],
    [-34894927963/53504854759140415488, -20866405/2972491931063356416],
    [-6833718825703886433050338176/5640671950821649, 1655306444110906604160/3680115943],
    [-13834668528067239768828073/869405631649544814864304114750998240,
      710586048156343121/34314315461549707366749320640]]
def q_A000079 : List (List Rat) := [
    [-2, 1]]
def q_A000045_1 : List (List Rat) := [
    [-1, 1],
    [0, -1]]
def q_A000984 : List (List Rat) := [
    [-2, 1],
    [1, -1/2],
    [-4, 2],
    [1, -1/2],
    [-4, 2],
    [1, -1/2],
    [-4, 2],
    [1, -1/2],
    [-4, 2],
    [1, -1/2],
    [-4, 2],
    [1, -1/2],
    [-4, 2],
    [1, -1/2],
    [-4, 2],
    [1, -1/2],
    [-4, 2],
    [1, -1/2],
    [-4, 2],
    [1, -1/2]]
def q_A000108 : List (List Rat) := [
    [-1, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1]]
def q_A000142 : List (List Rat) := [
    [-1, 1],
    [3, -1],
    [-5/4, 1/4],
    [28/9, -4/9],
    [-81/64, 9/64],
    [704/225, -64/225],
    [-325/256, 25/256],
    [768/245, -256/1225],
    [-20825/16384, 1225/16384],
    [311296/99225, -16384/99225],
    [-83349/65536, 3969/65536],
    [1507328/480249, -65536/480249],
    [-1334025/1048576, 53361/1048576],
    [3145728/1002001, -1048576/9018009],
    [-5337189/4194304, 184041/4194304],
    [130023424/41409225, -4194304/41409225],
    [-1366504425/1073741824, 41409225/1073741824],
    [7516192768/2393453205, -1073741824/11967266025],
    [-5466528925/4294967296, 147744025/4294967296],
    [12884901888/4102737925, -4294967296/53335593025]]
def q_A005408 : List (List Rat) := [
    [-3, 1],
    [1/4, 1/4]]
def q_A001147 : List (List Rat) := [
    [-1, 1],
    [5/2, -1/2],
    [-3/2, 1/6],
    [13/5, -1/5],
    [-85/56, 5/56],
    [196/75, -28/225],
    [-1875/1232, 75/1232],
    [2552/975, -88/975],
    [-195/128, 65/1408],
    [26048/9945, -704/9945],
    [-81549/53504, 1989/53504],
    [12160/4641, -2432/41769],
    [-682227/447488, 13923/447488],
    [11858432/4524975, -223744/4524975],
    [-71825/47104, 71825/2684928],
    [27296768/10414625, -447488/10414625],
    [-676950625/443908096, 10414625/443908096],
    [5104943104/1947534875, -221954048/5842604625],
    [-28434009175/18644140032, 389506975/18644140032],
    [3434446848/1310159825, -490635264/14411758075]]
def q_A000290_1 : List (List Rat) := [
    [-4, 1],
    [8/49, 1/7],
    [-49/8, 343/8]]
def q_nu : List (List Rat) := [
    [-1, 1],
    [3, -3],
    [-5/4, 5/4],
    [28/9, -28/9],
    [-81/64, 81/64],
    [704/225, -704/225],
    [-325/256, 325/256],
    [768/245, -768/245],
    [-20825/16384, 20825/16384],
    [311296/99225, -311296/99225],
    [-83349/65536, 83349/65536],
    [1507328/480249, -1507328/480249],
    [-1334025/1048576, 1334025/1048576],
    [3145728/1002001, -3145728/1002001],
    [-5337189/4194304, 5337189/4194304],
    [130023424/41409225, -130023424/41409225],
    [-1366504425/1073741824, 1366504425/1073741824],
    [7516192768/2393453205, -7516192768/2393453205],
    [-5466528925/4294967296, 5466528925/4294967296],
    [12884901888/4102737925, -12884901888/4102737925]]
def q_nu0 : List (List Rat) := [
    [0, 1],
    [0, -3],
    [0, 5/4],
    [0, -28/9],
    [0, 81/64],
    [0, -704/225],
    [0, 325/256],
    [0, -768/245],
    [0, 20825/16384],
    [0, -311296/99225],
    [0, 83349/65536],
    [0, -1507328/480249],
    [0, 1334025/1048576],
    [0, -3145728/1002001],
    [0, 5337189/4194304],
    [0, -130023424/41409225],
    [0, 1366504425/1073741824],
    [0, -7516192768/2393453205],
    [0, 5466528925/4294967296],
    [0, -12884901888/4102737925]]
def q_A000108_1 : List (List Rat) := [
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1],
    [-2, 1],
    [2, -1]]
def q_A001006 : List (List Rat) := [
    [-1, 1],
    [1, -1],
    [-1, 1],
    [1, -1],
    [-1, 1],
    [1, -1],
    [-1, 1],
    [1, -1],
    [-1, 1],
    [1, -1],
    [-1, 1],
    [1, -1],
    [-1, 1],
    [1, -1],
    [-1, 1],
    [1, -1],
    [-1, 1],
    [1, -1],
    [-1, 1],
    [1, -1]]
def q_A126120 : List (List Rat) := [
    [0, 1],
    [0, -1],
    [0, 1],
    [0, -1],
    [0, 1],
    [0, -1],
    [0, 1],
    [0, -1],
    [0, 1],
    [0, -1],
    [0, 1],
    [0, -1],
    [0, 1],
    [0, -1],
    [0, 1],
    [0, -1],
    [0, 1],
    [0, -1],
    [0, 1],
    [0, -1]]
def q_omegaS : List (List Rat) := [
    [0, 1],
    [0, -4],
    [0, 1],
    [0, -4],
    [0, 1],
    [0, -4],
    [0, 1],
    [0, -4],
    [0, 1],
    [0, -4],
    [0, 1],
    [0, -4],
    [0, 1],
    [0, -4],
    [0, 1],
    [0, -4],
    [0, 1],
    [0, -4],
    [0, 1],
    [0, -4]]
def q_A040000 : List (List Rat) := [
    [-2, 1],
    [1/2, 1/2]]
def q_A000330_1 : List (List Rat) := [
    [-5, 1],
    [15/121, 1/11],
    [-3751/2401, 1331/49],
    [-36015/234256, 117649/234256]]
def q_G1 : List (List Rat) := [
    [-1, 1],
    [2, -2],
    [-2, 2],
    [2, -2],
    [-2, 2],
    [2, -2],
    [-2, 2],
    [2, -2],
    [-2, 2],
    [2, -2],
    [-2, 2],
    [2, -2],
    [-2, 2],
    [2, -2],
    [-2, 2],
    [2, -2],
    [-2, 2],
    [2, -2],
    [-2, 2],
    [2, -2]]
def q_G3 : List (List Rat) := [
    [-1, 1],
    [4, -4],
    [-1, 1],
    [4, -4],
    [-1, 1],
    [4, -4],
    [-1, 1],
    [4, -4],
    [-1, 1],
    [4, -4],
    [-1, 1],
    [4, -4],
    [-1, 1],
    [4, -4],
    [-1, 1],
    [4, -4],
    [-1, 1],
    [4, -4],
    [-1, 1],
    [4, -4]]
def q_A000041_bent : List (List Rat) := [
    [-1, 1],
    [0, -1],
    [1, 0, -1],
    [1, 1],
    [0, 1],
    [-1, 1, -1],
    [1, 1, 1],
    [-1, 1],
    [1, 1],
    [-1, 1],
    [-2, -1],
    [1/3, -1/3],
    [9, -9],
    [-1/12, -1/6],
    [-4, 8],
    [17/16, 1/16]]

/-! ### Root ॐ, Axiom Ś -/

/-- ॐ.1
      binomial transform, root → seed
      seed's terms = [0; z − 1] = Axiom Ś's word, given
      z = n: Q(n − 1) = T⁻¹ Q(n)
      T T⁻¹ = 1 -/
theorem first_fold_is_shift :
    binomialTransform A000007 = A000012 ∧ continuedFractionOf A000012 = [[-1, 1]] ∧
    SunyaAxiom.Series.read (SunyaAxiom.Series.cf [[-1, 1]]) 40 = A000012 ∧
    (∀ n : ℤ, Prod.map (Polynomial.eval n) (Polynomial.eval n)
      (SunyaAxiom.Pair.word [0, (Polynomial.X - 1 : Polynomial ℤ)]) =
        SunyaAxiom.M2.act (SunyaAxiom.word [0, n - 1]) SunyaAxiom.Pair.given) ∧
    (∀ n : ℤ, SunyaAxiom.Q (n - 1) = SunyaAxiom.M2.mul SunyaAxiom.Tinv (SunyaAxiom.Q n)) ∧
    SunyaAxiom.M2.mul SunyaAxiom.T SunyaAxiom.Tinv = SunyaAxiom.M2.one :=
  ⟨by decide +kernel, by decide +kernel, by decide +kernel,
   fun n => by
    rw [← SunyaAxiom.pair_word_model]
    have h := SunyaAxiom.Pair.word_map (Polynomial.evalRingHom n) [0, (Polynomial.X - 1 : Polynomial ℤ)]
    simp only [List.map_cons, List.map_nil, Polynomial.coe_evalRingHom, Polynomial.eval_zero, Polynomial.eval_sub,
      Polynomial.eval_X, Polynomial.eval_one] at h
    exact h,
   fun n => by ext <;> simp [SunyaAxiom.Q, SunyaAxiom.Tinv, SunyaAxiom.M2.mul]; ring, by decide⟩

/-! ### 3. Kernel-Evaluated Fractions, Relations: each statement finite window, `decide +kernel` -/

/-! ### Root's chain: definitions, section 2b
      theorems: `4_0_EveryLength.lean`
      S-fraction letters, contraction undone -/

/-- S-fraction's coefficients, J-fraction's letters al, be: contraction undone: c_0 = alpha_0, c_(2k+1) = beta_(k+1)/c_(2k), c_(2k+2) = alpha_(k+1) - c_(2k+1) -/
def sfractionUncontract (al be : List Rat) : List Rat :=
  (List.range be.length).foldl
    (fun c k => c ++ [be.getD k 0 / c.getD (2 * k) 0, al.getD (k + 1) 0 - be.getD k 0 / c.getD (2 * k) 0])
    [al.getD 0 0]

/-- S-fraction's coefficients, terms-decided
      division's letters, contraction undone
      n terms: ≤ n - 1 entries, each decided
      odd n: last entry (alpha unread) dropped -/
def sfractionCoefficients (m : List Rat) : List Rat :=
  (sfractionUncontract (jacobiAlphas m) (jacobiBetas m)).take (m.length - 1)

/-- A000041, 40 terms
      partial quotients `q_A000041` -/
theorem cf_A000041 :
    cfQuotientsAre A000041 q_A000041 = true := by decide +kernel
/-- A000203, 40 terms
      first 11 partial quotients `q_A000203` -/
theorem cf_A000203 :
    cfLeadingQuotients A000203 q_A000203 = true := by decide +kernel
/-- A008638, 40 terms
      first 16 partial quotients `q_A008638` -/
theorem cf_A008638 :
    cfLeadingQuotients A008638 q_A008638 = true := by decide +kernel
/-- A000009, 40 terms
      partial quotients `q_A000009` -/
theorem cf_A000009 :
    cfQuotientsAre A000009 q_A000009 = true := by decide +kernel
/-- A000593, 40 terms
      first 9 partial quotients `q_A000593` -/
theorem cf_A000593 :
    cfLeadingQuotients A000593 q_A000593 = true := by decide +kernel
/-- Last quotient moved 1
      `q_A000041` not A000041's quotient list -/
theorem cf_A000041_bent :
    cfQuotientsAre A000041 q_A000041_bent = false := by decide +kernel
/-- b_i a_i a_(i+1) = s_i, i < 19: b = nu0's betas, a = A005408, s = A000290_1 -/
theorem rel_beta_nu0 :
    betaRelation beta_nu0 A005408 A000290_1 19 = true := by decide +kernel
/-- J-fraction, alpha = 1, betas beta_nu = nu, 40 terms
      `poleAtTwo` beta_nu = A005408, 20 terms -/
theorem rel_pole_nu :
    jacobiMoments ones beta_nu 40 = nu /\ poleAtTwo beta_nu 20 = A005408.take 20 := by
  decide +kernel

/-! ### 4. Universal Index Identities (Mathlib): each every index `n`, closed form -/

/-- binomial transform, unit -> ones: sum_m C(n, m) [m = 0] = 1
      every n -/
theorem all_step01_binomialTransform (n : Nat) :
    (Finset.range (n + 1)).sum (fun m => Nat.choose n m * (if m = 0 then 1 else 0)) = 1 := by
  rw [Finset.sum_eq_single 0]
  . simp
  . intro b _ hb
    simp [hb]
  . intro h
    simp at h

/-- Partial sums, ones
      sum_(m = 0 .. n) 1 = n + 1
      every n -/
theorem all_step02_partialSums (n : Nat) :
    (Finset.range (n + 1)).sum (fun _ => (1 : Nat)) = n + 1 := by
  simp

/-- Hockey stick
      sum_(m = k .. n) C(m, k) = C(n + 1, k + 1)
      every n, k -/
theorem all_columns_partialSums (n k : Nat) :
    (Finset.Icc k n).sum (fun m => Nat.choose m k) = Nat.choose (n + 1) (k + 1) :=
  Nat.sum_Icc_choose n k

/-- hockey stick, k = 1: partial sums C(m, 1) = C(n + 2, 2)
      every n -/
theorem all_step06_partialSums (n : Nat) :
    (Finset.Icc 1 (n + 1)).sum (fun m => Nat.choose m 1) = Nat.choose (n + 2) 2 :=
  Nat.sum_Icc_choose (n + 1) 1

/-- hockey stick, k = 2: partial sums C(m, 2) = C(n + 3, 3)
      every n -/
theorem all_step07_partialSums (n : Nat) :
    (Finset.Icc 2 (n + 2)).sum (fun m => Nat.choose m 2) = Nat.choose (n + 3) 3 :=
  Nat.sum_Icc_choose (n + 2) 2

/-- hockey stick, k = 3: partial sums C(m, 3) = C(n + 4, 4)
      every n -/
theorem all_step08_partialSums (n : Nat) :
    (Finset.Icc 3 (n + 3)).sum (fun m => Nat.choose m 3) = Nat.choose (n + 4) 4 :=
  Nat.sum_Icc_choose (n + 3) 3

/-- 1/((1 - x)(1 - x^2)), x^n coefficient
      count b, 2b <= n: floor(n/2) + 1
      every n -/
theorem all_step09_timesEulerFactors (n : Nat) :
    ((Finset.range (n + 1)).filter (fun b => 2 * b <= n)).card = n / 2 + 1 := by
  have h : (Finset.range (n + 1)).filter (fun b => 2 * b <= n) = Finset.range (n / 2 + 1) := by
    ext b
    simp only [Finset.mem_filter, Finset.mem_range]
    omega
  rw [h, Finset.card_range]

/-- 1/((1 - x)(1 - x^2)(1 - x^3)), x^n coefficient = floor(((n + 3)^2 + 6) / 12)
      every n: both sides: n -> n + 6 adds n + 6
      equal, n < 6 -/
theorem all_step10_timesEulerFactors (n : Nat) :
    (Finset.range (n / 3 + 1)).sum (fun c => (n - 3 * c) / 2 + 1) = ((n + 3) ^ 2 + 6) / 12 := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    by_cases h : n < 6
    . interval_cases n <;> decide
    . have hex : Exists (fun m => n = m + 6) := Exists.intro (n - 6) (by omega)
      cases hex with
      | intro m hmn =>
      subst hmn
      have hm := ih m (by omega)
      have hr : (m + 6) / 3 + 1 = (m / 3 + 1) + 1 + 1 := by omega
      rw [hr, Finset.sum_range_succ, Finset.sum_range_succ]
      have hs : (Finset.range (m / 3 + 1)).sum (fun c => (m + 6 - 3 * c) / 2 + 1)
          = (Finset.range (m / 3 + 1)).sum (fun c => (m - 3 * c) / 2 + 1 + 3) := by
        apply Finset.sum_congr rfl
        intro c hc
        rw [Finset.mem_range] at hc
        omega
      rw [hs, Finset.sum_add_distrib, Finset.sum_const, Finset.card_range, smul_eq_mul, hm]
      have hsq : (m + 6 + 3) ^ 2 + 6 = ((m + 3) ^ 2 + 6) + 12 * (m + 6) := by ring
      rw [hsq, Nat.add_mul_div_left _ _ (by norm_num : 0 < 12)]
      generalize ((m + 3) ^ 2 + 6) / 12 = X
      omega

/-- Moebius inversion, sigma -> identity: sum_(d e = n) mu(d) sigma(e) = n
      every n > 0 -/
theorem all_step05_moebiusInversion (n : Nat) (hn : 0 < n) :
    n.divisorsAntidiagonal.sum (fun x => (ArithmeticFunction.moebius x.1 : Int)
      * (ArithmeticFunction.sigma 1 x.2 : Int)) = n := by
  refine (ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq (f := fun m : Nat => (m : Int))
    (g := fun m => (ArithmeticFunction.sigma 1 m : Int))).1 ?_ n hn
  intro m _
  simp [ArithmeticFunction.sigma_one_apply]

/-- Moebius inversion, odd-divisor sum
      n (odd n), 0 (even n)
      every n > 0 -/
theorem all_step15_moebiusInversion (n : Nat) (hn : 0 < n) :
    n.divisorsAntidiagonal.sum (fun x => (ArithmeticFunction.moebius x.1 : Int)
      * ((x.2.divisors.filter (fun d => d % 2 = 1)).sum (fun d => (d : Int)))) =
      if n % 2 = 1 then (n : Int) else 0 := by
  refine (ArithmeticFunction.sum_eq_iff_sum_mul_moebius_eq
    (f := fun m : Nat => if m % 2 = 1 then (m : Int) else 0)
    (g := fun m => (m.divisors.filter (fun d => d % 2 = 1)).sum (fun d => (d : Int)))).1 ?_ n hn
  intro m _
  rw [Finset.sum_filter]

/-- binomial transform, ones -> 2^n: sum_m C(n, m) = 2^n
      every n -/
theorem all_step16_binomialTransform (n : Nat) :
    (Finset.range (n + 1)).sum (fun m => Nat.choose n m) = 2 ^ n :=
  Nat.sum_range_choose n

/-- Pascal's shallow diagonals = Fibonacci: F(n + 1) = sum_(a + b = n) C(a, b)
      every n -/
theorem all_step17_antidiagonalSums (n : Nat) :
    Nat.fib (n + 1) = (Finset.HasAntidiagonal.antidiagonal n).sum (fun p => Nat.choose p.1 p.2) :=
  Nat.fib_succ_eq_sum_choose n

/-- definition
      Mathlib's centralBinom = C(2n, n), CENTRAL_DIAGONAL's entry -/
theorem all_step18_centralDiagonal (n : Nat) :
    Nat.centralBinom n = Nat.choose (2 * n) n := rfl

/-- Catalan, central binomial
      (n + 1) Catalan(n) = C(2n, n)
      every n -/
theorem all_step19_divideByNPlusOne (n : Nat) :
    (n + 1) * catalan n = Nat.centralBinom n :=
  succ_mul_catalan_eq_centralBinom n

/-- partial products, 1, 2, 3, ... = factorials: prod_(i < n) (i + 1) = n!
      every n -/
theorem all_step20_partialProducts (n : Nat) :
    (Finset.range n).prod (fun i => i + 1) = Nat.factorial n :=
  Finset.prod_range_add_one_eq_factorial n

/-- partial products, odd numbers = double factorials: prod_(i < n) (2i + 1) = (2n - 1)!!
      every n -/
theorem all_step22_partialProducts (n : Nat) :
    (Finset.range n).prod (fun i => 2 * i + 1) = Nat.doubleFactorial (2 * n - 1) := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.prod_range_succ, ih]
    cases k with
    | zero => simp
    | succ j =>
      have h : 2 * (j + 1 + 1) - 1 = (2 * (j + 1) - 1) + 2 := by omega
      rw [h, Nat.doubleFactorial_add_two]
      have h2 : 2 * (j + 1) - 1 + 2 = 2 * (j + 1) + 1 := by omega
      rw [h2]
      ring

/-- inverse binomial transform, 2^k/(k + 1) -> (1 + (-1)^n)/(2(n + 1))
      every n: moments (1/2) integral_(-1)^1 x^n dx, uniform measure, [-1, 1] -/
theorem all_step30_binomialInverse (n : Nat) :
    (Finset.range (n + 1)).sum
      (fun k => (-1 : Rat) ^ (n - k) * (Nat.choose n k : Rat) * 2 ^ k / ((k : Rat) + 1)) =
      (1 + (-1 : Rat) ^ n) / (2 * ((n : Rat) + 1)) := by
  have hterm : forall k,
      (-1 : Rat) ^ (n - k) * (Nat.choose n k : Rat) * 2 ^ k / ((k : Rat) + 1) * ((n : Rat) + 1)
        = (-1 : Rat) ^ (n - k) * 2 ^ k * (Nat.choose (n + 1) (k + 1) : Rat) := by
    intro k
    have h' : ((n : Rat) + 1) * (Nat.choose n k : Rat)
        = (Nat.choose (n + 1) (k + 1) : Rat) * ((k : Rat) + 1) := by
      exact_mod_cast Nat.add_one_mul_choose_eq n k
    have hk : Ne ((k : Rat) + 1) 0 := by positivity
    field_simp
    linear_combination h'
  have hb : (Finset.range (n + 1)).sum
      (fun k => (2 : Rat) ^ (k + 1) * (-1) ^ (n + 1 - (k + 1)) * (Nat.choose (n + 1) (k + 1) : Rat))
      + (-1 : Rat) ^ (n + 1) = 1 := by
    have h := add_pow (2 : Rat) (-1) (n + 1)
    rw [Finset.sum_range_succ'] at h
    simp only [pow_zero, Nat.sub_zero, Nat.choose_zero_right, Nat.cast_one, one_mul, mul_one] at h
    have h2 : (2 + (-1 : Rat)) ^ (n + 1) = 1 := by norm_num
    rw [h2] at h
    linarith [h]
  rw [eq_div_iff (by positivity : Ne (2 * ((n : Rat) + 1)) 0)]
  have hs : (Finset.range (n + 1)).sum
      (fun k => (-1 : Rat) ^ (n - k) * (Nat.choose n k : Rat) * 2 ^ k / ((k : Rat) + 1))
        * (2 * ((n : Rat) + 1))
      = 2 * (Finset.range (n + 1)).sum
        (fun k => (-1 : Rat) ^ (n - k) * 2 ^ k * (Nat.choose (n + 1) (k + 1) : Rat)) := by
    rw [Finset.mul_sum, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro k _
    rw [<- hterm k]
    ring
  have hs2 : 2 * (Finset.range (n + 1)).sum
      (fun k => (-1 : Rat) ^ (n - k) * 2 ^ k * (Nat.choose (n + 1) (k + 1) : Rat))
      = (Finset.range (n + 1)).sum
        (fun k => (2 : Rat) ^ (k + 1) * (-1) ^ (n + 1 - (k + 1))
          * (Nat.choose (n + 1) (k + 1) : Rat)) := by
    rw [Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro k _
    have e : n + 1 - (k + 1) = n - k := by omega
    rw [e, pow_succ]
    ring
  rw [hs, hs2]
  have hpow : (-1 : Rat) ^ (n + 1) = -((-1 : Rat) ^ n) := by rw [pow_succ]; ring
  rw [hpow] at hb
  linarith [hb]

/-- f(n) + f(n - 1), ones: 1 (n = 0), 2 (n > 0)
      every n -/
theorem all_step35_adjacentSums (n : Nat) :
    (1 : Nat) + (if n = 0 then 0 else 1) = if n = 0 then 1 else 2 := by
  split <;> rfl

/-- partial sums, 1, 2, 2, 2, ... = odd numbers: 2n + 1
      every n -/
theorem all_step36_partialSums (n : Nat) :
    (Finset.range (n + 1)).sum (fun m => if m = 0 then 1 else 2) = 2 * n + 1 := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, ih]
    simp
    ring

/-- partial sums, odd numbers = squares: (n + 1)^2
      every n -/
theorem all_step37_partialSums (n : Nat) :
    (Finset.range (n + 1)).sum (fun m => 2 * m + 1) = (n + 1) ^ 2 := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, ih]
    ring

/-- 6 * partial sums, squares = (n + 1)(n + 2)(2n + 3)
      every n -/
theorem all_step38_partialSums (n : Nat) :
    6 * (Finset.range (n + 1)).sum (fun m => (m + 1) ^ 2) = (n + 1) * (n + 2) * (2 * n + 3) := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_range_succ, mul_add, ih]
    ring

/-- u (n + 1) = r n * u n, v (n + 1) = r n * v n, every n
      u 0 = v 0 => u n = v n, every n -/
theorem all_rec1 {R : Type*} [Semiring R] (u v r : Nat -> R) (hu : forall n, u (n + 1) = r n * u n)
    (hv : forall n, v (n + 1) = r n * v n) (h0 : u 0 = v 0) : forall n, u n = v n := by
  intro n
  induction n with
  | zero => exact h0
  | succ k ih => rw [hu, hv, ih]

/-- Catalan's first-order recurrence, shifted
      (n + 3) C(n + 2) = 2(2n + 3) C(n + 1)
      every n -/
theorem all_catalan_rec (n : Nat) :
    (n + 3) * catalan (n + 2) = 2 * (2 * n + 3) * catalan (n + 1) := by
  have h1 := succ_mul_catalan_eq_centralBinom (n + 2)
  have h2 := succ_mul_catalan_eq_centralBinom (n + 1)
  have h3 := Nat.succ_mul_centralBinom_succ (n + 1)
  have key : (n + 2) * ((n + 3) * catalan (n + 2)) = (n + 2) * (2 * (2 * n + 3) * catalan (n + 1)) := by
    have e1 : (n + 2 + 1) * catalan (n + 2) = Nat.centralBinom (n + 2) := h1
    have e2 : (n + 1 + 1) * catalan (n + 1) = Nat.centralBinom (n + 1) := h2
    have e3 : (n + 1 + 1) * Nat.centralBinom (n + 1 + 1) = 2 * (2 * (n + 1) + 1) * Nat.centralBinom
        (n + 1) := h3
    calc (n + 2) * ((n + 3) * catalan (n + 2)) = (n + 2) * Nat.centralBinom (n + 2) := by rw [<- e1]
      _ = 2 * (2 * (n + 1) + 1) * Nat.centralBinom (n + 1) := e3
      _ = 2 * (2 * (n + 1) + 1) * ((n + 1 + 1) * catalan (n + 1)) := by rw [e2]
      _ = (n + 2) * (2 * (2 * n + 3) * catalan (n + 1)) := by ring
  exact Nat.eq_of_mul_eq_mul_left (by omega) key

/-- Touchard's summand C(n, 2j) 2^(n - 2j) C(j) -/
def touchardTerm (n j : Nat) : Rat := (Nat.choose n (2 * j) : Rat) * 2 ^ (n - 2 * j) * (catalan j : Rat)

/-- `touchardTerm`'s telescoping partner: -4 j (j + 1) C(n + 1, 2j) 2^(n + 1 - 2j) C(j)/(n + 1) -/
def touchardPartner (n j : Nat) : Rat :=
  -4 * (j : Rat) * ((j : Rat) + 1) * (Nat.choose (n + 1) (2 * j) : Rat) * 2 ^ (n + 1 - 2 * j) *
      (catalan j : Rat)
    / ((n : Rat) + 1)

/-- summand's shape, C(n + 1, 2j): touchardTerm n j * 2(n + 1) = C(n + 1, 2j) 2^(n + 1 - 2j) C(j) (n + 1 - 2j) -/
theorem all_touchard_term_shape (n j : Nat) :
    touchardTerm n j * (2 * ((n : Rat) + 1))
      = (Nat.choose (n + 1) (2 * j) : Rat) * 2 ^ (n + 1 - 2 * j) * (catalan j : Rat)
          * ((n : Rat) + 1 - 2 * j) := by
  unfold touchardTerm
  by_cases h : 2 * j <= n
  . have hc := Nat.choose_mul_succ_eq n (2 * j)
    have hsub : n + 1 - 2 * j = (n - 2 * j) + 1 := by omega
    have hcq : (Nat.choose n (2 * j) : Rat) * ((n : Rat) + 1)
        = (Nat.choose (n + 1) (2 * j) : Rat) * ((n : Rat) + 1 - 2 * j) := by
      have hc' : ((Nat.choose n (2 * j) * (n + 1) : Nat) : Rat)
          = ((Nat.choose (n + 1) (2 * j) * (n + 1 - 2 * j) : Nat) : Rat) := by
        rw [hc]
      push_cast [Nat.cast_sub (by omega : 2 * j <= n + 1)] at hc'
      linarith [hc']
    rw [hsub, pow_succ]
    linear_combination (2 : Rat) ^ (n - 2 * j) * (catalan j : Rat) * 2 * hcq
  . have h0 : Nat.choose n (2 * j) = 0 := Nat.choose_eq_zero_of_lt (by omega)
    rw [h0]
    by_cases h' : 2 * j = n + 1
    . have e : ((n : Rat) + 1 - 2 * j) = 0 := by
        have : ((2 * j : Nat) : Rat) = ((n + 1 : Nat) : Rat) := by rw [h']
        push_cast at this
        linarith
      rw [e]
      simp
    . have h1 : Nat.choose (n + 1) (2 * j) = 0 := Nat.choose_eq_zero_of_lt (by omega)
      rw [h1]
      simp

/-- Catalan's ratio
      (j + 2) C(j + 1) = 2(2j + 1) C(j)
      every j -/
theorem all_catalan_ratio (j : Nat) :
    (j + 2) * catalan (j + 1) = 2 * (2 * j + 1) * catalan j := by
  have h1 := succ_mul_catalan_eq_centralBinom (j + 1)
  have h2 := succ_mul_catalan_eq_centralBinom j
  have h3 := Nat.succ_mul_centralBinom_succ j
  have key : (j + 1) * ((j + 2) * catalan (j + 1)) = (j + 1) * (2 * (2 * j + 1) * catalan j) := by
    have e1 : (j + 1 + 1) * catalan (j + 1) = Nat.centralBinom (j + 1) := h1
    have e2 : (j + 1) * catalan j = Nat.centralBinom j := h2
    have e3 : (j + 1) * Nat.centralBinom (j + 1) = 2 * (2 * j + 1) * Nat.centralBinom j := h3
    calc (j + 1) * ((j + 2) * catalan (j + 1)) = (j + 1) * Nat.centralBinom (j + 1) := by rw [<- e1]
      _ = 2 * (2 * j + 1) * Nat.centralBinom j := e3
      _ = 2 * (2 * j + 1) * ((j + 1) * catalan j) := by rw [e2]
      _ = (j + 1) * (2 * (2 * j + 1) * catalan j) := by ring
  exact Nat.eq_of_mul_eq_mul_left (by omega) key

/-- Telescoping partner, next step
      touchardPartner n (j + 1) * (n + 1) = -C(n + 1, 2j) 2^(n + 1 - 2j) C(j) (n + 1 - 2j)(n - 2j) -/
theorem all_touchard_partner_shape (n j : Nat) :
    touchardPartner n (j + 1) * ((n : Rat) + 1)
      = -((Nat.choose (n + 1) (2 * j) : Rat) * 2 ^ (n + 1 - 2 * j) * (catalan j : Rat)
          * (((n : Rat) + 1 - 2 * j) * ((n : Rat) - 2 * j))) := by
  have hn : Ne ((n : Rat) + 1) 0 := by positivity
  have hdc : forall x : Rat, x / ((n : Rat) + 1) * ((n : Rat) + 1) = x := fun x => by field_simp
  unfold touchardPartner
  rw [hdc]
  push_cast
  by_cases hA : 2 * j + 2 <= n + 1
  . have hcat : ((j : Rat) + 2) * (catalan (j + 1) : Rat)
        = 2 * (2 * (j : Rat) + 1) * (catalan j : Rat) := by
      exact_mod_cast all_catalan_ratio j
    have hc1 := Nat.choose_succ_right_eq (n + 1) (2 * j)
    have hc2 := Nat.choose_succ_right_eq (n + 1) (2 * j + 1)
    have hc1q : (Nat.choose (n + 1) (2 * j + 1) : Rat) * (2 * (j : Rat) + 1)
        = (Nat.choose (n + 1) (2 * j) : Rat) * ((n : Rat) + 1 - 2 * j) := by
      have := congrArg (fun x : Nat => (x : Rat)) hc1
      push_cast [Nat.cast_sub (by omega : 2 * j <= n + 1)] at this
      linarith [this]
    have hc2q : (Nat.choose (n + 1) (2 * j + 1 + 1) : Rat) * (2 * (j : Rat) + 2)
        = (Nat.choose (n + 1) (2 * j + 1) : Rat) * ((n : Rat) - 2 * j) := by
      have := congrArg (fun x : Nat => (x : Rat)) hc2
      push_cast [Nat.cast_sub (by omega : 2 * j <= n)] at this
      linear_combination this
    have he : n + 1 - 2 * j = (n + 1 - 2 * (j + 1)) + 2 := by omega
    have hidx : 2 * (j + 1) = 2 * j + 1 + 1 := by omega
    rw [he, pow_add, hidx]
    linear_combination
      (-4 * ((j : Rat) + 1) * (Nat.choose (n + 1) (2 * j + 1 + 1) : Rat)
          * 2 ^ (n + 1 - 2 * (j + 1))) * hcat
      + (-2 * 2 ^ (n + 1 - 2 * (j + 1)) * (catalan j : Rat) * 2 * ((n : Rat) - 2 * j)) * hc1q
      + (-2 * 2 ^ (n + 1 - 2 * (j + 1)) * (catalan j : Rat) * 2 * (2 * (j : Rat) + 1)) * hc2q
  . have hz : Nat.choose (n + 1) (2 * (j + 1)) = 0 := Nat.choose_eq_zero_of_lt (by omega)
    rw [hz]
    by_cases hB : 2 * j + 1 = n + 1
    . have e : ((n : Rat) - 2 * j) = 0 := by
        have : ((2 * j + 1 : Nat) : Rat) = ((n + 1 : Nat) : Rat) := by rw [hB]
        push_cast at this
        linarith
      rw [e]
      simp
    . by_cases hC : 2 * j = n + 1
      . have e : ((n : Rat) + 1 - 2 * j) = 0 := by
          have : ((2 * j : Nat) : Rat) = ((n + 1 : Nat) : Rat) := by rw [hC]
          push_cast at this
          linarith
        rw [e]
        simp
      . have h0 : Nat.choose (n + 1) (2 * j) = 0 := Nat.choose_eq_zero_of_lt (by omega)
        rw [h0]
        simp

/-- Touchard's telescoping step
      (n + 3) touchardTerm (n + 1) j - 2(2n + 3) touchardTerm n j = touchardPartner n (j + 1) - touchardPartner n j -/
theorem all_touchard_telescope (n j : Nat) :
    ((n : Rat) + 3) * touchardTerm (n + 1) j - 2 * (2 * (n : Rat) + 3) * touchardTerm n j
      = touchardPartner n (j + 1) - touchardPartner n j := by
  have hn : Ne ((n : Rat) + 1) 0 := by positivity
  have hF : touchardTerm n j = (Nat.choose (n + 1) (2 * j) : Rat) * 2 ^ (n + 1 - 2 * j)
      * (catalan j : Rat) * ((n : Rat) + 1 - 2 * j) / (2 * ((n : Rat) + 1)) := by
    rw [eq_div_iff (by positivity)]
    exact all_touchard_term_shape n j
  have hG : touchardPartner n (j + 1) = -((Nat.choose (n + 1) (2 * j) : Rat) * 2 ^ (n + 1 - 2 * j)
      * (catalan j : Rat) * (((n : Rat) + 1 - 2 * j) * ((n : Rat) - 2 * j))) / ((n : Rat) + 1) := by
    rw [eq_div_iff hn]
    exact all_touchard_partner_shape n j
  have hF1 : touchardTerm (n + 1) j
      = (Nat.choose (n + 1) (2 * j) : Rat) * 2 ^ (n + 1 - 2 * j) * (catalan j : Rat) := rfl
  rw [hF, hG, hF1]
  unfold touchardPartner
  field_simp
  ring

/-- Touchard's sum T(n) = sum_(j <= n) C(n, 2j) 2^(n - 2j) C(j) -/
def touchardSum (n : Nat) : Rat := (Finset.range (n + 1)).sum (fun j => touchardTerm n j)

/-- first-order recurrence, telescoping
      (n + 3) T(n + 1) = 2(2n + 3) T(n)
      every n -/
theorem all_touchard_rec (n : Nat) :
    ((n : Rat) + 3) * touchardSum (n + 1) = 2 * (2 * (n : Rat) + 3) * touchardSum n := by
  have hsum := Finset.sum_range_sub (fun j => touchardPartner n j) (n + 2)
  have hl : (Finset.range (n + 2)).sum
      (fun j => ((n : Rat) + 3) * touchardTerm (n + 1) j - 2 * (2 * (n : Rat) + 3) * touchardTerm n j)
      = (Finset.range (n + 2)).sum (fun j => touchardPartner n (j + 1) - touchardPartner n j) := by
    apply Finset.sum_congr rfl
    intro j _
    exact all_touchard_telescope n j
  rw [hsum] at hl
  have hG0 : touchardPartner n 0 = 0 := by unfold touchardPartner; simp
  have hGe : touchardPartner n (n + 2) = 0 := by
    unfold touchardPartner
    rw [Nat.choose_eq_zero_of_lt (by omega : n + 1 < 2 * (n + 2))]
    simp
  have hFe : touchardTerm n (n + 1) = 0 := by
    unfold touchardTerm
    rw [Nat.choose_eq_zero_of_lt (by omega : n < 2 * (n + 1))]
    simp
  rw [hG0, hGe, sub_zero, Finset.sum_sub_distrib, <- Finset.mul_sum, <- Finset.mul_sum,
    Finset.sum_range_succ (fun j => touchardTerm n j) (n + 1), hFe, add_zero] at hl
  unfold touchardSum
  linarith [hl]

/-- Touchard's identity, every n
      sum_j C(n, 2j) 2^(n - 2j) C(j) = C(n + 1) -/
theorem all_touchard (n : Nat) : touchardSum n = (catalan (n + 1) : Rat) := by
  refine all_rec1 touchardSum (fun m => (catalan (m + 1) : Rat))
    (fun m => 2 * (2 * (m : Rat) + 3) / ((m : Rat) + 3)) ?_ ?_ ?_ n
  . intro m
    have h := all_touchard_rec m
    have hm : Ne ((m : Rat) + 3) 0 := by positivity
    field_simp
    linarith [h]
  . intro m
    have h : ((m : Rat) + 3) * (catalan (m + 2) : Rat)
        = 2 * (2 * (m : Rat) + 3) * (catalan (m + 1) : Rat) := by
      exact_mod_cast all_catalan_rec m
    have hm : Ne ((m : Rat) + 3) 0 := by positivity
    field_simp
    linarith [h]
  . unfold touchardSum touchardTerm
    simp

/-- sum_k (-1)^(n - k) C(n, k) C(k, i) = 1 (i = n), 0 otherwise -/
theorem all_alt_choose (n i : Nat) :
    (Finset.range (n + 1)).sum
      (fun k => (-1 : Int) ^ (n - k) * ((Nat.choose n k : Int) * (Nat.choose k i : Int)))
      = if n = i then 1 else 0 := by
  by_cases hi : i <= n
  . rw [<- Finset.sum_range_add_sum_Ico _ (show i <= n + 1 by omega)]
    have h1 : (Finset.range i).sum
        (fun k => (-1 : Int) ^ (n - k) * ((Nat.choose n k : Int) * (Nat.choose k i : Int))) = 0 := by
      apply Finset.sum_eq_zero
      intro k hk
      rw [Finset.mem_range] at hk
      simp [Nat.choose_eq_zero_of_lt hk]
    rw [h1, zero_add, Finset.sum_Ico_eq_sum_range]
    have h2 : forall t, t < n + 1 - i ->
        (-1 : Int) ^ (n - (i + t)) * ((Nat.choose n (i + t) : Int) * (Nat.choose (i + t) i : Int))
          = (Nat.choose n i : Int) * ((-1 : Int) ^ ((n - i) - t) * (Nat.choose (n - i) t : Int)) := by
      intro t ht
      have hc := Nat.choose_mul (n := n) (k := i + t) (s := i) (by omega)
      have e1 : i + t - i = t := by omega
      have e2 : n - (i + t) = (n - i) - t := by omega
      rw [e1] at hc
      rw [e2]
      have hc' : (Nat.choose n (i + t) : Int) * (Nat.choose (i + t) i : Int)
          = (Nat.choose n i : Int) * (Nat.choose (n - i) t : Int) := by exact_mod_cast hc
      rw [hc']
      ring
    rw [Finset.sum_congr rfl (fun t ht => h2 t (Finset.mem_range.mp ht)), <- Finset.mul_sum]
    have hN : n + 1 - i = (n - i) + 1 := by omega
    rw [hN]
    have hr2 : (Finset.range ((n - i) + 1)).sum (fun t => (-1 : Int) ^ ((n - i) - t) * (Nat.choose
        (n - i) t : Int))
        = (Finset.range ((n - i) + 1)).sum (fun t => (-1 : Int) ^ t * (Nat.choose (n - i) t : Int))
            := by
      rw [<- Finset.sum_range_reflect (fun t => (-1 : Int) ^ t * (Nat.choose (n - i) t : Int)) ((n
          - i) + 1)]
      apply Finset.sum_congr rfl
      intro t ht
      rw [Finset.mem_range] at ht
      have e3 : (n - i) + 1 - 1 - t = (n - i) - t := by omega
      rw [e3, Nat.choose_symm (by omega)]
    rw [hr2, Int.alternating_sum_range_choose]
    by_cases hni : n = i
    . subst hni
      simp
    . have hne : Ne (n - i) 0 := by omega
      simp [hne, hni]
  . have hz : forall k, k < n + 1 -> Nat.choose k i = 0 := fun k hk => Nat.choose_eq_zero_of_lt (by
      omega)
    rw [Finset.sum_eq_zero (fun k hk => by rw [hz k (Finset.mem_range.mp hk)]; simp)]
    have hne : Ne n i := by omega
    simp [hne]

/-- Same sum, every commutative ring
      sum_k (-1)^(n - k) C(n, k) C(k, i) = 1 (i = n), 0 otherwise -/
theorem all_alt_choose_R {R : Type*} [CommRing R] (n i : Nat) :
    (Finset.range (n + 1)).sum (fun k => (-1 : R) ^ (n - k) * ((Nat.choose n k : R) * (Nat.choose k
        i : R)))
      = if n = i then 1 else 0 := by
  have h := congrArg (Int.cast : Int -> R) (all_alt_choose n i)
  push_cast at h
  rw [h]

/-- Binomial inversion, every commutative ring
      signed binomial transform undoes binomial transform -/
theorem all_binv {R : Type*} [CommRing R] (a : Nat -> R) (n : Nat) :
    (Finset.range (n + 1)).sum (fun k => (-1 : R) ^ (n - k) * (Nat.choose n k : R)
      * (Finset.range (k + 1)).sum (fun i => (Nat.choose k i : R) * a i)) = a n := by
  have hext : forall k, k < n + 1 ->
      (Finset.range (k + 1)).sum (fun i => (Nat.choose k i : R) * a i)
        = (Finset.range (n + 1)).sum (fun i => (Nat.choose k i : R) * a i) := by
    intro k hk
    apply Finset.sum_subset
    . intro x hx
      rw [Finset.mem_range] at hx
      rw [Finset.mem_range]
      omega
    . intro x hx hnx
      rw [Finset.mem_range] at hx hnx
      rw [Nat.choose_eq_zero_of_lt (by omega : k < x)]
      simp
  rw [Finset.sum_congr rfl (fun k hk => by rw [hext k (Finset.mem_range.mp hk)])]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  have hin : forall i, (Finset.range (n + 1)).sum
      (fun k => (-1 : R) ^ (n - k) * (Nat.choose n k : R) * ((Nat.choose k i : R) * a i))
      = (if n = i then 1 else 0) * a i := by
    intro i
    rw [<- all_alt_choose_R n i, Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro k _
    ring
  rw [Finset.sum_congr rfl (fun i _ => hin i)]
  simp

/-- sum_k C(n, k) C(k, s) = C(n, s) 2^(n - s) -/
theorem all_choose_two_pow (n s : Nat) :
    (Finset.range (n + 1)).sum (fun k => Nat.choose n k * Nat.choose k s) = Nat.choose n s * 2 ^ (n
        - s) := by
  by_cases hs : s <= n
  . rw [<- Finset.sum_range_add_sum_Ico _ (show s <= n + 1 by omega)]
    have h1 : (Finset.range s).sum (fun k => Nat.choose n k * Nat.choose k s) = 0 := by
      apply Finset.sum_eq_zero
      intro k hk
      rw [Finset.mem_range] at hk
      simp [Nat.choose_eq_zero_of_lt hk]
    rw [h1, zero_add, Finset.sum_Ico_eq_sum_range]
    have h2 : forall t, t < n + 1 - s ->
        Nat.choose n (s + t) * Nat.choose (s + t) s = Nat.choose n s * Nat.choose (n - s) t := by
      intro t _
      have hc := Nat.choose_mul (n := n) (k := s + t) (s := s) (by omega)
      have e1 : s + t - s = t := by omega
      rw [e1] at hc
      exact hc
    rw [Finset.sum_congr rfl (fun t ht => h2 t (Finset.mem_range.mp ht)), <- Finset.mul_sum]
    have hN : n + 1 - s = (n - s) + 1 := by omega
    rw [hN, Nat.sum_range_choose]
  . have hz : forall k, k < n + 1 -> Nat.choose k s = 0 := fun k hk => Nat.choose_eq_zero_of_lt (by
      omega)
    rw [Finset.sum_eq_zero (fun k hk => by rw [hz k (Finset.mem_range.mp hk)]; simp)]
    rw [Nat.choose_eq_zero_of_lt (by omega : n < s)]
    simp

/-- M(n) = sum_j C(n, 2j) C(j) -/
def motzkin (n : Nat) : Rat := (Finset.range (n + 1)).sum (fun j => (Nat.choose n (2 * j) : Rat) *
    (catalan j : Rat))

/-- binomial transform, Motzkin numbers -> Touchard's sum -/
theorem all_binom_motzkin (n : Nat) :
    (Finset.range (n + 1)).sum (fun k => (Nat.choose n k : Rat) * motzkin k) = touchardSum n := by
  unfold motzkin touchardSum touchardTerm
  have hext : forall k, k < n + 1 ->
      (Finset.range (k + 1)).sum (fun j => (Nat.choose k (2 * j) : Rat) * (catalan j : Rat))
        = (Finset.range (n + 1)).sum (fun j => (Nat.choose k (2 * j) : Rat) * (catalan j : Rat)) := by
    intro k hk
    apply Finset.sum_subset
    . intro x hx
      rw [Finset.mem_range] at hx
      rw [Finset.mem_range]
      omega
    . intro x hx hnx
      rw [Finset.mem_range] at hx hnx
      rw [Nat.choose_eq_zero_of_lt (by omega : k < 2 * x)]
      simp
  rw [Finset.sum_congr rfl (fun k hk => by rw [hext k (Finset.mem_range.mp hk)])]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro j _
  have h := all_choose_two_pow n (2 * j)
  have hq : (Finset.range (n + 1)).sum (fun k => (Nat.choose n k : Rat) * (Nat.choose k (2 * j) : Rat))
      = (Nat.choose n (2 * j) : Rat) * 2 ^ (n - 2 * j) := by exact_mod_cast h
  calc (Finset.range (n + 1)).sum (fun k => (Nat.choose n k : Rat) * ((Nat.choose k (2 * j) : Rat)
      * (catalan j : Rat)))
      = (Finset.range (n + 1)).sum (fun k => (Nat.choose n k : Rat) * (Nat.choose k (2 * j) : Rat))
          * (catalan j : Rat) := by
        rw [Finset.sum_mul]
        apply Finset.sum_congr rfl
        intro k _
        ring
    _ = (Nat.choose n (2 * j) : Rat) * 2 ^ (n - 2 * j) * (catalan j : Rat) := by rw [hq]

/-- Step 32, every n
      inverse binomial transform, C(k + 1) -> M(n)
      step's own theorem: list A000108_1 -> list A001006, 40 terms -/
theorem all_step32_binomialInverse (n : Nat) :
    (Finset.range (n + 1)).sum (fun k => (-1 : Rat) ^ (n - k) * (Nat.choose n k : Rat) * (catalan
        (k + 1) : Rat))
      = motzkin n := by
  have h : forall k, (catalan (k + 1) : Rat) = (Finset.range (k + 1)).sum (fun i => (Nat.choose k i
      : Rat) * motzkin i) := by
    intro k
    rw [all_binom_motzkin k, all_touchard k]
  simp_rw [h]
  exact all_binv motzkin n

/-- Step 33, every n
      inverse binomial transform, M -> C(n / 2) (even n), 0 (odd n)
      step's own theorem: list A001006 -> list A126120, 40 terms -/
theorem all_step33_binomialInverse (n : Nat) :
    (Finset.range (n + 1)).sum (fun k => (-1 : Rat) ^ (n - k) * (Nat.choose n k : Rat) * motzkin k)
      = if n % 2 = 0 then (catalan (n / 2) : Rat) else 0 := by
  unfold motzkin
  have hext : forall k, k < n + 1 ->
      (Finset.range (k + 1)).sum (fun j => (Nat.choose k (2 * j) : Rat) * (catalan j : Rat))
        = (Finset.range (n + 1)).sum (fun j => (Nat.choose k (2 * j) : Rat) * (catalan j : Rat)) := by
    intro k hk
    apply Finset.sum_subset
    . intro x hx
      rw [Finset.mem_range] at hx
      rw [Finset.mem_range]
      omega
    . intro x hx hnx
      rw [Finset.mem_range] at hx hnx
      rw [Nat.choose_eq_zero_of_lt (by omega : k < 2 * x)]
      simp
  rw [Finset.sum_congr rfl (fun k hk => by rw [hext k (Finset.mem_range.mp hk)])]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  have hin : forall j, (Finset.range (n + 1)).sum
      (fun k => (-1 : Rat) ^ (n - k) * (Nat.choose n k : Rat) * ((Nat.choose k (2 * j) : Rat) *
          (catalan j : Rat)))
      = (if n = 2 * j then 1 else 0) * (catalan j : Rat) := by
    intro j
    rw [<- all_alt_choose_R n (2 * j), Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro k _
    ring
  rw [Finset.sum_congr rfl (fun j _ => hin j)]
  by_cases he : n % 2 = 0
  . have hn2 : n = 2 * (n / 2) := by omega
    simp only [he, ite_true]
    rw [Finset.sum_eq_single (n / 2)]
    . simp [hn2.symm]
    . intro b _ hb
      have hne : Ne n (2 * b) := by omega
      simp [hne]
    . intro hn
      rw [Finset.mem_range] at hn
      omega
  . simp only [he, ite_false]
    apply Finset.sum_eq_zero
    intro j _
    have hne : Ne n (2 * j) := by omega
    simp [hne]

/-! ### 5. Algebraic Atoms, Arbitrary Field: `e_k = [1; z^k - 1]`, `l_k = [0; (z^k - 1)/k] = k (e_k - 1)`, `m_k = l_k / e_k` -/

section Atoms
variable {K : Type*} [Field K]

/-- atom e_k = [1; z^k - 1]: 1 + 1/(z^k - 1) = z^k/(z^k - 1), every field, z^k ≠ 1 -/
theorem atom_e (z : K) (k : Nat) (h : Ne (z ^ k - 1) 0) :
    1 + 1 / (z ^ k - 1) = z ^ k / (z ^ k - 1) := by
  field_simp
  ring

/-- atom l_k = [0; (z^k - 1)/k] = k (e_k - 1), k ≠ 0, z^k ≠ 1 -/
theorem atom_l (z : K) (k : Nat) (hk : Ne (k : K) 0) (h : Ne (z ^ k - 1) 0) :
    1 / ((z ^ k - 1) / k) = k * (z ^ k / (z ^ k - 1) - 1) := by
  field_simp
  ring

/-- atom m_k = [0; z^k/k] = l_k / e_k, k ≠ 0, z ≠ 0, z^k ≠ 1 -/
theorem atom_m (z : K) (k : Nat) (hk : Ne (k : K) 0) (hz : Ne z 0) (h : Ne (z ^ k - 1) 0) :
    1 / (z ^ k / k) = (k / (z ^ k - 1)) / (z ^ k / (z ^ k - 1)) := by
  have hzk : Ne (z ^ k) 0 := pow_ne_zero k hz
  field_simp

end Atoms

/-! ### 6. Catalan's Division, Every k: `c = 1 + x c²`
      quotients `z - 1`, `(-1)^(k + 1) (z - 2)`
      kept remainder `(-1)^(k(k + 1)/2) x^(k + 1) c^(2k + 1)` -/

section CatalanDivision
variable {R : Type*} [CommRing R]

/-- remainder k
      r 0 = x c
      r (k + 1) = (-1)^(k + 1) x c² r k -/
def keptSeries (x c : R) : ℕ → R
  | 0 => x * c
  | k + 1 => (-1) ^ (k + 1) * x * c ^ 2 * keptSeries x c k

/-- Closed form
      r k = (-1)^(k(k + 1)/2) x^(k + 1) c^(2k + 1)
      every k -/
theorem all_keptSeries_closed (x c : R) (k : ℕ) :
    keptSeries x c k = (-1) ^ (k * (k + 1) / 2) * x ^ (k + 1) * c ^ (2 * k + 1) := by
  induction k with
  | zero => simp [keptSeries]
  | succ k ih =>
    have e : (k + 1) * (k + 1 + 1) / 2 = k * (k + 1) / 2 + (k + 1) := by
      rw [show (k + 1) * (k + 1 + 1) = k * (k + 1) + 2 * (k + 1) by ring,
        Nat.add_mul_div_left _ _ (by norm_num : 0 < 2)]
    rw [keptSeries, ih, e, pow_add]
    ring

/-- c = 1 + x c² => (1 - x) c - x² c³ = 1 -/
theorem catalan_first_identity (x c : R) (h : c = 1 + x * c ^ 2) :
    (1 - x) * c - x ^ 2 * c ^ 3 = 1 := by
  linear_combination (1 + x * c) * h

/-- c = 1 + x c² => (1 - 2x) c² - x² c⁴ = 1 -/
theorem catalan_step_identity (x c : R) (h : c = 1 + x * c ^ 2) :
    (1 - 2 * x) * c ^ 2 - x ^ 2 * c ^ 4 = 1 := by
  linear_combination (c + 1 + x * c ^ 2) * h

/-- Division 1
      x · 1 = (1 - x) r 0 + x r 1
      quotient z - 1 -/
theorem catalan_first_division (x c : R) (h : c = 1 + x * c ^ 2) :
    x * 1 = (1 - x) * keptSeries x c 0 + x * keptSeries x c 1 := by
  simp only [keptSeries]
  linear_combination (-x * (1 + x * c)) * h

/-- division k + 2: x r k = (-1)^(k + 1) (1 - 2x) r (k + 1) + x r (k + 2)
      quotient (-1)^(k + 1) (z - 2) -/
theorem all_catalan_division_step (x c : R) (h : c = 1 + x * c ^ 2) (k : ℕ) :
    x * keptSeries x c k =
      (-1) ^ (k + 1) * (1 - 2 * x) * keptSeries x c (k + 1) + x * keptSeries x c (k + 2) := by
  have hs : ((-1 : R) ^ (k + 1)) * (-1) ^ (k + 1) = 1 := by
    rw [← mul_pow]
    simp
  simp only [keptSeries]
  linear_combination (-x * keptSeries x c k * (c + 1 + x * c ^ 2)) * h
    + (-x * keptSeries x c k * ((1 - 2 * x) * c ^ 2 - x ^ 2 * c ^ 4)) * hs

end CatalanDivision

section CatalanSeries
open PowerSeries

/-- Catalan series, ℤ
      C = Σ catalan n Xⁿ -/
noncomputable def catalanZ : ℤ⟦X⟧ := PowerSeries.map (Nat.castRingHom ℤ) catalanSeries

/-- C = 1 + X C², ℤ -/
theorem catalanZ_eq : catalanZ = 1 + X * catalanZ ^ 2 := by
  have h := congrArg (PowerSeries.map (Nat.castRingHom ℤ)) catalanSeries_sq_mul_X_add_one
  simp only [map_add, map_mul, map_pow, map_one, map_X] at h
  unfold catalanZ
  linear_combination -h

/-- C(0) = 1 -/
theorem catalanZ_const : constantCoeff catalanZ = 1 := by
  rw [← coeff_zero_eq_constantCoeff_apply, catalanZ, coeff_map]
  simp

/-- Catalan
      kept remainder k = (-1)^(k(k + 1)/2) X^(k + 1) C^(2k + 1)
      every k -/
theorem all_catalan_kept (k : ℕ) :
    keptSeries X catalanZ k = (-1) ^ (k * (k + 1) / 2) * X ^ (k + 1) * catalanZ ^ (2 * k + 1) :=
  all_keptSeries_closed X catalanZ k

/-- Catalan
      quotients z - 1 -> (-1)^(k + 1) (z - 2)
      every k -/
theorem all_catalan_division (k : ℕ) :
    X * 1 = (1 - X) * keptSeries X catalanZ 0 + X * keptSeries X catalanZ 1 ∧
      X * keptSeries X catalanZ k = (-1) ^ (k + 1) * (1 - 2 * X) * keptSeries X catalanZ (k + 1) +
        X * keptSeries X catalanZ (k + 2) :=
  ⟨catalan_first_division X catalanZ catalanZ_eq, all_catalan_division_step X catalanZ catalanZ_eq k⟩

/-- r k, Catalan
      coefficient X^(k + 1) = (-1)^(k(k + 1)/2)
      coefficients X^i, i ≤ k: 0 -/
theorem all_catalan_kept_lead (k : ℕ) :
    coeff (k + 1) (keptSeries X catalanZ k) = (-1) ^ (k * (k + 1) / 2) ∧
      ∀ i ≤ k, coeff i (keptSeries X catalanZ k) = 0 := by
  have c1 : coeff 0 (catalanZ ^ (2 * k + 1)) = 1 := by
    rw [coeff_zero_eq_constantCoeff_apply, map_pow, catalanZ_const, one_pow]
  rw [all_keptSeries_closed]
  rcases Nat.even_or_odd (k * (k + 1) / 2) with he | ho
  · rw [he.neg_one_pow, he.neg_one_pow, one_mul]
    refine ⟨?_, fun i hi => ?_⟩
    · rw [coeff_X_pow_mul', Nat.sub_self, c1]
      split_ifs with hk
      · rfl
      · exact absurd le_rfl hk
    · rw [coeff_X_pow_mul']
      split_ifs with hk
      · exact absurd hk (by omega)
      · rfl
  · rw [ho.neg_one_pow, ho.neg_one_pow, neg_one_mul, neg_mul]
    refine ⟨?_, fun i hi => ?_⟩
    · rw [map_neg, coeff_X_pow_mul', Nat.sub_self, c1]
      split_ifs with hk
      · rfl
      · exact absurd le_rfl hk
    · rw [map_neg, neg_eq_zero, coeff_X_pow_mul']
      split_ifs with hk
      · exact absurd hk (by omega)
      · rfl

/-- C = Axiom Ś's fixed word: place −X, shift 1, crease: (C, 1) ↦ (1, 1 − X C)
      C (1 − X C) = 1: same value -/
theorem catalan_axiom_fixed :
    SunyaAxiom.Pair.crease (SunyaAxiom.Pair.shift 1 (SunyaAxiom.Pair.place (-X) (catalanZ, 1))) = (1, 1 - X * catalanZ) ∧
      catalanZ * (1 - X * catalanZ) = 1 := by
  refine ⟨?_, by linear_combination catalanZ_eq⟩
  show ((1 : ℤ⟦X⟧), -X * catalanZ + 1 * 1) = (1, 1 - X * catalanZ)
  congr 1
  ring

/-- division 1 = Axiom Ś's word: shift −(1 − X), crease
      remainder kept: (X, r 0) ↦ (r 0, X r 1) -/
theorem catalan_division_word_first :
    SunyaAxiom.Pair.crease (SunyaAxiom.Pair.shift (-(1 - X)) (X * 1, keptSeries X catalanZ 0)) =
      (keptSeries X catalanZ 0, X * keptSeries X catalanZ 1) := by
  have h := catalan_first_division X catalanZ catalanZ_eq
  show (keptSeries X catalanZ 0, X * 1 + -(1 - X) * keptSeries X catalanZ 0) = _
  congr 1
  linear_combination h

/-- division k + 2 = Axiom Ś's word: shift −(−1)^(k + 1) (1 − 2X), crease
      remainder kept (X r k, r (k + 1)) ↦ (r (k + 1), X r (k + 2)) -/
theorem all_catalan_division_word (k : ℕ) :
    SunyaAxiom.Pair.crease (SunyaAxiom.Pair.shift (-((-1) ^ (k + 1) * (1 - 2 * X)))
        (X * keptSeries X catalanZ k, keptSeries X catalanZ (k + 1))) =
      (keptSeries X catalanZ (k + 1), X * keptSeries X catalanZ (k + 2)) := by
  have h := all_catalan_division_step X catalanZ catalanZ_eq k
  show (keptSeries X catalanZ (k + 1),
    X * keptSeries X catalanZ k + -((-1) ^ (k + 1) * (1 - 2 * X)) * keptSeries X catalanZ (k + 1)) = _
  congr 1
  linear_combination h

end CatalanSeries

/-! ### 7. Catalan's Kept Remainders, Every k: remainder k's coefficient `X^(n + 1)` = `(-1)^(k(k + 1)/2) (2k + 1) C(2n, n - k) / (n + k + 1)` -/

section CatalanCoefficients
open PowerSeries

/-- ballot m s = C(2m + s, m) - C(2m + s, m + s + 1) -/
def ballot (m s : ℕ) : ℤ := (Nat.choose (2 * m + s) m : ℤ) - Nat.choose (2 * m + s) (m + s + 1)

/-- ballot 0 s = 1 -/
theorem ballot_zero (s : ℕ) : ballot 0 s = 1 := by
  rw [ballot, Nat.choose_eq_zero_of_lt (by omega : 2 * 0 + s < 0 + s + 1)]
  simp

/-- Pascal
      ballot (m + 1) 0 = ballot m 1 -/
theorem ballot_succ_zero (m : ℕ) : ballot (m + 1) 0 = ballot m 1 := by
  simp only [ballot]
  rw [show 2 * (m + 1) + 0 = 2 * m + 1 + 1 by ring, show m + 1 + 0 + 1 = m + 1 + 1 by ring,
    Nat.choose_succ_succ' (2 * m + 1) m, Nat.choose_succ_succ' (2 * m + 1) (m + 1)]
  push_cast
  ring

/-- Pascal
      ballot (m + 1) (s + 1) = ballot (m + 1) s + ballot m (s + 2) -/
theorem ballot_succ_succ (m s : ℕ) :
    ballot (m + 1) (s + 1) = ballot (m + 1) s + ballot m (s + 2) := by
  simp only [ballot]
  rw [show 2 * (m + 1) + (s + 1) = 2 * m + s + 2 + 1 by ring,
    show m + 1 + (s + 1) + 1 = m + s + 2 + 1 by ring, show 2 * (m + 1) + s = 2 * m + s + 2 by ring,
    show m + 1 + s + 1 = m + s + 2 by ring, show 2 * m + (s + 2) = 2 * m + s + 2 by ring,
    show m + (s + 2) + 1 = m + s + 2 + 1 by ring, Nat.choose_succ_succ' (2 * m + s + 2) m,
    Nat.choose_succ_succ' (2 * m + s + 2) (m + s + 2)]
  push_cast
  ring

/-- C = 1 + X C²: coefficient m + 1 -/
theorem catalanZ_coeff_succ (m : ℕ) :
    coeff (m + 1) (catalanZ ^ (0 + 1)) = coeff m (catalanZ ^ (1 + 1)) := by
  have h : catalanZ ^ (0 + 1) = 1 + X * catalanZ ^ (1 + 1) := by
    linear_combination catalanZ_eq
  rw [h, map_add, coeff_succ_X_mul, coeff_one]
  simp

/-- C^(s + 2) = C^(s + 1) + X C^(s + 3): coefficient m + 1 -/
theorem catalanZ_pow_coeff_succ (m s : ℕ) :
    coeff (m + 1) (catalanZ ^ (s + 1 + 1)) =
      coeff (m + 1) (catalanZ ^ (s + 1)) + coeff m (catalanZ ^ (s + 2 + 1)) := by
  have h : catalanZ ^ (s + 1 + 1) = catalanZ ^ (s + 1) + X * catalanZ ^ (s + 2 + 1) := by
    linear_combination catalanZ ^ (s + 1) * catalanZ_eq
  rw [h, map_add, coeff_succ_X_mul]

/-- C^(s + 1), coefficient m = ballot m s
      every m, s -/
theorem all_catalanZ_pow_coeff (m s : ℕ) :
    coeff m (catalanZ ^ (s + 1)) = ballot m s := by
  induction m generalizing s with
  | zero => rw [ballot_zero, coeff_zero_eq_constantCoeff_apply, map_pow, catalanZ_const, one_pow]
  | succ m ih =>
    induction s with
    | zero => rw [catalanZ_coeff_succ, ih 1, ballot_succ_zero]
    | succ s ihs => rw [catalanZ_pow_coeff_succ, ihs, ih (s + 2), ballot_succ_succ]

/-- C^(2k + 1), coefficient m: (m + 2k + 1) a = (2k + 1) C(2m + 2k, m)
      every m, k -/
theorem all_catalanZ_odd_pow_coeff (m k : ℕ) :
    ((m : ℤ) + 2 * k + 1) * coeff m (catalanZ ^ (2 * k + 1)) =
      (2 * k + 1) * (Nat.choose (2 * m + 2 * k) m : ℤ) := by
  rw [all_catalanZ_pow_coeff, ballot]
  cases m with
  | zero =>
    rw [Nat.choose_eq_zero_of_lt (by omega : 2 * 0 + 2 * k < 0 + 2 * k + 1)]
    simp
  | succ m =>
    have hs : Nat.choose (2 * (m + 1) + 2 * k) (m + 1 + 2 * k + 1) =
        Nat.choose (2 * (m + 1) + 2 * k) m := Nat.choose_symm_of_eq_add (by ring)
    have hr := Nat.choose_succ_right_eq (2 * (m + 1) + 2 * k) m
    rw [show 2 * (m + 1) + 2 * k - m = m + 2 * k + 2 by omega] at hr
    have hz : (Nat.choose (2 * (m + 1) + 2 * k) (m + 1) : ℤ) * ((m : ℤ) + 1) =
        (Nat.choose (2 * (m + 1) + 2 * k) m : ℤ) * ((m : ℤ) + 2 * k + 2) := by
      exact_mod_cast hr
    rw [hs]
    push_cast
    linear_combination hz

/-- remainder k, coefficient X^(m + k + 1): (m + 2k + 1) r = (-1)^(k(k + 1)/2) (2k + 1) C(2m + 2k, m)
      every m, k -/
theorem all_catalan_kept_coeff (m k : ℕ) :
    ((m : ℤ) + 2 * k + 1) * coeff (m + k + 1) (keptSeries X catalanZ k) =
      (-1) ^ (k * (k + 1) / 2) * ((2 * k + 1) * (Nat.choose (2 * m + 2 * k) m : ℤ)) := by
  rw [all_keptSeries_closed, mul_assoc, show m + k + 1 = m + (k + 1) by ring]
  rcases Nat.even_or_odd (k * (k + 1) / 2) with he | ho
  · rw [he.neg_one_pow, he.neg_one_pow, one_mul, one_mul, coeff_X_pow_mul, all_catalanZ_odd_pow_coeff]
  · rw [ho.neg_one_pow, ho.neg_one_pow, neg_one_mul, neg_one_mul, map_neg, coeff_X_pow_mul, mul_neg,
      all_catalanZ_odd_pow_coeff]

end CatalanCoefficients

end Origami

/-! # Elements -/

namespace PeriodicTable

/-! ## G. Carbon's address: closures' address, 2, 4 -/

/-- subshells (n, l), order (n + l, n), Madelung's rule: runs n + l = k, k < K
      run N + 1 ↔ N's partitions, parts 1, 2 (run_is_partitions) -/
def madelungTo (K : Nat) : List (Nat × Nat) :=
  (List.range K).flatMap fun k => (List.range (k + 1)).filterMap fun n => if k < 2 * n then some (n, k - n) else none

/-- First nine runs, 1s … 8s
      subshells, table's places -/
def madelung : List (Nat × Nat) := madelungTo 9

def fill : List (Nat × Nat) → Nat → List (Nat × Nat × Nat)
  | [], _ => []
  | (n, l) :: rest, z => (n, l, min z (2 * (2 * l + 1))) :: fill rest (z - min z (2 * (2 * l + 1)))

/-- Shell closures, restated
      Electrons.el_closures -/
def closes : List Nat := [2, 10, 18, 36, 54, 86, 118]

/-- z's valence
      distance, nearest closure (0 included): `Electrons.valence`, table's closures -/
def valence (z : Nat) : Nat := Electrons.valence closes z

/-- period N's length 2 a(N)², a(N) = ⌊N/2⌋ + 1 = N's partition count, parts ≤ 2 (1, 1, 2, 2, 3, 3, …)
      Madelung's runs regrouped -/
def periodLen (N : Nat) : Nat := 2 * (N / 2 + 1) ^ 2

/-- closures = running sums, periods' lengths -/
theorem closes_are_period_sums :
    (List.range 7).map (fun k => ((List.range (k + 1)).map fun i => periodLen (i + 1)).sum) = closes := by decide

/-- closures = `Electrons.closures`, order n + l ≤ 8
      `Electrons.el_closures`: same list, ℚ -/
theorem closes_are_order_closures :
    closes = Electrons.closures (Electrons.order 8) := by decide +kernel

/-- Element's period, position
      closures < Z, count + 1
      Z − last such closure -/
def seat (z : Nat) : Nat × Nat :=
  ((closes.filter fun c => decide (c < z)).length + 1, z - (closes.filter fun c => decide (c < z)).foldl max 0)

/-- carbon
      period 2, position 4
      silicon: period 3, position 4
      both valence 4 -/
theorem carbon_seat :
    seat 6 = (2, 4) ∧
    seat 14 = (3, 4) ∧
    valence 6 = 4 ∧
    valence 14 = 4 := by decide

/-- every element's valence = distance, nearest closure = min(j, L − j), L period's length, Z = 1 … 118 -/
theorem valence_from_seat : (List.range 118).all (fun i =>
    valence (i + 1) == min (seat (i + 1)).2 (periodLen (seat (i + 1)).1 - (seat (i + 1)).2)) = true := by decide +kernel

/-- 118 elements, 118 distinct (period, position) pairs -/
theorem seats_distinct :
    ((List.range 118).map fun i => seat (i + 1)).Nodup := by decide +kernel

/-! ## M. Periodic table's places: Madelung's blocks (n + l = k), periods 2 a(N)² states, closures' closed form
      Z ≤ 118 -/

/-- Madelung's block k
      subshells (k − l, l), l < k − l, n order, s subshell last -/
def block (k : Nat) : List (Nat × Nat) := ((List.range ((k + 1) / 2)).map fun l => (k - l, l)).reverse

/-- Madelung's run n + l = k = block k, every k: subshells, k < 2n, n rising = (k − l, l), l falling, last 0 -/
theorem madelung_run (k : Nat) :
    ((List.range (k + 1)).filterMap fun n => if k < 2 * n then some (n, k - n) else none) = block k := by
  have hs : k + 1 = (k / 2 + 1) + (k + 1) / 2 := by omega
  have h0 : (List.range (k / 2 + 1)).filterMap (fun n => if k < 2 * n then some (n, k - n) else none) = [] := by
    rw [List.filterMap_eq_nil_iff]
    intro n hn
    rw [List.mem_range] at hn
    simp [show ¬k < 2 * n by omega]
  have key : ∀ l : List ℕ, ((l.map (k / 2 + 1 + ·)).filterMap fun n => if k < 2 * n then some (n, k - n) else none) =
      l.map fun i => (k / 2 + 1 + i, k - (k / 2 + 1 + i)) := by
    intro l
    induction l with
    | nil => rfl
    | cons a l ih => simp [ih, show k < 2 * (k / 2 + 1 + a) by omega]
  rw [hs, List.range_add, List.filterMap_append, h0, List.nil_append, key, block]
  apply List.ext_getElem
  · simp
  · intro i hi1 hi2
    simp only [List.length_map, List.length_range, List.length_reverse] at hi1 hi2
    simp only [List.getElem_map, List.getElem_reverse, List.getElem_range, List.length_map, List.length_range, Prod.mk.injEq]
    constructor <;> omega

/-- section G's order = blocks, every run count K: first nine = 1s … 8s
      continues, block following block ((n + l, n) order, generated) -/
theorem madelung_is_blocks (K : Nat) :
    madelungTo K = (List.range K).flatMap block := by
  simp only [madelungTo, madelung_run]

/-- run n + l = N + 1 ↔ N's partitions, parts 1, 2: subshell (n, l) ↦ (n − l − 1 ones, l twos), l rising 0 … ⌊N/2⌋, every N -/
theorem run_is_partitions (N : Nat) :
    (block (N + 1)).reverse.map (fun p => (p.1 - p.2 - 1, p.2)) = (List.range (N / 2 + 1)).map (fun l => (N - 2 * l, l)) ∧
    ((List.range (N / 2 + 1)).map fun l => (N - 2 * l, l)).all (fun p => p.1 + 2 * p.2 = N) := by
  have h : (N + 1 + 1) / 2 = N / 2 + 1 := by omega
  refine ⟨?_, ?_⟩
  · rw [block, h, List.reverse_reverse, List.map_map]
    apply List.map_congr_left
    intro l hl
    rw [List.mem_range] at hl
    show (N + 1 - l - l - 1, l) = (N - 2 * l, l)
    congr 1
    omega
  · rw [List.all_eq_true]
    intro p hp
    obtain ⟨l, hl, rfl⟩ := List.mem_map.1 hp
    rw [List.mem_range] at hl
    show decide (N - 2 * l + 2 * l = N) = true
    simp only [decide_eq_true_eq]
    omega

/-- Subshell's states
      2(2l + 1) -/
def cap (p : Nat × Nat) : Nat := 2 * (2 * p.2 + 1)

/-- odd numbers' sums = squares: subshells l = 0 … m − 1 hold 2m² states, every m
      m = n: shell's 2n² -/
theorem odd_seats_square (m : Nat) :
    ((List.range m).map fun l => 2 * (2 * l + 1)).sum = 2 * m ^ 2 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    ring

/-- block k holds 2⌈k/2⌉² states, every k -/
theorem block_seats (k : Nat) :
    ((block k).map cap).sum = 2 * ((k + 1) / 2) ^ 2 := by
  simpa [block, cap, Function.comp_def] using odd_seats_square ((k + 1) / 2)

/-- block k + 1 less s subshell: (k − l, l + 1), l = ⌊k/2⌋ − 1 … 0 -/
def nonS (k : Nat) : List (Nat × Nat) := ((List.range (k / 2)).map fun l => (k - l, l + 1)).reverse

/-- Every block ends
      s subshell
      every k -/
theorem block_ends_on_s (k : Nat) : block (k + 1) = nonS k ++ [(k + 1, 0)] := by
  have h : (k + 1 + 1) / 2 = k / 2 + 1 := by omega
  rw [block, h, List.range_succ_eq_map]
  simp [nonS, Function.comp_def]

/-- period N
      shell N's s subshell, block N + 1 less s -/
def period (N : Nat) : List (Nat × Nat) := (N, 0) :: nonS N

/-- period N holds 2 a(N)² states, a(N) = ⌊N/2⌋ + 1, every N: section G's period length -/
theorem period_seats (N : Nat) : ((period N).map cap).sum = periodLen N := by
  have h1 := block_seats (N + 1)
  have h2 : (N + 1 + 1) / 2 = N / 2 + 1 := by omega
  rw [block_ends_on_s, h2, List.map_append, List.sum_append] at h1
  have h3 : (([(N + 1, 0)] : List (Nat × Nat)).map cap).sum = 2 := rfl
  rw [h3] at h1
  show cap (N, 0) + ((nonS N).map cap).sum = periodLen N
  rw [show cap (N, 0) = 2 from rfl, periodLen]
  omega

/-- every period, N ≥ 2, ends: own shell's p subshell (N, 1): last element completes p subshell, column 12 + 6 = 18 -/
theorem period_ends_on_p (N : Nat) (h : 2 ≤ N) :
    (period N).getLast? = some (N, 1) := by
  obtain ⟨m, hm⟩ : ∃ m, N / 2 = m + 1 := ⟨N / 2 - 1, by omega⟩
  simp [period, nonS, hm, List.range_succ_eq_map, List.getLast?_cons]

/-- states preceding shell N + 1's s subshell = N-th closure = running sum, periods' lengths, every N: order, closures count same periods -/
theorem s_opens_every_period (N : Nat) :
    (((List.range (N + 1)).flatMap block ++ (block (N + 1)).dropLast).map cap).sum =
      ((List.range N).map fun i => periodLen (i + 1)).sum := by
  induction N with
  | zero => decide
  | succ N ih =>
    have e1 : (List.range (N + 1 + 1)).flatMap block = (List.range (N + 1)).flatMap block ++ block (N + 1) := by
      rw [List.range_succ, List.flatMap_append]
      simp
    have e2 : ∀ k, (block (k + 1)).dropLast = nonS k := fun k => by rw [block_ends_on_s, List.dropLast_concat]
    have e3 : ((block (N + 1)).map cap).sum = ((nonS N).map cap).sum + 2 := by
      rw [block_ends_on_s, List.map_append, List.sum_append]
      rfl
    have e4 : 2 + ((nonS (N + 1)).map cap).sum = periodLen (N + 1) := period_seats (N + 1)
    have e5 : ((List.range (N + 1)).map fun i => periodLen (i + 1)).sum =
        ((List.range N).map fun i => periodLen (i + 1)).sum + periodLen (N + 1) := by
      rw [List.range_succ, List.map_append, List.sum_append]
      simp
    rw [e2, List.map_append, List.sum_append] at ih
    rw [e1, e2, List.append_assoc, List.map_append, List.sum_append, List.map_append, List.sum_append, e3, e5, ← e4]
    omega

/-- N-th closure = running sum, first N periods' lengths -/
def closing (N : Nat) : Nat := ((List.range N).map fun i => periodLen (i + 1)).sum

/-- closures, every period, closed form
      3 c(2k) + 6 = 2k(k + 1)(2k + 1) + 6(k + 1)², c(2k + 1) = c(2k) + 2(k + 1)² -/
theorem closures_closed_form (k : Nat) :
    3 * closing (2 * k) + 6 = 2 * k * (k + 1) * (2 * k + 1) + 6 * (k + 1) ^ 2 ∧
      closing (2 * k + 1) = closing (2 * k) + 2 * (k + 1) ^ 2 := by
  have step : ∀ n, closing (n + 1) = closing n + periodLen (n + 1) := fun n => by
    simp [closing, List.range_succ]
  have p1 : ∀ k, periodLen (2 * k + 1) = 2 * (k + 1) ^ 2 := fun k => by
    rw [periodLen, show (2 * k + 1) / 2 = k by omega]
  have p2 : ∀ k, periodLen (2 * k + 1 + 1) = 2 * (k + 2) ^ 2 := fun k => by
    rw [periodLen, show (2 * k + 1 + 1) / 2 = k + 1 by omega]
  refine ⟨?_, by rw [step, p1]⟩
  induction k with
  | zero => decide
  | succ k ih =>
    rw [show 2 * (k + 1) = 2 * k + 1 + 1 by ring, step, p2, step, p1]
    nlinarith [ih]

/-- closures, every period N
      3 c(N) = 4k³ + 12k² + 14k + 6r(k + 1)², k = ⌊N/2⌋, r = N mod 2 -/
theorem closures_continue (N : Nat) :
    3 * closing N = 4 * (N / 2) ^ 3 + 12 * (N / 2) ^ 2 + 14 * (N / 2) + 6 * (N % 2) * (N / 2 + 1) ^ 2 := by
  obtain ⟨k, rfl | rfl⟩ := Nat.even_or_odd' N
  · obtain ⟨h1, -⟩ := closures_closed_form k
    rw [show 2 * k / 2 = k by omega, show 2 * k % 2 = 0 by omega]
    nlinarith [h1]
  · obtain ⟨h1, h2⟩ := closures_closed_form k
    rw [show (2 * k + 1) / 2 = k by omega, show (2 * k + 1) % 2 = 1 by omega, h2]
    nlinarith [h1]

/-- Closed form's first instances
      periods hold 2, 8, 8, 18, 18, 32, 32, 50, 50 states
      closures continue, Z > 118: eighth 168, ninth 218 -/
theorem closures_first_nine : (List.range 9).map (fun i => periodLen (i + 1)) = [2, 8, 8, 18, 18, 32, 32, 50, 50] ∧
    (List.range 9).map (fun k => closing (k + 1)) = closes ++ [168, 218] := by decide

/-- Frame's reach
      order's first nine blocks, 120 states, subshells s | p | d | f
      block 9 opens (5, 4), first g subshell: 18 states > 16 columns -/
theorem frame_ends_at_g : (((List.range 9).flatMap block).map cap).sum = 120 ∧
    ((List.range 9).flatMap block).all (fun p => decide (p.2 ≤ 3)) = true ∧ (block 9).head? = some (5, 4) ∧ cap (5, 4) = 18 := by decide

/-- 1/α = p/q, lowest terms = (m² + n²)/(2mn), (m, n) = (1150813, 4199), fine-structure file
      numerator p -/
def alphaInvP : Nat := (1150813 ^ 2 + 4199 ^ 2) / 2

/-- denominator q = mn -/
def alphaInvQ : Nat := 1150813 * 4199

/-- largest z < hi, 4z²q² ≤ 3p²: bisection, lo (holds), hi (fails)
      fuel: halvings allowed -/
def edgeAux (p q : Nat) : Nat → Nat → Nat → Nat
  | 0, lo, _ => lo
  | f + 1, lo, hi =>
    if hi ≤ lo + 1 then lo
    else if 4 * ((lo + hi) / 2) ^ 2 * q ^ 2 ≤ 3 * p ^ 2 then edgeAux p q f ((lo + hi) / 2) hi else edgeAux p q f lo ((lo + hi) / 2)

/-- largest Z, γ₁ = √(1 − (Zα)²) ≥ 1/2: 4Z²q² ≤ 3p², 1/α = p/q
      bisection start: 0, p + 1 (fails)
      p halvings suffice -/
def zEdge : Nat := edgeAux alphaInvP alphaInvQ alphaInvP 0 (alphaInvP + 1)

/-- edge
      Z = 118: γ₁ ≥ 1/2 (Z = 118), not (Z = 119)
      γ₁ real, Zα < 1 (point-Coulomb Dirac 1s bound): Z ≤ 137, not Z = 138
      1/α = 662194096285/4832263787 -/
theorem table_edge : zEdge = 118 ∧ 4 * 118 ^ 2 * alphaInvQ ^ 2 ≤ 3 * alphaInvP ^ 2 ∧ 3 * alphaInvP ^ 2 < 4 * 119 ^ 2 * alphaInvQ ^ 2 ∧
    137 * alphaInvQ < alphaInvP ∧ alphaInvP < 138 * alphaInvQ ∧ alphaInvP = 662194096285 ∧ alphaInvQ = 4832263787 := by decide +kernel

/-- element's subshells, (n + l, n) order, each (n, l, e), e electrons, empty ones dropped -/
def subshells (z : Nat) : List (Nat × Nat × Nat) := (fill madelung z).filter fun (_, _, t) => decide (0 < t)

/-- electrons, subshells begun ≥ closure preceding z -/
def pastClosure (z : Nat) : Nat :=
  ((subshells z).foldl (fun (s : Nat × Nat) (c : Nat × Nat × Nat) =>
    (s.1 + c.2.2, if z - (seat z).2 ≤ s.1 then s.2 + c.2.2 else s.2)) (0, 0)).2

/-- each element, Z ≤ edge: all electrons placed
      electrons following closure preceding Z: count = position j -/
theorem electrons_seated : (List.range zEdge).all (fun i =>
    ((subshells (i + 1)).map fun c => c.2.2).sum == i + 1 && pastClosure (i + 1) == (seat (i + 1)).2) = true := by decide +kernel

/-- element's place (row, column)
      last subshell (n, l, e), period N -/
def place (z : Nat) : Nat × Nat :=
  match (subshells z).getLastD (0, 0, 0) with
  | (_, l, e) =>
    if l = 3 then ((seat z).1 + 2, 2 + e)
    else ((seat z).1, if l = 0 then (if z = closes.getD ((seat z).1 - 1) 0 then 18 else e) else if l = 1 then 12 + e else 2 + e)

/-- elements, Z ≤ edge: distinct places, every column 1 … 18 used, none > 18 -/
theorem places_distinct : ((List.range zEdge).map fun i => place (i + 1)).Nodup ∧
    (List.range zEdge).all (fun i => decide (1 ≤ (place (i + 1)).2 ∧ (place (i + 1)).2 ≤ 18)) = true ∧
    (List.range 18).all (fun c => (List.range zEdge).any fun i => (place (i + 1)).2 == c + 1) = true := by decide +kernel

/-- each closure, Z ≤ edge, helium 2 … oganesson 118: row's end, column 18 -/
theorem closures_in_column_18 :
    closes.all (fun c => (place c).2 == 18) = true := by decide +kernel

/-- Column 3, fourth–seventh rows
      exactly Z = 21, 39, 71, 103: order puts lutetium, lawrencium (not lanthanum, actinium) beneath yttrium -/
theorem group_three : ((List.range zEdge).map (· + 1)).filter (fun z => (place z).2 == 3 && decide (4 ≤ (place z).1 ∧ (place z).1 ≤ 7)) =
    [21, 39, 71, 103] := by decide +kernel

/-- f rows
      eighth: exactly Z = 57 … 70, lanthanum first
      ninth: exactly Z = 89 … 102, actinium first
      no lower row -/
theorem f_rows : ((List.range zEdge).map (· + 1)).filter (fun z => (place z).1 == 8) = List.range' 57 14 ∧
    ((List.range zEdge).map (· + 1)).filter (fun z => (place z).1 == 9) = List.range' 89 14 ∧
    (List.range zEdge).all (fun i => decide ((place (i + 1)).1 ≤ 9)) = true := by decide +kernel

/-- carbon
      (2, 14)
      silicon beneath: (3, 14) -/
theorem carbon_silicon_place :
    place 6 = (2, 14) ∧
    place 14 = (3, 14) := by decide +kernel

/-- input, compared last
      measured valences, hydrogen … carbon -/
def input_valences_H_to_C : List Nat := [1, 0, 1, 2, 3, 4]

/-- input, compared last
      iron's measured valences -/
def input_iron_valences : List Nat := [2, 3]

/-- distance, nearest closure
      hydrogen … carbon = measured
      departs: iron, period 4, position 8: 8, measured 2, 3, transition block -/
theorem valence_compared_last : (List.range 6).map (fun i => valence (i + 1)) = input_valences_H_to_C ∧
    seat 26 = (4, 8) ∧ valence 26 = 8 ∧ valence 26 ∉ input_iron_valences := by decide

/-! ## O. Sizes, lines: one-electron ion, nuclear charge Z, exact, ℚ -/

/-- level n, hartree
      −Z²/(2n²) -/
def ionLevel (Z : ℚ) (n : ℕ) : ℚ := -Z ^ 2 / (2 * (n : ℚ) ^ 2)

/-- line, level i -> level j, hartree: Z² (1/j² − 1/i²)/2 -/
def ionLine (Z : ℚ) (i j : ℕ) : ℚ := Z ^ 2 * (1 / (j : ℚ) ^ 2 - 1 / (i : ℚ) ^ 2) / 2

/-- line = level difference, every Z, every level pair -/
theorem line_is_level_difference (Z : ℚ) (i j : ℕ) :
    ionLine Z i j = ionLevel Z i - ionLevel Z j := by
  unfold ionLine ionLevel
  ring

/-- 0 < n < n', Z ≠ 0: −Z²/(2n²) < −Z²/(2n'²)
      run's tie: smaller n = lower level -/
theorem ionLevel_rises (Z : ℚ) (hZ : Z ≠ 0) (n n' : ℕ) (h0 : 0 < n) (h : n < n') :
    ionLevel Z n < ionLevel Z n' := by
  unfold ionLevel
  have hZ2 : 0 < Z ^ 2 := by positivity
  have hn : (0 : ℚ) < n := by exact_mod_cast h0
  have hnn : (n : ℚ) < n' := by exact_mod_cast h
  have hd : 2 * (n : ℚ) ^ 2 < 2 * (n' : ℚ) ^ 2 := by nlinarith
  rw [neg_div, neg_div, neg_lt_neg_iff]
  exact div_lt_div_of_pos_left hZ2 (by positivity) hd

/-- every ion's lines = hydrogen's * Z²: one pattern, scaled
      each tile's strip: same series -/
theorem lines_scale_Z_squared (Z : ℚ) (i j : ℕ) :
    ionLine Z i j = Z ^ 2 * ionLine 1 i j := by
  unfold ionLine
  ring

/-- Balmer-α / Lyman-α = 5/27, every Z ≠ 0 -/
theorem balmer_over_lyman (Z : ℚ) (hZ : Z ≠ 0) :
    ionLine Z 3 2 / ionLine Z 2 1 = 5 / 27 := by
  unfold ionLine
  field_simp
  ring

/-- Cut's true size
      shape (n, l), variable R = 2Zr/n, radius c => r = n c/(2Z) -/
def trueSize (n : ℕ) (c Z : ℚ) : ℚ := n * c / (2 * Z)

/-- helium's 1s = hydrogen's, exactly half size, every radius c ≠ 0 -/
theorem helium_half_hydrogen (c : ℚ) (hc : c ≠ 0) :
    trueSize 1 c 2 / trueSize 1 c 1 = 1 / 2 := by
  unfold trueSize
  field_simp

/-! ## P. Address map: element Z = 1 … 137, address (closures' address, N, j)
      spiral radius N − 1 + j/L, turn j/L
      hypergraph -/

/-- element z's period N
      first closure ≥ z -/
def periodOf (z : Nat) : Nat := ((List.range (z + 1)).find? fun N => decide (z ≤ closing N)).getD 0

/-- position j = z − preceding closure -/
def seatOf (z : Nat) : Nat := z - closing (periodOf z - 1)

/-- period's length L, 2 a(N)² -/
def lenOf (z : Nat) : Nat := periodLen (periodOf z)

/-- Closures' address, root mark ॐ omitted
      J-fraction word alone (closed word)
      fold list's copy, same line -/
def closuresAt : List String := ["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]

/-- Element's address, ॐ omitted
      closures' address, period N, position j -/
def address (z : Nat) : List String := closuresAt ++ [toString (periodOf z), toString (seatOf z)]

/-- spiral's radius, N − 1 + j/L, exact -/
def radius (z : Nat) : ℚ := (periodOf z : ℚ) - 1 + (seatOf z : ℚ) / (lenOf z : ℚ)

/-- spiral's turn, j/L mod 1, exact -/
def turn (z : Nat) : ℚ := Int.fract ((seatOf z : ℚ) / (lenOf z : ℚ))

/-- map's last element ⌊p/q⌋ = ⌊1/α⌋: last Z, Zα < 1 (section M's edge: real, Z ≤ 137; not Z = 138) -/
def zLast : Nat := alphaInvP / alphaInvQ

/-- turn = (position mod period's length) / period's length, every z -/
theorem turn_is_remainder (z : Nat) :
    turn z = ((seatOf z % lenOf z : ℕ) : ℚ) / (lenOf z : ℚ) :=
  Int.fract_div_natCast_eq_div_natCast_mod

/-- Statement decided, 1 … n
      holds, each z = 1 … n -/
theorem of_all_range {P : Nat → Prop} [DecidablePred P] (n : Nat) (h : (List.range n).all (fun i => decide (P (i + 1))) = true) :
    ∀ z, 1 ≤ z → z ≤ n → P z := by
  intro z h1 h2
  have := List.all_eq_true.mp h (z - 1) (List.mem_range.mpr (by omega))
  rw [show z - 1 + 1 = z by omega] at this
  exact of_decide_eq_true this

/-- every element, Z ≤ 137: address, position j = 1 … L: carbon: closures' address, 2, 4
      silicon: 3, 4
      Z = 137: 8, 19, period length 50. Z ≤ 118: (N, j) = section G's element ID -/
theorem address_map_places : zLast = 137 ∧ address 6 = closuresAt ++ ["2", "4"] ∧ address 14 = closuresAt ++ ["3", "4"] ∧
    address 137 = closuresAt ++ ["8", "19"] ∧
    lenOf 137 = 50 ∧ (List.range 137).all (fun i => decide (1 ≤ seatOf (i + 1) ∧ seatOf (i + 1) ≤ lenOf (i + 1))) = true ∧
    (List.range 118).all (fun i => (periodOf (i + 1), seatOf (i + 1)) == seat (i + 1)) = true := by decide +kernel

/-- radius rises, every step, Z = 1 … 137 -/
theorem spiral_steps :
    (List.range 136).all (fun i => decide (radius (i + 1) < radius (i + 1 + 1))) = true := by decide +kernel

/-- Z grows, radius grows
      Z < Z′ => radius Z < radius Z′, all 1 ≤ Z < Z′ ≤ 137
      hydrogen innermost, 1/2 (radius order; stair: hydrogen lowest) -/
theorem spiral_rises (a b : Nat) (ha : 1 ≤ a) (hab : a < b) (hb : b ≤ 137) :
    radius a < radius b := by
  have st := of_all_range (P := fun z => radius z < radius (z + 1)) 136 spiral_steps
  induction b with
  | zero => omega
  | succ b ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp hab with h | h
    · exact lt_trans (ih h (by omega)) (st b (by omega) (by omega))
    · subst h
      exact st a ha (by omega)

/-- turn 0 holds exactly closures, Z ≤ 137, helium … oganesson, each: radius N, period -/
theorem turn_zero_at_closures :
    (∀ z, 1 ≤ z → z ≤ 137 → (turn z = 0 ↔ z ∈ closes)) ∧
    closes.all (fun c => radius c == (periodOf c : ℚ)) = true := by
  refine ⟨fun z h1 h2 => ?_, by decide +kernel⟩
  rw [turn_is_remainder]
  revert z
  exact of_all_range (P := fun z => ((seatOf z % lenOf z : ℕ) : ℚ) / (lenOf z : ℚ) = 0 ↔ z ∈ closes) 137 (by decide +kernel)

/-- valence = turn's distance, closures' ray: L · min(turn, 1 − turn) = min(j, L − j), Z = 1 … 137 -/
theorem valence_is_turn_distance : ∀ z, 1 ≤ z → z ≤ 137 →
    (lenOf z : ℚ) * min (turn z) (1 - turn z) = ((min (seatOf z) (lenOf z - seatOf z) : ℕ) : ℚ) := by
  intro z h1 h2
  rw [turn_is_remainder]
  revert z
  exact of_all_range (P := fun z => (lenOf z : ℚ) * min (((seatOf z % lenOf z : ℕ) : ℚ) / (lenOf z : ℚ))
    (1 - ((seatOf z % lenOf z : ℕ) : ℚ) / (lenOf z : ℚ)) = ((min (seatOf z) (lenOf z - seatOf z) : ℕ) : ℚ)) 137 (by decide +kernel)

/-- mid-period positions j = L − j, Z ≤ 137: Z = 1, 6, 14, 27, 45, 70, 102, each turn 1/2
      carbon: radius 3/2, silicon: 5/2, both turn 1/2 -/
theorem mid_period_seats : ((List.range 137).map (· + 1)).filter (fun z => 2 * seatOf z == lenOf z) = [1, 6, 14, 27, 45, 70, 102] ∧
    ((List.range 137).map (· + 1)).all (fun z => 2 * seatOf z != lenOf z || turn z == 1 / 2) = true ∧
    radius 6 = 3 / 2 ∧ radius 14 = 5 / 2 ∧ turn 6 = 1 / 2 ∧ turn 14 = 1 / 2 := by
  simp only [turn_is_remainder]
  decide +kernel

/-- element z's hyperedges, (kind, value)
      period (0, N)
      nearest closure (1, c), both closures: mid-period position
      valence (2, min(j, L − j))
      position (3, j) -/
def hyperOf (z : Nat) : List (Nat × Nat) :=
  [(0, periodOf z)] ++
    (if 2 * seatOf z < lenOf z then [(1, closing (periodOf z - 1))] else if lenOf z < 2 * seatOf z then [(1, closing (periodOf z))]
      else [(1, closing (periodOf z - 1)), (1, closing (periodOf z))]) ++
    [(2, min (seatOf z) (lenOf z - seatOf z)), (3, seatOf z)]

/-- every element's hyperedges, Z ≤ map's last
      each repeated, member count -/
def allHyper : List (Nat × Nat) := (List.range zLast).flatMap fun i => hyperOf (i + 1)

/-- table = number, base 256: digit i = entry i
      entries < 256: 137 elements, 64 hyperedges -/
def table (l : List Nat) : Nat := l.foldr (fun a n => a + 256 * n) 0

/-- table's digit i -/
def digit (n i : Nat) : Nat := n / 256 ^ i % 256

/-- Kinds' tallies
      kind t's table: digit v = hyperedge (t, v)'s member count -/
def tallies : List Nat := [0, 1, 2, 3].map fun t => ((allHyper.filter fun k => k.1 == t).map fun k => 256 ^ k.2).sum

/-- Hyperedge's size
      member count -/
def sizeOf (k : Nat × Nat) : Nat := digit (tallies.getD k.1 0) k.2

/-- hyperedges, ≥ 2 elements, each once: kinds 0 … 3, values rising (values: tally's digits) -/
def hyperedges : List (Nat × Nat) :=
  [0, 1, 2, 3].flatMap fun t =>
    ((List.range (Nat.log2 (tallies.getD t 0) / 8 + 1)).filter fun v => 2 ≤ sizeOf (t, v)).map fun v => (t, v)

/-- 8 periods, 7 nearest closures, 17 valences, 32 positions join ≥ 2 elements: 64 hyperedges -/
theorem hyperedge_counts : [0, 1, 2, 3].map (fun t => (hyperedges.filter fun k => k.1 == t).length) = [8, 7, 17, 32] ∧
    hyperedges.length = 64 := by decide +kernel

/-- Element's degree, map
      hyperedges, ≥ 2 elements -/
def degOf (z : Nat) : Nat := ((hyperOf z).filter fun k => 2 ≤ sizeOf k).length

/-- each map incidence, hyperedge e (≥ 2 elements), member v: pair (|e| · deg v, element) -/
def incidences : List (Nat × Nat) :=
  (List.range zLast).flatMap fun i => ((hyperOf (i + 1)).filter fun k => 2 ≤ sizeOf k).map fun k => (sizeOf k * degOf (i + 1), i + 1)

/-- walk's scale K = lcm, |e| · deg v, all incidences -/
def walkK : Nat := (incidences.map Prod.fst).foldl Nat.lcm 1

/-- K = 1643241600 clears every denominator: K·M integer matrix, (K·M)_ef = Σ_(v ∈ e, f) K/(|e| · deg v)
      trace K·M = 26142201486 -/
theorem walk_scale : walkK = 1643241600 ∧ incidences.length = 551 ∧ incidences.all (fun c => walkK % c.1 == 0) = true ∧
    (incidences.map fun c => walkK / c.1).sum = 26142201486 := by decide +kernel

section Walk

variable {V E : Type} [Fintype V] [Fintype E] (mem : E → V → Prop) [∀ e v, Decidable (mem e v)]

/-- Hyperedge's size
      member count -/
def hsize (e : E) : ℕ := (Finset.univ.filter (mem e)).card

/-- Element's degree
      hyperedges holding element -/
def hdeg (v : V) : ℕ := (Finset.univ.filter fun e => mem e v).card

/-- walk M = D_e⁻¹ Hᵀ D_v⁻¹ H: hyperedge e -> member v, weight 1/|e|
      v -> hyperedge f holding v, weight 1/deg v -/
def hwalk (e f : E) : ℚ := ∑ v, if mem e v ∧ mem f v then 1 / ((hsize mem e : ℚ) * hdeg mem v) else 0

/-- walk's every row sum = 1, every hypergraph, map's 64 hyperedges included: K·M's row sums = K -/
theorem walk_rows (e : E) (he : 0 < hsize mem e) : ∑ f, hwalk mem e f = 1 := by
  have hs : (hsize mem e : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr he.ne'
  unfold hwalk
  rw [Finset.sum_comm]
  have inner : ∀ v, (∑ f, if mem e v ∧ mem f v then 1 / ((hsize mem e : ℚ) * hdeg mem v) else 0) =
      if mem e v then 1 / (hsize mem e : ℚ) else 0 := by
    intro v
    by_cases hv : mem e v
    · have hd : (hdeg mem v : ℚ) ≠ 0 :=
        Nat.cast_ne_zero.mpr (Finset.card_pos.mpr ⟨e, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hv⟩⟩).ne'
      simp only [hv, true_and, ite_true]
      rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
      change (hdeg mem v : ℚ) * _ = _
      field_simp
    · simp [hv]
  rw [Finset.sum_congr rfl fun v _ => inner v, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
  change (hsize mem e : ℚ) * _ = 1
  field_simp

/-- |e| · M_ef = |f| · M_fe, every hypergraph: D_e·M symmetric ⇒ M similar, symmetric matrix -/
theorem walk_balance (e f : E) :
    (hsize mem e : ℚ) * hwalk mem e f = hsize mem f * hwalk mem f e := by
  unfold hwalk
  rw [Finset.mul_sum, Finset.mul_sum]
  refine Finset.sum_congr rfl fun v _ => ?_
  by_cases h : mem e v ∧ mem f v
  · have pos : ∀ g, mem g v → (hsize mem g : ℚ) ≠ 0 := fun g hg =>
      Nat.cast_ne_zero.mpr (Finset.card_pos.mpr ⟨v, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hg⟩⟩).ne'
    have hd : (hdeg mem v : ℚ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (Finset.card_pos.mpr ⟨e, Finset.mem_filter.mpr ⟨Finset.mem_univ _, h.1⟩⟩).ne'
    have he := pos e h.1
    have hf := pos f h.2
    simp only [h.1, h.2, and_self, ite_true]
    field_simp
  · have h' : ¬(mem f v ∧ mem e v) := fun h' => h ⟨h'.2, h'.1⟩
    simp [h, h']

end Walk

/-- colours = first places: each signature -> first place, same signature -/
def relabel (sigs : List Nat) : List Nat := sigs.map fun x => sigs.findIdx (Nat.beq x)

/-- hyperedges, given kinds -/
def edgesOf (kinds : List Nat) : List (Nat × Nat) := hyperedges.filter fun k => kinds.contains k.1

/-- Places' tables, list es
      kind t's digit v = hyperedge (t, v)'s place -/
def placesOf (es : List (Nat × Nat)) : List Nat :=
  [0, 1, 2, 3].map fun t => ((es.zipIdx.filter fun p => p.1.1 == t).map fun p => p.2 * 256 ^ p.1.2).sum

/-- each element's hyperedges, same kinds, `edgesOf` places -/
def incOf (kinds : List Nat) : List (List Nat) :=
  (List.range zLast).map fun i => ((hyperOf (i + 1)).filter fun k => kinds.contains k.1 && 2 ≤ sizeOf k).map fun k =>
    digit ((placesOf (edgesOf kinds)).getD k.1 0) k.2

/-- Signature's colour field
      256 digits wide -/
def width : Nat := 256 ^ 256

/-- one colour-refinement round
      signature = number, field `width`
      digit k = count, colour k: element's hyperedges' colours
      hyperedge's: members' new colours -/
def refineStep (I : List (List Nat)) (st : List Nat × List Nat) : List Nat × List Nat :=
  let nz := relabel (List.zipWith (fun c es => c * width + (es.map fun e => 256 ^ digit (table st.2) e).sum) st.1 I)
  (nz, relabel (st.2.zipIdx.map fun p => p.1 * width +
    (List.zipWith (fun c es => (es.map fun e => 256 ^ c * width ^ e).sum) nz I).sum / width ^ p.2 % width))

/-- classes
      elements, colour = own place (colours = first places) -/
def classes (c : List Nat) : Nat := (c.zipIdx.filter fun p => p.1 == p.2).length

/-- refinement, stop
      colours repeat
      result: elements' classes (fuel: rounds allowed) -/
def refine (I : List (List Nat)) : Nat → List Nat × List Nat → Nat
  | 0, st => classes st.1
  | f + 1, st => if refineStep I st == st then classes st.1 else refine I f (refineStep I st)

/-- Colour refinement's element classes, hyperedges
      given kinds
      start: elements alike, each hyperedge: kind -/
def twins (kinds : List Nat) : Nat :=
  refine (incOf kinds) (zLast + 64) (List.replicate zLast 0, (edgesOf kinds).map Prod.fst)

/-- Position hyperedges omitted
      colour refinement leaves 70 classes, 137 elements
      included: 137: positions separate every element -/
theorem seats_part_the_elements :
    twins [0, 1, 2] = 70 ∧
    twins [0, 1, 2, 3] = 137 :=
  ⟨by decide +kernel, by decide +kernel⟩

/-- stair's screen point, (x, y), height h, lift's spinor pair (s, c)
      flat view (1, 0), lift 0: (x, y s + h c) -/
def proj (x y h s c : ℤ) : ℤ × ℤ := (x, y * s + h * c)

/-- lift keeps x, every lift, every camera
      flat spinor (1, 0): stair = flat spiral (x, y), every height -/
theorem stair_flat_at_zero (x y h s c : ℤ) :
    (proj x y h s c).1 = x ∧
    proj x y h 1 0 = (x, y) := by
  exact ⟨rfl, by simp [proj]⟩

/-! ## Q. Explored table: press, unexplored element z, opens crease = hyperedge holding z, period N
      explored = opened creases' union -/

/-- elements' periods, Z = 1 … 137 -/
def periods : List Nat := (List.range zLast).map fun i => periodOf (i + 1)

/-- period N's crease
      elements, period N -/
def crease (N : Nat) : List Nat := ((List.range zLast).map (· + 1)).filter fun z => periodOf z == N

/-- Explored elements, open creases
      periods Ns -/
def explored (Ns : List Nat) : List Nat := ((List.range zLast).map (· + 1)).filter fun z => Ns.contains (periodOf z)

/-- bit mask m's periods, N = 1 … 8 -/
def periodsIn (m : Nat) : List Nat := (List.range 8).filterMap fun i => if m / 2 ^ i % 2 == 1 then some (i + 1) else none

/-- crease N holds 2 a(N)² elements, N ≤ 7
      period 8: 137 − 118 = 19
      explored count = creases' counts' sum
      all eight 137 -/
theorem crease_counts : (List.range 7).all (fun i => (crease (i + 1)).length == periodLen (i + 1)) = true ∧ (crease 8).length = zLast - closing 7 ∧
    (crease 8).length = 19 ∧ (List.range 256).all (fun m => (periods.filter (periodsIn m).contains).length == ((periodsIn m).map fun N => (crease N).length).sum) = true ∧
    (explored [4]).length = 18 ∧ (explored [4, 1]).length = 20 ∧ (explored [4, 1, 2]).length = 28 ∧ (explored [1, 2, 3, 4, 5, 6, 7, 8]).length = 137 := by decide +kernel

/-! ## R. Gnomon squares: period N = square, side a(N) = ⌊N/2⌋ + 1
      subshell l = gnomon l, 2l + 1 cells
      cell = orbital, two states -/

/-- gnomons 1, 3, …, 2k − 1 fill k × k square
      every k -/
theorem gnomons_square (k : Nat) :
    ((List.range k).map fun l => 2 * l + 1).sum = k ^ 2 := by
  induction k with
  | zero => rfl
  | succ k ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
    ring

/-- period N's states are twice gnomons' cells, 2 a(N)² = 2 · Σ_{l < a(N)} (2l + 1), every N -/
theorem period_is_gnomons (N : Nat) :
    periodLen N = 2 * ((List.range (N / 2 + 1)).map fun l => 2 * l + 1).sum := by
  rw [gnomons_square, periodLen]

/-- gnomon l, path position p
      cell (col, row), bottom-left corner origin -/
def cellAt (l p : Nat) : Nat × Nat := if p ≤ l then (p, l) else (l, 2 * l - p)

/-- gnomons l < k: cells, path order -/
def gnomonCells (k : Nat) : List (Nat × Nat) := (List.range k).flatMap fun l => (List.range (2 * l + 1)).map (cellAt l)

/-- gnomons' paths tile k × k square, each cell once, gnomon l: cells max(col, row) = l, k = 1 … 5 (squares, periods ≤ 8) -/
theorem gnomon_tiles : (List.range 5).all (fun i => decide (gnomonCells (i + 1)).Nodup && (gnomonCells (i + 1)).length == (i + 1) ^ 2 &&
      (gnomonCells (i + 1)).all fun c => decide (c.1 < i + 1 ∧ c.2 < i + 1)) = true ∧
    (List.range 5).all (fun l => (List.range (2 * l + 1)).all fun p => max (cellAt l p).1 (cellAt l p).2 == l) = true := by decide

/-- element's subshells, Z ≤ eighth closure (runs n + l ≤ 9, 5g included), each (n, l, e), empty ones dropped -/
def subshellsTo (z : Nat) : List (Nat × Nat × Nat) := (fill (madelungTo 10) z).filter fun (_, _, t) => decide (0 < t)

/-- element z's orbital cell (period, l, path position p, half s): last subshell (n, l, e) -/
def orbitalOf (z : Nat) : Nat × Nat × Nat × Nat :=
  match (subshellsTo z).getLastD (0, 0, 0) with
  | (_, l, e) => (periodOf z, l, (e - 1) % (2 * l + 1), (e - 1) / (2 * l + 1))

/-- elements Z = 1 … 137, orbital cells -/
def orbitals : List (Nat × Nat × Nat × Nat × Nat) := (List.range zLast).map fun i => (i + 1, orbitalOf (i + 1))

/-- elements, square N, gnomon l, path position p, ascending: first electron, partner -/
def cellPair (N l p : Nat) : List Nat := (orbitals.filter fun o => o.2.1 == N && o.2.2.1 == l && o.2.2.2.1 == p).map Prod.fst

/-- square N's rows, top first
      cell (col, row) ∈ gnomon l = max(col, row)
      path position: col (top row), 2l − row (right column) -/
def squareOf (N : Nat) : List (List (List Nat)) :=
  (List.range (N / 2 + 1)).reverse.map fun r => (List.range (N / 2 + 1)).map fun c => cellPair N (max c r) (if r = max c r then c else 2 * max c r - r)

/-- Every element
      period's square, gnomon (l < a(N), p < 2l + 1, half 0 | 1)
      each cell ≤ 2
      squares hold 2, 8, 8, 18, 18, 32, 32, 19 -/
theorem orbital_cells : orbitals.all (fun o => decide (o.2.2.1 < o.2.1 / 2 + 1 ∧ o.2.2.2.1 < 2 * o.2.2.1 + 1 ∧ o.2.2.2.2 < 2)) = true ∧
    (List.range 8).all (fun i => (List.range ((i + 1) / 2 + 1)).all fun l => (List.range (2 * l + 1)).all fun p =>
      match cellPair (i + 1) l p with
      | [] => true
      | [_] => true
      | [a, b] => b == a + 2 * l + 1
      | _ => false) = true ∧
    (List.range 8).map (fun i => ((squareOf (i + 1)).map fun r => (r.map List.length).sum).sum) = [2, 8, 8, 18, 18, 32, 32, 19] := by decide +kernel

/-- Worked squares
      period 4 (3 × 3) Sc/Fe … Mn/Zn
      period 6 (4 × 4) La/Gd … Eu/Yb
      period 8 (5 × 5), Z ≤ 137, corner 119/120 -/
theorem worked_squares :
    squareOf 4 = [[[21, 26], [22, 27], [23, 28]], [[31, 34], [32, 35], [24, 29]], [[19, 20], [33, 36], [25, 30]]] ∧
    squareOf 6 = [[[57, 64], [58, 65], [59, 66], [60, 67]], [[71, 76], [72, 77], [73, 78], [61, 68]], [[81, 84], [82, 85], [74, 79], [62, 69]],
      [[55, 56], [83, 86], [75, 80], [63, 70]]] ∧
    squareOf 8 = [[[121, 130], [122, 131], [123, 132], [124, 133], [125, 134]], [[], [], [], [], [126, 135]], [[], [], [], [], [127, 136]],
      [[], [], [], [], [128, 137]], [[119, 120], [], [], [], [129]]] := by decide +kernel

end PeriodicTable

/-! # Addresses
ॐ address: parent address, one label. Label: J-fraction letters α₀, β₁, α₁, …, cut 6; `|`, Hankel-zero orders.
Theorem name: `fc_`, first 16 hex digits, SHA-256(address, UTF-8).
* Window: a(n0 + k) = a(n0) (J^k)_00, k < K; J: Jacobi matrix, diagonal α, superdiagonal 1, subdiagonal β.
* Void window: β_L = 0; generating function P/Q, x^K truncated; Q = x^L det(1/x - J).
* Hankel zeros: det(a(i + j)), i, j < k; zero orders ≤ last mark = marks.
* Zero crease: `Origami.division`'s word skips order k (quotient's degree ≥ 2) = Hankel zero, order k.
* Root: ॐ = ॐ.0.2, `Origami.root_is_axiom_unit`.
* Fold: fold(parents' terms) = head's terms. Division: `Origami.division`.
* Node: object = word(0/1, 1/0). Public row: hyperedge, tails nodes.
* Proofs: `decide +kernel`; Brahmagupta: `ring`; mediant rows: induction. -/

namespace Address

open Origami (polyAdd polyMul)

/-! ## 1. Moments -/

/-- J-fraction's first K terms, al.length levels
      `0_0_Sunya.lean`'s steps (crease, shift, place), start 0 = J̇(1/0)
      pair (`Series.jpair`), read (`Series.read`) -/
def mom (al be : List Rat) (K : Nat) : List Rat := SunyaAxiom.Series.read (SunyaAxiom.Series.jpair al be al.length) K

/-! ## 2. Windows -/

/-! ## 3. Void windows -/

/-- det(x - J_L), low degree first
      `0_0_Sunya.lean`'s steps' denominator, al.length levels (crease, shift, place), start 0 = J̇(1/0) -/
def charp (al be : List Rat) : List Rat := SunyaAxiom.Series.trim (SunyaAxiom.Series.jpair al be al.length).2

/-- Trailing zeros dropped
      `0_0_Sunya.lean`'s series model -/
def trim (p : List Rat) : List Rat := SunyaAxiom.Series.trim p

/-! ## 4. Hankel zeros -/

/-- determinant, fraction-free elimination
      pivot = first row, nonzero head
      other rows (p x - h y)/q, exact, q previous pivot
      sign: row swaps -/
def detGo : Nat → List (List Int) → Int → Int → Int
  | 0, _, q, s => s * q
  | n + 1, m, q, s =>
    match m.findIdx? (fun r => r.headD 0 != 0) with
    | none => if m.isEmpty then s * q else 0
    | some i =>
      detGo n ((m.eraseIdx i).map fun r =>
          (r.tail.zip (m.getD i []).tail).map fun x => ((m.getD i []).headD 0 * x.1 - r.headD 0 * x.2) / q)
        ((m.getD i []).headD 0) (if i % 2 = 0 then s else -s)

/-- Hankel determinant, order k
      det(a(i + j)), i, j < k -/
def hdet (a : List Int) (k : Nat) : Int :=
  detGo k ((List.range k).map fun i => (List.range k).map fun j => a.getD (i + j) 0) 1 1

/-- Small check
      det [[1, 2], [3, 4]] = -2
      det [[0, 1], [1, 0]] = -1 -/
theorem det_small :
    detGo 2 [[1, 2], [3, 4]] 1 1 = -2 ∧
    detGo 2 [[0, 1], [1, 0]] 1 1 = -1 := by decide +kernel

/-- Orders reached
      quotients' degrees, running sums -/
def reached (qs : List (List Rat)) : List Nat :=
  (qs.foldl (fun (st : List Nat × Nat) q => (st.1 ++ [st.2 + (q.length - 1)], st.2 + (q.length - 1))) ([], 0)).1

/-- orders ≤ n skipped: quotient's degree ≥ 2 = zero crease -/
def skipped (qs : List (List Rat)) (n : Nat) : List Nat :=
  ((List.range n).map (· + 1)).filter fun k => !(reached qs).contains k

/-- ॐ.1.1,1,0,0|3
      32 label terms -/
def fc_425a21ed7ad84152_terms : List Int := [1, 1, 2, 3, 5, 7, 11, 15, 22, 30, 42, 56, 77, 101, 135,
    176, 231, 297, 385, 490, 627, 792, 1002, 1255, 1575, 1958, 2436, 3010, 3718, 4565, 5604, 6842]
/-- ॐ.2,-1,0.1,1,0,0|3
      Hankel determinant = 0, orders 3
      no other order ≤ 3 -/
theorem fc_3846c615de7c14f3_zeros :
    ((List.range 3).map (· + 1)).filter (fun k => hdet fc_425a21ed7ad84152_terms k == 0) = [3] := by
  decide +kernel

/-- ॐ.1.1,1,0,0|3
      Hankel determinant = 0, orders 3
      no other order ≤ 3 -/
alias fc_425a21ed7ad84152_zeros := fc_3846c615de7c14f3_zeros

/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6
      32 label terms -/
def fc_a58ca771106530ff_terms : List Int := [1, 1, 2, 3, 5, 7, 11, 15, 22, 30, 41, 54, 73, 94, 123,
    157, 201, 252, 318, 393, 488, 598, 732, 887, 1076, 1291, 1549, 1845, 2194, 2592, 3060, 3589]
/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6
      Hankel determinant = 0, orders 3, 6
      no other order ≤ 6 -/
theorem fc_a58ca771106530ff_zeros :
    ((List.range 6).map (· + 1)).filter (fun k => hdet fc_a58ca771106530ff_terms k == 0) = [3, 6] := by
  decide +kernel

/-- ॐ.1,1,0,-1,1,-1….1,1,0,0|3,6.1,1,0,0|3
      Hankel determinant = 0, orders 3
      no other order ≤ 3 -/
alias fc_51407692203cc330_zeros := fc_3846c615de7c14f3_zeros

/-- ॐ.0,1,0.1,0|2,4,5
      32 label terms -/
def fc_91e24b7055219c37_terms : List Int := [1, 1, 1, 2, 2, 3, 4, 5, 6, 8, 10, 12, 15, 18, 22, 27,
    32, 38, 46, 54, 64, 76, 89, 104, 122, 142, 165, 192, 222, 256, 296, 340]
/-- ॐ.0,3,0,-4/3,0,1/3….1,0|2,4,5
      Hankel determinant = 0, orders 2, 4, 5
      no other order ≤ 5 -/
theorem fc_42e24c4306baef14_zeros :
    ((List.range 5).map (· + 1)).filter (fun k => hdet fc_91e24b7055219c37_terms k == 0) = [2, 4, 5] := by
  decide +kernel

/-- ॐ.0,1,0.1,0|2,4,5
      Hankel determinant = 0, orders 2, 4, 5
      no other order ≤ 5 -/
alias fc_91e24b7055219c37_zeros := fc_42e24c4306baef14_zeros

/-- ॐ.1,0|2,3,5
      32 label terms -/
def fc_618426fff905e8ff_terms : List Int := [1, 1, 1, 1, 2, 1, 1, 3, 3, 1, 1, 4, 6, 4, 1, 1, 5, 10,
    10, 5, 1, 1, 6, 15, 20, 15, 6, 1, 1, 7, 21, 35]
/-- ॐ.1,0|2,3,5
      Hankel determinant = 0, orders 2, 3, 5
      no other order ≤ 5 -/
theorem fc_618426fff905e8ff_zeros :
    ((List.range 5).map (· + 1)).filter (fun k => hdet fc_618426fff905e8ff_terms k == 0) = [2, 3, 5] := by
  decide +kernel

/-- ॐ.(0,1).1,0|2,3
      32 label terms -/
def fc_acd5a1c54cd23304_terms : List Int := [1, 1, 1, 1, 3, 1, 1, 6, 6, 1, 1, 10, 20, 10, 1, 1, 15,
    50, 50, 15, 1, 1, 21, 105, 175, 105, 21, 1, 1, 28, 196, 490]
/-- ॐ.(0,1).1,0|2,3
      Hankel determinant = 0, orders 2, 3
      no other order ≤ 3 -/
theorem fc_acd5a1c54cd23304_zeros :
    ((List.range 3).map (· + 1)).filter (fun k => hdet fc_acd5a1c54cd23304_terms k == 0) = [2, 3] := by
  decide +kernel

/-- ॐ.1,0|2,3,5.1,0|2,3
      Hankel determinant = 0, orders 2, 3
      no other order ≤ 3 -/
alias fc_02ba68339ddf206f_zeros := fc_acd5a1c54cd23304_zeros

/-- ॐ.1,0|2,3,5.1,0|2,6
      32 label terms -/
def fc_0e04cd616d5645f4_terms : List Int := [1, 1, 1, 2, 4, 8, 17, 37, 82, 185, 423, 978, 2283,
    5373, 12735, 30372, 72832, 175502, 424748, 1032004, 2516347, 6155441, 15101701, 37150472,
    91618049, 226460893, 560954047, 1392251012, 3461824644, 8622571758, 21511212261, 53745962199]
/-- ॐ.1,0|2,3,5.1,0|2,6
      Hankel determinant = 0, orders 2, 6
      no other order ≤ 6 -/
theorem fc_0e04cd616d5645f4_zeros :
    ((List.range 6).map (· + 1)).filter (fun k => hdet fc_0e04cd616d5645f4_terms k == 0) = [2, 6] := by
  decide +kernel

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2: 32 label terms -/
def fc_517788a1087624d4_terms : List Int := [1, 1, 1, 2, 4, 8, 17, 39, 89, 211, 507, 1238, 3057,
    7639, 19241, 48865, 124906, 321198, 830219, 2156010, 5622109, 14715813, 38649152, 101821927,
    269010485, 712566567, 1891993344, 5034704828, 13425117806, 35866550869, 95991365288,
    257332864506]
/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2: Hankel determinant = 0, orders 2
      no other order ≤ 2 -/
theorem fc_517788a1087624d4_zeros :
    ((List.range 2).map (· + 1)).filter (fun k => hdet fc_517788a1087624d4_terms k == 0) = [2] := by
  decide +kernel

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2.1,0|2,3: 32 label terms -/
def fc_d0f56bc9f95fb106_terms : List Int := [1, 1, 1, 1, 2, 3, 5, 9, 18, 35, 75, 159, 355, 802,
    1858, 4347, 10359, 24894, 60523, 148284, 366319, 910726, 2278658, 5731580, 14490245, 36797588,
    93839412, 240215803, 617105614, 1590507121, 4111846763, 10660307791]
/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2.1,0|2,3: Hankel determinant = 0, orders 2, 3
      no other order ≤ 3 -/
theorem fc_d0f56bc9f95fb106_zeros :
    ((List.range 3).map (· + 1)).filter (fun k => hdet fc_d0f56bc9f95fb106_terms k == 0) = [2, 3] := by
  decide +kernel

/-- ॐ.2,-1,0.1,2,5,12,9,30….1,1,-2,0|3
      32 label terms -/
def fc_56fd90302f35a5b6_terms : List Int := [1, 1, 2, 1, 5, 6, 3, 1, 14, 28, 28, 20, 10, 4, 1, 42,
    120, 180, 195, 165, 117, 70, 35, 15, 5, 1, 132, 495, 990, 1430, 1650, 1617]
/-- ॐ.2,-1,0.1,2,5,12,9,30….1,1,-2,0|3
      Hankel determinant = 0, orders 3
      no other order ≤ 3 -/
theorem fc_56fd90302f35a5b6_zeros :
    ((List.range 3).map (· + 1)).filter (fun k => hdet fc_56fd90302f35a5b6_terms k == 0) = [3] := by
  decide +kernel

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.-1×-2,-7,26/7,-4/49,79/7,-126|5,6…: 32 label terms -/
def fc_0ac4d1c5bdd69d45_terms : List Int := Alkanes.A042944.take 32
/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.-1×-2,-7,26/7,-4/49,79/7,-126|5,6…: Hankel determinant = 0, orders 5, 6
      no other order ≤ 6 -/
theorem fc_0ac4d1c5bdd69d45_zeros :
    ((List.range 6).map (· + 1)).filter (fun k => hdet fc_0ac4d1c5bdd69d45_terms k == 0) = [5, 6] := by
  decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3: 32 label terms -/
def fc_027a2919a0af532a_terms : List Int := [2, 3, 4, 5, 6, 5, 7, 6, 8, 8, 9, 10, 10, 8, 11, 10, 11,
    13, 10, 12, 14, 15, 13, 15, 16, 13, 14, 16, 17, 13, 14, 16]
/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3: Hankel determinant = 0, orders 3
      no other order ≤ 3 -/
theorem fc_027a2919a0af532a_zeros :
    ((List.range 3).map (· + 1)).filter (fun k => hdet fc_027a2919a0af532a_terms k == 0) = [3] := by
  decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3: 32 label terms -/
def fc_0b48b08728bd58d6_terms : List Int := [1, 2, 1, 2, 1, 4, 2, 5, 3, 5, 4, 1, 3, 7, 4, 7, 6, 2,
    9, 7, 1, 2, 8, 4, 1, 10, 9, 5, 2, 12, 11, 9]
/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3: Hankel determinant = 0, orders 3
      no other order ≤ 3 -/
theorem fc_0b48b08728bd58d6_zeros :
    ((List.range 3).map (· + 1)).filter (fun k => hdet fc_0b48b08728bd58d6_terms k == 0) = [3] := by
  decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3.0×|1: 32 label terms -/
def fc_bc4fc2c36e9665a4_terms : List Int := [0, 1, 2, 4, 5, 8, 9, 10, 13, 16, 17, 18, 20, 25, 26,
    29, 32, 34, 36, 37, 40, 41, 45, 49, 50, 52, 53, 58, 61, 64, 65, 68]
/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3.0×|1: Hankel determinant = 0, orders 1
      no other order ≤ 1 -/
theorem fc_bc4fc2c36e9665a4_zeros :
    ((List.range 1).map (· + 1)).filter (fun k => hdet fc_bc4fc2c36e9665a4_terms k == 0) = [1] := by
  decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3.1,0|2,3: Hankel determinant = 0, orders 2, 3
      no other order ≤ 3 -/
alias fc_7d405b3a0e77e4bf_zeros := fc_acd5a1c54cd23304_zeros

/-- ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025….0×|1,2,3,4,5,6: 32 label terms -/
def fc_1a38ea1ac203827a_terms : List Int := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -3, -5, 7, 0, 9, 0,
    -11, 0, 0, 13, 0, -15, 0, 0, 0, 0, -17, 0, 19, 0, 0]
/-- ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025….0×|1,2,3,4,5,6: Hankel determinant = 0, orders 1, 2, 3, 4, 5, 6
      no other order ≤ 6 -/
theorem fc_1a38ea1ac203827a_zeros :
    ((List.range 6).map (· + 1)).filter (fun k => hdet fc_1a38ea1ac203827a_terms k == 0) = [1, 2, 3, 4, 5, 6] := by
  decide +kernel

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….1.1.1,0|2,6: Hankel determinant = 0, orders 2, 6
      no other order ≤ 6 -/
alias fc_ce76232da9c3d2fe_zeros := fc_0e04cd616d5645f4_zeros

/-- ॐ.1.1,(1,2).2,0|2,5
      32 label terms -/
def fc_ac46834c855d5ae2_terms : List Int := [1, 2, 4, 9, 23, 65, 197, 626, 2056, 6918, 23714, 82500,
    290512, 1033412, 3707852, 13402697, 48760367, 178405157, 656043857, 2423307047, 8987427467,
    33453694487, 124936258127, 467995871777, 1757900019101, 6619846420553, 24987199492705,
    94520750408709, 358268702159069, 1360510918810437, 5175497420902741, 19720133460129650]
/-- ॐ.1.1,(1,2).2,0|2,5
      Hankel determinant = 0, orders 2, 5
      no other order ≤ 5 -/
theorem fc_ac46834c855d5ae2_zeros :
    ((List.range 5).map (· + 1)).filter (fun k => hdet fc_ac46834c855d5ae2_terms k == 0) = [2, 5] := by
  decide +kernel

/-- ॐ.1,0|2,3,5.2,2,(2,1).3,0|2,5
      32 label terms -/
def fc_dbe82fe9083facd9_terms : List Int := [1, 3, 9, 29, 99, 351, 1275, 4707, 17577, 66197, 250953,
    956385, 3660541, 14061141, 54177741, 209295261, 810375651, 3143981871, 12219117171, 47564380971,
    185410909791, 723668784231, 2827767747951, 11061198475551, 43308802158651, 169719408596403,
    665637941544507, 2612577367192619, 10261267967953059, 40328534467494099, 158593116032355523,
    624021469287616611]
/-- ॐ.1,0|2,3,5.2,2,(2,1).3,0|2,5
      Hankel determinant = 0, orders 2, 5
      no other order ≤ 5 -/
theorem fc_dbe82fe9083facd9_zeros :
    ((List.range 5).map (· + 1)).filter (fun k => hdet fc_dbe82fe9083facd9_terms k == 0) = [2, 5] := by
  decide +kernel

/-- ॐ.1.1,(1,2).-1×3,0|2,5: 32 label terms -/
def fc_2c87dfbdecacc530_terms : List Int := [-1, -3, -9, -28, -90, -297, -1001, -3432, -11934,
    -41990, -149226, -534888, -1931540, -7020405, -25662825, -94287120, -347993910, -1289624490,
    -4796857230, -17902146600, -67016296620, -251577050010, -946844533674, -3572042254128,
    -13505406670700, -51166197843852, -194214400834356, -738494264901008, -2812744285440936,
    -10729649537134605, -40989428837821289, -156802065535194912]
/-- ॐ.1.1,(1,2).-1×3,0|2,5: Hankel determinant = 0, orders 2, 5
      no other order ≤ 5 -/
theorem fc_2c87dfbdecacc530_zeros :
    ((List.range 5).map (· + 1)).filter (fun k => hdet fc_2c87dfbdecacc530_terms k == 0) = [2, 5] := by
  decide +kernel

/-- ॐ.1.1,(1,2).-1×5,-5,0,0|3: 32 label terms -/
def fc_7104821ac067b336_terms : List Int := [-1, -5, -20, -75, -275, -1001, -3640, -13260, -48450,
    -177650, -653752, -2414425, -8947575, -33266625, -124062000, -463991880, -1739969550,
    -6541168950, -24647883000, -93078189750, -352207870014, -1335293573130, -5071418015120,
    -19293438101000, -73514652074500, -280531912316292, -1072007803888560, -4101918749601365,
    -15715143261459775, -60278571820325425, -231469715790049632, -889789498870352080]
/-- ॐ.1.1,(1,2).-1×5,-5,0,0|3: Hankel determinant = 0, orders 3
      no other order ≤ 3 -/
theorem fc_7104821ac067b336_zeros :
    ((List.range 3).map (· + 1)).filter (fun k => hdet fc_7104821ac067b336_terms k == 0) = [3] := by
  decide +kernel

/-- ॐ.1.1,(1,2).7,-14,-1/2,-1/4,1/2,0|4
      32 label terms -/
def fc_96abc2975683e048_terms : List Int := [1, 7, 35, 154, 637, 2548, 9996, 38760, 149226, 572033,
    2187185, 8351070, 31865925, 121580760, 463991880, 1771605360, 6768687870, 25880277150,
    99035193894, 379300783092, 1453986335186, 5578559816632, 21422369201800, 82336410323440,
    316729578421620, 1219408876923237, 4698561476816109, 18118635760271270, 69923143311577493,
    270048001755057904, 1043699033810088656, 4036581322613551712]
/-- ॐ.1.1,(1,2).7,-14,-1/2,-1/4,1/2,0|4
      Hankel determinant = 0, orders 4
      no other order ≤ 4 -/
theorem fc_96abc2975683e048_zeros :
    ((List.range 4).map (· + 1)).filter (fun k => hdet fc_96abc2975683e048_terms k == 0) = [4] := by
  decide +kernel

/-- ॐ.1.1,(1,2).9,-27,-10/9,-73/81,460/657,-243/5329|5…: 32 label terms -/
def fc_570f2062aaa24ff0_terms : List Int := [1, 9, 54, 273, 1260, 5508, 23256, 95931, 389367,
    1562275, 6216210, 24582285, 96768360, 379629720, 1485507600, 5801732460, 22626756594,
    88152205554, 343176898988, 1335293573130, 5193831553416, 20198233818840, 78542105700240,
    305417807763705, 1187735919081075, 4619594057037687, 17970728529575178, 69923143311577493,
    272133314509923216, 1059393756123022320, 4125297395638025376, 16068698726557792392]
/-- ॐ.1.1,(1,2).9,-27,-10/9,-73/81,460/657,-243/5329|5…: Hankel determinant = 0, orders 5
      no other order ≤ 5 -/
theorem fc_570f2062aaa24ff0_zeros :
    ((List.range 5).map (· + 1)).filter (fun k => hdet fc_570f2062aaa24ff0_terms k == 0) = [5] := by
  decide +kernel

/-- ॐ.1.1,(1,2).-1×11,-44,-7/4,-29/16,79/116,-236/841|6…: 32 label terms -/
def fc_f78a6082a6541fd7_terms : List Int := [-1, -11, -77, -440, -2244, -10659, -48279, -211508,
    -904475, -3798795, -15737865, -64512240, -262256280, -1059111900, -4254603804, -17018415216,
    -67837293986, -269638992062, -1069258071970, -4232010895376, -16723268860760, -65997186039785,
    -260170725132045, -1024713341952300, -4032978938683695, -15863050492155867, -62363884575190737,
    -245079125348117984, -962810849581892080, -3781522612668189928, -14849393674136062888,
    -58302688527022698528]
/-- ॐ.1.1,(1,2).-1×11,-44,-7/4,-29/16,79/116,-236/841|6…: Hankel determinant = 0, orders 6
      no other order ≤ 6 -/
theorem fc_f78a6082a6541fd7_zeros :
    ((List.range 6).map (· + 1)).filter (fun k => hdet fc_f78a6082a6541fd7_terms k == 0) = [6] := by
  decide +kernel

/-! ## 5. Address law
Public rows; unpublished tails omitted. -/

/-- rows
      (address, tails, parent first; carrying tails)
      address: labels, root mark omitted
      328 public rows -/
def rows : List (List String × List (List String) × List (List String)) := [
    (["0", "1"], [["0"]], [["0"]]), (["0", "2"], [["0"]], [["0"]]), (["0", "3"], [["0"]], [["0"]]),
    (["0", "4"], [["0"]], [["0"]]), (["0", "5"], [["0"]], [["0"]]), (["1"], [[]], [[]]),
    (["1", "2,-1,0"], [["1"]], [["1"]]), (["2,-1,0", "1,1,0,0|3"], [["2,-1,0"]], [["2,-1,0"]]),
    (["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…"], [["1", "1,1,0,0|3"]], [["1", "1,1,0,0|3"]]),
    (["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…", "2,-1,0"], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…"]], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…"]]),
    (["2,-1,0", "3,-3,-1/3,-1/9,1/3"], [["2,-1,0"]], [["2,-1,0"]]),
    (["3,-3,-1/3,-1/9,1/3", "4,-6,-2/3,-5/18,4/15,-3/50…"], [["3,-3,-1/3,-1/9,1/3"]], [["3,-3,-1/3,-1/9,1/3"]]),
    (["4,-6,-2/3,-5/18,4/15,-3/50…", "5,-10,-1,-1/2,1/5,-7/50…"], [["4,-6,-2/3,-5/18,4/15,-3/50…"]], [["4,-6,-2/3,-5/18,4/15,-3/50…"]]),
    (["1", "1,1,-1,-1,1"], [["1"]], [["1"]]),
    (["1,1,-1,-1,1", "1,1,0,-1,1,-1…"], [["1,1,-1,-1,1"]], [["1,1,-1,-1,1"]]),
    (["1,1,0,-1,1,-1…", "1,1,0,0|3,6"], [["1,1,0,-1,1,-1…"]], [["1,1,0,-1,1,-1…"]]),
    (["1,1,0,-1,1,-1…", "1,1,0,0|3,6", "1,1,0,0|3"], [["1,1,0,-1,1,-1…", "1,1,0,0|3,6"]], [["1,1,0,-1,1,-1…", "1,1,0,0|3,6"]]),
    (["2,-1,0", "0,3,0,-4/3,0,1/3…"], [["2,-1,0"]], [["2,-1,0"]]),
    (["0,3,0,-4/3,0,1/3…", "1,0|2,4,5"], [["0,3,0,-4/3,0,1/3…"]], [["0,3,0,-4/3,0,1/3…"]]),
    (["0,1,0", "1,0|2,4,5", "1,3,-2,-13/3,8/13,-23/507…"], [["0,1,0", "1,0|2,4,5"]], [["0,1,0", "1,0|2,4,5"]]),
    (["0,1,0", "1,0|2,4,5", "1,3,-2,-13/3,8/13,-23/507…", "0,3,0,-4/3,0,1/3…"], [["0,1,0", "1,0|2,4,5", "1,3,-2,-13/3,8/13,-23/507…"]], [["0,1,0", "1,0|2,4,5", "1,3,-2,-13/3,8/13,-23/507…"]]),
    (["1", "2"], [["1"]], [["1"]]), (["1,0|2,3,5"], [[]], [[]]),
    (["1,0|2,3,5", "1,1,0"], [["1,0|2,3,5"]], [["1,0|2,3,5"]]),
    (["1,0|2,3,5", "2,2,(2,1)"], [["1,0|2,3,5"]], [["1,0|2,3,5"]]),
    (["1,0|2,3,5", "2,2,(2,1)", "1,(1,2)"], [["1,0|2,3,5", "2,2,(2,1)"]], [["1,0|2,3,5", "2,2,(2,1)"]]),
    (["2,-1,0", "1,1,3,4,5,9…"], [["2,-1,0"]], [["2,-1,0"]]),
    (["1,1,-1,-1,1", "1,1,3,4,5,9…", "3,-4,-1"], [["1,1,-1,-1,1", "1,1,3,4,5,9…"]], [["1,1,-1,-1,1", "1,1,3,4,5,9…"]]),
    (["3,-4,-1", "1,2,5,12,9,30…"], [["3,-4,-1"]], [["3,-4,-1"]]),
    (["1,1,-1,-1,1", "1,1,3,4,5,9…", "4,-7,-8/7,-8/49,1/7"], [["1,1,-1,-1,1", "1,1,3,4,5,9…"]], [["1,1,-1,-1,1", "1,1,3,4,5,9…"]]),
    (["1", "1,(1,2)"], [["1"]], [["1"]]),
    (["2,-1,0", "1,2,5,12,9,30…"], [["2,-1,0"]], [["2,-1,0"]]),
    (["1,1,-1,-1,1", "1,1,3,4,5,9…"], [["1,1,-1,-1,1"]], [["1,1,-1,-1,1"]]),
    (["3,-4,-1", "1,1,3,4,5,9…"], [["3,-4,-1"], ["4,-7,-8/7,-8/49,1/7"]], [["3,-4,-1"], ["4,-7,-8/7,-8/49,1/7"]]),
    (["3,-4,-1", "1,-2,-5/2,1/4,27/2,-184…"], [["3,-4,-1"], ["4,-7,-8/7,-8/49,1/7"]], [["3,-4,-1"], ["4,-7,-8/7,-8/49,1/7"]]),
    (["2", "1,1/3,1,4/15,1,9/35…"], [["2"]], [["2"]]),
    (["2", "1,1/3,1,4/15,1,9/35…", "1/3,5/9,-1/75,111/625,-1247/6475,12120/67081…"], [["2", "1,1/3,1,4/15,1,9/35…"]], [["2", "1,1/3,1,4/15,1,9/35…"]]),
    (["2", "1,1/3,1,4/15,1,9/35…", "1/3,5/9,-1/75,111/625,-1247/6475,12120/67081…", "1,1/3,1,4/15,1,9/35…"], [["2", "1,1/3,1,4/15,1,9/35…", "1/3,5/9,-1/75,111/625,-1247/6475,12120/67081…"]], [["2", "1,1/3,1,4/15,1,9/35…", "1/3,5/9,-1/75,111/625,-1247/6475,12120/67081…"]]),
    (["2", "1,1/3,1,4/15,1,9/35…", "0,1/3,0,4/15,0,9/35…"], [["2", "1,1/3,1,4/15,1,9/35…"]], [["2", "1,1/3,1,4/15,1,9/35…"]]),
    (["0,1,0", "0,1/3,0,4/15,0,9/35…", "1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539…"], [["0,1,0", "0,1/3,0,4/15,0,9/35…"]], [["0,1,0", "0,1/3,0,4/15,0,9/35…"]]),
    (["0,1,0", "0,1/3,0,4/15,0,9/35…", "1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539…", "0,1/3,0,4/15,0,9/35…"], [["0,1,0", "0,1/3,0,4/15,0,9/35…", "1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539…"]], [["0,1,0", "0,1/3,0,4/15,0,9/35…", "1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539…"]]),
    (["0,1,0", "0,1/3,0,4/15,0,9/35…", "1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539…", "0,1,-1,-2,-1,-7/2…"], [["0,1,0", "0,1/3,0,4/15,0,9/35…", "1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539…"]], [["0,1,0", "0,1/3,0,4/15,0,9/35…", "1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539…"]]),
    (["1", "1,(1,2)", "(1)"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["(0,1)", "(1)", "(0,1)"], [["(0,1)", "(1)"]], [["(0,1)", "(1)"]]),
    (["(0,1)", "0,1/4,0,1/4,0,1/4…"], [["(0,1)"]], [["(0,1)"]]),
    (["1", "2,-2,-1"], [["1"]], [["1"]]), (["2,-2,-1", "3,-4,-1"], [["2,-2,-1"]], [["2,-2,-1"]]),
    (["3,-4,-1", "4,-7,-8/7,-8/49,1/7"], [["3,-4,-1"]], [["3,-4,-1"]]),
    (["4,-7,-8/7,-8/49,1/7", "5,-11,-15/11,-49/121,31/539,-176/2401…"], [["4,-7,-8/7,-8/49,1/7"]], [["4,-7,-8/7,-8/49,1/7"]]),
    (["1,0|2,3,5", "2,2,(2,1)", "1,1/2,1,1/4,1,1/4…"], [["1,0|2,3,5", "2,2,(2,1)"]], [["1,0|2,3,5", "2,2,(2,1)"]]),
    (["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…", "1/2×1/2,1/4,1/2"], [["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…"]], [["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…"]]),
    (["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…"], [["1/2×1/2,1/4,1/2"]], [["1/2×1/2,1/4,1/2"]]),
    (["1/2×1/2,1/4,1/2", "2,-2,-1"], [["1/2×1/2,1/4,1/2"]], [["1/2×1/2,1/4,1/2"]]),
    (["1", "1,(1,2)", "1,1/4,1,1/4,1,1/4…"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1/4×1", "1,1/4,1,1/4,1,1/4…", "1/4×1"], [["1/4×1", "1,1/4,1,1/4,1,1/4…"]], [["1/4×1", "1,1/4,1,1/4,1,1/4…"]]),
    (["1/4×1", "1,1/4,1,1/4,1,1/4…"], [["1/4×1"]], [["1/4×1"]]),
    (["1/4×1", "4,-7,-8/7,-8/49,1/7"], [["1/4×1"]], [["1/4×1"]]),
    (["(0,1)", "1,0|2,3"], [["(0,1)"]], [["(0,1)"]]),
    (["(0,1)", "1,0|2,3", "(2,1)"], [["(0,1)", "1,0|2,3"]], [["(0,1)", "1,0|2,3"]]),
    (["ॐ"], [[]], [[]]), (["ॐ", "0"], [["ॐ"]], [["ॐ"]]), (["ॐ", "1150813/4199"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "1150813/4199", "662176464684/4832263787"], [["ॐ", "1150813/4199"]], [["ॐ", "1150813/4199"]]),
    (["1,0|2,3,5", "1,0|2,3"], [["1,0|2,3,5"], ["1", "1,(1,2)"]], [["1", "1,(1,2)"], ["1,0|2,3,5"]]),
    (["1", "1,(1,2)", "1"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1,1,-1,-1,1", "2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"], [["1,1,-1,-1,1"]], [["1,1,-1,-1,1"]]),
    (["1,0|2,3,5", "1,0|2,6"], [["1,0|2,3,5"], ["(0,1)", "(1)"]], [["(0,1)", "(1)"], ["1,0|2,3,5"]]),
    (["1", "1,1,1,-1,-1"], [["1"]], [["1"]]), (["1", "1,1,0"], [["1"]], [["1"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "1,0|2"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4"], ["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "1,0|2", "1,0|2,3"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "1,0|2"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "1,0|2"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "1,0|2", "2,-1,-3,-6,17/6,17/36…"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "1,0|2"], ["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "1,0|2"]]),
    (["2,-1,0", "1,2,5,12,9,30…", "1,1,-2,0|3"], [["2,-1,0", "1,2,5,12,9,30…"]], [["2,-1,0", "1,2,5,12,9,30…"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "-1×-2,-7,26/7,-4/49,79/7,-126|5,6…"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4"]]),
    (["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…"], [["4,-7,-8/7,-8/49,1/7"]], [["4,-7,-8/7,-8/49,1/7"]]),
    (["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…"], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…"]], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…"]]),
    (["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "8,-40,-4,-11/5,-18/11,-509/605…"], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…"]], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…"]]),
    (["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…", "8,-40,-4,-11/5,-18/11,-509/605…"], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…"]], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…"]]),
    (["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…"], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…"]], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…"]]),
    (["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×5/2,-17/4,-93/34,52/289,467/34,-10115/52…"], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…"]], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…"]]),
    (["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×3/2,-1/4,1/2,0|3"], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…"], ["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×5/2,-17/4,-93/34,52/289,467/34,-10115/52…"]], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…"], ["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×5/2,-17/4,-93/34,52/289,467/34,-10115/52…"]]),
    (["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2,-3,-2,0|3"], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…"], ["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×5/2,-17/4,-93/34,52/289,467/34,-10115/52…"]], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…"], ["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×5/2,-17/4,-93/34,52/289,467/34,-10115/52…"]]),
    (["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2,-3,-2,0|3", "0×|1"], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2,-3,-2,0|3"], ["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×3/2,-1/4,1/2,0|3"]], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×3/2,-1/4,1/2,0|3"], ["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2,-3,-2,0|3"]]),
    (["1,1,0", "1,1,2"], [["1,1,0"]], [["1,1,0"]]),
    (["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2,-3,-2,0|3", "1,0|2,3"], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2,-3,-2,0|3"], ["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×3/2,-1/4,1/2,0|3"]], [["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2×3/2,-1/4,1/2,0|3"], ["4,-7,-8/7,-8/49,1/7", "2,-4,-2,-1/2,0,1/2…", "4,-12,-8/3,-7/9,-22/21,3/49…", "5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…", "2,-3,-2,0|3"]]),
    (["1,1,2", "1,1,0"], [["1,1,2"]], [["1,1,2"]]), (["2", "-2,-4,2"], [["2"]], [["2"]]),
    (["2", "1,1/3,1,4/15,1,9/35…", "-2,-4,2"], [["2", "1,1/3,1,4/15,1,9/35…"]], [["2", "1,1/3,1,4/15,1,9/35…"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "-1×-2,-7,26/7,-4/49,79/7,-126|5,6…", "|5,31"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "-1×-2,-7,26/7,-4/49,79/7,-126|5,6…"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4", "-1×-2,-7,26/7,-4/49,79/7,-126|5,6…"]]),
    (["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…", "8,-40,-4,-11/5,-18/11,-509/605…", "24,-552,-532/23,129/529,1330/2967,-65665/16641…"], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…", "8,-40,-4,-11/5,-18/11,-509/605…"]], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…", "8,-40,-4,-11/5,-18/11,-509/605…"]]),
    (["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…", "240,-55440,-53308/231,-71647/53361,-99706874/16550457,2858176167/5133292609…"], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…"]], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…"]]),
    (["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…", "120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025…"], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…"], ["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…", "240,-55440,-53308/231,-71647/53361,-99706874/16550457,2858176167/5133292609…"]], [["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…", "240,-55440,-53308/231,-71647/53361,-99706874/16550457,2858176167/5133292609…"], ["1", "1,1,0,0|3", "3,-5,-2,1,-4/5,-21/25…"]]),
    (["1,0|2,3,5", "120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025…"], [["1,0|2,3,5"], ["1,0|2,3,5", "2,2,(2,1)"]], [["1,0|2,3,5", "2,2,(2,1)"], ["1,0|2,3,5"]]),
    (["1,0|2,3,5", "120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025…", "0×|1,2,3,4,5,6"], [["1,0|2,3,5", "120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025…"]], [["1,0|2,3,5", "120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025…"]]),
    (["-2,-4,2", "1/6×1/288,53/2903040,437/45792,41172563/1967816410560,35152528139/3770748009792,784408979083791131875/36915562924736186853347328…"], [["-2,-4,2"], ["1,0|2,3,5", "2,2,(2,1)"]], [["-2,-4,2"], ["1,0|2,3,5", "2,2,(2,1)"]]),
    (["-2,-4,2", "1/3×1/108,43/408240,47/2322,3167863/35980504560,417626071/22067333658,4215743148083092325/48658796502267551844816…"], [["-2,-4,2"], ["1,0|2,3,5", "2,2,(2,1)"]], [["-2,-4,2"], ["1,0|2,3,5", "2,2,(2,1)"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,(1,2)"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1", "(0,1)"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1", "1,0|2,6"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1"]]),
    (["1", "1,(1,2)", "(2,1)"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…", "2"], [["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…"]], [["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…"]]),
    (["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…", "-1,-3/2,5/3,5/36,17/15,21/100…"], [["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…"]], [["1/2×1/2,1/4,1/2", "1,1/2,1,1/4,1,1/4…"]]),
    (["1", "1,(1,2)", "2,0|2,5"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1,0|2,3,5", "2,2,(2,1)", "3,0|2,5"], [["1,0|2,3,5", "2,2,(2,1)"]], [["1,0|2,3,5", "2,2,(2,1)"]]),
    (["2", "3"], [["2"]], [["2"]]), (["3", "4"], [["3"]], [["3"]]), (["4", "5"], [["4"]], [["4"]]),
    (["1", "1,(1,2)", "5,17,134/17,4705/289,636166/79985,357139281/22137025…"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1,0|2,3,5", "24,1944,10936/81,25510625/6561,111824536/860625,453188821239/112890625…"], [["1,0|2,3,5"], ["1,0|2,3,5", "2,2,(2,1)"]], [["1,0|2,3,5", "2,2,(2,1)"], ["1,0|2,3,5"]]),
    (["1", "-1,-2,3/2,3/4,-3/2,-2/3…"], [["1"]], [["1"]]),
    (["2,-1,0", "2×3,-3,-1/3,-1/9,1/3"], [["2,-1,0"]], [["2,-1,0"]]),
    (["1,0|2,3,5", "3,-6,-3,1,3,-13…"], [["1,0|2,3,5"]], [["1,0|2,3,5"]]),
    (["1,0|2,3,5", "4,-12,-4,1,4,-21…"], [["1,0|2,3,5"], ["1,0|2,3,5", "3,-6,-3,1,3,-13…"]], [["1,0|2,3,5", "3,-6,-3,1,3,-13…"], ["1,0|2,3,5"]]),
    (["1,-1,-2,-2,1,-1/2…"], [[]], [[]]),
    (["2,-1,0", "2×4,-6,1/3,-113/18,-1151/339,-4053/25538…"], [["2,-1,0"], ["4,-6,-2/3,-5/18,4/15,-3/50…"]], [["4,-6,-2/3,-5/18,4/15,-3/50…"], ["2,-1,0"]]),
    (["ॐ", "3/2"], [["ॐ"]], [["ॐ"]]), (["ॐ", "10/11"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "20/3"], [["ॐ"]], [["ॐ"]]), (["ॐ", "1/32"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "1/45"], [["ॐ"]], [["ॐ"]]), (["ॐ", "3/25"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "69/37"], [["ॐ"]], [["ॐ"]]), (["ॐ", "31/17"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "17"], [["ॐ"]], [["ॐ"]]), (["ॐ", "77/5"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "1362849/2"], [["ॐ"]], [["ॐ"]]), (["ॐ", "105459/32"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "3723/19"], [["ॐ"]], [["ॐ"]]), (["ॐ", "156147"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "73000"], [["ॐ"]], [["ॐ"]]), (["ॐ", "3721"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "273"], [["ॐ"]], [["ॐ"]]), (["ॐ", "333/4"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "8/7"], [["ॐ"]], [["ॐ"]]), (["ॐ", "13/3"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "24"], [["ॐ"]], [["ॐ"]]), (["ॐ", "266"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "7009145198050"], [["ॐ"]], [["ॐ"]]), (["ॐ", "183817/889"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "6955/2"], [["ॐ"]], [["ॐ"]]), (["ॐ", "9/4"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "8310427/4526"], [["ॐ"]], [["ॐ"]]), (["ॐ", "1/17"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "1/469815645"], [["ॐ"]], [["ॐ"]]), (["ॐ", "25/26"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "1/8429203911621286861613845026784597785325762090048547658556865"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "16/11"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "1/51970498757072662968265955773072"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "8/33"], [["ॐ"]], [["ॐ"]]), (["ॐ", "1/1623376624"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "3/7"], [["ॐ"]], [["ॐ"]]), (["ॐ", "1057/11"], [["ॐ"]], [["ॐ"]]),
    (["ॐ", "1791/7"], [["ॐ"]], [["ॐ"]]), (["ॐ", "2063/8"], [["ॐ"]], [["ॐ"]]),
    (["(0,1)"], [[]], [[]]), (["1", "1,1,0,0|3"], [["1"]], [["1"]]),
    (["1", "(2,1)"], [["1"]], [["1"]]), (["(0,1)", "(1)"], [["(0,1)"]], [["(0,1)"]]),
    (["2,-1,0", "4,-7,-8/7,-8/49,1/7"], [["2,-1,0"]], [["2,-1,0"]]),
    (["(0,1)", "0,1/4,0,1/4,0,1/4…", "1/4×1"], [["(0,1)", "0,1/4,0,1/4,0,1/4…"]], [["(0,1)", "0,1/4,0,1/4,0,1/4…"]]),
    (["0,1,0"], [[]], [[]]), (["0,1,0", "1,0|2,4,5"], [["0,1,0"]], [["0,1,0"]]),
    (["0,1,0", "0,1/3,0,4/15,0,9/35…"], [["0,1,0"]], [["0,1,0"]]),
    (["0,1,0", "0,3,0,-4/3,0,1/3…"], [["0,1,0"]], [["0,1,0"]]), (["-1,-1,1"], [[]], [[]]),
    (["-1,-1,1", "-2,-4,2"], [["-1,-1,1"]], [["-1,-1,1"]]),
    (["1,1,-1,-1,1", "2,2,4,6,6,12…"], [["1,1,-1,-1,1"]], [["1,1,-1,-1,1"]]),
    (["1,1,-1,-1,1", "2,2,4,6,6,12…", "2×3,-3,-1/3,-1/9,1/3"], [["1,1,-1,-1,1", "2,2,4,6,6,12…"]], [["1,1,-1,-1,1", "2,2,4,6,6,12…"]]),
    (["1,1,-1,-1,1", "2,2,4,6,6,12…", "2×4,-6,1/3,-113/18,-1151/339,-4053/25538…"], [["1,1,-1,-1,1", "2,2,4,6,6,12…"]], [["1,1,-1,-1,1", "2,2,4,6,6,12…"]]),
    (["1,1,-1,-1,1", "1,1,3,4,5,9…", "2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"], [["1,1,-1,-1,1", "1,1,3,4,5,9…"]], [["1,1,-1,-1,1", "1,1,3,4,5,9…"]]),
    (["1", "1,(1,2)", "-1×3,0|2,5"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1", "1,(1,2)", "-1×5,-5,0,0|3"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1", "1,(1,2)", "7,-14,-1/2,-1/4,1/2,0|4"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1", "1,(1,2)", "9,-27,-10/9,-73/81,460/657,-243/5329|5…"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1", "1,(1,2)", "-1×11,-44,-7/4,-29/16,79/116,-236/841|6…"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1", "1,(1,2)", "-1×13,-65,-12/5,-74/25,223/370,-3555/5476…"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1", "1,(1,2)", "15,-90,-55/18,-1405/324,63347/126450,-55249416/49350625…"], [["1", "1,(1,2)"]], [["1", "1,(1,2)"]]),
    (["1", "(2,1)", "1,(1,2)"], [["1", "(2,1)"]], [["1", "(2,1)"]]), (["2,-1,0"], [[]], [[]]),
    (["1,1,0"], [[]], [[]]), (["1,1,1,-1,-1"], [[]], [[]]), (["2"], [[]], [[]]),
    (["3,-3,-1/3,-1/9,1/3"], [[]], [[]]), (["3"], [[]], [[]]),
    (["4,-7,-8/7,-8/49,1/7"], [[]], [[]]), (["4,-6,-2/3,-5/18,4/15,-3/50…"], [[]], [[]]),
    (["4"], [[]], [[]]), (["5,-11,-15/11,-49/121,31/539,-176/2401…"], [[]], [[]]),
    (["5,-10,-1,-1/2,1/5,-7/50…"], [[]], [[]]), (["5"], [[]], [[]]),
    (["1,1,0,-1,1,-1…"], [[]], [[]]), (["1,1,2"], [[]], [[]]),
    (["2×3,-3,-1/3,-1/9,1/3"], [[]], [[]]), (["3,-4,-1"], [[]], [[]]),
    (["1,1,-1,-1,1"], [[]], [[]]), (["2×4,-6,1/3,-113/18,-1151/339,-4053/25538…"], [[]], [[]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"], [[]], [[]]), (["2,-2,-1"], [[]], [[]]),
    (["1/2×1/2,1/4,1/2"], [[]], [[]]), (["1/4×1"], [[]], [[]]), (["-2,-4,2"], [[]], [[]]),
    (["0,3,0,-4/3,0,1/3…"], [[]], [[]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "2"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "1"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "2"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "3"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "4"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "5"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "6"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "7"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2", "8"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "2"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "1"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "2"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "3"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "4"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "5"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "7"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "8"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "1"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "2"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "3"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "4"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "5"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "6"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "7"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "8"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "9"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "10"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "11"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "12"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "13"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "14"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "15"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "16"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "17"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4", "18"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "4"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "1"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "2"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "3"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "4"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "5"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "6"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "7"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "8"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "9"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "10"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "11"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "12"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "13"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "14"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "15"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "16"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "17"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5", "18"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "5"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "1"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "2"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "3"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "4"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "5"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "6"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "7"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "8"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "9"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "10"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "11"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "12"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "13"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "14"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "15"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "16"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "17"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "18"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "19"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "20"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "21"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "22"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "23"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "24"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "25"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "26"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "27"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "28"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "29"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "30"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "31"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6", "32"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "6"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "1"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "2"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "3"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "4"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "5"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "6"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "7"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "8"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "9"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "10"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "11"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "12"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "13"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "14"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "15"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "16"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "17"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "18"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "19"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "20"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "21"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "22"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "23"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "24"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "25"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "26"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "27"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "28"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "29"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "30"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "31"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]]),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7", "32"], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]], [["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "7"]])]
/-- Letter strings
      (family address, letters), 26 -/
def strings : List (List String × String) := [(["(0,1)"], "CGCGAATTCGCG"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1", "(0,1)"], "CGCGAATTCGCG"),
    (["1", "1,(1,2)"], "((()))"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,(1,2)"], "((()))"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abccba"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abccba"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abcbca"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abcbca"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abcacb"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abcacb"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abcabc"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abcabc"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abcadbcd"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abcadbcd"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abcddcba"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abcddcba"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abcbdcda"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abcbdcda"),
    (["2,-1,0", "1,2,5,12,9,30…"], "ababccdd"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "ababccdd"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abcabddc"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abcabddc"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abcdcdba"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abcdcdba"),
    (["2,-1,0", "1,2,5,12,9,30…"], "abba"),
    (["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,2,5,12,9,30…"], "abba")]
/-- no label holds '.' -/
def noDot (s : String) : Bool := !(s.toList.contains '.')

/-- Address law
      address = parent's address, one nonempty label, no '.' -/
def lawful (r : List String × List (List String) × List (List String)) : Bool :=
  match r.2.1 with
  | p :: _ => r.1 == p ++ [r.1.getLastD ""] && r.1.getLastD "" != "" && r.1.all noDot
  | [] => false

/-- address law, every row -/
theorem address_law : rows.all lawful = true := by decide +kernel

/-- Shortest parent
      parent carries
      fewest steps, carrying tails -/
theorem shortest_parent :
    rows.all (fun r => r.2.2.contains (r.2.1.headD []) && r.2.2.all (fun t => (r.2.1.headD []).length ≤ t.length)) = true := by
  decide +kernel

set_option maxHeartbeats 8000000 in
/-- 356 public addresses, distinct
      root, axiom, 328 rows, 26 letter strings -/
theorem public_addresses :
    (([] : List String) :: ["0"] :: rows.map Prod.fst).Nodup ∧ strings.Nodup ∧
    2 + rows.length + strings.length = 356 := by
  refine ⟨?_, by decide +kernel, by decide +kernel⟩
  rw [← List.take_append_drop 165 (([] : List String) :: ["0"] :: rows.map Prod.fst), List.nodup_append]
  exact ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩

/-! ## 6. Letter strings -/

/-- Perfect matching letters
      first appearances a, b, c, ... ascending
      each letter twice -/
def matching (s : List Char) : Bool :=
  s.eraseDups == (List.range s.eraseDups.length).map (fun i => Char.ofNat ('a'.toNat + i)) &&
    s.eraseDups.all (fun c => s.count c == 2)

/-- Dyck letters
      every prefix depth >= 0
      final depth 0 -/
def dyck (s : List Char) : Bool :=
  (s.foldl (fun (st : Int × Bool) c => let d := st.1 + (if c = '(' then 1 else -1); (d, st.2 && 0 ≤ d)) (0, true)) == (0, true)

/-- Duplex letters
      equal reverse complement (A-T, C-G) -/
def duplex (s : List Char) : Bool :=
  s.reverse.map (fun c => if c = 'A' then 'T' else if c = 'T' then 'A' else if c = 'C' then 'G' else if c = 'G' then 'C' else c) == s

/-- letters, every public string
      families ॐ.(0,1) duplex, ॐ.1.1,(1,2) dyck, ॐ.2,-1,0.1,2,5,12,9,30… matching, ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….1.1.(0,1) duplex, ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….3.6.1,(1,2) dyck, ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….3.6.1,2,5,12,9,30… matching -/
theorem letters_well_formed :
    strings.all (fun w => if w.1 = ["(0,1)"] then duplex w.2.toList else if w.1 = ["1", "1,(1,2)"] then dyck w.2.toList else if w.1 = ["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "1", "1", "(0,1)"] then duplex w.2.toList else if w.1 = ["2×5,-16,-53/16,135/256,-397/2160,-4624/18225…", "3", "6", "1,(1,2)"] then dyck w.2.toList else matching w.2.toList) = true := by decide +kernel

end Address

/-! ## 7. Row theorems
Each public row's named theorem: alias; name: row's address; statement: theorem's own file.
Periodic table's theorems, each one statement, every element: one alias, rows' common parent. -/

namespace Proved

/-- ॐ.0.1
      `SunyaAxiom.zero_quotient_reciprocal` -/
alias fc_ed17fd5464428838_SunyaAxiom_zero_quotient_reciprocal := SunyaAxiom.zero_quotient_reciprocal

/-- ॐ.0.2
      `SunyaAxiom.unit_fraction_pair` -/
alias fc_dd614400823028e8_SunyaAxiom_unit_fraction_pair := SunyaAxiom.unit_fraction_pair

/-- ॐ.0.3
      `SunyaAxiom.quotient_det` -/
alias fc_f8571335bcc4ce47_SunyaAxiom_quotient_det := SunyaAxiom.quotient_det

/-- ॐ.0.3
      `SunyaAxiom.J_mul_J` -/
alias fc_f8571335bcc4ce47_SunyaAxiom_J_mul_J := SunyaAxiom.J_mul_J

/-- ॐ.0.3
      `SunyaAxiom.quotient_involution_iff` -/
alias fc_f8571335bcc4ce47_SunyaAxiom_quotient_involution_iff := SunyaAxiom.quotient_involution_iff

/-- ॐ.0.4
      `SunyaAxiom.zero_quotient_merges` -/
alias fc_6a814ae023b8192c_SunyaAxiom_zero_quotient_merges := SunyaAxiom.zero_quotient_merges

/-- ॐ.0.4
      `SunyaAxiom.trailing_zero_quotient` -/
alias fc_6a814ae023b8192c_SunyaAxiom_trailing_zero_quotient := SunyaAxiom.trailing_zero_quotient

/-- ॐ.0.5
      `SunyaAxiom.crease_exchanges_given_zero` -/
alias fc_514f81082fc4d211_SunyaAxiom_crease_exchanges_given_zero := SunyaAxiom.crease_exchanges_given_zero

/-- ॐ.ॐ.0
      `SunyaAxiom.zero_is_crease` -/
alias fc_15dca40202fe7bec_SunyaAxiom_zero_is_crease := SunyaAxiom.zero_is_crease

/-- ॐ.ॐ.1150813/4199
      `AlphaRoutes.node_word` -/
alias fc_46ba69176c64c391_AlphaRoutes_node_word := AlphaRoutes.node_word

/-- ॐ.ॐ.1150813/4199.662176464684/4832263787
      `AlphaRoutes.tri_square` -/
alias fc_4d231c73fd4defec_AlphaRoutes_tri_square := AlphaRoutes.tri_square

/-- ॐ.1.1,(1,2).1
      `AlphaRoutes.edge_lock` -/
alias fc_3c7e1bd18ff5e0a9_AlphaRoutes_edge_lock := AlphaRoutes.edge_lock

/-- ॐ.1,1,-1,-1,1.2×5,-16,-53/16,135/256,-397/2160,-4624/18225…: `Electrons.el_closures` -/
alias fc_54f1d9e51e992a7a_Electrons_el_closures := Electrons.el_closures

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2: `Alkanes.radicals_are_A000598` -/
alias fc_517788a1087624d4_Alkanes_radicals_are_A000598 := Alkanes.radicals_are_A000598

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2.1,0|2,3: `Alkanes.alkanes_are_A000602` -/
alias fc_d0f56bc9f95fb106_Alkanes_alkanes_are_A000602 := Alkanes.alkanes_are_A000602

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.1,0|2.2,-1,-3,-6,17/6,17/36…: `Alkanes.oxygen_is_alkynes` -/
alias fc_7621c98a2a7386c7_Alkanes_oxygen_is_alkynes := Alkanes.oxygen_is_alkynes

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.-1×-2,-7,26/7,-4/49,79/7,-126|5,6…: `Alkanes.packing_is_A042944` -/
alias fc_0ac4d1c5bdd69d45_Alkanes_packing_is_A042944 := Alkanes.packing_is_A042944

/-- ॐ.2,-1,0.2×4,-6,1/3,-113/18,-1151/339,-4053/25538…: `Nucleons.nuc_branches` -/
alias fc_ff8db8a75196900c_Nucleons_nuc_branches := Nucleons.nuc_branches

/-- ॐ.1,1,-1,-1,1.2,2,4,6,6,12….2×4,-6,1/3,-113/18,-1151/339,-4053/25538…: `Nucleons.nuc_branches` -/
alias fc_ad5508263482a49b_Nucleons_nuc_branches := Nucleons.nuc_branches

/-- ॐ.1,1,-1,-1,1.1,1,3,4,5,9….2×5,-16,-53/16,135/256,-397/2160,-4624/18225…: `Electrons.el_closures` -/
alias fc_970360298bf2b7a1_Electrons_el_closures := Electrons.el_closures

/-- ॐ.2×4,-6,1/3,-113/18,-1151/339,-4053/25538…: `Nucleons.nuc_branches` -/
alias fc_db7656d144527e8e_Nucleons_nuc_branches := Nucleons.nuc_branches

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225…: `Electrons.el_closures` -/
alias fc_ebbff2f73a7fe732_Electrons_el_closures := Electrons.el_closures

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225…: 7 rows: `PeriodicTable.closes_are_period_sums` -/
alias fc_ebbff2f73a7fe732_PeriodicTable_closes_are_period_sums := PeriodicTable.closes_are_period_sums

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225…: 118 rows: `PeriodicTable.address_map_places` -/
alias fc_ebbff2f73a7fe732_PeriodicTable_address_map_places := PeriodicTable.address_map_places

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225…: 118 rows: `PeriodicTable.valence_from_seat` -/
alias fc_ebbff2f73a7fe732_PeriodicTable_valence_from_seat := PeriodicTable.valence_from_seat

/-! ### Descents -/

/-- ॐ.ॐ.3/2
      Euclid 3/2 -> word [1, 2], remainder 0
      word(1/0) = (3, 2) -/
theorem fc_a3f2ed3bc75dd5e7_word :
    AlphaRoutes.euclidWord 3 3 2 = [1, 2] ∧ SunyaAxiom.pair [1, 2] = (3, 2) := by
  decide +kernel

/-- ॐ.ॐ.10/11
      Euclid 10/11 -> word [0, 1, 10], remainder 0
      word(1/0) = (10, 11) -/
theorem fc_b65c2e868e1013e0_word :
    AlphaRoutes.euclidWord 4 10 11 = [0, 1, 10] ∧ SunyaAxiom.pair [0, 1, 10] = (10, 11) := by
  decide +kernel

/-- ॐ.ॐ.20/3
      Euclid 20/3 -> word [6, 1, 2], remainder 0
      word(1/0) = (20, 3) -/
theorem fc_6768b54bb682627c_word :
    AlphaRoutes.euclidWord 4 20 3 = [6, 1, 2] ∧ SunyaAxiom.pair [6, 1, 2] = (20, 3) := by
  decide +kernel

/-- ॐ.ॐ.1/32
      Euclid 1/32 -> word [0, 32], remainder 0
      word(1/0) = (1, 32) -/
theorem fc_4402cc1baec22cf2_word :
    AlphaRoutes.euclidWord 3 1 32 = [0, 32] ∧ SunyaAxiom.pair [0, 32] = (1, 32) := by
  decide +kernel

/-- ॐ.ॐ.1/45
      Euclid 1/45 -> word [0, 45], remainder 0
      word(1/0) = (1, 45) -/
theorem fc_623a7c8a96e859fa_word :
    AlphaRoutes.euclidWord 3 1 45 = [0, 45] ∧ SunyaAxiom.pair [0, 45] = (1, 45) := by
  decide +kernel

/-- ॐ.ॐ.3/25
      Euclid 3/25 -> word [0, 8, 3], remainder 0
      word(1/0) = (3, 25) -/
theorem fc_65956048fdcfa0d3_word :
    AlphaRoutes.euclidWord 4 3 25 = [0, 8, 3] ∧ SunyaAxiom.pair [0, 8, 3] = (3, 25) := by
  decide +kernel

/-- ॐ.ॐ.69/37
      Euclid 69/37 -> word [1, 1, 6, 2, 2], remainder 0
      word(1/0) = (69, 37) -/
theorem fc_3467c78268a61a64_word :
    AlphaRoutes.euclidWord 6 69 37 = [1, 1, 6, 2, 2] ∧ SunyaAxiom.pair [1, 1, 6, 2, 2] = (69, 37) := by
  decide +kernel

/-- ॐ.ॐ.31/17
      Euclid 31/17 -> word [1, 1, 4, 1, 2], remainder 0
      word(1/0) = (31, 17) -/
theorem fc_e29630ac3358f78c_word :
    AlphaRoutes.euclidWord 6 31 17 = [1, 1, 4, 1, 2] ∧ SunyaAxiom.pair [1, 1, 4, 1, 2] = (31, 17) := by
  decide +kernel

/-- ॐ.ॐ.17
      Euclid 17/1 -> word [17], remainder 0
      word(1/0) = (17, 1) -/
theorem fc_e8c101f155576141_word :
    AlphaRoutes.euclidWord 2 17 1 = [17] ∧ SunyaAxiom.pair [17] = (17, 1) := by
  decide +kernel

/-- ॐ.ॐ.77/5
      Euclid 77/5 -> word [15, 2, 2], remainder 0
      word(1/0) = (77, 5) -/
theorem fc_a897da1ee5d384f2_word :
    AlphaRoutes.euclidWord 4 77 5 = [15, 2, 2] ∧ SunyaAxiom.pair [15, 2, 2] = (77, 5) := by
  decide +kernel

/-- ॐ.ॐ.1362849/2
      Euclid 1362849/2 -> word [681424, 2], remainder 0
      word(1/0) = (1362849, 2) -/
theorem fc_d683566b29c827cf_word :
    AlphaRoutes.euclidWord 3 1362849 2 = [681424, 2] ∧ SunyaAxiom.pair [681424, 2] = (1362849, 2) := by
  decide +kernel

/-- ॐ.ॐ.105459/32
      Euclid 105459/32 -> word [3295, 1, 1, 2, 6], remainder 0
      word(1/0) = (105459, 32) -/
theorem fc_34a51cb75fa16b14_word :
    AlphaRoutes.euclidWord 6 105459 32 = [3295, 1, 1, 2, 6] ∧ SunyaAxiom.pair [3295, 1, 1, 2, 6] = (105459, 32) := by
  decide +kernel

/-- ॐ.ॐ.3723/19
      Euclid 3723/19 -> word [195, 1, 18], remainder 0
      word(1/0) = (3723, 19) -/
theorem fc_946f989c6df7343b_word :
    AlphaRoutes.euclidWord 4 3723 19 = [195, 1, 18] ∧ SunyaAxiom.pair [195, 1, 18] = (3723, 19) := by
  decide +kernel

/-- ॐ.ॐ.156147
      Euclid 156147/1 -> word [156147], remainder 0
      word(1/0) = (156147, 1) -/
theorem fc_4cc2a4cd8287386a_word :
    AlphaRoutes.euclidWord 2 156147 1 = [156147] ∧ SunyaAxiom.pair [156147] = (156147, 1) := by
  decide +kernel

/-- ॐ.ॐ.73000
      Euclid 73000/1 -> word [73000], remainder 0
      word(1/0) = (73000, 1) -/
theorem fc_1127876a682e00f0_word :
    AlphaRoutes.euclidWord 2 73000 1 = [73000] ∧ SunyaAxiom.pair [73000] = (73000, 1) := by
  decide +kernel

/-- ॐ.ॐ.3721
      Euclid 3721/1 -> word [3721], remainder 0
      word(1/0) = (3721, 1) -/
theorem fc_17ff2020ae8f15fb_word :
    AlphaRoutes.euclidWord 2 3721 1 = [3721] ∧ SunyaAxiom.pair [3721] = (3721, 1) := by
  decide +kernel

/-- ॐ.ॐ.273
      Euclid 273/1 -> word [273], remainder 0
      word(1/0) = (273, 1) -/
theorem fc_397d2c26582ab2e7_word :
    AlphaRoutes.euclidWord 2 273 1 = [273] ∧ SunyaAxiom.pair [273] = (273, 1) := by
  decide +kernel

/-- ॐ.ॐ.333/4
      Euclid 333/4 -> word [83, 4], remainder 0
      word(1/0) = (333, 4) -/
theorem fc_2d7269414cf4a9f8_word :
    AlphaRoutes.euclidWord 3 333 4 = [83, 4] ∧ SunyaAxiom.pair [83, 4] = (333, 4) := by
  decide +kernel

/-- ॐ.ॐ.8/7
      Euclid 8/7 -> word [1, 7], remainder 0
      word(1/0) = (8, 7) -/
theorem fc_5978491b249aa702_word :
    AlphaRoutes.euclidWord 3 8 7 = [1, 7] ∧ SunyaAxiom.pair [1, 7] = (8, 7) := by
  decide +kernel

/-- ॐ.ॐ.13/3
      Euclid 13/3 -> word [4, 3], remainder 0
      word(1/0) = (13, 3) -/
theorem fc_8519f4138c5adbd5_word :
    AlphaRoutes.euclidWord 3 13 3 = [4, 3] ∧ SunyaAxiom.pair [4, 3] = (13, 3) := by
  decide +kernel

/-- ॐ.ॐ.24
      Euclid 24/1 -> word [24], remainder 0
      word(1/0) = (24, 1) -/
theorem fc_9b9c22f7a7489458_word :
    AlphaRoutes.euclidWord 2 24 1 = [24] ∧ SunyaAxiom.pair [24] = (24, 1) := by
  decide +kernel

/-- ॐ.ॐ.266
      Euclid 266/1 -> word [266], remainder 0
      word(1/0) = (266, 1) -/
theorem fc_32b15cda3479b19b_word :
    AlphaRoutes.euclidWord 2 266 1 = [266] ∧ SunyaAxiom.pair [266] = (266, 1) := by
  decide +kernel

/-- ॐ.ॐ.7009145198050
      Euclid 7009145198050/1 -> word [7009145198050], remainder 0
      word(1/0) = (7009145198050, 1) -/
theorem fc_f5ac1b5a9d29ab75_word :
    AlphaRoutes.euclidWord 2 7009145198050 1 = [7009145198050] ∧ SunyaAxiom.pair [7009145198050] = (7009145198050, 1) := by
  decide +kernel

/-- ॐ.ॐ.183817/889
      Euclid 183817/889 -> word [206, 1, 3, 3, 5, 1, 10], remainder 0
      word(1/0) = (183817, 889) -/
theorem fc_b204a694ec3b48f6_word :
    AlphaRoutes.euclidWord 8 183817 889 = [206, 1, 3, 3, 5, 1, 10] ∧ SunyaAxiom.pair [206, 1, 3, 3, 5, 1, 10] = (183817, 889) := by
  decide +kernel

/-- ॐ.ॐ.6955/2
      Euclid 6955/2 -> word [3477, 2], remainder 0
      word(1/0) = (6955, 2) -/
theorem fc_cd6f07bf8539ebd4_word :
    AlphaRoutes.euclidWord 3 6955 2 = [3477, 2] ∧ SunyaAxiom.pair [3477, 2] = (6955, 2) := by
  decide +kernel

/-- ॐ.ॐ.9/4
      Euclid 9/4 -> word [2, 4], remainder 0
      word(1/0) = (9, 4) -/
theorem fc_84948420222bc2de_word :
    AlphaRoutes.euclidWord 3 9 4 = [2, 4] ∧ SunyaAxiom.pair [2, 4] = (9, 4) := by
  decide +kernel

/-- ॐ.ॐ.8310427/4526
      Euclid 8310427/4526 -> word [1836, 6, 1, 1, 4, 1, 1, 34], remainder 0
      word(1/0) = (8310427, 4526) -/
theorem fc_741e666e9bb31f1c_word :
    AlphaRoutes.euclidWord 9 8310427 4526 = [1836, 6, 1, 1, 4, 1, 1, 34] ∧ SunyaAxiom.pair [1836, 6, 1, 1, 4, 1, 1, 34] = (8310427, 4526) := by
  decide +kernel

/-- ॐ.ॐ.1/17
      Euclid 1/17 -> word [0, 17], remainder 0
      word(1/0) = (1, 17) -/
theorem fc_aded8c67205cff05_word :
    AlphaRoutes.euclidWord 3 1 17 = [0, 17] ∧ SunyaAxiom.pair [0, 17] = (1, 17) := by
  decide +kernel

/-- ॐ.ॐ.1/469815645
      Euclid 1/469815645 -> word [0, 469815645], remainder 0
      word(1/0) = (1, 469815645) -/
theorem fc_8333acb9de4d8676_word :
    AlphaRoutes.euclidWord 3 1 469815645 = [0, 469815645] ∧ SunyaAxiom.pair [0, 469815645] = (1, 469815645) := by
  decide +kernel

/-- ॐ.ॐ.25/26
      Euclid 25/26 -> word [0, 1, 25], remainder 0
      word(1/0) = (25, 26) -/
theorem fc_a25ef3d70b1f7b7a_word :
    AlphaRoutes.euclidWord 4 25 26 = [0, 1, 25] ∧ SunyaAxiom.pair [0, 1, 25] = (25, 26) := by
  decide +kernel

/-- ॐ.ॐ.1/8429203911621286861613845026784597785325762090048547658556865: Euclid 1/8429203911621286861613845026784597785325762090048547658556865 -> word [0, 8429203911621286861613845026784597785325762090048547658556865], remainder 0
      word(1/0) = (1, 8429203911621286861613845026784597785325762090048547658556865) -/
theorem fc_d3135e24b32c3bdf_word :
    AlphaRoutes.euclidWord 3 1 8429203911621286861613845026784597785325762090048547658556865 = [0, 8429203911621286861613845026784597785325762090048547658556865] ∧ SunyaAxiom.pair [0, 8429203911621286861613845026784597785325762090048547658556865] = (1, 8429203911621286861613845026784597785325762090048547658556865) := by
  decide +kernel

/-- ॐ.ॐ.16/11
      Euclid 16/11 -> word [1, 2, 5], remainder 0
      word(1/0) = (16, 11) -/
theorem fc_4ee4c3aa34be2a4c_word :
    AlphaRoutes.euclidWord 4 16 11 = [1, 2, 5] ∧ SunyaAxiom.pair [1, 2, 5] = (16, 11) := by
  decide +kernel

/-- ॐ.ॐ.1/51970498757072662968265955773072
      Euclid 1/51970498757072662968265955773072 -> word [0, 51970498757072662968265955773072], remainder 0
      word(1/0) = (1, 51970498757072662968265955773072) -/
theorem fc_024dfc6568e7a641_word :
    AlphaRoutes.euclidWord 3 1 51970498757072662968265955773072 = [0, 51970498757072662968265955773072] ∧ SunyaAxiom.pair [0, 51970498757072662968265955773072] = (1, 51970498757072662968265955773072) := by
  decide +kernel

/-- ॐ.ॐ.8/33
      Euclid 8/33 -> word [0, 4, 8], remainder 0
      word(1/0) = (8, 33) -/
theorem fc_7ba72970c030dd98_word :
    AlphaRoutes.euclidWord 4 8 33 = [0, 4, 8] ∧ SunyaAxiom.pair [0, 4, 8] = (8, 33) := by
  decide +kernel

/-- ॐ.ॐ.1/1623376624
      Euclid 1/1623376624 -> word [0, 1623376624], remainder 0
      word(1/0) = (1, 1623376624) -/
theorem fc_75ad007540a3230f_word :
    AlphaRoutes.euclidWord 3 1 1623376624 = [0, 1623376624] ∧ SunyaAxiom.pair [0, 1623376624] = (1, 1623376624) := by
  decide +kernel

/-- ॐ.ॐ.3/7
      Euclid 3/7 -> word [0, 2, 3], remainder 0
      word(1/0) = (3, 7) -/
theorem fc_0ae9861f792762b1_word :
    AlphaRoutes.euclidWord 4 3 7 = [0, 2, 3] ∧ SunyaAxiom.pair [0, 2, 3] = (3, 7) := by
  decide +kernel

/-- ॐ.ॐ.1057/11
      Euclid 1057/11 -> word [96, 11], remainder 0
      word(1/0) = (1057, 11) -/
theorem fc_3295dbb59a60c540_word :
    AlphaRoutes.euclidWord 3 1057 11 = [96, 11] ∧ SunyaAxiom.pair [96, 11] = (1057, 11) := by
  decide +kernel

/-- ॐ.ॐ.1791/7
      Euclid 1791/7 -> word [255, 1, 6], remainder 0
      word(1/0) = (1791, 7) -/
theorem fc_9de425c36a57b3b9_word :
    AlphaRoutes.euclidWord 4 1791 7 = [255, 1, 6] ∧ SunyaAxiom.pair [255, 1, 6] = (1791, 7) := by
  decide +kernel

/-- ॐ.ॐ.2063/8
      Euclid 2063/8 -> word [257, 1, 7], remainder 0
      word(1/0) = (2063, 8) -/
theorem fc_ce5bae15cf619f45_word :
    AlphaRoutes.euclidWord 4 2063 8 = [257, 1, 7] ∧ SunyaAxiom.pair [257, 1, 7] = (2063, 8) := by
  decide +kernel

end Proved

/-! ## 8. Folds
fold(parents' terms) = head's terms. -/

namespace Fold

/-- a * b, first K terms
      a_0 * b + x * (tail * b) -/
def mulTo (K : Nat) (a b : List Rat) : List Rat :=
  let pad := fun (l : List Rat) => (l ++ List.replicate K 0).take K
  (a.take K).foldr (fun c acc => List.zipWith (· + ·) (pad (b.map fun x => c * x)) (pad (0 :: acc))) (List.replicate K 0)

/-- B(g(x)), first K terms, Horner
      b_0 + g * (tail(g)) -/
def substitute (K : Nat) (b g : List Rat) : List Rat :=
  b.foldr (fun c acc => List.zipWith (· + ·) (c :: List.replicate (K - 1) 0) (mulTo K g acc)) (List.replicate K 0)

/-- c_n * C(3n, n) * C(6n, 3n), n < K
      C: Meru's rows -/
def meruTriple (c : List Rat) (K : Nat) : List Rat :=
  let P := Origami.pascal (6 * K)
  (List.range K).map fun n => c.getD n 0 * (P.getD (3 * n) []).getD n 0 * (P.getD (6 * n) []).getD (3 * n) 0

/-- c_n^2 * C(4n, 2n), n < K
      C: Meru's rows -/
def meruDouble (c : List Rat) (K : Nat) : List Rat :=
  let P := Origami.pascal (4 * K)
  (List.range K).map fun n => c.getD n 0 ^ 2 * (P.getD (4 * n) []).getD (2 * n) 0

/-- c_n / 4^n * integral, [0, u], (v^2 f(v))^n, each term
      n < K -/
def diskTerms (c f : List Rat) (u : Rat) (K : Nat) : List Rat :=
  (List.range K).map fun n => c.getD n 0 / 4 ^ n *
    (let P := Nat.iterate (fun p => mulTo (p.length + f.length + 1) (0 :: 0 :: f) p) n [1];
     ((List.range P.length).map fun k => P.getD k 0 * u ^ (k + 1) / ((k + 1 : Nat) : Rat)).sum)

/-- prod_n (1 - q^n)^24, first K terms
      (1/A000041)^24
      A000041 = prod_n 1/(1 - q^n): `Origami.step03_eulerTransform` -/
def deltaOverQ (K : Nat) : List Rat :=
  let e := Origami.crease (Origami.A000041.take K)
  let e3 := mulTo K (mulTo K e e) e
  let e6 := mulTo K e3 e3
  let e12 := mulTo K e6 e6
  mulTo K e12 e12

/-- B(x * u), first k terms, Horner
      b_0, u * (tail's value), k - 1 terms: each product, terms still used alone -/
def substituteShift : Nat → List Rat → List Rat → List Rat
  | 0, _, _ => []
  | _ + 1, [], _ => []
  | k + 1, c :: b, u => c :: mulTo k u (substituteShift k b u)

/-- t = q * D / E^3 = q * u
      s = B(t)
      s^2, first K terms -/
def squareAtInverseJ (b D E : List Rat) (K : Nat) : List Rat :=
  let s := (substituteShift K (b.take K) (mulTo K D (Origami.crease (mulTo K E (mulTo K E E)))) ++ List.replicate K 0).take K
  mulTo K s s

/-- 1/(1 - x^2 B(x))
      `Origami.inwardFold` -/
def inward (b : List Rat) : List Rat := Origami.inwardFold b

/-- p
      exactly two divisors -/
def twoDivisors (p : Nat) : Bool := ((List.range (p + 1)).filter fun d => d != 0 && p % d == 0).length == 2

/-- crossing arc pairs (a, b), (c, d)
      a < c < b < d -/
def crossings (m : List (Nat × Nat)) : Nat := (m.map fun p => (m.filter fun q => p.1 < q.1 && q.1 < p.2 && p.2 < q.2).length).sum

/-- (c, d) / (p^4, p^6), repeated, both divisible
      minimal model, p -/
def minimalAt (p : Int) : Nat → Int × Int → Int × Int
  | 0, ab => ab
  | f + 1, ab => if ab.1 % p ^ 4 = 0 ∧ ab.2 % p ^ 6 = 0 then minimalAt p f (ab.1 / p ^ 4, ab.2 / p ^ 6) else ab

/-- a_p = p + 1 - #E(F_p)
      y^2 = x^3 + c x + d, c = -3 j u^3, d = 2 j u^5, u = j - 1728, minimal model
      #E: 1, each (x, y) -/
def curveTrace (j : Int) (p : Nat) : Int :=
  let u := j - 1728
  let ab := minimalAt p 8 (-3 * j * u ^ 3, 2 * j * u ^ 5)
  let a := (ab.1 % p).toNat
  let b := (ab.2 % p).toNat
  let sq := (List.range p).map fun y => y * y % p
  (p : Int) + 1 - (1 + (((List.range p).map fun x => (sq.filter fun s => s == (x ^ 3 + a * x + b) % p).length).sum : Nat))

/-- remainder k, `Origami.division` s: s * first k kept remainders -/
def keptRemainder (s : List Rat) (k : Nat) : List Rat :=
  ((Origami.division s).take k).foldl (fun acc st => (Origami.polyMul acc st.2).take st.2.length) s

/-- Every pairing
      each point free | paired, later point (fuel: point count) -/
def pairingsAux : Nat → List Nat → List (List (Nat × Nat))
  | 0, _ => [[]]
  | _ + 1, [] => [[]]
  | f + 1, a :: rest => pairingsAux f rest ++ rest.flatMap fun b => (pairingsAux f (rest.erase b)).map fun m => (a, b) :: m

def pairings (pts : List Nat) : List (List (Nat × Nat)) := pairingsAux pts.length pts

/-- sigma_e(n)
      sum d^e, d | n -/
def divPower (e n : Nat) : Nat :=
  ((List.range (n + 1)).filter fun d => d != 0 && n % d == 0).map (fun d => d ^ e) |>.sum

/-- mediant (p + r)/(q + s), each neighbouring pair p/q, r/s -/
def mediants : List (Prod Nat Nat) -> List (Prod Nat Nat)
  | a :: b :: r => a :: (a.1 + b.1, a.2 + b.2) :: mediants (b :: r)
  | r => r

/-- n mediant rounds, start 0/1, 1/0 -/
def mediantRow (n : Nat) : List (Prod Nat Nat) := Nat.iterate mediants n [(0, 1), (1, 0)]

/-- every neighbouring pair p/q, r/s
      r q - p s = 1 -/
def unimodular (l : List (Prod Nat Nat)) : Bool :=
  (l.zip l.tail).all fun u => u.2.1 * u.1.2 == u.1.1 * u.2.2 + 1


/-- Every perfect matching
      first point, each later point (fuel: point count) -/
def matchingsAux : Nat → List Nat → List (List (Nat × Nat))
  | 0, _ => [[]]
  | _ + 1, [] => [[]]
  | f + 1, a :: rest => rest.flatMap fun b => (matchingsAux f (rest.erase b)).map fun m => (a, b) :: m

def matchings (pts : List Nat) : List (List (Nat × Nat)) := matchingsAux pts.length pts

/-- arcs (a, b), (c, d) cross
      a < c < b < d -/
def crosses (m : List (Nat × Nat)) : Bool := m.any fun p => m.any fun q => p.1 < q.1 && q.1 < p.2 && p.2 < q.2


/-- RNA secondary structures, every loop ≥ 1 base: S(m) = S(m − 1) + Σₖ S(k − 1) S(m − k − 1), k = 1 … m − 2
      S(0) = S(1) = 1 -/
def rnaCounts (n : Nat) : List Nat :=
  (List.range n).foldl (fun S m => if m < 2 then S ++ [1] else
    S ++ [S.getD (m - 1) 0 + ((List.range (m - 2)).map fun i => S.getD i 0 * S.getD (m - i - 2) 0).sum]) []



/-- mediants (b :: r) = b :: t -/
theorem mediants_head (b : Prod Nat Nat) (r : List (Prod Nat Nat)) :
    ∃ t, mediants (b :: r) = b :: t := by
  cases r with
  | nil => exact ⟨[], rfl⟩
  | cons c s => exact ⟨_, rfl⟩

/-- L rationals -> 2 L - 1 -/
theorem mediants_length : ∀ l : List (Prod Nat Nat), (mediants l).length = 2 * l.length - 1
  | [] => rfl
  | [_] => rfl
  | a :: b :: r => by
    have h := mediants_length (b :: r)
    simp only [mediants, List.length_cons] at h ⊢
    omega

/-- unimodular l -> unimodular (mediants l) -/
theorem mediants_unimodular : ∀ l : List (Prod Nat Nat), unimodular l = true → unimodular (mediants l) = true
  | [], _ => rfl
  | [_], _ => rfl
  | a :: b :: r, h => by
    obtain ⟨t, ht⟩ := mediants_head b r
    have h2 : (b.1 * a.2 == a.1 * b.2 + 1) = true ∧ unimodular (b :: r) = true := by
      simpa [unimodular, List.zip, List.all_cons, Bool.and_eq_true] using h
    have ih := mediants_unimodular (b :: r) h2.2
    have hab : b.1 * a.2 = a.1 * b.2 + 1 := by simpa using h2.1
    rw [ht] at ih
    have e : mediants (a :: b :: r) = a :: (a.1 + b.1, a.2 + b.2) :: b :: t := by rw [mediants, ht]
    rw [e]
    have k1 : (a.1 + b.1) * a.2 = a.1 * (a.2 + b.2) + 1 := by nlinarith [hab]
    have k2 : b.1 * (a.2 + b.2) = (a.1 + b.1) * b.2 + 1 := by nlinarith [hab]
    have ih' : unimodular (b :: t) = true := ih
    simp only [unimodular, List.tail_cons, List.zip_cons_cons, List.all_cons, Bool.and_eq_true, beq_iff_eq] at ih' ⊢
    exact ⟨k1, k2, ih'⟩

/-- every row n
      2^n + 1 rationals, unimodular -/
theorem mediantRow_laws (n : Nat) :
    (mediantRow n).length = 2 ^ n + 1 ∧
    unimodular (mediantRow n) = true := by
  induction n with
  | zero => exact ⟨rfl, by decide⟩
  | succ k ih =>
    have e : mediantRow (k + 1) = mediants (mediantRow k) := Function.iterate_succ_apply' mediants k _
    rw [e]
    refine ⟨?_, mediants_unimodular _ ih.2⟩
    rw [mediants_length, ih.1]
    have : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
    omega


/-- Lists equal
      lengths n
      same entry, every place < n -/
theorem ext_getD {α : Type} (d : α) (n : Nat) {l r : List α} (hl : l.length = n) (hr : r.length = n)
    (h : ∀ i, i < n → l.getD i d = r.getD i d) : l = r :=
  List.ext_getElem (hl.trans hr.symm) fun i h1 h2 => by
    have := h i (hl ▸ h1)
    rwa [List.getD_eq_getElem _ _ h1, List.getD_eq_getElem _ _ h2] at this

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225…: 32 terms
      published -/
def fc_ebbff2f73a7fe732_t_published : List Rat := [2, 10, 18, 36, 54, 86, 118, 168, 218, 290, 362,
    460, 558, 686, 814, 976, 1138, 1338, 1538, 1780, 2022, 2310, 2598, 2936, 3274, 3666, 4058, 4508,
    4958, 5470, 5982, 6560]

/-- ॐ.1,0|2,3,5.1,0|2,6
      40 terms
      published -/
def fc_0e04cd616d5645f4_t_published : List Rat := [1, 1, 1, 2, 4, 8, 17, 37, 82, 185, 423, 978,
    2283, 5373, 12735, 30372, 72832, 175502, 424748, 1032004, 2516347, 6155441, 15101701, 37150472,
    91618049, 226460893, 560954047, 1392251012, 3461824644, 8622571758, 21511212261, 53745962199,
    134474581374, 336908488839, 845139060165, 2122553644686, 5336735929371, 13432403613621,
    33843022209066, 85349327734485]

/-- ॐ.1,1,1,-1,-1
      32 terms -/
def fc_6ba18e85938de32f_t : List Rat := [1, 1, 2, 4, 7, 13, 24, 44, 81, 149, 274, 504, 927, 1705,
    3136, 5768, 10609, 19513, 35890, 66012, 121415, 223317, 410744, 755476, 1389537, 2555757,
    4700770, 8646064, 15902591, 29249425, 53798080, 98950096]

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2…
      40 terms
      published -/
def fc_5fb13fb7f49232b6_t_published : List Rat := [1, 2, 0, 0, 2, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0,
    2, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 2, 0, 0, 0]

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49…: 422 terms -/
def fc_a9fea81747df9e72_t : List Rat := [1, 4, 4, 0, 4, 8, 0, 0, 4, 4, 8, 0, 0, 8, 0, 0, 4, 8, 4, 0,
    8, 0, 0, 0, 0, 12, 8, 0, 0, 8, 0, 0, 4, 0, 8, 0, 4, 8, 0, 0, 8, 8, 0, 0, 0, 8, 0, 0, 0, 4, 12,
    0, 8, 8, 0, 0, 0, 0, 8, 0, 0, 8, 0, 0, 4, 16, 0, 0, 8, 0, 0, 0, 4, 8, 8, 0, 0, 0, 0, 0, 8, 4, 8,
    0, 0, 16, 0, 0, 0, 8, 8, 0, 0, 0, 0, 0, 0, 8, 4, 0, 12, 8, 0, 0, 8, 0, 8, 0, 0, 8, 0, 0, 0, 8,
    0, 0, 8, 8, 0, 0, 0, 4, 8, 0, 0, 16, 0, 0, 4, 0, 16, 0, 0, 0, 0, 0, 8, 8, 0, 0, 0, 0, 0, 0, 4,
    16, 8, 0, 8, 8, 0, 0, 0, 8, 0, 0, 0, 8, 0, 0, 8, 0, 4, 0, 8, 0, 0, 0, 0, 12, 16, 0, 0, 8, 0, 0,
    0, 0, 8, 0, 8, 8, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 8, 8, 0, 4, 8, 0, 0, 12, 0, 8, 0, 0, 16, 0,
    0, 8, 0, 0, 0, 8, 0, 0, 0, 0, 0, 8, 0, 0, 16, 0, 0, 0, 12, 8, 0, 0, 8, 0, 0, 8, 8, 8, 0, 0, 0,
    0, 0, 0, 8, 4, 0, 8, 8, 0, 0, 0, 0, 16, 0, 0, 0, 0, 0, 4, 8, 0, 0, 16, 8, 0, 0, 0, 16, 0, 0, 0,
    8, 0, 0, 8, 0, 8, 0, 0, 8, 0, 0, 0, 8, 0, 0, 0, 0, 0, 0, 4, 12, 16, 0, 8, 8, 0, 0, 8, 0, 8, 0,
    0, 0, 0, 0, 0, 16, 8, 0, 0, 0, 0, 0, 0, 8, 8, 0, 0, 8, 0, 0, 8, 0, 0, 0, 4, 24, 0, 0, 8, 0, 0,
    0, 0, 8, 0, 0, 0, 8, 12, 0, 16, 0, 0, 0, 0, 0, 8, 0, 0, 8, 0, 0, 0, 8, 0, 0, 8, 0, 0, 0, 8, 4,
    8, 0, 0, 16, 0, 0, 0, 8, 16, 0, 0, 8, 0, 0, 0, 16, 0, 0, 0, 0, 0, 0, 0, 0, 8, 0, 8, 8, 0, 0, 4,
    0, 8, 0, 0, 8, 0, 0, 12, 8, 0, 0, 8, 8, 0, 0, 0, 8, 16, 0, 0, 0, 0, 0, 8, 0, 0, 0, 0, 8]

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….8,-40,-4,-11/5,-18/11,-509/605…: 40 terms
      published -/
def fc_134348cafe649bc2_t_published : List Rat := [1, 8, 24, 32, 24, 48, 96, 64, 24, 104, 144, 96,
    96, 112, 192, 192, 24, 144, 312, 160, 144, 256, 288, 192, 96, 248, 336, 320, 192, 240, 576, 256,
    24, 384, 432, 384, 312, 304, 480, 448]

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…: 40 terms
      published -/
def fc_b789874e082949b3_n_published : List Nat := [5, 13, 17, 29, 37, 41, 53, 61, 73, 89, 97, 101,
    109, 113, 137, 149, 157, 173, 181, 193, 197, 229, 233, 241, 257, 269, 277, 281, 293, 313, 317,
    337, 349, 353, 373, 389, 397, 401, 409, 421]

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×5/2,-17/4,-93/34,52/289,467/34,-10115/52…: 40 terms
      published -/
def fc_eb729fa09ae5f58d_n_published : List Nat := [2, 5, 4, 12, 6, 9, 23, 11, 27, 34, 22, 10, 33,
    15, 37, 44, 28, 80, 19, 81, 14, 107, 89, 64, 16, 82, 60, 53, 138, 25, 114, 148, 136, 42, 104,
    115, 63, 20, 143, 29]

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3: 40 terms -/
def fc_027a2919a0af532a_n : List Nat := [2, 3, 4, 5, 6, 5, 7, 6, 8, 8, 9, 10, 10, 8, 11, 10, 11, 13,
    10, 12, 14, 15, 13, 15, 16, 13, 14, 16, 17, 13, 14, 16, 18, 17, 18, 17, 19, 20, 20, 15]

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3: 40 terms -/
def fc_0b48b08728bd58d6_n : List Nat := [1, 2, 1, 2, 1, 4, 2, 5, 3, 5, 4, 1, 3, 7, 4, 7, 6, 2, 9, 7,
    1, 2, 8, 4, 1, 10, 9, 5, 2, 12, 11, 9, 5, 8, 7, 10, 6, 1, 3, 14]

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3.0×|1: 40 terms -/
def fc_bc4fc2c36e9665a4_n : List Nat := [0, 1, 2, 4, 5, 8, 9, 10, 13, 16, 17, 18, 20, 25, 26, 29,
    32, 34, 36, 37, 40, 41, 45, 49, 50, 52, 53, 58, 61, 64, 65, 68, 72, 73, 74, 80, 81, 82, 85, 89]

/-- ॐ.1,1,2
      40 terms -/
def fc_32e51ddc7284c090_n : List Nat := [1, 1, 2, 5, 13, 34, 89, 233, 610, 1597, 4181, 10946, 28657,
    75025, 196418, 514229, 1346269, 3524578, 9227465, 24157817, 63245986, 165580141, 433494437,
    1134903170, 2971215073, 7778742049, 20365011074, 53316291173, 139583862445, 365435296162,
    956722026041, 2504730781961, 6557470319842, 17167680177565, 44945570212853, 117669030460994,
    308061521170129, 806515533049393, 2111485077978050, 5527939700884757]

/-- ॐ.1,1,0
      32 terms -/
def fc_98191cddc4103f21_n : List Nat := [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144, 233, 377, 610,
    987, 1597, 2584, 4181, 6765, 10946, 17711, 28657, 46368, 75025, 121393, 196418, 317811, 514229,
    832040, 1346269, 2178309]

/-- ॐ.-2,-4,2
      40 terms -/
def fc_473323cfa83d6ec0_t : List Rat := [1, -2, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….8,-40,-4,-11/5,-18/11,-509/605….24,-552,-532/23,129/529,1330/2967,-65665/16641…: 40 terms -/
def fc_414dc3682a92c06f_t : List Rat := [1, 24, 24, 96, 24, 144, 96, 192, 24, 312, 144, 288, 96,
    336, 192, 576, 24, 432, 312, 480, 144, 768, 288, 576, 96, 744, 336, 960, 192, 720, 576, 768, 24,
    1152, 432, 1152, 312, 912, 480, 1344]

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….240,-55440,-53308/231,-71647/53361,-99706874/16550457,2858176167/5133292609…: 40 terms -/
def fc_1136f25b3afcea1e_t : List Rat := [1, 240, 2160, 6720, 17520, 30240, 60480, 82560, 140400,
    181680, 272160, 319680, 490560, 527520, 743040, 846720, 1123440, 1179360, 1635120, 1646400,
    2207520, 2311680, 2877120, 2920320, 3931200, 3780240, 4747680, 4905600, 6026880, 5853600,
    7620480, 7150080, 8987760, 8951040, 10614240, 10402560, 13262640, 12156960, 14817600, 14770560]

/-- ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025…: 40 terms -/
def fc_3a9a710535b1b013_t : List Rat := [1, 120, 83160, 81681600, 93699005400, 117386113965120,
    155667030019300800, 214804163196079142400, 305240072216678400087000,
    443655767845074392936328000, 656486312795713480715743268160, 985646873056680684690542988249600,
    1497786250388951255453847206769124800, 2299241651370858900383998675261515840000,
    3560251685571826433222298030346561248960000, 5554245802945245454595369624089460192733081600,
    8721738890392447591431363764108524712997083223000,
    13774460761259199831096363132750092317866900076104000,
    21865397620346985377975126061775131112067443213399080000,
    34866992128729358679641555532900021787099170706630643520000,
    55827110111954369003114678433725205384304901681068121718830400,
    89717620105411604996583064369844750214297576041392598589931200000,
    144665314721631510541195841478454408040322818681805918477496929600000,
    233978995274617865854920669169493810340670653861862455151208126784000000,
    379492401018156645869996758039679406254602426354470973939073793395871000000,
    617084517697330855475777614717311598132843907555372427580002471950702368965120,
    1005807036830233221155583971818924773330805363413301877619036664528423718107046400,
    1642994149559839868252929603353572881281007968374205971907390529214574869803220275200,
    2689304197504659684352275678180195051466035879983182589509120919569511850437580449472000,
    4410266578092706947469983931938233146113685994487574202199603684825979867344342210605568000,
    7245283940414656589013633380808839150949921433655175512133557813514004747848115257854173900800,
    11922345645945584636060887386772721466598405106156267334524915460252965033372502436814394519552000,
    19648913396838150971271799095689766676184472521575747722945749667563140563067995981993957224454231000,
    32429843464046693029546459485512540426872786665520693060400916688990520662924476427107769326997799880000,
    53597342900434753902143751901299871610116094554922639314016727483923297925351551988479622238560707199720000,
    88695095679964416635154519583667302777102326808549825241128427220166455196663651956414087251947220430405542400,
    146954405402280138377787407121824984837608302959135936402535580329137056604815795545881419671350607763682956584000,
    243760620686331793586037960184274655357940927221285338337370160560666377962651940446828407913638675717296055468992000,
    404777144692612682271721272205837242892072273989714849131739809300457189348398581776607769109807299283303661667380800000,
    672845778150410190208410198927300075137776614531625780931335682950700877928007986990256805422417673079516907953332595200000]

/-- ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025….0×|1,2,3,4,5,6: 40 terms
      published -/
def fc_1a38ea1ac203827a_z_published : List Int := [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, -3, -5, 7, 0, 9,
    0, -11, 0, 0, 13, 0, -15, 0, 0, 0, 0, -17, 0, 19, 0, 0, 0, -21, 0, 0, 4, -23, 8, 0]

/-- ॐ.-2,-4,2.1/6×1/288,53/2903040,437/45792,41172563/1967816410560,35152528139/3770748009792,784408979083791131875/36915562924736186853347328…: 40 terms
      published -/
def fc_d7fba0e7621d85c6_t_published : List Rat := [1/6, 1/1728, 11/2177280, 43/752467968,
    3647/4980477984768, 19321/1912503546150912, 887755/6065070336720764928,
    13278239/6046408581838547189760, 169322309/5006426305762317073121280,
    946790129/1781109782191205509308088320, 695619678931/81914926250135617251982536867840,
    3706714040407/26961712868616066021223966420500480,
    52712689735327/23421522744128217352350210829634764800,
    180627845566435/4856686956222427150183339717633064828928,
    21220049251062905/34249356415280556263092911688748373173600256,
    116665876092350635/11224340805890565749118449403098777194548166656,
    47399266691798458135/270170607348805652456490697677710347639044987420672,
    1368942505379825278243/459781251779058346725955078229703427982083833137725440,
    545392648191773294737/10741991368095224394528028031782948660283460656654450688,
    27482331507062499900041/31605841845846446175294574152757268187921585430433246478336,
    4709137036468180016005591/314998407147326842481220477348295591961528638054511780516855808,
    27394496337772503966933049/106208243424503567572204679972264347884784680304038313508902797312,
    1196862337350476450154715973/268089366076642261029932464283478426032896027911635315075728130703360,
    47470004289295648008392745173/612530583611912238001189694394891507799960844572504367885023633031036928,
    9840463015598041037910878011379/7295161055424222170053147831771532978130580472367730531591326998297560743936,
    172570661260283549629420552545341/7332083503214940682260763763654784818509690349044203943261421877799148398313472,
    504887265612927145222720053712475/1226614440184899488255859537872600471990679961922453883213851989438869296753147904,
    2884855869508270625074635588206839/399922594837642701076627411593179927471678297019245341545950233537804932979139543040,
    2452062682024830791686533124147493245/19358493156672997531234795834614830297223070974194782304736648624537570463815037064577024,
    1307687441623520313626548342879507525/586868003065455083052170652670428539536867835849273400396226821459665294060919018378756096,
    48803581170973300024127447822221796905/1242926749000796700980797221611628281124895886379352661354422350886676889570782997636200792064,
    841819522003671710151033276115559422441/1214726574892319608617560773173751337828553986268712922283692506073116876207406544050487646224384,
    17320280164657459358571650257899192942391/1413941733174660024430840739974246557232436840016781841538218077069108043905421217274767620205182976,
    101879721406215908466532076455903307475679/469863714408810100426248615129903471326471319144038273495777084072195903820878435278999701483568496640,
    90841187888934865508604823499060614041858511/23637454919437789221103009659636253778444881897163572710047885937543126745273818945600128086998125893386240,
    40372427678626526379813134083077978313973779/591964088417224634406753633215238355494967477076792081782068795653253956751205204898507555570040022373498880,
    12725626997062979017202377360377838765867552621/10501976529953377723905415541020381599082859352054022723676351877183398548445705364943376211637249187911953285120,
    37130915413792342945575736016388424847281934732453/1722761493496615018888716538634804252935358959660561702423743298402003903473688487307007231087733212537166535170457600,
    107581428619276616835122335229617825102058224137205/280327750221769195873571955166655348037641609915966600218391509515974075173238590654596216642595948344047738602936860672,
    623956036119767665180525003387873478239258842718235/91219378046190246387119726086437875330274651663044923832104125486133070487541118538202114340219273788421560239417999753216]

/-- ॐ.-2,-4,2.1/3×1/108,43/408240,47/2322,3167863/35980504560,417626071/22067333658,4215743148083092325/48658796502267551844816…: 40 terms
      published -/
def fc_cb1193cd9c37d236_t_published : List Rat := [1/3, 1/324, 13/204120, 43/26453952,
    1337/29182488192, 479/350189858304, 70631/1665821320510464, 373529/276782619407892480,
    5019547/114588004434867486720, 66205361/45862163657343434096640,
    5641967293/117180241942599702718709760, 1954582763/1205282488552454085106728960,
    86482650037/1570535486170306475245594214400, 12773257805/6784713300255723973060967006208,
    774430968985/11961449548350841364506484831944704,
    52633939803935/23520334449833047516193716932993613824,
    7330454051978905/94355994608068950168028484684546832334848,
    54347470723610801/20072093398443758490289695832894507969413120,
    199823490791392133/2110273394926997270175028511280394841943441408,
    286453202919384827/86236037111611347905530894839350189216715767808,
    50213681562986626841/429734073551108180001238648421752612141329297702912,
    13993453923792164029/3395947312940464641961007855820679178872943718432768,
    208075570045329906383/1428667137002162915652898421204560147577012834103459840,
    8419047026595810682669/1632109337311270914841871156384089512591979461679792521216,
    5337117270032211815277193/29157320779490625075815271254750536657229897597480661090828288,
    7944904338603156598872359/1221037188561525768481080339076491861645627548367965644048564224,
    260272970237083985369900621/1123497864910552121798885803754969747050641535974806976718096564224,
    5106013111501202344268817601/618135806430032073050103962971602223094277494132554178133956524769280,
    14856958419040829053948255655/50372448807625522752919381127976748434700940521856505934479875345743872,
    251601690656108311621201925/23860633645717352882961812113252143995384656036668871232122046216404992,
    17606366098631596292248489787/46647134359858005948005885701541615203451657049042953955896360996356227072,
    205531914570375558864697956547/15196259901624562199979884601000573398737562768501337393632335831468704006144,
    21454779504233222046336711216817/44221116313727476001941464188911668590326307656338891815470097269573928657879040,
    249601424610232346995868388030947/14327641685647702224629034397207380623265723680653800948212311515341952885152808960,
    75214829203363646608185197539709383/120130218636012305927045606284238993338611932332708067586114097634052628905510630850560,
    8469635424774434405777530207356179/376059814860560262032490593585443805233915614258912211573922392593556055704207192227840,
    24342547426972815084294657526646558617/30022380446046410807567320667488691757963023876386237437508665300026212942980139193173278720,
    499548696841901679546492612161088268127/17100418889679585772310262922659997305426062092878626748652195933905341563960468324001985331200,
    1465406481275510073386646358057883462855/1391290080864331098435162991387617380769464411876605072270342661182538589643823702840801526546432,
    25807287200891569069968126448870795240415/679094109080584675371261894393665086218695460467147078392318942569928965625629481137255643814559744]

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4….-1,-3/2,5/3,5/36,17/15,21/100…: 40 terms
      published -/
def fc_bab292deea21a0df_t_published : List Rat := [1, -1, -1/2, -1/2, -5/8, -7/8, -21/16, -33/16,
    -429/128, -715/128, -2431/256, -4199/256, -29393/1024, -52003/1024, -185725/2048, -334305/2048,
    -9694845/32768, -17678835/32768, -64822395/65536, -119409675/65536, -883631595/262144,
    -1641030105/262144, -6116566755/524288, -11435320455/524288, -171529806825/4194304,
    -322476036831/4194304, -1215486600363/8388608, -2295919134019/8388608, -17383387729001/33554432,
    -32968493968795/33554432, -125280277081421/67108864, -238436656380769/67108864,
    -14544636039226909/2147483648, -27767032438524099/2147483648, -106168065206121555/4294967296,
    -203236010537432691/4294967296, -1558142747453650631/17179869184,
    -2989949596465113373/17179869184, -11487701081155435591/34359738368,
    -22091732848375837675/34359738368]

/-- ॐ.1.1,(1,2).2,0|2,5
      40 terms
      published -/
def fc_ac46834c855d5ae2_t_published : List Rat := [1, 2, 4, 9, 23, 65, 197, 626, 2056, 6918, 23714,
    82500, 290512, 1033412, 3707852, 13402697, 48760367, 178405157, 656043857, 2423307047,
    8987427467, 33453694487, 124936258127, 467995871777, 1757900019101, 6619846420553,
    24987199492705, 94520750408709, 358268702159069, 1360510918810437, 5175497420902741,
    19720133460129650, 75254198337177848, 287590328749420958, 1100534370899151722,
    4216819865806452984, 16176618251666906476, 62127422576288648840, 238861285363295350240,
    919286657093271150630]

/-- ॐ.1,0|2,3,5.2,2,(2,1).3,0|2,5
      40 terms
      published -/
def fc_dbe82fe9083facd9_t_published : List Rat := [1, 3, 9, 29, 99, 351, 1275, 4707, 17577, 66197,
    250953, 956385, 3660541, 14061141, 54177741, 209295261, 810375651, 3143981871, 12219117171,
    47564380971, 185410909791, 723668784231, 2827767747951, 11061198475551, 43308802158651,
    169719408596403, 665637941544507, 2612577367192619, 10261267967953059, 40328534467494099,
    158593116032355523, 624021469287616611, 2456645610230207145, 9676074044246472885,
    38129115519487049625, 150315393336149895057, 592827933612986674261, 2338958497948612884093,
    9231579146641874238693, 36448594015840906254293]

/-- ॐ.3
      32 terms -/
def fc_220052c56f896edc_t : List Rat := [1, 3, 9, 27, 81, 243, 729, 2187, 6561, 19683, 59049,
    177147, 531441, 1594323, 4782969, 14348907, 43046721, 129140163, 387420489, 1162261467,
    3486784401, 10460353203, 31381059609, 94143178827, 282429536481, 847288609443, 2541865828329,
    7625597484987, 22876792454961, 68630377364883, 205891132094649, 617673396283947]

/-- ॐ.4
      32 terms -/
def fc_4b75b2c24db0aea3_t : List Rat := [1, 4, 16, 64, 256, 1024, 4096, 16384, 65536, 262144,
    1048576, 4194304, 16777216, 67108864, 268435456, 1073741824, 4294967296, 17179869184,
    68719476736, 274877906944, 1099511627776, 4398046511104, 17592186044416, 70368744177664,
    281474976710656, 1125899906842624, 4503599627370496, 18014398509481984, 72057594037927936,
    288230376151711744, 1152921504606846976, 4611686018427387904]

/-- ॐ.5
      32 terms -/
def fc_822109b6016aa1d7_t : List Rat := [1, 5, 25, 125, 625, 3125, 15625, 78125, 390625, 1953125,
    9765625, 48828125, 244140625, 1220703125, 6103515625, 30517578125, 152587890625, 762939453125,
    3814697265625, 19073486328125, 95367431640625, 476837158203125, 2384185791015625,
    11920928955078125, 59604644775390625, 298023223876953125, 1490116119384765625,
    7450580596923828125, 37252902984619140625, 186264514923095703125, 931322574615478515625,
    4656612873077392578125]

/-- ॐ.1.1,(1,2).5,17,134/17,4705/289,636166/79985,357139281/22137025…: 40 terms -/
def fc_d1a78e0aef26a94c_t : List Rat := [1, 5, 42, 429, 4862, 58786, 742900, 9694845, 129644790,
    1767263190, 24466267020, 343059613650, 4861946401452, 69533550916004, 1002242216651368,
    14544636039226909, 212336130412243110, 3116285494907301262, 45950804324621742364,
    680425371729975800390, 10113918591637898134020, 150853479205085351660700,
    2257117854077248073253720, 33868773757191046886429490, 509552245179617138054608572,
    7684785670514316385230816156, 116157871455782434250553845880, 1759414616608818870992479875972,
    26700952856774851904245220912664, 405944995127576985730643443367112,
    6182127958584855650487080847216336, 94295850558771979787935384946380125,
    1440418573150919668872489894243865350, 22033725021956517463358552614056949950,
    337485502510215975556783793455058624700, 5175569924646105559418940193995065716350,
    79463489365077377841208237632349268884500, 1221395654430378811828760722007962130791020,
    18793142726809884575211361279087545193250040, 289450081175264899454283846029490767264392230]

/-- ॐ.1,0|2,3,5.24,1944,10936/81,25510625/6561,111824536/860625,453188821239/112890625…: 40 terms -/
def fc_2351247eceb05ee2_t : List Rat := [1, 24, 2520, 369600, 63063000, 11732745024, 2308743493056,
    472518347558400, 99561092450391000, 21452752266265320000, 4705360871073570227520,
    1047071828879079131681280, 235809301462142612780721600, 53644737765488792839237440000,
    12309355935372581458927646400000, 2845616726065971560165538537369600,
    662122768410971464603908403461821400, 154947239832579302317200400901307816000,
    36444483508769835489463328862198552360000, 8610866011709053126435963078302810024000000,
    2042816020019820636556288572807323741663688000,
    486416530574515425740015161277900130114159552000,
    116208234766895032046535477880505689612585293120000,
    27847569459665474746129752669311877115315047590400000,
    6691877303402077581572134923129867137007521375391000000,
    1612207508215775948685323966297082670959348818240567745024,
    389331602233229211152865128034053756179105777680467882942976,
    94225249893933851517361908169899905252503960107188133206446080,
    22850481565476972238692017121763499435405429203180687792114982400,
    5551910927966632659570382537159227679460849560780346273463101952000,
    1351305509675462567298580067504357834633146991896278787780793878573056,
    329441851278706850454268952589630107569011507503321499543092846291288064,
    80440193239774582229144466847828078938588289536562357111947200414324823000,
    19669604844329085506496435972283504107501066381076633605311900957143642920000,
    4816250678537599211893469372708624300582570800008034617888487110305199527400000,
    1180808294871326157183258546239035885035769806437160531361041491380318060859558400,
    289851384278777263514627741223431982004168739559441909012709233700239380545078977600,
    71230893282665354966922897708716806007711533439013493884149883180290047962606781632000,
    17523952485420846567292589395849461492573645475044080028788688821329776087374507726400000,
    4315608969236185907171391200692916388451803730734721429150151440939104741918192377664000000]

/-- ॐ.1.-1,-2,3/2,3/4,-3/2,-2/3…
      40 terms -/
def fc_546371fca5798fe7_t : List Rat := [1, -1, -1, 0, -1, 1, -1, 0, 0, 1, -1, 0, -1, 1, 1, 0, -1,
    0, -1, 0, 1, 1, -1, 0, 0, 1, 0, 0, -1, -1, -1, 0, 1, 1, 1, 0, -1, 1, 1, 0]

/-- ॐ.2×3,-3,-1/3,-1/9,1/3: 32 terms -/
def fc_22b38da477e713d2_t : List Rat := [2, 6, 12, 20, 30, 42, 56, 72, 90, 110, 132, 156, 182, 210,
    240, 272, 306, 342, 380, 420, 462, 506, 552, 600, 650, 702, 756, 812, 870, 930, 992, 1056]

/-- ॐ.1,0|2,3,5.3,-6,-3,1,3,-13…
      40 terms
      published -/
def fc_8359eae4352147a9_t_published : List Rat := [1, 3, 3, 9, 3, 9, 9, 27, 3, 9, 9, 27, 9, 27, 27,
    81, 3, 9, 9, 27, 9, 27, 27, 81, 9, 27, 27, 81, 27, 81, 81, 243, 3, 9, 9, 27, 9, 27, 27, 81]

/-- ॐ.1,0|2,3,5.4,-12,-4,1,4,-21…
      40 terms
      published -/
def fc_b4b058e224bc9ca5_t_published : List Rat := [1, 4, 4, 16, 4, 16, 16, 64, 4, 16, 16, 64, 16,
    64, 64, 256, 4, 16, 16, 64, 16, 64, 64, 256, 16, 64, 64, 256, 64, 256, 256, 1024, 4, 16, 16, 64,
    16, 64, 64, 256]

/-- ॐ.1,-1,-2,-2,1,-1/2…
      40 terms
      published -/
def fc_cb0931d74038007e_n_published : List Nat := [1, 1, 0, 1, 1, 0, 0, 1, 1, 1, 0, 0, 1, 0, 0, 1,
    1, 1, 0, 1, 1, 0, 0, 0, 1, 1, 0, 0, 1, 0, 0, 1, 1, 1, 0, 1, 1, 0, 0, 1]

/-- ॐ.2×4,-6,1/3,-113/18,-1151/339,-4053/25538…: 40 terms
      published -/
def fc_db7656d144527e8e_t_published : List Rat := [2, 8, 20, 28, 50, 82, 126, 184, 258, 350, 462,
    596, 754, 938, 1150, 1392, 1666, 1974, 2318, 2700, 3122, 3586, 4094, 4648, 5250, 5902, 6606,
    7364, 8178, 9050, 9982, 10976, 12034, 13158, 14350, 15612, 16946, 18354, 19838, 21400]

/-- ॐ.-1,-1,1
      40 terms
      published -/
def fc_f03564527ade247d_t_published : List Rat := [1, -1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0,
    0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0]

/-- ॐ.1,1,-1,-1,1.2,2,4,6,6,12…
      40 terms -/
def fc_db864ea463f8ed90_t : List Rat := [1, 2, 6, 24, 120, 720, 5040, 40320, 362880, 3628800,
    39916800, 479001600, 6227020800, 87178291200, 1307674368000, 20922789888000, 355687428096000,
    6402373705728000, 121645100408832000, 2432902008176640000, 51090942171709440000,
    1124000727777607680000, 25852016738884976640000, 620448401733239439360000,
    15511210043330985984000000, 403291461126605635584000000, 10888869450418352160768000000,
    304888344611713860501504000000, 8841761993739701954543616000000,
    265252859812191058636308480000000, 8222838654177922817725562880000000,
    263130836933693530167218012160000000, 8683317618811886495518194401280000000,
    295232799039604140847618609643520000000, 10333147966386144929666651337523200000000,
    371993326789901217467999448150835200000000, 13763753091226345046315979581580902400000000,
    523022617466601111760007224100074291200000000, 20397882081197443358640281739902897356800000000,
    815915283247897734345611269596115894272000000000]

/-- ॐ.1.1,(1,2).-1×3,0|2,5: 38 terms
      published -/
def fc_2c87dfbdecacc530_t_published : List Rat := [-1, -3, -9, -28, -90, -297, -1001, -3432, -11934,
    -41990, -149226, -534888, -1931540, -7020405, -25662825, -94287120, -347993910, -1289624490,
    -4796857230, -17902146600, -67016296620, -251577050010, -946844533674, -3572042254128,
    -13505406670700, -51166197843852, -194214400834356, -738494264901008, -2812744285440936,
    -10729649537134605, -40989428837821289, -156802065535194912, -600607911737487654,
    -2303341452757570498, -8843512890953152230, -33991005938761288872, -130783058462384959036,
    -503691508942969098990]

/-- ॐ.1.1,(1,2).-1×5,-5,0,0|3: 36 terms
      published -/
def fc_7104821ac067b336_t_published : List Rat := [-1, -5, -20, -75, -275, -1001, -3640, -13260,
    -48450, -177650, -653752, -2414425, -8947575, -33266625, -124062000, -463991880, -1739969550,
    -6541168950, -24647883000, -93078189750, -352207870014, -1335293573130, -5071418015120,
    -19293438101000, -73514652074500, -280531912316292, -1072007803888560, -4101918749601365,
    -15715143261459775, -60278571820325425, -231469715790049632, -889789498870352080,
    -3423885943288280470, -13187694661947683150, -50841248199001927800, -196174587693577438554]

/-- ॐ.1.1,(1,2).7,-14,-1/2,-1/4,1/2,0|4
      34 terms
      published -/
def fc_96abc2975683e048_t_published : List Rat := [1, 7, 35, 154, 637, 2548, 9996, 38760, 149226,
    572033, 2187185, 8351070, 31865925, 121580760, 463991880, 1771605360, 6768687870, 25880277150,
    99035193894, 379300783092, 1453986335186, 5578559816632, 21422369201800, 82336410323440,
    316729578421620, 1219408876923237, 4698561476816109, 18118635760271270, 69923143311577493,
    270048001755057904, 1043699033810088656, 4036581322613551712, 15622345984153409270,
    60501085356812294082]

/-- ॐ.1.1,(1,2).-1×13,-65,-12/5,-74/25,223/370,-3555/5476…: 28 terms
      published -/
def fc_9864bc739444bcb7_t_published : List Rat := [-1, -13, -104, -663, -3705, -19019, -92092,
    -427570, -1924065, -8454225, -36463440, -154969620, -650872404, -2707475148, -11173706960,
    -45812198536, -186803188858, -758201178306, -3065415516592, -12352414499425, -49634247352235,
    -198954083924505, -795816335698020, -3177498557750790, -12667055061303825, -50428212886159017,
    -200519284375732896, -796507157381383448]

/-- ॐ.1.1,(1,2).15,-90,-55/18,-1405/324,63347/126450,-55249416/49350625…: 26 terms
      published -/
def fc_48adbcc885263614_t_published : List Rat := [1, 15, 135, 950, 5775, 31878, 164450, 807300,
    3817125, 17530500, 78676884, 346618440, 1504152860, 6446369400, 27341497800, 114955808528,
    479755088010, 1989572570865, 8206149492625, 33688403180250, 137737442716965, 561152544402450,
    2279079007118550, 9231052271395500, 37298974028224125, 150389463281799672]

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.-1×-2,-7,26/7,-4/49,79/7,-126|5,6…: 76 terms -/
def fc_0ac4d1c5bdd69d45_z : List Int := Alkanes.A042944.take 76

/-- ॐ.2,-1,0.1,2,5,12,9,30….1,1,-2,0|3
      32 terms -/
def fc_56fd90302f35a5b6_t : List Rat := Address.fc_56fd90302f35a5b6_terms.map (↑)

/-- ॐ.1,1,2
      40 terms -/
def fc_32e51ddc7284c090_t : List Rat := fc_32e51ddc7284c090_n.map (↑)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3: 40 terms -/
def fc_027a2919a0af532a_t : List Rat := fc_027a2919a0af532a_n.map (↑)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3: 40 terms -/
def fc_0b48b08728bd58d6_t : List Rat := fc_0b48b08728bd58d6_n.map (↑)

/-- ॐ.1.1,(1,2).9,-27,-10/9,-73/81,460/657,-243/5329|5…: 32 terms
      published -/
def fc_570f2062aaa24ff0_t_published : List Rat := Address.fc_570f2062aaa24ff0_terms.map (↑)

/-- ॐ.1.1,(1,2).-1×11,-44,-7/4,-29/16,79/116,-236/841|6…: 30 terms
      published -/
def fc_f78a6082a6541fd7_t_published : List Rat := (Address.fc_f78a6082a6541fd7_terms.take 30).map (↑)

/-- ॐ.1,1,-1,-1,1 -> ॐ.1,1,-1,-1,1.2×5,-16,-53/16,135/256,-397/2160,-4624/18225…: 32 terms = fold -/
def fc_ebbff2f73a7fe732_t : List Rat :=
    Origami.partialSums (((Origami.A008619.take 33).drop 1).map fun a => 2 * a ^ 2)

/-- ॐ.(0,1).(1), ॐ.1,0|2,3,5 -> ॐ.1,0|2,3,5.1,0|2,6: 40 terms = fold -/
def fc_0e04cd616d5645f4_t : List Rat :=
    (List.range 40).map (fun n => ((List.range (n / 2 + 1)).map fun k =>
      (-1) ^ k * Origami.A007318.getD (Origami.row0 (n - k) + k) 0 * Origami.A001006.getD (n - 2 * k) 0).sum)

/-- ॐ.4,-7,-8/7,-8/49,1/7 -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2…: 40 terms = fold -/
def fc_5fb13fb7f49232b6_t : List Rat :=
    (List.range 40).map (fun n => if n = 0 then (1 : Rat) else if Origami.A000290_1.contains ((n : Nat) : Rat) then 2 else 0)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49… -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….8,-40,-4,-11/5,-18/11,-509/605…: 40 terms = fold -/
def fc_134348cafe649bc2_t : List Rat :=
    (Origami.polyMul (fc_a9fea81747df9e72_t.take 40) (fc_a9fea81747df9e72_t.take 40)).take 40

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49… -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…: 40 terms = fold -/
def fc_b789874e082949b3_n : List Nat :=
    (List.range 422).filter (fun p => twoDivisors p && fc_a9fea81747df9e72_t.getD p 0 == 8)

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369… -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×5/2,-17/4,-93/34,52/289,467/34,-10115/52…: 40 terms = fold -/
def fc_eb729fa09ae5f58d_n : List Nat :=
    (fc_b789874e082949b3_n.take 40).map (fun p => ((List.range p).find? fun x => (x * x + 1) % p == 0).getD 0)

/-- ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025… -> ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025….0×|1,2,3,4,5,6: 40 terms = fold -/
def fc_1a38ea1ac203827a_z : List Int :=
    ((List.range 182).filter fun p => 5 ≤ p && twoDivisors p).map (curveTrace (-262537412640768000))

/-- ॐ.-2,-4,2, ॐ.1,0|2,3,5.2,2,(2,1) -> ॐ.-2,-4,2.1/6×1/288,53/2903040,437/45792,41172563/1967816410560,35152528139/3770748009792,784408979083791131875/36915562924736186853347328…: 40 terms = fold -/
def fc_d7fba0e7621d85c6_t : List Rat :=
    diskTerms Origami.A000984 (Address.trim fc_473323cfa83d6ec0_t) (1/6 : Rat) 40

/-- ॐ.-2,-4,2, ॐ.1,0|2,3,5.2,2,(2,1) -> ॐ.-2,-4,2.1/3×1/108,43/408240,47/2322,3167863/35980504560,417626071/22067333658,4215743148083092325/48658796502267551844816…: 40 terms = fold -/
def fc_cb1193cd9c37d236_t : List Rat :=
    diskTerms Origami.A000984 (Address.trim fc_473323cfa83d6ec0_t) (1/3 : Rat) 40

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4… -> ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4….-1,-3/2,5/3,5/36,17/15,21/100…: 40 terms = fold -/
def fc_bab292deea21a0df_t : List Rat :=
    Origami.crease (Origami.G1.take 40)

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).2,0|2,5: 40 terms = fold -/
def fc_ac46834c855d5ae2_t : List Rat :=
    Origami.partialSums (Origami.A000108.take 40)

/-- ॐ.1,0|2,3,5.2,2,(2,1) -> ॐ.1,0|2,3,5.2,2,(2,1).3,0|2,5: 40 terms = fold -/
def fc_dbe82fe9083facd9_t : List Rat :=
    Origami.partialSums (Origami.A000984.take 40)

/-- ॐ.1,0|2,3,5 -> ॐ.1,0|2,3,5.3,-6,-3,1,3,-13…: 40 terms = fold -/
def fc_8359eae4352147a9_t : List Rat :=
    (List.range 40).map (fun n => (((List.range (n + 1)).filter fun i => (Origami.A007318.getD (Origami.row0 n + i) 0).num % 2 == 1).map fun i =>
      ((((List.range (n - i + 1)).filter fun j => (Origami.A007318.getD (Origami.row0 (n - i) + j) 0).num % 2 == 1).length : Nat) : Rat)).sum)

/-- ॐ.1,0|2,3,5.3,-6,-3,1,3,-13…, ॐ.1,0|2,3,5 -> ॐ.1,0|2,3,5.4,-12,-4,1,4,-21…: 40 terms = fold -/
def fc_b4b058e224bc9ca5_t : List Rat :=
    (List.range 40).map (fun n => (((List.range (n + 1)).filter fun i => (Origami.A007318.getD (Origami.row0 n + i) 0).num % 2 == 1).map fun i =>
      fc_8359eae4352147a9_t.getD (n - i) 0).sum)

/-- ॐ -> ॐ.1,-1,-2,-2,1,-1/2…: 40 terms = fold -/
def fc_cb0931d74038007e_n : List Nat :=
    (Nat.iterate (fun s : List Nat => s ++ [1] ++ s.reverse.map (fun c => 1 - c)) 6 []).take 40

/-- ॐ.4,-6,-2/3,-5/18,4/15,-3/50…, ॐ.2,-1,0 -> ॐ.2,-1,0.2×4,-6,1/3,-113/18,-1151/339,-4053/25538…: 40 terms = fold -/
def fc_db7656d144527e8e_t : List Rat :=
    let s := Origami.partialSums Origami.A000027;
    let onset := ((List.range 40).find? fun N => 1 ≤ N &&
      (let w := AlphaRoutes.euclidWord (N + 2) (s.getD (N - 1) 0).num.toNat (Origami.A000027.getD N 0).num.toNat; w.length == 2 && 1 ≤ w.headD 0)).getD 0;
    (List.range 40).map (fun N => if N < onset then 2 * Origami.A000292_1.getD N 0 else 2 * Origami.A000292_1.getD (N - 1) 0 + 2 * Origami.A000027.getD N 0)

/-- ॐ -> ॐ.-1,-1,1: 40 terms = fold -/
def fc_f03564527ade247d_t : List Rat :=
    (List.range 40).map (fun n => Origami.A000007.getD n 0 - (if n = 0 then 0 else Origami.A000007.getD (n - 1) 0))

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).-1×3,0|2,5: 38 terms = fold -/
def fc_2c87dfbdecacc530_t : List Rat :=
    keptRemainder Origami.A000108 1

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).-1×5,-5,0,0|3: 36 terms = fold -/
def fc_7104821ac067b336_t : List Rat :=
    keptRemainder Origami.A000108 2

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).7,-14,-1/2,-1/4,1/2,0|4: 34 terms = fold -/
def fc_96abc2975683e048_t : List Rat :=
    keptRemainder Origami.A000108 3

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).9,-27,-10/9,-73/81,460/657,-243/5329|5…: 32 terms = fold -/
def fc_570f2062aaa24ff0_t : List Rat :=
    keptRemainder Origami.A000108 4

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).-1×11,-44,-7/4,-29/16,79/116,-236/841|6…: 30 terms = fold -/
def fc_f78a6082a6541fd7_t : List Rat :=
    keptRemainder Origami.A000108 5

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).-1×13,-65,-12/5,-74/25,223/370,-3555/5476…: 28 terms = fold -/
def fc_9864bc739444bcb7_t : List Rat :=
    keptRemainder Origami.A000108 6

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).15,-90,-55/18,-1405/324,63347/126450,-55249416/49350625…: 26 terms = fold -/
def fc_48adbcc885263614_t : List Rat :=
    keptRemainder Origami.A000108 7

/-- ॐ.2,-1,0 -> ॐ.2,-1,0.0,3,0,-4/3,0,1/3… -/
theorem fc_1935b9bd5bc525d9_fold :
    (List.range 40).map (fun n => if n % 2 = 0 then Origami.A000027.getD n 0 else 0) = Origami.oddM.take 40 :=
  by decide +kernel

/-- ॐ -> ॐ.1,0|2,3,5 -/
theorem fc_618426fff905e8ff_fold :
    Origami.pascal 1 = [Origami.A000007.take 1] ∧ (Origami.pascal 40).flatten = Origami.A007318 :=
  by decide +kernel

/-- ॐ.2.1,1/3,1,4/15,1,9/35… -> ॐ.2.1,1/3,1,4/15,1,9/35….1/3,5/9,-1/75,111/625,-1247/6475,12120/67081… -/
theorem fc_b09f8694c2c1587c_fold :
    Origami.sfractionMoments (Origami.c_nu.take 40) 40 = Origami.nu.take 40 :=
  by decide +kernel

/-- ॐ.0,1,0.0,1/3,0,4/15,0,9/35… -> ॐ.0,1,0.0,1/3,0,4/15,0,9/35….1/3×4/5,23/175,104/345,8440/366597,67877/189267,3250912/82764539… -/
theorem fc_ec79573a28b1bc43_fold :
    Origami.jacobiMoments (List.replicate 40 0) (Origami.beta_nu0.take 40) 40 = Origami.nu0.take 40 :=
  by decide +kernel

/-- ॐ -> ॐ.ॐ -/
theorem fc_79eeae1258e587d6_fold :
    (mediantRow 0).map (fun x => ((x.1 : ℤ), (x.2 : ℤ))) = [SunyaAxiom.M2.act SunyaAxiom.J SunyaAxiom.Pair.given, SunyaAxiom.Pair.given] ∧
    ∀ n : ℕ, (mediantRow n).length = 2 ^ n + 1 ∧ unimodular (mediantRow n) = true :=
  ⟨by decide +kernel, mediantRow_laws⟩

/-- ॐ.1,1,-1,-1,1 -> ॐ.1,1,-1,-1,1.2×5,-16,-53/16,135/256,-397/2160,-4624/18225… -/
theorem fc_54f1d9e51e992a7a_fold :
    fc_ebbff2f73a7fe732_t = fc_ebbff2f73a7fe732_t_published :=
  by decide +kernel

/-- ॐ.(0,1).(1), ॐ.1,0|2,3,5 -> ॐ.1,0|2,3,5.1,0|2,6 -/
theorem fc_0e04cd616d5645f4_fold :
    fc_0e04cd616d5645f4_t = fc_0e04cd616d5645f4_t_published :=
  by decide +kernel

/-- ॐ.2,-1,0.1,2,5,12,9,30… -> ॐ.2,-1,0.1,2,5,12,9,30….1,1,-2,0|3 -/
theorem fc_56fd90302f35a5b6_fold :
    (List.range 6).flatMap (fun n => let ms := matchings (List.range (2 * n));
      (List.range (n * (n - 1) / 2 + 1)).map fun k => (((ms.filter fun m => crossings m == k).length : Nat) : Rat)) = fc_56fd90302f35a5b6_t.take 26 ∧
    (List.range 6).map (fun n => (((matchings (List.range (2 * n))).length : Nat) : Rat)) = Origami.A001147.take 6 :=
  by decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7 -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2… -/
theorem fc_5fb13fb7f49232b6_fold :
    fc_5fb13fb7f49232b6_t = fc_5fb13fb7f49232b6_t_published :=
  by decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2… -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49… -/
theorem fc_a9fea81747df9e72_fold :
    (Origami.polyMul (fc_5fb13fb7f49232b6_t.take 40) (fc_5fb13fb7f49232b6_t.take 40)).take 40 = fc_a9fea81747df9e72_t.take 40 :=
  by decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49… -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….8,-40,-4,-11/5,-18/11,-509/605… -/
theorem fc_7f1712200538b7e1_fold :
    fc_134348cafe649bc2_t = fc_134348cafe649bc2_t_published :=
  by decide +kernel

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25… -> ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….8,-40,-4,-11/5,-18/11,-509/605… -/
theorem fc_134348cafe649bc2_fold :
    (List.range 40).map (fun n => if n = 0 then 1 else 8 * Origami.A000203.getD (n - 1) 0 -
      (if n % 4 = 0 then 32 * Origami.A000203.getD (n / 4 - 1) 0 else 0)) = fc_134348cafe649bc2_t.take 40 :=
  by decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49… -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369… -/
theorem fc_b789874e082949b3_fold :
    fc_b789874e082949b3_n = fc_b789874e082949b3_n_published :=
  by decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369… -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×5/2,-17/4,-93/34,52/289,467/34,-10115/52… -/
theorem fc_eb729fa09ae5f58d_fold :
    fc_eb729fa09ae5f58d_n = fc_eb729fa09ae5f58d_n_published :=
  by decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…, ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×5/2,-17/4,-93/34,52/289,467/34,-10115/52… -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3 -/
theorem fc_027a2919a0af532a_fold :
    (List.range 40).all (fun i => let p := fc_b789874e082949b3_n.getD i 0; let x := fc_eb729fa09ae5f58d_n.getD i 0; let w := AlphaRoutes.euclidWord (p + 1) p x;
      w == w.reverse && SunyaAxiom.pair w == (p, x) && (SunyaAxiom.pair (w.take (w.length / 2))).1 == fc_027a2919a0af532a_n.getD i 0) = true :=
  by decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369…, ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×5/2,-17/4,-93/34,52/289,467/34,-10115/52… -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3 -/
theorem fc_0b48b08728bd58d6_fold :
    (List.range 40).all (fun i => let p := fc_b789874e082949b3_n.getD i 0; let x := fc_eb729fa09ae5f58d_n.getD i 0; let w := AlphaRoutes.euclidWord (p + 1) p x;
      w == w.reverse && SunyaAxiom.pair w == (p, x) && (SunyaAxiom.pair (w.take (w.length / 2 - 1))).1 == fc_0b48b08728bd58d6_n.getD i 0) = true :=
  by decide +kernel

/-- ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2×3/2,-1/4,1/2,0|3, ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3 -> ॐ.4,-7,-8/7,-8/49,1/7.2,-4,-2,-1/2,0,1/2….4,-12,-8/3,-7/9,-22/21,3/49….5×13/5,-84/25,-178/105,185/441,1817/777,-9072/1369….2,-3,-2,0|3.0×|1 -/
theorem fc_bc4fc2c36e9665a4_fold :
    (∀ a b c d : ℤ, (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) = (a * c - b * d) ^ 2 + (a * d + b * c) ^ 2) ∧
    (List.range 10).all (fun i => fc_bc4fc2c36e9665a4_n.contains (fc_027a2919a0af532a_n.getD i 0 ^ 2 + fc_0b48b08728bd58d6_n.getD i 0 ^ 2) && (List.range 10).all fun k =>
      let n := (fc_027a2919a0af532a_n.getD i 0 ^ 2 + fc_0b48b08728bd58d6_n.getD i 0 ^ 2) * (fc_027a2919a0af532a_n.getD k 0 ^ 2 + fc_0b48b08728bd58d6_n.getD k 0 ^ 2); 90 ≤ n || fc_bc4fc2c36e9665a4_n.contains n) = true ∧
    (List.range 90).filter (fun n => (List.range 10).any fun x => (List.range 10).any fun y => x * x + y * y == n) = fc_bc4fc2c36e9665a4_n.take 40 :=
  ⟨fun a b c d => by ring, by decide +kernel, by decide +kernel⟩

/-- ॐ.1,1,0 -> ॐ.1,1,0.1,1,2 -/
theorem fc_71d3b8692a036c36_fold :
    (List.range 38).map (fun n => Origami.A000045_1.getD n 0 ^ 2 + Origami.A000045_1.getD (n + 1) 0 ^ 2) = (fc_32e51ddc7284c090_t.take 40).drop 2 :=
  by decide +kernel

/-- ॐ.1,1,2 -> ॐ.1,1,2.1,1,0 -/
theorem fc_4e64428cec4cf831_fold :
    (List.range 32).all (fun n => n < 2 || (let w := AlphaRoutes.euclidWord (fc_32e51ddc7284c090_n.getD (n + 1) 0 + 1) (fc_32e51ddc7284c090_n.getD (n + 1) 0) (fc_32e51ddc7284c090_n.getD n 0);
      w == [2] ++ List.replicate (2 * n - 4) 1 ++ [2] && (SunyaAxiom.pair (w.take (w.length / 2))).1 == fc_98191cddc4103f21_n.getD n 0 &&
      (SunyaAxiom.pair (w.take (w.length / 2 - 1))).1 == fc_98191cddc4103f21_n.getD (n - 1) 0)) = true :=
  by decide +kernel

set_option maxHeartbeats 8000000 in
/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.-1×-2,-7,26/7,-4/49,79/7,-126|5,6… -> ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….2.4.-1×-2,-7,26/7,-4/49,79/7,-126|5,6….|5,31 -/
theorem fc_15547fd4762bea7c_fold :
    ((List.range 38).map (· + 1)).filter (fun k => Address.hdet fc_0ac4d1c5bdd69d45_z k == 0) = [5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 31, 32, 33, 34, 35, 36, 37, 38] := by
  have h : ∀ k ∈ (List.range 38).map (· + 1), (Address.hdet fc_0ac4d1c5bdd69d45_z k == 0) = ([5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 31, 32, 33, 34, 35, 36, 37, 38] : List Nat).contains k := by
    intro k hk
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hk
    rw [List.mem_range] at hi
    interval_cases i <;> decide +kernel
  rw [List.filter_congr h]
  decide +kernel

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….8,-40,-4,-11/5,-18/11,-509/605… -> ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….8,-40,-4,-11/5,-18/11,-509/605….24,-552,-532/23,129/529,1330/2967,-65665/16641… -/
theorem fc_414dc3682a92c06f_fold :
    (List.range 20).map (fun n => fc_134348cafe649bc2_t.getD (2 * n + 0) 0) = fc_414dc3682a92c06f_t.take 20 :=
  by decide +kernel

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25… -> ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….240,-55440,-53308/231,-71647/53361,-99706874/16550457,2858176167/5133292609… -/
theorem fc_1136f25b3afcea1e_fold :
    (List.range 40).map (fun i => ((divPower 1 (i + 1) : Nat) : Rat)) = Origami.A000203.take 40 ∧
    1 :: (List.range 39).map (fun i => ((240 * divPower 3 (i + 1) : Nat) : Rat)) = fc_1136f25b3afcea1e_t.take 40 :=
  by decide +kernel

/-- ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….240,-55440,-53308/231,-71647/53361,-99706874/16550457,2858176167/5133292609…, ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25… -> ॐ.1.1,1,0,0|3.3,-5,-2,1,-4/5,-21/25….120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025… -/
theorem fc_9f6478ca7f65a020_fold :
    Origami.logDerivative (deltaOverQ 40) = (List.range 39).map (fun i => -24 * Origami.A000203.getD i 0) ∧
    squareAtInverseJ fc_3a9a710535b1b013_t (deltaOverQ 40) (fc_1136f25b3afcea1e_t.take 40) 40 = fc_1136f25b3afcea1e_t.take 40 :=
  ⟨by decide +kernel, by decide +kernel⟩

/-- ॐ.1,0|2,3,5.2,2,(2,1), ॐ.1,0|2,3,5 -> ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025… -/
theorem fc_3a9a710535b1b013_fold :
    (Origami.pascal 40).flatten = Origami.A007318 ∧
    meruTriple Origami.A000984 40 = fc_3a9a710535b1b013_t.take 40 :=
  by decide +kernel

set_option maxHeartbeats 8000000 in
/-- ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025… -> ॐ.1,0|2,3,5.120,68760,528760/573,57360679145/328329,53702923206536/60978978015,2059404128143887096351/11325334526508025….0×|1,2,3,4,5,6 -/
theorem fc_1a38ea1ac203827a_fold :
    fc_1a38ea1ac203827a_z = fc_1a38ea1ac203827a_z_published := by
  refine ext_getD 0 40 (by decide +kernel) (by decide +kernel) fun i hi => ?_
  interval_cases i <;> decide +kernel

/-- ॐ.-2,-4,2, ॐ.1,0|2,3,5.2,2,(2,1) -> ॐ.-2,-4,2.1/6×1/288,53/2903040,437/45792,41172563/1967816410560,35152528139/3770748009792,784408979083791131875/36915562924736186853347328… -/
theorem fc_d7fba0e7621d85c6_fold :
    fc_d7fba0e7621d85c6_t = fc_d7fba0e7621d85c6_t_published :=
  by decide +kernel

/-- ॐ.-2,-4,2, ॐ.1,0|2,3,5.2,2,(2,1) -> ॐ.-2,-4,2.1/3×1/108,43/408240,47/2322,3167863/35980504560,417626071/22067333658,4215743148083092325/48658796502267551844816… -/
theorem fc_cb1193cd9c37d236_fold :
    fc_cb1193cd9c37d236_t = fc_cb1193cd9c37d236_t_published :=
  by decide +kernel

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….3.6 -> ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….3.6.1,2,5,12,9,30… -/
theorem fc_a2a75df1c1a8c2f3_fold :
    PeriodicTable.valence 16 = 2 ∧ (List.range 7).map (fun n => (((matchings (List.range (2 * n))).length : Nat) : Rat)) = Origami.A001147.take 7 :=
  by decide +kernel

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….3.6 -> ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….3.6.1,(1,2) -/
theorem fc_1938b02a234984ae_fold :
    PeriodicTable.valence 16 = 2 ∧ (List.range 7).map (fun n => ((((matchings (List.range (2 * n))).filter fun m => !crosses m).length : Nat) : Rat)) = Origami.A000108.take 7 :=
  by decide +kernel

/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….1.1 -> ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….1.1.(0,1) -/
theorem fc_41ede1a17be5f507_fold :
    PeriodicTable.valence 1 = 1 ∧ (List.range 14).map (fun n => ((((matchings (List.range n)).filter fun m => !crosses m).length : Nat) : Rat)) = Origami.A126120.take 14 :=
  by decide +kernel

set_option maxHeartbeats 8000000 in
/-- ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….1.1 -> ॐ.2×5,-16,-53/16,135/256,-397/2160,-4624/18225….1.1.1,0|2,6 -/
theorem fc_ce76232da9c3d2fe_fold :
    PeriodicTable.valence 1 = 1 ∧ (rnaCounts 40).map (fun c => ((c : Nat) : Rat)) = fc_0e04cd616d5645f4_t.take 40 ∧
    (List.range 12).map (fun n => ((pairings (List.range n)).filter fun m => !crosses m && m.all fun p => p.1 + 1 < p.2).length) =
      rnaCounts 12 := by
  refine ⟨by decide +kernel, by decide +kernel, ?_⟩
  refine ext_getD 0 12 (by decide +kernel) (by decide +kernel) fun i hi => ?_
  interval_cases i <;> decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).(2,1) -/
theorem fc_a4a23aea14a6efd5_fold :
    (Origami.polyMul (Origami.A000108.take 40) (Origami.A000108.take 40)).take 40 = Origami.A000108_1.take 40 :=
  by decide +kernel

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4… -> ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4….2 -/
theorem fc_fb3cb5df59c17528_fold :
    (Origami.polyMul (Origami.G1.take 40) (Origami.G1.take 40)).take 40 = Origami.A000079.take 40 :=
  by decide +kernel

/-- ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4… -> ॐ.1/2×1/2,1/4,1/2.1,1/2,1,1/4,1,1/4….-1,-3/2,5/3,5/36,17/15,21/100… -/
theorem fc_bab292deea21a0df_fold :
    fc_bab292deea21a0df_t = fc_bab292deea21a0df_t_published :=
  by decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).2,0|2,5 -/
theorem fc_ac46834c855d5ae2_fold :
    fc_ac46834c855d5ae2_t = fc_ac46834c855d5ae2_t_published :=
  by decide +kernel

/-- ॐ.1,0|2,3,5.2,2,(2,1) -> ॐ.1,0|2,3,5.2,2,(2,1).3,0|2,5 -/
theorem fc_dbe82fe9083facd9_fold :
    fc_dbe82fe9083facd9_t = fc_dbe82fe9083facd9_t_published :=
  by decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).5,17,134/17,4705/289,636166/79985,357139281/22137025… -/
theorem fc_d1a78e0aef26a94c_fold :
    (List.range 20).map (fun n => Origami.A000108.getD (2 * n + 1) 0) = fc_d1a78e0aef26a94c_t.take 20 :=
  by decide +kernel

/-- ॐ.1,0|2,3,5.2,2,(2,1), ॐ.1,0|2,3,5 -> ॐ.1,0|2,3,5.24,1944,10936/81,25510625/6561,111824536/860625,453188821239/112890625… -/
theorem fc_2351247eceb05ee2_fold :
    (Origami.pascal 40).flatten = Origami.A007318 ∧
    meruDouble Origami.A000984 40 = fc_2351247eceb05ee2_t.take 40 :=
  by decide +kernel

/-- ॐ.1 -> ॐ.1.-1,-2,3/2,3/4,-3/2,-2/3… -/
theorem fc_546371fca5798fe7_fold :
    (List.range 40).map (fun i => (((List.range (i + 1)).filter fun j => (i + 1) % (j + 1) = 0).map fun j =>
      fc_546371fca5798fe7_t.getD j 0 * Origami.A000012.getD ((i + 1) / (j + 1) - 1) 0).sum) = 1 :: List.replicate 39 0 :=
  by decide +kernel

set_option maxHeartbeats 8000000 in
/-- ॐ.1,0|2,3,5 -> ॐ.1,0|2,3,5.3,-6,-3,1,3,-13… -/
theorem fc_8359eae4352147a9_fold :
    fc_8359eae4352147a9_t = fc_8359eae4352147a9_t_published := by
  refine ext_getD 0 40 (by decide +kernel) (by decide +kernel) fun i hi => ?_
  interval_cases i <;> decide +kernel

set_option maxHeartbeats 8000000 in
/-- ॐ.1,0|2,3,5.3,-6,-3,1,3,-13…, ॐ.1,0|2,3,5 -> ॐ.1,0|2,3,5.4,-12,-4,1,4,-21… -/
theorem fc_b4b058e224bc9ca5_fold :
    fc_b4b058e224bc9ca5_t = fc_b4b058e224bc9ca5_t_published := by
  refine ext_getD 0 40 (by decide +kernel) (by decide +kernel) fun i hi => ?_
  interval_cases i <;> decide +kernel

/-- ॐ -> ॐ.1,-1,-2,-2,1,-1/2… -/
theorem fc_cb0931d74038007e_fold :
    fc_cb0931d74038007e_n = fc_cb0931d74038007e_n_published :=
  by decide +kernel

/-- ॐ.4,-6,-2/3,-5/18,4/15,-3/50…, ॐ.2,-1,0 -> ॐ.2,-1,0.2×4,-6,1/3,-113/18,-1151/339,-4053/25538… -/
theorem fc_ff8db8a75196900c_fold :
    fc_db7656d144527e8e_t = fc_db7656d144527e8e_t_published :=
  by decide +kernel

/-- ॐ.1 -> ॐ.1.1,1,0,0|3 -/
theorem fc_425a21ed7ad84152_fold :
    Origami.eulerTransform ((List.range 40).map fun n => ((n + 1 : Nat) : Rat) * Origami.A000012.getD n 0) = Origami.A000041.take 40 :=
  by decide +kernel

/-- ॐ -> ॐ.0,1,0 -/
theorem fc_a97a71678facbaf5_fold :
    inward (Origami.A000007.take 40) = Origami.unit_in.take 40 :=
  by decide +kernel

/-- ॐ.0,1,0 -> ॐ.0,1,0.1,0|2,4,5 -/
theorem fc_91e24b7055219c37_fold :
    Origami.eulerTransform ((List.range 40).map fun n => ((n + 1 : Nat) : Rat) * Origami.unit_in.getD n 0) = Origami.A000009.take 40 :=
  by decide +kernel

/-- ॐ.0,1,0 -> ॐ.0,1,0.0,1/3,0,4/15,0,9/35… -/
theorem fc_0e9360b3ff014138_fold :
    Origami.divideByNPlusOne (Origami.unit_in.take 40) = Origami.nu0.take 40 :=
  by decide +kernel

/-- ॐ.0,1,0 -> ॐ.0,1,0.0,3,0,-4/3,0,1/3… -/
theorem fc_576a8b85c5367751_fold :
    (List.range 40).map (fun n => ((n + 1 : Nat) : Rat) * Origami.unit_in.getD n 0) = Origami.oddM.take 40 :=
  by decide +kernel

/-- ॐ -> ॐ.-1,-1,1 -/
theorem fc_f03564527ade247d_fold :
    fc_f03564527ade247d_t = fc_f03564527ade247d_t_published :=
  by decide +kernel

/-- ॐ.1,1,-1,-1,1 -> ॐ.1,1,-1,-1,1.2,2,4,6,6,12… -/
theorem fc_db864ea463f8ed90_fold :
    Origami.sfractionMoments (Origami.A008619.take 40) 40 = 1 :: (fc_db864ea463f8ed90_t.take 39).map (fun a => Origami.A008619.getD 0 0 * a) :=
  by decide +kernel

/-- ॐ.1,1,-1,-1,1.2,2,4,6,6,12… -> ॐ.1,1,-1,-1,1.2,2,4,6,6,12….2×3,-3,-1/3,-1/9,1/3 -/
theorem fc_06b4967a102ab63c_fold :
    Origami.jacobiBetas fc_db864ea463f8ed90_t = fc_22b38da477e713d2_t.take 19 :=
  by decide +kernel

/-- ॐ.1,1,-1,-1,1.2,2,4,6,6,12… -> ॐ.1,1,-1,-1,1.2,2,4,6,6,12….2×4,-6,1/3,-113/18,-1151/339,-4053/25538… -/
theorem fc_ad5508263482a49b_fold :
    let a := Origami.jacobiAlphas fc_db864ea463f8ed90_t; let b := 0 :: Origami.jacobiBetas fc_db864ea463f8ed90_t;
    let run := Origami.partialSums ((List.range 20).flatMap fun k => [a.getD k 0, b.getD k 0]);
    (List.range 20).map (fun k => if b.getD k 0 ≤ a.getD k 0 then run.getD (2 * k + 1) 0 else run.getD (2 * k) 0) = fc_db7656d144527e8e_t.take 20 :=
  by decide +kernel

/-- ॐ.1,1,-1,-1,1.1,1,3,4,5,9… -> ॐ.1,1,-1,-1,1.1,1,3,4,5,9….2×5,-16,-53/16,135/256,-397/2160,-4624/18225… -/
theorem fc_970360298bf2b7a1_fold :
    Origami.partialSums (((Origami.jacobiBetas ((Origami.A000142.take 34).flatMap fun x => [x, 0])).drop 1).map fun c => 2 * c ^ 2) = fc_ebbff2f73a7fe732_t.take 32 :=
  by decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).-1×3,0|2,5 -/
theorem fc_2c87dfbdecacc530_fold :
    fc_2c87dfbdecacc530_t = fc_2c87dfbdecacc530_t_published :=
  by decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).-1×5,-5,0,0|3 -/
theorem fc_7104821ac067b336_fold :
    fc_7104821ac067b336_t = fc_7104821ac067b336_t_published :=
  by decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).7,-14,-1/2,-1/4,1/2,0|4 -/
theorem fc_96abc2975683e048_fold :
    fc_96abc2975683e048_t = fc_96abc2975683e048_t_published :=
  by decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).9,-27,-10/9,-73/81,460/657,-243/5329|5… -/
theorem fc_570f2062aaa24ff0_fold :
    fc_570f2062aaa24ff0_t = fc_570f2062aaa24ff0_t_published :=
  by decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).-1×11,-44,-7/4,-29/16,79/116,-236/841|6… -/
theorem fc_f78a6082a6541fd7_fold :
    fc_f78a6082a6541fd7_t = fc_f78a6082a6541fd7_t_published :=
  by decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).-1×13,-65,-12/5,-74/25,223/370,-3555/5476… -/
theorem fc_9864bc739444bcb7_fold :
    fc_9864bc739444bcb7_t = fc_9864bc739444bcb7_t_published :=
  by decide +kernel

/-- ॐ.1.1,(1,2) -> ॐ.1.1,(1,2).15,-90,-55/18,-1405/324,63347/126450,-55249416/49350625… -/
theorem fc_48adbcc885263614_fold :
    fc_48adbcc885263614_t = fc_48adbcc885263614_t_published :=
  by decide +kernel

/-- ॐ.1.(2,1) -> ॐ.1.(2,1).1,(1,2) -/
theorem fc_652fda8bfab3c9ed_fold :
    1 :: Origami.A000108_1.take 39 = Origami.A000108.take 40 :=
  by decide +kernel

end Fold

/-! ## 9. Hypergraph
Object = word(0/1, 1/0); J̇ J̇ = identity. Public row: hyperedge, tails nodes. -/

namespace Node

/-- word qs, start 0/1, 1/0 (`Origami.convergents`)
      A(z)/B(z) = sum t_n z^(-n-1), m terms: `0_0_Sunya.lean`'s reading (`Series.read`) -/
def wordOnGiven (qs : List (List Rat)) (m : Nat) : List Rat := SunyaAxiom.Series.read (Origami.convergents qs) m

/-- nodes
      root, axiom, public rows
      distinct. Each row: ≥ 1 tail
      every tail: node -/
theorem hypergraph :
    let nodes := ([] : List String) :: ["0"] :: Address.rows.map Prod.fst
    nodes.Nodup ∧ Address.rows.all (fun r => !r.2.1.isEmpty && r.2.1.all nodes.contains && r.2.2.all nodes.contains) = true := by
  intro nodes
  exact ⟨Address.public_addresses.1, by decide +kernel⟩

/-- ॐ.-2,-4,2
      terms 1, -2, 0, …: f = 1 - 2w
      w = 1/r: lapse, static spherical form -/
theorem fc_473323cfa83d6ec0_form (r : ℚ) (hr : r ≠ 0) :
    Fold.fc_473323cfa83d6ec0_t.getD 0 0 + Fold.fc_473323cfa83d6ec0_t.getD 1 0 * (1 / r) = (FirstFoldCurvature.lapse r).v ∧
    (Fold.fc_473323cfa83d6ec0_t.drop 2).all (fun c => c == 0) = true := by
  have h0 : Fold.fc_473323cfa83d6ec0_t.getD 0 0 = 1 := by decide +kernel
  have h1 : Fold.fc_473323cfa83d6ec0_t.getD 1 0 = -2 := by decide +kernel
  have hw : (1 : ℚ) / r * r = 1 := one_div_mul_cancel hr
  refine ⟨?_, by decide +kernel⟩
  rw [h0, h1, FirstFoldCurvature.lapse_eq r hr]
  show (1 : ℚ) + -2 * (1 / r) = (r - 2) / r
  rw [eq_div_iff hr]
  linear_combination (-2 : ℚ) * hw

/-- ॐ.-2,-4,2
      `FirstFoldCurvature.ricci_zero` -/
alias fc_473323cfa83d6ec0_ricci_zero := FirstFoldCurvature.ricci_zero

/-- ॐ.-2,-4,2
      `FirstFoldCurvature.kretschmann_eq` -/
alias fc_473323cfa83d6ec0_kretschmann_eq := FirstFoldCurvature.kretschmann_eq

/-- ॐ.-2,-4,2
      `FirstFoldCurvature.flat_kretschmann` -/
alias fc_473323cfa83d6ec0_flat_kretschmann := FirstFoldCurvature.flat_kretschmann

end Node

/-! # Axiom Verification Report: every theorem's axioms ⊆ `propext`, `Classical.choice`, `Quot.sound`
      one line each theorem -/

#axiom_report
