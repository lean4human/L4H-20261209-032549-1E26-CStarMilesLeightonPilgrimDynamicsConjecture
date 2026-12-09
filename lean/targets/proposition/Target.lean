import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Algebra.Polynomial.Derivative
import Mathlib.Logic.Function.Iterate

open scoped BigOperators

/-- Krishna, arXiv:2206.08154v1, Conjecture 2.7. -/
def wishpool_target_prop : Prop :=
  ∀ (A : Type) [CommCStarAlgebra A] [Nontrivial A] (n : ℕ), 2 ≤ n →
    ∀ (a : Fin n → A),
      let P : Polynomial A := ∏ j, (Polynomial.X - Polynomial.C (a j))
      P.eval 0 = 0 → P.derivative.eval 0 = 1 →
        ∃ w : A, P.derivative.eval w = 0 ∧ w ≠ 0 ∧
          ‖P.eval w‖ / ‖w‖ ≤ 1 ∧
          Filter.Tendsto (fun m : ℕ => Nat.iterate P.eval m w) Filter.atTop (nhds 0)
