import Round2acBase
import Round2qOrbit

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport
open LeftFrame LeftArc.WeightedBatch

def quarterOn (F : ProfilePoint → ProfilePoint) (x y : ProfilePoint) : Prop :=
  ∃ u : ℝ → ProfilePoint, u 0=x ∧ u (1/4)=y ∧ solvesOn (fun _ => F) u 0 (1/4)

private theorem quarters_join (F : ProfilePoint → ProfilePoint) (p : ℕ → ProfilePoint) (N : ℕ)
    (steps : ∀ i < N, quarterOn F (p i) (p (i+1))) :
    ∃ u, solvesOn (fun _ => F) u 0 (N/4) ∧ ∀ i ≤ N, u (i/4)=p i := by
  induction N with
  | zero =>
    refine ⟨fun _ => p 0,?_,?_⟩
    · intro t ht
      simp only [Nat.cast_zero,zero_div,Icc_self] at ht ⊢
      exact HasFDerivWithinAt.singleton
    · intro i hi
      have : i=0 := by omega
      simp [this]
  | succ n ih =>
    obtain ⟨u,du,old⟩ := ih (fun i hi => steps i (by omega))
    obtain ⟨v,v0,v1,dv⟩ := steps n (by omega)
    let a : ℝ := n/4
    have width : ((n+1:ℕ):ℝ)/4=a+1/4 := by simp [a]; ring
    have shifted : solvesOn (fun _ => F) (fun t => v (t-a)) a (a+1/4) := by
      intro t ht
      have inc : MapsTo (fun t : ℝ => t-a) (Icc a (a+1/4)) (Icc 0 (1/4)) := by
        intro s hs
        exact ⟨sub_nonneg.mpr hs.1,by linarith only [hs.2]⟩
      have d := (dv (t-a) (inc ht)).scomp t
        (((hasDerivAt_id t).sub_const a).hasDerivWithinAt (s:=Icc a (a+1/4))) inc
      simpa only [Function.comp_def,id_eq,one_smul] using d
    have join : v (a-a)=u a := by rw [sub_self,v0]; exact (old n le_rfl).symm
    obtain ⟨w,dw,wl,wr⟩ := joinExactSegments (by positivity : 0≤(n:ℝ)/4)
      (by linarith : a≤a+1/4) du shifted join
    refine ⟨w,width ▸ dw,?_⟩
    intro i hi
    by_cases h : i≤n
    · exact (wl ⟨by positivity,by exact div_le_div_of_nonneg_right (Nat.cast_le.mpr h) (by norm_num)⟩).trans (old i h)
    · have e : i=n+1 := by omega
      subst i
      rw [width]
      exact (wr (right_mem_Icc.mpr (by linarith : a≤a+1/4))).trans
        (by change v (a+1/4-a)=_; rw [add_sub_cancel_left]; exact v1)

theorem mesh_of_connected_nodes_for (F : ProfilePoint → ProfilePoint) (v : Fin 677 → ProfilePoint)
    (steps : ∀ j : Fin 676, quarterOn F (v j.castSucc) (v j.succ)) :
    ∃ u, solvesOn (fun _ => F) u 0 169 ∧ ∀ i : Fin 677, u (i.val/4)=v i := by
  let p (j : ℕ) := v (⟨min j 676,by omega⟩ : Fin 677)
  have arc (i : ℕ) (hi : i<676) : quarterOn F (p i) (p (i+1)) := by
    simpa only [p,min_eq_left (by omega : i≤676),min_eq_left (by omega : i+1≤676)] using
      steps ⟨i,hi⟩
  obtain ⟨u,du,atNode⟩ := quarters_join F p 676 arc
  refine ⟨u,by convert du using 1; norm_num,?_⟩
  intro i
  simpa only [p,min_eq_left (by omega : i.val≤676)] using atNode i.val (by omega)


theorem parameter_mesh {a : ℝ} {b : SaddleBlocks} {X : ℝ → CutoffPoint → ProfilePoint} {z : RowArray}
    (match' : systemConditions b X (recenteredEndpoints (paramEndpoints a)) z)
    (steps : ∀ i : Fin 676, ParamQuarter.Valid a (nodes z i.castSucc)
      (fun t => ParamQuarter.trajectory a t (nodes z i.castSucc))) :
    ∃ u, solvesOn (fun _ => profileField a) u 0 169 ∧
      ∀ i : Fin 677, u (i.val/4)=burntPoint+physicalNodes (nodes z) i := by
  have jumps := ((recentered_system_iff _ _ _ z).mp match').2.1
  obtain ⟨u,du,atNode⟩ := mesh_of_connected_nodes_for (ParamQuarter.field a)
    (physicalNodes (nodes z)) (fun i => by
      have vi := steps i
      refine ⟨fun t => ParamQuarter.trajectory a t (nodes z i.castSucc),?_,?_,vi.2.1⟩
      · exact vi.1.trans (physicalNodes_src _ i).symm
      · simpa only [paramEndpoints,physicalNodes_src] using jumps i)
  refine ⟨fun t => burntPoint+u t,fun t ht => (du t ht).const_add burntPoint,?_⟩
  exact fun i => congrArg (burntPoint+·) (atNode i)

#print axioms parameter_mesh
end HopfSpec.MixedReport
