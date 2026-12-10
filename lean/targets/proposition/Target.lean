import Mathlib

-- OEIS A320043, first FORMULA (note.tex, eq. (def)):
-- a(n) = sum_{k=1}^{n} (n+1-k)^2 k / gcd(n+1-k,k)^3, n >= 1.
-- Since 1 <= k <= n, the natural subtraction n+1-k is exact, and each
-- quotient is exact (gcd(u,v)^3 divides u^2 v), as noted in the source.
def a320043 (n : ℕ) : ℕ :=
  ∑ k ∈ Finset.Icc 1 n, (n + 1 - k) ^ 2 * k / (Nat.gcd (n + 1 - k) k) ^ 3

def wishpool_target_prop : Prop :=
  ∀ p : ℕ, p.Prime → 5 ≤ p →
    (IsSquare (a320043 (p - 1)) ↔
      ∃ y : ℤ, 1 ≤ y ∧ (p : ℤ) ^ 2 - 12 * y ^ 2 = 1) ∧
    (∀ y : ℤ, 1 ≤ y → (p : ℤ) ^ 2 - 12 * y ^ 2 = 1 →
      (a320043 (p - 1) : ℤ) = ((p : ℤ) * y) ^ 2)
