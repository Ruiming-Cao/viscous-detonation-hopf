import QuadraticBudgetCenters

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticBudget
open FrozenMatching LeftArc.WeightedBatch

def toZeroArc (i : Fin 256) : Fin 324 := ⟨64+i.val,by have := i.isLt; omega⟩
def toZeroSource (i : Fin 256) (k : Fin 4) : Row :=
  ⟨1666+4*i.val+k.val,by have := i.isLt; have := k.isLt; omega⟩

/-- Center mismatch of the fixed quadratic reference alone on the 256 arcs ending at zero. -/
def toZeroReferenceCost (q : Row) : ℝ :=
  (∑ i : Fin 256, ∑ k : Fin 4, |(entry q (toZeroSource i k):ℝ)| * |reference (toZeroArc i) k|) /
    (rowWeight q:ℝ)

private theorem witness (q : Row) (i : Fin 256) (k : Fin 4) (b : ℕ)
    (proof : (b:ℚ)*rowWeight q < |entry q (toZeroSource i k)| * |rationalReference (toZeroArc i) k|) :
    (b:ℝ) < toZeroReferenceCost q := by
  have wp : 0 < (rowWeight q:ℝ) := by exact_mod_cast rowWeight_pos q
  apply (lt_div_iff₀ wp).mpr
  have fixed : (b:ℝ)*(rowWeight q:ℝ) <
      |(entry q (toZeroSource i k):ℝ)| * |reference (toZeroArc i) k| := by
    rw [reference_cast]; exact_mod_cast proof
  apply fixed.trans_le
  have hk := Finset.single_le_sum (f:=fun l : Fin 4 =>
      |(entry q (toZeroSource i l):ℝ)| * |reference (toZeroArc i) l|)
      (fun _ _ => mul_nonneg (abs_nonneg _) (abs_nonneg _)) (Finset.mem_univ k)
  apply hk.trans
  exact Finset.single_le_sum (f:=fun j : Fin 256 => ∑ l : Fin 4,
    |(entry q (toZeroSource j l):ℝ)| * |reference (toZeroArc j) l|)
    (fun _ _ => Finset.sum_nonneg (fun _ _ => mul_nonneg (abs_nonneg _) (abs_nonneg _)))
    (Finset.mem_univ i)

set_option maxRecDepth 20000
set_option maxHeartbeats 2000000
/-- The volume mismatch on arc 556 alone crosses a unit budget in row 2229. -/
theorem toZero_reference_exceeds_one : 1 < toZeroReferenceCost 2229 := by
  simpa only [Nat.cast_one] using witness 2229 140 0 1 (by decide +kernel)

/-- On the final arc ending at zero, a single component exceeds 4.9 billion. -/
theorem toZero_last_arc_obstruction : 4900000000 < toZeroReferenceCost 2506 :=
  witness 2506 255 3 4900000000 (by decide +kernel)

private theorem entrance_table : ∀ j : Fin 257,
    let n : Fin 325 := ⟨64+j.val, by have := j.isLt; omega⟩
    (-15/100:ℚ) ≤ TransitionNodes.raw n 0 ∧ (-675/1000:ℚ) ≤ TransitionNodes.raw n 1 := by
  decide +kernel

private theorem coord_bound (j : Fin 257) :
    let n : Fin 325 := ⟨64+j.val,by have := j.isLt; omega⟩
    (-15/100:ℝ) ≤ TransitionNodes.center n 0 ∧ (-675/1000:ℝ) ≤ TransitionNodes.center n 1 := by
  obtain ⟨a,b⟩ := entrance_table j
  constructor
  · simpa only [TransitionNodes.center,Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] using
      (Rat.cast_le (K:=ℝ)).mpr a
  · simpa only [TransitionNodes.center,Rat.cast_div,Rat.cast_neg,Rat.cast_ofNat] using
      (Rat.cast_le (K:=ℝ)).mpr b

/-- On every affine segment of the frozen candidate up to zero, a radius 0.01
    perturbation stays on the hot branch, with positive volume. -/
theorem toZero_affine_tube (i : Fin 256) {t : ℝ} (ht : t ∈ Set.Icc 0 1)
    (e : ProfilePoint) (he : ‖e‖≤1/100) :
    let x := TransitionNodes.center (toZeroArc i).castSucc
    let y := TransitionNodes.center (toZeroArc i).succ
    9/100 ≤ zndVolume 0+(1-t)*x 0+t*y 0+e 0 ∧
      1/5 ≤ zndTemperature 0+(1-t)*x 1+t*y 1+e 1-ignitionTemp := by
  obtain ⟨a,b⟩ := coord_bound i.castSucc
  obtain ⟨c,d⟩ := coord_bound i.succ
  let x := TransitionNodes.center (toZeroArc i).castSucc
  let y := TransitionNodes.center (toZeroArc i).succ
  change (-15/100:ℝ)≤x 0 at a
  change (-675/1000:ℝ)≤x 1 at b
  change (-15/100:ℝ)≤y 0 at c
  change (-675/1000:ℝ)≤y 1 at d
  have bound (k : Fin 4) : -(1/100:ℝ)≤e k := (abs_le.mp ((norm_le_pi_norm e k).trans he)).1
  have t0 := sub_nonneg.mpr ht.2
  change 9/100 ≤ zndVolume 0+(1-t)*x 0+t*y 0+e 0 ∧
    1/5 ≤ zndTemperature 0+(1-t)*x 1+t*y 1+e 1-ignitionTemp
  constructor
  · linarith only [burntVolume_certified.1,mul_le_mul_of_nonneg_left a t0,
      mul_le_mul_of_nonneg_left c ht.1,bound 0]
  · unfold ignitionTemp
    linarith only [burntTemperature_certified.1,mul_le_mul_of_nonneg_left b t0,
      mul_le_mul_of_nonneg_left d ht.1,bound 1]

#print axioms toZero_reference_exceeds_one
#print axioms toZero_last_arc_obstruction
#print axioms toZero_affine_tube
end HopfSpec.QuadraticBudget
