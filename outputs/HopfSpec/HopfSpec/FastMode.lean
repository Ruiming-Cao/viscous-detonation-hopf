import HopfSpec.MultiJoin

noncomputable section
open Set Metric
open scoped NNReal Interval
namespace HopfSpec

private theorem baseIn : leftParam ∈ Icc leftParam rightParam :=
  ⟨le_rfl,by norm_num [leftParam,rightParam]⟩

/-- Bounds on the two growth rates of the frozen hot equilibrium. -/
theorem base_mode_separation {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    10 ≤ b.gp ∧ b.gp ≤ 56/5 ∧ b.gn ≤ -5 ∧ b.rp ≤ 4 ∧ -6 ≤ b.rn := by
  let V := zndVolume 0
  have v : 25601/100000 ≤ V ∧ V ≤ 25603/100000 := burntVolume_certified
  have bd := burnt_block_bounds baseIn hm
  have ent (i j : Fin 4) := congrArg (fun M : Matrix (Fin 4) (Fin 4) ℝ => M i j) hm
  have eA := ent 0 0
  have eD := ent 1 1
  have eC := ent 1 0
  have ek := ent 3 2
  change b.A=(1-2*V+gammaG*freshEnergy)/diffusivity at eA
  change b.D= -V/diffusivity at eD
  change b.C=V*(V-1-gammaG*freshEnergy)/diffusivity at eC
  change b.k=rate leftParam*ignition leftParam (zndTemperature 0) at ek
  norm_num [gammaG,freshEnergy,diffusivity] at eA eD eC
  have A : 10 ≤ b.A ∧ b.A ≤ 501/50 := by constructor <;> linarith only [eA,v.1,v.2]
  have D : b.D ≤ -5 := by linarith only [eD,v.1]
  have C : -4 ≤ b.C ∧ b.C ≤ -3 := by
    constructor <;> nlinarith only [eC,v.1,v.2,sq_nonneg (V-1/4),
      mul_nonneg (show 0 ≤ 26/100-V by linarith only [v.2]) (show 0 ≤ 26/100+V by linarith only [v.1])]
  have pg (t : ℝ) : (t-b.gp)*(t-b.gn)=(t-b.A)*(t-b.D)+4*b.C := by
    rw [show (t-b.gp)*(t-b.gn)=t*t-t*(b.gp+b.gn)+b.gp*b.gn by ring,b.gas_sum,b.gas_prod,bd.bEq]; ring
  have gp : 10 ≤ b.gp := by
    by_contra! h
    nlinarith only [pg 10,mul_pos (sub_pos.mpr h) (by linarith only [b.gn_neg] : 0 < 10-b.gn),
      mul_nonpos_of_nonpos_of_nonneg (by linarith only [A.1] : 10-b.A ≤ 0) (by linarith only [D] : 0 ≤ 10-b.D),C.2]
  have gu : b.gp ≤ 56/5 := by
    by_contra! h
    have e := mul_le_mul (by linarith only [A.2] : (11/10:ℝ) ≤ 56/5-b.A)
      (by linarith only [D] : (16:ℝ) ≤ 56/5-b.D) (by norm_num) (by linarith only [A.2])
    nlinarith only [pg (56/5),C.1,e,mul_nonpos_of_nonpos_of_nonneg
      (by linarith only [h] : 56/5-b.gp ≤ 0) (by linarith only [b.gn_neg] : 0 ≤ 56/5-b.gn)]
  have gn : b.gn ≤ -5 := by
    by_contra! h
    nlinarith only [pg (-5),C.2,mul_neg_of_neg_of_pos (by linarith only [gp] : -5-b.gp < 0)
      (by linarith only [h] : 0 < b.gn+5),
      mul_nonpos_of_nonpos_of_nonneg (by linarith only [A.1] : -5-b.A ≤ 0) (by linarith only [D] : 0 ≤ -5-b.D)]
  have k : b.k ≤ 8 := by
    rw [ek]
    exact (mul_le_mul base_rate_upper (burntIgnition_certified baseIn).2
      (by linarith only [(burntIgnition_certified baseIn).1]) (by norm_num)).trans (by norm_num)
  have eq : (4-b.rp)*(4-b.rn)=16+4*b.m-b.m*b.k := by
    linear_combination -4*b.chem_sum+b.chem_prod
  have rp : b.rp ≤ 4 := by
    by_contra! h
    nlinarith only [eq,mul_le_mul_of_nonneg_left k b.m_pos.le,bd.mBounds.2,mul_nonpos_of_nonpos_of_nonneg
      (by linarith only [h] : 4-b.rp ≤ 0) (by linarith only [b.rn_neg] : 0 ≤ 4-b.rn)]
  exact ⟨gp,gu,gn,rp,by linarith only [b.chem_sum,rp,bd.mBounds.2]⟩

def fastPlus (b : SaddleBlocks) := fuelGasGain b/(b.gp-b.rp)
def fastMinus (b : SaddleBlocks) := (burntScale*(b.H/(b.gp-b.gn))*(b.m+b.rn))/(b.gp-b.rn)

def fastAmplitude (b : SaddleBlocks) (x : ProfilePoint) : ℝ :=
  x 0+fastPlus b*x 2+fastMinus b*x 3

theorem fast_coefficients {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    |fastPlus b| ≤ 1/(3*10^6) ∧ |fastMinus b| ≤ 1/(3*10^6) ∧ |stableGasSlope b| ≤ 4/10^7 := by
  obtain ⟨g,_,n,r,_⟩ := base_mode_separation hm
  have bd := burnt_block_bounds baseIn hm
  have a : |b.H/(b.gp-b.gn)| ≤ 1/3 := by
    rw [abs_div,abs_of_pos (by linarith only [g,n] : 0 < b.gp-b.gn),div_le_iff₀ (by linarith only [g,n])]
    linarith only [bd.hBound,g,n]
  have u : |b.m+b.rp| ≤ 6 := by rw [abs_of_pos (add_pos b.m_pos b.rp_pos)]; linarith only [bd.mBounds.2,r]
  have v : |b.m+b.rn| ≤ 6 := by rw [show b.m+b.rn= -b.rp by linarith only [b.chem_sum],abs_neg,abs_of_pos b.rp_pos]; linarith
  have gain (t : ℝ) (ht : |t| ≤ 6) : |burntScale*(b.H/(b.gp-b.gn))*t| ≤ 2/10^6 := by
    rw [abs_mul,abs_mul,abs_of_pos burntScale_pos]
    exact (mul_le_mul (mul_le_mul_of_nonneg_left a burntScale_pos.le) ht (abs_nonneg _) (by norm_num [burntScale])).trans (by norm_num [burntScale])
  have sep : 0 < b.gp-b.rp := by linarith only [g,r]
  have mn : 0 < b.gp-b.rn := by linarith only [g,b.rn_neg]
  have sn : 0 < b.rp-b.gn := by linarith only [b.rp_pos,n]
  have fg : |fuelGasGain b| ≤ 2/10^6 := gain _ u
  refine ⟨?_,?_,?_⟩
  · rw [fastPlus,abs_div,abs_of_pos sep,div_le_iff₀ sep]; linarith only [fg,g,r]
  · rw [fastMinus,abs_div,abs_of_pos mn,div_le_iff₀ mn]; linarith only [gain _ v,g,b.rn_neg]
  · rw [stableGasSlope,abs_div,abs_neg,abs_of_pos sn,div_le_iff₀ sn]; linarith only [fg,n,b.rp_pos]

/-- A left eigenfunctional on the full linearized modal system, including both fuel modes. -/
theorem fast_amplitude_linear {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) (x : ProfilePoint) :
    fastAmplitude b (modalPart b.speeds x+tailCoupling b x)=b.gp*fastAmplitude b x := by
  obtain ⟨g,_,_,r,_⟩ := base_mode_separation hm
  change b.gp*x 0+burntScale*(b.H/(b.gp-b.gn)*((b.m+b.rp)*x 2+(b.m+b.rn)*x 3))+
    fastPlus b*(b.rp*x 2+burntScale*0)+fastMinus b*(b.rn*x 3+burntScale*0)=_
  have h₁ : b.gp-b.rp ≠ 0 := by linarith only [g,r]
  have h₂ : b.gp-b.rn ≠ 0 := by linarith only [g,b.rn_neg]
  simp only [fastAmplitude,fastPlus,fastMinus,fuelGasGain]
  field_simp [h₁,h₂,(sub_pos.mpr (b.gn_neg.trans b.gp_pos)).ne']
  ring

def fastInput (b : SaddleBlocks) (p : CutoffPoint) := p 0+fastPlus b*p 1

theorem fast_input_size {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) : |fastInput b p| ≤ 5/10^33 ∧ |p 1| ≤ 8/10^27 := by
  have ps := (norm_le_pi_norm p 1).trans (mem_ball_zero_iff.mp (block_subset hp)).le
  change |p 1| ≤ 8/10^27 at ps
  have h := mem_closedBall.mp hp
  rw [dist_eq_norm] at h
  have h0 := (norm_le_pi_norm (p-blockCenter) 0).trans h
  change |p 0-225503/10^39| ≤ 1/10^33 at h0
  have h1 : |p 0| ≤ 2/10^33 := abs_le.mpr (by constructor <;> linarith only [(abs_le.mp h0).1,(abs_le.mp h0).2])
  refine ⟨(abs_add_le _ _).trans ((add_le_add h1 ?_).trans (by norm_num : (2/10^33:ℝ)+(1/(3*10^6))*(8/10^27) ≤ 5/10^33)),ps⟩
  rw [abs_mul]; exact mul_le_mul (fast_coefficients hm).1 ps (abs_nonneg _) (by norm_num)

theorem fast_cutoff_error {b : SaddleBlocks} {X : ℝ → CutoffPoint → ProfilePoint}
    (g : ExactTailCoordinates leftParam b X) {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth)
    (cut : ‖X 0 p-linearTail b 0 p‖ ≤ 13/10^36) :
    |fastAmplitude b (X 0 p)-fastInput b p| ≤ 5/10^42 := by
  have small := mem_ball_zero_iff.mp (block_subset hp)
  have coords := (g.2 p (by unfold blockSize at small; unfold burntRadius; linarith only [small])).2
  have endc := (norm_le_pi_norm (X 0 p-linearTail b 0 p) 3).trans cut
  rw [linearTail_initial] at endc
  change |X 0 p 3-0| ≤ _ at endc
  rw [sub_zero] at endc
  rw [fastAmplitude,fastInput,coords.1,coords.2,add_sub_cancel_left,abs_mul]
  exact (mul_le_mul (fast_coefficients g.1).2.1 endc (abs_nonneg _) (by norm_num)).trans (by norm_num)

/-- An explicit fast eigenvector and the slow fuel eigenvector in physical coordinates. -/
def gasVector (b : SaddleBlocks) : ProfilePoint := b.chart burntScale_pos.ne' ![1,0,0,0]
def fuelVector (b : SaddleBlocks) : ProfilePoint := b.chart burntScale_pos.ne' ![-fastPlus b,stableGasSlope b,1,0]

private theorem reference_eigenvectors {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    baseMatrix (gasVector b)=b.gp • gasVector b ∧ baseMatrix (fuelVector b)=b.rp • fuelVector b := by
  obtain ⟨g,_,_,r,_⟩ := base_mode_separation hm
  have h₁ : b.gp-b.rp ≠ 0 := by linarith only [g,r]
  have h₂ := (sub_pos.mpr (b.gn_neg.trans b.rp_pos)).ne'
  have mat (x : ProfilePoint) : baseMatrix (b.chart burntScale_pos.ne' x)=
      b.chart burntScale_pos.ne' (fun i => b.speeds i*x i+burntScale*b.mixing x i) := by
    change fderiv ℝ (profileField leftParam) burntPoint _=_
    rw [burntJacobian_derivative,←hm,b.conjugacy]
  have mix (v : ProfilePoint) : b.mixing v =
      ![b.H/(b.gp-b.gn)*((b.m+b.rp)*v 2+(b.m+b.rn)*v 3),
        -(b.H/(b.gp-b.gn)*((b.m+b.rp)*v 2+(b.m+b.rn)*v 3)),0,0] := rfl
  constructor
  · unfold gasVector; rw [mat,←map_smul]
    congr 1
    funext i
    fin_cases i <;> simp [SaddleBlocks.speeds,mix]
  · unfold fuelVector; rw [mat,←map_smul]
    congr 1
    funext i
    fin_cases i <;> simp [SaddleBlocks.speeds,mix,fastPlus,stableGasSlope,fuelGasGain]
    all_goals (field_simp [h₁,h₂,(sub_pos.mpr (b.gn_neg.trans b.gp_pos)).ne']; ring)

def modalPredictor (b : SaddleBlocks) (p : CutoffPoint) (s : ℝ) : ProfilePoint :=
  (Real.exp (b.gp*s)*fastInput b p) • gasVector b + (Real.exp (b.rp*s)*p 1) • fuelVector b

theorem modal_predictor_ode {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) (p : CutoffPoint) (s : ℝ) :
    HasDerivAt (modalPredictor b p) (baseMatrix (modalPredictor b p s)) s := by
  have d := (((((hasDerivAt_id s).const_mul b.gp).exp).mul_const (fastInput b p)).smul_const (gasVector b)).add
    (((((hasDerivAt_id s).const_mul b.rp).exp).mul_const (p 1)).smul_const (fuelVector b))
  convert d using 1
  simp only [modalPredictor,map_add,map_smul,smul_smul,(reference_eigenvectors hm).1,(reference_eigenvectors hm).2,id_eq,mul_one]
  module

theorem modal_predictor_initial (b : SaddleBlocks) (p : CutoffPoint) :
    modalPredictor b p 0 = b.chart burntScale_pos.ne' (linearTail b 0 p) := by
  simp only [modalPredictor,mul_zero,Real.exp_zero,one_mul,gasVector,fuelVector,←map_smul,←map_add]
  congr 1
  rw [linearTail_initial]
  funext i
  fin_cases i <;> simp [fastInput] <;> ring

private theorem mode_vectors_bound {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    ‖gasVector b‖ ≤ 4 ∧ ‖fuelVector b‖ ≤ 3/10^5 := by
  obtain ⟨gp,gu,_,rp,_⟩ := base_mode_separation hm
  have bd := burnt_block_bounds baseIn hm
  obtain ⟨fc,_,sc⟩ := fast_coefficients hm
  have a : |b.gp-b.A| ≤ 4 := abs_le.mpr (by constructor <;> linarith only [gp,gu,bd.aBounds.1,bd.aBounds.2])
  have an : |b.gn-b.A| ≤ 41 := abs_le.mpr (by constructor <;> linarith only [bd.gasMinus.1,bd.gasMinus.2,bd.aBounds.1,bd.aBounds.2])
  constructor
  · apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 4)).mpr
    intro i
    fin_cases i <;> simp [gasVector,SaddleBlocks.chart,SaddleBlocks.fromModes,bd.bEq,Real.norm_eq_abs,a]
  · apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 3/10^5)).mpr
    intro i
    fin_cases i
    · change |b.B*(-fastPlus b+stableGasSlope b)| ≤ _
      rw [bd.bEq,abs_mul]; norm_num
      have h := abs_add_le (-fastPlus b) (stableGasSlope b)
      rw [abs_neg] at h
      linarith only [h,fc,sc]
    · change |(b.gp-b.A)*(-fastPlus b)+(b.gn-b.A)*stableGasSlope b| ≤ _
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul,abs_mul,abs_neg]
      exact (add_le_add (mul_le_mul a fc (abs_nonneg _) (by norm_num))
        (mul_le_mul an sc (abs_nonneg _) (by norm_num))).trans (by norm_num)
    · change |burntScale*b.m*(1+0)| ≤ _
      rw [add_zero,mul_one,abs_mul,abs_of_pos burntScale_pos,abs_of_pos b.m_pos]
      unfold burntScale; linarith only [bd.mBounds.2]
    · change |burntScale*(b.rp*1+b.rn*0)| ≤ _
      rw [mul_zero,add_zero,mul_one,abs_mul,abs_of_pos burntScale_pos,abs_of_pos b.rp_pos]
      unfold burntScale; linarith only [rp]

theorem base_fuel_vector_bound {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) :
    ‖fuelVector b‖ ≤ 3/10^5 := (mode_vectors_bound hm).2

theorem modal_predictor_bound {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) {s : ℝ} (hs : s ∈ unitSegment) :
    ‖modalPredictor b p s‖ ≤ 2/10^27 := by
  obtain ⟨_,gu,_,ru,_⟩ := base_mode_separation hm
  have eg : Real.exp (b.gp*s) ≤ 75000 := (Real.exp_le_exp.mpr ((mul_le_of_le_one_right b.gp_pos.le hs.2).trans gu)).trans
    (expCheck_sound (I := NonemptyInterval.pure (56/5)) (J := ⟨(0,75000),by decide⟩)
      (m := 16) (n := 10) (by decide +kernel) (x := (56/5:ℝ)) ⟨by norm_num,by norm_num⟩).2
  have er : Real.exp (b.rp*s) ≤ 55 := (Real.exp_le_exp.mpr ((mul_le_of_le_one_right b.rp_pos.le hs.2).trans ru)).trans
    (expCheck_sound (I := NonemptyInterval.pure 4) (J := ⟨(0,55),by decide⟩)
      (m := 8) (n := 8) (by decide +kernel) (x := (4:ℝ)) ⟨by norm_num,by norm_num⟩).2
  have ins := fast_input_size hm hp
  have vs := mode_vectors_bound hm
  unfold modalPredictor
  refine (norm_add_le _ _).trans ?_
  rw [norm_smul,norm_smul,Real.norm_eq_abs,Real.norm_eq_abs,abs_mul,abs_mul,abs_of_pos (Real.exp_pos _),abs_of_pos (Real.exp_pos _)]
  exact (add_le_add (mul_le_mul (mul_le_mul eg ins.1 (abs_nonneg _) (by norm_num)) vs.1 (norm_nonneg _) (by norm_num))
    (mul_le_mul (mul_le_mul er ins.2 (abs_nonneg _) (by norm_num)) vs.2 (norm_nonneg _) (by norm_num))).trans (by norm_num)

/-- Physical left eigenfunctional, normalized to give one on the fast gas eigenvector. -/
def fastPhysical (b : SaddleBlocks) : ProfilePoint →L[ℝ] ℝ :=
  let π (i : Fin 4) := ContinuousLinearMap.proj (R := ℝ) (φ := fun _ : Fin 4 => ℝ) i
  (π 0+fastPlus b • π 2+fastMinus b • π 3).comp (b.chart burntScale_pos.ne').symm.toContinuousLinearMap

theorem fast_chart (b : SaddleBlocks) (v : ProfilePoint) :
    fastPhysical b (b.chart burntScale_pos.ne' v)=fastAmplitude b v := by
  simp [fastPhysical,fastAmplitude]

theorem fast_physical_linear {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) (x : ProfilePoint) :
    fastPhysical b (baseMatrix x)=b.gp*fastPhysical b x := by
  obtain ⟨v,rfl⟩ := (b.chart burntScale_pos.ne').surjective x
  change fastPhysical b (fderiv ℝ (profileField leftParam) burntPoint _)=_
  rw [burntJacobian_derivative,←hm,b.conjugacy,fast_chart,fast_chart]
  exact fast_amplitude_linear hm v

theorem fast_physical_bound {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) (x : ProfilePoint) :
    |fastPhysical b x| ≤ 35*‖x‖ := by
  have bd := burnt_block_bounds baseIn hm
  obtain ⟨gp,_,gn,_,_⟩ := base_mode_separation hm
  let e := (b.chart burntScale_pos.ne').symm.toContinuousLinearMap
  have size (i : Fin 4) : |e x i| ≤ 50000000*‖x‖ :=
    (norm_le_pi_norm (e x) i).trans ((e.le_opNorm _).trans
      (mul_le_mul_of_nonneg_right (burnt_chart_constants bd).2.2.2 (norm_nonneg _)))
  have a : |b.gn-b.A| ≤ 41 := abs_le.mpr (by constructor <;> linarith only
    [bd.gasMinus.1,bd.gasMinus.2,bd.aBounds.1,bd.aBounds.2])
  have first : |e x 0| ≤ ‖x‖ := by
    change |(b.B*x 1-(b.gn-b.A)*x 0)/(b.B*(b.gp-b.gn))| ≤ _
    rw [abs_div,abs_mul,bd.bEq,abs_of_pos (by linarith only [gp,gn] : 0 < b.gp-b.gn),
      div_le_iff₀ (by rw [abs_neg,abs_of_pos (by norm_num : (0:ℝ)<4)]; linarith only [gp,gn])]
    have l := abs_add_le (-4*x 1) (-((b.gn-b.A)*x 0))
    rw [←sub_eq_add_neg] at l
    simp only [abs_neg,abs_mul] at l
    have b0 := mul_le_mul a (norm_le_pi_norm x 0) (abs_nonneg _) (by norm_num)
    have b1 := norm_le_pi_norm x 1
    have sep := mul_le_mul_of_nonneg_left (show 45 ≤ 4*(b.gp-b.gn) by linarith only [gp,gn]) (norm_nonneg x)
    norm_num at l ⊢
    change |b.gn-b.A| * |x 0| ≤ 41*‖x‖ at b0
    change |x 1| ≤ ‖x‖ at b1
    linarith only [l,b0,b1,sep]
  have c := fast_coefficients hm
  change |e x 0+fastPlus b*e x 2+fastMinus b*e x 3| ≤ _
  have second := mul_le_mul c.1 (size 2) (abs_nonneg _) (by norm_num)
  have third := mul_le_mul c.2.1 (size 3) (abs_nonneg _) (by norm_num)
  have h := (abs_add_le (e x 0+fastPlus b*e x 2) (fastMinus b*e x 3)).trans
    (add_le_add_right (abs_add_le _ _) _)
  rw [abs_mul,abs_mul] at h
  linarith only [h,first,second,third,norm_nonneg x]

theorem base_fast_gain {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) : Real.exp b.gp ≤ 75000 :=
  (Real.exp_le_exp.mpr (base_mode_separation hm).2.1).trans
    (expCheck_sound (I := NonemptyInterval.pure (56/5)) (J := ⟨(0,75000),by decide⟩)
      (m := 16) (n := 10) (by decide +kernel) (x := (56/5:ℝ)) ⟨by norm_num,by norm_num⟩).2

end HopfSpec
