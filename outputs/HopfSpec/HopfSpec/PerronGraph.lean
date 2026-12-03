import HopfSpec.PerronKernel
import HopfSpec.BurntModes

noncomputable section
open Set Filter Metric BoundedContinuousFunction
open scoped Topology BoundedContinuousFunction NNReal
namespace HopfSpec

def modalPart (l : ProfilePoint) (x : ProfilePoint) : ProfilePoint := fun i => l i*x i
private abbrev Curves := ℝ →ᵇ ProfilePoint
private def clampTime (t : ℝ) := max t 0
private def amplitude (η t : ℝ) := Real.exp (-η*clampTime t)
private theorem amp_pos (η t : ℝ) : 0 < amplitude η t := Real.exp_pos _
private theorem amp_le {η : ℝ} (hη : 0 ≤ η) (t : ℝ) : amplitude η t ≤ 1 :=
  Real.exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hη) (le_max_right _ _))
private theorem amp_cont (η : ℝ) : Continuous (amplitude η) := by unfold amplitude clampTime; fun_prop

private def weightedRhs (η : ℝ) (N : ProfilePoint → ProfilePoint) (u : Curves) (t : ℝ) :
    ProfilePoint := -(amplitude η t)⁻¹ • N (amplitude η t • u (clampTime t))

private theorem inside {u : Curves} {r R η : ℝ} (hu : ‖u‖ ≤ r) (hr : r ≤ R) (hη : 0 ≤ η) (t : ℝ) :
    amplitude η t • u (clampTime t) ∈ closedBall 0 R := by
  rw [mem_closedBall_zero_iff,norm_smul,Real.norm_eq_abs,abs_of_pos (amp_pos _ _)]
  exact ((mul_le_of_le_one_left (norm_nonneg _) (amp_le hη t)).trans (u.norm_coe_le_norm _)).trans (hu.trans hr)

private theorem forced_cont {η R r : ℝ} (hη : 0 ≤ η) {N : ProfilePoint → ProfilePoint}
    {K : ℝ≥0} (lip : LipschitzOnWith K N (closedBall 0 R)) {u : Curves} (hu : ‖u‖ ≤ r) (hr : r ≤ R) :
    Continuous (weightedRhs η N u) := by
  have ct : Continuous clampTime := continuous_id.max continuous_const
  exact ((amp_cont η).inv₀ (fun t => (amp_pos η t).ne')).neg.smul
    (lip.continuousOn.comp_continuous ((amp_cont η).smul (u.continuous.comp ct)) (inside hu hr hη))

private theorem forced_dist {η R r : ℝ} (hη : 0 ≤ η) {N : ProfilePoint → ProfilePoint}
    {K : ℝ≥0} (lip : LipschitzOnWith K N (closedBall 0 R)) {u v : Curves}
    (hu : ‖u‖ ≤ r) (hv : ‖v‖ ≤ r) (hr : r ≤ R) (t : ℝ) :
    dist (weightedRhs η N u t) (weightedRhs η N v t) ≤ (K:ℝ)*dist u v := by
  have ha := amp_pos η t
  have h := lip.dist_le_mul _ (inside hu hr hη t) _ (inside hv hr hη t)
  rw [weightedRhs,weightedRhs,dist_smul₀,Real.norm_eq_abs,abs_neg,abs_inv,abs_of_pos ha]
  rw [dist_smul₀,Real.norm_eq_abs,abs_of_pos ha] at h
  have hc := mul_le_mul_of_nonneg_left h (inv_nonneg.mpr ha.le)
  calc
    _ ≤ _ := hc
    _ = (K:ℝ)*dist (u (clampTime t)) (v (clampTime t)) := by field_simp; ring
    _ ≤ _ := mul_le_mul_of_nonneg_left (dist_coe_le_dist _) K.coe_nonneg

private theorem forced_bound {η R r : ℝ} (hη : 0 ≤ η) {N : ProfilePoint → ProfilePoint}
    (hN : N 0 = 0) {K : ℝ≥0} (lip : LipschitzOnWith K N (closedBall 0 R))
    {u : Curves} (hu : ‖u‖ ≤ r) (hr : r ≤ R) (t : ℝ) (i : Fin 4) :
    |weightedRhs η N u t i| ≤ (K:ℝ)*r := by
  have hz : ‖(0:Curves)‖ ≤ r := by simpa using (norm_nonneg u).trans hu
  have h := forced_dist hη lip hu hz hr t
  have hzero : weightedRhs η N 0 t = 0 := by simp [weightedRhs,hN]
  rw [hzero,dist_zero_right,dist_zero_right] at h
  exact (norm_le_pi_norm _ i).trans (h.trans (mul_le_mul_of_nonneg_left hu K.coe_nonneg))

private def response (η : ℝ) (l p : ProfilePoint) (N : ProfilePoint → ProfilePoint)
    (u : Curves) (t : ℝ) : ProfilePoint := fun i =>
  perronScalar (η-l i) (p i) (fun s => weightedRhs η N u s i) (clampTime t)

/-- Weighted half-line Lyapunov–Perron construction. Positive spatial
modes supply the free data at the cutoff. Every coordinate is bounded along
one and the same exact trajectory. -/
theorem modal_negative_tail {l : ProfilePoint} {η R : ℝ} (hη : 0 < η)
    {N : ProfilePoint → ProfilePoint} (hN : N 0=0) {K : ℝ≥0}
    (lip : LipschitzOnWith K N (closedBall 0 R))
    (sep : ∀ i, 0 < |η-l i| ∧ 2*(K:ℝ) ≤ |η-l i|)
    (p : ProfilePoint) (hp : 2*‖p‖ ≤ R) :
    ∃ x : ℝ → ProfilePoint, (∀ i, η < l i → x 0 i=p i) ∧
      ∀ t ∈ Ici (0:ℝ), HasDerivWithinAt x (-(modalPart l (x t)+N (x t))) (Ici 0) t ∧
        ‖x t‖ ≤ 2*‖p‖*Real.exp (-η*t) := by
  let r := 2*‖p‖
  have hr : 0 ≤ r := by dsimp [r]; positivity
  let S := closedBall (0:Curves) r
  have hnorm (u : S) : ‖(u:Curves)‖ ≤ r := mem_closedBall_zero_iff.mp u.property
  let f (u : S) (i : Fin 4) (t : ℝ) := weightedRhs η N u t i
  have hf (u : S) (i) : Continuous (f u i) :=
    (continuous_apply i).comp (forced_cont hη.le lip (hnorm u) hp)
  have hb (u : S) i t : |f u i t| ≤ (K:ℝ)*r := forced_bound hη.le hN lip (hnorm u) hp t i
  have hn i : η-l i ≠ 0 := abs_pos.mp (sep i).1
  have hc (u : S) : Continuous (response η l p N u) := by
    apply continuous_pi
    intro i
    exact (continuous_iff_continuousAt.mpr
      (fun t => (perronScalar_deriv (η-l i) (p i) (hf u i) t).continuousAt)).comp
      (continuous_id.max continuous_const)
  have budget i (d : ℝ) (hd : 0 ≤ d) : (K:ℝ)*d/|η-l i| ≤ d/2 := by
    apply (div_le_iff₀ (sep i).1).mpr
    linarith only [mul_le_mul_of_nonneg_right (sep i).2 hd]
  have hmap (u : S) (t) : ‖response η l p N u t‖ ≤ r := by
    apply (pi_norm_le_iff_of_nonneg hr).mpr
    intro i
    have h := perronScalar_bound (p := p i) (hn i) (hf u i) (fun t _ => hb u i t)
      (le_max_right t 0)
    have hpi : |p i| ≤ ‖p‖ := norm_le_pi_norm p i
    exact h.trans ((add_le_add hpi (budget i r hr)).trans (by dsimp [r]; linarith))
  let Φ (u : S) : S :=
    ⟨BoundedContinuousFunction.ofNormedAddCommGroup (response η l p N u) (hc u) r (hmap u),
      mem_closedBall_zero_iff.mpr ((BoundedContinuousFunction.norm_le hr).mpr (hmap u))⟩
  have hΦ : ContractingWith (1/2 : ℝ≥0) Φ := by
    refine ⟨by apply NNReal.coe_lt_coe.mp; norm_num,LipschitzWith.of_dist_le_mul fun u v => ?_⟩
    change dist ((Φ u).val) ((Φ v).val) ≤ ((1/2:ℝ≥0):ℝ)*dist (u:Curves) (v:Curves)
    rw [BoundedContinuousFunction.dist_le (by positivity)]
    intro t
    rw [dist_pi_le_iff (by positivity)]
    intro i
    have hd (s : ℝ) : |f u i s-f v i s| ≤ (K:ℝ)*dist (u:Curves) (v:Curves) := by
      exact (dist_le_pi_dist (weightedRhs η N u s) (weightedRhs η N v s) i).trans
        (forced_dist hη.le lip (hnorm u) (hnorm v) hp s)
    change |perronScalar _ _ _ _ - perronScalar _ _ _ _| ≤ _
    rw [perronScalar_sub (hn i) (hf u i) (hf v i) (fun s _ => hb u i s) (fun s _ => hb v i s)]
    have h := perronScalar_bound (p := p i-p i) (hn i) ((hf u i).sub (hf v i))
      (fun s _ => hd s) (le_max_right t 0)
    simp only [sub_self,abs_zero,zero_add] at h
    have hfinal : dist (u:Curves) (v:Curves)/2 =
        ((1/2:ℝ≥0):ℝ)*dist (u:Curves) (v:Curves) := by push_cast; ring
    simpa only [sub_self,clampTime] using
      (h.trans (budget i (dist (u:Curves) (v:Curves)) dist_nonneg)).trans_eq hfinal
  letI : Nonempty S := ⟨⟨0,mem_closedBall_self hr⟩⟩
  have hclosed : IsClosed S := isClosed_closedBall
  letI : CompleteSpace S := hclosed.completeSpace_coe
  let u := hΦ.fixedPoint
  have eq (s : ℝ) (i) : (u.val s) i = perronScalar (η-l i) (p i) (f u i) (clampTime s) :=
    congrArg (fun z : S => z.val s i) hΦ.fixedPoint_isFixedPt.symm
  let x := fun t : ℝ => Real.exp (-η*t) • (u.val t)
  refine ⟨x,?_,?_⟩
  · intro i hi
    simpa [x,clampTime,perronScalar_initial (sub_neg.mpr hi)] using eq 0 i
  intro t ht
  change 0 ≤ t at ht
  have huid s (hs : 0 ≤ s) (i) : u.val s i = perronScalar (η-l i) (p i) (f u i) s := by
    simpa [clampTime,max_eq_left hs] using eq s i
  have hfval i : f u i t = -(Real.exp (-η*t))⁻¹ * (N (x t)) i := by
    simp [f,weightedRhs,amplitude,clampTime,max_eq_left ht,x]
  constructor
  · apply hasDerivWithinAt_pi.mpr
    intro i
    have hd := (perronScalar_deriv (η-l i) (p i) (hf u i) t).hasDerivWithinAt (s := Ici 0)
    have d := (hd.congr_of_mem (fun s hs => huid s hs i) ht)
    have he := (((hasDerivAt_id t).const_mul (-η)).exp).hasDerivWithinAt (s := Ici 0)
    convert he.mul d using 1
    rw [← huid t ht i,hfval]
    change -(l i*(Real.exp (-η*t)*u.val t i)+(N (x t)) i) = _
    simp only [id_eq,mul_one]
    field_simp
    ring
  · rw [show ‖x t‖ = Real.exp (-η*t)*‖u.val t‖ by simp [x,norm_smul,Real.norm_eq_abs]]
    rw [mul_comm (2*‖p‖)]
    exact mul_le_mul_of_nonneg_left ((u.val.norm_coe_le_norm t).trans (hnorm u)) (Real.exp_pos _).le

end HopfSpec
