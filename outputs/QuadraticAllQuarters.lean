import QuadraticAssembleQuarters
import QuadraticToZeroFlow

noncomputable section
open Set
namespace HopfSpec.CoarseEuler

/-- One closed-quarter existence and uniqueness theorem for each of the 672
    certified shooting entrances from ξ = -168 through the endpoint ξ = 0. -/
theorem all_672_quarters (i : Fin 672) {x : ProfilePoint}
    (hx : ‖x-TransitionMatching.archivedCenters (entrance672 i)‖≤
      (FrozenMatching.nodeWeight (entrance672 i):ℝ)) :
    ∃ u, u 0=x ∧ solvesOn (fun _=>baseField) u 0 (1/4) ∧
      (∀ t∈Icc 0 (1/4), admissible (u t)) ∧
      ∀ v, v 0=x → solvesOn (fun _=>baseField) v 0 (1/4) →
        (∀ t∈Icc 0 (1/4), admissible (v t)) → EqOn u v (Icc 0 (1/4)) := by
  exact assemble_quarters (fun j {_} h=>unique_quarters_to_zero j h) i hx

theorem all_672_spatial_quarters (i : Fin 672) {x : ProfilePoint}
    (hx : ‖x-TransitionMatching.archivedCenters (entrance672 i)‖≤
      (FrozenMatching.nodeWeight (entrance672 i):ℝ)) :
    let a := gridPoint i.val
    let b := gridPoint (i.val+1)
    ∃ u, u a=x ∧ solvesOn (fun _=>baseField) u a b ∧
      (∀ s∈Icc a b, admissible (u s)) ∧
      ∀ v, v a=x → solvesOn (fun _=>baseField) v a b →
        (∀ s∈Icc a b, admissible (v s)) → EqOn u v (Icc a b) := by
  dsimp only
  rw [grid_step]
  exact spatial_quarter (all_672_quarters i hx) _

#print axioms all_672_spatial_quarters
#print axioms all_672_quarters
end HopfSpec.CoarseEuler
