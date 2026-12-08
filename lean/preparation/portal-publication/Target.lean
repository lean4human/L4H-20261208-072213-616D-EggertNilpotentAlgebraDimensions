import Mathlib.FieldTheory.Perfect
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Data.Fin.Basic

universe u v

/-- The ordered product of a tuple with `k + 1` entries. -/
def EggertConjecture.positiveProduct {A : Type v} [Mul A] :
    (k : ℕ) → (Fin (k + 1) → A) → A
  | 0, xs => xs 0
  | k + 1, xs => xs 0 * EggertConjecture.positiveProduct k (fun i => xs i.succ)

/-- The power with `k + 1` factors, defined using only multiplication. -/
def EggertConjecture.positivePower {A : Type v} [Mul A] (x : A) (k : ℕ) : A :=
  EggertConjecture.positiveProduct k (fun _ => x)

/-- Every product of one common positive length vanishes. -/
def EggertConjecture.Nilpotent (A : Type v) [Mul A] [Zero A] : Prop :=
  ∃ k : ℕ, ∀ xs : Fin (k + 1) → A, EggertConjecture.positiveProduct k xs = 0

/-- The span of the values of the power with `k + 1` factors. -/
def EggertConjecture.powerSpan (F : Type u) (A : Type v) [Field F]
    [NonUnitalCommRing A] [Module F A] (k : ℕ) : Submodule F A :=
  Submodule.span F (Set.range fun x : A => EggertConjecture.positivePower x k)

/-- Eggert's dimension inequality in Bergman's Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (F : Type u) [Field F] [CharP F p] [PerfectRing F p]
    (A : Type v) [NonUnitalCommRing A] [Module F A] [IsScalarTower F A A]
    [SMulCommClass F A A] [FiniteDimensional F A],
    EggertConjecture.Nilpotent A →
      p * Module.finrank F (EggertConjecture.powerSpan F A (p - 1)) ≤ Module.finrank F A
