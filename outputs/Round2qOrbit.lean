import Round2qMesh
import Round2qRecenter
import Round2qFresh
import HopfSpec.FiniteMatching

noncomputable section
namespace HopfSpec.MixedReport
open Set Metric Filter LeftFrame PhysicalMatching LeftArc.WeightedBatch
open scoped Topology

theorem shifted_mesh {b X H} {z : RowArray} (hz : z ∈ closedBall 0 1)
    (sol : systemConditions b X (recenteredEndpoints H) z)
    (head : ∀ i : Fin 676, i.val<672 → H i (nodes z i.castSucc)=endpoint (nodes z i.castSucc))
    (tail : ∀ (i : Fin 676), ((672 : ℕ) ≤ i.val) →
      quarterConnects (nodes z i.castSucc) (H i (nodes z i.castSucc))) :
    ∃ u, solvesOn (fun _ => baseField) u 0 169 ∧
      ∀ i : Fin 677, u (i.val/4)=physicalNodes (nodes z) i := by
  apply mesh_of_connected_nodes
  intro i
  rw [←((recentered_system_iff b X H z).mp sol).2.1 i,physicalNodes_src]
  by_cases hi : i.val<672
  · rw [head i hi]; exact physical_quarter_connects hz i hi
  · exact tail i (le_of_not_gt hi)

theorem terminalShift_small : ‖terminalShift‖ ≤ 1/10^6 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤1/10^6)).mpr
  intro i
  fin_cases i <;> norm_num [terminalShift,Real.norm_eq_abs]

/-- The same whole-line solution passes through every physical shooting node on the
fixed clock. The left and right limits are those prescribed for the benchmark. -/
theorem orbit_of_recentered_match {b X H} (fr : Frame b X) {z : RowArray}
    (hz : z ∈ closedBall 0 1) (sol : systemConditions b X (recenteredEndpoints H) z)
    (head : ∀ i : Fin 676, i.val<672 → H i (nodes z i.castSucc)=endpoint (nodes z i.castSucc))
    (tail : ∀ (i : Fin 676), ((672 : ℕ) ≤ i.val) →
      quarterConnects (nodes z i.castSucc) (H i (nodes z i.castSucc))) :
    ∃ W : ℝ → ProfilePoint, (∀ t, HasDerivAt W (profileField leftParam (W t)) t) ∧
      Tendsto W atBot (𝓝 burntPoint) ∧ Tendsto W atTop (𝓝 freshPoint) ∧ W 0 0=marker ∧
      (∀ i : Fin 677, W (i.val/4-168)=burntPoint+physicalNodes (nodes z) i) ∧
      ∀ t ≥ 1, W t 1 ≤ ignitionTemp := by
  obtain ⟨u,du,un⟩ := shifted_mesh hz sol head tail
  let U := fun t => burntPoint+u t
  have dU : solvesOn (fun _ => profileField leftParam) U 0 169 := by
    intro t ht
    exact (du t ht).const_add burntPoint
  let p := free b (nodes z 0)
  have pin : p∈LeftFrame.U := (enlarged_labels_fit fr.1.1 (first_node_left_labels fr.1.1 hz)).1
  have size : 2*‖p‖ ≤ burntRadius := by
    have m := mem_ball_zero_iff.mp pin
    change ‖p‖ < 2/10^23 at m
    unfold burntRadius
    linarith only [m]
  obtain ⟨⟨l,hl,coords⟩,c₀,c₂⟩ := fr.1.2 p size
  have leftEq := (graphRows_zero fr (frozenLeft_separates fr.1.1) pin).mp sol.1
  have u0 : U 0 = burntPoint+(b.chart burntScale_pos.ne') (X 0 p) := by
    change burntPoint+u 0=_
    rw [show u 0=nodes z 0 by simpa [physicalNodes] using un 0]
    exact congrArg (burntPoint+·) leftEq
  have uEnd : U 169=burntPoint+(nodes z 676+terminalShift) := by
    apply congrArg (burntPoint+·)
    have h := un 676
    change u ((676:ℝ)/4)=_ at h
    norm_num [physicalNodes] at h
    exact h
  have uPhase : U 168=burntPoint+nodes z 672 := by
    apply congrArg (burntPoint+·)
    have h := un 672
    change u ((672:ℝ)/4)=_ at h
    norm_num [physicalNodes] at h
    exact h
  have cap := (shifted_fresh_box (last_node_in_box hz) terminalShift_small (by rfl)).1
  have ends : phaseResidual (U 168) (U 169)=0 := by
    apply (phaseResidual_zero_iff _ _).mpr
    rw [uPhase,uEnd]
    refine ⟨sub_eq_zero.mp sol.2.2.1,?_⟩
    change (0+(nodes z 676+terminalShift) 2)+(0+(nodes z 676+terminalShift) 3)=1
    simpa only [zero_add,terminal_plane] using sol.2.2.2
  obtain ⟨w,wu,dw,bot,top,mark,cold⟩ :=
    (finite_phase_matching_iff (G:=X 0) (p:=p) base_mem fr.1.1 size
      ⟨⟨l,hl,by simpa using coords 0⟩,c₀,c₂⟩ dU u0
      (by constructor <;> norm_num : (168:ℝ) ∈ Icc 0 169) (uEnd ▸ cap)).mp ends
  let W := fun t => w (t+168)
  have plusBot : Tendsto (fun t : ℝ => t+168) atBot atBot := by
    apply tendsto_atBot.mpr; intro r; exact eventually_atBot.mpr ⟨r-168,fun t ht => by linarith⟩
  have plusTop : Tendsto (fun t : ℝ => t+168) atTop atTop := by
    apply Filter.tendsto_atTop.mpr; intro r; exact eventually_atTop.mpr ⟨r-168,fun t ht => by linarith⟩
  refine ⟨W,fun t => ?_,bot.comp plusBot,top.comp plusTop,by simpa [W] using mark,?_,?_⟩
  · simpa only [W,one_smul,Function.comp_def,id_eq] using
      (dw (t+168)).scomp t ((hasDerivAt_id t).add_const 168)
  · intro i
    have upper : (i.val:ℝ) ≤ 676 := by exact_mod_cast (show i.val≤676 by omega)
    have t : (i.val:ℝ)/4 ∈ Icc 0 169 := ⟨by positivity,by linarith only [upper]⟩
    simpa only [W,sub_add_cancel] using (wu t).trans (congrArg (burntPoint+·) (un i))
  · intro t ht
    exact cold (t+168) (by linarith)

#print axioms shifted_mesh
#print axioms terminalShift_small
#print axioms orbit_of_recentered_match
end HopfSpec.MixedReport
