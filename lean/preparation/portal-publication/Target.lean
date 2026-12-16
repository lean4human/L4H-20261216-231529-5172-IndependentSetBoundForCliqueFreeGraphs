import Mathlib

open scoped Classical in
def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 2 ≤ r →
    ∃ c : ℝ, 0 < c ∧
      ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
        G.CliqueFree r →
        1 ≤ G.averageDegree →
        c * (Real.log G.averageDegree / G.averageDegree) * (n : ℝ) ≤
          (G.indepNum : ℝ)
