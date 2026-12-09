import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Order.TransfiniteIteration
import Mathlib.SetTheory.Ordinal.Arithmetic
import Mathlib.Logic.Encodable.Basic

universe u

/-- An ordinal is realized if the first fixed stage of iteration from
the least element of a bounded q-hyperconvex T₀ quasi-metric space is that ordinal.
The complete lattice is the specialization order. Compatible indexed families
are represented by their sets of center and radius triples. -/
def AgyingiGaba82.Realized (α : Ordinal.{u}) : Prop :=
  ∃ (X : Type (u + 1)) (L : CompleteLattice X) (d : X → X → ℝ) (T : X → X),
    letI := L
    (∀ x y, 0 ≤ d x y) ∧
    (∃ R : ℝ, ∀ x y, d x y ≤ R) ∧
    (∀ x y, d x y = 0 ↔ x ≤ y) ∧
    (∀ x, d x x = 0) ∧
    (∀ x y z, d x z ≤ d x y + d y z) ∧
    (∀ x y, d x y = 0 → d y x = 0 → x = y) ∧
    (∀ S : Set (X × ℝ × ℝ),
      (∀ p ∈ S, 0 ≤ p.2.1 ∧ 0 ≤ p.2.2) →
      (∀ p ∈ S, ∀ q ∈ S, d p.1 q.1 ≤ p.2.1 + q.2.2) →
      ∃ z : X, ∀ p ∈ S, d p.1 z ≤ p.2.1 ∧ d z p.1 ≤ p.2.2) ∧
    (∀ x y, d (T x) (T y) ≤ d x y) ∧
    (T (transfiniteIterate T α ⊥) = transfiniteIterate T α ⊥) ∧
    (∀ β : Ordinal.{u}, β < α →
      T (transfiniteIterate T β ⊥) ≠ transfiniteIterate T β ⊥)

/-- Problem 8.2: every countable ordinal, including zero, is realized. -/
def wishpool_target_prop : Prop :=
  ∀ α : Ordinal.{u}, Countable (Set.Iio α) → AgyingiGaba82.Realized.{u} α
