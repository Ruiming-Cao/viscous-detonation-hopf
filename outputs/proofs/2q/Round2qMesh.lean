import Round2pPhysical
import HopfSpec.ODEMesh

noncomputable section
namespace HopfSpec.MixedReport
open Set Metric LeftFrame PhysicalMatching LeftArc.WeightedBatch

/-- Exact travel between two burnt-relative nodes in a quarter of physical space. -/
def quarterConnects (x y : ProfilePoint) : Prop :=
  ∃ u : ℝ → ProfilePoint, u 0=x ∧ u (1/4)=y ∧ solvesOn (fun _ => baseField) u 0 (1/4)

theorem physical_quarter_connects {z : RowArray} (hz : z ∈ closedBall 0 1)
    (i : Fin 676) (hi : i.val < 672) :
    quarterConnects (nodes z i.castSucc) (endpoint (nodes z i.castSucc)) := by
  let k : Fin 672 := ⟨i.val,hi⟩
  obtain ⟨u,start,du,domain,_⟩ := CoarseEuler.all_672_quarters k (node_in_entrance hz i.castSucc)
  have v : PhysicalFlow.Valid (nodes z i.castSucc) u := ⟨start,du,domain⟩
  exact ⟨u,start,(PhysicalFlow.trajectory_of_solution v (t:=1/4) (by norm_num)).symm,du⟩

private theorem quarters_join (p : ℕ → ProfilePoint) (N : ℕ)
    (steps : ∀ i < N, quarterConnects (p i) (p (i+1))) :
    ∃ u, solvesOn (fun _ => baseField) u 0 (N/4) ∧ ∀ i ≤ N, u (i/4)=p i := by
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
    have shifted : solvesOn (fun _ => baseField) (fun t => v (t-a)) a (a+1/4) := by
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

theorem mesh_of_connected_nodes (v : Fin 677 → ProfilePoint)
    (steps : ∀ j : Fin 676, quarterConnects (v j.castSucc) (v j.succ)) :
    ∃ u, solvesOn (fun _ => baseField) u 0 169 ∧ ∀ i : Fin 677, u (i.val/4)=v i := by
  let p (j : ℕ) := v (⟨min j 676,by omega⟩ : Fin 677)
  have arc (i : ℕ) (hi : i<676) : quarterConnects (p i) (p (i+1)) := by
    simpa only [p,min_eq_left (by omega : i≤676),min_eq_left (by omega : i+1≤676)] using
      steps ⟨i,hi⟩
  obtain ⟨u,du,atNode⟩ := quarters_join p 676 arc
  refine ⟨u,by convert du using 1; norm_num,?_⟩
  intro i
  simpa only [p,min_eq_left (by omega : i.val≤676)] using atNode i.val (by omega)

theorem matched_mesh {b X H} {z : RowArray} (hz : z ∈ closedBall 0 1)
    (sol : systemConditions b X H z)
    (head : ∀ i : Fin 676, i.val<672 → H i (nodes z i.castSucc)=endpoint (nodes z i.castSucc))
    (tail : ∀ (i : Fin 676), ((672 : ℕ) ≤ i.val) →
      quarterConnects (nodes z i.castSucc) (H i (nodes z i.castSucc))) :
    ∃ u, solvesOn (fun _ => baseField) u 0 169 ∧
      ∀ i : Fin 677, u (i.val/4)=nodes z i := by
  apply mesh_of_connected_nodes
  intro j
  rw [←sol.2.1 j]
  by_cases h : j.val<672
  · rw [head j h]; exact physical_quarter_connects hz j h
  · exact tail j (le_of_not_gt h)

#print axioms physical_quarter_connects
#print axioms matched_mesh
end HopfSpec.MixedReport

