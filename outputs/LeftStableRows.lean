import HopfSpec.SectionArchive

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame

theorem base_mem : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩

private def coord (i : Fin 4) : ProfilePoint →L[ℝ] ℝ := ContinuousLinearMap.proj i
def gas (b : SaddleBlocks) : ProfilePoint →L[ℝ] ℝ := coord 1 - stableGasSlope b • coord 2
def fuel : ProfilePoint →L[ℝ] ℝ := burntScale • coord 3
private def link (b : SaddleBlocks) := -(b.H/(b.gp-b.gn))*(b.m+b.rn)
private def A (b : SaddleBlocks) (x : ProfilePoint) := modalPart b.speeds x+tailCoupling b x

private theorem stable_rows (b : SaddleBlocks) (x : ProfilePoint) :
    fuel (A b x)=b.rn*fuel x ∧ gas b (A b x)=b.gn*gas b x+link b*fuel x := by
  constructor
  · change burntScale*(b.rn*x 3+burntScale*0)=_; change _=b.rn*(burntScale*x 3); ring
  · change b.gn*x 1+burntScale*(-(b.H/(b.gp-b.gn)*((b.m+b.rp)*x 2+(b.m+b.rn)*x 3)))-
      stableGasSlope b*(b.rp*x 2+burntScale*0)=b.gn*(x 1-stableGasSlope b*x 2)+link b*(burntScale*x 3)
    unfold stableGasSlope fuelGasGain link
    field_simp [(sub_pos.mpr (b.gn_neg.trans b.gp_pos)).ne',(sub_pos.mpr (b.gn_neg.trans b.rp_pos)).ne']
    ring

private theorem inverse_gas {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) (v : ProfilePoint) :
    ∀ i : Fin 2, |(b.chart burntScale_pos.ne').symm v i.castSucc| ≤ 50*‖v‖ := by
  have h := burnt_block_bounds base_mem hm
  have nd : 1≤|b.B*(b.gp-b.gn)| := by
    rw [abs_mul,h.bEq,abs_of_pos (sub_pos.mpr (b.gn_neg.trans b.gp_pos))]
    norm_num; linarith only [h.gasPlus.1,h.gasMinus.2]
  have coeff (a : ℝ) (ha : |a|≤41) : |a*v 0|≤41*‖v‖ :=
    (abs_mul ..).le.trans (mul_le_mul ha (norm_le_pi_norm v 0) (abs_nonneg _) (by norm_num))
  have B : |b.B*v 1|≤4*‖v‖ := by rw [abs_mul,h.bEq]; norm_num; exact norm_le_pi_norm v 1
  have gn := coeff (b.gn-b.A) (abs_le.mpr ⟨by linarith only [h.gasMinus.1,h.aBounds.2],
    by linarith only [h.gasMinus.2,h.aBounds.1]⟩)
  have gp := coeff (b.gp-b.A) (abs_le.mpr ⟨by linarith only [h.gasPlus.1,h.aBounds.2],
    by linarith only [h.gasPlus.2,h.aBounds.1]⟩)
  have scale := mul_le_mul_of_nonneg_left nd (show 0≤50*‖v‖ by positivity)
  intro i; fin_cases i
  · change |(b.B*v 1-(b.gn-b.A)*v 0)/(b.B*(b.gp-b.gn))|≤_
    rw [abs_div,div_le_iff₀ (by linarith only [nd])]
    linarith only [abs_sub (b.B*v 1) ((b.gn-b.A)*v 0),gn,B,scale,norm_nonneg v]
  · change |((b.gp-b.A)*v 0-b.B*v 1)/(b.B*(b.gp-b.gn))|≤_
    rw [abs_div,div_le_iff₀ (by linarith only [nd])]
    linarith only [abs_sub ((b.gp-b.A)*v 0) (b.B*v 1),gp,B,scale,norm_nonneg v]

private theorem forms {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam) (x : ProfilePoint) :
    |gas b ((b.chart burntScale_pos.ne').symm x)|≤100*‖x‖ ∧
    |fuel ((b.chart burntScale_pos.ne').symm x)|≤50*‖x‖ := by
  let v := (b.chart burntScale_pos.ne').symm x
  have big : ‖v‖≤50000000*‖x‖ :=
    ((b.chart burntScale_pos.ne').symm.toContinuousLinearMap.le_opNorm x).trans
      (mul_le_mul_of_nonneg_right (burnt_chart_constants (burnt_block_bounds base_mem hm)).2.2.2 (norm_nonneg _))
  have s := (fast_coefficients hm).2.2
  have prod := mul_le_mul s ((norm_le_pi_norm v 2).trans big) (abs_nonneg _) (by norm_num)
  rw [Real.norm_eq_abs,← abs_mul] at prod
  constructor
  · change |v 1-stableGasSlope b*v 2|≤_
    have g : |v 1|≤50*‖x‖ := inverse_gas hm x 1
    linarith only [abs_sub (v 1) (stableGasSlope b*v 2),g,prod,norm_nonneg x]
  · change |burntScale*v 3|≤_; rw [abs_mul,abs_of_pos burntScale_pos]
    have h : |v 3|≤50000000*‖x‖ := (norm_le_pi_norm v 3).trans big
    unfold burntScale; linarith only [h]

/-- Reverse half-line scalar estimate, from the bounded-solution Perron formula. -/
private theorem stable_scalar {l B m : ℝ} {x f : ℝ → ℝ} (hl : l≤ -1)
    (cf : ContinuousOn f (Ici 0))
    (dx : ∀ t≥0, HasDerivWithinAt x (-(l*x t+f t)) (Ici 0) t)
    (bd : ∀ t≥0, |x t|≤B) (force : ∀ t≥0, |f t|≤m) : |x 0|≤m ∧ ∀ t≥0, |x t|≤m := by
  let g s := -(f (max s 0))
  have ct : Continuous (fun s : ℝ => max s 0) := continuous_id.max continuous_const
  have cg : Continuous g := (cf.comp_continuous ct (fun s => le_max_right s 0)).neg
  have gb s (_ : 0≤s) : |g s|≤m := (abs_neg _).le.trans (force _ (le_max_right _ _))
  have hn : -l≠0 := by linarith
  have hd s (hs : 0≤s) : HasDerivWithinAt x (-l*x s+g s) (Ici 0) s := by
    simpa [g,max_eq_left hs,neg_add,neg_mul,add_comm] using dx s hs
  suffices h : ∀ t≥0, |x t|≤m from ⟨h 0 le_rfl,h⟩
  intro t ht
  rw [perronScalar_unique (p:=0) hn cg gb hd bd (fun h => False.elim (by linarith only [hl,h])) t ht]
  refine (perronScalar_bound hn cg gb ht).trans ?_
  rw [abs_zero,zero_add,abs_of_pos (by linarith only [hl] : 0 < -l),div_le_iff₀ (by linarith only [hl])]
  have hm := (abs_nonneg _).trans (force 0 le_rfl)
  nlinarith only [mul_le_mul_of_nonneg_left hl hm]

theorem stable_chord {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {x y : ℝ → ProfilePoint} {r D : ℝ} (hr : 0≤r) (hs : r≤burntRadius) (hD : 0≤D)
    (dx : ∀ t≥0, HasDerivWithinAt x (-(modalPart b.speeds (x t)+
      chartResidual leftParam (b.chart burntScale_pos.ne') b.speeds (x t))) (Ici 0) t)
    (dy : ∀ t≥0, HasDerivWithinAt y (-(modalPart b.speeds (y t)+
      chartResidual leftParam (b.chart burntScale_pos.ne') b.speeds (y t))) (Ici 0) t)
    (bx : ∀ t≥0, ‖x t‖≤2*r) (by' : ∀ t≥0, ‖y t‖≤2*r) (diff : ∀ t≥0, ‖x t-y t‖≤2*D) :
    |gas b (x 0-y 0)|≤10^12*r*D ∧ |fuel (x 0-y 0)|≤10^10*r*D := by
  let e := b.chart burntScale_pos.ne'
  let R := burntRemainder leftParam
  let v t := x t-y t
  let f t := R (e (x t))-R (e (y t))
  have H := burnt_block_bounds base_mem hm
  have op (w : ProfilePoint) : ‖e w‖≤100*‖w‖ := (e.toContinuousLinearMap.le_opNorm w).trans
    (mul_le_mul_of_nonneg_right (burnt_chart_constants H).2.2.1 (norm_nonneg _))
  have lip := burnt_remainder_lipschitz base_mem (by positivity : 0≤200*r)
    (by unfold burntRadius at hs; linarith only [hs] : 200*r≤1/100)
  have mem {w : ProfilePoint} (h : ‖w‖≤2*r) : e w∈closedBall 0 (200*r) :=
    mem_closedBall_zero_iff.mpr (by linarith only [op w,h])
  have cx : ContinuousOn x (Ici 0) := fun t ht => (dx t ht).continuousWithinAt
  have cy : ContinuousOn y (Ici 0) := fun t ht => (dy t ht).continuousWithinAt
  have cf : ContinuousOn f (Ici 0) :=
    (lip.continuousOn.comp (e.continuous.comp_continuousOn cx) (fun t ht => mem (bx t ht))).sub
      (lip.continuousOn.comp (e.continuous.comp_continuousOn cy) (fun t ht => mem (by' t ht)))
  have err t (ht : 0≤t) : ‖f t‖≤2*10^8*r*D := by
    have h := lip.dist_le_mul _ (mem (bx t ht)) _ (mem (by' t ht))
    rw [Real.coe_toNNReal _ (by positivity),dist_eq_norm,dist_eq_norm,←map_sub] at h
    have rateB := (calibrated_rate_bounds base_mem).1
    rw [abs_of_nonneg (by linarith only [rateB])] at h
    have est := mul_le_mul (mul_le_mul_of_nonneg_right
      (show 200+24*rate leftParam≤3100 by linarith only [base_rate_upper]) (show 0≤200*r by positivity))
      ((op _).trans (mul_le_mul_of_nonneg_left (diff t ht) (by norm_num))) (norm_nonneg _) (by positivity)
    exact h.trans (est.trans (by nlinarith only [mul_nonneg hr hD]))
  have dv t (ht : 0≤t) : HasDerivWithinAt v (-(A b (v t)+e.symm (f t))) (Ici 0) t := by
    convert (dx t ht).sub (dy t ht) using 1
    rw [chart_residual_split hm,chart_residual_split hm]
    dsimp only [v,A,f,R,e,tailNonlinear]; rw [map_sub,map_sub]
    funext i; simp [modalPart,mul_sub]; ring
  let ff t := fuel (e.symm (f t))
  let fg t := link b*fuel (v t)+gas b (e.symm (f t))
  have cff : ContinuousOn ff (Ici 0) := fuel.continuous.comp_continuousOn (e.symm.continuous.comp_continuousOn cf)
  have cfg : ContinuousOn fg (Ici 0) := (continuousOn_const.mul
    (fuel.continuous.comp_continuousOn (cx.sub cy))).add
    ((gas b).continuous.comp_continuousOn (e.symm.continuous.comp_continuousOn cf))
  have hff t (ht : 0≤t) : |ff t|≤10^10*r*D := by
    linarith only [(forms hm (f t)).2,err t ht]
  have fuelB := stable_scalar H.fuelMinus.2 cff (x:=fun t => fuel (v t))
    (fun t ht => by simpa [ff,map_neg,map_add,(stable_rows b (v t)).1] using
      fuel.hasFDerivAt.comp_hasDerivWithinAt t (dv t ht))
    (fun t ht => (fuel.le_opNorm (v t)).trans (mul_le_mul_of_nonneg_left (diff t ht) (norm_nonneg _))) hff
  have hfg t (ht : 0≤t) : |fg t|≤10^12*r*D := by
    have linkB : |link b|≤ 90 := by
      unfold link; rw [abs_mul,abs_neg,abs_div,abs_of_pos (sub_pos.mpr (b.gn_neg.trans b.gp_pos))]
      have sep := base_mode_separation hm
      have q : |b.H|/(b.gp-b.gn)≤1 := (div_le_iff₀ (sub_pos.mpr (b.gn_neg.trans b.gp_pos))).mpr
        (by linarith only [H.hBound,sep.1,sep.2.2.1])
      rw [show b.m+b.rn= -b.rp by linarith only [b.chem_sum],abs_neg,abs_of_pos b.rp_pos]
      exact (mul_le_mul q sep.2.2.2.1 b.rp_pos.le (by norm_num)).trans (by norm_num)
    have k := mul_le_mul linkB (fuelB.2 t ht) (abs_nonneg _) (by norm_num)
    rw [←abs_mul] at k
    dsimp only [fg]
    linarith only [abs_add_le (link b*fuel (v t)) (gas b (e.symm (f t))),k,(forms hm (f t)).1,err t ht,mul_nonneg hr hD]
  exact ⟨(stable_scalar H.gasMinus.2 cfg (x:=fun t => gas b (v t))
    (fun t ht => by simpa [fg,map_neg,map_add,(stable_rows b (v t)).2,add_assoc] using
      (gas b).hasFDerivAt.comp_hasDerivWithinAt t (dv t ht))
    (fun t ht => ((gas b).le_opNorm (v t)).trans (mul_le_mul_of_nonneg_left (diff t ht) (norm_nonneg _))) hfg).1,fuelB.1⟩

#print axioms stable_chord
end HopfSpec.LeftFrame
