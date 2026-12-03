import QuadraticCoefficients
import TransitionNodes

noncomputable section
open Set Metric
namespace HopfSpec.QuadraticTerminal
open TransitionNodes

private def B := closedBall (center 319) (1/10)

private theorem archive {x : ProfilePoint} (hx : x∈B) :
    (2/100:ℝ) ≤ (burntPoint+x) 0 ∧ (burntPoint+x) 0 ≤ 23/100 ∧
    (37/100:ℝ) ≤ (burntPoint+x) 1 ∧ (burntPoint+x) 1 ≤ 58/100 ∧
    (78/100:ℝ) ≤ (burntPoint+x) 2 ∧ (burntPoint+x) 2 ≤ 1 ∧
    (0:ℝ) ≤ (burntPoint+x) 3 ∧ (burntPoint+x) 3 ≤ 21/100 := by
  have table : (-131/1000:ℚ)≤raw 319 0 ∧ raw 319 0≤ -130/1000 ∧
      (-491/1000:ℚ)≤raw 319 1 ∧ raw 319 1≤ -490/1000 ∧
      (888/1000:ℚ)≤raw 319 2 ∧ raw 319 2≤889/1000 ∧
      (109/1000:ℚ)≤raw 319 3 ∧ raw 319 3≤110/1000 := by decide +kernel
  rcases table with ⟨h₀,H₀,h₁,H₁,h₂,H₂,h₃,H₃⟩
  have castBound {a b:ℚ} (h:a≤b) : (a:ℝ)≤(b:ℝ) := Rat.cast_le.mpr h
  have a:=castBound h₀; have b:=castBound H₀; have c:=castBound h₁; have d:=castBound H₁
  have e:=castBound h₂; have f:=castBound H₂; have g:=castBound h₃; have h:=castBound H₃
  push_cast at a b c d e f g h
  have near i : -(1/10:ℝ) ≤ x i-(raw 319 i:ℝ) ∧ x i-(raw 319 i:ℝ)≤1/10 :=
    abs_le.mp ((norm_le_pi_norm (x-center 319) i).trans hx)
  change _≤zndVolume 0+x 0 ∧ zndVolume 0+x 0≤_ ∧ _≤zndTemperature 0+x 1 ∧
    zndTemperature 0+x 1≤_ ∧ _≤0+x 2 ∧ 0+x 2≤_ ∧ _≤0+x 3 ∧ 0+x 3≤_
  refine ⟨?_,?_,?_,?_,?_,?_,?_,?_⟩
  all_goals linarith only [a,b,c,d,e,f,g,h,(near 0).1,(near 0).2,(near 1).1,(near 1).2,
    (near 2).1,(near 2).2,(near 3).1,(near 3).2,burntTemperature_certified.1,
    burntTemperature_certified.2,burntVolume_certified.1,burntVolume_certified.2]

private theorem speed {x : ProfilePoint} (hx : x∈B) : ‖baseField x‖≤6 := by
  rcases archive hx with ⟨v₀,v₁,e₀,e₁,z₀,z₁,j₀,j₁⟩
  let v := (burntPoint+x) 0
  let e := (burntPoint+x) 1
  let z := (burntPoint+x) 2
  let j := (burntPoint+x) 3
  change _≤v at v₀; change v≤_ at v₁; change _≤e at e₀; change e≤_ at e₁
  change _≤z at z₀; change z≤_ at z₁; change _≤j at j₀; change j≤_ at j₁
  have hv : 0<v := lt_of_lt_of_le (by norm_num : (0:ℝ)<2/100) v₀
  have hot : ignitionTemp<e := by unfold ignitionTemp; linarith only [e₀]
  have ig : |ignition leftParam e|≤1/2 := by
    rw [ignition,if_pos hot,abs_of_pos (Real.exp_pos _)]
    apply (Real.exp_le_exp.mpr (show -leftParam/(e-ignitionTemp)≤ -1 by
      rw [div_le_iff₀ (sub_pos.mpr hot)]; norm_num [leftParam,ignitionTemp]; linarith only [e₁])).trans
    rw [Real.exp_neg,←one_div,div_le_div_iff₀ (Real.exp_pos _) (by norm_num : (0:ℝ)<2)]
    linarith only [Real.add_one_le_exp (1:ℝ)]
  have sq : (v-1)^2≤1 := by nlinarith only [mul_nonneg hv.le (by linarith only [v₁] : 0≤2-v)]
  have E : |gasEnergy v e z j|≤1 := by
    unfold gasEnergy freshEnergy gammaG heat
    apply abs_le.mpr
    constructor <;> linarith only [sq,sq_nonneg (v-1),v₀,v₁,e₀,e₁,z₀,z₁,j₀,j₁]
  have V : |v|≤23/100 := by rwa [abs_of_pos hv]
  have Z : |z|≤1 := by rw [abs_of_nonneg (by linarith only [z₀])]; exact z₁
  have J : |j|≤21/100 := by rwa [abs_of_nonneg j₀]
  have diff : |diffusivity|=(1/20:ℝ) := abs_of_pos (by norm_num [diffusivity])
  have fuel : |v^2*j/diffusivity|≤1 := by
    rw [abs_div,abs_mul,abs_pow,diff,div_le_iff₀ (by norm_num : (0:ℝ)<1/20)]
    calc |v|^2 * |j| ≤ (23/100:ℝ)^2*(21/100) := by gcongr
         _ ≤ _ := by norm_num
  have source : |rate leftParam*ignition leftParam e*z|≤5 := by
    rw [abs_mul,abs_mul]
    calc _ ≤ (10:ℝ)*(1/2)*1 := by gcongr; exact QuadraticField.rate_bound
         _ = _ := by norm_num
  rw [baseField,profileField_eq_components leftParam hv.ne']
  apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ)≤6)).2
  intro i
  fin_cases i
  · change |-(v*(v-1)+(1/5)*(e-(623/10000)*v))/(1/20)|≤6
    apply abs_le.mpr
    constructor <;> nlinarith only [sq_nonneg v,v₀,v₁,e₀,e₁,
      mul_nonneg hv.le (sub_nonneg.mpr v₁)]
  · change |v*gasEnergy v e z j/diffusivity|≤6
    rw [abs_div,abs_mul,diff,div_le_iff₀ (by norm_num : (0:ℝ)<1/20)]
    calc _ ≤ (23/100:ℝ)*1 := by gcongr
         _ ≤ _ := by norm_num
  · change |v^2*j/diffusivity|≤6; linarith only [fuel]
  · change |rate leftParam*ignition leftParam e*z-v^2*j/diffusivity|≤6
    exact (abs_sub _ _).trans (by linarith only [source,fuel])

/-- A true trajectory from the last frozen entrance exists throughout the first
    sixteenth of the quarter interval and stays inside its Picard ball. -/
theorem last_arc_local_solution : ∃ u : ℝ→ProfilePoint, u 0=center 319 ∧
    solvesOn (fun _=>baseField) u 0 (1/64) ∧
    ∀ t∈Icc (0:ℝ) (1/64), ‖u t-center 319‖≤1/10 := by
  have sm x (hx:x∈B) : ContDiffAt ℝ 3 baseField x := by
    rcases archive hx with ⟨v,_,e,_⟩
    have hv : 0<(burntPoint+x) 0 := by linarith only [v]
    have he : ignitionTemp<(burntPoint+x) 1 := by unfold ignitionTemp; linarith only [e]
    exact (field_hot_smooth leftParam hv he).comp x (contDiffAt_const.add contDiffAt_id)
  obtain ⟨K,hK⟩ := (isCompact_closedBall (center 319) (1/10:ℝ)).exists_bound_of_continuousOn
    (f:=fderiv ℝ baseField) (fun x hx=>((sm x hx).fderiv_right (m:=2) (by norm_num)).continuousAt.continuousWithinAt)
  have lip := (convex_closedBall (center 319) (1/10:ℝ)).lipschitzOnWith_of_nnnorm_fderiv_le
    (fun x hx=>(sm x hx).differentiableAt (by norm_num)) (fun x hx=>
      NNReal.coe_le_coe.mp ((hK x hx).trans (Real.le_coe_toNNReal K)))
  let pb : PicardLindelof ProfilePoint := {
    toFun:= fun _=>baseField, tMin:=0, tMax:=1/64, t₀:=⟨0,le_rfl,by norm_num⟩, x₀:=center 319,
    C:=6, R:=1/10, L:=K.toNNReal,
    isPicardLindelof := {
      ht₀:=⟨le_rfl,by norm_num⟩, hR:=by norm_num, lipschitz:=fun _ _=>lip,
      cont:=fun _ _=>continuousOn_const,
      norm_le:=fun _ _ _ hx=>speed hx,
      C_mul_le_R:=by norm_num } }
  obtain ⟨u,hu,hs,hb⟩ := picard_in_ball pb
  refine ⟨u,hu,hs,fun t ht=>?_⟩
  simpa [pb,Metric.mem_closedBall,dist_eq_norm] using hb t ht

#print axioms last_arc_local_solution
end HopfSpec.QuadraticTerminal
