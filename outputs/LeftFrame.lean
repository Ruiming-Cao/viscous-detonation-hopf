import LeftStableRows

noncomputable section
open Set Metric Filter
open scoped Topology
namespace HopfSpec.LeftFrame

abbrev radius : ℝ := 2/10^23
abbrev U := ball (0 : CutoffPoint) radius
def trace (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint) (p : CutoffPoint) :=
  b.chart burntScale_pos.ne' (X 0 p)
def reference (b : SaddleBlocks) :=
  (b.chart burntScale_pos.ne').toContinuousLinearMap.comp (linearTail b 0)
def free (b : SaddleBlocks) : ProfilePoint →L[ℝ] CutoffPoint :=
  (ContinuousLinearMap.pi ![ContinuousLinearMap.proj 0,ContinuousLinearMap.proj 2]).comp
    (b.chart burntScale_pos.ne').symm.toContinuousLinearMap
def scaled (h : CutoffPoint) : CutoffPoint := ![h 0,10^6*h 1]

/-- Free gas and fuel projections in physical units. -/
theorem free_bounds {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) (v : ProfilePoint) :
    |free b v 0|≤‖v‖ ∧ burntScale*|free b v 1|≤2*‖v‖ := by
  have H := burnt_block_bounds base_mem hm
  have sep := base_mode_separation hm
  have d : 0<b.gp-b.gn := sub_pos.mpr (b.gn_neg.trans b.gp_pos)
  have N := norm_nonneg v
  constructor
  · change |(b.B*v 1-(b.gn-b.A)*v 0)/(b.B*(b.gp-b.gn))|≤_
    rw [abs_div,abs_mul,H.bEq,abs_of_pos d,div_le_iff₀ (by positivity)]
    have c : |b.gn-b.A|≤41 := abs_le.mpr ⟨by linarith only [H.gasMinus.1,H.aBounds.2],
      by linarith only [H.gasMinus.2,H.aBounds.1]⟩
    have b₁ : |(-4:ℝ)*v 1| ≤ 4*‖v‖ := by rw [abs_mul]; norm_num; exact norm_le_pi_norm v 1
    have g := (abs_mul (b.gn-b.A) (v 0)).le.trans (mul_le_mul c (norm_le_pi_norm v 0) (abs_nonneg _) (by norm_num))
    have den := mul_le_mul_of_nonneg_left (show 45≤ |(-4:ℝ)| * (b.gp-b.gn) by
      norm_num; linarith only [sep.1,sep.2.2.1]) N
    linarith only [abs_sub ((-4)*v 1) ((b.gn-b.A)*v 0),b₁,g,den]
  · change burntScale*|(b.m*v 3-b.rn*v 2)/(burntScale*b.m*(b.rp-b.rn))|≤_
    have dr := sub_pos.mpr (b.rn_neg.trans b.rp_pos)
    have positive := mul_pos (mul_pos burntScale_pos b.m_pos) dr
    rw [abs_div,abs_of_pos positive,←mul_div_assoc,div_le_iff₀ positive]
    have m := (abs_mul b.m (v 3)).le.trans (mul_le_mul_of_nonneg_left (norm_le_pi_norm v 3) (abs_nonneg b.m))
    have n := (abs_mul b.rn (v 2)).le.trans (mul_le_mul_of_nonneg_left (norm_le_pi_norm v 2) (abs_nonneg b.rn))
    rw [abs_of_pos b.m_pos] at m; rw [abs_of_neg b.rn_neg] at n
    have a : b.m≤b.m*(b.rp-b.rn) := by
      nlinarith only [mul_nonneg b.m_pos.le (show 0≤b.rp-b.rn-1 by linarith only [H.fuelMinus.2,b.rp_pos])]
    have c : -b.rn≤b.m*(b.rp-b.rn) := by
      nlinarith only [mul_nonneg (sub_nonneg.mpr H.mBounds.1) dr.le,b.rp_pos]
    have num : |b.m*v 3-b.rn*v 2|≤2*‖v‖*(b.m*(b.rp-b.rn)) := by
      nlinarith only [abs_sub (b.m*v 3) (b.rn*v 2),m,n,mul_le_mul_of_nonneg_right a N,mul_le_mul_of_nonneg_right c N]
    nlinarith only [mul_le_mul_of_nonneg_left num burntScale_pos.le]

private theorem size_scaled (h : CutoffPoint) : ‖scaled h‖≤10^6*‖h‖ := by
  apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro i; fin_cases i
  · change ‖h 0‖≤_; linarith only [norm_le_pi_norm h 0,norm_nonneg h]
  · change ‖(10:ℝ)^6*h 1‖≤_; rw [norm_mul]; norm_num; exact norm_le_pi_norm h 1

private theorem defect {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {v : ProfilePoint} {h : CutoffPoint} (h₀ : v 0=h 0) (h₂ : v 2=h 1)
    {K : ℝ} (hK : 0≤K) (g : |gas b v|≤10^12*K) (f : |fuel v|≤10^10*K) :
    ‖b.chart burntScale_pos.ne' (v-linearTail b 0 h)‖≤5*10^13*K := by
  have H := burnt_block_bounds base_mem hm
  have gasId : v 1-stableGasSlope b*h 1=gas b v := by change _=v 1-stableGasSlope b*v 2; rw [h₂]
  have split : b.chart burntScale_pos.ne' (v-linearTail b 0 h) =
      ![b.B*gas b v,(b.gn-b.A)*gas b v,b.m*fuel v,b.rn*fuel v] := by
    rw [linearTail_initial]; funext i; fin_cases i
    · change b.B*((v 0-h 0)+(v 1-stableGasSlope b*h 1))=_; rw [h₀,sub_self,zero_add,gasId]; rfl
    · change (b.gp-b.A)*(v 0-h 0)+(b.gn-b.A)*(v 1-stableGasSlope b*h 1)=_
      rw [h₀,sub_self,mul_zero,zero_add,gasId]; rfl
    · change burntScale*b.m*((v 2-h 1)+(v 3-0))=b.m*(burntScale*v 3); rw [h₂]; ring
    · change burntScale*(b.rp*(v 2-h 1)+b.rn*(v 3-0))=b.rn*(burntScale*v 3); rw [h₂]; ring
  have coeff : |b.gn-b.A|≤41 := abs_le.mpr ⟨by linarith only [H.gasMinus.1,H.aBounds.2],
    by linarith only [H.gasMinus.2,H.aBounds.1]⟩
  have ge (a : ℝ) (ha : |a|≤41) : |a*gas b v|≤5*10^13*K := by
    rw [abs_mul]; exact (mul_le_mul ha g (abs_nonneg _) (by norm_num)).trans (by linarith only [hK])
  have fe (a : ℝ) (ha : |a|≤25) : |a*fuel v|≤5*10^13*K := by
    rw [abs_mul]; exact (mul_le_mul ha f (abs_nonneg _) (by norm_num)).trans (by linarith only [hK])
  rw [split]; apply (pi_norm_le_iff_of_nonneg (by positivity)).2
  intro i; fin_cases i
  · exact ge _ (by rw [H.bEq]; norm_num)
  · exact ge _ coeff
  · exact fe _ (by rw [abs_of_pos b.m_pos]; linarith only [H.mBounds.2])
  · exact fe _ (by rw [abs_of_neg b.rn_neg]; linarith only [H.fuelMinus.1])

def Frame (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint) : Prop :=
  ExactTailCoordinates leftParam b X ∧ trace b X 0=0 ∧ ∀ p∈U,
    HasFDerivAt (trace b X) (fderiv ℝ (trace b X) p) p ∧ free b (trace b X p)=p ∧
    ‖trace b X p-reference b p‖≤(5*10^13*radius)*‖p‖ ∧
    ∀ h, free b (fderiv ℝ (trace b X) p (scaled h))=scaled h ∧
      ‖h‖≤2*‖fderiv ℝ (trace b X) p (scaled h)‖ ∧
      ‖fderiv ℝ (trace b X) p (scaled h)-reference b (scaled h)‖≤1/1000*‖h‖

theorem exact_frame : ∃ b X, Frame b X := by
  obtain ⟨b,X,M,hm,graph,zero,inc⟩ := burnt_path_increments base_mem
  let e := b.chart burntScale_pos.ne'
  let E (p : CutoffPoint) := trace b X p-reference b p
  have sub : U⊆ball (0:CutoffPoint) (burntRadius/4) := ball_subset_ball (by norm_num [radius,burntRadius])
  have fits {p : CutoffPoint} (hp : p∈U) : 2*‖p‖≤burntRadius := by
    have h : ‖p‖<2/10^23 := mem_ball_zero_iff.mp hp
    unfold burntRadius; linarith only [h]
  have zU : (0:CutoffPoint)∈U := mem_ball_self (by norm_num [radius])
  have size p (hp : p∈U) t (ht : 0≤t) : ‖X t p‖≤2*radius := by
    have l := (inc t ht).1.dist_le_mul p (sub hp) 0 (sub zU)
    rw [zero t ht,dist_zero_right,dist_zero_right] at l
    exact l.trans (mul_le_mul_of_nonneg_left (mem_ball_zero_iff.mp hp).le (by norm_num))
  have eqn p (hp : p∈U) (t : ℝ) (ht : 0≤t) :
      HasDerivWithinAt (fun s => X s p) (-(modalPart b.speeds (X t p)+
        chartResidual leftParam e b.speeds (X t p))) (Ici 0) t := by
    obtain ⟨w,hw,eq⟩ := (graph p (fits hp)).1
    have d := reversed_modal_eqn (b:=b) hw ht
    dsimp only at d; simp only [eq] at d; exact d
  have pair {p q : CutoffPoint} (hp : p∈U) (hq : q∈U) :
      ‖E p-E q‖≤(5*10^13*radius)*‖p-q‖ := by
    have dc t (ht : 0≤t) : ‖X t p-X t q‖≤2*‖p-q‖ := by
      simpa [dist_eq_norm] using (inc t ht).1.dist_le_mul p (sub hp) q (sub hq)
    have bd := stable_chord hm (by norm_num : 0≤radius) (by norm_num [radius,burntRadius])
      (norm_nonneg (p-q)) (eqn p hp) (eqn q hq) (size p hp) (size q hq) dc
    have pp := (graph p (fits hp)).2; have qq := (graph q (fits hq)).2
    have c := defect hm (v:=X 0 p-X 0 q) (h:=p-q)
      (show X 0 p 0-X 0 q 0=p 0-q 0 by rw [pp.1,qq.1])
      (show X 0 p 2-X 0 q 2=p 1-q 1 by rw [pp.2,qq.2])
      (mul_nonneg (by norm_num : 0≤radius) (norm_nonneg (p-q)))
      (by simpa only [mul_assoc] using bd.1) (by simpa only [mul_assoc] using bd.2)
    have algebra : E p-E q=e ((X 0 p-X 0 q)-linearTail b 0 (p-q)) := by
      simp only [E,trace,reference,ContinuousLinearMap.comp_apply,e, map_sub,ContinuousLinearEquiv.coe_coe]; abel
    rw [algebra]; simpa only [mul_assoc] using c
  have F p (hp : p∈U) : free b (trace b X p)=p := by
    have m := (graph p (fits hp)).2
    have a : (b.chart burntScale_pos.ne').symm (trace b X p)=X 0 p := (b.chart burntScale_pos.ne').symm_apply_apply _
    funext i; fin_cases i
    · change (b.chart burntScale_pos.ne').symm (trace b X p) 0=p 0; rw [a,m.1]
    · change (b.chart burntScale_pos.ne').symm (trace b X p) 2=p 1; rw [a,m.2]
  have tzero : trace b X 0=0 := by simp [trace,zero 0 le_rfl]
  refine ⟨b,X,⟨hm,graph⟩,tzero,?_⟩
  intro p hp
  have reg := (trace_regularity_of_increments isOpen_ball (inc 0 le_rfl).1 (inc 0 le_rfl).2.2).1 p (sub hp)
  have dt := e.toContinuousLinearMap.hasFDerivAt.comp p reg.1
  change HasFDerivAt (trace b X) _ p at dt
  have eqE : E 0=0 := by simp [E,tzero]
  have val := pair hp zU
  rw [eqE,sub_zero,sub_zero] at val
  have de := dt.sub (reference b).hasFDerivAt
  have lip : LipschitzOnWith (Real.toNNReal (5*10^13*radius)) E U := by
    apply LipschitzOnWith.of_dist_le_mul; intro x hx y hy
    rw [Real.coe_toNNReal _ (by norm_num [radius]),dist_eq_norm,dist_eq_norm]; exact pair hx hy
  have jac := norm_fderiv_le_of_lipschitzOn ℝ (isOpen_ball.mem_nhds hp) lip
  change HasFDerivAt E _ p at de
  rw [de.fderiv,←dt.fderiv,Real.coe_toNNReal _ (by norm_num [radius])] at jac
  have ident := (free b).hasFDerivAt.comp p dt
  have did := (ident.congr_of_eventuallyEq (show id =ᶠ[𝓝 p] (free b) ∘ trace b X from
    by filter_upwards [isOpen_ball.mem_nhds hp] with q hq; exact (F q hq).symm)).unique (hasFDerivAt_id p)
  refine ⟨by rwa [dt.fderiv],F p hp,val,fun h => ?_⟩
  let w := fderiv ℝ (trace b X) p (scaled h)
  have recover : free b w=scaled h := by
    rw [show w=_ from congrArg (fun L : CutoffPoint →L[ℝ] ProfilePoint => L (scaled h)) dt.fderiv]
    exact DFunLike.congr_fun did (scaled h)
  have bb := free_bounds hm w; rw [recover] at bb
  refine ⟨recover,?_,?_⟩
  · apply (pi_norm_le_iff_of_nonneg (by positivity)).2; intro i; fin_cases i
    · exact bb.1.trans (by linarith only [norm_nonneg w])
    · have s : burntScale*|(10:ℝ)^6*h 1|≤2*‖w‖ := bb.2
      change |h 1|≤2*‖w‖
      rw [abs_mul,abs_of_pos (by norm_num : (0:ℝ)<10^6)] at s; unfold burntScale at s; linarith only [s]
  · exact (((fderiv ℝ (trace b X) p-reference b).le_opNorm (scaled h)).trans
      (mul_le_mul jac (size_scaled h) (norm_nonneg _) (by norm_num [radius]))).trans (by unfold radius; ring_nf; exact le_rfl)

#print axioms free_bounds
#print axioms exact_frame
end HopfSpec.LeftFrame
