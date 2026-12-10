-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S1.Dynamics.Shadowing.CircleFinitePositiveExpansiveness

open D5.S1.Dynamics.Shadowing
open GangloffGuillonOprochaCircle

private theorem no_strict_level (n : ℕ) (hn : 1 ≤ n) :
    ¬ ∃ f : AddCircle (1 : ℝ) → AddCircle (1 : ℝ),
      Continuous f ∧ PositivelyNExpansive (n + 1) f ∧ ¬ PositivelyNExpansive n f := by
  rintro ⟨f, hf, ⟨ε, hε, hbound⟩, hnot⟩
  have hfinite : FinitelyPositiveExpansive f := by
    refine ⟨ε, hε, n + 1, Nat.succ_le_succ (Nat.zero_le n), ?_⟩
    intro x _
    change (Set.univ ∩ Bowen f ε x).encard ≤ ((n + 1 : ℕ) : ℕ∞)
    rw [Set.univ_inter]
    exact hbound x
  obtain ⟨c, hc, hsep⟩ :=
    CircleFinitePositiveExpansiveness.positivelyExpansive_of_finitelyPositiveExpansive
      f hf hfinite
  apply hnot
  refine ⟨c, hc, ?_⟩
  intro x
  have hsubset : Bowen f c x ⊆ ({x} : Set (AddCircle (1 : ℝ))) := by
    intro y hy
    exact Set.mem_singleton_iff.mpr (hsep x y hy).symm
  calc
    (Bowen f c x).encard ≤ ({x} : Set (AddCircle (1 : ℝ))).encard :=
      Set.encard_mono hsubset
    _ = 1 := by simp
    _ ≤ (n : ℕ∞) := by exact_mod_cast hn

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  exact no_strict_level 1 (by decide) (h 1 (by decide))
