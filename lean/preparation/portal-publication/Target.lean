import Mathlib.Data.Finset.Prod
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Order.Interval.Finset.Nat

/-- The distinct sums of two different elements of `A`. -/
def nathansonRestrictedDoubleSums (A : Finset ℕ) : Finset ℕ :=
  ((A.product A).filter (fun p => p.1 < p.2)).image (fun p => p.1 + p.2)

/-- Nathanson's uniform polynomial coordinate bound for restricted double sumsets. -/
def wishpool_target_prop : Prop :=
  ∃ c n : ℕ, 0 < c ∧ 0 < n ∧
    ∀ k t : ℕ, 2 ≤ k → 2 * k - 3 ≤ t → t ≤ k.choose 2 →
      ∃ A : Finset ℕ, A.card = k ∧ A ⊆ Finset.Icc 0 (c * k ^ n) ∧
        (nathansonRestrictedDoubleSums A).card = t
