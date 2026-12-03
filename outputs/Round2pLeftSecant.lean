import Round2oSharpLeft

noncomputable section
open Set Metric
namespace HopfSpec.LeftFrame
open private canonical in trapped_trace

/-- Dependence of the whole physical past on its pair of free labels. -/
theorem physicalPath_diff {b X} (fr : Frame b X) {p q : CutoffPoint}
    (hp : p∈U) (hq : q∈U) (t : ℝ) (ht : 0≤t) :
    ‖physicalPath b X p t-physicalPath b X q t‖ ≤ 200*‖p-q‖ := by
  let e := b.chart burntScale_pos.ne'
  obtain ⟨W,props,lip,_,_⟩ := canonical fr
  have fits {r : CutoffPoint} (hr : r∈U) : 2*‖r‖ ≤ burntRadius := by
    have h : ‖r‖<2/10^23 := mem_ball_zero_iff.mp hr; unfold burntRadius; linarith
  let P := (⟨p,fits hp⟩ : {r : CutoffPoint // 2*‖r‖ ≤ burntRadius})
  let Q := (⟨q,fits hq⟩ : {r : CutoffPoint // 2*‖r‖ ≤ burntRadius})
  have eq (r : {r : CutoffPoint // 2*‖r‖ ≤ burntRadius}) (hr : r.val∈U) :
      burntCoords e (W r) (-t)=X t r.val := by
    refine trapped_trace fr hr (props r).2.2 ?_ t ht
    funext i
    fin_cases i
    · exact (props r).1
    · exact (props r).2.1
  have h := (lip (-t) (neg_nonpos.mpr ht)).dist_le_mul P Q
  change dist (burntCoords e (W P) (-t)) (burntCoords e (W Q) (-t)) ≤ 2*dist p q at h
  rw [eq P hp,eq Q hq,dist_eq_norm,dist_eq_norm] at h
  change ‖e (X t p)-e (X t q)‖ ≤ _
  rw [← map_sub]
  have op := (burnt_chart_constants (burnt_block_bounds base_mem fr.1.1)).2.2.1
  exact (e.toContinuousLinearMap.le_opNorm _).trans
    ((mul_le_mul op h (norm_nonneg _) (by norm_num)).trans_eq (by ring))

/-- Reverse scalar Perron propagation for the difference of two true trajectories. -/
theorem left_trace_lip {b X} (fr : Frame b X) {p q : CutoffPoint}
    (hp : p∈enlargedLabels b) (hq : q∈enlargedLabels b) (i : Fin 2) :
    |frozenLeft (trace b X p-trace b X q) i| ≤
      (((defectCap i:ℝ)+(testCap i:ℝ)*(3100*(11/10^26))) * (200*‖p-q‖))/(-(stableSigma i:ℝ)) := by
  let u := physicalPath b X p
  let v := physicalPath b X q
  let B : ℝ := 11/10^26
  let D := 200*‖p-q‖
  let L := stableTest i
  let σ : ℝ := stableSigma i
  let E := L.comp baseMatrix-σ • L
  let R (x : ProfilePoint) := baseField x-baseMatrix x
  have hpU := (enlarged_labels_fit fr.1.1 hp).1
  have hqU := (enlarged_labels_fit fr.1.1 hq).1
  have du := physicalPath_spec fr hpU
  have dv := physicalPath_spec fr hqU
  have mbu s (hs : 0≤s) : u s∈closedBall 0 B := mem_closedBall_zero_iff.mpr (small_physical_tail fr hp s hs)
  have mbv s (hs : 0≤s) : v s∈closedBall 0 B := mem_closedBall_zero_iff.mpr (small_physical_tail fr hq s hs)
  have dif s (hs : 0≤s) : ‖u s-v s‖≤D := physicalPath_diff fr hpU hqU s hs
  have cu : ContinuousOn u (Ici 0) := fun s hs => (du s hs).2.continuousWithinAt
  have cv : ContinuousOn v (Ici 0) := fun s hs => (dv s hs).2.continuousWithinAt
  have lip := base_remainder_lip (by norm_num [B] : 0≤B) (by norm_num [B] : B≤1/100)
  let g (s : ℝ) := -(E (u s-v s)+L (R (u s)-R (v s)))
  let f (s : ℝ) := g (max s 0)
  have cg : ContinuousOn g (Ici 0) :=
    ((E.continuous.comp_continuousOn (cu.sub cv)).add (L.continuous.comp_continuousOn
      ((lip.continuousOn.comp cu mbu).sub (lip.continuousOn.comp cv mbv)))).neg
  have cf : Continuous f := cg.comp_continuous (continuous_id.max continuous_const) (fun s => le_max_right s 0)
  have hn : 0≤(defectCap i:ℝ) := by fin_cases i <;> norm_num [defectCap]
  have hL : 0≤(testCap i:ℝ) := by fin_cases i <;> norm_num [testCap]
  let M := ((defectCap i:ℝ)+(testCap i:ℝ)*(3100*B))*D
  have force s (hs : 0≤s) : |f s| ≤ M := by
    simp only [f,g,max_eq_left hs,abs_neg]
    have diff : ‖R (u s)-R (v s)‖≤3100*B*D := by
      have h := lip.dist_le_mul (u s) (mbu s hs) (v s) (mbv s hs)
      rw [dist_eq_norm,dist_eq_norm,Real.coe_toNNReal _ (by norm_num [B])] at h
      exact h.trans (mul_le_mul_of_nonneg_left (dif s hs) (by norm_num [B]))
    refine (abs_add_le _ _).trans ((add_le_add ((E.le_opNorm _).trans
      (mul_le_mul (stableTest_defect i) (dif s hs) (norm_nonneg _) hn))
      ((L.le_opNorm _).trans (mul_le_mul (stableTest_norm i) diff (norm_nonneg _) hL))).trans_eq ?_)
    dsimp only [M]; ring
  have deriv s (hs : 0≤s) : HasDerivWithinAt (fun s => L (u s-v s))
      ((-σ)*L (u s-v s)+f s) (Ici 0) s := by
    convert L.hasFDerivAt.comp_hasDerivWithinAt s ((du s hs).2.sub (dv s hs).2) using 1
    simp [u,v,f,g,E,R,max_eq_left hs]; ring
  have bnd s (hs : 0≤s) : |L (u s-v s)|≤‖L‖*D :=
    (L.le_opNorm _).trans (mul_le_mul_of_nonneg_left (dif s hs) (norm_nonneg _))
  have neg : σ<0 := by fin_cases i <;> norm_num [σ,stableSigma]
  have ne := (neg_pos.mpr neg).ne'
  have eq := perronScalar_unique (p:=0) ne cf force deriv bnd
    (fun h => False.elim (by linarith only [neg,h])) 0 le_rfl
  have result := perronScalar_bound (p:=0) ne cf force (t:=0) le_rfl
  rw [←eq,abs_zero,zero_add,abs_of_pos (neg_pos.mpr neg)] at result
  exact result

#print axioms physicalPath_diff
#print axioms left_trace_lip
end HopfSpec.LeftFrame
