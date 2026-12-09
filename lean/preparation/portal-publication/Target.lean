import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Analysis.Complex.Polynomial.Basic

open Polynomial
open scoped BigOperators

/-- The clique-counting polynomial from equation (1), including the empty clique. -/
noncomputable def teimooriFaalFlatCliquePoly {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : ℤ[X] :=
  ∑ j ∈ Finset.range (Fintype.card V + 1), C ((G.cliqueFinset j).card : ℤ) * X ^ j

/-- Each edge is in at most two triangles, as in Definition 2.2. -/
def teimooriFaalIsFlat {V : Type} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V) [DecidableRel G.Adj] : Prop :=
  ∀ u v, G.Adj u v → (Finset.univ.filter fun w => G.Adj u w ∧ G.Adj v w).card ≤ 2

/-- The universal real-rootedness assertion underlying Question 4.1. -/
def wishpool_target_prop : Prop :=
  ∀ (V : Type) [Fintype V] [DecidableEq V] (G : SimpleGraph V) [DecidableRel G.Adj],
    G.CliqueFree 4 → teimooriFaalIsFlat G →
      ∀ z : ℂ, aeval z (teimooriFaalFlatCliquePoly G) = 0 → z.im = 0
