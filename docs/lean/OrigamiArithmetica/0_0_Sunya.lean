/-
Copyright (c) 2026 Sambuddha Sarkar. All rights reserved.
Author: Sambuddha Sarkar
-/
/-
# Origami Arithmetica · Śūnya

Śūnya conjecture, Axiom Ś
Lean 4 theorems
proof file: `gazette.pdf`

## Check
  Lean 4.34.1, Mathlib v4.34.1
  lake build OrigamiArithmetica.«0_0_Sunya»
  output: axiom report alone
  error: false statement

## Lineage
  root: imports Mathlib alone
  next: 1_1_Nucleons, 1_2_Twistor,
        1_3_Alkanes, 1_4_FirstFoldCurvature

## Axiom Ś = one structure, `Sunya`
  given   1/0
  crease  J̇ : x ↦ 1/x
  shift   T : x ↦ x + 1
  Ś1      J̇ J̇ = ε
  Ś2      zero's shifts 0, T(0), T T(0), …: T injective, T(x) ≠ 0
          no number inside; ⇔ T^m(0) = T^n(0) ⇒ m = n (`shifts_free_iff`)
          0 := J̇(1/0), 1 := T(0)
          J̇ ≠ T, every model (`Sunya.letters_differ`)
  Ś3      letters = free model (`read_unique`)
  Ś4      infinite word = prefixes' limit
          letters ≥ 1 (`regular_word_converges`); sizes ≥ 2, any sign (`signed_word_converges`)
  Ś5      wheel: cycle's fixed point = quadratic's root (section H)

## Models
  letters  reduced words
  pairs    ring, characteristic 0
  series

## Word
  word = letter string
  reduced word T^a_0 J ⋯ T^a_n J = [a_0; a_1, ..., a_n]
  J-fraction = series' continued fraction

## Namespaces
  SunyaAxiom          sections Ś–Z: conjecture, continued fraction, letter, word, series
  SunyaAxiom.Pair     letters' action, pairs
  SunyaAxiom.M2       integer 2 x 2 matrices: pairs' action
  SunyaAxiom.Series   series model
  AlphaRoutes         Euclid's division
                      J-fraction's step: kinds, atoms, radial step, Dirac cone, levels
                      spinor lock, selection rule
                      lock descent: window's lock = least window fraction,
                        one galloped Stern-Brocot descent, `treeDescend_isLeast`

## Sections
  Śūnya conjecture, Axiom Ś
    Ś          given 1/0, two letters J̇, T, no number; J̇ J̇ = ε
    Ś model 1  letters: reduced words
    Ś3         letters = free model: every model, exactly one reading
    Ś pairs    letters' action, pair (numerator, denominator); every commutative ring
    S-fraction letters ≥ 0, pair action: truncations interlace, every depth (`sTrunc_between`)
    Ś model 2  pairs: commutative ring, characteristic zero
    Matrices   integer 2 x 2, pairs' action; letters' reading
    P          Śūnya conjecture's clauses 1–5
    A          Axiom Ś's readings: given, crease, shift, numerals
    J          pairs' action = integer matrices' action
  Continued fraction
    C          limit: infinite word converges: letters ≥ 1; sizes ≥ 2, any sign
    N          positional notation, continued fraction: place D_b
    R          two periodicities: place period, crease period
    H          wheel (chakravāla), Ś5
    Q          laps: fold w ↦ w, −z, −(w reversed); square-shift x ↦ x² + s
  Letter
    G          words' geometry: reflection, translation
    V          fixed points, Peano's remaining axioms, orders, trace
    X          two numbers, binomial
  Word
    M          model faithful: unimodular matrix = one reduced T, J word
    K          trailing zero; Ś2, model; stabiliser; reduction
    L          Śūnya conjecture, exact form: two shifts R = T, L = J T J
    O          finite orders, complete: 1, 2, 3, 4, 6
    U          unimodular group: GL_2(Z) = <T, T^-1, J>, SL_2(Z) = <S, T>
    W          letters' naturals, model; each nonnegative rational once
    Y          unimodular group's presentation: shift, crease, three relations
    Z          reduction mod prime: cross determinant, leftward positions
  Series
    E          Euclid's measurement: division, quotients = word
  J-fraction's step
    S          spectral value: matrix [[0, b], [-1, z - a]]; elliptic, parabolic, hyperbolic
    B          atoms' multipliers: plastic, golden, Fine's
    I          radial step: Laguerre J-fraction
    D          cone kappa^2 = gamma^2 + w^2, Dirac's reading
    F          every Dirac level (n_r, kappa) = rational curve
  Spinor lock (m, n); unit, edge, self-recoil; candidate; selection rule
  Lock descent: four families' sides; joint rule
  Axiom Verification Report

## Proof style
  `decide`: kernel evaluates closed integer statement

## Workflow Delineation
* Author: Sambuddha Sarkar.
  Computation, Śūnya conjecture and axiom, and the methodology. Definitions, theorems and kernel
  checks formulated, reviewed and validated.
* AI assistance:
  Principal investigation within bounded searches.
  Text, code and computation runs drafted and executed under the author's review.
-/
import Mathlib

namespace SunyaAxiom

/-! # Śūnya conjecture, Axiom Ś -/

/-! ## Ś. Given 1/0 (empty word), two letters J̇ (x ↦ 1/x), T (x ↦ x + 1), no number
      0 := J̇(1/0), 1 := T(0)
      J̇ J̇ = ε -/

/-- Two letters
      shift T, crease J̇ -/
inductive Letter
  | t
  | j
  deriving DecidableEq, Repr

/-- Zero's shifts
      zero | shift · zero's shift
      0, T(0), T T(0), … -/
inductive Shifts {X : Type} (zero : X) (shift : X → X) : X → Prop
  | zero : Shifts zero shift zero
  | next {x : X} : Shifts zero shift x → Shifts zero shift (shift x)

/-- Axiom Ś
      Ś0: given, crease J̇, shift T
      Ś1: J̇ J̇ = ε
      Ś2: zero's shifts 0, T(0), T T(0), …: T injective, T(x) ≠ 0
      0 := J̇(given) -/
structure Sunya (X : Type) where
  /-- given 1/0 -/
  given : X
  /-- crease J̇, letter, law Ś1 -/
  crease : X → X
  /-- shift T, letter, law Ś2 -/
  shift : X → X
  /-- Ś1, crease twice returns x, J̇ J̇ = ε -/
  crease_crease : ∀ x, crease (crease x) = x
  /-- Ś2, T injective, zero's shifts -/
  shift_inj : ∀ x y, Shifts (crease given) shift x → Shifts (crease given) shift y →
    shift x = shift y → x = y
  /-- Ś2, T(x) ≠ 0, x zero's shift -/
  shift_ne_zero : ∀ x, Shifts (crease given) shift x → shift x ≠ crease given

/-- x zero's shift <=> x = T^n(zero), some n -/
theorem shifts_iff_iterate {X : Type} (z : X) (f : X → X) (x : X) :
    Shifts z f x ↔ ∃ n : ℕ, x = f^[n] z := by
  constructor
  · intro h
    induction h with
    | zero => exact ⟨0, rfl⟩
    | next _ ih =>
      obtain ⟨n, rfl⟩ := ih
      exact ⟨n + 1, (Function.iterate_succ_apply' f n z).symm⟩
  · rintro ⟨n, rfl⟩
    induction n with
    | zero => exact Shifts.zero
    | succ n ih =>
      rw [Function.iterate_succ_apply']
      exact Shifts.next ih

/-- Ś2, two forms
      zero's shifts: T injective, T(x) ≠ zero <=> T^m(zero) = T^n(zero) => m = n -/
theorem shifts_free_iff {X : Type} (z : X) (f : X → X) :
    ((∀ x y, Shifts z f x → Shifts z f y → f x = f y → x = y) ∧ ∀ x, Shifts z f x → f x ≠ z) ↔
      ∀ m n : ℕ, f^[m] z = f^[n] z → m = n := by
  constructor
  · rintro ⟨hinj, hne⟩ m
    induction m with
    | zero =>
      intro n h
      cases n with
      | zero => rfl
      | succ n =>
        rw [Function.iterate_succ_apply'] at h
        exact absurd h.symm (hne _ ((shifts_iff_iterate z f _).mpr ⟨n, rfl⟩))
    | succ m ih =>
      intro n h
      cases n with
      | zero =>
        rw [Function.iterate_succ_apply'] at h
        exact absurd h (hne _ ((shifts_iff_iterate z f _).mpr ⟨m, rfl⟩))
      | succ n =>
        rw [Function.iterate_succ_apply', Function.iterate_succ_apply'] at h
        exact congrArg Nat.succ (ih n (hinj _ _ ((shifts_iff_iterate z f _).mpr ⟨m, rfl⟩)
          ((shifts_iff_iterate z f _).mpr ⟨n, rfl⟩) h))
  · intro free
    refine ⟨fun x y hx hy h => ?_, fun x hx h => ?_⟩
    · obtain ⟨m, rfl⟩ := (shifts_iff_iterate z f x).mp hx
      obtain ⟨n, rfl⟩ := (shifts_iff_iterate z f y).mp hy
      rw [← Function.iterate_succ_apply' f m z, ← Function.iterate_succ_apply' f n z] at h
      rw [Nat.succ_injective (free _ _ h)]
    · obtain ⟨m, rfl⟩ := (shifts_iff_iterate z f x).mp hx
      rw [← Function.iterate_succ_apply' f m z] at h
      exact Nat.succ_ne_zero m (free (m + 1) 0 h)

namespace Sunya

variable {X : Type} (S : Sunya X)

/-- zero
      0 := J̇(given), first fold -/
def zero : X := S.crease S.given

/-- one
      1 := T(0) -/
def one : X := S.shift S.zero

/-- natural n
      T^n(0) -/
def nat (n : ℕ) : X := S.shift^[n] S.zero

/-- Letter's action
      J̇ = crease, T = shift -/
def letter : Letter → X → X
  | Letter.j => S.crease
  | Letter.t => S.shift

/-- letter string's action, first letter outermost -/
def act (w : List Letter) (x : X) : X := w.foldr S.letter x

/-- J̇(0) = given -/
theorem crease_zero : S.crease S.zero = S.given := S.crease_crease _

/-- Crease alone
      given, zero
      no third element -/
theorem crease_alone (n : ℕ) :
    S.crease^[n] S.given = S.given ∨ S.crease^[n] S.given = S.zero := by
  induction n with
  | zero => exact Or.inl rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    rcases ih with h | h
    · exact Or.inr (by rw [h]; rfl)
    · exact Or.inl (by rw [h]; exact S.crease_zero)

/-- Ś2 => naturals distinct -/
theorem nat_inj (m n : ℕ) (h : S.nat m = S.nat n) : m = n :=
  (shifts_free_iff _ _).mp ⟨S.shift_inj, S.shift_ne_zero⟩ m n h

/-- Ś2 => successor ≠ zero -/
theorem nat_succ_ne_zero (n : ℕ) :
    S.nat (n + 1) ≠ S.zero := fun h => Nat.succ_ne_zero n (S.nat_inj (n + 1) 0 h)

/-- Letters differ
      every model: J̇ ≠ T
      crease = shift => T^2(0) = J̇ J̇(0) = 0
      Ś2: T^2(0) ≠ 0 -/
theorem letters_differ : S.crease ≠ S.shift := fun h =>
  S.nat_succ_ne_zero 1 (by
    show S.shift (S.shift S.zero) = S.zero
    rw [← h, S.crease_crease])

/-- natural n = word T^n J̇, given -/
theorem nat_act (n : ℕ) :
    S.nat n = S.act (List.replicate n Letter.t ++ [Letter.j]) S.given := by
  induction n with
  | zero => rfl
  | succ n ih =>
    show S.shift^[n + 1] S.zero = S.shift (S.act (List.replicate n Letter.t ++ [Letter.j]) S.given)
    rw [Function.iterate_succ_apply', ← ih]
    rfl

end Sunya

/-- Empty tail 1/0, one given
      empty word -/
def given : List Letter := []

/-- zero
      0 := J̇(1/0), one crease -/
def zeroWord : List Letter := Letter.j :: given

/-- one
      1 := T(0), one shift -/
def oneWord : List Letter := Letter.t :: zeroWord

/-- reduced (no J J; J J = ε): empty | shift · reduced | crease | crease · shift · reduced -/
inductive Red : List Letter → Prop
  | nil : Red []
  | t (w : List Letter) : Red w → Red (Letter.t :: w)
  | j_nil : Red [Letter.j]
  | jt (w : List Letter) : Red w → Red (Letter.j :: Letter.t :: w)

/-- Reduced word's tail
      reduced -/
theorem red_tail (a : Letter) (w : List Letter) (h : Red (a :: w)) : Red w := by
  cases h with
  | t _ h' => exact h'
  | j_nil => exact Red.nil
  | jt _ h' => exact Red.t _ h'

/-- Reduction step
      letter · reduced word, J J cancelled -/
def push : Letter → List Letter → List Letter
  | Letter.t, u => Letter.t :: u
  | Letter.j, Letter.j :: u => u
  | Letter.j, u => Letter.j :: u

/-- reduction, every word
      push each letter, reduced rest -/
def reduce : List Letter → List Letter
  | [] => []
  | a :: w => push a (reduce w)

/-- J̇ J̇ = ε, letters alone: two creases, given -> given -/
theorem crease_involution :
    reduce (Letter.j :: Letter.j :: given) = given := by decide

/-- Push letter, reduced word
      reduced -/
theorem red_push (a : Letter) (u : List Letter) (h : Red u) :
    Red (push a u) := by
  cases a with
  | t => exact Red.t u h
  | j =>
    rcases u with _ | ⟨_ | _, u⟩
    · exact Red.j_nil
    · exact Red.jt u (red_tail _ _ h)
    · exact red_tail _ _ h

/-- reduce w is reduced -/
theorem red_reduce (w : List Letter) : Red (reduce w) := by
  induction w with
  | nil => exact Red.nil
  | cons a w ih => exact red_push a _ ih

/-- zero, one are reduced words
      0 = J̇(1/0), 1 = T(0) carry no J̇ J̇ -/
theorem zero_one_reduced : Red zeroWord ∧ Red oneWord :=
  ⟨Red.j_nil, Red.t [Letter.j] Red.j_nil⟩

/-- natural, letters alone
      crease (zero) | shift · natural -/
inductive NatWord : List Letter → Prop
  | zero : NatWord [Letter.j]
  | succ (w : List Letter) : NatWord w → NatWord (Letter.t :: w)

/-- zero, one
      naturals, letters alone: 0 = J̇(1/0), 1 = T(0) -/
theorem zero_one_natural : NatWord zeroWord ∧ NatWord oneWord :=
  ⟨NatWord.zero, NatWord.succ [Letter.j] NatWord.zero⟩

/-- Peano, no integer
      successor injective -/
theorem peano_succ_inj (v w : List Letter) (h : Letter.t :: v = Letter.t :: w) :
    v = w :=
  (List.cons.inj h).2

/-- Peano, no integer
      zero ≠ successor (first letters differ) -/
theorem peano_succ_ne_zero (w : List Letter) : Letter.t :: w ≠ [Letter.j] := by
  intro h
  cases h

/-- Peano, no integer
      induction, letters -/
theorem peano_induction (C : List Letter → Prop) (h0 : C [Letter.j])
    (hs : ∀ w, NatWord w → C w → C (Letter.t :: w)) (w : List Letter) (h : NatWord w) : C w := by
  induction h with
  | zero => exact h0
  | succ w hw ih => exact hs w hw ih

/-- push = one letter's action: J̇ J̇ cancelled, action kept
      every model -/
theorem Sunya.act_push {X : Type} (S : Sunya X) (a : Letter) (u : List Letter) (x : X) :
    S.act (push a u) x = S.letter a (S.act u x) := by
  cases a with
  | t => rfl
  | j =>
    rcases u with _ | ⟨_ | _, u⟩
    · rfl
    · rfl
    · exact (S.crease_crease _).symm

/-- Ś1 => reduction keeps action: every word, every element, every model -/
theorem Sunya.act_reduce {X : Type} (S : Sunya X) (w : List Letter) (x : X) :
    S.act (reduce w) x = S.act w x := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    show S.act (push a (reduce w)) x = S.letter a (S.act w x)
    rw [Sunya.act_push, ih]

/-! ## Ś, model 1. Letters themselves: reduced words; no number -/

/-- reduced word -/
abbrev Reduced : Type := {w : List Letter // Red w}

namespace Reduced

/-- crease
      J̇ pushed -/
def crease (w : Reduced) : Reduced := ⟨push Letter.j w.1, red_push _ _ w.2⟩

/-- shift
      T written -/
def shift (w : Reduced) : Reduced := ⟨Letter.t :: w.1, Red.t _ w.2⟩

/-- J̇ J̇ = ε, reduced words -/
theorem crease_involutive (w : Reduced) : w.crease.crease = w := by
  obtain ⟨u, h⟩ := w
  apply Subtype.ext
  show push Letter.j (push Letter.j u) = u
  cases h with
  | nil => rfl
  | t w h' => rfl
  | j_nil => rfl
  | jt w h' => rfl

/-- T, m times
      m letters T written -/
theorem shift_iter (m : ℕ) (w : Reduced) :
    (shift^[m] w).1 = List.replicate m Letter.t ++ w.1 := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [Function.iterate_succ_apply']
    show Letter.t :: (shift^[m] w).1 = _
    rw [ih]
    rfl

end Reduced

/-- Model 1
      letters, reduced words
      given = empty word -/
def Sunya.letters : Sunya Reduced where
  given := ⟨[], Red.nil⟩
  crease := Reduced.crease
  shift := Reduced.shift
  crease_crease := Reduced.crease_involutive
  shift_inj := fun x y _ _ h => Subtype.ext (List.cons.inj (congrArg Subtype.val h)).2
  shift_ne_zero := fun x _ h => by
    have h' : Letter.t :: x.1 = [Letter.j] := congrArg Subtype.val h
    cases h'

/-- letters
      zero ≠ given -/
theorem letters_zero_ne_given : Sunya.letters.zero ≠ Sunya.letters.given := by
  intro h
  have h' := congrArg (fun w : Reduced => w.1.length) h
  exact absurd h' (by decide)

/-- letters
      T(given) ≠ given: no number, new word -/
theorem letters_shift_given :
    Sunya.letters.shift Sunya.letters.given ≠ Sunya.letters.given := by
  intro h
  have h' := congrArg (fun w : Reduced => w.1.length) h
  exact absurd h' (by decide)

/-! ## Ś3. Letters = free model: every model, exactly one reading -/

namespace Sunya

variable {X : Type} (S : Sunya X)

/-- reading
      reduced word ↦ word's action, given -/
def read (w : Reduced) : X := S.act w.1 S.given

/-- reading
      given ↦ given -/
theorem read_given : S.read Sunya.letters.given = S.given := rfl

/-- reading
      shift ↦ shift -/
theorem read_shift (w : Reduced) :
    S.read (Sunya.letters.shift w) = S.shift (S.read w) := rfl

/-- reading
      crease ↦ crease -/
theorem read_crease (w : Reduced) :
    S.read (Sunya.letters.crease w) = S.crease (S.read w) :=
  S.act_push Letter.j w.1 S.given

/-- Ś3
      reading unique: given ↦ given, crease ↦ crease, shift ↦ shift -/
theorem read_unique (f : Reduced → X) (h0 : f Sunya.letters.given = S.given)
    (hj : ∀ w, f (Sunya.letters.crease w) = S.crease (f w))
    (ht : ∀ w, f (Sunya.letters.shift w) = S.shift (f w)) (w : Reduced) : f w = S.read w := by
  obtain ⟨u, h⟩ := w
  induction h with
  | nil => exact h0
  | t w hw ih => exact (ht ⟨w, hw⟩).trans (congrArg S.shift ih)
  | j_nil => exact (hj ⟨[], Red.nil⟩).trans (congrArg S.crease h0)
  | jt w hw ih =>
    exact (hj ⟨Letter.t :: w, Red.t w hw⟩).trans
      (congrArg S.crease ((ht ⟨w, hw⟩).trans (congrArg S.shift ih)))

end Sunya

/-! ## Ś, pairs. Letters' action, pair (numerator, denominator): given (1, 0)
      crease = exchange
      shift T^q
      place D_b
      every commutative ring -/

namespace Pair

/-- crease J̇
      numerator ↔ denominator -/
def crease {R : Type} (v : R × R) : R × R := (v.2, v.1)

/-- shift T^q
      numerator + q × denominator -/
def shift {R : Type} [Add R] [Mul R] (q : R) (v : R × R) : R × R := (v.1 + q * v.2, v.2)

/-- place D_b
      numerator × b -/
def place {R : Type} [Mul R] (b : R) (v : R × R) : R × R := (b * v.1, v.2)

/-- given
      empty tail 1/0 -/
def given {R : Type} [One R] [Zero R] : R × R := (1, 0)

/-- word [q_0; q_1, ...]
      empty tail = given
      quotient = crease, shift -/
def word {R : Type} [Add R] [Mul R] [One R] [Zero R] : List R → R × R
  | [] => given
  | q :: r => shift q (crease (word r))

/-- J-fraction's step x ↦ be/(z - al - x): place -1, shift z - al, crease, place be -/
def step {R : Type} [Add R] [Mul R] [Neg R] [One R] (z al be : R) (v : R × R) : R × R :=
  place be (crease (shift (z + -al) (place (-1) v)))

/-- Letter's action
      J̇ = crease, T = shift 1 -/
def letter {R : Type} [Add R] [Mul R] [One R] : Letter → R × R → R × R
  | Letter.j => crease
  | Letter.t => shift 1

/-- letter string's action, first letter outermost -/
def letters {R : Type} [Add R] [Mul R] [One R] (w : List Letter) (v : R × R) : R × R :=
  w.foldr letter v

/-- J̇ J̇ = ε: every pair, no number -/
theorem crease_crease {R : Type} (v : R × R) : crease (crease v) = v := rfl

/-- 0 := J̇(1/0): pair (0, 1) -/
theorem zero_from_given {R : Type} [One R] [Zero R] :
    crease (given : R × R) = (0, 1) := rfl

/-- 1 := T(0): pair (1, 1), every commutative ring -/
theorem one_from_zero {R : Type} [CommRing R] :
    shift (1 : R) (crease given) = (1, 1) := by
  simp [shift, crease, given]

/-- push = one letter's action: J̇ J̇ cancelled, action kept -/
theorem letters_push {R : Type} [Add R] [Mul R] [One R] (x : Letter) (u : List Letter) (v : R × R) :
    letters (push x u) v = letter x (letters u v) := by
  cases x with
  | t => rfl
  | j =>
    rcases u with _ | ⟨_ | _, u⟩
    · rfl
    · rfl
    · rfl

/-- Reduction keeps action
      every word, every pair, no number -/
theorem letters_reduce {R : Type} [Add R] [Mul R] [One R] (w : List Letter) (v : R × R) :
    letters (reduce w) v = letters w v := by
  induction w with
  | nil => rfl
  | cons x w ih =>
    show letters (push x (reduce w)) v = letter x (letters w v)
    rw [letters_push, ih]

/-- Ring map
      word's pair, mapped = mapped word's pair -/
theorem word_map {R S : Type} [CommRing R] [CommRing S] (f : R →+* S) (qs : List R) :
    Prod.map f f (word qs) = word (qs.map f) := by
  induction qs with
  | nil => simp [word, given]
  | cons q r ih =>
    show Prod.map f f (shift q (crease (word r))) = shift (f q) (crease (word (r.map f)))
    rw [← ih]
    simp [shift, crease]

/-- unit [0; z] = 1/z: pair (1, z), polynomial z -/
theorem unit_pair :
    word [0, (Polynomial.X : Polynomial ℤ)] = (1, Polynomial.X) := by
  simp [word, shift, crease, given]

/-- Letter strings, joined
      actions composed -/
theorem letters_append {R : Type} [Add R] [Mul R] [One R] (u w : List Letter) (v : R × R) :
    letters (u ++ w) v = letters u (letters w v) := by
  simp [letters, List.foldr_append]

/-- shift n = letter T, n times: every commutative ring, every natural n -/
theorem shift_nat {R : Type} [CommRing R] (n : ℕ) (v : R × R) :
    letters (List.replicate n Letter.t) v = shift (n : R) v := by
  induction n with
  | zero => simp [letters, shift]
  | succ n ih =>
    show shift 1 (letters (List.replicate n Letter.t) v) = shift ((n + 1 : ℕ) : R) v
    rw [ih]
    refine Prod.ext ?_ rfl
    simp only [shift, Nat.cast_add, Nat.cast_one]
    ring

/-- J-fraction's steps, (al, be) list, first outermost -/
def steps {R : Type} [Add R] [Mul R] [Neg R] [One R] (z : R) (ls : List (R × R)) (v : R × R) : R × R :=
  ls.foldr (fun l u => step z l.1 l.2 u) v

/-- Steps' quotients, crease, shift alone
      q = (z - al)/(s be)
      next s = -1/(s be) -/
def regular {R : Type} [Field R] (z : R) : R → List (R × R) → List R
  | _, [] => []
  | s, l :: r => (z - l.1) / (s * l.2) :: regular z (-1 / (s * l.2)) r

/-- innermost pair's scale -/
def tailScale {R : Type} [Field R] : R → List (R × R) → R
  | s, [] => s
  | s, l :: r => tailScale (-1 / (s * l.2)) r

/-- chain
      each quotient: shift, crease
      innermost pair u -/
def chain {R : Type} [Add R] [Mul R] : List R → R × R → R × R
  | [], u => u
  | q :: r, u => crease (shift q (chain r u))

/-- chain, innermost 0 = J̇(1/0): J̇ word -/
theorem chain_zero {R : Type} [Add R] [Mul R] [One R] [Zero R] (qs : List R) :
    chain qs (crease given) = crease (word qs) := by
  induction qs with
  | nil => rfl
  | cons q r ih =>
    show crease (shift q (chain r (crease given))) = crease (shift q (crease (word r)))
    rw [ih]

/-- steps, any innermost pair, scale s
      same value = chain, crease, shift alone, innermost pair scaled -/
theorem steps_chain {R : Type} [Field R] (z : R) (ls : List (R × R)) (h : ∀ l ∈ ls, l.2 ≠ 0) (s : R)
    (hs : s ≠ 0) (v : R × R) :
    (place s (steps z ls v)).1 * (chain (regular z s ls) (place (tailScale s ls) v)).2 =
      (place s (steps z ls v)).2 * (chain (regular z s ls) (place (tailScale s ls) v)).1 := by
  induction ls generalizing s with
  | nil => simp [steps, regular, chain, tailScale, mul_comm]
  | cons l r ih =>
    have hl : l.2 ≠ 0 := h l (by simp)
    have hsl : s * l.2 ≠ 0 := mul_ne_zero hs hl
    have ht : (-1 / (s * l.2)) ≠ 0 := div_ne_zero (neg_ne_zero.mpr one_ne_zero) hsl
    have ih' := ih (fun x hx => h x (by simp [hx])) (-1 / (s * l.2)) ht
    show (place s (step z l.1 l.2 (steps z r v))).1 *
        (crease (shift ((z - l.1) / (s * l.2))
          (chain (regular z (-1 / (s * l.2)) r) (place (tailScale (-1 / (s * l.2)) r) v)))).2 =
      (place s (step z l.1 l.2 (steps z r v))).2 *
        (crease (shift ((z - l.1) / (s * l.2))
          (chain (regular z (-1 / (s * l.2)) r) (place (tailScale (-1 / (s * l.2)) r) v)))).1
    generalize steps z r v = w at ih' ⊢
    generalize chain (regular z (-1 / (s * l.2)) r) (place (tailScale (-1 / (s * l.2)) r) v) = u at ih' ⊢
    simp only [place, step, crease, shift] at ih' ⊢
    have key : s * l.2 * (w.2 * u.1) = -(w.1 * u.2) := by
      rw [← ih']; field_simp
    field_simp
    linear_combination key

/-- J-fraction's steps, start 0 = J̇(1/0): same value = word [0; q_1, ...], crease, shift alone
      place absorbed: every field, every nonzero be -/
theorem steps_are_word {R : Type} [Field R] (z : R) (ls : List (R × R)) (h : ∀ l ∈ ls, l.2 ≠ 0) :
    (steps z ls (crease given)).1 * (crease (word (regular z 1 ls))).2 =
      (steps z ls (crease given)).2 * (crease (word (regular z 1 ls))).1 := by
  have key := steps_chain z ls h 1 one_ne_zero (crease given)
  have hz : place (tailScale (1 : R) ls) (crease (given : R × R)) = crease given := by
    simp [place, crease, given]
  rw [hz, chain_zero] at key
  simpa [place] using key

/-- T, n times, zero
      pair (n, 1) -/
theorem shift_one_iter {R : Type} [CommRing R] (n : ℕ) :
    (shift (1 : R))^[n] (crease given) = ((n : R), 1) := by
  induction n with
  | zero => simp [crease, given]
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    simp [shift]

/-! ## S-fraction: letters ≥ 0, pair action
      S(w) = 1/(1 + c₀w/(1 + c₁w/(1 + …))), c_k ≥ 0, w ≥ 0
      layer t ↦ 1 + cw/t = J̇, place cw, shift 1
      n ≤ m => truncation m ∈ [min, max] truncations n, n + 1 -/

/-- S-fraction layer, letter cw
      (p, q) ↦ (p + cw q, p): J̇, place cw, shift 1
      value p/q = t ↦ 1 + cw/t -/
def sLayer (cw : ℚ) (v : ℚ × ℚ) : ℚ × ℚ := shift 1 (place cw (crease v))

/-- S-fraction pair, depth n
      layers c₀w, …, c_(n−1)w, innermost pair (1, 1)
      letter 0 outermost -/
def sPair (c : ℕ → ℚ) (w : ℚ) : ℕ → ℚ × ℚ
  | 0 => (1, 1)
  | n + 1 => sLayer (c 0 * w) (sPair (fun k => c (k + 1)) w n)

/-- S-fraction truncation n
      pair's second entry / first entry
      letters ≥ 0, w ≥ 0: = 1/(1 + c₀w/(1 + c₁w/(… (1 + c_(n−1)w)))) -/
def sTrunc (c : ℕ → ℚ) (w : ℚ) (n : ℕ) : ℚ := (sPair c w n).2 / (sPair c w n).1

/-- Pair entries, letters ≥ 0, w ≥ 0
      0 < second entry ≤ first entry -/
theorem sPair_pos (c : ℕ → ℚ) (hc : ∀ k, 0 ≤ c k) (w : ℚ) (hw : 0 ≤ w) (n : ℕ) :
    0 < (sPair c w n).2 ∧ (sPair c w n).2 ≤ (sPair c w n).1 := by
  induction n generalizing c with
  | zero => simp [sPair]
  | succ n ih =>
    obtain ⟨h1, h2⟩ := ih (fun k => c (k + 1)) (fun k => hc (k + 1))
    have h3 : 0 ≤ c 0 * w * (sPair (fun k => c (k + 1)) w n).2 :=
      mul_nonneg (mul_nonneg (hc 0) hw) h1.le
    simp only [sPair, sLayer, shift, place, crease]
    constructor <;> linarith

/-- Truncation, letters ≥ 0, w ≥ 0
      0 < truncation ≤ 1 -/
theorem sTrunc_mem (c : ℕ → ℚ) (hc : ∀ k, 0 ≤ c k) (w : ℚ) (hw : 0 ≤ w) (n : ℕ) :
    0 < sTrunc c w n ∧ sTrunc c w n ≤ 1 := by
  obtain ⟨h1, h2⟩ := sPair_pos c hc w hw n
  exact ⟨div_pos h1 (h1.trans_le h2), (div_le_one (h1.trans_le h2)).2 h2⟩

/-- Truncation n + 1, letters ≥ 0, w ≥ 0
      = 1/(1 + c₀w · truncation n), letters shifted -/
theorem sTrunc_succ (c : ℕ → ℚ) (hc : ∀ k, 0 ≤ c k) (w : ℚ) (hw : 0 ≤ w) (n : ℕ) :
    sTrunc c w (n + 1) = 1 / (1 + c 0 * w * sTrunc (fun k => c (k + 1)) w n) := by
  obtain ⟨h1, h2⟩ := sPair_pos (fun k => c (k + 1)) (fun k => hc (k + 1)) w hw n
  have ha : 0 ≤ c 0 * w := mul_nonneg (hc 0) hw
  simp only [sTrunc, sPair]
  generalize sPair (fun k => c (k + 1)) w n = v at h1 h2 ⊢
  obtain ⟨p, q⟩ := v
  simp only [sLayer, shift, place, crease] at h1 h2 ⊢
  have hp : p ≠ 0 := (h1.trans_le h2).ne'
  have hd : c 0 * w * q + 1 * p ≠ 0 := by
    have := mul_nonneg ha h1.le
    exact (show 0 < c 0 * w * q + 1 * p by linarith).ne'
  field_simp
  ring

/-- Step r ↦ 1/(1 + a·r), a ≥ 0: order reversed, r ≥ 0
      min y z ≤ x ≤ max y z => min (step y) (step z) ≤ step x ≤ max -/
theorem recipStep_between (a : ℚ) (ha : 0 ≤ a) (x y z : ℚ) (hy : 0 ≤ y) (hz : 0 ≤ z)
    (h : min y z ≤ x ∧ x ≤ max y z) :
    min (1 / (1 + a * y)) (1 / (1 + a * z)) ≤ 1 / (1 + a * x) ∧
    1 / (1 + a * x) ≤ max (1 / (1 + a * y)) (1 / (1 + a * z)) := by
  have anti : ∀ s t : ℚ, 0 ≤ s → s ≤ t → 1 / (1 + a * t) ≤ 1 / (1 + a * s) := fun s t hs hst =>
    one_div_le_one_div_of_le (by linarith [mul_nonneg ha hs])
      (by linarith [mul_le_mul_of_nonneg_left hst ha])
  rcases le_total y z with hyz | hzy
  · rw [min_eq_left hyz, max_eq_right hyz] at h
    rw [min_eq_right (anti y z hy hyz), max_eq_left (anti y z hy hyz)]
    exact ⟨anti x z (hy.trans h.1) h.2, anti y x hy h.1⟩
  · rw [min_eq_right hzy, max_eq_left hzy] at h
    rw [min_eq_left (anti z y hz hzy), max_eq_right (anti z y hz hzy)]
    exact ⟨anti x y (hz.trans h.1) h.2, anti z x hz h.1⟩

/-- Truncations interlace
      letters ≥ 0, w ≥ 0, n ≤ m
      min (truncation n) (truncation n + 1) ≤ truncation m ≤ max -/
theorem sTrunc_between (c : ℕ → ℚ) (hc : ∀ k, 0 ≤ c k) (w : ℚ) (hw : 0 ≤ w)
    (n m : ℕ) (h : n ≤ m) :
    min (sTrunc c w n) (sTrunc c w (n + 1)) ≤ sTrunc c w m ∧
    sTrunc c w m ≤ max (sTrunc c w n) (sTrunc c w (n + 1)) := by
  induction n generalizing c m with
  | zero =>
    rcases m with _ | m
    · exact ⟨min_le_left _ _, le_max_left _ _⟩
    · have hr := sTrunc_mem (fun k => c (k + 1)) (fun k => hc (k + 1)) w hw m
      have key := recipStep_between (c 0 * w) (mul_nonneg (hc 0) hw)
        (sTrunc (fun k => c (k + 1)) w m) 0 1 le_rfl zero_le_one
        ⟨by rw [min_eq_left zero_le_one]; exact hr.1.le,
          by rw [max_eq_right zero_le_one]; exact hr.2⟩
      have h0 : ∀ d : ℕ → ℚ, sTrunc d w 0 = 1 := fun d => by simp [sTrunc, sPair]
      rw [sTrunc_succ c hc w hw 0, sTrunc_succ c hc w hw m, h0, h0]
      simpa only [mul_zero, add_zero, div_one] using key
  | succ n ih =>
    obtain ⟨m, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
    have hc' : ∀ k, 0 ≤ (fun k => c (k + 1)) k := fun k => hc (k + 1)
    rw [sTrunc_succ c hc w hw n, sTrunc_succ c hc w hw (n + 1), sTrunc_succ c hc w hw m]
    exact recipStep_between (c 0 * w) (mul_nonneg (hc 0) hw) _ _ _
      (sTrunc_mem _ hc' w hw n).1.le (sTrunc_mem _ hc' w hw (n + 1)).1.le (ih _ hc' m (by omega))

/-- Bracket, depth n
      truncations n, n + 1, smaller first -/
def sEnds (c : ℕ → ℚ) (w : ℚ) (n : ℕ) : ℚ × ℚ :=
  (min (sTrunc c w n) (sTrunc c w (n + 1)), max (sTrunc c w n) (sTrunc c w (n + 1)))

/-- Brackets nested
      letters ≥ 0, w ≥ 0, n ≤ m
      bracket m ⊂ bracket n -/
theorem sEnds_nested (c : ℕ → ℚ) (hc : ∀ k, 0 ≤ c k) (w : ℚ) (hw : 0 ≤ w)
    (n m : ℕ) (h : n ≤ m) :
    (sEnds c w n).1 ≤ (sEnds c w m).1 ∧ (sEnds c w m).2 ≤ (sEnds c w n).2 := by
  have h1 := sTrunc_between c hc w hw n m h
  have h2 := sTrunc_between c hc w hw n (m + 1) (by omega)
  exact ⟨le_min h1.1 h2.1, max_le h1.2 h2.2⟩

end Pair

/-! ## Ś, model 2. Pairs: commutative ring, characteristic zero (integers, polynomials) -/

/-- pairs
      T^m(0) = T^n(0) => m = n -/
theorem pairs_free (R : Type) [CommRing R] [CharZero R] (m n : ℕ)
    (h : (Pair.shift (1 : R))^[m] (Pair.crease Pair.given) =
      (Pair.shift (1 : R))^[n] (Pair.crease Pair.given)) : m = n := by
  rw [Pair.shift_one_iter, Pair.shift_one_iter] at h
  exact Nat.cast_injective (Prod.ext_iff.mp h).1

/-- Model 2
      pairs
      given (1, 0), crease = exchange, shift 1 -/
def Sunya.pairs (R : Type) [CommRing R] [CharZero R] : Sunya (R × R) where
  given := Pair.given
  crease := Pair.crease
  shift := Pair.shift 1
  crease_crease := Pair.crease_crease
  shift_inj := ((shifts_free_iff _ _).mpr (pairs_free R)).1
  shift_ne_zero := ((shifts_free_iff _ _).mpr (pairs_free R)).2

/-- model 2's action = pairs' letters -/
theorem Sunya.pairs_act {R : Type} [CommRing R] [CharZero R] (w : List Letter) (v : R × R) :
    (Sunya.pairs R).act w v = Pair.letters w v := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    show (Sunya.pairs R).letter a ((Sunya.pairs R).act w v) = Pair.letter a (Pair.letters w v)
    rw [ih]
    cases a <;> rfl

/-- pairs
      zero ≠ given -/
theorem pairs_zero_ne_given (R : Type) [CommRing R] [CharZero R] :
    (Sunya.pairs R).zero ≠ (Sunya.pairs R).given := by
  intro h
  have h1 : (0 : R) = 1 := (Prod.ext_iff.mp h).1
  exact zero_ne_one h1

/-- pairs
      T(given) = given -/
theorem pairs_shift_given (R : Type) [CommRing R] [CharZero R] :
    (Sunya.pairs R).shift (Sunya.pairs R).given = (Sunya.pairs R).given := by
  show Pair.shift (1 : R) Pair.given = Pair.given
  simp [Pair.shift, Pair.given]

/-! ## Matrices: integer 2 x 2, pairs' action (numerator, denominator); letters' reading -/

/-- 2 x 2 integer matrix, entries -/
@[ext]
structure M2 where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
  deriving DecidableEq, Repr

namespace M2

def mul (x y : M2) : M2 :=
  ⟨x.a * y.a + x.b * y.c, x.a * y.b + x.b * y.d, x.c * y.a + x.d * y.c, x.c * y.b + x.d * y.d⟩

def one : M2 := ⟨1, 0, 0, 1⟩

def pow (x : M2) : ℕ → M2
  | 0 => one
  | n + 1 => mul (pow x n) x

def det (x : M2) : ℤ := x.a * x.d - x.b * x.c

def tr (x : M2) : ℤ := x.a + x.d

/-- action, pair (numerator, denominator)
      given 1/0 = pair (1, 0) -/
def act (x : M2) (v : ℤ × ℤ) : ℤ × ℤ := (x.a * v.1 + x.b * v.2, x.c * v.1 + x.d * v.2)

/-- product's action = factors' actions, right factor first: act (x y) v = act x (act y v) -/
theorem act_mul (x y : M2) (v : ℤ × ℤ) : act (mul x y) v = act x (act y v) := by
  simp only [act, mul, Prod.mk.injEq]
  constructor <;> ring

/-- matrix multiplication is associative -/
theorem mul_assoc (x y z : M2) : mul (mul x y) z = mul x (mul y z) := by
  simp only [mul, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- identity
      left unit -/
theorem one_mul (x : M2) : mul one x = x := by
  ext <;> simp [mul, one]

/-- identity
      right unit -/
theorem mul_one (x : M2) : mul x one = x := by
  ext <;> simp [mul, one]

/-- determinant is multiplicative -/
theorem det_mul (x y : M2) : (mul x y).det = x.det * y.det := by
  simp only [mul, det]; ring

/-- Cayley-Hamilton, sheet
      x² = (tr x) x - (det x) I -/
theorem cayley_hamilton (x : M2) :
    mul x x = ⟨x.tr * x.a - x.det, x.tr * x.b, x.tr * x.c, x.tr * x.d - x.det⟩ := by
  simp only [mul, tr, det, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- Square's trace
      tr² - 2 det
      crease word (det -1): square's trace tr² + 2 -/
theorem tr_sq (x : M2) : (mul x x).tr = x.tr ^ 2 - 2 * x.det := by
  simp only [mul, tr, det]; ring

/-- x^(m + n) = x^m x^n -/
theorem pow_add (x : M2) (m n : ℕ) :
    pow x (m + n) = mul (pow x m) (pow x n) := by
  induction n with
  | zero => simp [pow, M2.mul_one]
  | succ n ih =>
    show mul (pow x (m + n)) x = mul (pow x m) (mul (pow x n) x)
    rw [ih, M2.mul_assoc]

end M2

/-! ## P. Śūnya conjecture's clauses 1–5 -/

/-- crease J̇, x ↦ 1/x, model: zero quotient -/
def J : M2 := ⟨0, 1, 1, 0⟩

/-- shift T, x ↦ x + 1, model -/
def T : M2 := ⟨1, 1, 0, 1⟩

/-- partial quotient a
      T^a·J = [[a, 1], [1, 0]] -/
def Q (a : ℤ) : M2 := ⟨a, 1, 1, 0⟩

/-- [a_0; a_1, ..., a_n]'s word
      Q a_0 · Q a_1 ⋯ Q a_n -/
def word : List ℤ → M2
  | [] => M2.one
  | a :: r => M2.mul (Q a) (word r)

/-- Clause 3
      every quotient = crease
      determinant -1 -/
theorem quotient_det (a : ℤ) : (Q a).det = -1 := by simp [Q, M2.det]

/-- Clause 3
      J J = I -/
theorem J_mul_J : M2.mul J J = M2.one := by decide

/-- Clause 4, crease limit
      interior zero merges neighbours
      [.., a, 0, b, ..] = [.., a + b, ..] -/
theorem zero_quotient_merges (a b : ℤ) :
    M2.mul (Q a) (M2.mul J (Q b)) = Q (a + b) := by
  ext <;> simp [M2.mul, Q, J]

/-- Clause 4, word
      [0; 1, 0, 2, 0, 3] = [0; 6] -/
theorem zero_quotients_merge_instance :
    word [0, 1, 0, 2, 0, 3] = word [0, 6] := by decide

/-- Clause 5
      J exchanges 1/0, 0
      one quotient gives both -/
theorem crease_exchanges_given_zero :
    M2.act J Pair.given = (0, 1) ∧
    M2.act J (0, 1) = Pair.given := by decide

/-- Clause 1, pair, no zero-division convention
      [0; r](1/0) = [r]'s pair, swapped -/
theorem zero_quotient_reciprocal (r : List ℤ) :
    M2.act (word (0 :: r)) Pair.given = ((M2.act (word r) Pair.given).2, (M2.act (word r) Pair.given).1) := by
  simp only [word, M2.act_mul]
  simp [M2.act, Q]

/-- Clause 2, pair
      [0; n](1/0) = (1, n)
      every n
      n = 0: 1/0 again -/
theorem unit_fraction_pair (n : ℤ) :
    M2.act (word [0, n]) Pair.given = (1, n) := by
  simp [word, Q, M2.mul, M2.one, M2.act, Pair.given]

/-! ## A. Axiom Ś's readings: given, crease, shift, numerals -/

/-- zero
      0 = J(1/0), one crease -/
theorem zero_is_crease : M2.act J Pair.given = (0, 1) := by decide

/-- one
      T(0), one shift -/
theorem one_from_zero : M2.act T (0, 1) = (1, 1) := by decide

/-- shift's powers, any shift [[1, k], [0, 1]] -/
theorem shift_pow (k : ℤ) (n : ℕ) :
    M2.pow ⟨1, k, 0, 1⟩ n = ⟨1, k * n, 0, 1⟩ := by
  induction n with
  | zero => ext <;> simp [M2.pow, M2.one]
  | succ n ih =>
    show M2.mul (M2.pow ⟨1, k, 0, 1⟩ n) ⟨1, k, 0, 1⟩ = _
    rw [ih]
    ext <;> simp [M2.mul]
    all_goals ring

/-- shift's n-th power is [[1, n], [0, 1]] -/
theorem T_pow (n : ℕ) :
    M2.pow T n = ⟨1, n, 0, 1⟩ := by simpa [T] using shift_pow 1 n

/-- every natural quotient = shift, crease word: Q n = T^n J -/
theorem quotient_word (n : ℕ) : Q n = M2.mul (M2.pow T n) J := by
  rw [T_pow]; ext <;> simp [M2.mul, Q, J]

/-- Peano's n = (T^n J)(1/0) = T^n(0) -/
theorem nat_from_given (n : ℕ) :
    M2.act (M2.mul (M2.pow T n) J) Pair.given = ((n : ℤ), 1) := by
  rw [T_pow]; simp [M2.mul, M2.act, J, Pair.given]

/-- successor is shift -/
theorem succ_is_shift (n : ℤ) : M2.act T (n, 1) = (n + 1, 1) := by
  simp [M2.act, T]

/-- numeral [n] reads n
      pair (n, 1) -/
theorem numeral_pair (n : ℤ) : M2.act (word [n]) Pair.given = (n, 1) := by
  simp [word, Q, M2.mul, M2.one, M2.act, Pair.given]

/-! ## J. Pairs' action = integer matrices' action; unit, every integer n -/

/-- Every word
      pairs' action = integer matrices' action, given -/
theorem pair_word_model (qs : List ℤ) :
    Pair.word qs = M2.act (word qs) Pair.given := by
  induction qs with
  | nil => simp [Pair.word, Pair.given, word, M2.act, M2.one, Pair.given]
  | cons q r ih =>
    show Pair.shift q (Pair.crease (Pair.word r)) = M2.act (M2.mul (Q q) (word r)) Pair.given
    rw [ih, M2.act_mul]
    generalize M2.act (word r) Pair.given = u
    simp only [Pair.shift, Pair.crease, M2.act, Q, Prod.mk.injEq]
    constructor <;> ring

/-- unit [0; z], z = n, every integer n: integer word [0; n], given: (1, n) -/
theorem pair_unit_at (n : ℤ) :
    Prod.map (Polynomial.eval n) (Polynomial.eval n) (Pair.word [0, (Polynomial.X : Polynomial ℤ)])
      = M2.act (word [0, n]) Pair.given := by
  rw [← pair_word_model]
  simpa using Pair.word_map (Polynomial.evalRingHom n) [0, (Polynomial.X : Polynomial ℤ)]

/-! # Continued fraction -/

/-! ## C. Limit: infinite word converges: letters ≥ 1
      sizes ≥ 2, any sign
      continuants, unit determinant, Cauchy, ℚ -/

/-- concatenation's word = words' product -/
theorem word_append (r s : List ℤ) :
    word (r ++ s) = M2.mul (word r) (word s) := by
  induction r with
  | nil => simp [word, M2.one_mul]
  | cons a r ih => simp [word, ih, M2.mul_assoc]

/-- Steps ≤ c/size's drops (depths ≥ N)
      any stretch: distance ≤ c/size's drop -/
theorem tele_bracket (f g : ℕ → ℚ) (c : ℚ) (N : ℕ)
    (hstep : ∀ n, N ≤ n → |f n - f (n + 1)| ≤ c / g n - c / g (n + 1)) (n d : ℕ) (hn : N ≤ n) :
    |f n - f (n + d)| ≤ c / g n - c / g (n + d) := by
  induction d with
  | zero => simp
  | succ d ih =>
    have hs := hstep (n + d) (by omega)
    have htri := abs_sub_le (f n) (f (n + d)) (f (n + d + 1))
    rw [show n + (d + 1) = n + d + 1 from rfl]
    linarith

/-- Steps ≤ c/size's drops, n + 1 ≤ size n + N (depths ≥ N): Cauchy, ℚ
      every ε > 0, some M, depths m, k ≥ M: distance < ε -/
theorem tele_cauchy (f g : ℕ → ℚ) (c : ℚ) (N : ℕ) (hc : 0 ≤ c)
    (hstep : ∀ n, N ≤ n → |f n - f (n + 1)| ≤ c / g n - c / g (n + 1))
    (hg : ∀ n, N ≤ n → (n : ℚ) + 1 ≤ g n + N) (ε : ℚ) (hε : 0 < ε) :
    ∃ M : ℕ, ∀ m k : ℕ, M ≤ m → M ≤ k → |f m - f k| < ε := by
  obtain ⟨K, hK⟩ := exists_nat_gt (2 * c / ε)
  refine ⟨N + K, fun m k hm hk => ?_⟩
  have hgpos : ∀ n, N ≤ n → 0 < g n := fun n hn => by
    have h1 := hg n hn
    have h2 : (N : ℚ) ≤ n := by exact_mod_cast hn
    linarith
  have hgM : (K : ℚ) + 1 ≤ g (N + K) := by
    have h1 := hg (N + K) (by omega)
    push_cast at h1
    linarith
  have hK1 : (0 : ℚ) < (K : ℚ) + 1 := by positivity
  have hcg : c / g (N + K) ≤ c / ((K : ℚ) + 1) := by
    rw [div_eq_mul_one_div c (g (N + K)), div_eq_mul_one_div c ((K : ℚ) + 1)]
    exact mul_le_mul_of_nonneg_left (one_div_le_one_div_of_le hK1 hgM) hc
  have hb : ∀ j, N + K ≤ j → |f (N + K) - f j| ≤ c / ((K : ℚ) + 1) := fun j hj => by
    obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hj
    have ht := tele_bracket f g c N hstep (N + K) d (by omega)
    have hp : 0 ≤ c / g (N + K + d) := div_nonneg hc (hgpos _ (by omega)).le
    linarith
  have h1 := hb m hm
  have h2 := hb k hk
  have h3 : 2 * (c / ((K : ℚ) + 1)) < ε := by
    rw [← mul_div_assoc, div_lt_iff₀ hK1]
    have h4 : 2 * c / ε < (K : ℚ) + 1 := by linarith
    rw [div_lt_iff₀ hε] at h4
    linarith
  have htri := abs_sub_le (f m) (f (N + K)) (f k)
  rw [abs_sub_comm (f m) (f (N + K))] at htri
  linarith

/-- two-step recurrence: c_0, c_1 given
      c_(n+2) = step n c_(n+1) c_n
      continuants' steps: word a·p + q; J-fraction x·p − R·q; Chebyshev t·p − q -/
def twoStep {α : Type} (c0 c1 : α) (step : ℕ → α → α → α) : ℕ → α
  | 0 => c0
  | 1 => c1
  | n + 2 => step n (twoStep c0 c1 step (n + 1)) (twoStep c0 c1 step n)

/-- word a_0, a_1, …, integer letters, any sign
      continuants `cnum a (n + 1)`, `cden a (n + 1)` = convergent [a_0; …, a_n]'s numerator, denominator -/
def cnum (a : ℕ → ℤ) : ℕ → ℤ := twoStep 1 (a 0) fun n p q => a (n + 1) * p + q

def cden (a : ℕ → ℤ) : ℕ → ℤ := twoStep 0 1 fun n p q => a (n + 1) * p + q

/-- truncation n's value p_n/q_n, ℚ -/
def cval (a : ℕ → ℤ) (n : ℕ) : ℚ := (cnum a (n + 1) : ℚ) / cden a (n + 1)

/-- Consecutive convergents, unit determinant, any sign
      p_n q_(n-1) - p_(n-1) q_n = (-1)^(n+1), cnum's indexing (p_(-1) = 1, q_(-1) = 0, empty tail) -/
theorem cont_det (a : ℕ → ℤ) (n : ℕ) :
    cnum a (n + 1) * cden a n - cnum a n * cden a (n + 1) = (-1) ^ (n + 1) := by
  induction n with
  | zero => simp [cnum, cden, twoStep]
  | succ k ih =>
    show (a (k + 1) * cnum a (k + 1) + cnum a k) * cden a (k + 1) -
        cnum a (k + 1) * (a (k + 1) * cden a (k + 1) + cden a k) = (-1) ^ (k + 1 + 1)
    linear_combination (-1 : ℤ) * ih

/-- prefix words = convergents: a_0, ..., a_n's word = [[p_n, p_(n-1)], [q_n, q_(n-1)]] -/
theorem word_prefix (a : ℕ → ℤ) (n : ℕ) :
    word ((List.range (n + 1)).map a) = ⟨cnum a (n + 1), cnum a n, cden a (n + 1), cden a n⟩ := by
  induction n with
  | zero => simp [word, Q, M2.mul, M2.one, cnum, cden, twoStep]
  | succ k ih =>
    rw [List.range_succ, List.map_append, word_append, ih]
    simp [word, Q, M2.mul, M2.one, cnum, cden, twoStep]
    constructor <;> ring

/-- a_0, ..., a_n's word, given 1/0
      (p_n, q_n) -/
theorem prefix_reads (a : ℕ → ℤ) (n : ℕ) :
    M2.act (word ((List.range (n + 1)).map a)) Pair.given = (cnum a (n + 1), cden a (n + 1)) := by
  rw [word_prefix]
  simp [M2.act, Pair.given]

/-- Denominator q_N ≠ 0; sizes rise ≥ 1 each step (depths ≥ N)
      depth n ≥ N: n + 1 ≤ |q_n| + N -/
theorem grow_ge (a : ℕ → ℤ) (N : ℕ) (h0 : cden a (N + 1) ≠ 0)
    (hg : ∀ n, N ≤ n → |cden a (n + 1)| + 1 ≤ |cden a (n + 2)|) (n : ℕ) (hn : N ≤ n) :
    (n : ℤ) + 1 ≤ |cden a (n + 1)| + N := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hn
  clear hn
  induction d with
  | zero =>
    have h1 := Int.one_le_abs h0
    simp only [Nat.add_zero]
    linarith
  | succ d ih =>
    have h := hg (N + d) (by omega)
    have e : cden a (N + (d + 1) + 1) = cden a (N + d + 2) := rfl
    rw [e]
    push_cast at ih ⊢
    linarith

/-- Same hypotheses, depth n ≥ N
      consecutive truncations' distance ≤ 1/|q_n| − 1/|q_(n+1)| (proof: distance = 1/(|q_n| |q_(n+1)|), `cont_det`) -/
theorem grow_step (a : ℕ → ℤ) (N : ℕ) (h0 : cden a (N + 1) ≠ 0)
    (hg : ∀ n, N ≤ n → |cden a (n + 1)| + 1 ≤ |cden a (n + 2)|) (n : ℕ) (hn : N ≤ n) :
    |cval a n - cval a (n + 1)| ≤ 1 / |(cden a (n + 1) : ℚ)| - 1 / |(cden a (n + 2) : ℚ)| := by
  show |cval a n - cval a (n + 1)| ≤ 1 / |(cden a (n + 1) : ℚ)| - 1 / |(cden a (n + 1 + 1) : ℚ)|
  have hz : cden a (n + 1) ≠ 0 := fun h => by
    have h1 := grow_ge a N h0 hg n hn
    rw [h, abs_zero] at h1
    have h2 : (N : ℤ) ≤ n := by exact_mod_cast hn
    linarith
  have hq1 : (cden a (n + 1) : ℚ) ≠ 0 := by exact_mod_cast hz
  have p1 : (0 : ℚ) < |(cden a (n + 1) : ℚ)| := abs_pos.mpr hq1
  have gg : |(cden a (n + 1) : ℚ)| + 1 ≤ |(cden a (n + 1 + 1) : ℚ)| := by exact_mod_cast hg n hn
  have p2 : (0 : ℚ) < |(cden a (n + 1 + 1) : ℚ)| := by linarith
  have hq2 : (cden a (n + 1 + 1) : ℚ) ≠ 0 := abs_pos.mp p2
  have hd : (cnum a (n + 1 + 1) : ℚ) * cden a (n + 1) - cnum a (n + 1) * cden a (n + 1 + 1) = (-1) ^ (n + 1 + 1) := by
    exact_mod_cast cont_det a (n + 1)
  have hval : cval a n - cval a (n + 1) = -(-1) ^ (n + 1 + 1) / ((cden a (n + 1) : ℚ) * cden a (n + 1 + 1)) := by
    unfold cval
    rw [div_sub_div _ _ hq1 hq2]
    congr 1
    linarith
  have habs : |cval a n - cval a (n + 1)| = 1 / (|(cden a (n + 1) : ℚ)| * |(cden a (n + 1 + 1) : ℚ)|) := by
    rw [hval, abs_div, abs_neg, abs_pow, abs_neg, abs_one, one_pow, abs_mul]
  have e : 1 / |(cden a (n + 1) : ℚ)| - 1 / |(cden a (n + 1 + 1) : ℚ)| =
      (|(cden a (n + 1 + 1) : ℚ)| - |(cden a (n + 1) : ℚ)|) / (|(cden a (n + 1) : ℚ)| * |(cden a (n + 1 + 1) : ℚ)|) := by
    rw [div_sub_div _ _ (ne_of_gt p1) (ne_of_gt p2)]
    ring
  rw [habs, e, div_le_div_iff₀ (mul_pos p1 p2) (mul_pos p1 p2)]
  nlinarith [mul_nonneg (by linarith : (0 : ℚ) ≤ |(cden a (n + 1 + 1) : ℚ)| - |(cden a (n + 1) : ℚ)| - 1) (mul_pos p1 p2).le]

/-- Same hypotheses, N ≤ n ≤ m
      |truncation m − truncation n| ≤ 1/|q_n| -/
theorem grow_bracket (a : ℕ → ℤ) (N : ℕ) (h0 : cden a (N + 1) ≠ 0)
    (hg : ∀ n, N ≤ n → |cden a (n + 1)| + 1 ≤ |cden a (n + 2)|) (n m : ℕ) (hn : N ≤ n) (hm : n ≤ m) :
    |cval a m - cval a n| ≤ 1 / |(cden a (n + 1) : ℚ)| := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le hm
  have ht : |cval a n - cval a (n + d)| ≤ 1 / |(cden a (n + 1) : ℚ)| - 1 / |(cden a (n + d + 1) : ℚ)| :=
    tele_bracket (cval a) (fun j => |(cden a (j + 1) : ℚ)|) 1 N (fun j hj => grow_step a N h0 hg j hj) n d hn
  have hp : (0 : ℚ) ≤ 1 / |(cden a (n + d + 1) : ℚ)| := by positivity
  rw [abs_sub_comm]
  linarith

/-- Same hypotheses: word Cauchy, ℚ
      every ε > 0, some M, prefixes m, k ≥ M: distance < ε -/
theorem grow_converges (a : ℕ → ℤ) (N : ℕ) (h0 : cden a (N + 1) ≠ 0)
    (hg : ∀ n, N ≤ n → |cden a (n + 1)| + 1 ≤ |cden a (n + 2)|) (ε : ℚ) (hε : 0 < ε) :
    ∃ M : ℕ, ∀ m k : ℕ, M ≤ m → M ≤ k →
      |((M2.act (word ((List.range (m + 1)).map a)) Pair.given).1 : ℚ) /
        (M2.act (word ((List.range (m + 1)).map a)) Pair.given).2 -
       ((M2.act (word ((List.range (k + 1)).map a)) Pair.given).1 : ℚ) /
        (M2.act (word ((List.range (k + 1)).map a)) Pair.given).2| < ε := by
  obtain ⟨M, hM⟩ := tele_cauchy (cval a) (fun j => |(cden a (j + 1) : ℚ)|) 1 N zero_le_one
    (fun j hj => grow_step a N h0 hg j hj)
    (fun j hj => by
      show (j : ℚ) + 1 ≤ |(cden a (j + 1) : ℚ)| + N
      exact_mod_cast grow_ge a N h0 hg j hj) ε hε
  refine ⟨M, fun m k hm hk => ?_⟩
  rw [prefix_reads, prefix_reads]
  exact hM m k hm hk

/-- Regular letters (a_0 natural, later letters ≥ 1)
      q_(n-1) ≥ 0, q_n ≥ 1 -/
theorem cden_pos (a : ℕ → ℕ) (ha : ∀ n, 1 ≤ a (n + 1)) (n : ℕ) :
    0 ≤ cden (fun i => (a i : ℤ)) n ∧ 1 ≤ cden (fun i => (a i : ℤ)) (n + 1) := by
  induction n with
  | zero => simp [cden, twoStep]
  | succ k ih =>
    refine ⟨le_trans zero_le_one ih.2, ?_⟩
    have h1 : (1 : ℤ) ≤ (a (k + 1) : ℤ) := by exact_mod_cast ha k
    show 1 ≤ (a (k + 1) : ℤ) * cden (fun i => (a i : ℤ)) (k + 1) + cden (fun i => (a i : ℤ)) k
    nlinarith [mul_nonneg (sub_nonneg.mpr h1) (le_trans zero_le_one ih.2), ih.1, ih.2]

/-- every infinite regular word (a_0 natural, later quotients ≥ 1): Cauchy, ℚ: every ε > 0, some N, prefixes m, k ≥ N: distance < ε -/
theorem regular_word_converges (a : ℕ → ℕ) (ha : ∀ n, 1 ≤ a (n + 1)) (ε : ℚ) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ m k : ℕ, N ≤ m → N ≤ k →
      |((M2.act (word ((List.range (m + 1)).map fun i => (a i : ℤ))) Pair.given).1 : ℚ) /
        (M2.act (word ((List.range (m + 1)).map fun i => (a i : ℤ))) Pair.given).2 -
       ((M2.act (word ((List.range (k + 1)).map fun i => (a i : ℤ))) Pair.given).1 : ℚ) /
        (M2.act (word ((List.range (k + 1)).map fun i => (a i : ℤ))) Pair.given).2| < ε := by
  refine grow_converges (fun i => (a i : ℤ)) 1 (ne_of_gt (lt_of_lt_of_le zero_lt_one (cden_pos a ha 1).2))
    (fun n hn => ?_) ε hε
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
  have h1 := (cden_pos a ha m).2
  have h2 := (cden_pos a ha (m + 1)).2
  have ha1 : (1 : ℤ) ≤ (a (m + 1 + 1) : ℤ) := by exact_mod_cast ha (m + 1)
  have h3 : cden (fun i => (a i : ℤ)) (m + 1 + 1) + 1 ≤ cden (fun i => (a i : ℤ)) (m + 1 + 2) := by
    show cden (fun i => (a i : ℤ)) (m + 1 + 1) + 1 ≤
      (a (m + 1 + 1) : ℤ) * cden (fun i => (a i : ℤ)) (m + 1 + 1) + cden (fun i => (a i : ℤ)) (m + 1)
    nlinarith [mul_nonneg (sub_nonneg.mpr ha1) (le_trans zero_le_one h2)]
  rw [abs_of_nonneg (le_trans zero_le_one h2), abs_of_nonneg (by linarith)]
  exact h3

/-- Size rule |a_k| ≥ 2, k ≥ 1
      |q_(n-1)| + 1 ≤ |q_n|: denominators' sizes rise, every step -/
theorem cden_grow (a : ℕ → ℤ) (ha : ∀ n, 2 ≤ |a (n + 1)|) (n : ℕ) :
    |cden a n| + 1 ≤ |cden a (n + 1)| := by
  induction n with
  | zero => simp [cden, twoStep]
  | succ k ih =>
    show |cden a (k + 1)| + 1 ≤ |a (k + 1) * cden a (k + 1) + cden a k|
    have h1 : |a (k + 1) * cden a (k + 1)| ≤ |a (k + 1) * cden a (k + 1) + cden a k| + |cden a k| := by
      rcases abs_cases (a (k + 1) * cden a (k + 1)) with ⟨hx, _⟩ | ⟨hx, _⟩ <;>
        linarith [le_abs_self (a (k + 1) * cden a (k + 1) + cden a k),
          neg_abs_le (a (k + 1) * cden a (k + 1) + cden a k), le_abs_self (cden a k), neg_abs_le (cden a k)]
    rw [abs_mul] at h1
    have h3 : 2 * |cden a (k + 1)| ≤ |a (k + 1)| * |cden a (k + 1)| :=
      mul_le_mul_of_nonneg_right (ha k) (abs_nonneg _)
    linarith

/-- every infinite signed word (integer letters, sizes ≥ 2, k ≥ 1): Cauchy, ℚ: every ε > 0, some N, prefixes m, k ≥ N: distance < ε -/
theorem signed_word_converges (a : ℕ → ℤ) (ha : ∀ n, 2 ≤ |a (n + 1)|) (ε : ℚ) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ m k : ℕ, N ≤ m → N ≤ k →
      |((M2.act (word ((List.range (m + 1)).map a)) Pair.given).1 : ℚ) /
        (M2.act (word ((List.range (m + 1)).map a)) Pair.given).2 -
       ((M2.act (word ((List.range (k + 1)).map a)) Pair.given).1 : ℚ) /
        (M2.act (word ((List.range (k + 1)).map a)) Pair.given).2| < ε :=
  grow_converges a 0 (by simp [cden, twoStep]) (fun n _ => cden_grow a ha (n + 1)) ε hε

/-- Signed word's bracket, size rule, n ≤ m
      n + 1 ≤ |q_n|: no truncation = 1/0
      |truncation m − truncation n| ≤ 1/|q_n| -/
theorem signed_word_bracket (a : ℕ → ℤ) (ha : ∀ n, 2 ≤ |a (n + 1)|) (n m : ℕ) (h : n ≤ m) :
    (n : ℤ) + 1 ≤ |cden a (n + 1)| ∧ |cval a m - cval a n| ≤ 1 / |(cden a (n + 1) : ℚ)| := by
  have h0 : cden a (0 + 1) ≠ 0 := by simp [cden, twoStep]
  have hg : ∀ j, 0 ≤ j → |cden a (j + 1)| + 1 ≤ |cden a (j + 2)| := fun j _ => cden_grow a ha (j + 1)
  refine ⟨?_, grow_bracket a 0 h0 hg n m (Nat.zero_le n) h⟩
  have h1 := grow_ge a 0 h0 hg n (Nat.zero_le n)
  push_cast at h1
  linarith

/-! ## N. Positional notation, continued fraction: place D_b, determinant b -/

/-- place
      x ↦ b x -/
def D (b : ℤ) : M2 := ⟨b, 0, 0, 1⟩

/-- digit d, new place
      x ↦ b x + d = T^d D_b (word only b = ±1, `place_word_iff`) -/
theorem digit_word (b d : ℤ) : M2.mul ⟨1, d, 0, 1⟩ (D b) = ⟨b, d, 0, 1⟩ := by
  ext <;> simp [M2.mul, D]

/-- digit's matrix T^d D_b = [[b, d], [0, 1]]: determinant b = base (group word only b = ±1: `place_word_iff`) -/
theorem place_det (b d : ℤ) : (⟨b, d, 0, 1⟩ : M2).det = b := by simp [M2.det]

/-- Horner's reading, digits d_0 d_1 ... (most significant first) -/
def horner (b : ℤ) (ds : List ℤ) : ℤ := ds.foldl (fun x d => b * x + d) 0

/-- Digits' positional word
      each digit's matrix · previous product -/
def posword (b : ℤ) (ds : List ℤ) : M2 := ds.foldl (fun m d => M2.mul ⟨b, d, 0, 1⟩ m) M2.one

/-- place matrices [[b, d], [0, 1]] read base-b digits: m(0, 1) = (x, 1) => (m, digits ds folded)(0, 1) = (Horner's value, start x, digits ds; 1) -/
theorem posword_act_aux (b : ℤ) (ds : List ℤ) (m : M2) (x : ℤ) (h : M2.act m (0, 1) = (x, 1)) :
    M2.act (ds.foldl (fun m d => M2.mul ⟨b, d, 0, 1⟩ m) m) (0, 1) = (ds.foldl (fun x d => b * x + d) x, 1) := by
  induction ds generalizing m x with
  | nil => simpa using h
  | cons d ds ih =>
    simp only [List.foldl_cons]
    apply ih
    rw [M2.act_mul, h]
    simp [M2.act]

/-- Positional notation
      same line, same zero: word(0) = Horner's value -/
theorem posword_act (b : ℤ) (ds : List ℤ) :
    M2.act (posword b ds) (0, 1) = (horner b ds, 1) :=
  posword_act_aux b ds M2.one 0 (by decide)

/-- Zero digit holds place
      x ↦ b x, nothing added -/
theorem zero_digit_holds (b : ℤ) (ds : List ℤ) :
    horner b (ds ++ [0]) = b * horner b ds := by
  simp [horner, List.foldl_append]

/-! ## R. Two periodicities: place period: rational; crease period: quadratic -/

/-- block H, place period, base B > 1: x = (H + x)/B => x = H/(B - 1), degree one -/
theorem periodic_place (H B x : ℚ) (hB : 1 < B) (hx : x = (H + x) / B) :
    x = H / (B - 1) := by
  have hB0 : B ≠ 0 := by linarith
  have hB1 : B - 1 ≠ 0 := by linarith
  rw [eq_div_iff hB0] at hx
  rw [eq_div_iff hB1]
  linarith

/-- Möbius fixed point, every commutative ring
      ax + b = x(cx + d) => c x^2 + (d - a) x - b = 0 -/
theorem fixed_point_quadratic {R : Type*} [CommRing R] (a b c d x : R) (h : a * x + b = x * (c * x + d)) :
    c * x ^ 2 + (d - a) * x - b = 0 := by
  linear_combination -h

/-- block P = [[a, b], [c, d]], crease period: c x + d ≠ 0, x = P x => c x^2 + (d - a) x - b = 0
      c ≠ 0: degree two -/
theorem periodic_crease {K : Type*} [Field K] (a b c d x : K) (h : c * x + d ≠ 0) (hx : x = (a * x + b) / (c * x + d)) :
    c * x ^ 2 + (d - a) * x - b = 0 :=
  fixed_point_quadratic a b c d x (by rw [eq_div_iff h] at hx; linear_combination -hx)

/-! ## H. Wheel (chakravāla), Ś5, integers: cycle's fixed point = integer quadratic's root -/

/-- Ś5, wheel (chakravāla), integers
      cycle's matrix fixes x: a·x + b = x (c·x + d) ⇒ c x² + (d − a) x − b = 0
      no limit -/
theorem wheel_fixed_point_quadratic {K : Type*} [CommRing K] (M : M2) (x : K)
    (h : (M.a : K) * x + M.b = x * ((M.c : K) * x + M.d)) :
    (M.c : K) * x ^ 2 + ((M.d : K) - M.a) * x - M.b = 0 :=
  fixed_point_quadratic _ _ _ _ x h

/-- Ś5, golden word [1; 1, 1, ...]
      cycle = one partial quotient Q 1
      fixed point: root, x^2 - x - 1 -/
theorem wheel_golden {K : Type*} [CommRing K] (x : K)
    (h : ((Q 1).a : K) * x + (Q 1).b = x * (((Q 1).c : K) * x + (Q 1).d)) :
    x ^ 2 - x - 1 = 0 := by
  have hq := wheel_fixed_point_quadratic (Q 1) x h
  simp only [Q, Int.cast_one, Int.cast_zero] at hq
  linear_combination hq

/-- Bhaskara II, Bijaganita 76
      square · 67 + 1 = square
      √67's first cycle's word, own matrix: answer -/
theorem wheel_bhaskara_67 :
    (word [8, 5, 2, 1, 1, 7, 1, 1, 2, 5]).a ^ 2 - 67 * (word [8, 5, 2, 1, 1, 7, 1, 1, 2, 5]).c ^ 2 = 1 := by
  decide

/-- Same verse, second question, 61
      sqrt 61's wheel, one turn (first cycle, eleven partial quotients): additive -1, sign changed -/
theorem wheel_bhaskara_61_one_turn :
    (word [7, 1, 4, 3, 1, 2, 2, 1, 3, 4, 1]).a ^ 2 - 61 * (word [7, 1, 4, 3, 1, 2, 2, 1, 3, 4, 1]).c ^ 2 = -1 := by
  decide

/-- sqrt 61's wheel, two turns
      additive +1: square * 61 + 1 = square -/
theorem wheel_bhaskara_61 :
    (word [7, 1, 4, 3, 1, 2, 2, 1, 3, 4, 1, 14, 1, 4, 3, 1, 2, 2, 1, 3, 4, 1]).a ^ 2
      - 61 * (word [7, 1, 4, 3, 1, 2, 2, 1, 3, 4, 1, 14, 1, 4, 3, 1, 2, 2, 1, 3, 4, 1]).c ^ 2 = 1 := by
  decide

/-! ## Q. Laps: fold w ↦ w, −z, −(w reversed); square-shift x ↦ x² + s -/

/-- word reversed, every letter negated
      matrix: sign (−1)^length, transposed, b, c entries negated -/
theorem word_reverse_neg (l : List ℤ) :
    word (l.reverse.map fun x => -x) =
      ⟨(-1) ^ l.length * (word l).a, -((-1) ^ l.length * (word l).c),
        -((-1) ^ l.length * (word l).b), (-1) ^ l.length * (word l).d⟩ := by
  induction l with
  | nil => simp [word, M2.one]
  | cons a l ih =>
    have e1 : word (List.map (fun x => -x) [a]) = Q (-a) := by simp [word, M2.mul_one]
    have e2 : word (a :: l) = M2.mul (Q a) (word l) := rfl
    rw [List.reverse_cons, List.map_append, word_append, ih, e1, e2, List.length_cons, pow_succ]
    generalize word l = M
    obtain ⟨r, r', s, s'⟩ := M
    simp only [Q, M2.mul, M2.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- fold's letters following head, depth h
      [z]; next depth: w, −z, −(w reversed) -/
def foldWord (z : ℤ) : ℕ → List ℤ
  | 0 => [z]
  | h + 1 => foldWord z h ++ [-z] ++ ((foldWord z h).reverse.map fun x => -x)

/-- depth h's matrix
      Q z; next depth: ⟨r, _, s, _⟩ ↦ ⟨z r², 1 − z r s, z r s + 1, −z s²⟩ -/
def foldMat (z : ℤ) : ℕ → M2
  | 0 => Q z
  | h + 1 => ⟨z * (foldMat z h).a ^ 2, 1 - z * (foldMat z h).a * (foldMat z h).c,
      z * (foldMat z h).a * (foldMat z h).c + 1, -(z * (foldMat z h).c ^ 2)⟩

/-- Folding step, every z, every depth
      letters' word = depth's matrix; length odd: (−1)^length = −1 -/
theorem word_fold (z : ℤ) (h : ℕ) :
    word (foldWord z h) = foldMat z h ∧ (-1 : ℤ) ^ (foldWord z h).length = -1 := by
  induction h with
  | zero => simp [foldWord, foldMat, word, M2.mul_one]
  | succ h ih =>
    obtain ⟨ihw, ihs⟩ := ih
    have hl : (foldWord z (h + 1)).length = (foldWord z h).length + 1 + (foldWord z h).length := by
      simp [foldWord]
      omega
    refine ⟨?_, by rw [hl, pow_add, pow_add, ihs]; norm_num⟩
    have hdet : (foldMat z h).det = -1 := by
      cases h with
      | zero => simp [foldMat, M2.det, Q]
      | succ n =>
        simp only [foldMat, M2.det]
        ring
    have hN := word_reverse_neg (foldWord z h)
    rw [ihs, ihw] at hN
    have e1 : word [-z] = Q (-z) := by simp [word, M2.mul_one]
    show word (foldWord z h ++ [-z] ++ ((foldWord z h).reverse.map fun x => -x)) =
      (⟨z * (foldMat z h).a ^ 2, 1 - z * (foldMat z h).a * (foldMat z h).c,
        z * (foldMat z h).a * (foldMat z h).c + 1, -(z * (foldMat z h).c ^ 2)⟩ : M2)
    rw [word_append, word_append, hN, ihw, e1]
    generalize foldMat z h = M at hdet ⊢
    obtain ⟨r, r', s, s'⟩ := M
    simp only [M2.det] at hdet
    simp only [Q, M2.mul, M2.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · ring
    · linear_combination (-1 : ℤ) * hdet
    · linear_combination (-1 : ℤ) * hdet
    · ring

/-- denominator
      z^(2^(h+1) − 1) -/
theorem foldMat_a (z : ℤ) (h : ℕ) :
    (foldMat z h).a = z ^ (2 ^ (h + 1) - 1) := by
  induction h with
  | zero => simp [foldMat, Q]
  | succ h ih =>
    have e : (2 ^ (h + 1) - 1) * 2 + 1 = 2 ^ (h + 1 + 1) - 1 := by
      have h1 : 2 ^ (h + 1 + 1) = 2 * 2 ^ (h + 1) := by ring
      have h2 : 0 < 2 ^ (h + 1) := by positivity
      omega
    show z * (foldMat z h).a ^ 2 = z ^ (2 ^ (h + 1 + 1) - 1)
    rw [ih, ← pow_mul, ← pow_succ', e]

/-- series' partial sum, h + 1 terms, ℚ
      Σ z^(−(2^(k+1) − 1)), k ≤ h -/
def lacunary (z : ℚ) : ℕ → ℚ
  | 0 => 1 / z
  | h + 1 => lacunary z h + 1 / z ^ (2 ^ (h + 1 + 1) - 1)

/-- value, z ≠ 0: numerator/denominator = series' partial sum, h + 1 terms -/
theorem foldMat_value (z : ℤ) (hz : z ≠ 0) (h : ℕ) :
    ((foldMat z h).c : ℚ) / (foldMat z h).a = lacunary z h := by
  induction h with
  | zero => simp [foldMat, Q, lacunary]
  | succ h ih =>
    have hz' : (z : ℚ) ≠ 0 := by exact_mod_cast hz
    have ha : ((foldMat z h).a : ℚ) ≠ 0 := by
      rw [foldMat_a, Int.cast_pow]
      exact pow_ne_zero _ hz'
    have hd : (z : ℚ) * ((foldMat z h).a : ℚ) ^ 2 ≠ 0 := mul_ne_zero hz' (pow_ne_zero 2 ha)
    have e1 : ((foldMat z (h + 1)).a : ℚ) = (z : ℚ) * ((foldMat z h).a : ℚ) ^ 2 := by simp [foldMat]
    have e2 : ((foldMat z (h + 1)).c : ℚ) = (z : ℚ) * (foldMat z h).a * (foldMat z h).c + 1 := by simp [foldMat]
    have e3 : ((foldMat z (h + 1)).a : ℚ) = (z : ℚ) ^ (2 ^ (h + 1 + 1) - 1) := by rw [foldMat_a, Int.cast_pow]
    show ((foldMat z (h + 1)).c : ℚ) / (foldMat z (h + 1)).a = lacunary z h + 1 / (z : ℚ) ^ (2 ^ (h + 1 + 1) - 1)
    rw [← e3, e1, e2, ← ih, div_add_div _ _ ha hd, div_eq_div_iff hd (mul_ne_zero ha hd)]
    ring

/-- Fold depth h's convergent, every z
      pair (numerator, z^(2^(h+1) − 1)) -/
theorem fold_convergent (z : ℤ) (h : ℕ) :
    M2.act (word (0 :: foldWord z h)) Pair.given = ((foldMat z h).c, z ^ (2 ^ (h + 1) - 1)) := by
  show M2.act (M2.mul (Q 0) (word (foldWord z h))) Pair.given = _
  rw [(word_fold z h).1, ← foldMat_a]
  simp [M2.act, M2.mul, Q, Pair.given]

/-- Fold depth h's convergent, z ≠ 0
      value = series' partial sum, h + 1 terms, exactly -/
theorem fold_value (z : ℤ) (hz : z ≠ 0) (h : ℕ) :
    ((M2.act (word (0 :: foldWord z h)) Pair.given).1 : ℚ) / (M2.act (word (0 :: foldWord z h)) Pair.given).2 =
      lacunary z h := by
  rw [fold_convergent]
  show ((foldMat z h).c : ℚ) / ((z ^ (2 ^ (h + 1) - 1) : ℤ) : ℚ) = lacunary z h
  rw [← foldMat_a]
  exact foldMat_value z hz h

/-- Folded word's bracket, z ≠ 0, every depth h
      infinite signed word, size rule, first letters = 0, depth h's letters
      every deeper truncation: distance ≤ |z|^(−(2^(h+1) − 1)), series' partial sum, h + 1 terms -/
theorem folded_bracket (z : ℤ) (hz : z ≠ 0) (h : ℕ) (a : ℕ → ℤ) (ha : ∀ n, 2 ≤ |a (n + 1)|)
    (hpre : (List.range ((foldWord z h).length + 1)).map a = 0 :: foldWord z h) (m : ℕ)
    (hm : (foldWord z h).length ≤ m) :
    |cval a m - lacunary z h| ≤ 1 / |(z : ℚ)| ^ (2 ^ (h + 1) - 1) := by
  have hw := prefix_reads a (foldWord z h).length
  rw [hpre, fold_convergent] at hw
  have h1 : cnum a ((foldWord z h).length + 1) = (foldMat z h).c := (congrArg Prod.fst hw).symm
  have h2 : cden a ((foldWord z h).length + 1) = z ^ (2 ^ (h + 1) - 1) := (congrArg Prod.snd hw).symm
  have hb := (signed_word_bracket a ha (foldWord z h).length m hm).2
  have hv : cval a (foldWord z h).length = lacunary z h := by
    unfold cval
    rw [h1, h2, ← foldMat_a]
    exact foldMat_value z hz h
  rw [hv, h2, Int.cast_pow, abs_pow] at hb
  exact hb

/-- Letters following head
      2^(h+1) − 1 ≥ h -/
theorem foldWord_length (z : ℤ) (h : ℕ) :
    (foldWord z h).length = 2 ^ (h + 1) - 1 ∧
    h ≤ (foldWord z h).length := by
  induction h with
  | zero => simp [foldWord]
  | succ h ih =>
    have hl : (foldWord z (h + 1)).length = (foldWord z h).length + 1 + (foldWord z h).length := by
      simp [foldWord]
      omega
    have h1 : 2 ^ (h + 1 + 1) = 2 * 2 ^ (h + 1) := by ring
    have h2 : 0 < 2 ^ (h + 1) := by positivity
    rw [hl]
    omega

/-- every letter following head = ±z -/
theorem foldWord_mem (z : ℤ) (h : ℕ) : ∀ x ∈ foldWord z h, x = z ∨ x = -z := by
  induction h with
  | zero => simp [foldWord]
  | succ h ih =>
    intro x hx
    simp only [foldWord, List.mem_append, List.mem_singleton, List.mem_map, List.mem_reverse] at hx
    rcases hx with (hx | hx) | ⟨y, hy, rfl⟩
    · exact ih x hx
    · exact Or.inr hx
    · rcases ih y hy with h1 | h1
      · exact Or.inr (by rw [h1])
      · exact Or.inl (by rw [h1, neg_neg])

/-- depth h's letters open depth h + j's -/
theorem foldWord_prefix (z : ℤ) (h j : ℕ) :
    foldWord z h <+: foldWord z (h + j) := by
  induction j with
  | zero => exact List.prefix_refl _
  | succ j ih =>
    have h1 : foldWord z (h + j) <+: foldWord z (h + (j + 1)) := by
      show foldWord z (h + j) <+: foldWord z (h + j) ++ [-z] ++ ((foldWord z (h + j)).reverse.map fun x => -x)
      rw [List.append_assoc]
      exact List.prefix_append _ _
    exact ih.trans h1

/-- folded word's letter k
      head 0
      depth k's letters reach index k -/
def foldLetter (z : ℤ) (k : ℕ) : ℤ := ((0 :: foldWord z k)[k]?).getD 0

/-- folded word's first letters = 0, depth h's letters, every depth -/
theorem foldLetter_prefix (z : ℤ) (h : ℕ) :
    (List.range ((foldWord z h).length + 1)).map (foldLetter z) = 0 :: foldWord z h := by
  have key : ∀ (xs ys : List ℤ) (k : ℕ) (hx : k < xs.length) (hy : k < ys.length), xs <+: ys → xs[k] = ys[k] := by
    rintro xs ys k hx hy ⟨t, rfl⟩
    exact (List.getElem_append_left hx).symm
  refine List.ext_getElem (by simp) (fun i h1 h2 => ?_)
  have hi : i < (0 :: foldWord z i).length := by
    have := (foldWord_length z i).2
    rw [List.length_cons]
    omega
  have hv : ((List.range ((foldWord z h).length + 1)).map (foldLetter z))[i] = (0 :: foldWord z i)[i] := by
    simp [foldLetter, List.getElem?_eq_getElem hi]
  rw [hv]
  rcases Nat.le_total i h with hih | hhi
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hih
    obtain ⟨t, ht⟩ := foldWord_prefix z i j
    exact key _ _ i hi h2 ⟨t, by rw [List.cons_append, ht]⟩
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hhi
    obtain ⟨t, ht⟩ := foldWord_prefix z h j
    exact (key _ _ (h + j) h2 hi ⟨t, by rw [List.cons_append, ht]⟩).symm

/-- folded word, |z| ≥ 2: size rule holds -/
theorem foldLetter_size (z : ℤ) (hz : 2 ≤ |z|) (n : ℕ) :
    2 ≤ |foldLetter z (n + 1)| := by
  have hn : n < (foldWord z (n + 1)).length := by
    have := (foldWord_length z (n + 1)).2
    omega
  have hv : foldLetter z (n + 1) = (foldWord z (n + 1))[n] := by
    simp [foldLetter, List.getElem?_eq_getElem hn]
  rw [hv]
  rcases foldWord_mem z (n + 1) _ (List.getElem_mem hn) with h1 | h1
  · rw [h1]
    exact hz
  · rw [h1, abs_neg]
    exact hz

/-- Folded word, |z| ≥ 2: every truncation, m ≥ 2^(h+1) − 1 letters
      distance ≤ |z|^(−(2^(h+1) − 1)), series' partial sum, h + 1 terms -/
theorem folded_truncations (z : ℤ) (hz : 2 ≤ |z|) (h m : ℕ) (hm : (foldWord z h).length ≤ m) :
    |cval (foldLetter z) m - lacunary z h| ≤ 1 / |(z : ℚ)| ^ (2 ^ (h + 1) - 1) := by
  have hz0 : z ≠ 0 := by
    intro h0
    rw [h0] at hz
    norm_num at hz
  exact folded_bracket z hz0 h (foldLetter z) (foldLetter_size z hz) (foldLetter_prefix z h) m hm

/-! ### Square-shift x ↦ x² + s: laps G ↦ w · G(w² + s) -/

/-- square-shift's orbit, start w -/
def orb (s w : ℚ) : ℕ → ℚ
  | 0 => w
  | n + 1 => orb s w n ^ 2 + s

/-- orbit's product, first n points -/
def orbProd (s w : ℚ) : ℕ → ℚ
  | 0 => 1
  | n + 1 => orbProd s w n * orb s w n

/-- lap n's value
      orbit's first n points' product / point n -/
def lapVal (s w : ℚ) (n : ℕ) : ℚ := orbProd s w n / orb s w n

/-- Lap map G ↦ w · G(w² + s), values
      orbit, product: start w² + s = start w, one step later
      lap n + 1's value, point w = w · lap n's value, point w² + s -/
theorem lap_map (s w : ℚ) (n : ℕ) :
    orb s w (n + 1) = orb s (w ^ 2 + s) n ∧ orbProd s w (n + 1) = w * orbProd s (w ^ 2 + s) n ∧
      lapVal s w (n + 1) = w * lapVal s (w ^ 2 + s) n := by
  have h : ∀ k, orb s w (k + 1) = orb s (w ^ 2 + s) k ∧ orbProd s w (k + 1) = w * orbProd s (w ^ 2 + s) k := by
    intro k
    induction k with
    | zero => simp [orb, orbProd]
    | succ k ih =>
      obtain ⟨h1, h2⟩ := ih
      refine ⟨?_, ?_⟩
      · show orb s w (k + 1) ^ 2 + s = orb s (w ^ 2 + s) k ^ 2 + s
        rw [h1]
      · show orbProd s w (k + 1) * orb s w (k + 1) = w * (orbProd s (w ^ 2 + s) k * orb s (w ^ 2 + s) k)
        rw [h1, h2]
        ring
  obtain ⟨h1, h2⟩ := h n
  refine ⟨h1, h2, ?_⟩
  unfold lapVal
  rw [h1, h2, mul_div_assoc]

/-- Consecutive laps
      difference = −s · product / (point · next point) -/
theorem lap_step (s w : ℚ) (n : ℕ) (h0 : orb s w n ≠ 0) (h1 : orb s w (n + 1) ≠ 0) :
    lapVal s w (n + 1) - lapVal s w n = -s * orbProd s w n / (orb s w n * orb s w (n + 1)) := by
  have e : orb s w (n + 1) = orb s w n ^ 2 + s := rfl
  have e2 : orbProd s w (n + 1) = orbProd s w n * orb s w n := rfl
  unfold lapVal
  rw [e2, div_sub_div _ _ h1 h0, div_eq_div_iff (mul_ne_zero h1 h0) (mul_ne_zero h0 h1), e]
  ring

/-- Start |w| ≥ 2, |w| ≥ 2|s|: every point
      size ≥ 2; size ≥ 2|s|; |s| · |product| + |s| ≤ size; size² − |s| ≤ next size -/
theorem orb_size (s w : ℚ) (hw : 2 ≤ |w|) (hs : 2 * |s| ≤ |w|) (n : ℕ) :
    2 ≤ |orb s w n| ∧ 2 * |s| ≤ |orb s w n| ∧ |s| * |orbProd s w n| + |s| ≤ |orb s w n| ∧
      |orb s w n| ^ 2 - |s| ≤ |orb s w (n + 1)| := by
  have hnext : ∀ k, |orb s w k| ^ 2 - |s| ≤ |orb s w (k + 1)| := fun k => by
    show |orb s w k| ^ 2 - |s| ≤ |orb s w k ^ 2 + s|
    rw [sq_abs]
    linarith [le_abs_self (orb s w k ^ 2 + s), neg_abs_le s]
  have hσ : 0 ≤ |s| := abs_nonneg s
  induction n with
  | zero =>
    refine ⟨hw, hs, ?_, hnext 0⟩
    show |s| * |(1 : ℚ)| + |s| ≤ |w|
    rw [abs_one]
    linarith
  | succ n ih =>
    obtain ⟨h2, h2s, hp, hb⟩ := ih
    have hsq : 2 * |orb s w n| ≤ |orb s w n| ^ 2 := by nlinarith
    have hpe : |orbProd s w (n + 1)| = |orbProd s w n| * |orb s w n| := by
      show |orbProd s w n * orb s w n| = _
      rw [abs_mul]
    refine ⟨by linarith, by linarith, ?_, hnext (n + 1)⟩
    rw [hpe]
    nlinarith [mul_le_mul_of_nonneg_right (by linarith : |s| * |orbProd s w n| ≤ |orb s w n| - |s|)
      (by linarith : (0 : ℚ) ≤ |orb s w n|), mul_nonneg hσ (by linarith : (0 : ℚ) ≤ |orb s w n| - 2)]

/-- Same start
      n + 2 ≤ point n's size -/
theorem orb_ge (s w : ℚ) (hw : 2 ≤ |w|) (hs : 2 * |s| ≤ |w|) (n : ℕ) :
    (n : ℚ) + 2 ≤ |orb s w n| := by
  induction n with
  | zero =>
    show ((0 : ℕ) : ℚ) + 2 ≤ |w|
    push_cast
    linarith
  | succ n ih =>
    obtain ⟨h2, h2s, _, hb⟩ := orb_size s w hw hs n
    have hsq : 2 * |orb s w n| ≤ |orb s w n| ^ 2 := by nlinarith
    push_cast
    linarith

/-- Same start
      consecutive laps' distance ≤ 2/|w_(n+1)| − 2/|w_(n+2)| -/
theorem lap_tele (s w : ℚ) (hw : 2 ≤ |w|) (hs : 2 * |s| ≤ |w|) (n : ℕ) :
    |lapVal s w n - lapVal s w (n + 1)| ≤ 2 / |orb s w (n + 1)| - 2 / |orb s w (n + 2)| := by
  obtain ⟨a2, a2s, ap, ab⟩ := orb_size s w hw hs n
  obtain ⟨_, _, _, bc⟩ := orb_size s w hw hs (n + 1)
  have bc' : |orb s w (n + 1)| ^ 2 - |s| ≤ |orb s w (n + 2)| := bc
  have hσ : 0 ≤ |s| := abs_nonneg s
  have ha : 0 < |orb s w n| := by linarith
  have hsq : 2 * |orb s w n| ≤ |orb s w n| ^ 2 := by nlinarith
  have hb3 : 3 ≤ |orb s w (n + 1)| := by linarith
  have hb3s : 3 * |s| ≤ |orb s w (n + 1)| := by linarith
  have hb : 0 < |orb s w (n + 1)| := by linarith
  have hc : 2 * |orb s w (n + 1)| ≤ |orb s w (n + 2)| := by
    nlinarith [mul_nonneg hb.le (by linarith : (0 : ℚ) ≤ |orb s w (n + 1)| - 3)]
  have hcpos : 0 < |orb s w (n + 2)| := by linarith
  have hd : |lapVal s w n - lapVal s w (n + 1)| ≤ 1 / |orb s w (n + 1)| := by
    rw [abs_sub_comm, lap_step s w n (abs_pos.mp ha) (abs_pos.mp hb), abs_div, abs_mul, abs_mul, abs_neg,
      div_le_div_iff₀ (mul_pos ha hb) hb]
    nlinarith [mul_le_mul_of_nonneg_right (by linarith : |s| * |orbProd s w n| ≤ |orb s w n|) hb.le]
  have he : 1 / |orb s w (n + 1)| ≤ 2 / |orb s w (n + 1)| - 2 / |orb s w (n + 2)| := by
    rw [div_sub_div _ _ (ne_of_gt hb) (ne_of_gt hcpos), div_le_div_iff₀ hb (mul_pos hb hcpos)]
    nlinarith [mul_nonneg hb.le (by linarith : (0 : ℚ) ≤ |orb s w (n + 2)| - 2 * |orb s w (n + 1)|)]
  linarith

/-- Laps' bracket, same start, n ≤ m
      |lap m − lap n| ≤ 2/|w_(n+1)| -/
theorem lap_bracket (s w : ℚ) (hw : 2 ≤ |w|) (hs : 2 * |s| ≤ |w|) (n m : ℕ) (h : n ≤ m) :
    |lapVal s w m - lapVal s w n| ≤ 2 / |orb s w (n + 1)| := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  have ht : |lapVal s w n - lapVal s w (n + d)| ≤ 2 / |orb s w (n + 1)| - 2 / |orb s w (n + d + 1)| :=
    tele_bracket (lapVal s w) (fun j => |orb s w (j + 1)|) 2 0 (fun j _ => lap_tele s w hw hs j) n d (Nat.zero_le n)
  have hp : (0 : ℚ) ≤ 2 / |orb s w (n + d + 1)| := by positivity
  rw [abs_sub_comm]
  linarith

/-- Same start: laps Cauchy, ℚ
      every ε > 0, some N, laps m, k ≥ N: distance < ε -/
theorem lap_converges (s w : ℚ) (hw : 2 ≤ |w|) (hs : 2 * |s| ≤ |w|) (ε : ℚ) (hε : 0 < ε) :
    ∃ N : ℕ, ∀ m k : ℕ, N ≤ m → N ≤ k → |lapVal s w m - lapVal s w k| < ε :=
  tele_cauchy (lapVal s w) (fun j => |orb s w (j + 1)|) 2 0 (by norm_num) (fun j _ => lap_tele s w hw hs j)
    (fun j _ => by
      show (j : ℚ) + 1 ≤ |orb s w (j + 1)| + ((0 : ℕ) : ℚ)
      have h := orb_ge s w hw hs (j + 1)
      push_cast at h ⊢
      linarith) ε hε

/-- J-fraction, letters R, point x: denominators
      D_0 = 1, D_1 = x, D_(k+2) = x D_(k+1) − R_(k+1) D_k -/
def jden (R : ℕ → ℚ) (x : ℚ) : ℕ → ℚ := twoStep 1 x fun k p q => x * p - R (k + 1) * q

/-- numerators
      N_0 = 0, N_1 = 1, same step -/
def jnum (R : ℕ → ℚ) (x : ℚ) : ℕ → ℚ := twoStep 0 1 fun k p q => x * p - R (k + 1) * q

/-- J-fraction's letters, α = 0: (0, 1), (0, R_1), …, (0, R_(n−1)) -/
def jletters (R : ℕ → ℚ) (n : ℕ) : List (ℚ × ℚ) := (List.range n).map fun i => (0, if i = 0 then 1 else R i)

/-- Pairs' steps (`Pair.steps`), letters α = 0, β = 1, R_1, …, R_n, any pair v
      (v.2 N_(n+1) − v.1 N_n, v.2 D_(n+1) − v.1 D_n)
      word's letters: `Pair.regular`, `Pair.steps_are_word` -/
theorem jfrac_steps (R : ℕ → ℚ) (x : ℚ) (n : ℕ) (v : ℚ × ℚ) :
    Pair.steps x (jletters R (n + 1)) v =
      (v.2 * jnum R x (n + 1) - v.1 * jnum R x n, v.2 * jden R x (n + 1) - v.1 * jden R x n) := by
  induction n generalizing v with
  | zero =>
    show Pair.step x 0 1 v = (v.2 * 1 - v.1 * 0, v.2 * x - v.1 * 1)
    simp only [Pair.step, Pair.place, Pair.crease, Pair.shift, Prod.mk.injEq]
    constructor <;> ring
  | succ n ih =>
    have e : jletters R (n + 1 + 1) = jletters R (n + 1) ++ [((0 : ℚ), R (n + 1))] := by
      simp [jletters, List.range_succ]
    have j1 : jnum R x (n + 1 + 1) = x * jnum R x (n + 1) - R (n + 1) * jnum R x n := rfl
    have j2 : jden R x (n + 1 + 1) = x * jden R x (n + 1) - R (n + 1) * jden R x n := rfl
    have hs : Pair.steps x (jletters R (n + 1) ++ [((0 : ℚ), R (n + 1))]) v =
        Pair.steps x (jletters R (n + 1)) (Pair.step x 0 (R (n + 1)) v) := by
      unfold Pair.steps
      rw [List.foldr_append]
      rfl
    rw [e, hs, ih, j1, j2]
    simp only [Pair.step, Pair.place, Pair.crease, Pair.shift, Prod.mk.injEq]
    constructor <;> ring

/-- doubling law, square-shift x² + s, indices ≤ K
      R_1 = −s, R_(2k) R_(2k−1) = R_k, R_(2k) + R_(2k+1) = −s -/
def Doubling (s : ℚ) (R : ℕ → ℚ) (K : ℕ) : Prop :=
  R 1 = -s ∧ ∀ k, 2 * k + 3 ≤ K → R (2 * k + 2) * R (2 * k + 1) = R (k + 1) ∧ R (2 * k + 2) + R (2 * k + 3) = -s

/-- Doubling law: index halves, point x ↦ x² + s
      2k ≤ K + 1: D_(2k)(x) = D_k(x² + s); N_(2k)(x) = x N_k(x² + s)
      2k + 1 ≤ K: x D_(2k+1)(x) = D_(k+1)(x² + s) + R_(2k+1) D_k(x² + s); N_(2k+1)(x) = N_(k+1)(x² + s) + R_(2k+1) N_k(x² + s) -/
theorem jfrac_double (s : ℚ) (R : ℕ → ℚ) (K : ℕ) (hR : Doubling s R K) (x : ℚ) (k : ℕ) :
    (2 * k ≤ K + 1 → jden R x (2 * k) = jden R (x ^ 2 + s) k ∧ jnum R x (2 * k) = x * jnum R (x ^ 2 + s) k) ∧
      (2 * k + 1 ≤ K →
        x * jden R x (2 * k + 1) = jden R (x ^ 2 + s) (k + 1) + R (2 * k + 1) * jden R (x ^ 2 + s) k ∧
        jnum R x (2 * k + 1) = jnum R (x ^ 2 + s) (k + 1) + R (2 * k + 1) * jnum R (x ^ 2 + s) k) := by
  obtain ⟨h1, h23⟩ := hR
  induction k with
  | zero =>
    refine ⟨fun _ => ⟨rfl, ?_⟩, fun _ => ⟨?_, ?_⟩⟩
    · show (0 : ℚ) = x * 0
      ring
    · show x * x = (x ^ 2 + s) + R 1 * 1
      rw [h1]
      ring
    · show (1 : ℚ) = 1 + R 1 * 0
      ring
  | succ k ih =>
    obtain ⟨ihE, ihO⟩ := ih
    have e0 : jden R x (2 * k + 2) = x * jden R x (2 * k + 1) - R (2 * k + 1) * jden R x (2 * k) := rfl
    have e1 : jden R x (2 * k + 3) = x * jden R x (2 * k + 2) - R (2 * k + 2) * jden R x (2 * k + 1) := rfl
    have f0 : jnum R x (2 * k + 2) = x * jnum R x (2 * k + 1) - R (2 * k + 1) * jnum R x (2 * k) := rfl
    have f1 : jnum R x (2 * k + 3) = x * jnum R x (2 * k + 2) - R (2 * k + 2) * jnum R x (2 * k + 1) := rfl
    have g : jden R (x ^ 2 + s) (k + 2) =
        (x ^ 2 + s) * jden R (x ^ 2 + s) (k + 1) - R (k + 1) * jden R (x ^ 2 + s) k := rfl
    have gn : jnum R (x ^ 2 + s) (k + 2) =
        (x ^ 2 + s) * jnum R (x ^ 2 + s) (k + 1) - R (k + 1) * jnum R (x ^ 2 + s) k := rfl
    have hE : 2 * (k + 1) ≤ K + 1 →
        jden R x (2 * k + 2) = jden R (x ^ 2 + s) (k + 1) ∧ jnum R x (2 * k + 2) = x * jnum R (x ^ 2 + s) (k + 1) := by
      intro hk
      obtain ⟨d0, n0⟩ := ihE (by omega)
      obtain ⟨d1, n1⟩ := ihO (by omega)
      refine ⟨?_, ?_⟩
      · rw [e0, d1, d0]
        ring
      · rw [f0, n1, n0]
        ring
    refine ⟨hE, fun hk => ?_⟩
    obtain ⟨D0, N0⟩ := hE (by omega)
    obtain ⟨d1, n1⟩ := ihO (by omega)
    obtain ⟨h2k, h3k⟩ := h23 k (by omega)
    refine ⟨?_, ?_⟩
    · show x * jden R x (2 * k + 3) =
        jden R (x ^ 2 + s) (k + 2) + R (2 * k + 3) * jden R (x ^ 2 + s) (k + 1)
      rw [e1, D0, g]
      linear_combination (-R (2 * k + 2)) * d1 - jden R (x ^ 2 + s) k * h2k - jden R (x ^ 2 + s) (k + 1) * h3k
    · show jnum R x (2 * k + 3) = jnum R (x ^ 2 + s) (k + 2) + R (2 * k + 3) * jnum R (x ^ 2 + s) (k + 1)
      rw [f1, N0, n1, gn]
      linear_combination (-jnum R (x ^ 2 + s) k) * h2k - jnum R (x ^ 2 + s) (k + 1) * h3k

/-- Doubling law, 2^n ≤ K + 1: J-fraction's 2^n steps, start 0 = J̇(1/0)
      pair (orbit's product, orbit's point n): lap n's value
      denominator = orbit's point n; numerator = orbit's product -/
theorem jfrac_lap (s : ℚ) (R : ℕ → ℚ) (K : ℕ) (hR : Doubling s R K) (x : ℚ) (n : ℕ) (hn : 2 ^ n ≤ K + 1) :
    jden R x (2 ^ n) = orb s x n ∧ jnum R x (2 ^ n) = orbProd s x n ∧
      Pair.steps x (jletters R (2 ^ n)) (Pair.crease Pair.given) = (orbProd s x n, orb s x n) := by
  have h : ∀ (n : ℕ) (x : ℚ), 2 ^ n ≤ K + 1 → jden R x (2 ^ n) = orb s x n ∧ jnum R x (2 ^ n) = orbProd s x n := by
    intro n
    induction n with
    | zero => exact fun x _ => ⟨rfl, rfl⟩
    | succ n ih =>
      intro x hn
      have hp : 2 ^ (n + 1) = 2 * 2 ^ n := by ring
      obtain ⟨hd, hnn⟩ := (jfrac_double s R K hR x (2 ^ n)).1 (by omega)
      obtain ⟨i1, i2⟩ := ih (x ^ 2 + s) (by omega)
      obtain ⟨l1, l2, _⟩ := lap_map s x n
      rw [hp, hd, hnn, i1, i2, l1, l2]
      exact ⟨rfl, rfl⟩
  obtain ⟨h1, h2⟩ := h n x hn
  refine ⟨h1, h2, ?_⟩
  obtain ⟨m, hm⟩ : ∃ m, 2 ^ n = m + 1 := ⟨2 ^ n - 1, by
    have : 0 < 2 ^ n := by positivity
    omega⟩
  rw [hm] at h1 h2 ⊢
  rw [jfrac_steps, h1, h2]
  simp [Pair.crease, Pair.given]

/-- doubling law's letters, s = 1, indices 1–7
      −1, 1, −2, −1/2, −1/2, 4, −5 -/
def doublingSeven (k : ℕ) : ℚ := ([0, -1, 1, -2, -1 / 2, -1 / 2, 4, -5] : List ℚ).getD k 0

/-- s = 1: seven letters hold doubling law, indices ≤ 7 -/
theorem doubling_seven : Doubling 1 doublingSeven 7 := by
  refine ⟨by decide +kernel, fun k hk => ?_⟩
  have hk2 : k ≤ 2 := by omega
  interval_cases k <;> decide +kernel

/-- s = 1: law's seven letters ⇒ word's first eight letters (`Pair.regular`), point 1
      1, 1, −1, −1/2, −4, −1/2, 1/2, 2/5 -/
theorem doubling_seven_word :
    Pair.regular (1 : ℚ) 1 (jletters doublingSeven 8) = [1, 1, -1, -1 / 2, -4, -1 / 2, 1 / 2, 2 / 5] := by
  decide +kernel

/-! # Letter -/

/-! ## G. Words' geometry: reflection, translation; T^-1 added: GL(2, Z)'s generators (section U) -/

/-- crease reverses orientation -/
theorem J_det : J.det = -1 := by decide

/-- shift = translation: determinant 1, trace 2 -/
theorem T_det_tr : T.det = 1 ∧ T.tr = 2 := by decide

/-- T⁻¹
      shift undone -/
def Tinv : M2 := ⟨1, -1, 0, 1⟩

/-- S = T⁻¹ J T J T⁻¹: modular group's second generator, shift, inverse, crease word (`evG_sword`)
      S² = -I (`evG_negone`) -/
def S : M2 := ⟨0, -1, 1, 0⟩

/-- T^-1 T is identity -/
theorem Tinv_T : M2.mul Tinv T = M2.one := by decide

/-- J T J = T's transpose: crease exchanges lattice's two shifts -/
theorem JTJ : M2.mul (M2.mul J T) J = ⟨1, 0, 1, 1⟩ := by decide

/-! ## V. Fixed points, Peano's remaining axioms, one involutory quotient, orders, trace -/

/-- Shift fixes given
      T(1/0) = 1/0
      every power: `given_fixed_Tpow`
      word's trailing shifts read nothing -/
theorem given_fixed_T : M2.act T Pair.given = Pair.given := by decide

/-- Crease fixes 1
      J(1) = 1 -/
theorem one_fixed_J : M2.act J (1, 1) = (1, 1) := by decide

/-- numerals' identification [...; a] = [...; a - 1, 1] keeps pair: crease fixes 1 (`one_fixed_J`) -/
theorem trailing_pair (r : List ℤ) (a : ℤ) :
    M2.act (word (r ++ [a])) Pair.given = M2.act (word (r ++ [a - 1, 1])) Pair.given := by
  have h2 : M2.act (word [a - 1, 1]) Pair.given = (a, 1) := by simp [word, Q, M2.mul, M2.one, M2.act, Pair.given]
  simp only [word_append, M2.act_mul, numeral_pair, h2]

/-- Peano
      zero is no successor -/
theorem succ_ne_zero (n : ℕ) : M2.act T ((n : ℤ), 1) ≠ (0, 1) := by
  intro h
  have h1 := congrArg Prod.fst h
  simp only [M2.act, T] at h1
  omega

/-- Peano
      successor is injective (shift is invertible) -/
theorem succ_inj (m n : ℤ) (h : M2.act T (m, 1) = M2.act T (n, 1)) : m = n := by
  simpa [M2.act, T] using h

/-- Quotient's square
      Q(a)² = [[a² + 1, a], [a, 1]], trace a² + 2 -/
theorem quotient_square (a : ℤ) :
    M2.mul (Q a) (Q a) = ⟨a * a + 1, a, a, 1⟩ := by
  ext <;> simp [M2.mul, Q]

/-- quotient = involution (reflection) only a = 0
      every other quotient: orientation reversed, no reflection -/
theorem quotient_involution_iff (a : ℤ) :
    M2.mul (Q a) (Q a) = M2.one ↔ a = 0 := by
  rw [quotient_square]
  constructor
  · intro h
    have hb := congrArg M2.b h
    simpa [M2.one] using hb
  · rintro rfl
    decide

/-- naturals' multiplication = word's repetition: (T^m)^n (0) = m n -/
theorem mul_is_repeat (m n : ℕ) :
    M2.act (M2.pow (M2.pow T m) n) (0, 1) = (((m * n : ℕ) : ℤ), 1) := by
  rw [T_pow, shift_pow]
  simp [M2.act]

/-- place D_n = n-fold repetition, every natural numeral -/
theorem place_is_repetition (m n : ℕ) :
    M2.act (D n) ((m : ℤ), 1) = M2.act (M2.pow (M2.pow T m) n) (0, 1) := by
  rw [mul_is_repeat]
  simp [M2.act, D, mul_comm]

/-- det 1, trace 0
      x² = -I => x, x², x³ ≠ I (order exactly 4, `trace0_order4`) -/
theorem trace0_sq (x : M2) (h1 : x.det = 1) (h0 : x.tr = 0) :
    M2.pow x 2 = ⟨-1, 0, 0, -1⟩ := by
  show M2.mul (M2.mul M2.one x) x = _
  rw [M2.one_mul, M2.cayley_hamilton, h0, h1]
  ext <;> simp

/-- det 1, trace 0
      x^4 = I
      `trace0_sq` (x² = -I) => order exactly 4 -/
theorem trace0_order4 (x : M2) (h1 : x.det = 1) (h0 : x.tr = 0) :
    M2.pow x 4 = M2.one := by
  show M2.pow x (2 + 2) = M2.one
  rw [M2.pow_add, trace0_sq x h1 h0]
  decide

/-- det 1, trace -1
      x^3 = I, x ≠ I (`trace_neg1_ne_one`) => order exactly 3 -/
theorem trace_neg1_order3 (x : M2) (h1 : x.det = 1) (h0 : x.tr = -1) :
    M2.pow x 3 = M2.one := by
  have h2 : M2.mul x x = ⟨-x.a - 1, -x.b, -x.c, -x.d - 1⟩ := by
    rw [M2.cayley_hamilton, h0, h1]
    ext <;> simp
  simp only [M2.det] at h1
  simp only [M2.tr] at h0
  show M2.mul (M2.mul (M2.mul M2.one x) x) x = M2.one
  rw [M2.one_mul, h2]
  ext <;> simp only [M2.mul, M2.one]
  · linear_combination h1 - x.a * h0
  · linear_combination -x.b * h0
  · linear_combination -x.c * h0
  · linear_combination h1 - x.d * h0

/-- det 1, trace 1
      x^3 = -I => order exactly 6 (`trace1_order6`; x² ≠ I: `trace1_sq_ne_one`) -/
theorem trace1_cube (x : M2) (h1 : x.det = 1) (h0 : x.tr = 1) :
    M2.pow x 3 = ⟨-1, 0, 0, -1⟩ := by
  have h2 : M2.mul x x = ⟨x.a - 1, x.b, x.c, x.d - 1⟩ := by
    rw [M2.cayley_hamilton, h0, h1]
    ext <;> simp
  simp only [M2.det] at h1
  simp only [M2.tr] at h0
  show M2.mul (M2.mul (M2.mul M2.one x) x) x = _
  rw [M2.one_mul, h2]
  ext <;> simp only [M2.mul]
  · linear_combination -h1 + x.a * h0
  · linear_combination x.b * h0
  · linear_combination x.c * h0
  · linear_combination -h1 + x.d * h0

/-- det 1, trace 1
      x^6 = I
      `trace1_cube` (x^3 = -I) => order exactly 6 -/
theorem trace1_order6 (x : M2) (h1 : x.det = 1) (h0 : x.tr = 1) :
    M2.pow x 6 = M2.one := by
  show M2.pow x (3 + 3) = M2.one
  rw [M2.pow_add, trace1_cube x h1 h0]
  decide

/-- trace -1
      x ≠ I (I's trace = 2) -/
theorem trace_neg1_ne_one (x : M2) (h0 : x.tr = -1) : x ≠ M2.one := by
  rintro rfl
  simp [M2.tr, M2.one] at h0

/-- det 1, trace 1
      x² ≠ I (x² = I, x^3 = -I => x = -I, trace -2) -/
theorem trace1_sq_ne_one (x : M2) (h1 : x.det = 1) (h0 : x.tr = 1) :
    M2.pow x 2 ≠ M2.one := by
  intro h2
  have h3 := trace1_cube x h1 h0
  have hx : M2.pow x 3 = x := by
    show M2.mul (M2.pow x 2) x = x
    rw [h2, M2.one_mul]
  rw [hx] at h3
  rw [h3] at h0
  simp [M2.tr] at h0

/-- det -1, trace 0
      reflection, x² = I
      every other crease word: square hyperbolic (tr_sq) -/
theorem reflection_sq (x : M2) (h1 : x.det = -1) (h0 : x.tr = 0) :
    M2.mul x x = M2.one := by
  rw [M2.cayley_hamilton, h0, h1]
  ext <;> simp [M2.one]

/-! ## X. Two numbers, binomial: tensor's steps, matrix's binomial transform -/

/-- tensor z(x, y) = (a·xy + b·x + c·y + d) / (e·xy + f·x + g·y + h) -/
structure Tensor where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
  e : ℤ
  f : ℤ
  g : ℤ
  h : ℤ

namespace Tensor

/-- tensor, two pairs -/
def eval (t : Tensor) (x y : ℤ × ℤ) : ℤ × ℤ :=
  (t.a * x.1 * y.1 + t.b * x.1 * y.2 + t.c * x.2 * y.1 + t.d * x.2 * y.2,
   t.e * x.1 * y.1 + t.f * x.1 * y.2 + t.g * x.2 * y.1 + t.h * x.2 * y.2)

/-- tensor, x's quotient q consumed -/
def inX (t : Tensor) (q : ℤ) : Tensor :=
  ⟨q * t.a + t.c, q * t.b + t.d, t.a, t.b, q * t.e + t.g, q * t.f + t.h, t.e, t.f⟩

/-- tensor, y's quotient q consumed -/
def inY (t : Tensor) (q : ℤ) : Tensor :=
  ⟨q * t.a + t.b, t.a, q * t.c + t.d, t.c, q * t.e + t.f, t.e, q * t.g + t.h, t.g⟩

/-- tensor, quotient q emitted -/
def out (t : Tensor) (q : ℤ) : Tensor :=
  ⟨t.e, t.f, t.g, t.h, t.a - q * t.e, t.b - q * t.f, t.c - q * t.g, t.d - q * t.h⟩

end Tensor

/-- sum = tensor (0, 1, 1, 0, 0, 0, 0, 1) -/
theorem tensor_add (x y : ℤ × ℤ) :
    (⟨0, 1, 1, 0, 0, 0, 0, 1⟩ : Tensor).eval x y = (x.1 * y.2 + x.2 * y.1, x.2 * y.2) := by
  simp only [Tensor.eval, Prod.mk.injEq]
  constructor <;> ring

/-- product = tensor (1, 0, 0, 0, 0, 0, 0, 1) -/
theorem tensor_mul (x y : ℤ × ℤ) :
    (⟨1, 0, 0, 0, 0, 0, 0, 1⟩ : Tensor).eval x y = (x.1 * y.1, x.2 * y.2) := by
  simp only [Tensor.eval, Prod.mk.injEq]
  constructor <;> ring

/-- x's quotient consumed, value kept
      z(Q(q) x, y) = z'(x, y) -/
theorem tensor_in_x (t : Tensor) (q : ℤ) (x y : ℤ × ℤ) :
    t.eval (M2.act (Q q) x) y = (t.inX q).eval x y := by
  simp only [Tensor.eval, Tensor.inX, M2.act, Q, Prod.mk.injEq]
  constructor <;> ring

/-- y's quotient consumed, value kept
      z(x, Q(q) y) = z'(x, y) -/
theorem tensor_in_y (t : Tensor) (q : ℤ) (x y : ℤ × ℤ) :
    t.eval x (M2.act (Q q) y) = (t.inY q).eval x y := by
  simp only [Tensor.eval, Tensor.inY, M2.act, Q, Prod.mk.injEq]
  constructor <;> ring

/-- Quotient emitted, value kept
      z(x, y) = Q(q) z'(x, y) -/
theorem tensor_out (t : Tensor) (q : ℤ) (x y : ℤ × ℤ) :
    M2.act (Q q) ((t.out q).eval x y) = t.eval x y := by
  simp only [Tensor.eval, Tensor.out, M2.act, Q, Prod.mk.injEq]
  constructor <;> ring

/-- BINOMIAL, matrix
      moments A^k's binomial transform = (A + 1)'s moments, every entry, any commutative ring (rational J-fraction coefficients included) -/
theorem binomial_is_shift {R : Type*} [CommRing R] {m : ℕ} (A : Matrix (Fin m) (Fin m) R) (n : ℕ) (i j : Fin m) :
    ((A + 1) ^ n) i j = (Finset.range (n + 1)).sum fun k => (n.choose k : R) * (A ^ k) i j := by
  rw [(Commute.one_right A).add_pow n, Matrix.sum_apply]
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [one_pow, mul_one, ← nsmul_eq_mul', Matrix.smul_apply, nsmul_eq_mul]

/-- A + 1: every diagonal entry (alpha) + 1, no other entry (beta) moved, any commutative ring -/
theorem binomial_moves_alpha {R : Type*} [CommRing R] {m : ℕ} (A : Matrix (Fin m) (Fin m) R) (i j : Fin m) :
    (A + 1) i i = A i i + 1 ∧ (i ≠ j → (A + 1) i j = A i j) := by
  constructor
  · simp [Matrix.add_apply]
  · intro h
    simp [Matrix.add_apply, h]

/-! # Word -/

/-! ## M. Model faithful: every nonnegative unimodular matrix = exactly one reduced T, J word -/

/-- word's matrix, first letter outermost -/
def ev : List Letter → M2
  | [] => M2.one
  | Letter.t :: w => M2.mul T (ev w)
  | Letter.j :: w => M2.mul J (ev w)

/-- nonnegative entries -/
abbrev Nn (x : M2) : Prop := 0 ≤ x.a ∧ 0 ≤ x.b ∧ 0 ≤ x.c ∧ 0 ≤ x.d

/-- unimodular
      determinant ±1 -/
abbrev Uni (x : M2) : Prop := x.det = 1 ∨ x.det = -1

/-- shift t prefixed
      first row += second row -/
theorem ev_t (w : List Letter) :
    ev (Letter.t :: w) = ⟨(ev w).a + (ev w).c, (ev w).b + (ev w).d, (ev w).c, (ev w).d⟩ := by
  show M2.mul T (ev w) = _
  ext <;> simp [M2.mul, T]

/-- prefixing crease j swaps two rows -/
theorem ev_j (w : List Letter) :
    ev (Letter.j :: w) = ⟨(ev w).c, (ev w).d, (ev w).a, (ev w).b⟩ := by
  show M2.mul J (ev w) = _
  ext <;> simp [M2.mul, J]

/-- Every letter string
      pairs' action = integer matrices' action -/
theorem pair_letters_model (w : List Letter) (v : ℤ × ℤ) :
    Pair.letters w v = M2.act (ev w) v := by
  induction w with
  | nil => simp [Pair.letters, ev, M2.act, M2.one]
  | cons x w ih =>
    cases x with
    | t =>
      show Pair.shift 1 (Pair.letters w v) = M2.act (M2.mul T (ev w)) v
      rw [ih, M2.act_mul]
      generalize M2.act (ev w) v = u
      simp only [Pair.shift, M2.act, T, Prod.mk.injEq]
      constructor <;> ring
    | j =>
      show Pair.crease (Pair.letters w v) = M2.act (M2.mul J (ev w)) v
      rw [ih, M2.act_mul]
      generalize M2.act (ev w) v = u
      simp only [Pair.crease, M2.act, J, Prod.mk.injEq]
      constructor <;> ring

/-- every word's matrix has nonnegative entries -/
theorem ev_nn (w : List Letter) : Nn (ev w) := by
  induction w with
  | nil => exact ⟨by decide, by decide, by decide, by decide⟩
  | cons a w ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    cases a
    · rw [ev_t]
      exact ⟨by show 0 ≤ (ev w).a + (ev w).c; linarith, by show 0 ≤ (ev w).b + (ev w).d; linarith, h3, h4⟩
    · rw [ev_j]
      exact ⟨h3, h4, h1, h2⟩

/-- Word's matrix
      determinant ±1 -/
theorem ev_uni (w : List Letter) : Uni (ev w) := by
  induction w with
  | nil => left; decide
  | cons a w ih =>
    cases a
    · show (M2.mul T (ev w)).det = 1 ∨ (M2.mul T (ev w)).det = -1
      rw [M2.det_mul, T_det_tr.1, one_mul]
      exact ih
    · show (M2.mul J (ev w)).det = 1 ∨ (M2.mul J (ev w)).det = -1
      rw [M2.det_mul, J_det]
      rcases ih with h | h <;> rw [h] <;> decide

/-- Reduced word, crease first
      word ends | shift follows -/
theorem red_j_cases (v : List Letter) (h : Red (Letter.j :: v)) :
    v = [] ∨ ∃ u, v = Letter.t :: u := by
  cases h with
  | j_nil => exact Or.inl rfl
  | jt u _ => exact Or.inr ⟨u, rfl⟩

/-- shift peeled (first row -= second row): determinant kept -/
theorem det_peel_t (x : M2) :
    (⟨x.a - x.c, x.b - x.d, x.c, x.d⟩ : M2).det = x.det := by
  simp only [M2.det]; ring

/-- j t peeled
      determinant negated -/
theorem det_peel_jt (x : M2) :
    (⟨x.c - x.a, x.d - x.b, x.a, x.b⟩ : M2).det = -x.det := by
  simp only [M2.det]; ring

/-- nonnegative unimodular matrix ≠ I, J: one row dominates other => first letter forced -/
theorem rows_comparable (x : M2) (hn : Nn x) (hu : Uni x) (h1 : x ≠ M2.one) (hJ : x ≠ J) :
    (x.c ≤ x.a ∧ x.d ≤ x.b) ∨ (x.a ≤ x.c ∧ x.b ≤ x.d) := by
  obtain ⟨ha, hb, hc, hd⟩ := hn
  unfold Uni M2.det at hu
  rcases le_or_gt x.c x.a with hca | hca
  · rcases le_or_gt x.d x.b with hdb | hdb
    · exact Or.inl ⟨hca, hdb⟩
    rcases le_or_gt x.a x.c with hac | hac
    · exact Or.inr ⟨hac, le_of_lt hdb⟩
    exfalso
    have hp : (x.c + 1) * (x.b + 1) ≤ x.a * x.d := Int.mul_le_mul (by omega) (by omega) (by omega) (by omega)
    have hsum : x.b + x.c ≤ 0 := by rcases hu with h | h <;> nlinarith
    have hb0 : x.b = 0 := by omega
    have hc0 : x.c = 0 := by omega
    rw [hb0, hc0] at hu hp
    norm_num at hp
    have had : x.a * x.d = 1 := by rcases hu with h | h <;> linarith
    have ha1 : x.a = 1 := Int.eq_one_of_mul_eq_one_right ha had
    have hd1 : x.d = 1 := Int.eq_one_of_mul_eq_one_left hd had
    exact h1 (by ext <;> simp [M2.one, ha1, hb0, hc0, hd1])
  · rcases le_or_gt x.b x.d with hbd | hbd
    · exact Or.inr ⟨le_of_lt hca, hbd⟩
    exfalso
    have hp : (x.a + 1) * (x.d + 1) ≤ x.c * x.b := Int.mul_le_mul (by omega) (by omega) (by omega) (by omega)
    have hsum : x.a + x.d ≤ 0 := by rcases hu with h | h <;> nlinarith
    have ha0 : x.a = 0 := by omega
    have hd0 : x.d = 0 := by omega
    rw [ha0, hd0] at hu hp
    norm_num at hp hu
    have hbc : x.b * x.c = 1 := by rcases hu with h | h <;> nlinarith
    have hb1 : x.b = 1 := Int.eq_one_of_mul_eq_one_right hb hbc
    have hc1 : x.c = 1 := Int.eq_one_of_mul_eq_one_left hc hbc
    exact hJ (by ext <;> simp [J, ha0, hd0, hb1, hc1])

/-- existence
      Euclid, rows
      entry sum falls, every letter -/
theorem exists_word_aux (n : ℕ) :
    ∀ x : M2, Nn x → Uni x → x.a + x.b + x.c + x.d ≤ n → ∃ w, Red w ∧ ev w = x := by
  induction n with
  | zero =>
    intro x hn hu hs
    obtain ⟨ha, hb, hc, hd⟩ := hn
    exfalso
    have ha0 : x.a = 0 := by omega
    have hb0 : x.b = 0 := by omega
    have hc0 : x.c = 0 := by omega
    have hd0 : x.d = 0 := by omega
    unfold Uni M2.det at hu
    rw [ha0, hb0, hc0, hd0] at hu
    simp at hu
  | succ n ih =>
    intro x hn hu hs
    obtain ⟨ha, hb, hc, hd⟩ := hn
    by_cases h1 : x = M2.one
    · exact ⟨[], Red.nil, by rw [h1]; rfl⟩
    by_cases hJ : x = J
    · exact ⟨[Letter.j], Red.j_nil, by rw [hJ]; decide⟩
    rcases rows_comparable x ⟨ha, hb, hc, hd⟩ hu h1 hJ with ⟨h3, h4⟩ | ⟨h3, h4⟩
    · have hcd : 0 < x.c + x.d := by
        by_contra hz
        have hc0 : x.c = 0 := by omega
        have hd0 : x.d = 0 := by omega
        unfold Uni M2.det at hu
        rw [hc0, hd0] at hu
        simp at hu
      obtain ⟨w, hw, hev⟩ := ih ⟨x.a - x.c, x.b - x.d, x.c, x.d⟩
        ⟨by show 0 ≤ x.a - x.c; omega, by show 0 ≤ x.b - x.d; omega, hc, hd⟩
        (by unfold Uni; rw [det_peel_t]; exact hu)
        (by show x.a - x.c + (x.b - x.d) + x.c + x.d ≤ (n : ℤ); omega)
      refine ⟨Letter.t :: w, Red.t w hw, ?_⟩
      rw [ev_t, hev]
      ext <;> simp
    · have hab : 0 < x.a + x.b := by
        by_contra hz
        have ha0 : x.a = 0 := by omega
        have hb0 : x.b = 0 := by omega
        unfold Uni M2.det at hu
        rw [ha0, hb0] at hu
        simp at hu
      obtain ⟨w, hw, hev⟩ := ih ⟨x.c - x.a, x.d - x.b, x.a, x.b⟩
        ⟨by show 0 ≤ x.c - x.a; omega, by show 0 ≤ x.d - x.b; omega, ha, hb⟩
        (by unfold Uni; rw [det_peel_jt]; rcases hu with h | h <;> simp [h])
        (by show x.c - x.a + (x.d - x.b) + x.a + x.b ≤ (n : ℤ); omega)
      refine ⟨Letter.j :: Letter.t :: w, Red.jt w hw, ?_⟩
      rw [ev_j, ev_t, hev]
      ext <;> simp

/-- every nonnegative matrix, determinant ±1 = some reduced word's matrix -/
theorem exists_word (x : M2) (hn : Nn x) (hu : Uni x) : ∃ w, Red w ∧ ev w = x :=
  exists_word_aux (x.a + x.b + x.c + x.d).toNat x hn hu (Int.self_le_toNat _)

/-- T cancels, left -/
theorem T_cancel (x y : M2) (h : M2.mul T x = M2.mul T y) : x = y := by
  have h' := congrArg (M2.mul Tinv) h
  rwa [← M2.mul_assoc, ← M2.mul_assoc, Tinv_T, M2.one_mul, M2.one_mul] at h'

/-- J cancels, left -/
theorem J_cancel (x y : M2) (h : M2.mul J x = M2.mul J y) : x = y := by
  have h' := congrArg (M2.mul J) h
  rwa [← M2.mul_assoc, ← M2.mul_assoc, J_mul_J, M2.one_mul, M2.one_mul] at h'

/-- word, first letter shift
      matrix ≠ identity -/
theorem ev_t_ne_one (v : List Letter) (h : ev (Letter.t :: v) = M2.one) :
    False := by
  rw [ev_t] at h
  obtain ⟨_, h2, _, _⟩ := ev_nn v
  simp only [M2.one, M2.mk.injEq] at h
  omega

/-- word, first letters j t
      matrix ≠ identity -/
theorem ev_jt_ne_one (u : List Letter) (h : ev (Letter.j :: Letter.t :: u) = M2.one) :
    False := by
  rw [ev_j, ev_t] at h
  obtain ⟨h1, _, _, _⟩ := ev_nn u
  simp only [M2.one, M2.mk.injEq] at h
  omega

/-- word, first letter shift
      matrix ≠ J -/
theorem ev_t_ne_J (v : List Letter) (h : ev (Letter.t :: v) = J) : False := by
  rw [ev_t] at h
  obtain ⟨h1, _, _, _⟩ := ev_nn v
  simp only [J, M2.mk.injEq] at h
  omega

/-- single crease does not read identity -/
theorem ev_j_ne_one : ev [Letter.j] ≠ M2.one := by decide

/-- word t :: u, word j :: t :: v
      matrices differ (first row dominant; second row dominant) -/
theorem ev_t_ne_ev_jt (v u : List Letter) (h : ev (Letter.t :: v) = ev (Letter.j :: Letter.t :: u)) :
    False := by
  rw [ev_t, ev_j, ev_t] at h
  obtain ⟨hv1, hv2, hv3, hv4⟩ := ev_nn v
  obtain ⟨hu1, hu2, hu3, hu4⟩ := ev_nn u
  have hd := ev_uni v
  unfold Uni M2.det at hd
  simp only [M2.mk.injEq] at h
  obtain ⟨e1, e2, e3, e4⟩ := h
  have ha0 : (ev v).a = 0 := by omega
  have hb0 : (ev v).b = 0 := by omega
  rw [ha0, hb0] at hd
  simp at hd

/-- uniqueness
      two reduced words, one matrix => one word -/
theorem unique_word (w : List Letter) :
    ∀ w', Red w → Red w' → ev w = ev w' → w = w' := by
  induction w with
  | nil =>
    intro w' _ hr' h
    cases w' with
    | nil => rfl
    | cons b u =>
      cases b
      · exact (ev_t_ne_one u h.symm).elim
      · rcases red_j_cases u hr' with rfl | ⟨u', rfl⟩
        · exact absurd h.symm ev_j_ne_one
        · exact (ev_jt_ne_one u' h.symm).elim
  | cons a v ih =>
    intro w' hr hr' h
    cases w' with
    | nil =>
      cases a
      · exact (ev_t_ne_one v h).elim
      · rcases red_j_cases v hr with rfl | ⟨v', rfl⟩
        · exact absurd h ev_j_ne_one
        · exact (ev_jt_ne_one v' h).elim
    | cons b u =>
      cases a <;> cases b
      · simp only [ev] at h
        rw [ih u (red_tail _ _ hr) (red_tail _ _ hr') (T_cancel _ _ h)]
      · rcases red_j_cases u hr' with rfl | ⟨u', rfl⟩
        · exact (ev_t_ne_J v h).elim
        · exact (ev_t_ne_ev_jt v u' h).elim
      · rcases red_j_cases v hr with rfl | ⟨v', rfl⟩
        · exact (ev_t_ne_J u h.symm).elim
        · exact (ev_t_ne_ev_jt u v' h.symm).elim
      · simp only [ev] at h
        rw [ih u (red_tail _ _ hr) (red_tail _ _ hr') (J_cancel _ _ h)]

/-- Model faithful
      every nonnegative unimodular matrix = exactly one reduced word
      only relation J J = ε -/
theorem faithful (x : M2) (hn : Nn x) (hu : Uni x) :
    ∃! w, Red w ∧
    ev w = x := by
  obtain ⟨w, hw, he⟩ := exists_word x hn hu
  exact ⟨w, ⟨hw, he⟩, fun w' ⟨hw', he'⟩ => unique_word w' w hw' hw (he'.trans he.symm)⟩

/-! ## K. Trailing zero; Ś2, model; stabiliser; reduction -/

/-- Clause 4, trailing zero
      [..., a, b, 0] = [..., a]: Q(b) J (1/0) = Q(b)(0) = 1/0 -/
theorem trailing_zero_quotient (r : List ℤ) (a b : ℤ) :
    M2.act (word (r ++ [a, b, 0])) Pair.given = M2.act (word (r ++ [a])) Pair.given := by
  have h : M2.act (word [a, b, 0]) Pair.given = M2.act (word [a]) Pair.given := by
    simp [word, Q, M2.mul, M2.one, M2.act, Pair.given]
  simp only [word_append, M2.act_mul, h]

/-- k-quotient word
      determinant (-1)^k (each quotient = one crease) -/
theorem word_det (as : List ℤ) : (word as).det = (-1) ^ as.length := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    show (M2.mul (Q a) (word as)).det = (-1) ^ (as.length + 1)
    rw [M2.det_mul, quotient_det, ih, pow_succ]
    ring

/-- Ś2, model
      nonempty shift string ≠ empty word (empty string: T^0 = I) -/
theorem T_pow_ne_one (n : ℕ) (hn : 0 < n) : M2.pow T n ≠ M2.one := by
  rw [T_pow]
  intro h
  have hb : (n : ℤ) = 0 := congrArg M2.b h
  omega

/-- word(1/0) = word's first column -/
theorem act_given (x : M2) : M2.act x Pair.given = (x.a, x.c) := by
  simp [M2.act, Pair.given]

/-- Bhaskara's khahara, one way
      nonnegative unimodular x fixes given 1/0 => x = T^n, some n (converse: `given_fixed_Tpow`) -/
theorem stab_given (x : M2) (hn : Nn x) (hu : Uni x) (hfix : (M2.act x Pair.given).2 = 0) :
    ∃ n : ℕ, x = M2.pow T n := by
  obtain ⟨ha, hb, _, hd⟩ := hn
  have hc : x.c = 0 := by simpa [act_given] using hfix
  unfold Uni M2.det at hu
  rw [hc] at hu
  simp only [mul_zero, sub_zero] at hu
  have had : x.a * x.d = 1 := by
    rcases hu with h | h
    · exact h
    · exact absurd h (by nlinarith [mul_nonneg ha hd])
  have ha1 : x.a = 1 := Int.eq_one_of_mul_eq_one_right ha had
  have hd1 : x.d = 1 := Int.eq_one_of_mul_eq_one_left hd had
  refine ⟨x.b.toNat, ?_⟩
  rw [T_pow]
  ext
  · exact ha1
  · exact (Int.toNat_of_nonneg hb).symm
  · exact hc
  · exact hd1

/-- Bhaskara's khahara, other way
      every shift fixes given: T^n (1/0) = 1/0 -/
theorem given_fixed_Tpow (n : ℕ) :
    M2.act (M2.pow T n) Pair.given = Pair.given := by
  induction n with
  | zero => decide
  | succ n ih =>
    show M2.act (M2.mul (M2.pow T n) T) Pair.given = Pair.given
    rw [M2.act_mul, given_fixed_T, ih]

/-- crease = only self-undoing word: monoid, x x = I => x = I | x = J -/
theorem involution_iff (x : M2) (hn : Nn x) (hu : Uni x) :
    M2.mul x x = M2.one ↔ x = M2.one ∨ x = J := by
  constructor
  · intro h
    obtain ⟨ha, hb, hc, hd⟩ := hn
    rw [M2.cayley_hamilton] at h
    simp only [M2.one, M2.mk.injEq, M2.tr, M2.det] at h
    obtain ⟨h1, h2, h3, h4⟩ := h
    unfold Uni M2.det at hu
    rcases hu with hu | hu
    · left
      have hs : 0 < x.a + x.d := by nlinarith
      have had : x.a = x.d := by nlinarith
      have ha1 : x.a = 1 := by nlinarith
      have hd1 : x.d = 1 := by omega
      have hb0 : x.b = 0 := by nlinarith
      have hc0 : x.c = 0 := by nlinarith
      ext
      · exact ha1
      · exact hb0
      · exact hc0
      · exact hd1
    · right
      have ht : x.a + x.d = 0 := by nlinarith
      have ha0 : x.a = 0 := by omega
      have hd0 : x.d = 0 := by omega
      have hbc : x.b * x.c = 1 := by rw [ha0, hd0] at hu; linarith
      have hb1 : x.b = 1 := Int.eq_one_of_mul_eq_one_right hb hbc
      have hc1 : x.c = 1 := Int.eq_one_of_mul_eq_one_left hc hbc
      ext
      · exact ha0
      · exact hb1
      · exact hc1
      · exact hd0
  · rintro (rfl | rfl)
    · decide
    · exact J_mul_J

/-- one letter's matrix -/
def letter : Letter → M2
  | Letter.t => T
  | Letter.j => J

/-- ev (a :: w) is letter's matrix times ev w -/
theorem ev_cons (a : Letter) (w : List Letter) :
    ev (a :: w) = M2.mul (letter a) (ev w) := by
  cases a <;> rfl

/-- push(a, u), a :: u
      same matrix -/
theorem ev_push (a : Letter) (u : List Letter) :
    ev (push a u) = ev (a :: u) := by
  cases a with
  | t => rfl
  | j =>
    rcases u with _ | ⟨_ | _, u⟩
    · rfl
    · rfl
    · show ev u = M2.mul J (M2.mul J (ev u))
      rw [← M2.mul_assoc, J_mul_J, M2.one_mul]

/-- reduce w, w
      same matrix -/
theorem ev_reduce (w : List Letter) : ev (reduce w) = ev w := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    show ev (push a (reduce w)) = ev (a :: w)
    rw [ev_push, ev_cons, ev_cons, ih]

/-- Ś3, model's theorem
      two words, same matrix ⇔ equal, every J J deleted -/
theorem same_word_iff (w w' : List Letter) :
    ev w = ev w' ↔ reduce w = reduce w' := by
  constructor
  · intro h
    exact unique_word (reduce w) (reduce w') (red_reduce w) (red_reduce w') (by rw [ev_reduce, ev_reduce, h])
  · intro h
    rw [← ev_reduce w, ← ev_reduce w', h]

/-! ## L. Śūnya conjecture, exact form: two shifts R = T, L = J T J -/

/-- second shift, x ↦ x/(x + 1): J T J (theorem `JTJ`) -/
def L : M2 := ⟨1, 0, 1, 1⟩

/-- Crease exchanges shifts
      J T = L J (reverse J L = T J: `JL_TJ`) -/
theorem JT_LJ : M2.mul J T = M2.mul L J := by decide

/-- J L = T J: crease swaps two shifts -/
theorem JL_TJ : M2.mul J L = M2.mul T J := by decide

/-- two shifts, letters -/
inductive Side
  | r
  | l
  deriving DecidableEq, Repr

/-- two-shift word's matrix, first letter outermost -/
def evLR : List Side → M2
  | [] => M2.one
  | Side.r :: w => M2.mul T (evLR w)
  | Side.l :: w => M2.mul L (evLR w)

/-- R prefixed
      first row += second row -/
theorem evLR_r (w : List Side) :
    evLR (Side.r :: w) = ⟨(evLR w).a + (evLR w).c, (evLR w).b + (evLR w).d, (evLR w).c, (evLR w).d⟩ := by
  show M2.mul T (evLR w) = _
  ext <;> simp [M2.mul, T]

/-- L prefixed
      second row += first row -/
theorem evLR_l (w : List Side) :
    evLR (Side.l :: w) = ⟨(evLR w).a, (evLR w).b, (evLR w).a + (evLR w).c, (evLR w).b + (evLR w).d⟩ := by
  show M2.mul L (evLR w) = _
  ext <;> simp [M2.mul, L]

/-- every L/R word's matrix has nonnegative entries -/
theorem evLR_nn (w : List Side) : Nn (evLR w) := by
  induction w with
  | nil => exact ⟨by decide, by decide, by decide, by decide⟩
  | cons a w ih =>
    obtain ⟨h1, h2, h3, h4⟩ := ih
    cases a
    · rw [evLR_r]
      exact ⟨by show 0 ≤ (evLR w).a + (evLR w).c; linarith, by show 0 ≤ (evLR w).b + (evLR w).d; linarith, h3, h4⟩
    · rw [evLR_l]
      exact ⟨h1, h2, by show 0 ≤ (evLR w).a + (evLR w).c; linarith, by show 0 ≤ (evLR w).b + (evLR w).d; linarith⟩

/-- L/R word's matrix
      determinant 1 -/
theorem evLR_det (w : List Side) : (evLR w).det = 1 := by
  induction w with
  | nil => decide
  | cons a w ih =>
    cases a
    · show (M2.mul T (evLR w)).det = 1
      rw [M2.det_mul, ih]; decide
    · show (M2.mul L (evLR w)).det = 1
      rw [M2.det_mul, ih]; decide

/-- T/J word, two-shift reading
      shift = R (even creases read) | L (odd creases read)
      crease flips -/
def toLR : Bool → List Letter → List Side
  | _, [] => []
  | b, Letter.t :: w => (cond b Side.l Side.r) :: toLR b w
  | b, Letter.j :: w => toLR (!b) w

/-- word's crease count odd? -/
def creasesOdd : List Letter → Bool
  | [] => false
  | Letter.t :: w => creasesOdd w
  | Letter.j :: w => !creasesOdd w

/-- T/J word = L/R word · J (odd creases) | L/R word (even creases) -/
theorem ev_lr (w : List Letter) :
    ev w = M2.mul (evLR (toLR false w)) (cond (creasesOdd w) J M2.one) ∧
    M2.mul J (ev w) = M2.mul (evLR (toLR true w)) (cond (creasesOdd w) M2.one J) := by
  induction w with
  | nil => exact ⟨by simp [ev, evLR, toLR, creasesOdd, M2.mul_one], by simp [ev, evLR, toLR, creasesOdd, M2.mul_one, M2.one_mul]⟩
  | cons a w ih =>
    obtain ⟨h0, h1⟩ := ih
    cases a with
    | t =>
      constructor
      · show M2.mul T (ev w) = M2.mul (M2.mul T (evLR (toLR false w))) (cond (creasesOdd w) J M2.one)
        rw [M2.mul_assoc, ← h0]
      · show M2.mul J (M2.mul T (ev w)) = M2.mul (M2.mul L (evLR (toLR true w))) (cond (creasesOdd w) M2.one J)
        rw [← M2.mul_assoc, JT_LJ, M2.mul_assoc, h1, M2.mul_assoc]
    | j =>
      constructor
      · show M2.mul J (ev w) = M2.mul (evLR (toLR true w)) (cond (!creasesOdd w) J M2.one)
        rw [h1]
        cases creasesOdd w <;> rfl
      · show M2.mul J (M2.mul J (ev w)) = M2.mul (evLR (toLR false w)) (cond (!creasesOdd w) M2.one J)
        rw [← M2.mul_assoc, J_mul_J, M2.one_mul, h0]
        cases creasesOdd w <;> rfl

/-- crease, shift word = two-shift word
      odd creases: crease last -/
theorem ev_eq_lr (w : List Letter) :
    ev w = M2.mul (evLR (toLR false w)) (cond (creasesOdd w) J M2.one) :=
  (ev_lr w).1

/-- every nonnegative unimodular word = L/R word | L/R word · one crease -/
theorem two_shifts_and_crease (x : M2) (hn : Nn x) (hu : Uni x) :
    ∃ w : List Side, x = evLR w ∨ x = M2.mul (evLR w) J := by
  obtain ⟨w, _, hw⟩ := exists_word x hn hu
  refine ⟨toLR false w, ?_⟩
  rw [← hw, ev_eq_lr w]
  cases creasesOdd w
  · left; exact M2.mul_one _
  · right; rfl

/-- second shift undone -/
def Linv : M2 := ⟨1, 0, -1, 1⟩

/-- L^-1 L is identity -/
theorem Linv_L : M2.mul Linv L = M2.one := by decide

/-- L cancels, left -/
theorem L_cancel (x y : M2) (h : M2.mul L x = M2.mul L y) : x = y := by
  have h' := congrArg (M2.mul Linv) h
  rwa [← M2.mul_assoc, ← M2.mul_assoc, Linv_L, M2.one_mul, M2.one_mul] at h'

/-- L/R word, first letter R
      matrix ≠ identity -/
theorem evLR_r_ne_one (w : List Side) (h : evLR (Side.r :: w) = M2.one) :
    False := by
  rw [evLR_r] at h
  obtain ⟨_, hb, _, _⟩ := evLR_nn w
  simp only [M2.one, M2.mk.injEq] at h
  omega

/-- L/R word, first letter L
      matrix ≠ identity -/
theorem evLR_l_ne_one (w : List Side) (h : evLR (Side.l :: w) = M2.one) :
    False := by
  rw [evLR_l] at h
  obtain ⟨_, _, hc, _⟩ := evLR_nn w
  simp only [M2.one, M2.mk.injEq] at h
  omega

/-- word R :: u, word L :: v
      matrices differ (first row dominant; second row dominant)
      both rows dominant => equal rows, determinant 0 -/
theorem evLR_r_ne_l (v u : List Side) (h : evLR (Side.r :: v) = evLR (Side.l :: u)) :
    False := by
  rw [evLR_r, evLR_l] at h
  obtain ⟨hv1, hv2, hv3, hv4⟩ := evLR_nn v
  obtain ⟨hu1, hu2, hu3, hu4⟩ := evLR_nn u
  have hd := evLR_det v
  unfold M2.det at hd
  simp only [M2.mk.injEq] at h
  obtain ⟨e1, e2, e3, e4⟩ := h
  have ha0 : (evLR v).a = 0 := by omega
  have hb0 : (evLR v).b = 0 := by omega
  rw [ha0, hb0] at hd
  simp at hd

/-- matrix's L/R word
      unique
      two shifts generate free monoid (Stern-Brocot) -/
theorem unique_lr (w : List Side) : ∀ w', evLR w = evLR w' → w = w' := by
  induction w with
  | nil =>
    intro w' h
    cases w' with
    | nil => rfl
    | cons b u =>
      cases b
      · exact (evLR_r_ne_one u h.symm).elim
      · exact (evLR_l_ne_one u h.symm).elim
  | cons a v ih =>
    intro w' h
    cases w' with
    | nil =>
      cases a
      · exact (evLR_r_ne_one v h).elim
      · exact (evLR_l_ne_one v h).elim
    | cons b u =>
      cases a <;> cases b
      · simp only [evLR] at h
        rw [ih u (T_cancel _ _ h)]
      · exact (evLR_r_ne_l v u h).elim
      · exact (evLR_r_ne_l u v h.symm).elim
      · simp only [evLR] at h
        rw [ih u (L_cancel _ _ h)]

/-- every nonnegative matrix, determinant 1 = L/R word (T/J word's crease count even) -/
theorem exists_lr (x : M2) (hn : Nn x) (hd : x.det = 1) :
    ∃ w : List Side, evLR w = x := by
  obtain ⟨w, _, hw⟩ := exists_word x hn (Or.inl hd)
  have h := ev_eq_lr w
  rw [hw] at h
  cases hodd : creasesOdd w
  · rw [hodd] at h
    exact ⟨toLR false w, by rw [h]; exact (M2.mul_one _).symm⟩
  · exfalso
    rw [hodd] at h
    have hdet := congrArg M2.det h
    rw [M2.det_mul, evLR_det, hd] at hdet
    exact absurd hdet (by decide)

/-- L/R word's mirror
      R, L exchanged -/
def mirror : List Side → List Side
  | [] => []
  | Side.r :: w => Side.l :: mirror w
  | Side.l :: w => Side.r :: mirror w

/-- Crease exchanges two shifts, whole word
      J w = (mirror w) J -/
theorem J_mirror (w : List Side) :
    M2.mul J (evLR w) = M2.mul (evLR (mirror w)) J := by
  induction w with
  | nil => simp [evLR, mirror, M2.mul_one, M2.one_mul]
  | cons a w ih =>
    cases a
    · show M2.mul J (M2.mul T (evLR w)) = M2.mul (M2.mul L (evLR (mirror w))) J
      rw [← M2.mul_assoc, JT_LJ, M2.mul_assoc, ih, M2.mul_assoc]
    · show M2.mul J (M2.mul L (evLR w)) = M2.mul (M2.mul T (evLR (mirror w))) J
      rw [← M2.mul_assoc, JL_TJ, M2.mul_assoc, ih, M2.mul_assoc]

/-- quotients a_0, ..., a_n's T/J word
      T^a_0 J T^a_1 J ⋯ T^a_n J -/
def tj : List ℕ → List Letter
  | [] => []
  | a :: as => List.replicate a Letter.t ++ Letter.j :: tj as

/-- L/R word, run-lengths a_0, ..., a_n
      R^a_0 L^a_1 R^a_2 ⋯ (b true: L first) -/
def lr : Bool → List ℕ → List Side
  | _, [] => []
  | b, a :: as => List.replicate a (cond b Side.l Side.r) ++ lr (!b) as

/-- quotient count odd? -/
def oddLen : List ℕ → Bool
  | [] => false
  | _ :: as => !oddLen as

/-- run, k shifts -> run, k letters, L | R (flag) -/
theorem toLR_rep (b : Bool) (a : ℕ) (w : List Letter) :
    toLR b (List.replicate a Letter.t ++ w) = List.replicate a (cond b Side.l Side.r) ++ toLR b w := by
  induction a with
  | zero => rfl
  | succ a ih => simp only [List.replicate_succ, List.cons_append, toLR, ih]

/-- Shift run
      creases' parity unchanged -/
theorem creasesOdd_rep (a : ℕ) (w : List Letter) :
    creasesOdd (List.replicate a Letter.t ++ w) = creasesOdd w := by
  induction a with
  | zero => rfl
  | succ a ih => simp only [List.replicate_succ, List.cons_append, creasesOdd, ih]

/-- quotient list's T/J word = same list's L/R word `lr b` -/
theorem toLR_tj (b : Bool) (as : List ℕ) : toLR b (tj as) = lr b as := by
  induction as generalizing b with
  | nil => rfl
  | cons a as ih => simp only [tj, lr, toLR_rep, toLR, ih]

/-- quotient list's T/J word
      crease count odd ⇔ list length odd -/
theorem creasesOdd_tj (as : List ℕ) : creasesOdd (tj as) = oddLen as := by
  induction as with
  | nil => rfl
  | cons a as ih => simp only [tj, oddLen, creasesOdd_rep, creasesOdd, ih]

/-- reading (c)
      T/J word, quotients a_0, …, a_n = L/R word, same run-lengths
      n + 1 odd: crease last -/
theorem quotients_are_runs (as : List ℕ) :
    ev (tj as) = M2.mul (evLR (lr false as)) (cond (oddLen as) J M2.one) := by
  rw [ev_eq_lr, toLR_tj, creasesOdd_tj]

/-- run, k shifts, w next
      matrix T^k · w's matrix -/
theorem ev_rep (a : ℕ) (w : List Letter) :
    ev (List.replicate a Letter.t ++ w) = M2.mul (M2.pow T a) (ev w) := by
  induction a with
  | zero => simp [M2.pow, M2.one_mul]
  | succ a ih =>
    simp only [List.replicate_succ, List.cons_append, ev, ih]
    rw [← M2.mul_assoc, T_pow, T_pow]
    congr 1
    ext <;> simp [M2.mul, T]

/-- section P's quotient word = section M's letter word: Q a_0 ⋯ Q a_n = T^a_0 J ⋯ T^a_n J -/
theorem word_tj (as : List ℕ) :
    word (as.map (fun a : ℕ => (a : ℤ))) = ev (tj as) := by
  induction as with
  | nil => rfl
  | cons a as ih =>
    simp only [List.map_cons, word, tj, ev_rep, ev, ih]
    rw [← M2.mul_assoc, quotient_word]

/-- numerical word, natural quotients = letter string (T's runs, J̇), given 1/0: every commutative ring -/
theorem pair_word_letters {R : Type} [CommRing R] (qs : List ℕ) :
    Pair.word (qs.map fun n => (n : R)) = Pair.letters (tj qs) Pair.given := by
  induction qs with
  | nil => rfl
  | cons a as ih =>
    show Pair.shift (a : R) (Pair.crease (Pair.word (as.map fun n => (n : R)))) =
      Pair.letters (List.replicate a Letter.t ++ Letter.j :: tj as) Pair.given
    rw [ih, Pair.letters_append, Pair.shift_nat]
    rfl

/-- reading (a)
      no two-shift word sends given -> zero
      zero needs crease -/
theorem zero_needs_crease (w : List Side) :
    (M2.act (evLR w) Pair.given).1 ≠ 0 := by
  have hd := evLR_det w
  obtain ⟨_, hb, hc, _⟩ := evLR_nn w
  rw [act_given]
  intro ha
  have ha' : (evLR w).a = 0 := ha
  unfold M2.det at hd
  rw [ha'] at hd
  nlinarith [mul_nonneg hb hc]

/-- positive p, q, p + q ≤ n: some L/R word's first column ∝ (p, q) -/
theorem reach_aux (n : ℕ) : ∀ p q : ℤ, 0 < p → 0 < q → p + q ≤ n →
    ∃ w : List Side, (evLR w).a * q = (evLR w).c * p := by
  induction n with
  | zero =>
    intro p q hp hq hs
    exact absurd hs (by omega)
  | succ n ih =>
    intro p q hp hq hs
    rcases lt_trichotomy p q with hlt | heq | hgt
    · obtain ⟨w, hw⟩ := ih p (q - p) hp (by omega) (by omega)
      refine ⟨Side.l :: w, ?_⟩
      rw [evLR_l]
      show (evLR w).a * q = ((evLR w).a + (evLR w).c) * p
      linear_combination hw
    · subst heq
      exact ⟨[Side.l], by simp [evLR, L, M2.mul, M2.one]⟩
    · obtain ⟨w, hw⟩ := ih (p - q) q (by omega) hq (by omega)
      refine ⟨Side.r :: w, ?_⟩
      rw [evLR_r]
      show ((evLR w).a + (evLR w).c) * q = (evLR w).c * p
      linear_combination hw

/-- reading (b), Stern-Brocot's alphabet (L = J T J): two shifts, given: every positive rational
      first column (a, c) = fraction p/q -/
theorem reach (p q : ℤ) (hp : 0 < p) (hq : 0 < q) :
    ∃ w : List Side, (evLR w).a * q = (evLR w).c * p :=
  reach_aux (p + q).toNat p q hp hq (Int.self_le_toNat _)

/-! ## O. finite orders, complete: orders 1, 2, 3, 4, 6, no other -/

namespace M2

/-- matrix's negative -/
def negate (x : M2) : M2 := ⟨-x.a, -x.b, -x.c, -x.d⟩

/-- negating both factors leaves product unchanged -/
theorem negs_mul (x y : M2) : mul (negate x) (negate y) = mul x y := by
  simp only [mul, negate, M2.mk.injEq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- negating twice is identity -/
theorem negate_negate (x : M2) : negate (negate x) = x := by
  ext <;> simp [negate]

/-- negation keeps determinant -/
theorem det_negs (x : M2) : (negate x).det = x.det := by
  simp only [det, negate]; ring

/-- negation negates trace -/
theorem tr_negs (x : M2) : (negate x).tr = -x.tr := by
  simp only [tr, negate]; ring

/-- x^2 = x x -/
theorem pow_two_eq (x : M2) : pow x 2 = mul x x := by
  show mul (mul one x) x = mul x x
  rw [M2.one_mul]

/-- Even powers forget sign
      (-x)^(2m) = x^(2m) -/
theorem pow_negs_even (x : M2) (m : ℕ) :
    pow (negate x) (2 * m) = pow x (2 * m) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [Nat.mul_succ, M2.pow_add, M2.pow_add, ih, pow_two_eq, pow_two_eq, negs_mul]

/-- square's power = double power -/
theorem pow_square (x : M2) (m : ℕ) : pow (mul x x) m = pow x (2 * m) := by
  induction m with
  | zero => rfl
  | succ m ih =>
    show mul (pow (mul x x) m) (mul x x) = pow x (2 * (m + 1))
    rw [ih, Nat.mul_succ, M2.pow_add, pow_two_eq]

/-- trace's Chebyshev numbers
      p_0 = 0, p_1 = 1, p_(n+2) = t p_(n+1) - p_n -/
def cheb (t : ℤ) : ℕ → ℤ := twoStep 0 1 fun _ p q => t * p - q

/-- cheb t satisfies Chebyshev's recurrence U(n + 2) = t U(n + 1) - U(n) -/
theorem cheb_succ_succ (t : ℤ) (n : ℕ) :
    cheb t (n + 1 + 1) = t * cheb t (n + 1) - cheb t n := rfl

/-- determinant-1 matrix's powers
      M^(n+1) = p_(n+1) M - p_n I (Cayley-Hamilton iterated) -/
theorem pow_cheb (x : M2) (h1 : x.det = 1) (n : ℕ) :
    pow x (n + 1) = ⟨cheb x.tr (n + 1) * x.a - cheb x.tr n, cheb x.tr (n + 1) * x.b,
                     cheb x.tr (n + 1) * x.c, cheb x.tr (n + 1) * x.d - cheb x.tr n⟩ := by
  obtain ⟨a, b, c, d⟩ := x
  simp only [det] at h1
  simp only [tr]
  induction n with
  | zero => simp [pow, mul, one, cheb, twoStep]
  | succ n ih =>
    rw [pow, ih, cheb_succ_succ]
    simp only [mul, M2.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination (-(cheb (a + d) (n + 1))) * h1
    · ring
    · ring
    · linear_combination (-(cheb (a + d) (n + 1))) * h1

/-- t ≥ 3: cheb t nonnegative, strictly increasing -/
theorem cheb_pos (t : ℤ) (ht : 3 ≤ t) (n : ℕ) :
    0 ≤ cheb t n ∧
    cheb t n < cheb t (n + 1) := by
  induction n with
  | zero => simp [cheb, twoStep]
  | succ n ih =>
    rw [cheb_succ_succ]
    constructor
    · linarith [ih.1, ih.2]
    · nlinarith [ih.1, ih.2, mul_le_mul_of_nonneg_right ht (by linarith [ih.1, ih.2] : (0 : ℤ) ≤ cheb t (n + 1))]

/-- Trace 2
      Chebyshev numbers = naturals, p_n = n -/
theorem cheb_two_aux (n : ℕ) :
    cheb 2 n = (n : ℤ) ∧
    cheb 2 (n + 1) = (n : ℤ) + 1 := by
  induction n with
  | zero => exact ⟨by simp [cheb, twoStep], by simp [cheb, twoStep]⟩
  | succ n ih =>
    exact ⟨by rw [ih.2, Nat.cast_succ], by rw [cheb_succ_succ, ih.2, ih.1, Nat.cast_succ]; ring⟩

/-- trace ≥ 3, determinant 1: no power = identity (every integer matrix) -/
theorem hyperbolic_no_clock (x : M2) (h1 : x.det = 1) (ht : 3 ≤ x.tr) (n : ℕ) :
    pow x (n + 1) ≠ one := by
  intro h
  rw [pow_cheb x h1 n] at h
  obtain ⟨a, b, c, d⟩ := x
  simp only [det, tr] at h1 ht h
  simp only [one, M2.mk.injEq] at h
  obtain ⟨_, hb, hc, _⟩ := h
  have hp := cheb_pos (a + d) ht n
  have hp1 : 0 < cheb (a + d) (n + 1) := by linarith [hp.1, hp.2]
  have hb0 : b = 0 := by
    rcases mul_eq_zero.mp hb with h | h
    · linarith
    · exact h
  have hc0 : c = 0 := by
    rcases mul_eq_zero.mp hc with h | h
    · linarith
    · exact h
  subst hb0 hc0
  have had : a * d = 1 := by linarith
  by_cases ha : a ≤ 0 <;> by_cases hd : d ≤ 0
  · linarith
  · push Not at hd
    nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ -a) (by linarith : (0 : ℤ) ≤ d)]
  · push Not at ha
    nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ a) (by linarith : (0 : ℤ) ≤ -d)]
  · push Not at ha hd
    nlinarith [mul_nonneg (by omega : (0 : ℤ) ≤ a - 1) (by omega : (0 : ℤ) ≤ d - 1)]

/-- Trace 2, determinant 1
      some power = identity => matrix = identity -/
theorem parabolic_pos (x : M2) (h1 : x.det = 1) (ht : x.tr = 2) (n : ℕ) (h : pow x (n + 1) = one) :
    x = one := by
  rw [pow_cheb x h1 n] at h
  obtain ⟨a, b, c, d⟩ := x
  simp only [det, tr] at h1 ht h
  simp only [one, M2.mk.injEq] at h
  rw [ht, (cheb_two_aux (n + 1)).1, (cheb_two_aux n).1] at h
  obtain ⟨ha, hb, hc, hd⟩ := h
  push_cast at ha hb hc hd
  have hn : (0 : ℤ) < (n : ℤ) + 1 := by positivity
  have hb0 : b = 0 := by
    rcases mul_eq_zero.mp hb with h | h
    · linarith
    · exact h
  have hc0 : c = 0 := by
    rcases mul_eq_zero.mp hc with h | h
    · linarith
    · exact h
  have ha1 : a = 1 := by
    have e : ((n : ℤ) + 1) * (a - 1) = 0 := by linarith
    rcases mul_eq_zero.mp e with h | h
    · linarith
    · linarith
  have hd1 : d = 1 := by
    have e : ((n : ℤ) + 1) * (d - 1) = 0 := by linarith
    rcases mul_eq_zero.mp e with h | h
    · linarith
    · linarith
  ext <;> simp [one, ha1, hb0, hc0, hd1]

/-- trace -2, determinant 1
      some power = identity => matrix = -I -/
theorem parabolic_neg (x : M2) (h1 : x.det = 1) (ht : x.tr = -2) (n : ℕ) (h : pow x (n + 1) = one) :
    x = ⟨-1, 0, 0, -1⟩ := by
  have h2 : pow (negate x) (2 * n + 1 + 1) = one := by
    rw [show 2 * n + 1 + 1 = 2 * (n + 1) by ring, pow_negs_even, two_mul, M2.pow_add, h, M2.one_mul]
  have hx : negate x = one :=
    parabolic_pos (negate x) (by rw [det_negs, h1]) (by rw [tr_negs, ht]; norm_num) (2 * n + 1) h2
  have h3 := congrArg negate hx
  rw [negate_negate] at h3
  rw [h3]
  decide

/-- trace ≤ -3, determinant 1: no power = identity (negative's trace ≥ 3) -/
theorem hyperbolic_neg (x : M2) (h1 : x.det = 1) (ht : x.tr ≤ -3) (n : ℕ) :
    pow x (n + 1) ≠ one := by
  intro h
  have h2 : pow (negate x) (2 * n + 1 + 1) = one := by
    rw [show 2 * n + 1 + 1 = 2 * (n + 1) by ring, pow_negs_even, two_mul, M2.pow_add, h, M2.one_mul]
  exact hyperbolic_no_clock (negate x) (by rw [det_negs, h1]) (by rw [tr_negs]; linarith) (2 * n + 1) h2

/-- Crease word, nonzero trace
      square's determinant 1, trace ≥ 3 => no power = identity -/
theorem crease_no_clock (x : M2) (h1 : x.det = -1) (ht : x.tr ≠ 0) (n : ℕ) :
    pow x (n + 1) ≠ one := by
  intro h
  have hsq : pow (mul x x) (n + 1) = one := by
    rw [pow_square, two_mul, M2.pow_add, h, M2.one_mul]
  have hd : (mul x x).det = 1 := by rw [M2.det_mul, h1]; norm_num
  have h3 : 1 ≤ x.tr * x.tr := by
    rcases lt_or_gt_of_ne ht with hlt | hgt <;> nlinarith
  have htr : 3 ≤ (mul x x).tr := by
    rw [M2.tr_sq, h1]
    nlinarith [h3]
  exact hyperbolic_no_clock (mul x x) hd htr n hsq

end M2

/-- Crystallographic restriction, complete
      unimodular word, some power = identity => first | second | third | fourth | sixth power = identity
      finite orders 1, 2, 3, 4, 6, no other -/
theorem crystallographic (x : M2) (hu : Uni x) (n : ℕ) (h : M2.pow x (n + 1) = M2.one) :
    M2.pow x 1 = M2.one ∨ M2.pow x 2 = M2.one ∨ M2.pow x 3 = M2.one ∨ M2.pow x 4 = M2.one ∨ M2.pow x 6 = M2.one := by
  rcases hu with h1 | h1
  · have hcases : x.tr ≤ -3 ∨ x.tr = -2 ∨ x.tr = -1 ∨ x.tr = 0 ∨ x.tr = 1 ∨ x.tr = 2 ∨ 3 ≤ x.tr := by omega
    rcases hcases with ht | ht | ht | ht | ht | ht | ht
    · exact absurd h (M2.hyperbolic_neg x h1 ht n)
    · right; left
      rw [M2.parabolic_neg x h1 ht n h]
      decide
    · right; right; left
      exact trace_neg1_order3 x h1 ht
    · right; right; right; left
      exact trace0_order4 x h1 ht
    · right; right; right; right
      exact trace1_order6 x h1 ht
    · left
      rw [M2.parabolic_pos x h1 ht n h]
      decide
    · exact absurd h (M2.hyperbolic_no_clock x h1 ht n)
  · by_cases ht : x.tr = 0
    · right; left
      rw [M2.pow_two_eq]
      exact reflection_sq x h1 ht
    · exact absurd h (M2.crease_no_clock x h1 ht n)

/-- Orders 3, 4, 6 need T⁻¹
      nonnegative unimodular matrix, some power = identity ⇒ I | crease J -/
theorem monoid_orders (x : M2) (hn : Nn x) (hu : Uni x) (n : ℕ) (h : M2.pow x (n + 1) = M2.one) :
    x = M2.one ∨ x = J := by
  obtain ⟨ha, hb, hc, hd⟩ := hn
  rcases hu with h1 | h1
  · left
    have h1' : x.a * x.d - x.b * x.c = 1 := h1
    have hbc : 0 ≤ x.b * x.c := mul_nonneg hb hc
    have ha1 : 1 ≤ x.a := by
      rcases (show x.a = 0 ∨ 1 ≤ x.a by omega) with h0 | h0
      · rw [h0] at h1'
        nlinarith
      · exact h0
    have hd1 : 1 ≤ x.d := by
      rcases (show x.d = 0 ∨ 1 ≤ x.d by omega) with h0 | h0
      · rw [h0] at h1'
        nlinarith
      · exact h0
    have ht : 2 ≤ x.tr := by
      show 2 ≤ x.a + x.d
      omega
    rcases (show x.tr = 2 ∨ 3 ≤ x.tr by omega) with ht2 | ht3
    · exact M2.parabolic_pos x h1 ht2 n h
    · exact absurd h (M2.hyperbolic_no_clock x h1 ht3 n)
  · right
    by_cases ht : x.tr = 0
    · have hs : x.a + x.d = 0 := ht
      have ha0 : x.a = 0 := by omega
      have hd0 : x.d = 0 := by omega
      have h1' : x.a * x.d - x.b * x.c = -1 := h1
      rw [ha0, hd0] at h1'
      have hbc : x.b * x.c = 1 := by linarith
      have hb1 : x.b = 1 := Int.eq_one_of_mul_eq_one_right hb hbc
      have hc1 : x.c = 1 := Int.eq_one_of_mul_eq_one_left hc hbc
      ext <;> simp [J, ha0, hd0, hb1, hc1]
    · exact absurd h (M2.crease_no_clock x h1 ht n)

/-! ## U. Unimodular group: GL_2(Z) = <T, T^-1, J>, SL_2(Z) = <S, T> -/

/-- Group's three letters
      shift, inverse, crease -/
inductive Gen
  | t
  | u
  | j
  deriving DecidableEq, Repr

/-- group word's matrix, first letter outermost -/
def evG : List Gen → M2
  | [] => M2.one
  | Gen.t :: w => M2.mul T (evG w)
  | Gen.u :: w => M2.mul Tinv (evG w)
  | Gen.j :: w => M2.mul J (evG w)

/-- Generator words' concatenation
      matrix = matrices' product -/
theorem evG_append (v w : List Gen) :
    evG (v ++ w) = M2.mul (evG v) (evG w) := by
  induction v with
  | nil => simp [evG, M2.one_mul]
  | cons a v ih => cases a <;> simp [evG, ih, M2.mul_assoc]

/-- T^-1's n-th power is [[1, -n], [0, 1]] -/
theorem Tinv_pow (n : ℕ) :
    M2.pow Tinv n = ⟨1, -(n : ℤ), 0, 1⟩ := by simpa [Tinv] using shift_pow (-1) n

/-- run, n letters t, w next
      matrix T^n · w's matrix -/
theorem evG_rep_t (n : ℕ) (w : List Gen) :
    evG (List.replicate n Gen.t ++ w) = M2.mul (M2.pow T n) (evG w) := by
  induction n with
  | zero => simp [M2.pow, M2.one_mul]
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, evG, ih]
    rw [← M2.mul_assoc, T_pow, T_pow]
    congr 1
    ext <;> simp [M2.mul, T]

/-- run, n letters u, w next
      matrix (T^-1)^n · w's matrix -/
theorem evG_rep_u (n : ℕ) (w : List Gen) :
    evG (List.replicate n Gen.u ++ w) = M2.mul (M2.pow Tinv n) (evG w) := by
  induction n with
  | zero => simp [M2.pow, M2.one_mul]
  | succ n ih =>
    simp only [List.replicate_succ, List.cons_append, evG, ih]
    rw [← M2.mul_assoc, Tinv_pow, Tinv_pow]
    congr 1
    ext <;> simp [M2.mul, Tinv]
    ring

/-- Shift's integer power, word
      k shifts | -k inverse shifts -/
def tpow (k : ℤ) : List Gen := if 0 ≤ k then List.replicate k.toNat Gen.t else List.replicate (-k).toNat Gen.u

/-- word tpow k
      matrix [[1, k], [0, 1]], every integer k -/
theorem evG_tpow (k : ℤ) : evG (tpow k) = ⟨1, k, 0, 1⟩ := by
  unfold tpow
  split_ifs with hk
  · have h := evG_rep_t k.toNat []
    rw [List.append_nil] at h
    rw [h, T_pow, Int.toNat_of_nonneg hk]
    ext <;> simp [M2.mul, evG, M2.one]
  · have h := evG_rep_u (-k).toNat []
    rw [List.append_nil] at h
    rw [h, Tinv_pow, Int.toNat_of_nonneg (by omega)]
    ext <;> simp [M2.mul, evG, M2.one]

/-- S's word
      T^-1 J T J T^-1 -/
def sword : List Gen := [Gen.u, Gen.j, Gen.t, Gen.j, Gen.u]

/-- word sword reads S -/
theorem evG_sword : evG sword = S := by decide

/-- S S = -I, word -/
theorem evG_negone : evG (sword ++ sword) = ⟨-1, 0, 0, -1⟩ := by decide

/-! ### Euclid's canonical word, group: `nf`, `nf_eval`
      uniqueness: section Y's `gl2_normal_form` -/

/-- Unimodular matrix, 0 lower-left, word
      shift | J S = diag(1, -1), shift | -I, shift | -I, shift, J S -/
def nf0 (x : M2) : List Gen :=
  if x.a = 1 then (if x.d = 1 then tpow x.b else tpow (-x.b) ++ Gen.j :: sword)
  else (if x.d = -1 then sword ++ sword ++ tpow (-x.b) else sword ++ sword ++ tpow x.b ++ Gen.j :: sword)

/-- matrix, determinant ±1, c = 0: normal form nf0 reads matrix -/
theorem nf0_eval (x : M2) (hu : Uni x) (hc : x.c = 0) : evG (nf0 x) = x := by
  obtain ⟨a, b, c, d⟩ := x
  simp only at hc
  subst hc
  unfold Uni M2.det at hu
  simp only [mul_zero, sub_zero] at hu
  rcases hu with h | h
  · rcases Int.eq_one_or_neg_one_of_mul_eq_one h with ha | ha
    · subst ha
      have hd : d = 1 := by linarith
      subst hd
      show evG (tpow b) = _
      rw [evG_tpow]
    · subst ha
      have hd : d = -1 := by linarith
      subst hd
      show evG (sword ++ sword ++ tpow (-b)) = _
      rw [evG_append, evG_negone, evG_tpow]
      ext <;> simp [M2.mul]
  · rcases Int.eq_one_or_neg_one_of_mul_eq_neg_one h with ha | ha
    · subst ha
      have hd : d = -1 := by linarith
      subst hd
      show evG (tpow (-b) ++ Gen.j :: sword) = _
      rw [evG_append, evG_tpow]
      simp only [evG, evG_sword]
      ext <;> simp [M2.mul, S, J]
    · subst ha
      have hd : d = 1 := by linarith
      subst hd
      show evG (sword ++ sword ++ tpow b ++ Gen.j :: sword) = _
      rw [evG_append, evG_append, evG_negone, evG_tpow]
      simp only [evG, evG_sword]
      ext <;> simp [M2.mul, S, J]

/-- Euclid's canonical word
      shifts (first column's quotient), crease, rest (smaller column) -/
def nf (x : M2) : List Gen :=
  if _hc : x.c = 0 then nf0 x
  else tpow (x.a / x.c) ++ Gen.j :: nf ⟨x.c, x.d, x.a % x.c, x.b - x.a / x.c * x.d⟩
termination_by x.c.natAbs
decreasing_by
  show (x.a % x.c).natAbs < x.c.natAbs
  have h1 := Int.emod_nonneg x.a _hc
  have h2 := Int.emod_lt x.a _hc
  omega

/-- every matrix, determinant ±1, |c| ≤ n: normal form nf reads matrix -/
theorem nf_eval_aux (n : ℕ) :
    ∀ x : M2, Uni x → x.c.natAbs ≤ n → evG (nf x) = x := by
  induction n with
  | zero =>
    intro x hu hn
    have hc : x.c = 0 := by omega
    unfold nf
    split
    · exact nf0_eval x hu hc
    · rename_i h
      exact absurd hc h
  | succ n ih =>
    intro x hu hn
    by_cases hc : x.c = 0
    · unfold nf
      split
      · exact nf0_eval x hu hc
      · rename_i h
        exact absurd hc h
    · unfold nf
      split
      · rename_i h
        exact absurd h hc
      obtain ⟨q, r, hq, hr, hdiv, hr0, hrc⟩ :
          ∃ q r : ℤ, q = x.a / x.c ∧ r = x.a % x.c ∧ x.c * q + r = x.a ∧ 0 ≤ r ∧ r < (x.c.natAbs : ℤ) :=
        ⟨_, _, rfl, rfl, Int.mul_ediv_add_emod _ _, Int.emod_nonneg _ hc, Int.emod_lt _ hc⟩
      rw [← hq, ← hr]
      have hy : Uni (⟨x.c, x.d, r, x.b - q * x.d⟩ : M2) := by
        unfold Uni M2.det at hu
        unfold Uni M2.det
        rcases hu with h | h
        · right
          linear_combination (-1 : ℤ) * h - x.d * hdiv
        · left
          linear_combination (-1 : ℤ) * h - x.d * hdiv
      have hsz : (⟨x.c, x.d, r, x.b - q * x.d⟩ : M2).c.natAbs ≤ n := by
        show r.natAbs ≤ n
        have hn' : (x.c.natAbs : ℤ) ≤ n + 1 := by exact_mod_cast hn
        omega
      have hev := ih _ hy hsz
      rw [evG_append, evG_tpow]
      simp only [evG, hev]
      ext <;> simp [M2.mul, J]
      linarith [hdiv]

/-- every unimodular matrix = own canonical T, T^-1, J word's value (evG's right inverse, GL_2(Z)) -/
theorem nf_eval (x : M2) (hu : Uni x) : evG (nf x) = x :=
  nf_eval_aux x.c.natAbs x hu le_rfl

/-- every integer matrix, determinant ±1 = shift, inverse, crease word: Euclid's canonical word (`nf_eval`) -/
theorem gl2_word (x : M2) (hu : Uni x) :
    ∃ w : List Gen, evG w = x := ⟨nf x, nf_eval x hu⟩

/-- Modular group's letters
      S, shift, inverse -/
inductive SGen
  | s
  | t
  | u
  deriving DecidableEq, Repr

def evS : List SGen → M2
  | [] => M2.one
  | SGen.s :: w => M2.mul S (evS w)
  | SGen.t :: w => M2.mul T (evS w)
  | SGen.u :: w => M2.mul Tinv (evS w)

/-- every S, T, T^-1 word
      determinant 1 -/
theorem evS_det (w : List SGen) : (evS w).det = 1 := by
  induction w with
  | nil => decide
  | cons a w ih => cases a <;> simp only [evS, M2.det_mul, ih] <;> decide

/-- crease, shift exchanged
      J T = (T S T) J (T^-1: `JTinv_word`) -/
theorem JT_TST : M2.mul J T = M2.mul (M2.mul T (M2.mul S T)) J := by decide

/-- J T^-1 = T^-1 S S S T^-1 J -/
theorem JTinv_word :
    M2.mul J Tinv = M2.mul (M2.mul Tinv (M2.mul S (M2.mul S (M2.mul S Tinv)))) J := by decide

/-- Group word, S/shift reading
      odd creases read: shift -> T S T -/
def toS : Bool → List Gen → List SGen
  | _, [] => []
  | false, Gen.t :: w => SGen.t :: toS false w
  | true, Gen.t :: w => SGen.t :: SGen.s :: SGen.t :: toS true w
  | false, Gen.u :: w => SGen.u :: toS false w
  | true, Gen.u :: w => SGen.u :: SGen.s :: SGen.s :: SGen.s :: SGen.u :: toS true w
  | b, Gen.j :: w => toS (!b) w

/-- group word's crease count odd? -/
def oddJ : List Gen → Bool
  | [] => false
  | Gen.t :: w => oddJ w
  | Gen.u :: w => oddJ w
  | Gen.j :: w => !oddJ w

/-- t, u, j word = S/T word · J (odd j count) | S/T word (even j count) -/
theorem evG_evS (w : List Gen) :
    evG w = M2.mul (evS (toS false w)) (cond (oddJ w) J M2.one) ∧
    M2.mul J (evG w) = M2.mul (evS (toS true w)) (cond (oddJ w) M2.one J) := by
  induction w with
  | nil => exact ⟨by simp [evG, evS, toS, oddJ, M2.mul_one], by simp [evG, evS, toS, oddJ, M2.mul_one, M2.one_mul]⟩
  | cons a w ih =>
    obtain ⟨h0, h1⟩ := ih
    cases a with
    | t =>
      constructor
      · show M2.mul T (evG w) = M2.mul (M2.mul T (evS (toS false w))) (cond (oddJ w) J M2.one)
        rw [M2.mul_assoc, ← h0]
      · show M2.mul J (M2.mul T (evG w)) =
            M2.mul (M2.mul T (M2.mul S (M2.mul T (evS (toS true w))))) (cond (oddJ w) M2.one J)
        rw [← M2.mul_assoc, JT_TST]
        simp only [M2.mul_assoc]
        rw [h1]
    | u =>
      constructor
      · show M2.mul Tinv (evG w) = M2.mul (M2.mul Tinv (evS (toS false w))) (cond (oddJ w) J M2.one)
        rw [M2.mul_assoc, ← h0]
      · show M2.mul J (M2.mul Tinv (evG w)) =
            M2.mul (M2.mul Tinv (M2.mul S (M2.mul S (M2.mul S (M2.mul Tinv (evS (toS true w))))))) (cond (oddJ w) M2.one J)
        rw [← M2.mul_assoc, JTinv_word]
        simp only [M2.mul_assoc]
        rw [h1]
    | j =>
      constructor
      · show M2.mul J (evG w) = M2.mul (evS (toS true w)) (cond (!oddJ w) J M2.one)
        rw [h1]
        cases oddJ w <;> rfl
      · show M2.mul J (M2.mul J (evG w)) = M2.mul (evS (toS false w)) (cond (!oddJ w) M2.one J)
        rw [← M2.mul_assoc, J_mul_J, M2.one_mul, h0]
        cases oddJ w <;> rfl

/-- SL(2, Z) = <S, T>: every integer matrix, determinant 1 = S, T, T^-1 word -/
theorem sl2_generated (x : M2) (hd : x.det = 1) :
    ∃ w : List SGen, evS w = x := by
  obtain ⟨w, hw⟩ := gl2_word x (Or.inl hd)
  have h := (evG_evS w).1
  rw [hw] at h
  cases hodd : oddJ w
  · rw [hodd] at h
    exact ⟨toS false w, by rw [h]; exact (M2.mul_one _).symm⟩
  · exfalso
    rw [hodd] at h
    have hdet := congrArg M2.det h
    rw [M2.det_mul, evS_det, hd] at hdet
    exact absurd hdet (by decide)

/-! ## W. Letters' naturals, model; exact fixed points; each nonnegative rational once -/

/-- model
      each letters' natural = natural / 1 (T^n J reads n, `nat_from_given`) -/
theorem natWord_reads (w : List Letter) (h : NatWord w) :
    ∃ n : ℕ, M2.act (ev w) Pair.given = ((n : ℤ), 1) := by
  induction h with
  | zero => exact ⟨0, by simp [ev, M2.mul, M2.one, J, M2.act, Pair.given]⟩
  | succ w _ ih =>
    obtain ⟨n, hn⟩ := ih
    refine ⟨n + 1, ?_⟩
    show M2.act (M2.mul T (ev w)) Pair.given = _
    rw [M2.act_mul, hn]
    simp [M2.act, T]

/-- Crease's fixed points, line, exactly
      p/q, p = q | p = -q
      every pair ≠ (0, 0): 1, -1, no other -/
theorem J_fixed_iff (p q : ℤ) :
    (M2.act J (p, q)).1 * q = (M2.act J (p, q)).2 * p ↔ p = q ∨ p = -q := by
  show (0 * p + 1 * q) * q = (1 * p + 0 * q) * p ↔ _
  constructor
  · intro h
    have h' : (p - q) * (p + q) = 0 := by linear_combination (-1 : ℤ) * h
    rcases mul_eq_zero.mp h' with h1 | h1
    · left; linarith
    · right; linarith
  · rintro (rfl | rfl) <;> ring

/-- Shift's fixed point, line, exactly
      q = 0
      every pair ≠ (0, 0): given 1/0, no other -/
theorem T_fixed_iff (p q : ℤ) :
    (M2.act T (p, q)).1 * q = (M2.act T (p, q)).2 * p ↔ q = 0 := by
  show (1 * p + 1 * q) * q = (0 * p + 1 * q) * p ↔ q = 0
  constructor
  · intro h
    have h' : q * q = 0 := by linear_combination h
    exact mul_self_eq_zero.mp h'
  · rintro rfl
    ring

/-- ℕ-quotient word's pair
      word(1/0) = `Pair.word`, naturals -/
def pair (w : List ℕ) : ℕ × ℕ := Pair.word w

/-- pair, one quotient prefixed
      (ap + q, p) -/
theorem pair_cons (a : ℕ) (r : List ℕ) :
    pair (a :: r) = (a * (pair r).1 + (pair r).2, (pair r).1) := by
  simp only [pair, Pair.word, Pair.shift, Pair.crease, Prod.mk.injEq, and_true]
  ring

/-- pair = model's word(1/0) -/
theorem pair_word (w : List ℕ) :
    M2.act (word (w.map fun a : ℕ => (a : ℤ))) Pair.given = (((pair w).1 : ℤ), ((pair w).2 : ℤ)) := by
  induction w with
  | nil => simp [word, M2.act, M2.one, Pair.given, pair, Pair.word]
  | cons a r ih =>
    simp only [List.map_cons, word, M2.act_mul, ih, pair_cons]
    simp [M2.act, Q]

/-- pair
      lowest terms (Euclid, word reversed) -/
theorem pair_coprime (w : List ℕ) : Nat.Coprime (pair w).1 (pair w).2 := by
  induction w with
  | nil => simp [pair, Pair.word, Pair.given]
  | cons a r ih =>
    simp only [pair_cons]
    rw [Nat.coprime_mul_right_add_left]
    exact ih.symm

/-- Normal form's tail
      every quotient ≥ 1, last ≥ 2 -/
inductive TailNF : List ℕ → Prop
  | last (a : ℕ) : 2 ≤ a → TailNF [a]
  | cons (a b : ℕ) (r : List ℕ) : 1 ≤ a → TailNF (b :: r) → TailNF (a :: b :: r)

/-- Euclid's normal form [a_0; a_1, ..., a_n]
      one quotient | quotient :: tail -/
def IsNF (w : List ℕ) : Prop := (∃ a, w = [a]) ∨ ∃ a r, w = a :: r ∧ TailNF r

/-- Tail's pair
      value > 1, denominator > 0 -/
theorem tail_pair (r : List ℕ) (h : TailNF r) :
    (pair r).2 < (pair r).1 ∧
    1 ≤ (pair r).2 := by
  induction h with
  | last a ha =>
    have e : pair [a] = (a, 1) := by simp [pair, Pair.word, Pair.shift, Pair.crease, Pair.given]
    rw [e]
    exact ⟨ha, le_rfl⟩
  | cons a b r ha _ ih =>
    obtain ⟨h1, h2⟩ := ih
    simp only [pair_cons a (b :: r)]
    have hle : (pair (b :: r)).1 ≤ a * (pair (b :: r)).1 := Nat.le_mul_of_pos_left _ ha
    omega

/-- Euclid's step forced
      quotient, remainder < divisor: unique -/
theorem euclid_unique (a a' d m m' : ℕ) (hm : m < d) (hm' : m' < d) (h : a * d + m = a' * d + m') :
    a = a' ∧ m = m' := by
  have key : a = a' := by
    rcases Nat.lt_trichotomy a a' with hlt | heq | hgt
    · exfalso
      have : (a + 1) * d ≤ a' * d := Nat.mul_le_mul_right d hlt
      nlinarith
    · exact heq
    · exfalso
      have : (a' + 1) * d ≤ a * d := Nat.mul_le_mul_right d hgt
      nlinarith
  subst key
  exact ⟨rfl, Nat.add_left_cancel h⟩

/-- single quotient [a], quotient :: tail
      pairs differ -/
theorem tail_ne_single (a a' : ℕ) (r : List ℕ) (ht : TailNF r) (h : pair [a] = pair (a' :: r)) :
    False := by
  have h2 := tail_pair _ ht
  have e2 : (pair [a]).2 = (pair (a' :: r)).2 := congrArg Prod.snd h
  have e3 : (pair [a]).2 = 1 := by simp [pair, Pair.word, Pair.shift, Pair.crease, Pair.given]
  have e4 : (pair (a' :: r)).2 = (pair r).1 := by rw [pair_cons]
  omega

/-- two tails, one pair => one tail -/
theorem tail_inj (r : List ℕ) (hr : TailNF r) :
    ∀ r', TailNF r' → pair r = pair r' → r = r' := by
  induction hr with
  | last a _ =>
    intro r' hr' h
    cases hr' with
    | last a' _ =>
      have h1 : a = a' := by simpa [pair, Pair.word, Pair.shift, Pair.crease, Pair.given] using h
      rw [h1]
    | cons a' b s _ ht => exact (tail_ne_single a a' _ ht h).elim
  | cons a b r _ ht ih =>
    intro r' hr' h
    cases hr' with
    | last a' _ => exact (tail_ne_single a' a _ ht h.symm).elim
    | cons a' b' s _ ht' =>
      rw [pair_cons a (b :: r), pair_cons a' (b' :: s)] at h
      have hd : (pair (b :: r)).1 = (pair (b' :: s)).1 := congrArg Prod.snd h
      have hn : a * (pair (b :: r)).1 + (pair (b :: r)).2 = a' * (pair (b' :: s)).1 + (pair (b' :: s)).2 :=
        congrArg Prod.fst h
      have h1 := tail_pair _ ht
      have h2 := tail_pair _ ht'
      rw [← hd] at hn h2
      obtain ⟨e1, e2⟩ := euclid_unique a a' _ _ _ h1.1 h2.1 hn
      rw [e1, ih _ ht' (Prod.ext hd e2)]

/-- two normal forms, one pair => one word -/
theorem nf_pair_inj (w w' : List ℕ) (h : IsNF w) (h' : IsNF w') (e : pair w = pair w') :
    w = w' := by
  rcases h with ⟨a, rfl⟩ | ⟨a, r, rfl, ht⟩ <;> rcases h' with ⟨a', rfl⟩ | ⟨a', r', rfl, ht'⟩
  · have h1 : a = a' := by simpa [pair, Pair.word, Pair.shift, Pair.crease, Pair.given] using e
    rw [h1]
  · exact (tail_ne_single a a' _ ht' e).elim
  · exact (tail_ne_single a' a _ ht e.symm).elim
  · rw [pair_cons a r, pair_cons a' r'] at e
    have hd : (pair r).1 = (pair r').1 := congrArg Prod.snd e
    have hn : a * (pair r).1 + (pair r).2 = a' * (pair r').1 + (pair r').2 := congrArg Prod.fst e
    have h1 := tail_pair _ ht
    have h2 := tail_pair _ ht'
    rw [← hd] at hn h2
    obtain ⟨e1, e2⟩ := euclid_unique a a' _ _ _ h1.1 h2.1 hn
    rw [e1, tail_inj r ht r' ht' (Prod.ext hd e2)]

/-- p, q coprime => q, p mod q coprime -/
theorem coprime_mod (p q : ℕ) (hc : Nat.Coprime p q) :
    Nat.Coprime q (p % q) := by
  unfold Nat.Coprime
  rw [Nat.gcd_comm, ← Nat.gcd_rec]
  exact hc.symm

/-- Euclid builds tail
      pair > 1, lowest terms -/
theorem tail_exists (n : ℕ) :
    ∀ p q : ℕ, q ≤ n → 1 ≤ q → q < p → Nat.Coprime p q → ∃ r, TailNF r ∧ pair r = (p, q) := by
  induction n with
  | zero =>
    intro p q h0 h1
    omega
  | succ n ih =>
    intro p q hn h1 hlt hc
    by_cases hz : p % q = 0
    · have hq1 : q = 1 := hc.symm.eq_one_of_dvd (Nat.dvd_of_mod_eq_zero hz)
      subst hq1
      exact ⟨[p], TailNF.last p (by omega), by simp [pair, Pair.word, Pair.shift, Pair.crease, Pair.given]⟩
    · have hm := Nat.mod_lt p h1
      have hm1 : 1 ≤ p % q := Nat.pos_of_ne_zero hz
      have ha : 1 ≤ p / q := Nat.div_pos (le_of_lt hlt) h1
      obtain ⟨r, hr, e⟩ := ih q (p % q) (by omega) hm1 hm (coprime_mod p q hc)
      rcases r with _ | ⟨b, s⟩
      · cases hr
      · refine ⟨p / q :: b :: s, TailNF.cons _ _ _ ha hr, ?_⟩
        rw [pair_cons, e]
        show (p / q * q + p % q, q) = (p, q)
        rw [Nat.div_add_mod']

/-- every nonnegative rational p/q, lowest terms
      some Euclid's-normal-form word -/
theorem normal_form_exists (p q : ℕ) (hq : 0 < q) (hc : Nat.Coprime p q) :
    ∃ w, IsNF w ∧
    pair w = (p, q) := by
  by_cases hz : p % q = 0
  · have hq1 : q = 1 := hc.symm.eq_one_of_dvd (Nat.dvd_of_mod_eq_zero hz)
    subst hq1
    exact ⟨[p], Or.inl ⟨p, rfl⟩, by simp [pair, Pair.word, Pair.shift, Pair.crease, Pair.given]⟩
  · have hm := Nat.mod_lt p hq
    have hm1 : 1 ≤ p % q := Nat.pos_of_ne_zero hz
    obtain ⟨r, hr, e⟩ := tail_exists q q (p % q) (le_of_lt hm) hm1 hm (coprime_mod p q hc)
    refine ⟨p / q :: r, Or.inr ⟨_, _, rfl, hr⟩, ?_⟩
    rw [pair_cons, e]
    show (p / q * q + p % q, q) = (p, q)
    rw [Nat.div_add_mod']

/-- Each nonnegative rational exactly once
      p/q, lowest terms = one Euclid's-normal-form word -/
theorem rational_once (p q : ℕ) (hq : 0 < q) (hc : Nat.Coprime p q) :
    ∃! w, IsNF w ∧
    pair w = (p, q) := by
  obtain ⟨w, hw, e⟩ := normal_form_exists p q hq hc
  exact ⟨w, ⟨hw, e⟩, fun w' h' => nf_pair_inj w' w h'.1 hw (h'.2.trans e.symm)⟩

/-! ## Y. Unimodular group's presentation: shift, crease, three relations -/

/-- group word's value, any group, chosen shift, crease -/
def evGrp {G : Type*} [Group G] (t j : G) : List Gen → G
  | [] => 1
  | Gen.t :: w => t * evGrp t j w
  | Gen.u :: w => t⁻¹ * evGrp t j w
  | Gen.j :: w => j * evGrp t j w

/-- Any group
      word map, concatenation -> product -/
theorem evGrp_append {G : Type*} [Group G] (t j : G) (v w : List Gen) :
    evGrp t j (v ++ w) = evGrp t j v * evGrp t j w := by
  induction v with
  | nil => simp [evGrp]
  | cons a v ih => cases a <;> simp [evGrp, ih, mul_assoc]

/-- S, any group (`evG_sword`'s reading): T⁻¹ J T J T⁻¹ -/
def sG {G : Type*} [Group G] (t j : G) : G := t⁻¹ * (j * t * j) * t⁻¹

/-- two-shift word, any group
      R = t, L = j t j -/
def pvG {G : Type*} [Group G] (t j : G) : List Side → G
  | [] => 1
  | Side.r :: w => t * pvG t j w
  | Side.l :: w => j * t * j * pvG t j w

/-- Three relations
      j² = 1
      t, y = j t⁻¹ j braid
      S^4 = 1 -/
structure Rels {G : Type*} [Group G] (t j : G) : Prop where
  sq : j * j = 1
  braid : t * (j * t⁻¹ * j) * t = j * t⁻¹ * j * t * (j * t⁻¹ * j)
  four : (t⁻¹ * (j * t * j) * t⁻¹) ^ 4 = 1

/-- Reduction's state
      S^k · two-shift word · S^i · crease^e -/
abbrev St := ℕ × List Side × ℕ × ℕ

/-- state's value, group -/
def stG {G : Type*} [Group G] (t j : G) : St → G
  | (k, P, i, e) => sG t j ^ k * (pvG t j P * (sG t j ^ i * j ^ e))

/-- shift's reading, odd S power -/
def stepT (k i e : ℕ) : List Side → St
  | Side.r :: P => (k - 1, Side.l :: P, i, e)
  | Side.l :: P => (k, P, i, e)
  | [] => (k - 1, [Side.r], i + 1, e)

/-- inverse shift's reading, even S power -/
def stepU (k e : ℕ) : List Side → ℕ → St
  | Side.r :: P, i => (k, P, i, e)
  | Side.l :: P, i => (k + 1, Side.r :: P, i, e)
  | [], i + 1 => (k + 1, [Side.l], i, e)
  | [], 0 => (k + 1, [Side.l], 3, e)

/-- state, one letter read -/
def stepG : Gen → St → St
  | Gen.t, (k, P, i, e) => if k % 2 = 0 then (k, Side.r :: P, i, e) else stepT k i e P
  | Gen.u, (k, P, i, e) => if k % 2 = 0 then stepU k e P i else (k, Side.l :: P, i, e)
  | Gen.j, (k, P, i, e) => (3 * k, mirror P, 3 * i, e + 1)

/-- word's state, last letter read first -/
def stateOf : List Gen → St
  | [] => (0, [], 0, 0)
  | a :: w => stepG a (stateOf w)

/-- Three relations
      j t j t^-1 (j t j) = group's S -/
theorem rels_L_S {G : Type*} [Group G] {t j : G} (h : Rels t j) :
    j * t * j * t⁻¹ * (j * t * j) = sG t j := by
  have hj : j⁻¹ = j := inv_eq_of_mul_eq_one_left h.sq
  have hb := congrArg (·⁻¹) h.braid
  simp only [mul_inv_rev, inv_inv, hj] at hb
  simp only [sG]
  rw [show t⁻¹ * (j * t * j) * t⁻¹ = t⁻¹ * (j * (t * j) * t⁻¹) by group, hb]
  group

/-- S², shift commute -/
theorem rels_central {G : Type*} [Group G] {t j : G} (h : Rels t j) :
    Commute (sG t j * sG t j) t := by
  have key : t * sG t j * t * sG t j * t = sG t j := by
    calc t * sG t j * t * sG t j * t = j * t * j * t⁻¹ * (j * t * j) := by simp only [sG]; group
      _ = sG t j := rels_L_S h
  show sG t j * sG t j * t = t * (sG t j * sG t j)
  generalize sG t j = s at key
  calc s * s * t = (t * s * t * s * t) * s * t := by rw [key]
    _ = t * s * (t * s * t * s * t) := by group
    _ = t * (s * s) := by rw [key, mul_assoc]

/-- relations
      every even S power, t commute -/
theorem rels_even {G : Type*} [Group G] {t j : G} (h : Rels t j) (q : ℕ) :
    Commute (sG t j ^ (2 * q)) t := by
  rw [pow_mul, sq]; exact (rels_central h).pow_left q

/-- relations
      t S j t j X = S X, every X -/
theorem rels_tsl {G : Type*} [Group G] {t j : G} (h : Rels t j) (X : G) :
    t * (sG t j * (j * (t * (j * X)))) = sG t j * X := by
  calc t * (sG t j * (j * (t * (j * X)))) = j * t * j * t⁻¹ * (j * t * j) * X := by simp only [sG]; group
    _ = sG t j * X := by rw [rels_L_S h]

/-- j S = S^3 j -/
theorem rels_j_S {G : Type*} [Group G] {t j : G} (h : Rels t j) :
    j * sG t j = sG t j ^ 3 * j := by
  have hj : j⁻¹ = j := inv_eq_of_mul_eq_one_left h.sq
  have h4 : sG t j ^ 4 = 1 := h.four
  have h3 : sG t j ^ 3 = (sG t j)⁻¹ := eq_inv_of_mul_eq_one_left (by rw [← pow_succ]; exact h4)
  have hb : (sG t j)⁻¹ = j * sG t j * j := by
    simp only [sG, mul_inv_rev, inv_inv, hj]
    calc t * (j * (t⁻¹ * j) * t) = t * (j * t⁻¹ * j) * t := by group
      _ = j * t⁻¹ * j * t * (j * t⁻¹ * j) := h.braid
      _ = _ := by group
  rw [h3, hb, mul_assoc, mul_assoc, h.sq, mul_one]

/-- relations
      j, L/R word exchanged, mirror: j (P X) = (mirror P) (j X) -/
theorem rels_j_pv {G : Type*} [Group G] {t j : G} (h : Rels t j) (P : List Side) (X : G) :
    j * (pvG t j P * X) = pvG t j (mirror P) * (j * X) := by
  have hjj : ∀ Y : G, j * (j * Y) = Y := fun Y => by rw [← mul_assoc, h.sq, one_mul]
  induction P with
  | nil => simp [pvG, mirror]
  | cons a P ih =>
    cases a
    · simp only [pvG, mirror, mul_assoc]
      rw [← ih, hjj]
    · simp only [pvG, mirror, mul_assoc]
      rw [hjj, ih]

/-- relations
      step t: state's value -> t · value -/
theorem stG_t {G : Type*} [Group G] {t j : G} (h : Rels t j) (s : St) :
    stG t j (stepG Gen.t s) = t * stG t j s := by
  obtain ⟨k, P, i, e⟩ := s
  obtain ⟨q, rfl | rfl⟩ := Nat.even_or_odd' k
  · have hk : 2 * q % 2 = 0 := by omega
    simp only [stepG, hk, ↓reduceIte, stG, pvG, mul_assoc]
    exact (rels_even h q).left_comm _
  · have hk : (2 * q + 1) % 2 ≠ 0 := by omega
    have hc := (rels_even h q).left_comm
    have hp : sG t j ^ (2 * q + 1) = sG t j ^ (2 * q) * sG t j := pow_succ _ _
    simp only [stepG, hk, ↓reduceIte]
    cases P with
    | nil =>
      simp only [stepT, stG, pvG, Nat.add_sub_cancel, mul_one, one_mul, hp, pow_succ' (sG t j) i, mul_assoc]
      rw [← hc]
    | cons a P =>
      cases a
      · simp only [stepT, stG, pvG, Nat.add_sub_cancel, hp, mul_assoc]
        rw [← hc]
        congr 1
        generalize pvG t j P * (sG t j ^ i * j ^ e) = X
        simp only [sG]; group
      · simp only [stepT, stG, pvG, hp, mul_assoc]
        rw [← hc, rels_tsl h]

/-- relations
      step u: state's value -> t^-1 · value -/
theorem stG_u {G : Type*} [Group G] {t j : G} (h : Rels t j) (s : St) :
    stG t j (stepG Gen.u s) = t⁻¹ * stG t j s := by
  obtain ⟨k, P, i, e⟩ := s
  have hus : ∀ X : G, t⁻¹ * (sG t j * X) = sG t j * (j * (t * (j * X))) := fun X => by
    rw [← rels_tsl h X, inv_mul_cancel_left]
  obtain ⟨q, rfl | rfl⟩ := Nat.even_or_odd' k
  · have hk : 2 * q % 2 = 0 := by omega
    have hc := (rels_even h q).inv_right.left_comm
    have hp : sG t j ^ (2 * q + 1) = sG t j ^ (2 * q) * sG t j := pow_succ _ _
    simp only [stepG, hk, ↓reduceIte]
    cases P with
    | nil =>
      cases i with
      | zero =>
        have h4 : ∀ Y : G, sG t j * (sG t j ^ 3 * Y) = Y := fun Y => by
          rw [← mul_assoc, ← pow_succ', show sG t j ^ (3 + 1) = 1 from h.four, one_mul]
        simp only [stepU, stG, pvG, pow_zero, mul_one, one_mul, hp, mul_assoc]
        rw [← hc, ← hus, h4]
      | succ i =>
        simp only [stepU, stG, pvG, one_mul, mul_one, hp, pow_succ' (sG t j) i, mul_assoc]
        rw [← hc, hus]
    | cons a P =>
      cases a
      · simp only [stepU, stG, pvG, mul_assoc]
        rw [← hc, inv_mul_cancel_left]
      · simp only [stepU, stG, pvG, hp, mul_assoc]
        rw [← hc]
        congr 1
        generalize pvG t j P * (sG t j ^ i * j ^ e) = X
        simp only [sG]; group
  · have hk : (2 * q + 1) % 2 ≠ 0 := by omega
    have hc := (rels_even h q).inv_right.left_comm
    have hp : sG t j ^ (2 * q + 1) = sG t j ^ (2 * q) * sG t j := pow_succ _ _
    simp only [stepG, hk, ↓reduceIte, stG, pvG, hp, mul_assoc]
    rw [← hc, hus]

/-- relations
      step j: state's value -> j · value -/
theorem stG_j {G : Type*} [Group G] {t j : G} (h : Rels t j) (s : St) :
    stG t j (stepG Gen.j s) = j * stG t j s := by
  obtain ⟨k, P, i, e⟩ := s
  have hS : ∀ (n : ℕ) (X : G), j * (sG t j ^ n * X) = sG t j ^ (3 * n) * (j * X) := fun n X => by
    have hs : SemiconjBy j (sG t j) (sG t j ^ 3) := rels_j_S h
    rw [pow_mul, ← mul_assoc, (hs.pow_right n).eq, mul_assoc]
  simp only [stepG, stG]
  rw [hS, rels_j_pv h, hS, pow_succ']

/-- word's value = reached state's value -/
theorem evGrp_state {G : Type*} [Group G] {t j : G} (h : Rels t j) (w : List Gen) :
    evGrp t j w = stG t j (stateOf w) := by
  induction w with
  | nil => simp [evGrp, stateOf, stG, pvG]
  | cons a w ih =>
    cases a
    · simp only [evGrp, stateOf, stG_t h, ih]
    · simp only [evGrp, stateOf, stG_u h, ih]
    · simp only [evGrp, stateOf, stG_j h, ih]

/-- Unimodular group, sheet
      integer matrices, determinant ±1 -/
def GL2Z : Type := {x : M2 // Uni x}

instance : Mul GL2Z :=
  ⟨fun x y => ⟨M2.mul x.1 y.1, by
    rcases x.2 with h | h <;> rcases y.2 with h' | h' <;> simp [Uni, M2.det_mul, h, h']⟩⟩

instance : One GL2Z := ⟨⟨M2.one, Or.inl (by decide)⟩⟩

instance : Inv GL2Z :=
  ⟨fun x => ⟨⟨x.1.det * x.1.d, -x.1.det * x.1.b, -x.1.det * x.1.c, x.1.det * x.1.a⟩, by
    rcases x with ⟨⟨a, b, c, d⟩, hu⟩
    simp only [Uni, M2.det] at hu ⊢
    rcases hu with h | h
    · left; rw [h]; linear_combination h
    · right; rw [h]; linear_combination h⟩⟩

instance : Group GL2Z := Group.ofLeftAxioms
  (fun x y z => Subtype.ext (M2.mul_assoc x.1 y.1 z.1))
  (fun x => Subtype.ext (M2.one_mul x.1))
  (fun x => Subtype.ext (by
    have hd : x.1.det * (x.1.a * x.1.d - x.1.b * x.1.c) = 1 := by
      show x.1.det * x.1.det = 1
      rcases x.2 with h | h <;> rw [h] <;> norm_num
    show M2.mul ⟨x.1.det * x.1.d, -x.1.det * x.1.b, -x.1.det * x.1.c, x.1.det * x.1.a⟩ x.1 = M2.one
    simp only [M2.mul, M2.one, M2.mk.injEq]
    refine ⟨?_, ?_, ?_, ?_⟩
    · linear_combination hd
    · ring
    · ring
    · linear_combination hd))

/-- shift, crease
      sheet group's elements -/
def Tg : GL2Z := ⟨T, Or.inl (by decide)⟩
def Jg : GL2Z := ⟨J, Or.inr (by decide)⟩

/-- sheet
      three relations hold -/
theorem rels_model :
    Rels Tg Jg := ⟨Subtype.ext (by decide), Subtype.ext (by decide), Subtype.ext (by decide)⟩

/-- sheet
      generator word's group element = word's matrix -/
theorem evGrp_val (w : List Gen) : (evGrp Tg Jg w).1 = evG w := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    cases a
    · show M2.mul T (evGrp Tg Jg w).1 = M2.mul T (evG w)
      rw [ih]
    · show M2.mul (Tg⁻¹).1 (evGrp Tg Jg w).1 = M2.mul Tinv (evG w)
      rw [ih, show (Tg⁻¹).1 = Tinv by decide]
    · show M2.mul J (evGrp Tg Jg w).1 = M2.mul J (evG w)
      rw [ih]

/-- sheet
      L/R word's group element = word's matrix -/
theorem pvG_val (P : List Side) : (pvG Tg Jg P).1 = evLR P := by
  induction P with
  | nil => rfl
  | cons a P ih =>
    cases a
    · show M2.mul T (pvG Tg Jg P).1 = M2.mul T (evLR P)
      rw [ih]
    · show M2.mul (Jg * Tg * Jg).1 (pvG Tg Jg P).1 = M2.mul L (evLR P)
      rw [ih, show (Jg * Tg * Jg).1 = L by decide]

/-- determinant
      homomorphism, sheet group -/
def detG : GL2Z →* ℤ where
  toFun x := x.1.det
  map_one' := by decide
  map_mul' x y := M2.det_mul x.1 y.1

/-- Identity's word
      state S^k S^i, 4 ∣ k + i, no shift left, even crease count -/
theorem state_kernel (w : List Gen) (hw : evG w = M2.one) :
    (stateOf w).2.1 = [] ∧ ((stateOf w).1 + (stateOf w).2.2.1) % 4 = 0 ∧ Even (stateOf w).2.2.2 := by
  have hm : stG Tg Jg (stateOf w) = 1 := by
    rw [← evGrp_state rels_model]; exact Subtype.ext ((evGrp_val w).trans hw)
  generalize stateOf w = s at hm ⊢
  obtain ⟨k, P, i, e⟩ := s
  show P = [] ∧ (k + i) % 4 = 0 ∧ Even e
  simp only [stG] at hm
  have hP : detG (pvG Tg Jg P) = 1 := by
    show (pvG Tg Jg P).1.det = 1
    rw [pvG_val, evLR_det]
  have hd := congrArg detG hm
  simp only [map_mul, map_pow, hP, show detG (sG Tg Jg) = 1 by decide, show detG Jg = -1 by decide, one_pow, one_mul,
    map_one] at hd
  have he : Even e := (neg_one_pow_eq_one_iff_even (by decide)).mp hd
  obtain ⟨c, hc⟩ := he
  have hj : Jg ^ e = 1 := by
    rw [hc, ← two_mul, pow_mul, sq, rels_model.sq, one_pow]
  rw [hj, mul_one] at hm
  have hp : pvG Tg Jg P = (sG Tg Jg ^ ((i + k) % 4))⁻¹ := by
    rw [← pow_eq_pow_mod (i + k) (show sG Tg Jg ^ 4 = 1 from rels_model.four), pow_add, mul_inv_rev]
    exact eq_mul_inv_of_mul_eq (eq_inv_of_mul_eq_one_right hm)
  have hlt : (i + k) % 4 < 4 := Nat.mod_lt _ (by norm_num)
  have hnn := evLR_nn P
  rw [← pvG_val, hp] at hnn
  generalize hr : (i + k) % 4 = r at hp hnn hlt
  interval_cases r
  · have hP1 : evLR P = evLR [] := by
      rw [← pvG_val, hp]; rfl
    exact ⟨unique_lr P [] hP1, by omega, ⟨c, hc⟩⟩
  · exact absurd hnn (by decide)
  · exact absurd hnn (by decide)
  · exact absurd hnn (by decide)

/-- presentation
      any group, shift, crease, three relations: every identity's word -> identity => three relations imply every sheet word relation -/
theorem gl2_presentation {G : Type*} [Group G] {t j : G} (h : Rels t j) (w : List Gen) (hw : evG w = M2.one) :
    evGrp t j w = 1 := by
  obtain ⟨hP, h4, he⟩ := state_kernel w hw
  rw [evGrp_state h]
  generalize stateOf w = s at hP h4 he
  obtain ⟨k, P, i, e⟩ := s
  simp only at hP h4 he
  subst hP
  obtain ⟨c, hc⟩ := he
  obtain ⟨d, hd⟩ := Nat.dvd_of_mod_eq_zero h4
  have hS : sG t j ^ k * sG t j ^ i = 1 := by
    rw [← pow_add, hd, pow_mul, show sG t j ^ 4 = 1 from h.four, one_pow]
  have hJ : j ^ e = 1 := by
    rw [hc, ← two_mul, pow_mul, sq, h.sq, one_pow]
  simp [stG, pvG, hJ, hS]

/-- Word's inverse
      reversed, shift, inverse shift exchanged -/
def invW : List Gen → List Gen
  | [] => []
  | Gen.t :: w => invW w ++ [Gen.u]
  | Gen.u :: w => invW w ++ [Gen.t]
  | Gen.j :: w => invW w ++ [Gen.j]

/-- j^2 = 1: inverse word's value = inverse element -/
theorem evGrp_inv {G : Type*} [Group G] {t j : G} (hj : j * j = 1) (w : List Gen) :
    evGrp t j (invW w) = (evGrp t j w)⁻¹ := by
  have hi : j⁻¹ = j := inv_eq_of_mul_eq_one_left hj
  induction w with
  | nil => simp [invW, evGrp]
  | cons a w ih => cases a <;> simp [invW, evGrp, evGrp_append, ih, hi]

/-- two words, one matrix => one value, every group, three relations -/
theorem gl2_same {G : Type*} [Group G] {t j : G} (h : Rels t j) (v w : List Gen) (hw : evG v = evG w) :
    evGrp t j v = evGrp t j w := by
  have hm : evG (v ++ invW w) = M2.one := by
    have hv : evGrp Tg Jg v = evGrp Tg Jg w := Subtype.ext (by rw [evGrp_val, evGrp_val, hw])
    rw [← evGrp_val, evGrp_append, evGrp_inv rels_model.sq, hv, mul_inv_cancel]
    rfl
  have h1 := gl2_presentation h _ hm
  rwa [evGrp_append, evGrp_inv h.sq, mul_inv_eq_one] at h1

/-- Sheet group homomorphism
      each word's value -> same word's value, T, J's images -/
theorem evGrp_map {G : Type*} [Group G] (f : GL2Z →* G) (w : List Gen) :
    f (evGrp Tg Jg w) = evGrp (f Tg) (f Jg) w := by
  induction w with
  | nil => simp [evGrp]
  | cons a w ih => cases a <;> simp [evGrp, ih]

/-- Universal property
      any group, shift, crease, three relations: exactly one homomorphism T, J ↦ shift, crease -/
theorem gl2_universal {G : Type*} [Group G] {t j : G} (h : Rels t j) :
    ∃! f : GL2Z →* G, f Tg = t ∧
    f Jg = j := by
  have hone : ∀ (g : Gen) (x : GL2Z), x.1 = evG [g] → evGrp t j (nf x.1) = evGrp t j [g] := fun g x hx =>
    gl2_same h _ _ (by rw [nf_eval x.1 x.2, hx])
  refine ⟨MonoidHom.mk' (fun x => evGrp t j (nf x.1)) (fun x y => ?_), ⟨?_, ?_⟩, ?_⟩
  · rw [← evGrp_append]
    apply gl2_same h
    rw [evG_append, nf_eval _ (x * y).2, nf_eval _ x.2, nf_eval _ y.2]
    rfl
  · simpa [evGrp] using hone Gen.t Tg (by decide)
  · simpa [evGrp] using hone Gen.j Jg (by decide)
  · rintro f ⟨h1, h2⟩
    refine MonoidHom.ext fun x => ?_
    have hx : x = evGrp Tg Jg (nf x.1) := Subtype.ext ((evGrp_val _).trans (nf_eval x.1 x.2)).symm
    show f x = evGrp t j (nf x.1)
    conv_lhs => rw [hx]
    rw [evGrp_map, h1, h2]

/-- word's determinant = ±1 -/
theorem evG_det (w : List Gen) : Uni (evG w) := by
  rw [← evGrp_val]; exact (evGrp Tg Jg w).2

/-- place D_b = group word ⇔ b = ±1: positional notation adds operand, two letters never reach -/
theorem place_word_iff (b : ℤ) : (∃ w, evG w = D b) ↔ b = 1 ∨ b = -1 := by
  constructor
  · rintro ⟨w, hw⟩
    have h := evG_det w
    rw [hw] at h
    simpa [Uni, M2.det, D] using h
  · rintro (rfl | rfl)
    · exact gl2_word _ (Or.inl (by decide))
    · exact gl2_word _ (Or.inr (by decide))


/-- Reduced state
      S^k, k < 4
      two-shift word
      S^i, i < 2
      crease ≤ once
      no shift left => i = 0 -/
def IsNormal (s : St) : Prop := s.1 < 4 ∧ s.2.2.1 < 2 ∧ s.2.2.2 < 2 ∧ (s.2.1 = [] → s.2.2.1 = 0)

/-- sheet
      S² = -I => S² central -/
theorem sg_central (x : GL2Z) : Commute (sG Tg Jg * sG Tg Jg) x := by
  have h : (sG Tg Jg * sG Tg Jg).1 = ⟨-1, 0, 0, -1⟩ := by decide
  refine Subtype.ext ?_
  show M2.mul (sG Tg Jg * sG Tg Jg).1 x.1 = M2.mul x.1 (sG Tg Jg * sG Tg Jg).1
  rw [h]
  ext <;> simp [M2.mul]

/-- Every state
      some normal state, same sheet value -/
theorem exists_normal (s : St) :
    ∃ s' : St, IsNormal s' ∧
    stG Tg Jg s' = stG Tg Jg s := by
  obtain ⟨k, P, i, e⟩ := s
  have hS4 : sG Tg Jg ^ 4 = 1 := rels_model.four
  have hJ2 : Jg ^ 2 = 1 := by rw [sq]; exact rels_model.sq
  cases P with
  | nil =>
    refine ⟨((k + i) % 4, [], 0, e % 2), ⟨Nat.mod_lt _ (by norm_num), by norm_num, Nat.mod_lt _ (by norm_num), fun _ => rfl⟩, ?_⟩
    simp only [stG, pvG, pow_zero, one_mul]
    rw [← pow_eq_pow_mod _ hS4, ← pow_eq_pow_mod _ hJ2, pow_add, mul_assoc]
  | cons a P =>
    refine ⟨((k + 2 * (i / 2)) % 4, a :: P, i % 2, e % 2),
      ⟨Nat.mod_lt _ (by norm_num), Nat.mod_lt _ (by norm_num), Nat.mod_lt _ (by norm_num), by simp⟩, ?_⟩
    have hc : Commute (sG Tg Jg ^ (2 * (i / 2))) (pvG Tg Jg (a :: P)) := by
      rw [pow_mul, sq]; exact (sg_central _).pow_left _
    simp only [stG]
    rw [← pow_eq_pow_mod _ hS4, ← pow_eq_pow_mod _ hJ2, pow_add]
    conv_rhs => rw [← Nat.div_add_mod i 2, pow_add]
    simp only [mul_assoc]
    rw [hc.left_comm]

/-- Sign analysis
      m, m' = S^a·m·S^c nonnegative, det m = 1, a < 4, c < 4, c ≠ 2 => a = c = 0 | (c odd, m = m' = identity) -/
theorem nn_sign (m m' : M2) (hn : Nn m) (hn' : Nn m') (hd : m.det = 1) (a c : ℕ) (ha : a < 4) (hc : c < 4) (hc2 : c ≠ 2)
    (h : m' = M2.mul (M2.mul (M2.pow S a) m) (M2.pow S c)) :
    (a = 0 ∧ c = 0) ∨ (c % 2 = 1 ∧ m = M2.one ∧ m' = M2.one) := by
  obtain ⟨p, q, r, s⟩ := m
  obtain ⟨h1, h2, h3, h4⟩ := hn
  simp only [M2.det] at hd h1 h2 h3 h4
  subst h
  obtain ⟨n1, n2, n3, n4⟩ := hn'
  have hid : q = 0 → r = 0 → p = 1 ∧ s = 1 := fun hq hr => by
    subst hq hr
    have hps : p * s = 1 := by simpa using hd
    have hp : p = 1 := Int.eq_one_of_mul_eq_one_right h1 hps
    subst hp
    exact ⟨rfl, by simpa using hps⟩
  interval_cases a <;> interval_cases c <;> simp [M2.mul, M2.pow, M2.one, S] at n1 n2 n3 n4 hc2 ⊢
  · exfalso; nlinarith
  · exfalso; nlinarith
  · exfalso; nlinarith
  · exfalso; nlinarith
  · obtain ⟨rfl, rfl⟩ := hid (by omega) (by omega)
    have hq : q = 0 := by omega
    have hr : r = 0 := by omega
    subst hq hr
    simp
  · exfalso; nlinarith
  · exfalso; nlinarith
  · exfalso; nlinarith
  · exfalso; nlinarith
  · obtain ⟨rfl, rfl⟩ := hid (by omega) (by omega)
    have hq : q = 0 := by omega
    have hr : r = 0 := by omega
    subst hq hr
    simp
  · exfalso; nlinarith

/-- two reduced states, one element => one state -/
theorem normal_unique (s s' : St) (hs : IsNormal s) (hs' : IsNormal s') (h : stG Tg Jg s = stG Tg Jg s') :
    s = s' := by
  obtain ⟨k, P, i, e⟩ := s
  obtain ⟨k', P', i', e'⟩ := s'
  obtain ⟨hk, hi, he, h0⟩ := hs
  obtain ⟨hk', hi', he', h0'⟩ := hs'
  simp only at hk hi he h0 hk' hi' he' h0'
  simp only [stG] at h
  have hP : ∀ Q : List Side, detG (pvG Tg Jg Q) = 1 := fun Q => by
    show (pvG Tg Jg Q).1.det = 1
    rw [pvG_val, evLR_det]
  have hd := congrArg detG h
  simp only [map_mul, map_pow, hP, show detG (sG Tg Jg) = 1 by decide, show detG Jg = -1 by decide, one_pow, one_mul] at hd
  have hee : e = e' := by
    interval_cases e <;> interval_cases e' <;> first | rfl | (norm_num at hd)
  subst hee
  have h1 : sG Tg Jg ^ k * (pvG Tg Jg P * sG Tg Jg ^ i) = sG Tg Jg ^ k' * (pvG Tg Jg P' * sG Tg Jg ^ i') := by
    apply mul_right_cancel (b := Jg ^ e)
    simpa only [mul_assoc] using h
  have hS4 : sG Tg Jg ^ 4 = 1 := rels_model.four
  have hinv : ∀ n : ℕ, (sG Tg Jg ^ n)⁻¹ = sG Tg Jg ^ (3 * n) := fun n => by
    rw [pow_mul, ← inv_pow, show (sG Tg Jg)⁻¹ = sG Tg Jg ^ 3 from Subtype.ext (by decide)]
  have h2 : pvG Tg Jg P' = sG Tg Jg ^ ((3 * k' + k) % 4) * pvG Tg Jg P * sG Tg Jg ^ ((i + 3 * i') % 4) := by
    rw [← pow_eq_pow_mod _ hS4, ← pow_eq_pow_mod _ hS4, pow_add, pow_add, ← hinv, ← hinv]
    calc pvG Tg Jg P' = (sG Tg Jg ^ k')⁻¹ * (sG Tg Jg ^ k' * (pvG Tg Jg P' * sG Tg Jg ^ i')) * (sG Tg Jg ^ i')⁻¹ := by group
      _ = _ := by rw [← h1]; group
  have h3 : (pvG Tg Jg P').1 = M2.mul (M2.mul (M2.pow S ((3 * k' + k) % 4)) (pvG Tg Jg P).1) (M2.pow S ((i + 3 * i') % 4)) := by
    have hpow : ∀ n : ℕ, (sG Tg Jg ^ n).1 = M2.pow S n := fun n => by
      induction n with
      | zero => rfl
      | succ n ih =>
        rw [pow_succ]
        show M2.mul (sG Tg Jg ^ n).1 (sG Tg Jg).1 = M2.mul (M2.pow S n) S
        rw [ih, show (sG Tg Jg).1 = S by decide]
    rw [h2]
    show M2.mul (M2.mul (sG Tg Jg ^ _).1 (pvG Tg Jg P).1) (sG Tg Jg ^ _).1 = _
    rw [hpow, hpow]
  rw [pvG_val, pvG_val] at h3
  have hc2 : (i + 3 * i') % 4 ≠ 2 := by interval_cases i <;> interval_cases i' <;> decide
  rcases nn_sign _ _ (evLR_nn P) (evLR_nn P') (evLR_det P) _ _ (Nat.mod_lt _ (by norm_num)) (Nat.mod_lt _ (by norm_num)) hc2 h3 with
    ⟨ha, hc⟩ | ⟨hc, hm, hm'⟩
  · rw [ha, hc] at h3
    have hPP : P' = P := unique_lr P' P (by rw [h3]; ext <;> simp [M2.mul, M2.pow, M2.one])
    subst hPP
    have hkk : k = k' := by omega
    have hii : i = i' := by omega
    subst hkk hii
    rfl
  · have hPe : P = [] := unique_lr P [] hm
    have hPe' : P' = [] := unique_lr P' [] hm'
    have hi0 := h0 hPe
    have hi0' := h0' hPe'
    omega

/-- Group's normal form
      every element = exactly one reduced state S^k, two-shift word, S^i, crease ≤ once -/
theorem gl2_normal_form (x : GL2Z) :
    ∃! s : St, IsNormal s ∧
    stG Tg Jg s = x := by
  have hx : stG Tg Jg (stateOf (nf x.1)) = x := by
    rw [← evGrp_state rels_model]
    exact Subtype.ext ((evGrp_val _).trans (nf_eval x.1 x.2))
  obtain ⟨s, hs, he⟩ := exists_normal (stateOf (nf x.1))
  exact ⟨s, ⟨hs, he.trans hx⟩, fun s' h' => normal_unique _ _ h'.1 hs (h'.2.trans (he.trans hx).symm)⟩

/-! ## Z. Reduction mod prime: cross determinant, leftward positions -/

/-- Cross determinant
      line's two points, pairs -/
def cross (u v : ℤ × ℤ) : ℤ := u.1 * v.2 - u.2 * v.1

/-- v lowest terms, any pair u, every p
      p ∣ cross determinant ⇔ p ∣ u − l · v (both coordinates), some l -/
theorem cross_dvd_iff (p : ℤ) (u v : ℤ × ℤ) (hv : IsCoprime v.1 v.2) :
    p ∣ cross u v ↔ ∃ l : ℤ, p ∣ u.1 - l * v.1 ∧ p ∣ u.2 - l * v.2 := by
  obtain ⟨r, s, hrs⟩ := hv
  constructor
  · rintro ⟨c, hc⟩
    simp only [cross] at hc
    exact ⟨r * u.1 + s * u.2, ⟨s * c, by linear_combination s * hc - u.1 * hrs⟩, ⟨-r * c, by linear_combination -r * hc - u.2 * hrs⟩⟩
  · rintro ⟨l, ⟨c, hc⟩, ⟨d, hd⟩⟩
    exact ⟨c * v.2 - d * v.1, by simp only [cross]; linear_combination v.2 * hc - v.1 * hd⟩

/-- matrix
      every cross determinant * determinant -/
theorem cross_act (x : M2) (u v : ℤ × ℤ) :
    cross (M2.act x u) (M2.act x v) = x.det * cross u v := by
  simp only [cross, M2.act, M2.det]; ring

/-- Group word
      every cross determinant kept, sign aside: no two points nearer, any prime -/
theorem word_cross (w : List Gen) (u v : ℤ × ℤ) :
    cross (M2.act (evG w) u) (M2.act (evG w) v) = cross u v ∨ cross (M2.act (evG w) u) (M2.act (evG w) v) = -cross u v := by
  rw [cross_act]
  rcases evG_det w with h | h <;> simp [h]

/-- Group word
      lowest-terms point -> lowest-terms point -/
theorem word_coprime (w : List Gen) (u : ℤ × ℤ) (h : IsCoprime u.1 u.2) :
    IsCoprime (M2.act (evG w) u).1 (M2.act (evG w) u).2 := by
  induction w with
  | nil => simpa [evG, M2.act, M2.one] using h
  | cons a w ih =>
    obtain ⟨r, s, hrs⟩ := ih
    cases a
    · refine ⟨r, s - r, ?_⟩
      simp only [evG, M2.act_mul]
      simp only [M2.act, T] at hrs ⊢
      linear_combination hrs
    · refine ⟨r, s + r, ?_⟩
      simp only [evG, M2.act_mul]
      simp only [M2.act, Tinv] at hrs ⊢
      linear_combination hrs
    · refine ⟨s, r, ?_⟩
      simp only [evG, M2.act_mul]
      simp only [M2.act, J] at hrs ⊢
      linear_combination hrs

/-- word's two columns = consecutive convergents
      no non-unit divides cross determinant: never one point, any prime -/
theorem convergents_apart (w : List Gen) (p : ℤ) (hp : p ∣ cross (M2.act (evG w) (1, 0)) (M2.act (evG w) (0, 1))) :
    IsUnit p := by
  rw [cross_act, show cross (1, 0) (0, 1) = 1 by decide, mul_one] at hp
  rcases evG_det w with h | h <;> rw [h] at hp
  · exact isUnit_of_dvd_one hp
  · exact isUnit_of_dvd_one (by simpa using hp)

/-- Digit's matrix
      every cross determinant * base: base's primes see place, no word -/
theorem digit_cross (b d : ℤ) (u v : ℤ × ℤ) :
    cross (M2.act ⟨b, d, 0, 1⟩ u) (M2.act ⟨b, d, 0, 1⟩ v) = b * cross u v := by
  rw [cross_act, place_det]

/-- Leftward positions
      digits d_0 d_1 ..., units outermost, tail innermost -/
def leftword (b : ℤ) : List ℤ → M2
  | [] => M2.one
  | d :: ds => M2.mul ⟨b, d, 0, 1⟩ (leftword b ds)

/-- leftward digits' value -/
def leftval (b : ℤ) : List ℤ → ℤ
  | [] => 0
  | d :: ds => d + b * leftval b ds

/-- digits ds's place word, base b = [[b^len, leftval b ds], [0, 1]] -/
theorem leftword_eq (b : ℤ) (ds : List ℤ) :
    leftword b ds = ⟨b ^ ds.length, leftval b ds, 0, 1⟩ := by
  induction ds with
  | nil => simp [leftword, leftval, M2.one]
  | cons d ds ih =>
    rw [leftword, ih]
    ext <;> simp [M2.mul, leftval, pow_succ] <;> ring

/-- k digits forget tail mod b^k
      two tails' images differ, exactly b^k (x - y) -/
theorem left_tail (b : ℤ) (ds : List ℤ) (x y : ℤ) :
    (M2.act (leftword b ds) (x, 1)).1 - (M2.act (leftword b ds) (y, 1)).1 = b ^ ds.length * (x - y) := by
  rw [leftword_eq]
  simp only [M2.act]
  ring

/-- Concatenation's reading
      leftval b (u ++ v) = leftval b u + b^|u| leftval b v -/
theorem leftval_append (b : ℤ) (u v : List ℤ) :
    leftval b (u ++ v) = leftval b u + b ^ u.length * leftval b v := by
  induction u with
  | nil => simp [leftval]
  | cons d u ih =>
    simp only [List.cons_append, leftval, ih, List.length_cons, pow_succ]
    ring

/-- Left period
      m copies, block value H, length n, x = m copies' value: (1 − b^n) x = H (1 − b^(n m)) -/
theorem left_period (b : ℤ) (ds : List ℤ) (m : ℕ) :
    (1 - b ^ ds.length) * leftval b (List.replicate m ds).flatten = leftval b ds * (1 - b ^ (ds.length * m)) := by
  induction m with
  | zero => simp [leftval]
  | succ m ih =>
    simp only [List.replicate_succ, List.flatten_cons, leftval_append, Nat.mul_succ, pow_add]
    linear_combination b ^ ds.length * ih

/-- left period's value = matrix's fixed point, pair (H, 1 - B) -/
theorem left_fixed (H B : ℤ) : M2.act ⟨B, H, 0, 1⟩ (H, 1 - B) = (H, 1 - B) := by
  simp only [M2.act, Prod.mk.injEq]
  constructor <;> ring

/-- k nines, base ten
      (1 - 10) x = 9 (1 - 10^k), x = k nines' value = 10^k - 1
      `left_period`, every k -/
theorem left_nines (k : ℕ) :
    (1 - (10 : ℤ)) * leftval 10 (List.replicate k 9) = 9 * (1 - 10 ^ k) := by
  simpa [leftval] using left_period 10 [9] k

/-- Axle's ends 1, -1 (crease's fixed points)
      cross determinant 2 -/
theorem axle_ends : cross (1, 1) (-1, 1) = 2 := by decide

/-! # Series: letters' second model, coefficient lists
      pair (A, B): A(z)/B(z) = Σ t_n z^(-n-1)
      J-fraction step x ↦ β/(z - α - x) -/

namespace Series

/-- polynomial sum, coefficient pairs
      longer list's tail kept -/
def add : List Rat → List Rat → List Rat
  | [], q => q
  | p, [] => p
  | a :: p, b :: q => (a + b) :: add p q

/-- Polynomial product
      each coefficient × q, shifted, summed -/
def mul (p q : List Rat) : List Rat :=
  if q.isEmpty then [] else p.foldr (fun c acc => add (q.map (c * ·)) (0 :: acc)) []

/-- polynomial difference, coefficient pairs -/
def sub : List Rat → List Rat → List Rat
  | p, [] => p
  | [], q => q.map (- ·)
  | a :: p, b :: q => (a - b) :: sub p q

/-- trailing zeros dropped -/
def trim (p : List Rat) : List Rat := (p.reverse.dropWhile (· == 0)).reverse

/-- Long division's steps
      coefficient = remainder's head / u_0
      next remainder: tail - coefficient × u's tail -/
def quotientGo (u0 : Rat) (ut : List Rat) : Nat → List Rat → List Rat
  | 0, _ => []
  | k + 1, r => (r.headD 0 / u0) :: quotientGo u0 ut k (sub r.tail (ut.map ((r.headD 0 / u0) * ·)))

/-- power series quotient p/u (u_0 ≠ 0), u's length: v_n = (p_n - (u_1 v_(n-1) + ... + u_n v_0))/u_0 -/
def quotient (p u : List Rat) : List Rat := quotientGo (u.headD 0) u.tail u.length p

scoped instance : Add (List Rat) := ⟨add⟩
scoped instance : Mul (List Rat) := ⟨mul⟩
scoped instance : Neg (List Rat) := ⟨fun p => p.map fun c => -c⟩
scoped instance : One (List Rat) := ⟨[1]⟩
scoped instance : Zero (List Rat) := ⟨[0]⟩

/-- pair (p, u), power series
      value p/u -/
def value (c : List Rat × List Rat) : List Rat := quotient c.1 c.2

/-- J̇, series u = pair (u, 1): exchange, value 1/u -/
def crease (u : List Rat) : List Rat := value (Pair.crease (u, [1]))

/-- [0; q_1, ..., q_n], polynomial quotients, given
      (A, B) = J̇ [q_1; ..., q_n] -/
def cf (qs : List (List Rat)) : List Rat × List Rat := Pair.crease (Pair.word qs)

/-- pair (A, B), polynomials, z -> terms: A(z)/B(z) = sum t_n z^(-n-1), m terms -/
def read (c : List Rat × List Rat) (m : Nat) : List Rat :=
  (quotient ((trim c.1 ++ List.replicate ((trim c.2).length - 1 - (trim c.1).length) 0).reverse)
    ((trim c.2).reverse ++ List.replicate m 0)).take m

/-- J-fraction's K-level pair
      steps S_0 ∘ ... ∘ S_(K-1), start 0 = J̇(1/0)
      S_i: alpha's entry i, beta's entry i - 1 (S_0: 1) -/
def jpair (al be : List Rat) (K : Nat) : List Rat × List Rat :=
  (List.range K).foldr
    (fun i v => Pair.step ([0, 1] : List Rat) [al.getD i 0] [if i = 0 then 1 else be.getD (i - 1) 0] v)
    (Pair.crease Pair.given)

/-- det(z - J_i), i = 0..R: steps' denominators -/
def jrows (al be : List Rat) (R : Nat) : List (List Rat) :=
  (List.range (R + 1)).map fun k => trim (jpair al be k).2

/-- J-fraction's first n terms
      level (n + 1)/2's pair, read -/
def jacobiMoments (al be : List Rat) (n : Nat) : List Rat := read (jpair al be ((n + 1) / 2)) n

/-- seed
      word [0; z - 1], given, read: 1, 1, 1, ...
      40 terms -/
theorem seed_terms :
    read (cf [[-1, 1]]) 40 = List.replicate 40 1 := by decide +kernel

/-- unit, seed = one-level J-fractions: alpha 0, alpha 1
      40 terms -/
theorem unit_seed_steps :
    jacobiMoments [0] [] 40 = 1 :: List.replicate 39 0 ∧ jacobiMoments [1] [] 40 = List.replicate 40 1 := by
  decide +kernel

/-- series' value reciprocal (`crease`), twice, seed's 40 terms: seed again
      once: 1 - w -/
theorem crease_crease_seed :
    crease (List.replicate 40 1) = 1 :: -1 :: List.replicate 38 0 ∧
    crease (crease (List.replicate 40 1)) = List.replicate 40 1 := by
  decide +kernel

/-- series
      1 × 1 = 1 -/
theorem one_mul_one : (1 : List Rat) * 1 = [1] := by decide +kernel

/-- series
      T, n times, zero: pair ([n], [1]) -/
theorem shift_iter_zero (n : ℕ) :
    (Pair.shift (1 : List Rat))^[n] (Pair.crease Pair.given) = ([(n : Rat)], [1]) := by
  induction n with
  | zero =>
    show (([0] : List Rat), ([1] : List Rat)) = ([((0 : ℕ) : Rat)], [1])
    simp
  | succ n ih =>
    rw [Function.iterate_succ_apply', ih]
    show (([(n : Rat)] : List Rat) + (1 : List Rat) * (1 : List Rat), ([1] : List Rat)) = _
    rw [one_mul_one]
    show (([(n : Rat) + 1] : List Rat), ([1] : List Rat)) = _
    simp

end Series

open Series in
/-- series
      T^m(0) = T^n(0) => m = n -/
theorem series_free (m n : ℕ)
    (h : (Pair.shift (1 : List Rat))^[m] (Pair.crease Pair.given) =
      (Pair.shift (1 : List Rat))^[n] (Pair.crease Pair.given)) : m = n := by
  rw [Series.shift_iter_zero, Series.shift_iter_zero] at h
  have h1 := (Prod.ext_iff.mp h).1
  simpa using h1

open Series in
/-- Model 3
      series pairs
      given ([1], [0]), crease = exchange, shift 1 -/
def Sunya.series : Sunya (List Rat × List Rat) where
  given := Pair.given
  crease := Pair.crease
  shift := Pair.shift 1
  crease_crease := Pair.crease_crease
  shift_inj := ((shifts_free_iff _ _).mpr series_free).1
  shift_ne_zero := ((shifts_free_iff _ _).mpr series_free).2

end SunyaAxiom

namespace AlphaRoutes

/-! ## E. Euclid's measurement: division (Elements VII.2; kuṭṭaka), quotients = word, remainder 0 ⇔ commensurable pair -/

/-- Euclid's division, quotients, fuel
      a/b's word -/
def euclidWord : ℕ → ℕ → ℕ → List ℕ
  | 0, _, _ => []
  | _ + 1, _, 0 => []
  | f + 1, a, b + 1 => a / (b + 1) :: euclidWord f (b + 1) (a % (b + 1))

/-- fold, letters alone
      pair (a, b) -> letters
      denominator ≤ numerator: one shift removed (T)
      otherwise crease (J̇)
      stop: denominator 0 -/
def foldLetters : ℕ → ℕ → ℕ → List SunyaAxiom.Letter
  | 0, _, _ => []
  | _ + 1, _, 0 => []
  | f + 1, a, b + 1 =>
    if b + 1 ≤ a then SunyaAxiom.Letter.t :: foldLetters f (a - (b + 1)) (b + 1)
    else SunyaAxiom.Letter.j :: foldLetters f (b + 1) a

/-- fold, solve, letters
      fold's letters act, given's multiple (gcd, 0): pair back
      every pair -/
theorem fold_solve (f a b : ℕ) (h : a + 2 * b < f) :
    SunyaAxiom.Pair.letters (foldLetters f a b) (Nat.gcd a b, 0) = (a, b) := by
  induction f generalizing a b with
  | zero => omega
  | succ f ih =>
    cases b with
    | zero => simp [foldLetters, SunyaAxiom.Pair.letters]
    | succ b =>
      by_cases hle : b + 1 ≤ a
      · have e := ih (a - (b + 1)) (b + 1) (by omega)
        rw [Nat.gcd_sub_self_left hle] at e
        rw [foldLetters]
        simp only [hle, ↓reduceIte]
        show SunyaAxiom.Pair.shift 1
          (SunyaAxiom.Pair.letters (foldLetters f (a - (b + 1)) (b + 1)) (Nat.gcd a (b + 1), 0)) = (a, b + 1)
        rw [e]
        simp only [SunyaAxiom.Pair.shift, one_mul, Prod.mk.injEq, and_true]
        omega
      · have e := ih (b + 1) a (by omega)
        rw [Nat.gcd_comm] at e
        rw [foldLetters]
        simp only [hle, ↓reduceIte]
        show SunyaAxiom.Pair.crease
          (SunyaAxiom.Pair.letters (foldLetters f (b + 1) a) (Nat.gcd a (b + 1), 0)) = (a, b + 1)
        rw [e]
        rfl

/-- Euclid's division, solve
      quotients = Axiom Ś's word, given 1/0: pair back, gcd's multiple
      every pair -/
theorem euclid_solve (f a b : ℕ) (h : b < f) :
    ((SunyaAxiom.Pair.word (euclidWord f a b)).1 * Nat.gcd a b,
      (SunyaAxiom.Pair.word (euclidWord f a b)).2 * Nat.gcd a b) = (a, b) := by
  induction f generalizing a b with
  | zero => omega
  | succ f ih =>
    cases b with
    | zero => simp [euclidWord, SunyaAxiom.Pair.word, SunyaAxiom.Pair.given]
    | succ b =>
      have hm : a % (b + 1) < b + 1 := Nat.mod_lt a (Nat.succ_pos b)
      have e := ih (b + 1) (a % (b + 1)) (by omega)
      have hg : Nat.gcd (b + 1) (a % (b + 1)) = Nat.gcd a (b + 1) := by
        rw [Nat.gcd_comm a, Nat.gcd_rec (b + 1) a, Nat.gcd_comm]
      rw [hg] at e
      obtain ⟨e1, e2⟩ := Prod.mk.inj e
      show ((SunyaAxiom.Pair.shift (a / (b + 1))
          (SunyaAxiom.Pair.crease (SunyaAxiom.Pair.word (euclidWord f (b + 1) (a % (b + 1)))))).1 * Nat.gcd a (b + 1),
        (SunyaAxiom.Pair.shift (a / (b + 1))
          (SunyaAxiom.Pair.crease (SunyaAxiom.Pair.word (euclidWord f (b + 1) (a % (b + 1)))))).2 * Nat.gcd a (b + 1))
          = (a, b + 1)
      simp only [SunyaAxiom.Pair.shift, SunyaAxiom.Pair.crease, Prod.mk.injEq]
      refine ⟨?_, e1⟩
      rw [Nat.add_mul, Nat.mul_assoc, e1, e2]
      exact Nat.mod_add_div' a (b + 1)

/-- k shifts removed
      k letters T, pair (a - k (b + 1), b + 1) next -/
theorem fold_shift_run (k F a b : ℕ) (h : k * (b + 1) ≤ a) :
    foldLetters (F + k) a (b + 1) =
      List.replicate k SunyaAxiom.Letter.t ++ foldLetters F (a - k * (b + 1)) (b + 1) := by
  induction k generalizing a with
  | zero => simp
  | succ k ih =>
    have hs : (k + 1) * (b + 1) = k * (b + 1) + (b + 1) := Nat.succ_mul k (b + 1)
    have hb : b + 1 ≤ a := by omega
    have hk : k * (b + 1) ≤ a - (b + 1) := by omega
    rw [show F + (k + 1) = (F + k) + 1 from by omega, foldLetters]
    simp only [hb, ↓reduceIte]
    rw [ih (a - (b + 1)) hk, List.replicate_succ, List.cons_append,
      show a - (b + 1) - k * (b + 1) = a - (k + 1) * (b + 1) from by omega]

/-- fold = Euclid's division, every pair: letters' shift runs' lengths = quotients, each run: one crease next -/
theorem fold_is_euclid (f a b F : ℕ) (hf : b < f) (hF : a + 2 * b < F) :
    foldLetters F a b = SunyaAxiom.tj (euclidWord f a b) := by
  induction f generalizing a b F with
  | zero => omega
  | succ f ih =>
    cases b with
    | zero =>
      cases F with
      | zero => omega
      | succ F => simp [foldLetters, euclidWord, SunyaAxiom.tj]
    | succ b =>
      have hq : a / (b + 1) * (b + 1) ≤ a := Nat.div_mul_le_self a (b + 1)
      have hr : a % (b + 1) < b + 1 := Nat.mod_lt a (Nat.succ_pos b)
      have hdm : a / (b + 1) * (b + 1) + a % (b + 1) = a := Nat.div_add_mod' a (b + 1)
      have hqle : a / (b + 1) ≤ a / (b + 1) * (b + 1) := Nat.le_mul_of_pos_right _ (Nat.succ_pos b)
      obtain ⟨G, hG⟩ : ∃ G, F = (G + 1) + a / (b + 1) := ⟨F - a / (b + 1) - 1, by omega⟩
      rw [hG, fold_shift_run (a / (b + 1)) (G + 1) a b hq,
        show a - a / (b + 1) * (b + 1) = a % (b + 1) from by omega, foldLetters]
      simp only [show ¬ (b + 1 ≤ a % (b + 1)) from by omega, ↓reduceIte]
      rw [ih (b + 1) (a % (b + 1)) G (by omega) (by omega)]
      simp [euclidWord, SunyaAxiom.tj]

/-! # J-fraction's step -/

/-! ## S. J-fraction's step, spectral value: matrix [[0, b], [-1, z - a]], determinant b, trace z - a
      fixed point w ↦ b/(z - a - w) -/

open SunyaAxiom

/-- J-fraction's step, z, tail (a, b) -/
def sunya (a b z : ℤ) : M2 := ⟨0, b, -1, z - a⟩

/-- step's matrix [[0, b], [-1, z - a]]
      determinant b -/
theorem sunya_det (a b z : ℤ) : (sunya a b z).det = b := by
  simp [sunya, M2.det]

/-- Step's matrix
      trace z - a -/
theorem sunya_tr (a b z : ℤ) : (sunya a b z).tr = z - a := by
  simp [sunya, M2.tr]

/-- step's matrix [[0, b], [-1, z - a]]
      action = pairs' step (place, shift, crease, place), every pair -/
theorem sunya_is_pair_step (a b z : ℤ) (v : ℤ × ℤ) :
    Pair.step z a b v = M2.act (sunya a b z) v := by
  simp only [Pair.step, Pair.place, Pair.crease, Pair.shift, M2.act, sunya, Prod.mk.injEq]
  constructor <;> ring

/-- J-fraction's step = place, crease, shift, place: D_be J T^(z - al) D_(-1) (determinant be: `sunya_det`) -/
theorem fold_letter (al be z : ℤ) :
    sunya al be z = M2.mul (M2.mul (M2.mul (D be) J) ⟨1, z - al, 0, 1⟩) (D (-1)) := by
  ext <;> simp [sunya, M2.mul, J, D]

/-- J-fraction's step = group word ⇔ be = ±1
      every other be needs place -/
theorem fold_letter_word_iff (al be z : ℤ) :
    (∃ w, evG w = sunya al be z) ↔ be = 1 ∨ be = -1 := by
  constructor
  · rintro ⟨w, hw⟩
    have h := evG_det w
    rw [hw] at h
    simpa [Uni, sunya_det] using h
  · rintro (rfl | rfl)
    · exact gl2_word _ (Or.inl (sunya_det _ _ _))
    · exact gl2_word _ (Or.inr (sunya_det _ _ _))

/-- step's fixed points = tail's quadratic's roots (`fixed_point_quadratic`): z - a - w ≠ 0: w = b/(z - a - w) ⇔ w^2 - (z - a) w + b = 0 -/
theorem sunya_fixed_point (a b z w : ℚ) (h : z - a - w ≠ 0) :
    w = b / (z - a - w) ↔ w ^ 2 - (z - a) * w + b = 0 := by
  rw [eq_div_iff h]
  refine ⟨fun h' => ?_, fun h' => by linear_combination (-1 : ℚ) * h'⟩
  have hq := fixed_point_quadratic 0 b (-1) (z - a) w (by linear_combination (-1 : ℚ) * h')
  linear_combination (-1 : ℚ) * hq

/-- Catalan's tail (2, 1), step's discriminant tr² - 4 det = 0: band's edges z = 4, z = 0
      double fixed points w = 1, w = -1: w² - tr w + det = 0 -/
theorem catalan_edges : (sunya 2 1 4).tr ^ 2 - 4 * (sunya 2 1 4).det = 0 ∧ (sunya 2 1 0).tr ^ 2 - 4 * (sunya 2 1 0).det = 0 ∧
    1 ^ 2 - (sunya 2 1 4).tr * 1 + (sunya 2 1 4).det = 0 ∧ (-1) ^ 2 - (sunya 2 1 0).tr * (-1) + (sunya 2 1 0).det = 0 := by
  decide

/-! ### Elliptic: determinant 1, trace -1, 0, 1: orders 3, 4, 6 (section V: `trace_neg1_order3`, `trace0_sq`, `trace1_cube`) -/

/-- (-I)² = I -/
theorem neg_one_sq : M2.mul ⟨-1, 0, 0, -1⟩ ⟨-1, 0, 0, -1⟩ = M2.one := by
  decide

/-- Catalan's band, integers z = 1, 2, 3 (kernel evaluation): matrix orders exactly 3, 4, 6
      z = 2: square = -I
      z = 3: cube = -I => Stieltjes variable's orders 3, 2, 3 -/
theorem catalan_clocks :
    (sunya 2 1 1).pow 3 = M2.one ∧ (sunya 2 1 1).pow 1 ≠ M2.one ∧ (sunya 2 1 1).pow 2 ≠ M2.one ∧
    (sunya 2 1 2).pow 4 = M2.one ∧ (sunya 2 1 2).pow 2 = ⟨-1, 0, 0, -1⟩ ∧ (sunya 2 1 2).pow 1 ≠ M2.one ∧
    (sunya 2 1 2).pow 3 ≠ M2.one ∧
    (sunya 2 1 3).pow 6 = M2.one ∧ (sunya 2 1 3).pow 3 = ⟨-1, 0, 0, -1⟩ ∧ (sunya 2 1 3).pow 1 ≠ M2.one ∧
    (sunya 2 1 3).pow 2 ≠ M2.one := by
  decide

/-! ### Parabolic: trace 2 (z = 4), -2 (z = 0); no positive power = identity -/

/-- edge z = 4 (a = 2, b = 1): step's n-th power = [[1 - n, n], [-n, 1 + n]] -/
theorem edge4_pow (n : ℕ) :
    (sunya 2 1 4).pow n = ⟨1 - (n : ℤ), n, -(n : ℤ), 1 + n⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [M2.pow, ih]
    simp only [sunya, M2.mul, M2.mk.injEq]
    push_cast
    refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- edge z = 0 (a = 2, b = 1): step's n-th power = (-1)^n [[1 - n, -n], [n, 1 + n]] -/
theorem edge0_pow (n : ℕ) :
    (sunya 2 1 0).pow n = ⟨(-1) ^ n * (1 - (n : ℤ)), (-1) ^ n * (-(n : ℤ)), (-1) ^ n * n, (-1) ^ n * (1 + n)⟩ := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [M2.pow, ih]
    simp only [sunya, M2.mul, M2.mk.injEq]
    push_cast
    refine ⟨?_, ?_, ?_, ?_⟩ <;> ring

/-- band's edge z = 4: step's positive powers ≠ identity: trace 2, parabolic (`M2.parabolic_pos`), no finite order -/
theorem edge4_never_one (n : ℕ) (hn : 0 < n) :
    (sunya 2 1 4).pow n ≠ M2.one := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  intro h
  exact absurd (M2.parabolic_pos _ (by decide) (by decide) m h) (by decide)

/-- band's edge z = 0: step's positive powers ≠ identity: trace -2 (`M2.parabolic_neg`) -/
theorem edge0_never_one (n : ℕ) (hn : 0 < n) :
    (sunya 2 1 0).pow n ≠ M2.one := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : n ≠ 0)
  intro h
  exact absurd (M2.parabolic_neg _ (by decide) (by decide) m h) (by decide)

/-! ### Hyperbolic: determinant 1, trace ≥ 3: no power = identity (section O: `M2.hyperbolic_no_clock`, `M2.pow_cheb`) -/

/-- Hyperbolic step's multiplier
      t ≥ 3, s ≥ 0, s^2 = t^2 - 4: u = (t - s)/2: u^2 - t u + 1 = 0, 0 < u < 1 -/
theorem multiplier (t s : ℚ) (ht : 3 ≤ t) (hs0 : 0 ≤ s) (hs : s ^ 2 = t ^ 2 - 4) :
    ((t - s) / 2) ^ 2 - t * ((t - s) / 2) + 1 = 0 ∧ 0 < (t - s) / 2 ∧ (t - s) / 2 < 1 := by
  have h1 : (t - s) * (t + s) = 4 := by linear_combination -hs
  have h2 : (s - (t - 2)) * (s + (t - 2)) = 4 * t - 8 := by linear_combination hs
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (1 / 4 : ℚ) * hs
  · nlinarith
  · nlinarith

/-! ## B. atoms' multipliers: plastic, golden: monic, constant term 1
      Fine's: -1/2, quadratic not monic -/

/-- plastic atom z = -1/ρ, ρ^3 = ρ + 1: root, z^3 - z^2 + 1 -/
theorem plastic_atom {K : Type*} [Field K] (ρ : K) (hρ : ρ ≠ 0) (h : ρ ^ 3 = ρ + 1) :
    (-ρ⁻¹) ^ 3 - (-ρ⁻¹) ^ 2 + 1 = 0 := by
  field_simp
  linear_combination h

/-- multiplier u = -ρ^-3: u^2 - (z - 2) u + 1 = 0, z = -1/ρ, tail (2, 1) -/
theorem plastic_multiplier {K : Type*} [Field K] (ρ : K) (hρ : ρ ≠ 0) (h : ρ ^ 3 = ρ + 1) :
    (-(ρ ^ 3)⁻¹) ^ 2 - (-ρ⁻¹ - 2) * (-(ρ ^ 3)⁻¹) + 1 = 0 := by
  field_simp
  linear_combination (ρ ^ 3 + ρ - 1) * h

/-- multiplier u = -ρ^-3 = unit: root, palindromic u^6 + 5u^5 + 11u^4 + 15u^3 + 11u^2 + 5u + 1 -/
theorem plastic_unit {K : Type*} [Field K] (ρ : K) (hρ : ρ ≠ 0) (h : ρ ^ 3 = ρ + 1) :
    (-(ρ ^ 3)⁻¹) ^ 6 + 5 * (-(ρ ^ 3)⁻¹) ^ 5 + 11 * (-(ρ ^ 3)⁻¹) ^ 4 + 15 * (-(ρ ^ 3)⁻¹) ^ 3 + 11 * (-(ρ ^ 3)⁻¹) ^ 2
      + 5 * (-(ρ ^ 3)⁻¹) + 1 = 0 := by
  set u := -(ρ ^ 3)⁻¹ with hu
  have h18 : ρ ^ 18 * (u ^ 6 + 5 * u ^ 5 + 11 * u ^ 4 + 15 * u ^ 3 + 11 * u ^ 2 + 5 * u + 1)
      = 1 - 5 * ρ ^ 3 + 11 * ρ ^ 6 - 15 * ρ ^ 9 + 11 * ρ ^ 12 - 5 * ρ ^ 15 + ρ ^ 18 := by
    rw [hu]
    field_simp
    ring
  have hP : 1 - 5 * ρ ^ 3 + 11 * ρ ^ 6 - 15 * ρ ^ 9 + 11 * ρ ^ 12 - 5 * ρ ^ 15 + ρ ^ 18 = 0 := by
    linear_combination (-1 + ρ - ρ ^ 2 + 5 * ρ ^ 3 - 4 * ρ ^ 4 + 3 * ρ ^ 5 - 9 * ρ ^ 6 + 5 * ρ ^ 7 - 2 * ρ ^ 8
      + 8 * ρ ^ 9 - 3 * ρ ^ 10 + ρ ^ 11 - 4 * ρ ^ 12 + ρ ^ 13 + ρ ^ 15) * h
  have h18' : ρ ^ 18 ≠ 0 := pow_ne_zero _ hρ
  exact (mul_eq_zero.mp (h18.trans hP)).resolve_left h18'

/-- golden atom 2 + √5 = φ^3, tail (2, 1): 1/φ: root, multiplier's equation u^2 - (z - 2) u + 1 = 0 (z = φ^3)
      root, u^4 - 3u^2 + 1 -/
theorem golden_unit {K : Type*} [Field K] (φ : K) (hφ : φ ≠ 0) (h : φ ^ 2 = φ + 1) :
    (φ⁻¹) ^ 4 - 3 * (φ⁻¹) ^ 2 + 1 = 0 ∧ (φ⁻¹) ^ 2 - (φ ^ 3 - 2) * φ⁻¹ + 1 = 0 := by
  constructor
  · field_simp
    linear_combination (φ ^ 2 + φ - 1) * h
  · field_simp
    linear_combination (-(φ ^ 2 + φ + 1)) * h

/-- Golden atom
      trace u + 1/u, square = 5 -/
theorem golden_trace {K : Type*} [Field K] (φ : K) (hφ : φ ≠ 0) (h : φ ^ 2 = φ + 1) :
    (φ⁻¹ + φ) ^ 2 = 5 := by
  field_simp
  linear_combination (φ ^ 2 + φ - 1) * h

/-- Fine's atom -1/2, tail (2, 1)
      multiplier -1/2: root, 2u^2 + 5u + 2 = (2u + 1)(u + 2)
      quadratic not monic -/
theorem fine_multiplier : (2 : ℚ) * (-1 / 2) ^ 2 + 5 * (-1 / 2) + 2 = 0 := by
  norm_num

/-! ## I. radial step: Laguerre J-fraction, alpha_k = 2k + a + 1, beta_k = k (k + a) -/

/-- band's bottom z = 0: discriminant 4k + (a + 1)^2 > 0, every k > 0: hyperbolic -/
theorem radial_disc (k a : ℚ) : (2 * k + a + 1) ^ 2 - 4 * k * (k + a) = 4 * k + (a + 1) ^ 2
    ∧ (0 < k → 0 < 4 * k + (a + 1) ^ 2) := by
  exact ⟨by ring, fun hk => by positivity⟩

/-- 2k(k + a) - k(2k + a + 1 - z) = k(a - 1 + z)
      zero: a = 1, z = 0 -/
theorem radial_stationary (k a z : ℚ) :
    2 * k * (k + a) - k * (2 * k + a + 1 - z) = k * (a - 1 + z) := by
  ring

/-- a = 1: multiplier u = (s − 1)/r, s² = k + 1, r² = k: (s − 1)² + r² = 2s(s − 1) -/
theorem radial_trace {R : Type*} [CommRing R] (k s r : R) (hs : s ^ 2 = k + 1) (hr : r ^ 2 = k) :
    (s - 1) ^ 2 + r ^ 2 = 2 * s * (s - 1) := by
  linear_combination hr - hs

/-! ## D. Cone kappa^2 = gamma^2 + w^2, Dirac's reading (w = Z alpha); boost, cone -/

/-- boost eps = (kappa + gamma)/w has trace 2 kappa / w: large trace -/
theorem cone_trace {K : Type*} [Field K] (κ γ w : K) (hw : w ≠ 0) (hk : κ + γ ≠ 0) (h : κ ^ 2 = γ ^ 2 + w ^ 2) :
    (κ + γ) / w + w / (κ + γ) = 2 * κ / w := by
  field_simp
  linear_combination (-1 : K) * h

/-- gap ratio (kappa + gamma)/(kappa - gamma) = boost's square -/
theorem cone_gap {K : Type*} [Field K] (κ γ w : K) (hw : w ≠ 0) (hm : κ - γ ≠ 0) (h : κ ^ 2 = γ ^ 2 + w ^ 2) :
    (κ + γ) / (κ - γ) = ((κ + γ) / w) ^ 2 := by
  field_simp
  linear_combination (-(κ + γ)) * h

/-- Square's trace
      eps + eps^-1 = T gives eps^2 + eps^-2 = T^2 - 2 -/
theorem trace_sq {K : Type*} [Field K] (ε T : K) (hε : ε ≠ 0) (h : ε + ε⁻¹ = T) :
    ε ^ 2 + (ε ^ 2)⁻¹ = T ^ 2 - 2 := by
  rw [← h]
  field_simp
  ring

/-- [m + 1; (1, m)]'s period matrix T^1 J T^m J, period (1, m): trace m + 2, determinant 1 -/
theorem period_matrix (m : ℤ) :
    (M2.mul (Q 1) (Q m)).tr = m + 2 ∧
    (M2.mul (Q 1) (Q m)).det = 1 := by
  constructor
  · simp only [Q, M2.mul, M2.tr]; ring
  · simp only [Q, M2.mul, M2.det]; ring

/-- kappa = 1, w = 1/N: gap ratio's trace (2N)^2 - 2 = [4N^2 - 3; (1, 4N^2 - 4)]'s period matrix T^1 J T^(4N^2 - 4) J's trace -/
theorem large_trace (N : ℤ) :
    (M2.mul (Q 1) (Q (4 * N ^ 2 - 4))).tr = (2 * N) ^ 2 - 2 := by
  rw [(period_matrix _).1]
  ring

/-! ## F. Every Dirac level (n_r, kappa) = rational curve -/

/-- gamma = (u^2 - n_r^2 - kappa^2)/(2 n_r): (n_r + gamma)^2 + (kappa^2 - gamma^2) = u^2 -/
theorem level_rational (nr κ u : ℚ) (h : nr ≠ 0) :
    (nr + (u ^ 2 - nr ^ 2 - κ ^ 2) / (2 * nr)) ^ 2
      + (κ ^ 2 - ((u ^ 2 - nr ^ 2 - κ ^ 2) / (2 * nr)) ^ 2) = u ^ 2 := by
  field_simp
  ring

/-- s = (n_r + gamma)/u: s^2 (1 + t/(n_r + gamma)^2) = 1, t = kappa^2 - gamma^2: Dirac's level reading -/
theorem level_s (nr κ u γ : ℚ) (hu : u ≠ 0) (hg : nr + γ ≠ 0) (key : (nr + γ) ^ 2 + (κ ^ 2 - γ ^ 2) = u ^ 2) :
    ((nr + γ) / u) ^ 2 * (1 + (κ ^ 2 - γ ^ 2) / (nr + γ) ^ 2) = 1 := by
  field_simp
  linear_combination key

/-! # Spinor lock (m, n): spinor (a, b), a² + b² = p
      square = flagpole (a² - b², 2ab; p)
      lock = prime spinors' product
      1/α = (m² + n²)/(2mn) -/

/-- Gaussian integers, pairs
      angles add, norms multiply -/
def gmul (u v : ℤ × ℤ) : ℤ × ℤ := (u.1 * v.1 - u.2 * v.2, u.1 * v.2 + u.2 * v.1)

/-- lock (m, n)'s coupling
      α = 2mn/(m² + n²) -/
def coupling (m n : ℕ) : ℚ := 2 * m * n / (m ^ 2 + n ^ 2)

/-- t = 1: loop's rule y = (α/2)(1 + y²), every lock (m, n), y = n/m, α/2 = mn/(m² + n²) -/
theorem loop_rule (m n : ℚ) (hm : m ≠ 0) (hs : m ^ 2 + n ^ 2 ≠ 0) :
    n / m = m * n / (m ^ 2 + n ^ 2) * (1 + (n / m) ^ 2) := by
  field_simp

/-- Euclid's remainders, Hermite–Serret's stop
      first remainder, square ≤ p, next remainder kept -/
def descend : ℕ → ℕ → ℕ → ℕ → ℕ × ℕ
  | 0, a, b, _ => (b, a % b)
  | f + 1, a, b, p => if p < b * b then descend f b (a % b) p else (b, a % b)

/-- b ^ e mod m
      square, multiply; fuel = e's bits -/
def powMod : ℕ → ℕ → ℕ → ℕ → ℕ
  | 0, _, _, m => 1 % m
  | f + 1, b, e, m =>
    if e = 0 then 1 % m
    else if e % 2 = 1 then b * powMod f (b * b % m) (e / 2) m % m
    else powMod f (b * b % m) (e / 2) m

/-- first c ≥ start: c ^ ((p - 1)/2) ≡ -1 (p)
      Euler's criterion -/
def nonResidue : ℕ → ℕ → ℕ → ℕ
  | 0, _, c => c
  | f + 1, p, c => if powMod 64 c ((p - 1) / 2) p = p - 1 then c else nonResidue f p (c + 1)

/-- r² ≡ -1 (p)
      r = first non-residue ^ ((p - 1)/4) mod p -/
def rootNegOne (p : ℕ) : ℕ := powMod 64 (nonResidue 64 p 2) ((p - 1) / 4) p

/-- spinor (a, b), a² + b² = p
      2: (1, 1)
      odd p: Euclid (p, rootNegOne p), Hermite–Serret's stop -/
def spinorOf (p : ℕ) : ℕ × ℕ := if p = 2 then (1, 1) else descend 40 p (rootNegOne p) p

/-- spinor, Gaussian pair -/
def spinorZ (p : ℕ) : ℤ × ℤ := ((spinorOf p).1, (spinorOf p).2)

/-- spinor's conjugate, Gaussian pair -/
def spinorConj (p : ℕ) : ℤ × ℤ := ((spinorOf p).1, -((spinorOf p).2 : ℤ))

/-- Gaussian product, list
      start (1, 0) -/
def gprod (l : List (ℤ × ℤ)) : ℤ × ℤ := l.foldl gmul (1, 0)

/-- n's prime factors = l
      product n, entries prime, ascending -/
theorem primeFactorsList_of {n : ℕ} {l : List ℕ} (h₁ : l.prod = n) (h₂ : l.Forall Nat.Prime)
    (h₃ : l.SortedLE) : n.primeFactorsList = l :=
  ((Nat.primeFactorsList_unique h₁ (List.forall_iff_forall_mem.1 h₂)).eq_of_sortedLE h₃
    (Nat.primeFactorsList_sorted n)).symm

/-! # Unit, edge, self-recoil: units 1 = (1, 0), i = (0, 1); i · (m, n) = (-n, m), quarter turn -/

/-- unit i, pair
      i * (m, n) = (-n, m), quarter turn, every m, n -/
theorem quarter_turn (m n : ℤ) : gmul (0, 1) (m, n) = (-n, m) := by simp [gmul]

/-- units
      i times unit lock (1, 0) is (0, 1)
      i squared is -1
      four quarter turns return (1, 0) -/
theorem unit_i : gmul (0, 1) (1, 0) = (0, 1) ∧ gmul (0, 1) (0, 1) = (-1, 0) ∧
    gmul (0, 1) (gmul (0, 1) (gmul (0, 1) (gmul (0, 1) (1, 0)))) = (1, 0) := by decide

/-- edge lock (1, 1)
      α = 1
      tail step's discriminant (z − 2)² − 4 = 0, z = 4/α² = 4 -/
theorem edge_lock :
    coupling 1 1 = 1 ∧
    (4 / coupling 1 1 ^ 2 - 2) ^ 2 - 4 = 0 := by norm_num [coupling]

/-- self-recoil lock (2, 1)
      α = 4/5, s·C(s²/4) = 1, C = 5/4 = 1 + u·C², u = s²/4 -/
theorem recoil_lock : coupling 2 1 = 4 / 5 ∧ (5 / 4 : ℚ) = 1 + coupling 2 1 ^ 2 / 4 * (5 / 4) ^ 2 ∧
    coupling 2 1 * (5 / 4) = 1 := by norm_num [coupling]

/-! # Candidate -/

/-- coupling = word's downstream reading: 1/α = (m² + n²)/(2mn) = 662194096285/4832263787, cross-multiplied -/
theorem node_inv_frac :
    (1150813 ^ 2 + 4199 ^ 2) * 4832263787 = 2 * 1150813 * 4199 * 662194096285 := by decide

/-- 1/α's word
      20 partial quotients -/
theorem node_inv_word : euclidWord 30 662194096285 4832263787 =
    [137, 27, 1, 3, 1, 1, 18, 1, 1, 1, 2, 5, 1, 2, 247, 1, 4, 1, 1, 2] := by decide

/-- Node squared, Z[i]
      (m + ni)² = (m² − n²) + 2mn·i = 2 * flagpole's legs (662176464684, 4832263787), Pythagorean triple -/
theorem tri_square :
    gmul (1150813, 4199) (1150813, 4199) = (2 * 662176464684, 2 * 4832263787) := by decide

/-- Flagpole's legs, 1/α's numerator
      1 − α² = (662176464684/662194096285)²
      (1 − t)·y² = 1, t = α² (central binomials' equation): root 662194096285/662176464684 -/
theorem lor_pythagoras :
    (662194096285 : ℕ) ^ 2 = 662176464684 ^ 2 + 4832263787 ^ 2 := by decide

/-- binding + inverse Lorentz factor = 1: 17631601 + 662176464684 = 662194096285, 17631601 = 4199² -/
theorem bind_sum :
    17631601 + 662176464684 = 662194096285 ∧
    (4199 : ℕ) ^ 2 = 17631601 := by decide

/-! # Selection rule: lock's word
      Brahmagupta's product
      Hermite–Serret: Euclid (P, r), r² ≡ −1 (P), stop: remainder < √P -/

/-- lock (1150813, 4199), Euclid's division
      274 word, remainder 0 -/
theorem node_word :
    euclidWord 20 1150813 4199 = [274, 14, 1, 1, 1, 2, 2, 2, 1, 1, 2] := by decide

/-- fold = Euclid's division, lock (1150813, 4199): letters' shift runs' lengths = quotients, each run: one crease next -/
theorem node_fold :
    foldLetters 400 1150813 4199 = SunyaAxiom.tj [274, 14, 1, 1, 1, 2, 2, 2, 1, 1, 2] := by
  decide +kernel

/-- lock (1150813, 4199) = Axiom Ś's word, given 1/0 -/
theorem node_given :
    SunyaAxiom.Pair.word ([274, 14, 1, 1, 1, 2, 2, 2, 1, 1, 2] : List ℕ) = (1150813, 4199) := by decide

/-- 1/α's 20 letters = Axiom Ś's word, given 1/0: (662194096285, 4832263787) -/
theorem node_inv_given :
    SunyaAxiom.Pair.word ([137, 27, 1, 3, 1, 1, 18, 1, 1, 1, 2, 5, 1, 2, 247, 1, 4, 1, 1, 2] : List ℕ)
      = (662194096285, 4832263787) := by decide

/-- Brahmagupta
      lock is edge (1, 1) times self-recoil (2, 1) times one prime spinor -/
theorem node_factors :
    gprod [spinorZ 2, spinorZ 5, spinorZ 132438819257, (0, -1)] = (1150813, 4199) := by decide +kernel

/-- Spinor divides spinor
      lock * (1, 3)'s conjugate = 10 * prime spinor => remainder 0 -/
theorem node_divides :
    gmul (1150813, 4199) (gprod [spinorConj 2, spinorConj 5]) =
      gmul (10, 0) (gmul (0, -1) (spinorZ 132438819257)) := by decide +kernel

/-- norms
      lock: 2 · 5 · P -/
theorem node_norm :
    (1150813 : ℕ) ^ 2 + 4199 ^ 2 = 2 * 5 * 132438819257 := by decide

/-- norms
      prime spinor: P -/
theorem spinor_norm : (344824 : ℕ) ^ 2 + 116341 ^ 2 = 132438819257 := by decide

/-- rootNegOne P
      r² + 1 ≡ 0 (P) -/
theorem sqrt_neg_one :
    (rootNegOne 132438819257 ^ 2 + 1) % 132438819257 = 0 := by
  decide +kernel

/-- Euclid (P, r), stop
      remainder < √P: prime spinor, norm alone -/
theorem hermite_serret :
    spinorOf 132438819257 = (344824, 116341) := by decide +kernel

/-! # Lock descent: window's lock = least window fraction, one galloped Stern-Brocot descent
* side p q: -1: p/q < window; 1: p/q > window; 0: p/q ∈ window
* ends a/b < c/d adjacent: b·c = a·d + 1; mediant (a + c)/(b + d)
* mediant ∈ window: stop; mediant < window: left end moves; mediant > window: right end moves
* run, one direction: galloped (doubling, halving); run k: 2 log k tests -/

/-- halving
      P lo => P result -/
def halve (P : ℕ → Bool) : ℕ → ℕ → ℕ → ℕ
  | 0, lo, _ => lo
  | f + 1, lo, hi =>
    if hi ≤ lo + 1 then lo
    else if P ((lo + hi) / 2) then halve P f ((lo + hi) / 2) hi else halve P f lo ((lo + hi) / 2)

/-- gallop
      k doubled, P k true
      halving next
      P lo => P result -/
def gallop (P : ℕ → Bool) : ℕ → ℕ → ℕ
  | 0, lo => lo
  | f + 1, lo => if P (2 * lo) then gallop P f (2 * lo) else halve P f lo (2 * lo)

/-- Tree descent
      fuel, left end a/b, right end c/d
      mediant side 0 | fuel 0: mediant
      side < 0: left end galloped rightward
      side > 0: right end galloped leftward -/
def treeDescend (side : ℕ → ℕ → Int) : ℕ → ℕ × ℕ → ℕ × ℕ → ℕ × ℕ
  | 0, (a, b), (c, d) => (a + c, b + d)
  | f + 1, (a, b), (c, d) =>
    if side (a + c) (b + d) = 0 then (a + c, b + d)
    else if side (a + c) (b + d) < 0 then
      let k := gallop (fun k ↦ decide (side (a + k * c) (b + k * d) < 0)) f 1
      treeDescend side f (a + k * c, b + k * d) (c, d)
    else
      let k := gallop (fun k ↦ decide (0 < side (c + k * a) (d + k * b))) f 1
      treeDescend side f (a, b) (c + k * a, d + k * b)

/-- window's fractions p/q
      q > 0, p/q ≥ a/b, side 0 -/
def windowFrom (side : ℕ → ℕ → Int) (a b : ℕ) : Set (ℕ × ℕ) :=
  {x | 0 < x.2 ∧ a * x.2 ≤ x.1 * b ∧ side x.1 x.2 = 0}

/-- halving keeps P -/
theorem halve_holds (P : ℕ → Bool) (f lo hi : ℕ) (h : P lo) :
    P (halve P f lo hi) := by
  induction f generalizing lo hi with
  | zero => exact h
  | succ f ih =>
    simp only [halve]
    split_ifs with h1 h2
    exacts [h, ih _ _ h2, ih _ _ h]

/-- gallop keeps P -/
theorem gallop_holds (P : ℕ → Bool) (f lo : ℕ) (h : P lo) :
    P (gallop P f lo) := by
  induction f generalizing lo with
  | zero => exact h
  | succ f ih =>
    simp only [gallop]
    split_ifs with h1
    exacts [ih _ h1, halve_holds P f lo _ h]

/-- adjacent ends b·c = a·d + 1, a/b < p/q < c/d: b + d ≤ q, a + c ≤ p
* q = b·(c·q - p·d) + d·(p·b - a·q), p = c·(p·b - a·q) + a·(c·q - p·d); each bracket ≥ 1 -/
theorem mediant_le {a b c d p q : ℕ} (hadj : b * c = a * d + 1) (hl : a * q < p * b) (hr : p * d < c * q) :
    b + d ≤ q ∧ a + c ≤ p := by
  have hl' : a * q + 1 ≤ p * b := hl
  have hr' : p * d + 1 ≤ c * q := hr
  constructor
  · nlinarith [Nat.mul_le_mul_left b hr', Nat.mul_le_mul_left d hl', congrArg (HMul.hMul q) hadj]
  · nlinarith [Nat.mul_le_mul_left c hl', Nat.mul_le_mul_left a hr', congrArg (HMul.hMul p) hadj]

/-- u < v ≤ w, cross products, w's denominator positive: u < w -/
theorem cross_lt_le {un ud vn vd wn wd : ℕ} (hw : 0 < wd) (h1 : un * vd < vn * ud) (h2 : vn * wd ≤ wn * vd) :
    un * wd < wn * ud :=
  Nat.lt_of_mul_lt_mul_right (a := vd)
    (by nlinarith [Nat.mul_lt_mul_of_pos_right h1 hw, Nat.mul_le_mul_right ud h2])

/-- u ≤ v < w, cross products, u's denominator positive: u < w -/
theorem cross_le_lt {un ud vn vd wn wd : ℕ} (hu : 0 < ud) (h1 : un * vd ≤ vn * ud) (h2 : vn * wd < wn * vd) :
    un * wd < wn * ud :=
  Nat.lt_of_mul_lt_mul_right (a := vd)
    (by nlinarith [Nat.mul_le_mul_right wd h1, Nat.mul_lt_mul_of_pos_right h2 hu])

/-- left end ≥ a₀/b₀, ends adjacent: right end ≥ a₀/b₀ -/
theorem right_end_ge {a₀ b₀ a b c d : ℕ} (hadj : b * c = a * d + 1) (hb : 0 < b) (hreg : a₀ * b ≤ a * b₀) :
    a₀ * d ≤ c * b₀ := by
  have e : b * c * b₀ = (a * d + 1) * b₀ := by rw [hadj]
  exact Nat.le_of_mul_le_mul_left (by nlinarith [Nat.mul_le_mul_left d hreg]) hb

/-- ends adjacent, left end ≥ a₀/b₀, < window
      right end 1/0 | > window
      mediant ∈ window: mediant = least window fraction -/
theorem mediant_isLeast (side : ℕ → ℕ → Int) {a₀ b₀ a b c d : ℕ}
    (hmono : ∀ p q p' q', 0 < q → 0 < q' → a₀ * q ≤ p * b₀ → p * q' ≤ p' * q → side p q ≤ side p' q')
    (hadj : b * c = a * d + 1) (hb : 0 < b) (hreg : a₀ * b ≤ a * b₀) (hl : side a b < 0)
    (hr : d = 0 ∨ 0 < side c d) (hin : side (a + c) (b + d) = 0) :
    IsLeast (windowFrom side a₀ b₀) (a + c, b + d) := by
  have hcd := right_end_ge hadj hb hreg
  refine ⟨⟨show 0 < b + d by omega, show a₀ * (b + d) ≤ (a + c) * b₀ by nlinarith, hin⟩, ?_⟩
  rintro x ⟨hq, hpq, hs⟩
  have h1 : a * x.2 < x.1 * b := not_le.mp fun h1 ↦ by have := hmono x.1 x.2 a b hq hb hpq h1; omega
  have h2 : x.1 * d < c * x.2 := by
    rcases Nat.eq_zero_or_pos d with rfl | hd
    · have hc : 0 < c := Nat.pos_of_ne_zero (by rintro rfl; simp at hadj)
      simpa using Nat.mul_pos hc hq
    · rcases hr with hr | hr
      · omega
      · exact not_le.mp fun h2 ↦ by have := hmono c d x.1 x.2 hd hq hcd h2; omega
  obtain ⟨e1, e2⟩ := mediant_le hadj h1 h2
  exact Prod.le_def.mpr ⟨e2, e1⟩

/-- descent's result, side 0: least window fraction (numerator, denominator), p/q ≥ a₀/b₀
* side monotone, p/q ≥ a₀/b₀; ends adjacent; left end ≥ a₀/b₀, < window; right end 1/0 | > window -/
theorem treeDescend_isLeast (side : ℕ → ℕ → Int) {a₀ b₀ : ℕ}
    (hmono : ∀ p q p' q', 0 < q → 0 < q' → a₀ * q ≤ p * b₀ → p * q' ≤ p' * q → side p q ≤ side p' q')
    (fuel a b c d m n : ℕ) (hadj : b * c = a * d + 1) (hb : 0 < b) (hreg : a₀ * b ≤ a * b₀)
    (hl : side a b < 0) (hr : d = 0 ∨ 0 < side c d) (h : treeDescend side fuel (a, b) (c, d) = (m, n))
    (hin : side m n = 0) : IsLeast (windowFrom side a₀ b₀) (m, n) := by
  induction fuel generalizing a b c d with
  | zero =>
    simp only [treeDescend, Prod.mk.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    exact mediant_isLeast side hmono hadj hb hreg hl hr hin
  | succ f ih =>
    simp only [treeDescend] at h
    split_ifs at h with h0 hneg
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      exact mediant_isLeast side hmono hadj hb hreg hl hr hin
    · have h1 : side (a + 1 * c) (b + 1 * d) < 0 := by rwa [one_mul, one_mul]
      have hk := gallop_holds (fun k ↦ decide (side (a + k * c) (b + k * d) < 0)) f 1 (decide_eq_true h1)
      generalize gallop (fun k ↦ decide (side (a + k * c) (b + k * d) < 0)) f 1 = k at hk h
      simp only [decide_eq_true_eq] at hk
      have hcd := right_end_ge hadj hb hreg
      exact ih (a + k * c) (b + k * d) c d (by rw [Nat.add_mul, hadj]; ring)
        (lt_of_lt_of_le hb (Nat.le_add_right _ _)) (by nlinarith [Nat.mul_le_mul_left k hcd]) hk hr h
    · have h1 : 0 < side (c + 1 * a) (d + 1 * b) := by
        rw [one_mul, one_mul, Nat.add_comm c, Nat.add_comm d]; omega
      have hk := gallop_holds (fun k ↦ decide (0 < side (c + k * a) (d + k * b))) f 1 (decide_eq_true h1)
      generalize gallop (fun k ↦ decide (0 < side (c + k * a) (d + k * b))) f 1 = k at hk h
      simp only [decide_eq_true_eq] at hk
      exact ih a b (c + k * a) (d + k * b) (by rw [Nat.mul_add, hadj]; ring) hb hreg hl (Or.inr hk) h

/-! ## Four families' sides; x = p/q; window ends lo, hi: ℕ pairs; cross products -/

/-- ratio
      x
      -1: x < lo
      1: hi < x -/
def ratioSide (lo hi : ℕ × ℕ) (p q : ℕ) : Int :=
  if p * lo.2 < lo.1 * q then -1 else if hi.1 * q < p * hi.2 then 1 else 0

/-- angle
      sin²θ = q²/(p² + q²), x = cot θ
      -1: hi < sin²θ
      1: sin²θ < lo -/
def angleSide (lo hi : ℕ × ℕ) (p q : ℕ) : Int :=
  if hi.1 * (p * p + q * q) < q * q * hi.2 then -1
  else if q * q * lo.2 < lo.1 * (p * p + q * q) then 1 else 0

/-- Z pole
      sin²θ_eff = (p - q)/(4p)
      1: hi < sin²θ_eff
      -1: sin²θ_eff < lo -/
def zpoleSide (lo hi : ℕ × ℕ) (p q : ℕ) : Int :=
  if hi.1 * (4 * p) + q * hi.2 < p * hi.2 then 1
  else if p * lo.2 < lo.1 * (4 * p) + q * lo.2 then -1 else 0

/-- coupling⁴
      (2pq)⁴/(p² + q²)⁴, x ≥ 1
      -1: hi < coupling⁴
      1: coupling⁴ < lo -/
def couplingSide (lo hi : ℕ × ℕ) (p q : ℕ) : Int :=
  if hi.1 * (p * p + q * q) ^ 4 < (2 * p * q) ^ 4 * hi.2 then -1
  else if (2 * p * q) ^ 4 * lo.2 < lo.1 * (p * p + q * q) ^ 4 then 1 else 0

/-- Two tests, low test first
      low test closed downward, high test closed upward => monotone -/
theorem low_first_le {L L' H H' : Prop} [Decidable L] [Decidable L'] [Decidable H] [Decidable H']
    (hL : L' → L) (hH : H → H') :
    (if L then -1 else if H then 1 else 0 : Int) ≤ if L' then -1 else if H' then 1 else 0 := by
  split_ifs <;> first | omega | tauto

/-- Two tests, high test first
      low test closed downward, high test closed upward => monotone -/
theorem high_first_le {L L' H H' : Prop} [Decidable L] [Decidable L'] [Decidable H] [Decidable H']
    (hL : L' → L) (hH : H → H') :
    (if H then 1 else if L then -1 else 0 : Int) ≤ if H' then 1 else if L' then -1 else 0 := by
  split_ifs <;> first | omega | tauto

/-- ratio
      side monotone, every window -/
theorem ratioSide_mono (lo hi : ℕ × ℕ) {p q p' q' : ℕ} (hq : 0 < q) (hq' : 0 < q') (h : p * q' ≤ p' * q) :
    ratioSide lo hi p q ≤ ratioSide lo hi p' q' := by
  unfold ratioSide
  exact low_first_le (fun h' ↦ cross_le_lt hq h h') (fun h' ↦ cross_lt_le hq' h' h)

/-- angle
      sin²θ antitone
      side monotone, every window -/
theorem angleSide_mono (lo hi : ℕ × ℕ) {p q p' q' : ℕ} (hq : 0 < q) (hq' : 0 < q') (h : p * q' ≤ p' * q) :
    angleSide lo hi p q ≤ angleSide lo hi p' q' := by
  have hv : q' * q' * (p * p + q * q) ≤ q * q * (p' * p' + q' * q') := by nlinarith [Nat.mul_le_mul h h]
  have h0 : 0 < p * p + q * q := by positivity
  have h0' : 0 < p' * p' + q' * q' := by positivity
  unfold angleSide
  exact low_first_le (fun h' ↦ cross_lt_le h0 h' hv) (fun h' ↦ cross_le_lt h0' hv h')

/-- Z pole
      sin²θ_eff monotone
      side monotone, lo's denominator positive -/
theorem zpoleSide_mono (lo hi : ℕ × ℕ) (hlo : 0 < lo.2) {p q p' q' : ℕ} (hq : 0 < q) (hq' : 0 < q')
    (h : p * q' ≤ p' * q) : zpoleSide lo hi p q ≤ zpoleSide lo hi p' q' := by
  unfold zpoleSide
  refine high_first_le (fun L ↦ ?_) (fun H ↦ ?_)
  · rcases Nat.eq_zero_or_pos p with rfl | hp
    · simpa using Nat.mul_pos hq hlo
    exact Nat.lt_of_mul_lt_mul_left (a := p')
      (by nlinarith [Nat.mul_lt_mul_of_pos_left L hp, Nat.mul_le_mul_right lo.2 h])
  · have hp : 0 < p := Nat.pos_of_ne_zero (by rintro rfl; simp at H)
    have hp' : 0 < p' := Nat.pos_of_ne_zero (by rintro rfl; nlinarith [Nat.mul_pos hp hq'])
    exact Nat.lt_of_mul_lt_mul_left (a := p)
      (by nlinarith [Nat.mul_lt_mul_of_pos_left H hp', Nat.mul_le_mul_right hi.2 h])

/-- coupling⁴: antitone, x ≥ 1; side monotone, x ≥ 1
* 2pq·(p'² + q'²) - 2p'q'·(p² + q²) = 2·(p·p' - q·q')·(p'·q - p·q') ≥ 0 -/
theorem couplingSide_mono (lo hi : ℕ × ℕ) {p q p' q' : ℕ} (hq : 0 < q) (hq' : 0 < q') (hqp : q ≤ p)
    (h : p * q' ≤ p' * q) : couplingSide lo hi p q ≤ couplingSide lo hi p' q' := by
  have hqp' : q' ≤ p' := Nat.le_of_mul_le_mul_right (by nlinarith [Nat.mul_le_mul_right q' hqp]) hq
  have hw : 2 * p' * q' * (p * p + q * q) ≤ 2 * p * q * (p' * p' + q' * q') := by
    nlinarith [mul_add_mul_le_mul_add_mul (Nat.mul_le_mul hqp hqp') h]
  have hv : (2 * p' * q') ^ 4 * (p * p + q * q) ^ 4 ≤ (2 * p * q) ^ 4 * (p' * p' + q' * q') ^ 4 := by
    rw [← mul_pow, ← mul_pow]
    exact Nat.pow_le_pow_left hw 4
  have h0 : 0 < (p * p + q * q) ^ 4 := by positivity
  have h0' : 0 < (p' * p' + q' * q') ^ 4 := by positivity
  unfold couplingSide
  exact low_first_le (fun h' ↦ cross_lt_le h0 h' hv) (fun h' ↦ cross_le_lt h0' hv h')

/-- ratio window, lo > 0: descent 0/1, 1/0 = (m, n), side 0 => least window fraction -/
theorem ratio_least (lo hi : ℕ × ℕ) (hlo : 0 < lo.1) {f m n : ℕ}
    (h : treeDescend (ratioSide lo hi) f (0, 1) (1, 0) = (m, n)) (hin : ratioSide lo hi m n = 0) :
    treeDescend (ratioSide lo hi) f (0, 1) (1, 0) = (m, n) ∧
      IsLeast (windowFrom (ratioSide lo hi) 0 1) (m, n) :=
  ⟨h, treeDescend_isLeast _ (fun _ _ _ _ hq hq' _ h ↦ ratioSide_mono lo hi hq hq' h) f 0 1 1 0 m n rfl
    one_pos le_rfl (by unfold ratioSide; split_ifs <;> simp_all) (Or.inl rfl) h hin⟩

/-- angle window, hi < 1: descent 0/1, 1/0 = (m, n), side 0 => least window fraction -/
theorem angle_least (lo hi : ℕ × ℕ) (hhi : hi.1 < hi.2) {f m n : ℕ}
    (h : treeDescend (angleSide lo hi) f (0, 1) (1, 0) = (m, n)) (hin : angleSide lo hi m n = 0) :
    treeDescend (angleSide lo hi) f (0, 1) (1, 0) = (m, n) ∧
      IsLeast (windowFrom (angleSide lo hi) 0 1) (m, n) :=
  ⟨h, treeDescend_isLeast _ (fun _ _ _ _ hq hq' _ h ↦ angleSide_mono lo hi hq hq' h) f 0 1 1 0 m n rfl
    one_pos le_rfl (by unfold angleSide; split_ifs <;> simp_all) (Or.inl rfl) h hin⟩

/-- Z pole window, lo's denominator positive
      descent 0/1, 1/0 = (m, n), side 0 => least window fraction -/
theorem zpole_least (lo hi : ℕ × ℕ) (hlo : 0 < lo.2) {f m n : ℕ}
    (h : treeDescend (zpoleSide lo hi) f (0, 1) (1, 0) = (m, n)) (hin : zpoleSide lo hi m n = 0) :
    treeDescend (zpoleSide lo hi) f (0, 1) (1, 0) = (m, n) ∧
      IsLeast (windowFrom (zpoleSide lo hi) 0 1) (m, n) :=
  ⟨h, treeDescend_isLeast _ (fun _ _ _ _ hq hq' _ h ↦ zpoleSide_mono lo hi hlo hq hq' h) f 0 1 1 0 m n rfl
    one_pos le_rfl (by unfold zpoleSide; split_ifs <;> simp_all) (Or.inl rfl) h hin⟩

/-- coupling⁴ window, hi < 1: descent 1/1, 1/0 = (m, n), side 0 => least window fraction, x ≥ 1 -/
theorem coupling_least (lo hi : ℕ × ℕ) (hhi : hi.1 < hi.2) {f m n : ℕ}
    (h : treeDescend (couplingSide lo hi) f (1, 1) (1, 0) = (m, n)) (hin : couplingSide lo hi m n = 0) :
    treeDescend (couplingSide lo hi) f (1, 1) (1, 0) = (m, n) ∧
      IsLeast (windowFrom (couplingSide lo hi) 1 1) (m, n) :=
  ⟨h, treeDescend_isLeast _ (fun _ _ _ _ hq hq' hr h ↦ couplingSide_mono lo hi hq hq' (by simpa using hr) h)
    f 1 1 1 0 m n rfl one_pos le_rfl (by unfold couplingSide; split_ifs <;> simp_all <;> omega) (Or.inl rfl) h hin⟩

/-! ## Joint rule: window's locks, p·q ≤ h, height order; first, second condition held -/

/-- every reduced p/q ∈ window, q ≥ 1, p·q ≤ h
      order: p·q, p -/
def locksInside (side : ℕ → ℕ → Int) (h : ℕ) : List (ℕ × ℕ) :=
  List.insertionSort (fun x y ↦ x.1 * x.2 < y.1 * y.2 ∨ x.1 * x.2 = y.1 * y.2 ∧ x.1 ≤ y.1)
    ((List.range' 1 h).flatMap fun q ↦ (List.range (h / q + 1)).filterMap fun p ↦
      if side p q = 0 ∧ Nat.gcd p q = 1 then some (p, q) else none)

/-- Z pole's joint rule
      sl ≤ (p - q)/(4p) - vm ≤ sh, cross products
      vm: MS-bar lock's sin²θ -/
def zShiftHolds (vm sl sh : ℕ × ℕ) (x : ℕ × ℕ) : Bool :=
  decide (sl.1 * (4 * x.1 * vm.2) + (4 * x.1 * vm.1 + x.2 * vm.2) * sl.2 ≤ x.1 * vm.2 * sl.2) &&
    decide (x.1 * vm.2 * sh.2 ≤ sh.1 * (4 * x.1 * vm.2) + (4 * x.1 * vm.1 + x.2 * vm.2) * sh.2)

end AlphaRoutes

/-! # Axiom Verification Report: every theorem's axioms ⊆ {`propext`, `Classical.choice`, `Quot.sound`}
      one line each theorem -/

open Lean Elab Command in
/-- Axiom report
      `#print axioms` each theorem, alias: current file, declaration order
      skipped: internal names, Lean's generated names, structure fields -/
elab "#axiom_report" : command => do
  let env ← getEnv
  let gen (n : Name) : Bool := n.isInternal || match n with
    | .str _ s => s == "eq_def" || s == "eq_unfold"
        || (s.startsWith "eq_" && s.length > 3 && (s.drop 3).all Char.isDigit)
        || s == "induct" || s == "fun_cases" || s == "mutual_induct"
        || s.startsWith "match_" || s.startsWith "proof_"
        || s == "inj" || s == "injEq" || s == "sizeOf_spec" || s == "ext" || s == "ext_iff"
    | _ => false
  let mut found : Array (Nat × Nat × String × Name) := #[]
  for (n, ci) in env.constants.map₂.toList do
    if ci matches .thmInfo _ && !gen n && (env.getProjectionFnInfo? n).isNone then
      if let some r ← findDeclarationRanges? n then
        found := found.push (r.range.pos.line, r.range.pos.column, n.toString, n)
  let order := found.qsort fun (l, c, s, _) (l', c', s', _) =>
    l < l' || (l == l' && (c < c' || (c == c' && s < s')))
  for (_, _, _, n) in order do
    elabCommand (← `(command| #print axioms $(mkCIdent n)))

#axiom_report
