import Round2vColdModeCenter

noncomputable section
open Set Metric
namespace HopfSpec.VolumeFlow.Cold
open TransitionNodes MixedReport ColdPoly

abbrev secant_entrance (i : Fin 2) (l : Fin 4) (c : Curve) :=
  Round2sNodes.entryOK (arc i) (fun k => endpointQ c (-1) k - (if k=l then 1/10^10 else 0))

abbrev secant_exit (i : Fin 2) (l : Fin 4) (c : Curve) :=
  ∀ k, |endpointQ c 1 k-endpointQ (tailCurve i.succ) 1 k-(1/10^10)*rawBlock (modeBlock i) k l| ≤ 1/10^19

private theorem curve_close (j : Fin 4) (c : Curve) {u : ProfilePoint}
    (hc : localCheck c) (hu : ‖u-center (tailNode j)‖≤(radius (tailNode j):ℝ))
    (ini : ‖Round2sNodes.realVec (endpointQ c (-1))-(burntPoint+u)‖≤1/10^50) (k : Fin 4) :
    |burntPoint k + physicalEndpoints (fourArc j) u k - (endpointQ c 1 k : ℝ)| ≤ 1/10^21 := by
  have e0 : point c 0=Round2sNodes.realVec (endpointQ c (-1)) :=
    funext (point_endpoint c (-1) 0 (by norm_num))
  have e1 : point c (1/4)=Round2sNodes.realVec (endpointQ c 1) :=
    funext (point_endpoint c 1 (1/4) (by norm_num))
  have ep := cold_endpoint j hu (point c) (slope c) (fun s _ => (point_deriv c s).hasDerivWithinAt)
    (fun _ hs => (point_bounds hc hs).2.2) (fun _ hs => (point_bounds hc hs).2.1)
    (by rw [e0,norm_sub_rev]; exact ini) (fun _ hs => point_residual hc hs)
  have h := (norm_le_pi_norm (burntPoint+trajectory (1/4) u - point c (1/4)) k).trans ep
  have hi : ¬(fourArc j).val<672 := by change ¬672+j.val<672; omega
  rw [physicalEndpoints,if_neg hi,e1] at *
  exact h

def tailSecantBlock (i : Fin 3) : Fin 324 := ⟨320+i.succ.val,by have := i.succ.isLt; omega⟩

abbrev tail_secant_entrance (i : Fin 3) (l : Fin 4) (c : Curve) :=
  Round2sNodes.entryOK i.succ (fun k => endpointQ c (-1) k-(if k=l then 1/10^10 else 0))

abbrev tail_secant_exit (i : Fin 3) (l : Fin 4) (c : Curve) :=
  ∀ k, |endpointQ c 1 k-endpointQ (tailCurve i) 1 k-(1/10^10)*rawBlock (tailSecantBlock i) k l| ≤ 1/10^19

private theorem width : ∀ i : Fin 3, (1/10^10 : ℚ) ≤ radius (tailNode i.succ) := by decide +kernel

theorem tail_secant_sound (i : Fin 3) (l : Fin 4) (c : Curve)
    (hc : localCheck c) (hs : tail_secant_entrance i l c) (he : tail_secant_exit i l c) (k : Fin 4) :
    let j:=i.succ
    let φ:=physicalEndpoints (fourArc j)
    let x:=nodes 0 (fourArc j).castSucc
    |(φ (x+(1/10^10:ℝ) • PhysicalMatching.axis l) k - φ x k)/(1/10^10)-finalBlock j k l| ≤ 102/10^11 := by
  let j := i.succ
  let x := nodes 0 (fourArc j).castSucc
  let d := (1/10^10:ℝ) • PhysicalMatching.axis l
  have x0 : x=center (tailNode j) := center_input j
  have h0 : ‖x-center (tailNode j)‖≤(radius (tailNode j):ℝ) := by
    rw [x0,sub_self,norm_zero]; exact (Rat.cast_pos.mpr (radius_pos _)).le
  have wd : (1/10^10:ℝ) ≤ (radius (tailNode j):ℝ) := by
    simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_pow,Rat.cast_ofNat] using (Rat.cast_le (K:=ℝ)).mpr (width i)
  have hd : ‖x+d-center (tailNode j)‖≤(radius (tailNode j):ℝ) := by
    rw [←x0,add_sub_cancel_left]
    refine le_trans ((pi_norm_le_iff_of_nonneg (by norm_num : 0≤(1/10^10:ℝ))).mpr ?_) wd
    intro n; change |(1/10^10:ℝ)*(if l=n then 1 else 0)| ≤ _
    split
    · rw [mul_one,abs_of_pos (by positivity)]
    · simp
  have init := Round2sNodes.entry_sound hs
  have shiftEq : Round2sNodes.realVec (endpointQ c (-1)) - (burntPoint+(x+d)) =
      Round2sNodes.realVec (fun n => endpointQ c (-1) n-(if n=l then 1/10^10 else 0))-(burntPoint+x) := by
    ext n; change _ - (_+(_+d n)) = ((_ - (if n=l then 1/10^10 else 0) : ℚ):ℝ) - _
    dsimp [d,Round2sNodes.realVec,PhysicalMatching.axis]
    by_cases h : n=l
    · simp [h]; ring
    · simp [h,Ne.symm h]
  have epos := curve_close j c hc hd (by rw [shiftEq]; exact init) k
  have ci := Round2sNodes.entry_sound (tail_nodes i).1
  have ebase := curve_close j (tailCurve i) (tail_checked _) h0 ci k
  have ee := (Rat.cast_le (K:=ℝ)).mpr (he k)
  push_cast at ee
  change |(_ - (rawBlock (tailSecantBlock i) k l : ℝ))| ≤ _
  change |(physicalEndpoints (fourArc j) (x+d) k - physicalEndpoints (fourArc j) x k)/(1/10^10) -
      (rawBlock (tailSecantBlock i) k l : ℝ)| ≤ _
  apply abs_le.mpr
  constructor <;> linarith only [(abs_le.mp epos).1,(abs_le.mp epos).2,(abs_le.mp ebase).1,
    (abs_le.mp ebase).2,(abs_le.mp ee).1,(abs_le.mp ee).2]

theorem cold_secant_sound (i : Fin 2) (l : Fin 4) (c : Curve)
    (hc : localCheck c) (hs : secant_entrance i l c) (he : secant_exit i l c) (k : Fin 4) :
    let j:=arc i
    let φ:=physicalEndpoints (fourArc j)
    let x:=nodes 0 (fourArc j).castSucc
    |(φ (x+(1/10^10:ℝ) • PhysicalMatching.axis l) k - φ x k)/(1/10^10)-finalBlock j k l| ≤ 102/10^11 := by
  have idx : i.succ.succ=arc i := by apply Fin.ext; change i.val+1+1=2+i.val; omega
  have idxB : tailSecantBlock i.succ=modeBlock i := by apply Fin.ext; change 320+i.succ.succ.val=320+(arc i).val; rw [idx]
  have e : tail_secant_entrance i.succ l c := by simpa only [tail_secant_entrance,idx] using hs
  have f : tail_secant_exit i.succ l c := by simpa only [tail_secant_exit,idxB] using he
  simpa only [idx] using tail_secant_sound i.succ l c hc e f k

#print axioms tail_secant_sound
#print axioms cold_secant_sound
end HopfSpec.VolumeFlow.Cold
