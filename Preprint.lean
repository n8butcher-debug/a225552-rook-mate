import Fast.ElevenCheck

/-! Direct corollaries for the published maximum. The proofs of the
inequalities do not assume any of the four checks for the exact formula.
Place this file in the root of Rook_Maximum_Lean_11 after building Fast. -/
namespace KRK.Preprint
open OMA.S_oeis_a225552

theorem target_error {n : ℕ} (hn : 24 < n) :
    target n ≤ a n + 5 ∧ a n ≤ target n + 15 := by
  have := Ten.errors hn
  have := Ten.loss_le n
  omega

theorem lower_linear {n : ℕ} (hn : 24 < n) : 7*n ≤ 3*a n + 23 := by
  have := Ten.errors hn
  unfold Ten.loss target at this
  split_ifs at this <;> omega

theorem upper_linear {n : ℕ} (hn : 24 < n) : 3*a n ≤ 7*n + 38 := by
  have h := (Ten.bounds hn).2
  unfold Ten.ceiling FleetMiddleTop.top at h
  split at h <;> omega

theorem upper_large {n : ℕ} (hn : 58 ≤ n) : 3*a n ≤ 7*n + 27 := by
  have h := (Ten.bounds (n:=n) (by omega)).2
  unfold Ten.ceiling FleetMiddleTop.top at h
  split at h <;> omega

theorem bounded_error {n : ℕ} (hn : 24 < n) :
    -23 ≤ 3*(a n : ℤ) - 7*n ∧ 3*(a n : ℤ) - 7*n ≤ 38 := by
  have := lower_linear hn
  have := upper_linear hn
  omega

theorem bounded_error_large {n : ℕ} (hn : 58 ≤ n) :
    -23 ≤ 3*(a n : ℤ) - 7*n ∧ 3*(a n : ℤ) - 7*n ≤ 27 := by
  have := lower_linear (n:=n) (by omega)
  have := upper_large hn
  omega

/-- Error less than 1/k for the ratio a(n)/n, with denominators cleared.
The two truncated differences sum to the absolute value. -/
theorem ratio_rate {n k : ℕ} (hn : 58 ≤ n) (hk : 9*k < n) :
    ((3*a n - 7*n) + (7*n - 3*a n))*k < 3*n := by
  have h₁ := lower_linear (n:=n) (by omega)
  have h₂ := upper_large hn
  have hd : (3*a n - 7*n) + (7*n - 3*a n) ≤ 27 := by omega
  have hm := Nat.mul_le_mul_right k hd
  omega

theorem ratio_convergence (k : ℕ) (_hk : 0 < k) :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n →
      ((3*a n - 7*n) + (7*n - 3*a n))*k < 3*n := by
  refine ⟨max 58 (9*k+1), ?_⟩
  intro n hn
  exact ratio_rate (by omega) (by omega)

#print axioms ratio_rate
#print axioms ratio_convergence
#print axioms target_error
#print axioms bounded_error
#print axioms bounded_error_large
#check Eleven.from_checks
end KRK.Preprint
