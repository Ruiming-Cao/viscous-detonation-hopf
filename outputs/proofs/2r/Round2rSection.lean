import Round2rRightMarker
import Round2rMarker

noncomputable section
open Metric Set
namespace HopfSpec.MixedReport
open LeftArc.WeightedBatch TransitionNodes VolumeFlow

private theorem quarter_above {z : RowArray} (hz : z∈closedBall 0 1) {W : ℝ → ProfilePoint}
    (dw : ∀ t, HasDerivAt W (profileField leftParam (W t)) t)
    (mesh : ∀ i : Fin 677, W (i.val/4-168)=burntPoint+physicalNodes (nodes z) i)
    (j : Fin 4) (start : marker≤W (j.val/4) 0)
    {t : ℝ} (ht : t∈Ioc 0 (1/4)) : marker<W (t+j.val/4) 0 := by
  let i := globalNode (tailNode j)
  let x := nodes z i
  let a : ℝ := j.val/4
  let u := fun s : ℝ => W (s+a)-burntPoint
  have hx := node_in_entrance hz i
  change ‖x-TransitionMatching.archivedCenters (globalNode (tailNode j))‖≤_ at hx
  rw [TransitionMatching.archived_new] at hx
  have node := mesh i
  have clock : (i.val:ℝ)/4-168=a := by dsimp [i,globalNode,tailNode,a]; push_cast; ring
  have ne : i≠676 := by
    intro e
    have v := congrArg Fin.val e
    change 352+(320+j.val)=676 at v
    omega
  rw [clock,physicalNodes,if_neg ne] at node
  have ini : u 0=x := by simp [u,node,x,add_sub_cancel_left]
  have du : solvesOn (fun _ => baseField) u 0 (1/4) := by
    intro s _
    have d := ((dw (s+a)).scomp s ((hasDerivAt_id s).add_const a)).sub_const burntPoint
    have eq : burntPoint+(W (s+a)-burntPoint)=W (s+a) := by abel
    simpa only [u,baseField,eq,one_smul,Function.comp_def,id_eq] using d.hasDerivWithinAt
  have hstart : marker≤zndVolume 0+x 0 := by
    change marker≤W a 0 at start
    rw [node] at start
    exact start
  have hcc := Ioc_subset_Icc_self ht
  have agree := quarter_agrees j hx ini du hcc
  have lower := quarter_marker j hx hstart hcc
  change u t = trajectory t x at agree
  rw [←agree] at lower
  change marker + t/100 ≤ zndVolume 0+(W (t+a) 0-zndVolume 0) at lower
  change marker<W (t+a) 0
  linarith only [lower,ht.1]

theorem marker_first_unit {z : RowArray} (hz : z∈closedBall 0 1) {W : ℝ → ProfilePoint}
    (dw : ∀ t, HasDerivAt W (profileField leftParam (W t)) t)
    (phase : W 0 0=marker)
    (mesh : ∀ i : Fin 677, W (i.val/4-168)=burntPoint+physicalNodes (nodes z) i)
    {t : ℝ} (ht : t∈Ioc 0 1) : marker<W t 0 := by
  have step (j : Fin 4) (s : marker≤W (j.val/4) 0)
      (r : ℝ) (h : r∈Ioc (j.val/4:ℝ) (j.val/4+1/4)) : marker<W r 0 := by
    have h' : r-j.val/4∈Ioc (0:ℝ) (1/4) := ⟨by linarith only [h.1],by linarith only [h.2]⟩
    simpa only [sub_add_cancel] using quarter_above hz dw mesh j s h'
  have s0 := step 0 (by simpa using phase.ge)
  norm_num at s0
  have s1 := step 1 (by norm_num; exact (s0 (1/4) (by norm_num) le_rfl).le)
  norm_num at s1
  have s2 := step 2 (by norm_num; exact (s1 (1/2) (by norm_num) le_rfl).le)
  norm_num at s2
  have s3 := step 3 (s2 (3/4) (by norm_num) le_rfl).le
  norm_num at s3
  by_cases h1 : t≤1/4
  · exact s0 t ht.1 h1
  by_cases h2 : t≤1/2
  · exact s1 t (lt_of_not_ge h1) h2
  by_cases h3 : t≤3/4
  · exact s2 t (lt_of_not_ge h2) h3
  exact s3 t (lt_of_not_ge h3) (by change t≤(3:ℝ)/4+1/4; linarith only [ht.2])
end HopfSpec.MixedReport
