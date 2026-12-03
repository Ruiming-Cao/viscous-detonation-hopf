import LeftFrame
import LeftCutData

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame

def archive : ProfilePoint := fun i => (cutQ i:ℝ)
def labelBox (b : SaddleBlocks) (q : ProfilePoint) : Set CutoffPoint :=
  closedBall (free b q) (1/10^31)

private theorem small_archive : ‖archive‖≤9/10^30 := by
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤9/10^30)).2
  intro i
  have h := Rat.cast_le (K:=ℝ) |>.mpr (cut_data.2.2 i)
  push_cast at h; exact h

private theorem labels {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {q : ProfilePoint} (hq : ‖q‖≤9/10^30) {p : CutoffPoint} (hp : p∈labelBox b q) :
    p∈U ∧ |p 0|≤1/10^29 := by
  have d i := (dist_le_pi_dist p (free b q) i).trans (show dist p (free b q)≤1/10^31 from hp)
  have upper (i : Fin 2) : |p i|≤|free b q i|+1/10^31 := by
    have h := d i; rw [Real.dist_eq] at h
    have tri := abs_add_le (p i-free b q i) (free b q i)
    rw [sub_add_cancel] at tri
    linarith only [tri,h]
  obtain ⟨f,g⟩ := free_bounds hm q
  unfold burntScale at g
  have a : |p 0|≤1/10^29 := by linarith only [upper 0,f,hq]
  refine ⟨mem_ball_zero_iff.mpr (lt_of_le_of_lt ?_ (by norm_num [radius] : (19/10^24:ℝ)<radius)),a⟩
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤19/10^24)).2
  intro i; fin_cases i
  · exact a.trans (by norm_num)
  · change |p 1|≤_; linarith only [upper 1,g,hq]

private theorem reference_size {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {p : CutoffPoint} (hp : p∈U) (h0 : |p 0|≤1/10^29) : ‖reference b p‖≤9/10^28 := by
  have H := burnt_block_bounds base_mem hm
  have h1 : |p 1|≤2/10^23 := (norm_le_pi_norm p 1).trans (mem_ball_zero_iff.mp hp).le
  have s := mul_le_mul (fast_coefficients hm).2.2 h1 (abs_nonneg _) (by norm_num)
  rw [← abs_mul] at s
  have a (x : ℝ) (l u : ℝ) (hx : l≤x ∧ x≤u) (hl : 0≤l+30) (hu : u≤30) :
      |x-b.A|≤41 := abs_le.mpr ⟨by linarith only [hx.1,hl,H.aBounds.2],by linarith only [hx.2,hu,H.aBounds.1]⟩
  have x := mul_le_mul (a _ _ _ H.gasPlus (by norm_num) (by norm_num)) h0 (abs_nonneg _) (by norm_num)
  have y := mul_le_mul (a _ _ _ H.gasMinus (by norm_num) (by norm_num)) s (abs_nonneg _) (by norm_num)
  rw [←abs_mul] at x y
  change ‖b.chart burntScale_pos.ne' (linearTail b 0 p)‖≤_
  rw [linearTail_initial]; apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤9/10^28)).2
  intro i; fin_cases i
  · change |b.B*(p 0+stableGasSlope b*p 1)|≤_
    rw [H.bEq,abs_mul]; norm_num
    linarith only [abs_add_le (p 0) (stableGasSlope b*p 1),h0,s]
  · change |(b.gp-b.A)*p 0+(b.gn-b.A)*(stableGasSlope b*p 1)|≤_
    linarith only [abs_add_le ((b.gp-b.A)*p 0) ((b.gn-b.A)*(stableGasSlope b*p 1)),x,y]
  · change |burntScale*b.m*(p 1+0)|≤_
    rw [add_zero,abs_mul,abs_of_pos (mul_pos burntScale_pos b.m_pos)]
    have m := mul_le_mul H.mBounds.2 h1 (abs_nonneg _) (by norm_num)
    unfold burntScale; linarith only [m]
  · change |burntScale*(b.rp*p 1+b.rn*0)|≤_
    rw [mul_zero,add_zero,abs_mul,abs_of_pos burntScale_pos,abs_mul,abs_of_pos b.rp_pos]
    have m := mul_le_mul (base_mode_separation hm).2.2.2.1 h1 (abs_nonneg _) (by norm_num)
    unfold burntScale; linarith only [m]

private theorem canonical {b X} (fr : Frame b X) : BurntGraphAt leftParam b burntScale_pos burntRadius := by
  have constants := burnt_chart_constants (burnt_block_bounds base_mem fr.1.1)
  apply burnt_graph_of_chart (burnt_chart_of_residual_bound _ _ _ ?_)
  apply LipschitzOnWith.of_dist_le_mul
  intro x hx y hy
  apply ((burnt_residual_certificate base_mem fr.1.1).dist_le_mul _ hx _ hy).trans
  apply mul_le_mul_of_nonneg_right _ dist_nonneg
  rw [Real.coe_toNNReal _ (by linarith only [constants.1])]
  change (1/8000:ℝ)≤b.decay/4; linarith only [constants.1]

theorem trapped_trace {b X} (fr : Frame b X) {p : CutoffPoint} (hp : p∈U)
    {v : ℝ → ProfilePoint} (hv : BurntTrapped leftParam (b.chart burntScale_pos.ne') burntRadius v)
    (proj : free b (v 0-burntPoint)=p) : ∀ t≥0, burntCoords (b.chart burntScale_pos.ne') v (-t)=X t p := by
  have fits : 2*‖p‖≤burntRadius := by
    have h : ‖p‖<2/10^23 := mem_ball_zero_iff.mp hp; unfold burntRadius; linarith only [h]
  obtain ⟨w,hw,eq⟩ := (fr.1.2 p fits).1
  obtain ⟨g,_,_,uniq,_⟩ := canonical fr
  have head : burntCoords (b.chart burntScale_pos.ne') w 0=X 0 p := by simpa using eq 0
  have d := (fr.1.2 p fits).2
  have a := uniq ⟨p,fits⟩ v hv (congrFun proj 0) (congrFun proj 1)
  have b' := uniq ⟨p,fits⟩ w hw ((congrFun head 0).trans d.1) ((congrFun head 2).trans d.2)
  intro t ht
  have same := (a.trans b'.symm) (show -t∈Iic (0:ℝ) from neg_nonpos.mpr ht)
  simpa only [burntCoords,same] using eq t

private theorem realized {b X} (fr : Frame b X) {p : CutoffPoint} (hp : p∈U) (c : ℝ) :
    ∃ W : ℝ → ProfilePoint, W c=burntPoint+trace b X p ∧
      (∀ t≤c, HasDerivWithinAt W (profileField leftParam (W t)) (Iic c) t) ∧
      ∀ L≥0, dist (W (c-L)) burntPoint≤200*‖p‖*Real.exp (-L/2000) := by
  have fits : 2*‖p‖≤burntRadius := by
    have h : ‖p‖<2/10^23 := mem_ball_zero_iff.mp hp; unfold burntRadius; linarith only [h]
  let e := b.chart burntScale_pos.ne'
  obtain ⟨w,hw,eq⟩ := (fr.1.2 p fits).1
  have head : e.symm (w 0-burntPoint)=X 0 p := by simpa [burntCoords,e] using eq 0
  have data := (fr.1.2 p fits).2
  have constants := burnt_chart_constants (burnt_block_bounds base_mem fr.1.1)
  obtain ⟨g,_,_,unique,dec⟩ := canonical fr
  have idw := unique ⟨p,fits⟩ w hw (congrFun head 0 |>.trans data.1) (congrFun head 2 |>.trans data.2)
  refine ⟨fun t => w (t-c),?_,?_,?_⟩
  · change w (c-c)=burntPoint+e (X 0 p); rw [sub_self]
    rw [←head,e.apply_symm_apply]; abel
  · intro t ht
    have m : MapsTo (fun s : ℝ => s-c) (Iic c) (Iic 0) := fun s h => (show s-c≤0 from sub_nonpos.mpr h)
    simpa [Function.comp_def] using ((hw _ (sub_nonpos.mpr ht)).1.scomp t
      ((hasDerivAt_id t).sub_const c).hasDerivWithinAt m)
  · intro L hL
    change dist (w (c-L-c)) burntPoint≤_
    rw [show c-L-c= -L by ring,idw (neg_nonpos.mpr hL)]
    exact (dec ⟨p,fits⟩ L hL).trans (mul_le_mul
      (mul_le_mul_of_nonneg_right (by linarith only [constants.2.2.1] : 2*‖e.toContinuousLinearMap‖≤200) (norm_nonneg p))
      (Real.exp_le_exp.mpr (by linarith only [mul_le_mul_of_nonneg_right constants.1 hL]))
      (Real.exp_pos _).le (by positivity))

def SectionAt (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint) (c : ℝ) (q : ProfilePoint) :=
  ∀ p∈labelBox b q, ∃ W : ℝ → ProfilePoint, W c=burntPoint+trace b X p ∧
    dist (W c) (burntPoint+q)≤1/10^27 ∧
    (∀ t≤c, HasDerivWithinAt W (profileField leftParam (W t)) (Iic c) t) ∧
    (∀ L≥0, dist (W (c-L)) burntPoint≤200*‖p‖*Real.exp (-L/2000)) ∧
    HasFDerivAt (trace b X) (fderiv ℝ (trace b X) p) p ∧
    ∀ h, ‖h‖≤2*‖fderiv ℝ (trace b X) p (scaled h)‖ ∧
      ‖fderiv ℝ (trace b X) p (scaled h)-reference b (scaled h)‖≤1/1000*‖h‖

theorem archived_left_sections : ∃ b X, Frame b X ∧
    SectionAt b X (-180) sectionArchivePoint ∧ SectionAt b X (-168) archive := by
  obtain ⟨b,X,fr⟩ := exact_frame
  have run (c : ℝ) {q : ProfilePoint} (hq : ‖q‖≤9/10^30) : SectionAt b X c q := by
    intro p hp
    obtain ⟨u,a⟩ := labels fr.1.1 hq hp
    obtain ⟨w,anchor,ode,dec⟩ := realized fr u c
    obtain ⟨df,_,error,deriv⟩ := fr.2.2 p u
    refine ⟨w,anchor,?_,ode,dec,df,fun h => (deriv h).2⟩
    rw [anchor,dist_add_left,dist_eq_norm]
    have pn : ‖p‖≤2/10^23 := (mem_ball_zero_iff.mp u).le
    have bnd := norm_add_le (trace b X p-reference b p) (reference b p)
    rw [sub_add_cancel] at bnd
    unfold radius at error
    linarith only [norm_sub_le (trace b X p) q,bnd,error,reference_size fr.1.1 u a,pn,hq]
  exact ⟨b,X,fr,run _ (section_archive_size.trans (by norm_num)),run _ small_archive⟩

#print axioms trapped_trace
#print axioms archived_left_sections
end HopfSpec.LeftFrame
