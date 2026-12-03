import Round2sPolyNodes
import Round2sPolySound
import Round2rPhysical

noncomputable section
namespace HopfSpec.MixedReport
open Metric Set LeftArc.WeightedBatch VolumeFlow ColdPoly

/-- Absolute, unconditional enclosures of the 12 actual endpoint components on
    the last three quarter segments, in the coordinates used by the matching theorem. -/
theorem last_three_jumps (i : Fin 3) (k : Fin 4) :
    |physicalEndpoints (fourArc i.succ) (nodes 0 (fourArc i.succ).castSucc) k -
       nodes 0 (fourArc i.succ).succ k - (LastRow.mid i.succ k : ℝ)| ≤ 6/10^21 := by
  let j := i.succ
  let x := nodes 0 (fourArc j).castSucc
  let c := tailCurve i
  have idx : TransitionNodes.globalNode (tailNode j)=(fourArc j).castSucc := by
    apply Fin.ext
    change 352+(320+j.val)=672+j.val
    omega
  have hx := node_in_entrance (z:=0) (by simp) (fourArc j).castSucc
  have box : ‖x-TransitionNodes.center (tailNode j)‖≤(TransitionNodes.radius (tailNode j):ℝ) := by
    rw [←idx,TransitionMatching.archived_new] at hx
    simpa only [x,←idx] using hx
  have ini : point c 0=Round2sNodes.realVec (endpointQ c (-1)) :=
    funext (point_endpoint c (-1) 0 (by norm_num))
  have start : ‖burntPoint+x-point c 0‖≤1/10^50 := by
    rw [ini,norm_sub_rev]
    exact Round2sNodes.entry_sound (tail_nodes i).1
  have closed := tail_checked i
  have endpoint := cold_endpoint j box (point c) (slope c)
    (fun t _ => (point_deriv c t).hasDerivWithinAt)
    (fun _ ht => (point_bounds closed ht).2.2)
    (fun _ ht => (point_bounds closed ht).2.1) start (fun _ ht => point_residual closed ht)
  have component := (norm_le_pi_norm (burntPoint+trajectory (1/4) x-point c (1/4)) k).trans endpoint
  change |(burntPoint k+trajectory (1/4) x k)-point c (1/4) k|≤_ at component
  have endpt : point c (1/4)=Round2sNodes.realVec (endpointQ c 1) :=
    funext (point_endpoint c 1 (1/4) (by norm_num))
  rw [endpt] at component
  have approx := Round2sNodes.exit_sound_at (tail_nodes i).2 k
  have ap : |Round2sNodes.realVec (endpointQ c 1) k -
      (burntPoint k+nodes 0 (fourArc j).succ k)-(LastRow.mid j k:ℝ)|≤(5/10^21:ℝ) := by
    simpa only [Rat.cast_div,Rat.cast_pow,Rat.cast_ofNat,Pi.add_apply] using approx
  have hi : ¬(fourArc j).val<672 := by change ¬672+j.val<672; omega
  change |physicalEndpoints (fourArc j) x k - nodes 0 (fourArc j).succ k - (LastRow.mid j k:ℝ)| ≤ _
  rw [physicalEndpoints,if_neg hi]
  exact abs_le.mpr ⟨by linarith only [(abs_le.mp component).1,(abs_le.mp ap).1],
                     by linarith only [(abs_le.mp component).2,(abs_le.mp ap).2]⟩

/-- The remaining endpoint integration in the center hypothesis is the first
    of the four quarter segments. -/
theorem orbit_from_first_jump
    (reports : ∀ j : Fin 164, centerAt (batchIndex 43 (by decide) j) ∧
      derivativeAt (batchIndex 43 (by decide) j))
    {s α β : ℝ} (hs : 1≤s)
    (first : ∀ k, |physicalEndpoints (fourArc 0) (nodes 0 (fourArc 0).castSucc) k-
      nodes 0 (fourArc 0).succ k-(LastRow.mid 0 k:ℝ)| ≤ s*(1/10^20))
    (hb : 0≤β) (room : s*(3/1000)+(α+β)<409927979/10^9)
    (frozen : ∀ q : Row, ∑ j : Row, |fullTrialDefect (Pi.single j 1) q| ≤ α)
    (variation : ∀ z∈closedBall (0:RowArray) 1, ∀ q : Row, fourAbsRow z q≤β) :
    HasMatchedOrbit := by
  apply orbit_from_scaled_jumps reports hs _ hb room frozen variation
  intro j
  refine Fin.cases first (fun i k => (last_three_jumps i k).trans ?_) j
  linarith only [hs]
end HopfSpec.MixedReport
