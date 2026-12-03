import HopfSpec.BurntResidualSmooth
import HopfSpec.FourPointEstimate
import HopfSpec.PerronDefect

noncomputable section
open Set Metric
open scoped NNReal Topology
namespace HopfSpec
set_option maxHeartbeats 1000000

theorem reversed_modal_eqn {a : ℝ} {b : SaddleBlocks} {e : ProfilePoint ≃L[ℝ] ProfilePoint}
    {R : ℝ} {w : ℝ → ProfilePoint} (hw : BurntTrapped a e R w) {t : ℝ} (ht : 0 ≤ t) :
    let X := fun u => burntCoords e w (-u)
    HasDerivWithinAt X (-(modalPart b.speeds (X t)+chartResidual a e b.speeds (X t))) (Ici 0) t := by
  dsimp only
  have hn : HasDerivWithinAt (fun u : ℝ => -u) (-1) (Ici 0) t :=
    (hasDerivAt_id t).neg.hasDerivWithinAt
  have maps : MapsTo (fun u : ℝ => -u) (Ici 0) (Iic 0) :=
    fun u hu => neg_nonpos.mpr (show 0 ≤ u from hu)
  have dr := ((hw (-t) (neg_nonpos.mpr ht)).1.scomp t hn maps).sub_const burntPoint
  convert e.symm.toContinuousLinearMap.hasFDerivAt.comp_hasDerivWithinAt t dr using 1
  simp [chartResidual,burntCoords]

abbrev CutoffPoint := Fin 2 → ℝ

/-- The same family of trapped solutions controls every trace at distance t
toward the burned equilibrium. The mixed increment bound is uniform in t. -/
theorem burnt_path_increments {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    ∃ (b : SaddleBlocks) (G : ℝ → CutoffPoint → ProfilePoint) (M : ℝ≥0),
      b.matrix = burntJacobian a ∧
      (∀ p, 2*‖p‖ ≤ burntRadius →
        (∃ w, BurntTrapped a (b.chart burntScale_pos.ne') burntRadius w ∧
          ∀ t, burntCoords (b.chart burntScale_pos.ne') w (-t) = G t p) ∧
        G 0 p 0=p 0 ∧ G 0 p 2=p 1) ∧
      (∀ t ≥ 0, G t 0=0) ∧
      let U := ball (0 : CutoffPoint) (burntRadius/4)
      ∀ t ≥ 0, LipschitzOnWith 2 (G t) U ∧
        (∀ i : Fin 4, (i=1 ∨ i=3) → LipschitzOnWith (1/4000) (fun p => G t p i) U) ∧
        ∀ p ∈ U, ∀ q ∈ U, ∀ h, p+h ∈ U → q+h ∈ U →
          ‖(G t (p+h)-G t p)-(G t (q+h)-G t q)‖ ≤ (M:ℝ)*dist p q*‖h‖ := by
  classical
  obtain ⟨b,W,hm,data,lip,_,dec⟩ := burnt_uniform_cutoff ha
  let e := b.chart burntScale_pos.ne'
  let N := chartResidual a e b.speeds
  let S := {p : CutoffPoint | 2*‖p‖ ≤ burntRadius}
  let U := ball (0 : CutoffPoint) (burntRadius/4)
  let B := closedBall (0 : ProfilePoint) (burntRadius/2)
  have us {p} (h : p ∈ U) : p ∈ S := by
    change 2*‖p‖ ≤ burntRadius
    linarith only [mem_ball_zero_iff.mp h,show 0 ≤ burntRadius by norm_num [burntRadius]]
  let X (p : S) (t : ℝ) := burntCoords e (W p) (-t)
  let G (t : ℝ) (p : CutoffPoint) := if h : p ∈ S then X ⟨p,h⟩ t else 0
  have geq t p (h : p ∈ S) : G t p = X ⟨p,h⟩ t := dif_pos h
  obtain ⟨reg,H,hH⟩ := burnt_residual_derivatives ha hm
  have gap i : 1/1000 ≤ |b.speeds i| := by
    have d := burnt_block_bounds ha hm
    fin_cases i
    · change 1/1000 ≤ |b.gp|
      rw [abs_of_pos b.gp_pos]
      linarith only [d.gasPlus.1]
    · change 1/1000 ≤ |b.gn|
      rw [abs_of_neg b.gn_neg]; linarith only [d.gasMinus.2]
    · change 1/1000 ≤ |b.rp|
      rw [abs_of_pos b.rp_pos]; exact d.fuelPlus.1
    · change 1/1000 ≤ |b.rn|
      rw [abs_of_neg b.rn_neg]; linarith only [d.fuelMinus.2]
  have dx (p : S) t (ht : 0 ≤ t) : HasDerivWithinAt (X p)
      (-(modalPart b.speeds (X p t)+N (X p t))) (Ici 0) t :=
    reversed_modal_eqn (data p).2.2 ht
  have dxlip (p q : S) t (ht : 0 ≤ t) : dist (X p t) (X q t) ≤ 2*dist p.val q.val :=
    (lip (-t) (neg_nonpos.mpr ht)).dist_le_mul p q
  let o : S := ⟨0,by norm_num [S,burntRadius]⟩
  have zeroPath t (ht : 0 ≤ t) : X o t = 0 := by
    have h := dec o t ht
    have eqn : W o (-t) = burntPoint := dist_le_zero.mp (by simpa [o] using h)
    simp [X,burntCoords,eqn]
  have size (p : S) t (ht : 0 ≤ t) : ‖X p t‖ ≤ 2*‖p.val‖ := by
    simpa [zeroPath t ht,o] using dxlip p o t ht
  have inside {p} (hp : p ∈ U) t (ht : 0 ≤ t) : X ⟨p,us hp⟩ t ∈ B := by
    apply mem_closedBall_zero_iff.mpr
    linarith only [size ⟨p,us hp⟩ t ht,mem_ball_zero_iff.mp hp]
  have proj (p : S) : X p 0 0 = p.val 0 ∧ X p 0 2 = p.val 1 := by
    simpa [X,e] using And.intro (data p).1 (data p).2.1
  refine ⟨b,G,8000*H,hm,?_,?_,?_⟩
  · intro p hp
    refine ⟨⟨W ⟨p,hp⟩,(data _).2.2,fun t => (geq t p hp).symm⟩,?_⟩
    rw [geq 0 p hp]
    exact proj _
  · intro t ht
    rw [geq t 0 o.property]
    exact zeroPath t ht
  dsimp only
  intro τ hτ
  refine ⟨?_,?_,?_⟩
  · apply LipschitzOnWith.of_dist_le_mul
    intro p hp q hq
    rw [geq τ _ (us hp),geq τ _ (us hq)]
    exact dxlip _ _ τ hτ
  · intro i hi
    apply LipschitzOnWith.of_dist_le_mul
    intro p hp q hq
    let P : S := ⟨p,us hp⟩
    let Q : S := ⟨q,us hq⟩
    let Y t := X P t-X Q t
    let F t := N (X P t)-N (X Q t)
    have cn (r : S) (hr : r.val ∈ U) : ContinuousOn (fun t => N (X r t)) (Ici 0) :=
      fun t ht => ((reg _ (inside hr t ht)).1.continuousAt.comp_continuousWithinAt (dx r t ht).continuousWithinAt)
    have de t (ht : 0 ≤ t) : HasDerivWithinAt Y (-(modalPart b.speeds (Y t)+F t)) (Ici 0) t := by
      convert (dx P t ht).sub (dx Q t ht) using 1
      funext j
      simp [Y,F,modalPart]
      ring
    have bd t (ht : 0 ≤ t) : ‖Y t‖ ≤ 2*dist p q := by simpa [Y,dist_eq_norm] using dxlip P Q t ht
    have force t (ht : 0 ≤ t) : ‖F t‖ ≤ (1/4000:ℝ)*dist p q := by
      have d := (burnt_residual_certificate ha hm).dist_le_mul (X P t)
        (mem_closedBall_zero_iff.mpr ((data P).2.2 (-t) (neg_nonpos.mpr ht)).2) (X Q t)
        (mem_closedBall_zero_iff.mpr ((data Q).2.2 (-t) (neg_nonpos.mpr ht)).2)
      change dist (N (X P t)) (N (X Q t)) ≤ (1/8000:ℝ)*dist (X P t) (X Q t) at d
      rw [dist_eq_norm,dist_eq_norm] at d
      change ‖F t‖ ≤ (1/8000:ℝ)*‖Y t‖ at d
      linarith only [bd t ht,d]
    have negi : b.speeds i ≤ -1 := by
      rcases hi with rfl | rfl
      · exact (burnt_block_bounds ha hm).gasMinus.2
      · exact (burnt_block_bounds ha hm).fuelMinus.2
    have res := perron_negative_component negi ((cn P hp).sub (cn Q hq)) de bd force τ hτ
    rw [geq τ _ (us hp),geq τ _ (us hq)]
    exact res
  · intro p hp q hq h hph hqh
    let A : S := ⟨p+h,us hph⟩
    let Bp : S := ⟨p,us hp⟩
    let C : S := ⟨q+h,us hqh⟩
    let D : S := ⟨q,us hq⟩
    let Y t := (X A t-X Bp t)-(X C t-X D t)
    let F t := (N (X A t)-N (X Bp t))-(N (X C t)-N (X D t))
    have cn (r : S) (hr : r.val ∈ U) : ContinuousOn (fun t => N (X r t)) (Ici 0) :=
      fun t ht => ((reg _ (inside hr t ht)).1.continuousAt.continuousWithinAt.comp
        (dx r t ht).continuousWithinAt (fun _ hu => inside hr _ hu))
    have cf : ContinuousOn F (Ici 0) := ((cn A hph).sub (cn Bp hp)).sub ((cn C hqh).sub (cn D hq))
    have de t (ht : 0 ≤ t) : HasDerivWithinAt Y (-(modalPart b.speeds (Y t)+F t)) (Ici 0) t := by
      convert ((dx A t ht).sub (dx Bp t ht)).sub ((dx C t ht).sub (dx D t ht)) using 1
      funext i
      simp [Y,F,modalPart]
      ring
    have bd t (ht : 0 ≤ t) : ‖Y t‖ ≤ 2*‖A.val‖+2*‖Bp.val‖+(2*‖C.val‖+2*‖D.val‖) :=
      (norm_sub_le _ _).trans (add_le_add ((norm_sub_le _ _).trans (add_le_add (size A t ht) (size Bp t ht)))
        ((norm_sub_le _ _).trans (add_le_add (size C t ht) (size D t ht))))
    have force t (ht : 0 ≤ t) : ‖F t‖ ≤ ‖Y t‖/8000 + (H:ℝ)*(2*dist p q)*(2*‖h‖) := by
      have ac : ‖X A t-X C t‖ ≤ 2*dist p q := by simpa [A,C,dist_eq_norm] using dxlip A C t ht
      have bd' : ‖X Bp t-X D t‖ ≤ 2*dist p q := by simpa [Bp,D,dist_eq_norm] using dxlip Bp D t ht
      have cd : ‖X C t-X D t‖ ≤ 2*‖h‖ := by simpa [C,D,dist_eq_norm] using dxlip C D t ht
      have est := four_point_estimate (convex_closedBall 0 (burntRadius/2))
        (fun x hx => (reg x hx).1.differentiableAt (by norm_num))
        (K := (1/8000 : ℝ≥0)) (fun x hx => (reg x hx).2) hH (inside hph t ht) (inside hp t ht)
        (inside hqh t ht) (inside hq t ht) ac bd'
      change ‖F t‖ ≤ (1/8000:ℝ)*‖Y t‖ + (H:ℝ)*(2*dist p q)*‖X C t-X D t‖ at est
      linarith only [est,mul_le_mul_of_nonneg_left cd (show 0 ≤ (H:ℝ)*(2*dist p q) by positivity)]
    have init i (hi : 0 < b.speeds i) : Y 0 i = 0 := by
      fin_cases i
      · change (X A 0 0-X Bp 0 0)-(X C 0 0-X D 0 0) = 0
        rw [(proj A).1,(proj Bp).1,(proj C).1,(proj D).1]
        simp [A,Bp,C,D]
      · exact ((not_lt_of_ge b.gn_neg.le) hi).elim
      · change (X A 0 2-X Bp 0 2)-(X C 0 2-X D 0 2) = 0
        rw [(proj A).2,(proj Bp).2,(proj C).2,(proj D).2]
        simp [A,Bp,C,D]
      · exact ((not_lt_of_ge b.rn_neg.le) hi).elim
    have est := perron_defect_bound gap cf de bd force init (by positivity) τ hτ
    rw [geq τ _ (us hph),geq τ _ (us hp),geq τ _ (us hqh),geq τ _ (us hq)]
    refine est.trans ?_
    push_cast
    ring_nf
    rfl

/-- The graph is the actual modal trace, including its incoming coordinates.
The radius of the open parameter ball is one quarter of the trapped-path radius. -/
theorem burnt_trace_increments {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    ∃ (b : SaddleBlocks) (G : CutoffPoint → ProfilePoint) (M : ℝ≥0),
      b.matrix = burntJacobian a ∧
      (∀ p, 2*‖p‖ ≤ burntRadius →
        (∃ w, BurntTrapped a (b.chart burntScale_pos.ne') burntRadius w ∧
          burntCoords (b.chart burntScale_pos.ne') w 0 = G p) ∧
        G p 0 = p 0 ∧ G p 2 = p 1) ∧
      let U := ball (0 : CutoffPoint) (burntRadius/4)
      LipschitzOnWith 2 G U ∧
      (∀ i : Fin 4, (i = 1 ∨ i = 3) → LipschitzOnWith (1/4000) (fun p => G p i) U) ∧
      ∀ p ∈ U, ∀ q ∈ U, ∀ h, p+h ∈ U → q+h ∈ U →
        ‖(G (p+h)-G p)-(G (q+h)-G q)‖ ≤ (M:ℝ)*dist p q*‖h‖ := by
  obtain ⟨b,G,M,hm,graph,_,bounds⟩ := burnt_path_increments ha
  refine ⟨b,G 0,M,hm,?_,bounds 0 le_rfl⟩
  intro p hp
  obtain ⟨⟨w,hw,trace⟩,proj⟩ := graph p hp
  exact ⟨⟨w,hw,by simpa using trace 0⟩,proj⟩

end HopfSpec
