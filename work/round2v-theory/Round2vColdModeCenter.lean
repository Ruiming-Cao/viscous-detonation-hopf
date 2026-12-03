import Round2vColdMode
import Round2sPhysical

noncomputable section
namespace HopfSpec.VolumeFlow.Cold
open TransitionNodes MixedReport

def modeQ : Fin 4 → ℚ := ![0,0,1,-1]
def modeBlock (i : Fin 2) : Fin 324 := ⟨320+(arc i).val,by have := (arc i).isLt; omega⟩

theorem center_input (j : Fin 4) :
    nodes 0 (fourArc j).castSucc = center (tailNode j) := by
  have h : (fourArc j).castSucc = globalNode (tailNode j) := by apply Fin.ext; change 672+j.val=352+(320+j.val); omega
  rw [h]; ext k; simp [nodes,displacement,TransitionMatching.archived_new]

private theorem center_output (j : Fin 4) :
    nodes 0 (fourArc j).succ = center (Round2sNodes.targetNode j) := by
  have h : (fourArc j).succ = globalNode (Round2sNodes.targetNode j) := by
    apply Fin.ext; change 672+j.val+1=352+(321+j.val); omega
  rw [h]; ext k; simp [nodes,displacement,TransitionMatching.archived_new]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 20000000 in
private theorem center_codes : ∀ (i : Fin 2) (k : Fin 4), let j:=arc i
    let s:=raw (tailNode j) 3
    let a:=raw (Round2sNodes.targetNode j) 3 + LastRow.mid j 3
    let b:=rawBlock (modeBlock i) k 2-rawBlock (modeBlock i) k 3
    0<s ∧ |a*modeQ k - b*s|+6/10^21 ≤ (14/10^14)*s := by decide +kernel

private theorem ratio_bound {y a s b m C : ℝ} (hs : 0<s) (hm : |m|≤1)
    (hy : |y-a|≤6/10^21) (hc : |a*m-b*s|+6/10^21≤C*s) : |y/s*m-b|≤C := by
  apply le_of_mul_le_mul_right _ hs
  calc
    |y/s*m-b| * s = |(y-a)*m+(a*m-b*s)| := by
      rw [←abs_of_pos hs,←abs_mul,abs_of_pos hs]
      congr 1; field_simp; ring
    _ ≤ |y-a| * |m| + |a*m-b*s| := by rw [←abs_mul]; exact abs_add_le .. 
    _ ≤ C*s := by
      have h := mul_le_mul hy hm (abs_nonneg m) (by norm_num)
      linarith

theorem center_mode_error (i : Fin 2) (k : Fin 4) :
    let j:=arc i
    let φ:=physicalEndpoints (fourArc j)
    let x:=nodes 0 (fourArc j).castSucc
    |fderiv ℝ φ x mode k - (finalBlock j k 2-finalBlock j k 3)| ≤ 14/10^14 := by
  let j:=arc i
  let x:=nodes 0 (fourArc j).castSucc
  have ini:=center_input j
  have bx : ‖x-center (tailNode j)‖≤(radius (tailNode j):ℝ) := by
    dsimp [x]; rw [ini,sub_self,norm_zero]; exact (Rat.cast_pos.mpr (radius_pos _)).le
  have hi : ¬(fourArc j).val < 672 := by change ¬672+_ < 672; omega
  have val:=last_three_jumps i.succ 3
  have je : i.succ.succ = j := by apply Fin.ext; change i.val+1+1=2+i.val; omega
  rw [je,center_output,physicalEndpoints,if_neg hi] at val
  have cert := center_codes i k
  have hp:= (Rat.cast_pos (K:=ℝ)).mpr cert.1
  have hc:= (Rat.cast_le (K:=ℝ)).mpr cert.2
  push_cast at hc
  let s := raw (tailNode j) 3
  have cin : x 3=(s:ℝ) := congrFun ini 3
  have m : (modeQ k:ℝ)=mode k := by fin_cases k <;> norm_num [modeQ,mode]
  have m1 : |(modeQ k:ℝ)|≤1 := by fin_cases k <;> norm_num [modeQ]
  have hval : |trajectory (1/4) x 3-((raw (Round2sNodes.targetNode j) 3 : ℝ)+(LastRow.mid j 3 : ℝ))| ≤ 6/10^21 := by
    simpa only [sub_add_eq_sub_sub] using val
  dsimp only
  rw [physicalEndpoints,if_neg hi,tangent_mode i bx (Set.right_mem_Icc.mpr (by norm_num))]
  change |trajectory (1/4) x 3 / x 3 * mode k - _|≤_
  rw [cin,←m]
  exact ratio_bound hp m1 hval hc

#print axioms center_mode_error
end HopfSpec.VolumeFlow.Cold
