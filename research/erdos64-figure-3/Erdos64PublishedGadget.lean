import Mathlib.Combinatorics.SimpleGraph.Finite
import Mathlib.Combinatorics.SimpleGraph.Paths

/-!
# An eight-cycle in the seed graph of Pirzada, Shah and Baskoro

Figure 3 of *On 2-power unicyclic cubic graphs* (2022), p. 339,
depicts the graph obtained by removing the edge between the two inner side vertices.
The text states that this graph has no eight-cycle. The explicit walk below is a
counterexample to that assertion, and its cycle is preserved in the copies used
in the construction of Figure 4.

DOI: https://doi.org/10.5614/ejgta.2022.10.1.24
-/

namespace Erdos64PublishedGadget

open SimpleGraph

/-- Labels for Figure 3, in order: left shoulder, center of the horizontal
line, right shoulder, apex, inner left, inner right, bottom left, bottom right.
Each pair lists an undirected edge once. -/
def figureThreeEdges : List (Fin 8 × Fin 8) :=
  [(0, 1), (0, 2), (0, 4), (1, 2), (1, 3), (2, 5),
   (3, 6), (3, 7), (4, 7), (5, 6), (6, 7)]

def figureThree : SimpleGraph (Fin 8) :=
  SimpleGraph.fromRel fun u v => (u, v) ∈ figureThreeEdges

instance : DecidableRel figureThree.Adj := by
  unfold figureThree
  infer_instance

/-- Checks the degree data used to identify the seed and the deleted edge. -/
theorem figure_three_degrees :
    ∀ v : Fin 8, figureThree.degree v = if v = 4 ∨ v = 5 then 2 else 3 := by
  decide

/-- The edge deleted between Figures 2 and 3 joins vertices 4 and 5. -/
theorem figure_three_deleted_edge : ¬ figureThree.Adj 4 5 := by
  decide

/-- The cycle visits 0, 1, 2, 5, 6, 3, 7, and 4 before returning to 0. -/
theorem figure_three_has_eight_cycle :
    ∃ w : figureThree.Walk 0 0, w.IsCycle ∧ w.length = 8 := by
  let tail : figureThree.Walk 1 0 :=
    .cons (v := 2) (by decide) <| .cons (v := 5) (by decide) <|
    .cons (v := 6) (by decide) <| .cons (v := 3) (by decide) <|
    .cons (v := 7) (by decide) <| .cons (v := 4) (by decide) <|
    .cons (v := 0) (by decide) .nil
  let first : figureThree.Adj 0 1 := by decide
  refine ⟨.cons first tail, Walk.isCycle_iff_isPath_tail_and_le_length.mpr ⟨?_, ?_⟩, rfl⟩
  · rw [Walk.tail_cons]
    apply (Walk.isPath_copy ..).mpr
    apply (Walk.isPath_def ..).mpr
    exact (by decide : ([1, 2, 5, 6, 3, 7, 4, 0] : List (Fin 8)).Nodup)
  · exact (by decide : 3 ≤ 8)

#print axioms figure_three_has_eight_cycle

/-- Adding a copy of the seed to a larger graph preserves its eight-cycle. -/
theorem eight_cycle_of_figure_three_copy {V : Type*} {G : SimpleGraph V}
    (f : figureThree →g G) (injective : Function.Injective f) :
    ∃ (v : V) (w : G.Walk v v), w.IsCycle ∧ w.length = 8 := by
  obtain ⟨w, cycle, length⟩ := figure_three_has_eight_cycle
  exact ⟨f 0, w.map f, cycle.map injective, by simpa using length⟩

#print axioms eight_cycle_of_figure_three_copy

end Erdos64PublishedGadget
