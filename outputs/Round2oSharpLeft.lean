import Round2oFrozenDefect
import Round2nLeftCenter

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame

/-- Separating the two gas modes avoids estimating both fuel columns by the
operator norm of the entire coordinate chart. -/
theorem small_physical_tail {b X} (fr : Frame b X) {p : CutoffPoint}
    (hp : p∈enlargedLabels b) (t : ℝ) (ht : 0≤t) :
    ‖physicalPath b X p t‖ ≤ 11/10^26 := by
  let e := b.chart burntScale_pos.ne'
  let v := fun s : ℝ => X s p
  obtain ⟨inU,p0⟩ := enlarged_labels_fit fr.1.1 hp
  have pn : ‖p‖ < 2/10^23 := mem_ball_zero_iff.mp inU
  have fit : 2*‖p‖ ≤ burntRadius := by unfold burntRadius; linarith
  obtain ⟨w,hw,coord⟩ := (fr.1.2 p fit).1
  have bound s (hs : 0≤s) : ‖v s‖≤burntRadius := by
    change ‖X s p‖ ≤ burntRadius
    rw [←coord]; exact (hw (-s) (neg_nonpos.mpr hs)).2
  let N := chartResidual leftParam e b.speeds
  have dz s (hs : 0≤s) : HasDerivWithinAt v (-(modalPart b.speeds (v s)+N (v s))) (Ici 0) s := by
    have d := reversed_modal_eqn (b:=b) hw hs
    dsimp only at d
    simp only [coord] at d
    exact d
  have n0 : N 0=0 := by
    simp [N,chartResidual,(profile_end_equilibria leftParam).2]
    funext i; simp [modalPart]
  have lip := burnt_residual_certificate base_mem fr.1.1
  have mm s (hs : 0≤s) : ‖N (v s)‖≤(1/8000)*burntRadius := by
    have h := lip.dist_le_mul (v s) (mem_closedBall_zero_iff.mpr (bound s hs)) 0
      (mem_closedBall_self (by norm_num [burntRadius]))
    change dist (N (v s)) (N 0) ≤ _ at h
    rw [n0,dist_zero_right,dist_zero_right] at h
    exact h.trans (by simpa using mul_le_mul_of_nonneg_left (bound s hs) (by norm_num : (0:ℝ)≤1/8000))
  have cn : ContinuousOn (fun s=>N (v s)) (Ici 0) :=
    lip.continuousOn.comp (fun s hs => (dz s hs).continuousWithinAt)
      (fun s hs => mem_closedBall_zero_iff.mpr (bound s hs))
  have each (i : Fin 4) (q : ℝ) (hn : b.speeds i≠0)
      (hq : 0<b.speeds i → v 0 i=q) :
      |v t i| ≤ |q|+((1/8000)*burntRadius)/|b.speeds i| := by
    let f s := -(N (v (max s 0)) i)
    have cf : Continuous f := ((continuous_apply i).comp (cn.comp_continuous
      (continuous_id.max continuous_const) (fun s => le_max_right s 0))).neg
    have force s (hs : 0≤s) : |f s|≤(1/8000)*burntRadius := by
      simpa only [f,abs_neg,max_eq_left hs] using
        (norm_le_pi_norm (N (v s)) i).trans (mm s hs)
    have eq s (hs : 0≤s) : HasDerivWithinAt (fun u => v u i)
        ((-b.speeds i)*v s i+f s) (Ici 0) s := by
      convert (hasDerivWithinAt_pi.mp (dz s hs) i) using 1
      simp [f,modalPart,max_eq_left hs]; ring
    have eb := perronScalar_bound (p:=q) (neg_ne_zero.mpr hn) cf force ht
    rw [←perronScalar_unique (p:=q) (neg_ne_zero.mpr hn) cf force eq
      (fun s hs => (norm_le_pi_norm (v s) i).trans (bound s hs)) (fun h => hq (neg_lt_zero.mp h)) t ht,
      abs_neg] at eb
    exact eb
  have sep := base_mode_separation fr.1.1
  have eq0 : v 0 0=p 0 := (fr.1.2 p fit).2.1
  have g0 := each 0 (p 0) b.gp_pos.ne' (fun _ => eq0)
  have g1 := each 1 0 b.gn_neg.ne (fun h => (not_lt_of_ge b.gn_neg.le h).elim)
  change |v t 0| ≤ |p 0|+((1/8000)*burntRadius)/|b.gp| at g0
  change |v t 1| ≤ |(0:ℝ)|+((1/8000)*burntRadius)/|b.gn| at g1
  rw [abs_of_pos b.gp_pos] at g0
  rw [abs_zero,zero_add,abs_of_neg b.gn_neg] at g1
  have s0 : (1/8000)*burntRadius/b.gp ≤ 125/10^29 := by
    rw [div_le_iff₀ b.gp_pos]; unfold burntRadius; linarith only [sep.1]
  have s1 : (1/8000)*burntRadius/(-b.gn) ≤ 25/10^28 := by
    rw [div_le_iff₀ (neg_pos.mpr b.gn_neg)]; unfold burntRadius; linarith only [sep.2.2.1]
  have a0 : |v t 0|≤126/10^29 := by linarith
  have a1 := g1.trans s1
  have fuel (i : Fin 4) : |v t i| ≤ burntRadius := (norm_le_pi_norm (v t) i).trans (bound t ht)
  have H := burnt_block_bounds base_mem fr.1.1
  have gpA : |b.gp-b.A|≤3 := abs_le.mpr ⟨by linarith only [sep.1,H.aBounds.2],
    by linarith only [sep.2.1,H.aBounds.1]⟩
  have gnA : |b.gn-b.A|≤41 := abs_le.mpr ⟨by linarith only [H.gasMinus.1,H.aBounds.2],
    by linarith only [b.gn_neg,H.aBounds.1]⟩
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤11/10^26)).2
  intro i; fin_cases i
  · change |b.B*(v t 0+v t 1)|≤_
    rw [H.bEq,abs_mul]; norm_num
    linarith only [abs_add_le (v t 0) (v t 1),a0,a1]
  · change |(b.gp-b.A)*v t 0+(b.gn-b.A)*v t 1|≤_
    apply (abs_add_le _ _).trans
    rw [abs_mul,abs_mul]
    linarith only [mul_le_mul gpA a0 (abs_nonneg _) (by norm_num),
      mul_le_mul gnA a1 (abs_nonneg _) (by norm_num)]
  · change |burntScale*b.m*(v t 2+v t 3)|≤_
    rw [abs_mul,abs_of_pos (mul_pos burntScale_pos b.m_pos)]
    have sum := (abs_add_le (v t 2) (v t 3)).trans (add_le_add (fuel 2) (fuel 3))
    have m := mul_le_mul H.mBounds.2 sum (abs_nonneg _) (by norm_num)
    unfold burntScale burntRadius at *
    linarith only [m]
  · change |burntScale*(b.rp*v t 2+b.rn*v t 3)|≤_
    rw [abs_mul,abs_of_pos burntScale_pos]
    have sum := abs_add_le (b.rp*v t 2) (b.rn*v t 3)
    rw [abs_mul,abs_mul,abs_of_pos b.rp_pos,abs_of_neg b.rn_neg] at sum
    have m := mul_le_mul sep.2.2.2.1 (fuel 2) (abs_nonneg _) (by norm_num)
    have n := mul_le_mul (show -b.rn ≤ 6 by linarith only [sep.2.2.2.2]) (fuel 3) (abs_nonneg _) (by norm_num)
    unfold burntScale burntRadius at *
    linarith only [sum,m,n]

def traceRowCap : Fin 2 → ℚ := ![125/10^42,178/10^42]

theorem frozen_trace_cap {b X} (fr : Frame b X) {p : CutoffPoint}
    (hp : p∈enlargedLabels b) (i : Fin 2) :
    |frozenLeft (trace b X p) i| ≤ (traceRowCap i:ℝ) := by
  let B : ℝ := 11/10^26
  have bs s (hs : 0≤s) : ‖physicalPath b X p s‖≤B := small_physical_tail fr hp s hs
  have neg (j : Fin 2) : (stableSigma j:ℝ)<0 := by fin_cases j <;> norm_num [stableSigma]
  have hn : 0≤(defectCap i:ℝ) := by fin_cases i <;> norm_num [defectCap]
  have lin s (hs : 0≤s) :
      |stableTest i (baseMatrix (physicalPath b X p s))-
        (stableSigma i:ℝ)*stableTest i (physicalPath b X p s)| ≤ (defectCap i:ℝ)*B :=
    (( (stableTest i).comp baseMatrix-(stableSigma i:ℝ) • stableTest i).le_opNorm _).trans
      (mul_le_mul (stableTest_defect i) (bs s hs) (norm_nonneg _) hn)
  have a := left_boundary_approx fr (enlarged_labels_fit fr.1.1 hp).1 (stableTest i)
    (neg i) (by norm_num [B] : B≤1/100) bs lin
  refine a.trans ((div_le_div_of_nonneg_right (add_le_add_left
    (mul_le_mul_of_nonneg_right (stableTest_norm i) (by norm_num [B] : 0≤64*B^2+50*B^3)) _)
    (neg_pos.mpr (neg i)).le).trans ?_)
  fin_cases i <;> norm_num [B,defectCap,testCap,stableSigma,traceRowCap]

theorem frozen_center_trace_cap {b X} (fr : Frame b X) (i : Fin 2) :
    |frozenLeft (trace b X (free b (MixedReport.nodes 0 0))) i| ≤ (traceRowCap i:ℝ) :=
  frozen_trace_cap fr (MixedReport.first_node_left_labels fr.1.1 (mem_closedBall_self (by norm_num))) i

#print axioms frozen_trace_cap
#print axioms frozen_center_trace_cap
#print axioms small_physical_tail
end HopfSpec.LeftFrame
