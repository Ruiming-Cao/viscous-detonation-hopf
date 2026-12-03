import QuadraticReportData

noncomputable section
namespace HopfSpec.QuadraticReport
open QuadraticDirect FrozenMatching

def magnitude (i : Fin 256) (k j : Fin 4) : ℚ := max (-(vLo i k j)) (vHi i k j)
def capQ (b : Fin 2) (i : Fin 256) (k : Fin 4) : ℚ :=
  (capAt (b.val*1024+(4*i.val+k.val)) : ℚ) / 2^210

private theorem capQ_eq (b : Fin 2) (i : Fin 256) (k : Fin 4) :
    capQ b i k = (flatCap caps b i k : ℚ)/2^210 := by
  unfold capQ flatCap
  rw [capAt_eq _ (by have := b.isLt; have := i.isLt; have := k.isLt; omega)]

def verified (i : Fin 256) (k : Fin 4) : Prop :=
  -capQ 0 i k ≤ cLo i k ∧ cHi i k ≤ capQ 0 i k ∧
  (∑ j : Fin 4, magnitude i k j) * nodeWeight (node i) ≤ capQ 1 i k

instance (i : Fin 256) (k : Fin 4) : Decidable (verified i k) := by
  unfold verified; infer_instance

set_option maxRecDepth 32768
set_option maxHeartbeats 20000000
private def sub (g : Fin 32) (j : Fin 8) : Fin 256 := ⟨8*g.val+j.val,by have := g.isLt; have := j.isLt; omega⟩

private theorem batch0 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 0 j) k := by decide +kernel
private theorem batch1 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 1 j) k := by decide +kernel
private theorem batch2 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 2 j) k := by decide +kernel
private theorem batch3 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 3 j) k := by decide +kernel
private theorem batch4 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 4 j) k := by decide +kernel
private theorem batch5 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 5 j) k := by decide +kernel
private theorem batch6 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 6 j) k := by decide +kernel
private theorem batch7 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 7 j) k := by decide +kernel
private theorem batch8 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 8 j) k := by decide +kernel
private theorem batch9 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 9 j) k := by decide +kernel
private theorem batch10 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 10 j) k := by decide +kernel
private theorem batch11 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 11 j) k := by decide +kernel
private theorem batch12 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 12 j) k := by decide +kernel
private theorem batch13 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 13 j) k := by decide +kernel
private theorem batch14 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 14 j) k := by decide +kernel
private theorem batch15 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 15 j) k := by decide +kernel
private theorem batch16 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 16 j) k := by decide +kernel
private theorem batch17 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 17 j) k := by decide +kernel
private theorem batch18 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 18 j) k := by decide +kernel
private theorem batch19 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 19 j) k := by decide +kernel
private theorem batch20 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 20 j) k := by decide +kernel
private theorem batch21 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 21 j) k := by decide +kernel
private theorem batch22 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 22 j) k := by decide +kernel
private theorem batch23 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 23 j) k := by decide +kernel
private theorem batch24 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 24 j) k := by decide +kernel
private theorem batch25 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 25 j) k := by decide +kernel
private theorem batch26 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 26 j) k := by decide +kernel
private theorem batch27 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 27 j) k := by decide +kernel
private theorem batch28 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 28 j) k := by decide +kernel
private theorem batch29 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 29 j) k := by decide +kernel
private theorem batch30 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 30 j) k := by decide +kernel
private theorem batch31 : ∀ j : Fin 8, ∀ k : Fin 4, verified (sub 31 j) k := by decide +kernel

private theorem table (i : Fin 256) (k : Fin 4) : verified i k := by
  let g : Fin 32 := ⟨i.val/8,by have := i.isLt; omega⟩
  let j : Fin 8 := ⟨i.val%8,by omega⟩
  have cover : sub g j = i := Fin.ext (by dsimp [sub,g,j]; omega)
  rw [←cover]
  have all (b : Fin 32) : verified (sub b j) k := by
    fin_cases b
    · exact batch0 j k
    · exact batch1 j k
    · exact batch2 j k
    · exact batch3 j k
    · exact batch4 j k
    · exact batch5 j k
    · exact batch6 j k
    · exact batch7 j k
    · exact batch8 j k
    · exact batch9 j k
    · exact batch10 j k
    · exact batch11 j k
    · exact batch12 j k
    · exact batch13 j k
    · exact batch14 j k
    · exact batch15 j k
    · exact batch16 j k
    · exact batch17 j k
    · exact batch18 j k
    · exact batch19 j k
    · exact batch20 j k
    · exact batch21 j k
    · exact batch22 j k
    · exact batch23 j k
    · exact batch24 j k
    · exact batch25 j k
    · exact batch26 j k
    · exact batch27 j k
    · exact batch28 j k
    · exact batch29 j k
    · exact batch30 j k
    · exact batch31 j k
  exact all g

theorem center_mem_cap (i : Fin 256) (k : Fin 4) {x : ℝ}
    (h : x ∈ Set.Icc (cLo i k:ℝ) (cHi i k:ℝ)) :
    |x| ≤ (flatCap caps 0 i k:ℝ)/2^210 := by
  have a := (Rat.cast_le (K:=ℝ)).mpr (table i k).1
  have b := (Rat.cast_le (K:=ℝ)).mpr (table i k).2.1
  push_cast [capQ_eq] at a b
  exact abs_le.mpr ⟨a.trans h.1,h.2.trans b⟩

theorem variation_mem_cap (i : Fin 256) (k : Fin 4) (a v : Fin 4 → ℝ)
    (ha : ∀ j, a j ∈ Set.Icc (vLo i k j:ℝ) (vHi i k j:ℝ))
    (hv : ∀ j, |v j| ≤ (nodeWeight (node i):ℝ)) :
    |∑ j, a j*v j| ≤ (flatCap caps 1 i k:ℝ)/2^210 := by
  have bound j : |a j| ≤ (magnitude i k j:ℝ) := by
    change _ ≤ ((max (-(vLo i k j)) (vHi i k j) : ℚ):ℝ)
    push_cast
    apply abs_le.mpr
    constructor
    · linarith only [(ha j).1,le_max_left (-(vLo i k j:ℝ)) (vHi i k j:ℝ)]
    · exact (ha j).2.trans (le_max_right _ _)
  have total := (Rat.cast_le (K:=ℝ)).mpr (table i k).2.2
  push_cast [capQ_eq] at total
  calc _ ≤ ∑ j, |a j*v j| := Finset.abs_sum_le_sum_abs _ _
       _ ≤ ∑ j, (magnitude i k j:ℝ)*(nodeWeight (node i):ℝ) := by
         apply Finset.sum_le_sum
         intro j _
         rw [abs_mul]
         exact mul_le_mul (bound j) (hv j) (abs_nonneg _) ((abs_nonneg _).trans (bound j))
       _ ≤ _ := by rw [←Finset.sum_mul]; exact total

#print axioms center_mem_cap
#print axioms variation_mem_cap
end HopfSpec.QuadraticReport
