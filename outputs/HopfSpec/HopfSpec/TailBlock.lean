import HopfSpec.TailLinearError
import HopfSpec.TraceRegularity
import HopfSpec.FiniteMatching

noncomputable section
open Set Metric Filter
open scoped Topology NNReal
namespace HopfSpec

/-- Each parameter specifies a single exact trajectory on the whole left
half-line. Time t is measured backwards from the chosen cutoff. -/
def ExactTailCoordinates (a : ℝ) (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint) : Prop :=
  b.matrix = burntJacobian a ∧ ∀ p, 2*‖p‖ ≤ burntRadius →
    (∃ w, BurntTrapped a (b.chart burntScale_pos.ne') burntRadius w ∧
      ∀ t, burntCoords (b.chart burntScale_pos.ne') w (-t) = X t p) ∧
    X 0 p 0=p 0 ∧ X 0 p 2=p 1

/-- Uniform-in-time state and parameter derivative errors in the modal max norm. -/
theorem tail_linearization {a : ℝ} (ha : a ∈ Icc leftParam rightParam) :
    ∃ (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint), ExactTailCoordinates a b X ∧
      ∀ t ≥ 0, ∀ r : ℝ, r ≤ burntRadius/4 → ∀ p ∈ ball (0 : CutoffPoint) r,
        HasFDerivAt (X t) (fderiv ℝ (X t) p) p ∧
        ‖X t p-linearTail b t p‖ ≤ tailErrorGain t*‖p‖^2 ∧
        ‖fderiv ℝ (X t) p-linearTail b t‖ ≤ tailErrorGain t*r := by
  obtain ⟨b,X,M,hm,graph,hzero,inc⟩ := burnt_path_increments ha
  let U := ball (0 : CutoffPoint) (burntRadius/4)
  have zeroU : (0 : CutoffPoint) ∈ U := mem_ball_zero_iff.mpr (by norm_num [burntRadius])
  have fits {p} (hp : p ∈ U) : 2*‖p‖ ≤ burntRadius := by
    linarith only [mem_ball_zero_iff.mp hp,show 0 ≤ burntRadius by norm_num [burntRadius]]
  have eqn p (hp : p ∈ U) t (ht : 0 ≤ t) : HasDerivWithinAt (fun u => X u p)
      (-(modalPart b.speeds (X t p)+chartResidual a (b.chart burntScale_pos.ne') b.speeds (X t p))) (Ici 0) t := by
    obtain ⟨w,hw,hx⟩ := (graph p (fits hp)).1
    have d := reversed_modal_eqn (b := b) hw ht
    dsimp only at d
    simpa only [hx] using d
  have diff p (hp : p ∈ U) q (hq : q ∈ U) t (ht : 0 ≤ t) : ‖X t p-X t q‖ ≤ 2*‖p-q‖ := by
    simpa [dist_eq_norm] using (inc t ht).1.dist_le_mul p hp q hq
  have size p (hp : p ∈ U) t (ht : 0 ≤ t) : ‖X t p‖ ≤ 2*‖p‖ := by
    simpa [hzero t ht] using diff p hp 0 zeroU t ht
  have pair {r : ℝ} (hr : 0 ≤ r) (hs : r ≤ burntRadius/4)
      {p q} (hp : p ∈ U) (hq : q ∈ U) (bp : ‖p‖ ≤ r) (bq : ‖q‖ ≤ r) t (ht : 0 ≤ t) :=
    tail_pair_linear_error ha hm hr (by linarith only [hs,hr])
      (eqn p hp) (eqn q hq) (fun n hn => (size p hp n hn).trans (by linarith only [bp]))
      (fun n hn => (size q hq n hn).trans (by linarith only [bq])) (diff p hp q hq)
      ⟨(graph p (fits hp)).2.1,(graph p (fits hp)).2.2,(graph q (fits hq)).2⟩ t ht
  refine ⟨b,X,⟨hm,graph⟩,?_⟩
  intro t ht r hs p hp
  have subU : ball (0 : CutoffPoint) r ⊆ U := ball_subset_ball hs
  have pn := mem_ball_zero_iff.mp hp
  have hr := (norm_nonneg p).trans pn.le
  have d := (trace_regularity_of_increments isOpen_ball (inc t ht).1 (inc t ht).2.2).1 p (subU hp)
  refine ⟨d.1,?_,?_⟩
  · have h := pair (norm_nonneg p) (pn.le.trans hs) (subU hp) zeroU le_rfl
        (show ‖(0 : CutoffPoint)‖ ≤ ‖p‖ by simp) t ht
    simpa only [hzero t ht,sub_zero,pow_two,mul_assoc] using h
  · let E (q : CutoffPoint) := X t q-linearTail b t q
    have pos := mul_nonneg (tailErrorGain_nonneg t) hr
    have lip : LipschitzOnWith (Real.toNNReal (tailErrorGain t*r)) E (ball 0 r) := by
      apply LipschitzOnWith.of_dist_le_mul
      intro x hx y hy
      rw [Real.coe_toNNReal _ pos,dist_eq_norm,dist_eq_norm]
      have h := pair hr hs (subU hx) (subU hy) (mem_ball_zero_iff.mp hx).le (mem_ball_zero_iff.mp hy).le t ht
      have he : E x-E y=(X t x-X t y)-linearTail b t (x-y) := by
        simp only [E,map_sub]; abel
      rwa [he]
    have h := norm_fderiv_le_of_lipschitzOn ℝ (isOpen_ball.mem_nhds hp) lip
    have de : HasFDerivAt E (fderiv ℝ (X t) p-linearTail b t) p :=
      d.1.sub (linearTail b t).hasFDerivAt
    rwa [de.fderiv,Real.coe_toNNReal _ pos] at h

def blockCenter : CutoffPoint := ![225503/10^39,734926/10^32]
def blockWidth : ℝ := 1/10^33
def blockSize : ℝ := 8/10^27

/-- The two binary64 coordinates obtained by reading the archived candidate
at -184, represented exactly as dyadic rationals. -/
def roundedBlockProjection : CutoffPoint :=
  ![5273168243233253 / 2^164, 2560843570307185 / 2^138]

theorem roundedBlockProjection_mem : roundedBlockProjection ∈ closedBall blockCenter blockWidth := by
  rw [mem_closedBall,dist_eq_norm]
  apply (pi_norm_le_iff_of_nonneg (by norm_num [blockWidth] : 0 ≤ blockWidth)).mpr
  intro i
  fin_cases i <;> norm_num [roundedBlockProjection,blockCenter,blockWidth,Real.norm_eq_abs]

theorem block_subset : closedBall blockCenter blockWidth ⊆ ball 0 blockSize := by
  have h : ‖blockCenter‖ ≤ (74/10^28 : ℝ) := by
    apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 74/10^28)).mpr
    intro i
    fin_cases i <;> norm_num [blockCenter,Real.norm_eq_abs]
  intro p hp
  have hp' := mem_closedBall.mp hp
  rw [dist_eq_norm] at hp'
  apply mem_ball_zero_iff.mpr
  have tri : ‖p‖ ≤ ‖p-blockCenter‖+‖blockCenter‖ := by simpa using norm_add_le (p-blockCenter) blockCenter
  unfold blockWidth at hp'
  unfold blockSize
  linarith only [tri,h,hp']

/-- Exact enclosure of the true tail and its tangent for the rational parameter
box at the relocated cutoff. Applies in particular to 0 ≤ t ≤ 16. -/
theorem base_tail_block :
    ∃ (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint), ExactTailCoordinates leftParam b X ∧
      ∀ t ≥ 0, ∀ p ∈ closedBall blockCenter blockWidth,
        HasFDerivAt (X t) (fderiv ℝ (X t) p) p ∧
        ‖X t p-linearTail b t p‖ ≤ 2/10^32 ∧
        ‖fderiv ℝ (X t) p-linearTail b t‖ ≤ 24/10^7 ∧
        (t=0 → ‖X t p-linearTail b t p‖ ≤ 13/10^36 ∧
          ‖fderiv ℝ (X t) p-linearTail b t‖ ≤ 16/10^10) := by
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  obtain ⟨b,X,g,err⟩ := tail_linearization ha
  refine ⟨b,X,g,?_⟩
  intro t ht p hp
  have h := block_subset hp
  obtain ⟨d,v,j⟩ := err t ht blockSize (by norm_num [blockSize,burntRadius]) p h
  have sq := pow_le_pow_left₀ (norm_nonneg p) (mem_ball_zero_iff.mp h).le 2
  have sv := v.trans (mul_le_mul_of_nonneg_left sq (tailErrorGain_nonneg t))
  refine ⟨d,sv.trans ((mul_le_mul_of_nonneg_right (tailErrorGain_le t) (sq_nonneg _)).trans
    (by norm_num [blockSize])),j.trans ((mul_le_mul_of_nonneg_right (tailErrorGain_le t)
    (by norm_num [blockSize] : 0 ≤ blockSize)).trans (by norm_num [blockSize])),?_⟩
  rintro rfl
  exact ⟨sv.trans (by norm_num [tailErrorGain,blockSize]),j.trans (by norm_num [tailErrorGain,blockSize])⟩

/-- The true physical cutoff has strictly positive species and diffusive flux.
The input is the error relative to the coupled linear tail at the cutoff. -/
theorem block_cutoff_species {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    {p : CutoffPoint} (hp : p ∈ closedBall blockCenter blockWidth)
    {x : ProfilePoint} (hx : x 2=p 1) (err : ‖x-linearTail b 0 p‖ ≤ 13/10^36) :
    let w := burntPoint+(b.chart burntScale_pos.ne') x
    7/10^33 ≤ w 2 ∧ w 2 ≤ 16/10^33 ∧ 6/10^36 ≤ w 3 ∧ w 3 ≤ 16/10^32 := by
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have bd := burnt_block_bounds ha hm
  have h := mem_closedBall.mp hp
  rw [dist_eq_norm] at h
  have ph := (norm_le_pi_norm (p-blockCenter) 1).trans h
  change |p 1-734926/10^32| ≤ 1/10^33 at ph
  have ph' := abs_le.mp ph
  have pl : (73/10^28:ℝ) ≤ x 2 := by rw [hx]; linarith only [ph'.1]
  have pu : x 2 ≤ (74/10^28:ℝ) := by rw [hx]; linarith only [ph'.2]
  have th := (norm_le_pi_norm (x-linearTail b 0 p) 3).trans err
  rw [linearTail_initial] at th
  change |x 3-0| ≤ 13/10^36 at th
  rw [sub_zero] at th
  have tu := abs_le.mp th
  have sumL : (7/10^27:ℝ) ≤ x 2+x 3 := by linarith only [pl,tu.1]
  have sumU : x 2+x 3 ≤ (8/10^27:ℝ) := by linarith only [pu,tu.2]
  have spL := mul_le_mul bd.mBounds.1 sumL (by norm_num) b.m_pos.le
  have spU := mul_le_mul bd.mBounds.2 sumU (by linarith only [sumL]) (by norm_num)
  have fpL := mul_le_mul bd.fuelPlus.1 pl (by norm_num) b.rp_pos.le
  have fpU := mul_le_mul bd.fuelPlus.2 pu (by linarith only [pl]) (by norm_num)
  have fn : |b.rn*x 3| ≤ 25*(13/10^36) := by
    rw [abs_mul,abs_of_neg b.rn_neg]
    exact mul_le_mul (by linarith only [bd.fuelMinus.1]) th (abs_nonneg _) (by norm_num)
  have fn' := abs_le.mp fn
  change 7/10^33 ≤ 0+1/1000000*b.m*(x 2+x 3) ∧
    0+1/1000000*b.m*(x 2+x 3) ≤ 16/10^33 ∧
    6/10^36 ≤ 0+1/1000000*(b.rp*x 2+b.rn*x 3) ∧
    0+1/1000000*(b.rp*x 2+b.rn*x 3) ≤ 16/10^32
  constructor
  · linarith only [spL]
  constructor
  · linarith only [spU]
  constructor <;> linarith only [fpL,fpU,fn'.1,fn'.2]

theorem base_cutoff_species :
    ∃ (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint), ExactTailCoordinates leftParam b X ∧
      ∀ p ∈ closedBall blockCenter blockWidth,
        ∃ w, BurntTrapped leftParam (b.chart burntScale_pos.ne') burntRadius w ∧
          (∀ t, burntCoords (b.chart burntScale_pos.ne') w (-t) = X t p) ∧
          7/10^33 ≤ w 0 2 ∧ w 0 2 ≤ 16/10^33 ∧ 6/10^36 ≤ w 0 3 ∧ w 0 3 ≤ 16/10^32 := by
  obtain ⟨b,X,g,err⟩ := base_tail_block
  refine ⟨b,X,g,?_⟩
  intro p hp
  have hb := mem_ball_zero_iff.mp (block_subset hp)
  have fits : 2*‖p‖ ≤ burntRadius := by
    unfold blockSize at hb
    unfold burntRadius
    linarith only [hb]
  obtain ⟨⟨w,hw,hx⟩,_,hf⟩ := g.2 p fits
  have v := block_cutoff_species g.1 hp hf ((err 0 le_rfl p hp).2.2.2 rfl).1
  have start : burntPoint+(b.chart burntScale_pos.ne') (X 0 p)=w 0 := by
    rw [←hx 0]
    simp [burntCoords]
  dsimp only at v
  exact ⟨w,hw,hx,start ▸ v⟩

/-- At cutoff -184, the phase is 184 units forward and the endpoint 185
units forward. The graph used in the finite equation is the one in the bound. -/
theorem block_matching_iff {b X} (g : ExactTailCoordinates leftParam b X)
    {p} (hp : p ∈ closedBall blockCenter blockWidth) {u : ℝ → ProfilePoint}
    (hu : solvesOn (fun _ => profileField leftParam) u 0 185)
    (start : u 0 = burntPoint+(b.chart burntScale_pos.ne') (X 0 p))
    (small : tailEnergy (freshCoordinates (u 185)) ≤ (1/2000:ℝ)^2) :
    phaseResidual (u 184) (u 185) = 0 ↔
      ∃ w : ℝ → ProfilePoint, EqOn w u (Icc 0 185) ∧
        (∀ t, HasDerivAt w (profileField leftParam (w t)) t) ∧
        Tendsto w atBot (𝓝 burntPoint) ∧ Tendsto w atTop (𝓝 freshPoint) ∧
        w 184 0=marker ∧ ∀ t ≥ 185, w t 1 ≤ ignitionTemp := by
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have hb := mem_ball_zero_iff.mp (block_subset hp)
  have fits : 2*‖p‖ ≤ burntRadius := by
    unfold blockSize at hb
    unfold burntRadius
    linarith only [hb]
  obtain ⟨⟨w,hw,hx⟩,hg,hf⟩ := g.2 p fits
  exact finite_phase_matching_iff (G := X 0) ha g.1 fits
    ⟨⟨w,hw,by simpa using hx 0⟩,hg,hf⟩ hu start (by constructor <;> norm_num) small

end HopfSpec
