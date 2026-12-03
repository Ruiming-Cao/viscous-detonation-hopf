import MatchingRawCostBridge
import MatchingRowArithmetic

noncomputable section
open scoped BigOperators
namespace HopfSpec.QuadraticDirect
open FrozenMatching LeftArc.WeightedBatch

/-- Local segment 0 is global segment 416, whose first residual is in column 1666. -/
def source (i : Fin 256) (k : Fin 4) : Row :=
  ⟨1666+4*i.val+k.val,by have := i.isLt; have := k.isLt; omega⟩

def ticks (c : Fin 256 → Fin 4 → ℕ) (q : Row) : ℕ :=
  ∑ i, ∑ k, absTicks (wordAt q (source i k))*c i k

theorem budget_of_integer_check (c : Fin 256 → Fin 4 → ℕ) (L : ℕ) (q : Row)
    (pass : 10000*ticks c q ≤ L*weightTicks q*2^210)
    (d : Fin 256 → Fin 4 → ℝ) (hd : ∀ i k, |d i k| ≤ (c i k : ℝ)/(2:ℝ)^210) :
    |∑ i, ∑ k, (entry q (source i k):ℝ)*d i k| / (rowWeight q:ℝ) ≤ (L:ℝ)/10000 := by
  have wp : 0 < (rowWeight q:ℝ) := (Rat.cast_pos (K:=ℝ)).mpr (rowWeight_pos q)
  have cast : 10000*(ticks c q:ℝ) ≤ (L:ℝ)*(weightTicks q:ℝ)*(2:ℝ)^210 := by exact_mod_cast pass
  apply (div_le_iff₀ wp).mpr
  calc
    _ ≤ ∑ i, ∑ k, |(entry q (source i k):ℝ)| * ((c i k:ℝ)/2^210) := by
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun i _ => ?_)
      refine (Finset.abs_sum_le_sum_abs _ _).trans (Finset.sum_le_sum fun k _ => ?_)
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (hd i k) (abs_nonneg _)
    _ = (ticks c q:ℝ)/((2:ℝ)^1074*2^210) := by
      simp only [ticks,Nat.cast_sum,Nat.cast_mul,Finset.sum_div,abs_entry_real,div_mul_div_comm]
    _ ≤ _ := by
      rw [real_rowWeight,div_le_iff₀ (by positivity : (0:ℝ)<2^1074*2^210)]
      calc
        _ ≤ (L:ℝ)*(weightTicks q:ℝ)*2^210/10000 := by linarith only [cast]
        _ = _ := by ring

/-- One pass over the 1024 contiguous stored words, accumulating both estimates. -/
def scan (caps : Array ℕ) (w : ℕ) : ℕ → ℕ × ℕ
  | 0 => (0,0)
  | n+1 =>
    let a := absTicks ((w >>> (64*(1666+n))) % 2^64)
    let prior := scan caps w n
    (prior.1+a*caps[n]!,prior.2+a*caps[1024+n]!)

def sums (caps : Array ℕ) (q : ℕ) : ℕ × ℕ := scan caps packedA[q]! 1024
def flatCap (caps : Array ℕ) (b : Fin 2) (i : Fin 256) (k : Fin 4) : ℕ :=
  caps[b.val*1024+(4*i.val+k.val)]!

private theorem scan_spec (caps : Array ℕ) (w : ℕ) (n : ℕ) :
    (scan caps w n).1 = (∑ j : Fin n, absTicks ((w >>> (64*(1666+j.val))) % 2^64)*caps[j.val]!) ∧
    (scan caps w n).2 = (∑ j : Fin n, absTicks ((w >>> (64*(1666+j.val))) % 2^64)*caps[1024+j.val]!) := by
  induction n with
  | zero => simp [scan]
  | succ n ih =>
    constructor <;> rw [Fin.sum_univ_castSucc] <;>
      simp only [scan,ih.1,ih.2,Fin.coe_castSucc,Fin.val_last]

private theorem flat_sum (f : ℕ → ℕ) :
    (∑ j : Fin 1024, f j.val) = ∑ i : Fin 256, ∑ k : Fin 4, f (4*i.val+k.val) := by
  let e : Fin 256 × Fin 4 ≃ Fin 1024 := finProdFinEquiv
  rw [←e.sum_comp (fun j => f j.val),Fintype.sum_prod_type]
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro k _
  change f (k.val+4*i.val) = _
  rw [Nat.add_comm]

theorem sums_eq (caps : Array ℕ) (q : Row) :
    (sums caps q.val).1=ticks (flatCap caps 0) q ∧
    (sums caps q.val).2=ticks (flatCap caps 1) q := by
  obtain ⟨a,b⟩ := scan_spec caps packedA[q.val]! 1024
  rw [flat_sum (fun j => absTicks ((packedA[q.val]! >>> (64*(1666+j))) % 2^64)*caps[j]!)] at a
  rw [flat_sum (fun j => absTicks ((packedA[q.val]! >>> (64*(1666+j))) % 2^64)*caps[1024+j]!)] at b
  constructor
  · simpa only [sums,ticks,flatCap,Fin.val_zero,Nat.zero_mul,Nat.zero_add,
      wordAt,source,Nat.add_assoc] using a
  · simpa only [sums,ticks,flatCap,Fin.val_one,Nat.one_mul,wordAt,source,Nat.add_assoc] using b

def check (caps limits : Array ℕ) (q : ℕ) : Bool :=
  let (a,b) := sums caps q
  let w := absTicks packedWeights[q/4]!*2^210
  decide (10000*a ≤ limits[0]!*w ∧ 10000*b ≤ limits[1]!*w)

theorem check_sound (caps limits : Array ℕ) (q : Row) (pass : check caps limits q.val=true)
    (b : Fin 2) (d : Fin 256 → Fin 4 → ℝ) (hd : ∀ i k, |d i k| ≤ (flatCap caps b i k:ℝ)/2^210) :
    |∑ i, ∑ k, (entry q (source i k):ℝ)*d i k| / (rowWeight q:ℝ) ≤ (limits[b.val]!:ℝ)/10000 := by
  apply budget_of_integer_check _ _ _ _ d hd
  have both : 10000*(sums caps q.val).1 ≤ limits[0]!*(weightTicks q*2^210) ∧
      10000*(sums caps q.val).2 ≤ limits[1]!*(weightTicks q*2^210) := of_decide_eq_true pass
  have eqn := sums_eq caps q
  rw [eqn.1,eqn.2] at both
  fin_cases b
  · simpa only [Nat.mul_assoc] using both.1
  · simpa only [Nat.mul_assoc] using both.2

#print axioms budget_of_integer_check
#print axioms check_sound
end HopfSpec.QuadraticDirect
