import Round2hTaylorPhysical
import Round2hFlowLinear
import QuadraticEulerChain

noncomputable section
open Set Finset
open scoped ContDiff
namespace HopfSpec.Round2hTaylor
open MovingTaylor

abbrev Box := Fin 4 → QInterval
def boxSet (B : Box) : Set ProfilePoint := {x | ∀ i, encloses (B i) (x i)}
def inlet (a : Table) : Box := fun i => a.x i 0
def fromZero (h : ℚ) : QInterval := ⟨(0,max 0 h),le_max_left ..⟩
def tubeCheck (p : Parameters) (a b : Table) (h : ℚ) : Bool :=
  decide (0 < (boxAdd p.vol (b.x 0 0)).fst ∧ 0 < (boxAdd p.gap (b.x 1 0)).fst ∧
    ∀ i, containedCheck (a.x i 0) (b.x i 0) = true ∧
      containedCheck (boxAdd (a.x i 0) (boxMul (fromZero h) (rhsBox p b.x b.b 0 i))) (b.x i 0) = true)
def endBox (a b : Table) (n : ℕ) : Box := fun i => boxAdd (sums (a.x i) (n+1)) (b.x i (n+1))
def endCheck (a b : Table) (out : Box) (n : ℕ) :=
  decide (∀ i, containedCheck (endBox a b n i) (out i) = true)

private theorem set_eq (B : Box) :
    boxSet B = Icc (fun i => ((B i).fst:ℝ)) (fun i => ((B i).snd:ℝ)) := by
  ext x
  exact ⟨fun h => ⟨fun i => (h i).1,fun i => (h i).2⟩,fun h i => ⟨h.1 i,h.2 i⟩⟩

private theorem zero_slope {p b m k} (hp : Valid p) (hb : initialCheck p b m k=true)
    {w} (hw : w∈boxSet (inlet b)) (i : Fin 4) : encloses (rhsBox p b.x b.b 0 i) (MovingField.rhs w i) := by
  simp only [initialCheck,Bool.and_eq_true] at hb
  have r := reciprocalCheck_sound hb.1.2 (boxAdd_sound hp.gap (hw 1))
  have be := expCheck_sound hb.2 (boxMul_sound (point_ok (-(5/2))) r)
  have burn : encloses (b.b 0) (MovingField.burn w) := by
    convert be using 1
    unfold MovingField.burn MovingChart.gap constantGap leftParam
    push_cast
    ring_nf
  have hx (j : Fin 4) (l : ℕ) (hl : l≤0) : encloses (b.x j l) (w j) := Nat.eq_zero_of_le_zero hl ▸ hw j
  have hz (l : ℕ) (hl : l≤0) : encloses (b.b l) (MovingField.burn w) := Nat.eq_zero_of_le_zero hl ▸ burn
  have ev := rhsBox_ok (x:=fun j _ => w j) (b:=fun _ => MovingField.burn w) hp 0 hx hz i
  convert ev using 1
  fin_cases i <;> simp [rhsSeries,convolution,MovingField.rhs,MovingField.energy] <;> ring

private theorem sum_ends (F : ℕ → QInterval) (n : ℕ) :
    ((sums F n).fst:ℝ) = ∑ j∈range n, ((F j).fst:ℝ) ∧
    ((sums F n).snd:ℝ) = ∑ j∈range n, ((F j).snd:ℝ) := by
  induction n with
  | zero => simp [sums,point]
  | succ n ih => simp [sums,boxAdd,sum_range_succ,ih.1,ih.2]

/-- The low-order coefficients use the entrance; only the highest order
    uses the entire Picard rectangle. Both bound the same exact solution. -/
theorem sharp_endpoint {a b : Table} {out : Box} {h : ℚ} (hh : 0<(h:ℝ)) {n : ℕ}
    {u : ℝ → ProfilePoint}
    (smooth : ∀ i, ContDiffOn ℝ ∞ (fun t => u t i) (Icc 0 (h:ℝ)))
    (low : ∀ j≤n, ∀ i, encloses (a.x i j) (stateSeries h 0 u i j))
    (high : ∀ t∈Ioo 0 (h:ℝ), ∀ i, encloses (b.x i (n+1)) (stateSeries h t u i (n+1)))
    (exitBox : endCheck a b out n=true) : u h∈boxSet out := by
  have hc : ∀ i, containedCheck (endBox a b n i) (out i)=true := of_decide_eq_true exitBox
  intro i
  apply containedCheck_sound (hc i)
  let C := fun j => if j=n+1 then b.x i j else a.x i j
  have near (j : ℕ) (hj : j≤n) : C j=a.x i j := if_neg (by omega)
  have result := endpoint_enclosure (n:=n) (f:=fun t => u t i) hh
    ((smooth i).of_le (WithTop.coe_le_coe.mpr le_top))
    (((smooth i).differentiableOn_iteratedDerivWithin (m:=n)
      (WithTop.coe_lt_coe.mpr (ENat.coe_lt_top n)) (uniqueDiffOn_Icc hh)).mono Ioo_subset_Icc_self)
    (fun j => ((C j).fst:ℝ)) (fun j => ((C j).snd:ℝ))
    (fun j hj => by change encloses (C j) _; rw [near j hj]; exact low j hj i)
    (fun t ht => by simpa only [C,if_pos rfl] using high t ht i)
  have eqL := sum_congr (rfl : range (n+1) = _) (fun j hj =>
    congrArg (fun z : QInterval => (z.fst:ℝ)) (near j (Nat.le_of_lt_succ (mem_range.mp hj))))
  have eqU := sum_congr (rfl : range (n+1) = _) (fun j hj =>
    congrArg (fun z : QInterval => (z.snd:ℝ)) (near j (Nat.le_of_lt_succ (mem_range.mp hj))))
  obtain ⟨lower,upper⟩ := sum_ends (a.x i) (n+1)
  change _ ≤ _ ∧ _ ≤ _ at result
  rw [sum_range_succ (n:=n+1),sum_range_succ (n:=n+1),eqL,eqU,←lower,←upper] at result
  simpa only [endBox,encloses,boxAdd,Rat.cast_add,C,if_pos rfl] using result

theorem certified_passage {p : Parameters} (hp : Valid p) {a b : Table} {out : Box}
    {h : ℚ} (hh : 0<(h:ℝ)) {m k n : ℕ}
    (ca : check p a h m k n=true) (cb : check p b h m k (n+1)=true)
    (tc : tubeCheck p a b h=true) (ec : endCheck a b out n=true) :
    CoarseEuler.passage h (boxSet (inlet a)) (boxSet out) := by
  obtain ⟨vpos,gpos,inc⟩ := of_decide_eq_true tc
  have baseCheck := cb
  simp only [check,Bool.and_eq_true] at baseCheck
  have b0 := baseCheck.1
  let B := boxSet (inlet b)
  have warm {w} (hw : w∈B) : CoarseEuler.admissible w := by
    have v := boxAdd_sound hp.vol (hw 0)
    have g := boxAdd_sound hp.gap (hw 1)
    refine ⟨(Rat.cast_pos.mpr vpos).trans_le v.1,?_⟩
    have z := (Rat.cast_pos (K:=ℝ)).mpr gpos |>.trans_le g.1
    unfold MovingChart.gap
    unfold constantGap at z
    linarith only [z]
  intro x hx
  have xb : x∈B := fun i => containedCheck_sound (inc i).1 (hx i)
  have tube (z) (hz : z∈B) (t) (ht : t∈Icc 0 (h:ℝ)) : x+t • MovingField.rhs z∈B := by
    have dt : encloses (fromZero h) t := by
      simpa [fromZero,encloses,max_eq_right (Rat.cast_pos.mp hh).le] using ht
    exact fun i => containedCheck_sound (inc i).2 (boxAdd_sound (hx i) (boxMul_sound dt (zero_slope hp b0 hz i)))
  have sm z (hz : z∈B) := MovingField.rhs_smooth (warm hz).2
  have compact : IsCompact B := by rw [show B=boxSet (inlet b) from rfl,set_eq]; exact isCompact_Icc
  have cv : Convex ℝ B := by rw [show B=boxSet (inlet b) from rfl,set_eq]; exact convex_Icc _ _
  have cont : ContinuousOn (fderiv ℝ MovingField.rhs) B := fun z hz =>
    ((sm z hz).fderiv_right (m:=1) (WithTop.coe_le_coe.mpr le_top)).continuousAt.continuousWithinAt
  obtain ⟨K,hK⟩ := compact.exists_bound_of_continuousOn cont
  obtain ⟨M,hM⟩ := compact.exists_bound_of_continuousOn
    (show ContinuousOn MovingField.rhs B from fun z hz => (sm z hz).continuousAt.continuousWithinAt)
  have lip := cv.lipschitzOnWith_of_nnnorm_hasFDerivWithin_le
    (fun z hz => ((sm z hz).differentiableAt (by simp)).hasFDerivAt.hasFDerivWithinAt)
    (fun z hz => NNReal.coe_le_coe.mp ((hK z hz).trans (Real.le_coe_toNNReal K)))
  rw [show B=boxSet (inlet b) from rfl,set_eq] at lip hM tube xb
  obtain ⟨u,ui,dr,stay⟩ := QuadraticPicardBox.exists_solution hh.le xb lip hM tube
  rw [←set_eq] at stay
  have dom t ht := warm (stay t ht)
  have ode : solvesOn (fun _ => baseField) u 0 h := by
    intro t ht
    simpa only [←MovingField.rhs_physical (dom t ht).1 (dom t ht).2] using dr t ht
  have s := contDiffOn_pi.mp (MovingField.physical_solution_smooth hh ode dom)
  refine ⟨u,ui,ode,dom,sharp_endpoint hh s ?_ ?_ ec⟩
  · intro j hj
    exact (check_sound hp ca hh (left_mem_Icc.mpr hh.le) (ui ▸ hx) s ode
      (fun t ht => (dom t ht).1) (fun t ht => (dom t ht).2) j hj).x
  · intro t ht
    have g := Ioo_subset_Icc_self ht
    exact (check_sound hp cb hh g (stay t g) s ode (fun z hz => (dom z hz).1)
      (fun z hz => (dom z hz).2) _ le_rfl).x

#print axioms sharp_endpoint
#print axioms certified_passage
end HopfSpec.Round2hTaylor
