import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Data.Set.Card
import Mathlib.Logic.Function.Iterate

open Function

/-- The strict forward Bowen set, with all natural-number times including zero. -/
def GangloffGuillonOprochaCircle.Bowen
    (f : AddCircle (1 : ℝ) → AddCircle (1 : ℝ)) (ε : ℝ)
    (x : AddCircle (1 : ℝ)) : Set (AddCircle (1 : ℝ)) :=
  {y | ∀ t : ℕ, dist (f^[t] x) (f^[t] y) < ε}

/-- Positive n-expansivity uses a single radius for every point of the circle. -/
def GangloffGuillonOprochaCircle.PositivelyNExpansive
    (n : ℕ) (f : AddCircle (1 : ℝ) → AddCircle (1 : ℝ)) : Prop :=
  ∃ ε : ℝ, 0 < ε ∧ ∀ x, (GangloffGuillonOprochaCircle.Bowen f ε x).encard ≤ (n : ℕ∞)

/-- Gangloff, Guillon and Oprocha, arXiv:2310.17241v1, Question 3.1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ∃ f : AddCircle (1 : ℝ) → AddCircle (1 : ℝ),
      Continuous f ∧
        GangloffGuillonOprochaCircle.PositivelyNExpansive (n + 1) f ∧
        ¬ GangloffGuillonOprochaCircle.PositivelyNExpansive n f
