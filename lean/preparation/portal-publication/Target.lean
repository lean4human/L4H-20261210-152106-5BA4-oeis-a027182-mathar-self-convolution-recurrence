import Mathlib

open scoped BigOperators

def matharA027182_t (n k : ℕ) : ℕ :=
  Nat.choose (n + 2) (k + 1) + Nat.choose (n + 1) k +
    Nat.choose (n + 1) (k + 1) + Nat.choose n k

def matharA027182_T (n k : ℕ) : ℕ :=
  matharA027182_t n k - matharA027182_t 0 0 + 1

noncomputable def matharA027182_g (n : ℕ) : Polynomial ℕ :=
  ∑ k ∈ Finset.range (n + 1), Polynomial.C (matharA027182_T n k) * Polynomial.X ^ k

noncomputable def matharA027182_a (n : ℕ) : ℕ :=
  (matharA027182_g n ^ 2).coeff n

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 6 ≤ n →
    2 * ((n : ℤ) + 2) * (matharA027182_a n : ℤ)
      + (-17 * (n : ℤ) - 23) * (matharA027182_a (n - 1) : ℤ)
      + (47 * (n : ℤ) + 36) * (matharA027182_a (n - 2) : ℤ)
      + 2 * (-22 * (n : ℤ) - 17) * (matharA027182_a (n - 3) : ℤ)
      + 4 * (-(n : ℤ) + 20) * (matharA027182_a (n - 4) : ℤ)
      + 8 * (2 * (n : ℤ) - 9) * (matharA027182_a (n - 5) : ℤ)
      + 24 * (12 * (n : ℤ) - 47) = 0
