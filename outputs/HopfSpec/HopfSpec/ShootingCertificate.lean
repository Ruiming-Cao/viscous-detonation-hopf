import HopfSpec.FiniteMatching

noncomputable section
open Set Metric
open scoped NNReal
namespace HopfSpec

/-- Rows of the two-dimensional matching Jacobian, extracted from the two
state sensitivities at the marked section and at the cold endpoint. -/
def shootingJac (S E : CutoffPoint →L[ℝ] ProfilePoint) : CutoffPoint →L[ℝ] CutoffPoint :=
  ContinuousLinearMap.pi ![(ContinuousLinearMap.proj 0).comp S,
    (ContinuousLinearMap.proj 2).comp E + (ContinuousLinearMap.proj 3).comp E]

theorem phaseResidual_derivative {s e : CutoffPoint → ProfilePoint} {p : CutoffPoint}
    {S E : CutoffPoint →L[ℝ] ProfilePoint} (hs : HasFDerivAt s S p) (he : HasFDerivAt e E p) :
    HasFDerivAt (fun q => phaseResidual (s q) (e q)) (shootingJac S E) p := by
  apply hasFDerivAt_pi.mpr
  intro i
  fin_cases i
  · exact (hasFDerivAt_pi'.mp hs 0).sub_const marker
  · exact ((hasFDerivAt_pi'.mp he 2).add (hasFDerivAt_pi'.mp he 3)).sub_const 1

/-- A posteriori root and inverse bounds on a finite shooting box. The
preconditioner is arbitrary. The input inequalities concern values and first
derivatives of the residual and do not require a pre-existing zero. -/
theorem shooting_certificate {s e : CutoffPoint → ProfilePoint}
    {S E : CutoffPoint → CutoffPoint →L[ℝ] ProfilePoint} {c : CutoffPoint} {r : ℝ}
    (hr : 0 ≤ r) (A : CutoffPoint ≃L[ℝ] CutoffPoint)
    (hs : ∀ p ∈ closedBall c r, HasFDerivAt s (S p) p)
    (he : ∀ p ∈ closedBall c r, HasFDerivAt e (E p) p)
    (center : ‖A (phaseResidual (s c) (e c))‖ ≤ r/2)
    (jac : ∀ p ∈ closedBall c r, ‖ContinuousLinearMap.id ℝ CutoffPoint -
      A.toContinuousLinearMap.comp (shootingJac (S p) (E p))‖ ≤ 1/2) :
    (∃! p, p ∈ closedBall c r ∧ phaseResidual (s p) (e p)=0) ∧
    ∀ p ∈ closedBall c r, Function.Bijective (shootingJac (S p) (E p)) ∧
      ∀ v, ‖v‖ ≤ 2*‖A.toContinuousLinearMap‖*‖shootingJac (S p) (E p) v‖ := by
  let B := closedBall c r
  let F p := phaseResidual (s p) (e p)
  let J p := shootingJac (S p) (E p)
  let step (p : CutoffPoint) := p-A (F p)
  let V p := ContinuousLinearMap.id ℝ CutoffPoint - A.toContinuousLinearMap.comp (J p)
  have deriv p (hp : p ∈ B) : HasFDerivAt step (V p) p :=
    (hasFDerivAt_id p).sub (A.toContinuousLinearMap.hasFDerivAt.comp p
      (phaseResidual_derivative (hs p hp) (he p hp)))
  have lp : LipschitzOnWith (1/2) step B :=
    (convex_closedBall c r).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
      (fun p hp => (deriv p hp).hasFDerivWithinAt) (fun p hp => NNReal.coe_le_coe.mp (jac p hp))
  have hc : c ∈ B := mem_closedBall_self hr
  have cm : dist (step c) c ≤ r/2 := by simpa [step,F,dist_eq_norm] using center
  have self p (hp : p ∈ B) : step p ∈ B := by
    have h := lp.dist_le_mul p hp c hc
    change dist (step p) (step c) ≤ (1/2:ℝ)*dist p c at h
    exact (dist_triangle _ (step c) c).trans (by linarith only [h,show dist p c ≤ r from hp,cm])
  let T (p : B) : B := ⟨step p.val,self p.val p.property⟩
  letI : Nonempty B := ⟨⟨c,hc⟩⟩
  letI : CompleteSpace B := (show IsClosed B from isClosed_closedBall).completeSpace_coe
  have contract : ContractingWith (1/2:ℝ≥0) T := ⟨by apply NNReal.coe_lt_coe.mp; norm_num,LipschitzWith.of_dist_le_mul
    (fun p q => lp.dist_le_mul p.val p.property q.val q.property)⟩
  let p₀ := contract.fixedPoint
  have eqn : step p₀.val=p₀.val := congrArg Subtype.val contract.fixedPoint_isFixedPt
  have root_iff (p : CutoffPoint) : step p=p ↔ F p=0 := by simp [step]
  constructor
  · refine ⟨p₀.val,⟨p₀.property,(root_iff _).mp eqn⟩,?_⟩
    rintro q ⟨hq,hf⟩
    have fixed : Function.IsFixedPt T ⟨q,hq⟩ := Subtype.ext ((root_iff q).mpr hf)
    exact congrArg Subtype.val (contract.fixedPoint_unique fixed)
  · intro p hp
    have bound (v : CutoffPoint) : ‖v‖ ≤ 2*‖A.toContinuousLinearMap‖*‖J p v‖ := by
      have d := ((V p).le_opNorm v).trans (mul_le_mul_of_nonneg_right (jac p hp) (norm_nonneg v))
      have residual : v = V p v + A (J p v) := by simp [V]
      have n := norm_add_le (V p v) (A (J p v))
      rw [←residual] at n
      have ab : ‖A (J p v)‖ ≤ ‖A.toContinuousLinearMap‖*‖J p v‖ := A.toContinuousLinearMap.le_opNorm _
      calc ‖v‖ ≤ ‖v‖/2+‖A.toContinuousLinearMap‖*‖J p v‖ := n.trans (add_le_add (by linarith only [d]) ab)
           _ ≤ 2*‖A.toContinuousLinearMap‖*‖J p v‖ := by linarith only [n,d,ab]
    have inj : Function.Injective (J p) := by
      intro x y h
      have h₀ : J p (x-y)=0 := by rw [map_sub,h,sub_self]
      have hxy := bound (x-y)
      rw [h₀,norm_zero,mul_zero] at hxy
      exact sub_eq_zero.mp (norm_le_zero_iff.mp hxy)
    exact ⟨⟨inj,LinearMap.surjective_of_injective (f := (J p).toLinearMap) inj⟩,bound⟩

/-- With the phase held fixed, the propagated left tangent corrects the fresh
normal component of any endpoint perturbation. The remainder lies in the
tangent hyperplane z+j=constant of the cold stable set. -/
theorem shooting_transverse_split {S E : CutoffPoint →L[ℝ] ProfilePoint}
    (bij : Function.Bijective (shootingJac S E)) (h : ProfilePoint) :
    ∃! v : CutoffPoint, S v 0 = 0 ∧ (h-E v) 2+(h-E v) 3=0 := by
  let target : CutoffPoint := ![0,h 2+h 3]
  have eqn (v : CutoffPoint) :
      shootingJac S E v = target ↔ S v 0 = 0 ∧ (h-E v) 2+(h-E v) 3=0 := by
    constructor
    · intro a
      have a₀ : S v 0 = 0 := congrFun a 0
      have a₁ : E v 2+E v 3 = h 2+h 3 := congrFun a 1
      exact ⟨a₀,by change h 2-E v 2+(h 3-E v 3)=0; linarith only [a₁]⟩
    · rintro ⟨phase,fresh⟩
      change h 2-E v 2+(h 3-E v 3)=0 at fresh
      funext i
      fin_cases i
      · exact phase
      · change E v 2+E v 3=h 2+h 3
        linarith only [fresh]
  obtain ⟨v,hv⟩ := bij.2 target
  exact ⟨v,(eqn v).mp hv,fun w hw => bij.1 (((eqn w).mpr hw).trans hv.symm)⟩

/-- For the frozen benchmark the left chart and its admissible traces are
obtained from the preceding round, rather than supplied by the user. -/
theorem base_phase_match :
    ∃ (b : SaddleBlocks) (G : CutoffPoint → ProfilePoint), b.matrix=burntJacobian leftParam ∧
      ∀ p ∈ ball (0 : CutoffPoint) (burntRadius/4),
        HasFDerivAt G (fderiv ℝ G p) p ∧
        ∀ (u : ℝ → ProfilePoint) {s T : ℝ}, s ∈ Icc 0 T →
          solvesOn (fun _ => profileField leftParam) u 0 T →
          u 0 = burntPoint+(b.chart burntScale_pos.ne') (G p) →
          tailEnergy (freshCoordinates (u T)) ≤ (1/2000:ℝ)^2 →
          (phaseResidual (u s) (u T)=0 ↔
            ∃ w : ℝ → ProfilePoint, EqOn w u (Icc 0 T) ∧
              (∀ t, HasDerivAt w (profileField leftParam (w t)) t) ∧
              Filter.Tendsto w Filter.atBot (nhds burntPoint) ∧ Filter.Tendsto w Filter.atTop (nhds freshPoint) ∧
              w s 0=marker ∧ ∀ t ≥ T, w t 1 ≤ ignitionTemp) := by
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  obtain ⟨b,G,_,hm,graph,_,_,tan⟩ := burnt_trace_tangent ha
  refine ⟨b,G,hm,?_⟩
  intro p hp
  have r : 2*‖p‖ ≤ burntRadius := by
    linarith only [mem_ball_zero_iff.mp hp,show 0 ≤ burntRadius by norm_num [burntRadius]]
  exact ⟨(tan p hp).1,fun _ _ _ h u start tail =>
    finite_phase_matching_iff ha hm r (graph p r) u start h tail⟩

/-- End-to-end use of the Newton bounds: a verified finite family on the
certified left chart gives a full-line orbit and a bijective matching Jacobian. -/
theorem base_wave_of_shooting_bounds :
    ∃ (b : SaddleBlocks) (G : CutoffPoint → ProfilePoint), b.matrix=burntJacobian leftParam ∧
      ∀ (u : CutoffPoint → ℝ → ProfilePoint) (S E : CutoffPoint → CutoffPoint →L[ℝ] ProfilePoint)
        (c : CutoffPoint) (r s T : ℝ) (A : CutoffPoint ≃L[ℝ] CutoffPoint),
        0 ≤ r → s ∈ Icc 0 T → closedBall c r ⊆ ball 0 (burntRadius/4) →
        (∀ p ∈ closedBall c r, solvesOn (fun _ => profileField leftParam) (u p) 0 T ∧
          u p 0 = burntPoint+(b.chart burntScale_pos.ne') (G p) ∧
          tailEnergy (freshCoordinates (u p T)) ≤ (1/2000:ℝ)^2 ∧
          HasFDerivAt (fun q => u q s) (S p) p ∧ HasFDerivAt (fun q => u q T) (E p) p) →
        ‖A (phaseResidual (u c s) (u c T))‖ ≤ r/2 →
        (∀ p ∈ closedBall c r, ‖ContinuousLinearMap.id ℝ CutoffPoint -
          A.toContinuousLinearMap.comp (shootingJac (S p) (E p))‖ ≤ 1/2) →
        ∃ p ∈ closedBall c r, (∀ q ∈ closedBall c r, phaseResidual (u q s) (u q T)=0 → q=p) ∧
          Function.Bijective (shootingJac (S p) (E p)) ∧
          (∀ v, ‖v‖ ≤ 2*‖A.toContinuousLinearMap‖*‖shootingJac (S p) (E p) v‖) ∧
          ∃ w : ℝ → ProfilePoint, EqOn w (u p) (Icc 0 T) ∧
            (∀ t, HasDerivAt w (profileField leftParam (w t)) t) ∧
            Filter.Tendsto w Filter.atBot (nhds burntPoint) ∧ Filter.Tendsto w Filter.atTop (nhds freshPoint) ∧
            w s 0=marker ∧ ∀ t ≥ T, w t 1 ≤ ignitionTemp := by
  obtain ⟨b,G,hm,matchAt⟩ := base_phase_match
  refine ⟨b,G,hm,?_⟩
  intro u S E c r s T A hr hs sub family center jac
  obtain ⟨⟨p,⟨hp,zero⟩,uniq⟩,inverse⟩ := shooting_certificate hr A
    (fun q hq => (family q hq).2.2.2.1) (fun q hq => (family q hq).2.2.2.2) center jac
  obtain ⟨sol,start,small,_,_⟩ := family p hp
  exact ⟨p,hp,fun q hq h => uniq q ⟨hq,h⟩,(inverse p hp).1,(inverse p hp).2,
    ((matchAt p (sub hp)).2 (u p) hs sol start small).mp zero⟩

end HopfSpec
