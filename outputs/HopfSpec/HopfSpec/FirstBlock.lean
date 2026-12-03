import HopfSpec.FirstBlockField
import HopfSpec.UnitVariation
noncomputable section
open Set Metric
open scoped NNReal Topology
namespace HopfSpec

abbrev CutoffOperator := CutoffPoint →L[ℝ] ProfilePoint

/-- Physical-coordinate linear reference at forward distance s from -184. -/
def firstBlockReference (b : SaddleBlocks) (s : ℝ) : CutoffOperator :=
  (b.chart burntScale_pos.ne').toContinuousLinearMap.comp (linearTail b (-s))

theorem firstBlockReference_deriv {b : SaddleBlocks} (hm : b.matrix=burntJacobian leftParam)
    (p : CutoffPoint) (s : ℝ) :
    HasDerivAt (fun t => firstBlockReference b t p) (baseMatrix (firstBlockReference b s p)) s := by
  let e := (b.chart burntScale_pos.ne').toContinuousLinearMap
  have d := e.hasFDerivAt.comp_hasDerivAt s
    ((linearTail_deriv b p (-s)).scomp s (hasDerivAt_id s).neg)
  have lin (v : ProfilePoint) : baseMatrix (e v)=e (modalPart b.speeds v + tailCoupling b v) := by
    change fderiv ℝ (profileField leftParam) burntPoint (b.chart burntScale_pos.ne' v)=_
    rw [burntJacobian_derivative,←hm,b.conjugacy burntScale_pos.ne']
    rfl
  change HasDerivAt (fun t => e (linearTail b (-t) p)) (baseMatrix (e (linearTail b (-s) p))) s
  rw [lin]
  simpa only [Function.comp_def,id_eq,neg_smul,one_smul,neg_neg] using d

private theorem slope_bound {b : SaddleBlocks} (bd : BurntBlockBounds b) :
    |stableGasSlope b| ≤ 1/10000 := by
  have ng : 2 ≤ b.gp-b.gn := by linarith only [bd.gasPlus.1,bd.gasMinus.2]
  have nr : 1 ≤ b.rp-b.gn := by linarith only [b.rp_pos,bd.gasMinus.2]
  have ratio : |b.H/(b.gp-b.gn)| ≤ 2 := by
    rw [abs_div,abs_of_pos (by linarith only [ng] : 0 < b.gp-b.gn),div_le_iff₀ (by linarith only [ng])]
    linarith only [bd.hBound,ng]
  have h : |b.m+b.rp| ≤ 22 := by rw [abs_of_pos (add_pos b.m_pos b.rp_pos)]; linarith only [bd.mBounds.2,bd.fuelPlus.2]
  unfold stableGasSlope fuelGasGain
  rw [abs_div,abs_neg,abs_of_pos (by linarith only [nr] : 0 < b.rp-b.gn),
    div_le_iff₀ (by linarith only [nr]),abs_mul,abs_mul,abs_of_pos burntScale_pos]
  have d := mul_le_mul (mul_le_mul_of_nonneg_left ratio burntScale_pos.le) h (abs_nonneg _) (by norm_num [burntScale])
  unfold burntScale at d ⊢
  linarith only [d,nr]

private theorem reference_entry {b : SaddleBlocks} (bd : BurntBlockBounds b) {p : CutoffPoint}
    (hp : p ∈ closedBall blockCenter blockWidth) :
    ‖firstBlockReference b 0 p‖ ≤ 9/10^29 ∧ ‖linearTail b 0‖ ≤ 1 := by
  have ps := (mem_ball_zero_iff.mp (block_subset hp)).le
  have p1 := (norm_le_pi_norm p 1).trans ps
  change |p 1| ≤ 8/10^27 at p1
  have d := mem_closedBall.mp hp
  rw [dist_eq_norm] at d
  have v := (norm_le_pi_norm (p-blockCenter) 0).trans d
  change |p 0-225503/10^39| ≤ 1/10^33 at v
  have p0 : |p 0| ≤ 2/10^33 := abs_le.mpr (by constructor <;> linarith only [(abs_le.mp v).1,(abs_le.mp v).2])
  have bs := slope_bound bd
  have h1 : |stableGasSlope b*p 1| ≤ (1/10000)*(8/10^27) := by
    rw [abs_mul]; exact mul_le_mul bs p1 (abs_nonneg _) (by norm_num)
  constructor
  · change ‖b.chart burntScale_pos.ne' (linearTail b (-0) p)‖ ≤ _
    rw [neg_zero,linearTail_initial]
    apply (pi_norm_le_iff_of_nonneg (by norm_num : (0:ℝ) ≤ 9/10^29)).mpr
    intro i
    fin_cases i
    · change |b.B*(p 0+stableGasSlope b*p 1)| ≤ _
      rw [bd.bEq,abs_mul]; norm_num
      linarith only [abs_add_le (p 0) (stableGasSlope b*p 1),p0,h1]
    · change |(b.gp-b.A)*p 0+(b.gn-b.A)*(stableGasSlope b*p 1)| ≤ _
      have aa : |b.gp-b.A| ≤ 41 := abs_le.mpr (by constructor <;> linarith only [bd.gasPlus.1,bd.gasPlus.2,bd.aBounds.1,bd.aBounds.2])
      have an : |b.gn-b.A| ≤ 41 := abs_le.mpr (by constructor <;> linarith only [bd.gasMinus.1,bd.gasMinus.2,bd.aBounds.1,bd.aBounds.2])
      refine (abs_add_le _ _).trans ?_
      rw [abs_mul,abs_mul]
      exact (add_le_add (mul_le_mul aa p0 (abs_nonneg _) (by norm_num))
        (mul_le_mul an h1 (abs_nonneg _) (by norm_num))).trans (by norm_num)
    · change |burntScale*b.m*(p 1+0)| ≤ _
      rw [add_zero,abs_mul,abs_mul,abs_of_pos burntScale_pos,abs_of_pos b.m_pos]
      exact (mul_le_mul (mul_le_mul_of_nonneg_left bd.mBounds.2 burntScale_pos.le)
        p1 (abs_nonneg _) (by norm_num [burntScale])).trans (by norm_num [burntScale])
    · change |burntScale*(b.rp*p 1+b.rn*0)| ≤ _
      rw [mul_zero,add_zero,abs_mul,abs_mul,abs_of_pos burntScale_pos,abs_of_pos b.rp_pos]
      exact (mul_le_mul_of_nonneg_left (mul_le_mul bd.fuelPlus.2 p1 (abs_nonneg _) (by norm_num))
        burntScale_pos.le).trans (by norm_num [burntScale])
  · apply ContinuousLinearMap.opNorm_le_bound _ zero_le_one
    intro q
    rw [one_mul,linearTail_initial]
    apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
    intro i
    fin_cases i
    · exact norm_le_pi_norm q 0
    · change |stableGasSlope b*q 1| ≤ _
      rw [abs_mul]; exact (mul_le_mul_of_nonneg_right (bs.trans (by norm_num : (1/10000:ℝ) ≤ 1))
        (abs_nonneg _)).trans (by simpa using norm_le_pi_norm q 1)
    · exact norm_le_pi_norm q 1
    · exact (show ‖(0:ℝ)‖ ≤ ‖q‖ by simp)

private theorem base_forward_flow :
    ∃ U : ℝ → ProfilePoint → ProfilePoint, (∀ x, U 0 x=x) ∧
      ∀ x, ‖x‖ ≤ 1/10^28 →
        solvesOn (fun _ => baseField) (fun t => U t x) 0 1 ∧
        (∀ t ∈ unitSegment, ‖U t x‖ ≤ 3/10^21) ∧
        ∃ V : ℝ → StateOperator, V 0=ContinuousLinearMap.id ℝ ProfilePoint ∧
          (∀ t ∈ unitSegment, HasFDerivAt (U t) (V t) x ∧ ‖V t‖ ≤ 30000000) ∧
          ∀ h, solvesOn (fun t v => fderiv ℝ baseField (U t x) v) (fun t => V t h) 0 1 := by
  let R := flowRadius/2
  have hr : 0 ≤ R := by norm_num [R,flowRadius]
  obtain ⟨U,init,pair,size,sol⟩ := unit_flow (F := fun _ => baseField) (K := 17) hr
    (fun _ _ => baseField_lip.mono (closedBall_subset_closedBall (by norm_num [R,flowRadius])))
    (fun _ _ => continuousOn_const) (fun _ _ => baseField_zero)
  obtain ⟨bd,H,lip⟩ := baseField_derivatives
  refine ⟨U,init,?_⟩
  intro x hx
  have small := mul_le_mul exp17_bound hx (norm_nonneg x) (by norm_num)
  have sx : Real.exp 17*‖x‖ < R := small.trans_lt (by norm_num [R,flowRadius])
  have expbd t (ht : t ∈ unitSegment) : Real.exp (17*t) ≤ Real.exp 17 := Real.exp_le_exp.mpr (by linarith only [ht.2])
  obtain ⟨V,v0,der,veq⟩ := unit_flow_differential init pair size sol
    (fun z hz => (bd z hz).1) (fun z hz => (bd z hz).2) lip sx
  refine ⟨sol x sx.le,?_,V,v0,fun t ht => ⟨(der t ht).1,((der t ht).2.trans (expbd t ht)).trans exp17_bound⟩,veq⟩
  intro t ht
  exact (size t ht x).trans ((mul_le_mul_of_nonneg_right (expbd t ht) (norm_nonneg x)).trans (small.trans (by norm_num)))

private theorem translated_jacobian {x : ProfilePoint} (hx : ‖x‖ ≤ 3/10^21) :
    fderiv ℝ baseField x=fderiv ℝ (profileField leftParam) (burntPoint+x) := by
  have b i := abs_le.mp ((norm_le_pi_norm x i).trans hx)
  have v : 0 < (burntPoint+x) 0 := by change 0 < zndVolume 0+x 0; linarith only [burntVolume_certified.1,(b 0).1]
  have t : ignitionTemp < (burntPoint+x) 1 := by
    change ignitionTemp < zndTemperature 0+x 1; unfold ignitionTemp; linarith only [burntTemperature_certified.1,(b 1).1]
  have d := ((field_hot_smooth leftParam v t).differentiableAt (by norm_num)).hasFDerivAt.comp x
    ((hasFDerivAt_id x).const_add burntPoint)
  simpa [Function.comp_def,baseField] using d.fderiv

/-- Forward propagation of the actual tail on the full unit interval. The
two sensitivities differentiate the physical state in the original input
coordinates and satisfy its variational equation. -/
theorem base_first_forward_block_with_cutoff :
    ∃ (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
      (u : ℝ → CutoffPoint → ProfilePoint), ExactTailCoordinates leftParam b X ∧
      ∀ p ∈ closedBall blockCenter blockWidth,
        ‖X 0 p-linearTail b 0 p‖ ≤ 13/10^36 ∧
        u 0 p=burntPoint+(b.chart burntScale_pos.ne') (X 0 p) ∧
        solvesOn (fun _ => profileField leftParam) (fun s => u s p) 0 1 ∧
        (∀ h, solvesOn (fun s v => fderiv ℝ (profileField leftParam) (u s p) v)
          (fun s => fderiv ℝ (u s) p h) 0 1) ∧
        ∀ s ∈ unitSegment,
          HasFDerivAt (u s) (fderiv ℝ (u s) p) p ∧
          ‖u s p-burntPoint‖ ≤ 3/10^21 ∧
          ‖(u s p-burntPoint)-firstBlockReference b s p‖ ≤ 4/10^26 ∧
          ‖fderiv ℝ (u s) p-firstBlockReference b s‖ ≤ 11 ∧
          7/10^33 ≤ u s p 2 ∧ 6/10^36 ≤ Real.exp (2*s)*u s p 3 := by
  obtain ⟨b,X,graph,tail⟩ := base_tail_block
  have ha : leftParam ∈ Icc leftParam rightParam := ⟨le_rfl,by norm_num [leftParam,rightParam]⟩
  have bd := burnt_block_bounds ha graph.1
  let e := (b.chart burntScale_pos.ne').toContinuousLinearMap
  have eb : ‖e‖ ≤ 100 := (burnt_chart_constants bd).2.2.1
  let entry (p : CutoffPoint) := e (X 0 p)
  obtain ⟨U,init,flow⟩ := base_forward_flow
  let u s p := burntPoint+U s (entry p)
  refine ⟨b,X,u,graph,?_⟩
  intro p hp
  obtain ⟨dx,_,_,cut⟩ := tail 0 le_rfl p hp
  obtain ⟨err,jerr⟩ := cut rfl
  obtain ⟨ref0,lin0⟩ := reference_entry bd hp
  have en : ‖entry p-firstBlockReference b 0 p‖ ≤ 13/10^34 := by
    change ‖e (X 0 p)-e (linearTail b (-0) p)‖ ≤ _
    rw [neg_zero,←map_sub]
    exact (e.le_opNorm _).trans ((mul_le_mul eb err (norm_nonneg _) (by norm_num)).trans (by norm_num))
  have es : ‖entry p‖ ≤ 1/10^28 := by
    have tri := norm_add_le (entry p-firstBlockReference b 0 p) (firstBlockReference b 0 p)
    rw [sub_add_cancel] at tri; linarith only [tri,en,ref0]
  let D := e.comp (fderiv ℝ (X 0) p)
  have ed : HasFDerivAt entry D p := e.hasFDerivAt.comp p dx
  have ebD : ‖D-firstBlockReference b 0‖ ≤ 16/10^8 := by
    change ‖e.comp _-e.comp (linearTail b (-0))‖ ≤ _
    rw [neg_zero,←ContinuousLinearMap.comp_sub]
    exact (ContinuousLinearMap.opNorm_comp_le _ _).trans
      ((mul_le_mul eb jerr (norm_nonneg _) (by norm_num)).trans (by norm_num))
  have db : ‖D‖ ≤ 200 := by
    have r : ‖firstBlockReference b 0‖ ≤ 100 := by
      change ‖e.comp (linearTail b (-0))‖ ≤ _
      rw [neg_zero]; exact (ContinuousLinearMap.opNorm_comp_le _ _).trans
        ((mul_le_mul eb lin0 (norm_nonneg _) (by norm_num)).trans (by norm_num))
    have tri := norm_add_le (D-firstBlockReference b 0) (firstBlockReference b 0)
    rw [sub_add_cancel] at tri; linarith only [tri,r,ebD]
  obtain ⟨ds,size,V,v0,vder,veq⟩ := flow (entry p) es
  let y s := U s (entry p)
  let S (s : ℝ) := (V s).comp D
  have du s (hs : s ∈ unitSegment) : HasFDerivAt (u s) (S s) p :=
    (((vder s hs).1.comp p ed).const_add burntPoint)
  have sens s (hs : s ∈ unitSegment) : ‖S s‖ ≤ 6000000000 :=
    (ContinuousLinearMap.opNorm_comp_le _ _).trans
      ((mul_le_mul (vder s hs).2 db (norm_nonneg _) (by norm_num)).trans (by norm_num))
  have ode : solvesOn (fun _ => profileField leftParam) (fun s => u s p) 0 1 :=
    fun t ht => (ds t ht).const_add burntPoint
  have fits : 2*‖p‖ ≤ burntRadius := by
    have h := mem_ball_zero_iff.mp (block_subset hp)
    unfold burntRadius; unfold blockSize at h; linarith only [h]
  have cutphys := block_cutoff_species graph.1 hp (graph.2 p fits).2.2 err
  have start : u 0 p=burntPoint+(b.chart burntScale_pos.ne') (X 0 p) := by simp [u,entry,e,init]
  dsimp only at cutphys
  rw [←start] at cutphys
  have zs {s : ℝ} (hs : s ∈ unitSegment) := firstBlock_species ode
    (fun r hr => by simpa [u] using size r hr)
    (lt_of_lt_of_le (by norm_num) cutphys.1) (lt_of_lt_of_le (by norm_num) cutphys.2.2.1) hs
  refine ⟨err,start,ode,?_,?_⟩
  · intro h t ht
    have d := veq (D h) t ht
    dsimp only at d
    rw [translated_jacobian (size t ht)] at d
    change HasDerivWithinAt (fun s => fderiv ℝ (u s) p h)
      (fderiv ℝ (profileField leftParam) (u t p) (fderiv ℝ (u t) p h)) unitSegment t
    rw [(du t ht).fderiv]
    exact d.congr_of_mem (fun s hs => DFunLike.congr_fun (du s hs).fderiv h) ht
  · intro t ht
    have ref (s : ℝ) (h : CutoffPoint) := firstBlockReference_deriv graph.1 h s
    have ys (s : ℝ) : u s p-burntPoint=y s := by simp [u,y]
    refine ⟨(du t ht).differentiableAt.hasFDerivAt,ys t ▸ size t ht,?_,?_,
      cutphys.1.trans (zs ht).1,cutphys.2.2.1.trans (zs ht).2⟩
    · rw [ys t]
      let z s := y s-firstBlockReference b s p
      have d s (hs : s ∈ unitSegment) := (ds s hs).sub (ref s p).hasDerivWithinAt
      have f s (hs : s ∈ unitSegment) :
          ‖baseField (y s)-baseMatrix (firstBlockReference b s p)‖ ≤
          17*‖z s‖+(31/10^18)*(3/10^21) := by
        have eq : baseField (y s)-baseMatrix (firstBlockReference b s p) =
            baseMatrix (z s)+(baseField (y s)-baseMatrix (y s)) := by simp only [z,map_sub]; abel
        rw [eq]
        refine (norm_add_le _ _).trans (add_le_add ((baseMatrix.le_opNorm _).trans
          (mul_le_mul_of_nonneg_right (baseMatrix_bound.trans (by norm_num)) (norm_nonneg _))) ?_)
        exact (firstBlock_remainder (size s hs)).1.trans (mul_le_mul_of_nonneg_left (size s hs) (by norm_num))
      have h := unit_defect (z := z) (K := 17) (by norm_num) (by norm_num) d f ht
      have h0 : ‖z 0‖ ≤ 13/10^34 := by simpa [z,y,init] using en
      exact h.trans ((mul_le_mul exp17_bound (add_le_add_right h0 _) (by positivity) (by norm_num)).trans (by norm_num))
    · rw [(du t ht).fderiv]
      apply ContinuousLinearMap.opNorm_le_bound _ (by norm_num)
      intro h
      let z s := S s h-firstBlockReference b s h
      let A s := fderiv ℝ baseField (y s)
      have d s (hs : s ∈ unitSegment) := (veq (D h) s hs).sub (ref s h).hasDerivWithinAt
      have f s (hs : s ∈ unitSegment) :
          ‖A s (S s h)-baseMatrix (firstBlockReference b s h)‖ ≤
          17*‖z s‖+((31/10^18)*6000000000)*‖h‖ := by
        have eq : A s (S s h)-baseMatrix (firstBlockReference b s h) =
            baseMatrix (z s)+(A s-baseMatrix) (S s h) := by
          simp only [z,map_sub,ContinuousLinearMap.sub_apply]; abel
        rw [eq]
        have sb := ((S s).le_opNorm h).trans (mul_le_mul_of_nonneg_right (sens s hs) (norm_nonneg _))
        have rem := ((A s-baseMatrix).le_opNorm (S s h)).trans
          (mul_le_mul (firstBlock_remainder (size s hs)).2 sb (norm_nonneg _) (by norm_num))
        rw [←mul_assoc] at rem
        exact (norm_add_le _ _).trans (add_le_add ((baseMatrix.le_opNorm _).trans
          (mul_le_mul_of_nonneg_right (baseMatrix_bound.trans (by norm_num)) (norm_nonneg _))) rem)
      have est := unit_defect (z := z) (K := 17) (by norm_num) (by positivity) d f ht
      have start : ‖z 0‖ ≤ (16/10^8)*‖h‖ := by
        simpa [z,S,v0] using ((D-firstBlockReference b 0).le_opNorm h).trans
          (mul_le_mul_of_nonneg_right ebD (norm_nonneg h))
      exact est.trans ((mul_le_mul exp17_bound (add_le_add_right start _) (by positivity) (by norm_num)).trans
        (by nlinarith only [norm_nonneg h]))

theorem base_first_forward_block :
    ∃ (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
      (u : ℝ → CutoffPoint → ProfilePoint), ExactTailCoordinates leftParam b X ∧
      ∀ p ∈ closedBall blockCenter blockWidth,
        u 0 p=burntPoint+(b.chart burntScale_pos.ne') (X 0 p) ∧
        solvesOn (fun _ => profileField leftParam) (fun s => u s p) 0 1 ∧
        (∀ h, solvesOn (fun s v => fderiv ℝ (profileField leftParam) (u s p) v)
          (fun s => fderiv ℝ (u s) p h) 0 1) ∧
        ∀ s ∈ unitSegment,
          HasFDerivAt (u s) (fderiv ℝ (u s) p) p ∧
          ‖u s p-burntPoint‖ ≤ 3/10^21 ∧
          ‖(u s p-burntPoint)-firstBlockReference b s p‖ ≤ 4/10^26 ∧
          ‖fderiv ℝ (u s) p-firstBlockReference b s‖ ≤ 11 ∧
          7/10^33 ≤ u s p 2 ∧ 6/10^36 ≤ Real.exp (2*s)*u s p 3 := by
  obtain ⟨b,X,u,g,cert⟩ := base_first_forward_block_with_cutoff
  exact ⟨b,X,u,g,fun p hp => (cert p hp).2⟩

/-- After subtracting the linear prediction for a change of input, the
remaining parameter spread is bounded independently of the common center error. -/
theorem base_first_block_spread :
    ∃ (b : SaddleBlocks) (X : ℝ → CutoffPoint → ProfilePoint)
      (u : ℝ → CutoffPoint → ProfilePoint), ExactTailCoordinates leftParam b X ∧
      (∀ p ∈ closedBall blockCenter blockWidth,
        u 0 p=burntPoint+(b.chart burntScale_pos.ne') (X 0 p) ∧
        solvesOn (fun _ => profileField leftParam) (fun s => u s p) 0 1) ∧
      ∀ s ∈ unitSegment, ∀ p ∈ closedBall blockCenter blockWidth,
        ‖(u s p-u s blockCenter)-firstBlockReference b s (p-blockCenter)‖ ≤ 11*blockWidth := by
  obtain ⟨b,X,u,g,cert⟩ := base_first_forward_block
  refine ⟨b,X,u,g,fun p hp => ⟨(cert p hp).1,(cert p hp).2.1⟩,?_⟩
  intro s hs p hp
  let L := firstBlockReference b s
  let E q := u s q-L q
  have h q (hq : q ∈ closedBall blockCenter blockWidth) := (cert q hq).2.2.2 s hs
  have lip : LipschitzOnWith 11 E (closedBall blockCenter blockWidth) :=
    (convex_closedBall _ _).lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
      (fun q hq => ((h q hq).1.sub L.hasFDerivAt).hasFDerivWithinAt)
      (fun q hq => NNReal.coe_le_coe.mp (h q hq).2.2.2.1)
  have c : blockCenter ∈ closedBall blockCenter blockWidth := mem_closedBall_self (by norm_num [blockWidth])
  have d := (lip.dist_le_mul p hp blockCenter c).trans
    (mul_le_mul_of_nonneg_left (mem_closedBall.mp hp) (by norm_num))
  rw [dist_eq_norm] at d
  have e : E p-E blockCenter=(u s p-u s blockCenter)-L (p-blockCenter) := by simp only [E,map_sub]; abel
  rwa [e] at d

end HopfSpec
