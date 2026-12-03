import QuadraticEulerUnique
import CoarseEulerChecked
import CoarseEulerSound
import QuadraticTaylorState

noncomputable section
open Set
open scoped ContDiff
namespace HopfSpec.CoarseEuler
open CoarseEulerData

def rectangle (b : ZBox) := Icc (lo b) (hi b)

private theorem record_passage (r : Rec) (hn : 0<steps r) :
    passage (1/(4*(steps r:ℝ))) (rectangle (enter r)) (rectangle (leave r)) := by
  have hc := stepPass_all r
  apply box_passage (l:=lo (tube r)) (r:=hi (tube r)) (by positivity)
  · exact step_entry hc
  · intro z hz
    exact ⟨(step_field hc hz).1,(step_field hc hz).2.1⟩
  · intro x hx z hz t ht
    exact step_tube hc hx ((step_field hc hz).2.2) ht
  · intro x hx z hz
    exact step_exit hc hx ((step_field hc hz).2.2)

theorem group_passage (g : Group) :
    passage (1/4) (rectangle (enter (record g 0))) (rectangle (leave (record g (count g-1)))) := by
  let X := fun k : ℕ => if k=0 then rectangle (enter (record g 0))
                          else rectangle (leave (record g (k-1)))
  have positive := count_pos g
  have realpos : 0<(count g:ℝ) := by exact_mod_cast positive
  have ent (k : ℕ) (hk : k<count g) : X k=rectangle (enter (record g k)) := by
    cases k with
    | zero => simp [X]
    | succ k => simp [X,CoarseEulerData.chain g k hk]
  have next (k : ℕ) : X (k+1)=rectangle (leave (record g k)) := by simp [X]
  have all := CoarseEuler.chain (1/(4*(count g:ℝ))) (by positivity) X (count g) positive (by
    intro k hk
    have e := steps_record g ⟨k,hk⟩
    change steps (record g k) = count g at e
    rw [ent k hk,next k,←e]
    exact record_passage (record g k) (e ▸ positive))
  have time : (count g:ℝ)*(1/(4*(count g:ℝ)))=1/4 := by field_simp; ring
  simpa only [time,X,if_pos rfl,if_neg positive.ne'] using all

/-- All 256 complete quarter-segment physical IVPs through global node 672.
    Each quantified initial point belongs to its own frozen entrance box. -/
theorem all_quarters_to_zero (i : Fin 256) {x : ProfilePoint}
    (hx : ‖x-TransitionNodes.center (node i)‖ ≤ (TransitionNodes.radius (node i):ℝ)) :
    ∃ u, u 0=x ∧ solvesOn (fun _ => baseField) u 0 (1/4) ∧
      (∀ t∈Icc 0 (1/4), admissible (u t)) ∧
      u (1/4) ∈ rectangle (leave (record (groupOf i) (count (groupOf i)-1))) := by
  apply group_passage (groupOf i) x
  have scale : (S:ℝ) = (2:ℝ)^42 := by norm_num [S]
  constructor
  · intro k
    simpa only [lo,scale,entrance] using (entrance_mem i x hx k).1
  · intro k
    simpa only [hi,scale,entrance] using (entrance_mem i x hx k).2

/-- The quantified solution is unique on the closed physical quarter. -/
theorem unique_quarters_to_zero (i : Fin 256) {x : ProfilePoint}
    (hx : ‖x-TransitionNodes.center (node i)‖ ≤ (TransitionNodes.radius (node i):ℝ)) :
    ∃ u, u 0=x ∧ solvesOn (fun _ => baseField) u 0 (1/4) ∧
      (∀ t∈Icc 0 (1/4), admissible (u t)) ∧
      ∀ v, v 0=x → solvesOn (fun _ => baseField) v 0 (1/4) →
        (∀ t∈Icc 0 (1/4), admissible (v t)) → EqOn u v (Icc 0 (1/4)) := by
  obtain ⟨u,ui,du,au,_⟩ := all_quarters_to_zero i hx
  exact ⟨u,ui,du,au,fun _ vi dv av => physical_unique (by norm_num) du dv au av (ui.trans vi.symm)⟩

/-- The physical state recurrence needs only the ODE and admissibility. -/
theorem physical_recurrence {h : ℝ} (hh : 0<h) {u : ℝ → ProfilePoint}
    (ode : solvesOn (fun _ => baseField) u 0 h) (domain : ∀ s∈Icc 0 h, admissible (u s))
    {t : ℝ} (ht : t ∈ Icc 0 h) (n : ℕ) (i : Fin 4) :
    MovingTaylor.stateSeries h t u i (n+1) =
      h/(n+1:ℝ)*MovingTaylor.rhsSeries (MovingTaylor.stateSeries h t u)
        (MovingTaylor.timeSeries h t (MovingTaylor.burnCurve u)) n i := by
  have smooth := MovingField.physical_solution_smooth hh ode domain
  apply MovingTaylor.state_recurrence hh _ ode (fun s hs => (domain s hs).1) (fun s hs => (domain s hs).2) ht
  exact (contDiffOn_pi.mp smooth)

#print axioms all_quarters_to_zero
#print axioms unique_quarters_to_zero
#print axioms physical_recurrence
end HopfSpec.CoarseEuler
