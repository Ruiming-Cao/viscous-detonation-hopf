import CertifiedBaseProfile
import Restart3Orbit
import Restart3LeftTail

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport.FrozenRows
open LeftFrame LeftArc.WeightedBatch Parametric ParamModes

set_option maxHeartbeats 2000000 in
/-- On a right-hand neighborhood of the certified base parameter, the same
matching branch yields whole-line physical profiles through all of its nodes. -/
theorem physical_profiles_on_base_neighborhood :
    ∃ (W : ℝ → ℝ → ProfilePoint) (z : RowArray) (X : ℝ → TailPath)
      (g : ℝ → RowArray) (δ : ℝ), 0<δ ∧ leftParam+δ≤rightParam ∧
      g leftParam=z ∧ ContinuousAt g leftParam ∧
      isProfile leftParam (fun t => liftProfilePoint (W leftParam t)) ∧
      (∀ a∈Icc leftParam (leftParam+δ),
        systemConditions (physicalBlocks a) (X a) (recenteredEndpoints (paramEndpoints a)) (g a) ∧
        isProfile a (fun t => liftProfilePoint (W a t)) ∧ W a 0 0=marker ∧
        (∀ i : Fin 677, W a (i.val/4-168)=burntPoint+physicalNodes (nodes (g a)) i) ∧
        (∀ t, 0<W a t 0 ∧ 1/20≤W a t 1 ∧ 0≤W a t 2 ∧ 0≤W a t 3 ∧ W a t 2+W a t 3≤1) ∧
        Monotone (fun t => W a t 2) ∧ Monotone (fun t => W a t 2+W a t 3)) ∧
      (∀ᶠ p : Domain in 𝓝 (leftParam,z), systemConditions (physicalBlocks p.1) (X p.1)
        (recenteredEndpoints (paramEndpoints p.1)) p.2 → p.2=g p.1) := by
  classical
  obtain ⟨W₀,z,X,g,fr,hz,_,_,baseProfile,basePhase,baseMesh,baseBounds,baseZ,baseFuel,
    exactX,init,cont,matchNear,unique⟩ := certified_base_profile_branch
  have baseInside : g leftParam∈ball (0:RowArray) 1 := init.symm ▸ hz
  have inside : ∀ᶠ a in 𝓝 leftParam, g a∈ball (0:RowArray) 1 :=
    cont (isOpen_ball.mem_nhds baseInside)
  have tails := branch_left_tail fr (ball_subset_closedBall hz) exactX init cont (matchNear.mono fun _ h => h.1)
  let admissible (a : ℝ) (w : ℝ → ProfilePoint) : Prop :=
    isProfile a (fun t => liftProfilePoint (w t)) ∧ w 0 0=marker ∧
    (∀ i : Fin 677, w (i.val/4-168)=burntPoint+physicalNodes (nodes (g a)) i) ∧
    (∀ t, 0<w t 0 ∧ 1/20≤w t 1 ∧ 0≤w t 2 ∧ 0≤w t 3 ∧ w t 2+w t 3≤1) ∧
    Monotone (fun t => w t 2) ∧ Monotone (fun t => w t 2+w t 3)
  have nearby : ∀ᶠ a in 𝓝 leftParam, a∈Icc leftParam rightParam →
      systemConditions (physicalBlocks a) (X a) (recenteredEndpoints (paramEndpoints a)) (g a) ∧
      ∃ w, admissible a w := by
    filter_upwards [inside,matchNear,tails] with a hBox hMatch hLeft
    intro ha
    have h := hLeft ha
    obtain ⟨wa,ode,bot,top,phase,mesh,_⟩ :=
      parameter_orbit ha (ball_subset_closedBall hBox) hMatch.1 hMatch.2 (exactX a ha) h.1 h.2.1
    have pos := (by norm_num [leftParam] : 0<leftParam).trans_le ha.1
    obtain ⟨profile,bounds,mz,mf⟩ := ProfilePhysical.connector pos ode bot top
    exact ⟨hMatch.1,wa,profile,phase,mesh,bounds,mz,mf⟩
  obtain ⟨r,hr,sub⟩ := Metric.mem_nhds_iff.mp nearby
  let δ := min (r/2) (rightParam-leftParam)
  have δpos : 0<δ := lt_min (by positivity) (by norm_num [leftParam,rightParam])
  have δend : leftParam+δ≤rightParam := by
    have h := min_le_right (r/2) (rightParam-leftParam)
    dsimp [δ]
    linarith only [h]
  let W (a : ℝ) := if a=leftParam then W₀ else
    if h : ∃ w, admissible a w then h.choose else W₀
  have Wbase : W leftParam=W₀ := if_pos rfl
  refine ⟨W,z,X,g,δ,δpos,δend,init,cont,by simpa only [Wbase] using baseProfile,?_,unique⟩
  intro a ha
  have inBall : a∈ball leftParam r := by
    rw [mem_ball,Real.dist_eq,abs_of_nonneg (sub_nonneg.mpr ha.1)]
    have small : δ≤r/2 := min_le_left _ _
    linarith only [small,ha.2,hr]
  obtain ⟨mat,ex⟩ := sub inBall ⟨ha.1,ha.2.trans δend⟩
  refine ⟨mat,show admissible a (W a) from ?_⟩
  by_cases isBase : a=leftParam
  · subst a
    rw [Wbase]
    exact ⟨baseProfile,basePhase,by simpa only [init] using baseMesh,baseBounds,baseZ,baseFuel⟩
  · simpa only [W,if_neg isBase,dif_pos ex] using ex.choose_spec

#print axioms physical_profiles_on_base_neighborhood
end HopfSpec.MixedReport.FrozenRows
