module
public import A225552

/-!
A225552. Review entry point for the multi-module proof by Nathan Butcher
with AI assistance. These declarations use the published game definitions.
They require the accompanying project. This file is for local replay.
-/

public section
open OMA.S_oeis_a225552

/-- The full statement, with the division operations in the natural numbers. -/
theorem OMA.solution :
    ∀ n : ℕ, 24 < n →
    (a n : ℤ) = 2 * n - 3 + (((n + 1) / 2 : ℕ) : ℤ) - ((n / 6 : ℕ) : ℤ) :=
  OMA.S_oeis_a225552.a225552

namespace A225552Review

/-- The upper-bound proposition displayed for reduction R1, step H2. -/
theorem H2 :
    ∀ n : ℕ, 24 < n → ∀ wk q bk, Start n wk q bk →
      ∀ k, Win n k wk q bk → Win n (2 * n - 3 + (n + 1) / 2 - n / 6) wk q bk := by
  intro n hn wk q bk start k win
  have checked := (KRK.Bridge.check_iff hn).mpr (OMA.solution n hn)
  have close := (KRK.Finite.test_iff.mp checked).2
  exact (KRK.Bridge.win_iff ..).mpr
    (close wk q bk ((KRK.Bridge.start_iff ..).mp start) k
      ((KRK.Bridge.win_iff ..).mp win))

/-- No prior winning budget is needed for a legal start in this range. -/
theorem every_start {n : ℕ} (hn : 24 < n) {wk q bk} (start : Start n wk q bk) :
    Win n (KRK.target n) wk q bk :=
  H2 n hn wk q bk start _ (KRK.FleetMiddleTop.all_won hn start)

/-- The upper bound is sharp at an explicit diagonal position. -/
theorem diagonal (n : ℕ) (hn : 24 < n) :
    let e : ℤ := (n : ℤ) - 1
    let r : ℤ := (↑(n / 2 : ℕ) : ℤ) - 2
    let c : ℤ := if n = 25 ∨ (n - 2 - n / 2) % 2 = 0 then ↑(n / 2 : ℕ)
      else (↑(n / 2 : ℕ) : ℤ) - 1
    Start n (e,e) (r,r) (c,c) ∧ Win n (KRK.target n) (e,e) (r,r) (c,c) ∧
      ¬ Win n (KRK.target n - 1) (e,e) (r,r) (c,c) := by
  have witness := KRK.Thirteen.witness hn
  refine ⟨witness.1, every_start hn witness.1, ?_⟩
  intro faster
  have bound := witness.2.2 _ faster
  have pos := KRK.target_pos hn
  omega

/-- The witness proposition displayed for reduction R1, step H1. -/
theorem H1 :
    ∀ n : ℕ, 24 < n → ∃ wk q bk, Start n wk q bk ∧
      Win n (2 * n - 3 + (n + 1) / 2 - n / 6) wk q bk ∧
      ¬ Win n (2 * n - 3 + (n + 1) / 2 - n / 6 - 1) wk q bk := by
  intro n hn
  exact ⟨_, _, _, diagonal n hn⟩

end A225552Review

#print axioms OMA.solution
#print axioms A225552Review.H2
#print axioms A225552Review.every_start
#print axioms A225552Review.diagonal
#print axioms A225552Review.H1
