import Mathlib

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 0 < k → ∀ a : ℕ → ℕ,
    let admissible : ℕ → ℕ → Prop := fun n t =>
      a n < t ∧ ∀ i j : ℕ, i < j → j ≤ n → a i + t ≠ 2 * a j
    let comparable : (ℕ → ℝ) → Prop := fun f =>
      ∃ lower upper : ℝ, 0 < lower ∧ 0 < upper ∧
        ∃ N : ℕ, 2 ≤ N ∧ ∀ n : ℕ, N ≤ n →
          lower * f n ≤ (a n : ℝ) ∧ (a n : ℝ) ≤ upper * f n
    a 0 = 0 →
    a 1 = k →
    (∀ n : ℕ, 1 ≤ n →
      admissible n (a (n + 1)) ∧
        ∀ t : ℕ, admissible n t → a (n + 1) ≤ t) →
    comparable (fun n => Real.rpow (n : ℝ) (Real.log 3 / Real.log 2)) ∨
      comparable (fun n => (n : ℝ) ^ 2 / Real.log (n : ℝ))
