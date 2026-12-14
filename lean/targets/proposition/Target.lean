import Mathlib

def wishpool_target_prop : Prop := (
∀ ε : ℝ, 0 < ε →
  Filter.Eventually
    (fun n : ℕ =>
      ∀ (G : SimpleGraph (Fin n)) [DecidableRel G.Adj],
        n ^ 2 < 4 * G.edgeFinset.card →
          ∃ t : Finset (Fin n), G.IsNClique 3 t ∧
            (2 * (Real.sqrt 3 - 1) - ε) * (n : ℝ) ≤
              Finset.sum t (fun v => (G.degree v : ℝ)))
    Filter.atTop
)
