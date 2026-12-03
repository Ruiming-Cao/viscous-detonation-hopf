import QuadraticEulerChain

noncomputable section
open Set
open scoped ContDiff
namespace HopfSpec.CoarseEuler
open MovingChart MovingField

/-- Uniqueness across all admissible solutions, including a solution produced
    by a different enclosure or subdivision. -/
theorem physical_unique {H : ℝ} (hH : 0≤H) {u v : ℝ → ProfilePoint}
    (du : solvesOn (fun _=>baseField) u 0 H) (dv : solvesOn (fun _=>baseField) v 0 H)
    (au : ∀ t∈Icc 0 H, admissible (u t)) (av : ∀ t∈Icc 0 H, admissible (v t))
    (start : u 0=v 0) : EqOn u v (Icc 0 H) := by
  let I := Icc 0 H
  let K := u '' I ∪ v '' I
  have cu : ContinuousOn u I := fun t ht => (du t ht).continuousWithinAt
  have cv : ContinuousOn v I := fun t ht => (dv t ht).continuousWithinAt
  have ck : IsCompact K := (isCompact_Icc.image_of_continuousOn cu).union
    (isCompact_Icc.image_of_continuousOn cv)
  have uk {t} (ht : t∈I) : u t∈K := Or.inl ⟨t,ht,rfl⟩
  have vk {t} (ht : t∈I) : v t∈K := Or.inr ⟨t,ht,rfl⟩
  have nonempty : K.Nonempty := ⟨_,uk (left_mem_Icc.mpr hH)⟩
  have hot {z} (hz : z∈K) : 0<gap z := by
    rcases hz with ⟨s,hs,rfl⟩|⟨s,hs,rfl⟩
    · exact (au s hs).2
    · exact (av s hs).2
  have cc (i : Fin 4) := (continuous_apply i (π:=fun _ => ℝ)).continuousOn (s:=K)
  choose l hl lm using fun i => ck.exists_isMinOn nonempty (cc i)
  choose r _ rm using fun i => ck.exists_isMaxOn nonempty (cc i)
  let B := Icc (fun i => l i i) (fun i => r i i)
  have cover {z} (hz : z∈K) : z∈B := ⟨fun i => lm i hz,fun i => rm i hz⟩
  have sm z (hz : z∈B) : ContDiffAt ℝ ∞ MovingField.rhs z := by
    have h := hot (hl 1)
    have e := hz.1 (1:Fin 4)
    apply rhs_smooth
    unfold gap at *
    change l 1 1 ≤ z 1 at e
    linarith only [h,e]
  have cd : ContinuousOn (fderiv ℝ MovingField.rhs) B := fun z hz =>
    ((sm z hz).fderiv_right (m:=1) (WithTop.coe_le_coe.mpr le_top)).continuousAt.continuousWithinAt
  obtain ⟨L,hL⟩ := isCompact_Icc.exists_bound_of_continuousOn cd
  have convex : Convex ℝ B := convex_Icc _ _
  have lip := convex.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun z hz => ((sm z hz).differentiableAt (by simp)).hasFDerivAt.hasFDerivWithinAt)
    (fun z hz => NNReal.coe_le_coe.mp ((hL z hz).trans (Real.le_coe_toNNReal L)))
  have right {w : ℝ → ProfilePoint} (dd : solvesOn (fun _=>baseField) w 0 H)
      (ah : ∀ t∈I, admissible (w t)) (t : ℝ) (ht : t∈Ico 0 H) :
      HasDerivWithinAt w (MovingField.rhs (w t)) (Ici t) t := by
    have q := Ico_subset_Icc_self ht
    rw [rhs_physical (ah t q).1 (ah t q).2]
    exact (dd t q).mono_of_mem_nhdsWithin (Icc_mem_nhdsGE_of_mem ht)
  exact ODE_solution_unique_of_mem_Icc_right (v:=fun _ => MovingField.rhs) (s:=fun _ => B)
    (fun _ _ => lip) cu (right du au) (fun _ ht => cover (uk (Ico_subset_Icc_self ht)))
    cv (right dv av) (fun _ ht => cover (vk (Ico_subset_Icc_self ht))) start

#print axioms physical_unique
end HopfSpec.CoarseEuler
