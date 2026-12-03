import HopfSpec.BurntTraceTangent
import HopfSpec.FreshPhysical

noncomputable section
open Set Filter Metric
open scoped Topology NNReal
namespace HopfSpec

/-- Volume fixes translation at the interior section. In the cold endpoint chart
the sum of fuel and diffusive flux is the one remaining matching condition. -/
def phaseResidual (sectionPoint endpoint : ProfilePoint) : CutoffPoint :=
  ![sectionPoint 0-marker, endpoint 2+endpoint 3-1]

theorem phaseResidual_zero_iff (x y : ProfilePoint) :
    phaseResidual x y = 0 ↔ x 0=marker ∧ y 2+y 3=1 := by
  constructor
  · intro h
    exact ⟨sub_eq_zero.mp (congrFun h 0),sub_eq_zero.mp (congrFun h 1)⟩
  · rintro ⟨h,k⟩
    funext i
    fin_cases i <;> simp [phaseResidual,h,k]

private theorem deriv_on_piece {F : ProfilePoint → ProfilePoint} {S : Set ℝ} (hs : IsClosed S)
    {u w : ℝ → ProfilePoint} (sol : ∀ x ∈ S, HasDerivWithinAt u (F (u x)) S x)
    (eqn : EqOn w u S) (x : ℝ) : HasDerivWithinAt w (F (w x)) S x := by
  by_cases h : x ∈ S
  · rw [eqn h]
    exact (sol x h).congr_of_mem (fun t ht => eqn ht) h
  · exact HasFDerivWithinAt.of_not_mem_closure (by rwa [hs.closure_eq])

private theorem glue_profile {a T : ℝ} (hT : 0 ≤ T) {l u r : ℝ → ProfilePoint}
    (hl : ∀ t ∈ Iic (0:ℝ), HasDerivWithinAt l (profileField a (l t)) (Iic 0) t)
    (hu : solvesOn (fun _ => profileField a) u 0 T)
    (hr : ∀ t ∈ Ici (0:ℝ), HasDerivWithinAt r (profileField a (r t)) (Ici 0) t)
    (left : l 0=u 0) (right : r 0=u T) :
    ∃ w, (∀ t, HasDerivAt w (profileField a (w t)) t) ∧
      EqOn w l (Iic 0) ∧ EqOn w u (Icc 0 T) ∧ EqOn w (fun t => r (t-T)) (Ici T) := by
  let w t := if t ≤ 0 then l t else if t ≤ T then u t else r (t-T)
  have wl : EqOn w l (Iic 0) := fun t ht => if_pos ht
  have wu : EqOn w u (Icc 0 T) := by
    intro t ht
    rcases ht.1.eq_or_lt with e | e
    · subst t; simpa [w] using left
    · simp [w,not_le.mpr e,ht.2]
  have wr : EqOn w (fun t => r (t-T)) (Ici T) := by
    intro t ht
    rcases (show T ≤ t from ht).eq_or_lt with e | e
    · subst t
      simpa using (wu (right_mem_Icc.mpr hT)).trans right.symm
    · simp [w,not_le.mpr (hT.trans_lt e),not_le.mpr e]
  refine ⟨w,?_,wl,wu,wr⟩
  intro t
  have rr (s : ℝ) (hs : s ∈ Ici T) :
      HasDerivWithinAt (fun t => r (t-T)) (profileField a (r (s-T))) (Ici T) s := by
    have d := (hr (s-T) (show 0 ≤ s-T from sub_nonneg.mpr (show T ≤ s from hs))).scomp s
      (((hasDerivAt_id s).sub_const T).hasDerivWithinAt (s := Ici T))
      (fun x (hx : x ∈ Ici T) => (show x-T ∈ Ici (0:ℝ) from (sub_nonneg.mpr (show T ≤ x from hx) : 0 ≤ x-T)))
    simpa only [one_smul,Function.comp_def,id_eq] using d
  have cover : Iic (0:ℝ) ∪ Icc 0 T ∪ Ici T = univ := by
    ext x
    simp only [mem_union,mem_Iic,mem_Icc,mem_Ici,mem_univ,iff_true]
    rcases le_total x 0 with h|h
    · exact Or.inl (Or.inl h)
    · rcases le_total x T with e|e
      · exact Or.inl (Or.inr ⟨h,e⟩)
      · exact Or.inr e
  rw [←hasDerivWithinAt_univ,←cover]
  exact ((deriv_on_piece isClosed_Iic hl wl t).union
    (deriv_on_piece isClosed_Icc hu wu t)).union (deriv_on_piece isClosed_Ici rr wr t)

private theorem trapped_left_limit {a : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {b : SaddleBlocks} (hm : b.matrix = burntJacobian a) {w : ℝ → ProfilePoint}
    (hw : BurntTrapped a (b.chart burntScale_pos.ne') burntRadius w) {p : CutoffPoint}
    (hp : 2*‖p‖ ≤ burntRadius)
    (h₀ : burntCoords (b.chart burntScale_pos.ne') w 0 0 = p 0)
    (h₂ : burntCoords (b.chart burntScale_pos.ne') w 0 2 = p 1) :
    Tendsto w atBot (𝓝 burntPoint) := by
  have bounds := burnt_chart_constants (burnt_block_bounds ha hm)
  have eta : 0 < b.decay := lt_of_lt_of_le (by norm_num) bounds.1
  have chart : BurntChartAt a b burntScale_pos burntRadius := by
    apply burnt_chart_of_residual_bound
    apply LipschitzOnWith.of_dist_le_mul
    intro x hx y hy
    refine ((burnt_residual_certificate ha hm).dist_le_mul x hx y hy).trans
      (mul_le_mul_of_nonneg_right ?_ dist_nonneg)
    rw [Real.coe_toNNReal _ (by linarith only [bounds.1])]
    change (1/8000:ℝ) ≤ b.decay/4
    linarith only [bounds.1]
  obtain ⟨v,vg,vr,hv,dec⟩ := chart.2 p hp
  have eqv := burnt_trapped_eq_of_projection chart.1 hw hv (h₀.trans vg.symm) (h₂.trans vr.symm)
  apply tendsto_iff_dist_tendsto_zero.mpr
  apply squeeze_zero' (Eventually.of_forall fun _ => dist_nonneg)
    ((eventually_le_atBot (0:ℝ)).mono fun t ht => (eqv ht) ▸ (dec t ht).2)
  simpa using (Real.tendsto_exp_atBot.comp
    ((tendsto_const_mul_atBot_of_pos eta).2 tendsto_id)).const_mul
    (2*‖(b.chart burntScale_pos.ne').toContinuousLinearMap‖*‖p‖)

/-- Exact finite shooting reduction for the given left chart. The upper
endpoint must be in the verified fresh-coordinate neighborhood. -/
theorem finite_phase_matching_iff {a T s : ℝ} (ha : a ∈ Icc leftParam rightParam)
    {b : SaddleBlocks} (hm : b.matrix = burntJacobian a) {G : CutoffPoint → ProfilePoint}
    {p : CutoffPoint} (hp : 2*‖p‖ ≤ burntRadius)
    (left : (∃ l, BurntTrapped a (b.chart burntScale_pos.ne') burntRadius l ∧
      burntCoords (b.chart burntScale_pos.ne') l 0 = G p) ∧ G p 0=p 0 ∧ G p 2=p 1)
    {u : ℝ → ProfilePoint} (hu : solvesOn (fun _ => profileField a) u 0 T)
    (hu₀ : u 0 = burntPoint+(b.chart burntScale_pos.ne') (G p)) (hs : s ∈ Icc 0 T)
    (small : tailEnergy (freshCoordinates (u T)) ≤ (1/2000:ℝ)^2) :
    phaseResidual (u s) (u T) = 0 ↔
      ∃ w : ℝ → ProfilePoint, EqOn w u (Icc 0 T) ∧ (∀ t, HasDerivAt w (profileField a (w t)) t) ∧
        Tendsto w atBot (𝓝 burntPoint) ∧ Tendsto w atTop (𝓝 freshPoint) ∧
        w s 0=marker ∧ ∀ t ≥ T, w t 1 ≤ ignitionTemp := by
  have hT := hs.1.trans hs.2
  rw [phaseResidual_zero_iff]
  constructor
  · rintro ⟨mark,flux⟩
    obtain ⟨⟨l,hl,trace⟩,h₀,h₂⟩ := left
    have llim := trapped_left_limit ha hm hl hp ((congrFun trace 0).trans h₀) ((congrFun trace 2).trans h₂)
    have start : l 0 = u 0 := by
      rw [hu₀,←trace]
      simp [burntCoords]
    obtain ⟨r,hr₀,rlim,hr⟩ := (fresh_stable_set_iff a (u T) small).2 flux
    obtain ⟨w,hw,wl,wu,wr⟩ := glue_profile hT (fun x hx => (hl x hx).1) hu
      (fun x hx => (hr x hx).1) start hr₀
    refine ⟨w,wu,hw,llim.congr' ((eventually_le_atBot (0:ℝ)).mono fun t ht => (wl ht).symm),
      ?_,(congrFun (wu hs) 0).trans mark,?_⟩
    · have shift : Tendsto (fun t : ℝ => t-T) atTop atTop :=
        tendsto_atTop.2 (fun k => (eventually_ge_atTop (k+T)).mono fun t ht => by linarith)
      exact (rlim.comp shift).congr' ((eventually_ge_atTop T).mono fun t ht => (wr ht).symm)
    · intro t ht
      rw [wr ht]
      exact (hr _ (sub_nonneg.mpr ht)).2
  · rintro ⟨w,wu,hw,_,rlim,mark,cold⟩
    refine ⟨(congrFun (wu hs) 0).symm.trans mark,?_⟩
    have shift : Tendsto (fun t : ℝ => t+T) atTop atTop :=
      tendsto_atTop.2 (fun k => (eventually_ge_atTop (k-T)).mono fun t ht => by linarith)
    have dr t (_ : t ∈ Ici (0:ℝ)) : HasDerivWithinAt (fun x => w (x+T))
        (profileField a (w (t+T))) (Ici 0) t := by
      simpa only [Function.comp_def,id_eq,one_smul] using
        ((hw (t+T)).scomp t ((hasDerivAt_id t).add_const T)).hasDerivWithinAt (s := Ici 0)
    have fl := fresh_section_necessary dr (fun t (ht : 0 ≤ t) => cold _ (by linarith)) (rlim.comp shift) 0 left_mem_Ici
    simpa [wu (right_mem_Icc.mpr hT)] using fl

end HopfSpec
