import Round2abFamily
import Restart3Mesh
import Round2qFresh

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport
open LeftFrame LeftArc.WeightedBatch ParamModes

/-- Exact gluing for a valid parameter-dependent shot on the original mesh
and a matched trapped left tail. -/
theorem parameter_orbit {a : ℝ} (ha : a∈Icc leftParam rightParam) {z : RowArray}
    (hz : z∈closedBall 0 1) {X : ℝ → CutoffPoint → ProfilePoint}
    (match' : systemConditions (physicalBlocks a) X (recenteredEndpoints (paramEndpoints a)) z)
    (steps : ∀ i : Fin 676, ParamQuarter.Valid a (nodes z i.castSucc)
      (fun t => ParamQuarter.trajectory a t (nodes z i.castSucc)))
    (exactX : ExactTailCoordinates a (physicalBlocks a) X)
    (hp : 2*‖free (physicalBlocks a) (nodes z 0)‖≤burntRadius)
    (entry : nodes z 0 = trace (physicalBlocks a) X (free (physicalBlocks a) (nodes z 0))) :
    ∃ W : ℝ → ProfilePoint, (∀ t, HasDerivAt W (profileField a (W t)) t) ∧
      Tendsto W atBot (𝓝 burntPoint) ∧ Tendsto W atTop (𝓝 freshPoint) ∧ W 0 0=marker ∧
      (∀ i : Fin 677, W (i.val/4-168)=burntPoint+physicalNodes (nodes z) i) ∧
      ∀ t ≥ 1, W t 1 ≤ ignitionTemp := by
  obtain ⟨U,dU,un⟩ := parameter_mesh match' steps
  let p := free (physicalBlocks a) (nodes z 0)
  obtain ⟨⟨l,hl,coords⟩,c₀,c₂⟩ := exactX.2 p hp
  have u0 : U 0 = burntPoint+((physicalBlocks a).chart burntScale_pos.ne') (X 0 p) := by
    rw [show U 0=burntPoint+nodes z 0 by simpa [physicalNodes] using un 0]
    exact congrArg (burntPoint+·) entry
  have uEnd : U 169=burntPoint+(nodes z 676+terminalShift) := by
    have h := un (676 : Fin 677)
    change U ((676:ℝ)/4)=_ at h
    norm_num [physicalNodes] at h
    exact h
  have uPhase : U 168=burntPoint+nodes z 672 := by
    have h := un (672 : Fin 677)
    change U ((672:ℝ)/4)=_ at h
    norm_num [physicalNodes] at h
    exact h
  have cap := (shifted_fresh_box (last_node_in_box hz) terminalShift_small (by rfl)).1
  have ends : phaseResidual (U 168) (U 169)=0 := by
    apply (phaseResidual_zero_iff _ _).mpr
    rw [uPhase,uEnd]
    refine ⟨sub_eq_zero.mp match'.2.2.1,?_⟩
    change (0+(nodes z 676+terminalShift) 2)+(0+(nodes z 676+terminalShift) 3)=1
    simpa only [zero_add,terminal_plane] using match'.2.2.2
  obtain ⟨w,wu,dw,bot,top,mark,cold⟩ :=
    (finite_phase_matching_iff (G:=X 0) (p:=p) ha exactX.1 hp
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
    simpa only [W,sub_add_cancel] using (wu t).trans (un i)
  · intro t ht
    exact cold (t+168) (by linarith)

#print axioms parameter_orbit
end HopfSpec.MixedReport
