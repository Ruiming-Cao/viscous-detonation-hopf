import Restart3Orbit
import Round2yConnector

noncomputable section
open Set Filter Metric
open scoped Topology
namespace HopfSpec.MixedReport
open LeftFrame LeftArc.WeightedBatch ParamModes

/-- A parameter-wise physical profile from one certified mesh solution. -/
theorem physical_profile_of_parameter_match {a : ℝ} (ha : a∈Icc leftParam rightParam) {z : RowArray}
    (hz : z∈closedBall 0 1) {X : ℝ → CutoffPoint → ProfilePoint}
    (mat : systemConditions (physicalBlocks a) X (recenteredEndpoints (paramEndpoints a)) z)
    (steps : ∀ i : Fin 676, ParamQuarter.Valid a (nodes z i.castSucc)
      (fun t => ParamQuarter.trajectory a t (nodes z i.castSucc)))
    (ex : ExactTailCoordinates a (physicalBlocks a) X)
    (hp : 2*‖free (physicalBlocks a) (nodes z 0)‖≤burntRadius)
    (entry : nodes z 0 = trace (physicalBlocks a) X (free (physicalBlocks a) (nodes z 0))) :
    ∃ W : ℝ → ProfilePoint, isProfile a (fun t => liftProfilePoint (W t)) ∧ W 0 0=marker ∧
      (∀ i : Fin 677, W (i.val/4-168)=burntPoint+physicalNodes (nodes z) i) ∧
      (∀ t, 0<W t 0 ∧ 1/20≤W t 1 ∧ 0≤W t 2 ∧ 0≤W t 3 ∧ W t 2+W t 3≤1) ∧
      Monotone (fun t => W t 2) ∧ Monotone (fun t => W t 2+W t 3) := by
  obtain ⟨W,ode,bot,top,phase,mesh,_⟩ := parameter_orbit ha hz mat steps ex hp entry
  have pos := (by norm_num [leftParam] : 0<leftParam).trans_le ha.1
  obtain ⟨profile,bounds,mz,mf⟩ := ProfilePhysical.connector pos ode bot top
  exact ⟨W,profile,phase,mesh,bounds,mz,mf⟩

#print axioms physical_profile_of_parameter_match
end HopfSpec.MixedReport
