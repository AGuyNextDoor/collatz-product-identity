/-
Collatz/Syracuse formalization basics — provable lemmas.
-/
import Mathlib.Tactic

namespace Collatz

/-- Collatz function T : ℕ → ℕ. T(0) = 0 (convention). -/
def T : ℕ → ℕ
  | 0 => 0
  | n+1 =>
    if (n + 1) % 2 = 0 then (n + 1) / 2
    else 3 * (n + 1) + 1

/-- Compressed Collatz T₂. -/
def T₂ : ℕ → ℕ
  | 0 => 0
  | n+1 =>
    if (n + 1) % 2 = 0 then (n + 1) / 2
    else (3 * (n + 1) + 1) / 2

#eval T 1   -- 4
#eval T 2   -- 1
#eval T 4   -- 2

theorem T_one : T 1 = 4 := by decide
theorem T_two : T 2 = 1 := by decide
theorem T_four : T 4 = 2 := by decide
theorem T_eight : T 8 = 4 := by decide
theorem trivial_cycle : T (T (T 1)) = 1 := by decide

theorem T2_two : T₂ 2 = 1 := by decide
theorem T2_one : T₂ 1 = 2 := by decide
theorem T2_four : T₂ 4 = 2 := by decide

def collatzReaches (n : ℕ) : Prop := ∃ k : ℕ, (T^[k]) n = 1

def collatzConjecture : Prop := ∀ n : ℕ, n ≥ 1 → collatzReaches n

theorem collatz_one : collatzReaches 1 := ⟨0, rfl⟩

theorem collatz_two : collatzReaches 2 := by
  refine ⟨1, ?_⟩
  simp [Function.iterate_one, T_two]

theorem collatz_four : collatzReaches 4 := by
  refine ⟨2, ?_⟩
  show (T^[2]) 4 = 1
  rw [Function.iterate_succ', Function.iterate_one, Function.comp_apply, T_four, T_two]

end Collatz
