import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem init4_1 : initialCheck physical (table 4 1) 16 64 = true := by decide +kernel
private theorem order4_1_0 : fastStep 4 1 0 = true := by decide +kernel
private theorem order4_1_1 : fastStep 4 1 1 = true := by decide +kernel
private theorem order4_1_2 : fastStep 4 1 2 = true := by decide +kernel
private theorem order4_1_3 : fastStep 4 1 3 = true := by decide +kernel
private theorem order4_1_4 : fastStep 4 1 4 = true := by decide +kernel
private theorem order4_1_5 : fastStep 4 1 5 = true := by decide +kernel
private theorem order4_1_6 : fastStep 4 1 6 = true := by decide +kernel
private theorem order4_1_7 : fastStep 4 1 7 = true := by decide +kernel
private theorem order4_1_8 : fastStep 4 1 8 = true := by decide +kernel
private theorem order4_1_9 : fastStep 4 1 9 = true := by decide +kernel
private theorem order4_1_10 : fastStep 4 1 10 = true := by decide +kernel
private theorem order4_1_11 : fastStep 4 1 11 = true := by decide +kernel
private theorem order4_1_12 : fastStep 4 1 12 = true := by decide +kernel
private theorem order4_1_13 : fastStep 4 1 13 = true := by decide +kernel
private theorem order4_1_14 : fastStep 4 1 14 = true := by decide +kernel
private theorem order4_1_15 : fastStep 4 1 15 = true := by decide +kernel
private theorem order4_1_16 : fastStep 4 1 16 = true := by decide +kernel
private theorem order4_1_17 : fastStep 4 1 17 = true := by decide +kernel
private theorem order4_1_18 : fastStep 4 1 18 = true := by decide +kernel
private theorem order4_1_19 : fastStep 4 1 19 = true := by decide +kernel
private theorem order4_1_20 : fastStep 4 1 20 = true := by decide +kernel
private theorem order4_1_21 : fastStep 4 1 21 = true := by decide +kernel
theorem numeric4_1 : check physical (table 4 1) (1/128) 16 64 22 = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨init4_1,?_⟩
  intro n
  rw [←fastStep_eq]
  fin_cases n
  · exact order4_1_0
  · exact order4_1_1
  · exact order4_1_2
  · exact order4_1_3
  · exact order4_1_4
  · exact order4_1_5
  · exact order4_1_6
  · exact order4_1_7
  · exact order4_1_8
  · exact order4_1_9
  · exact order4_1_10
  · exact order4_1_11
  · exact order4_1_12
  · exact order4_1_13
  · exact order4_1_14
  · exact order4_1_15
  · exact order4_1_16
  · exact order4_1_17
  · exact order4_1_18
  · exact order4_1_19
  · exact order4_1_20
  · exact order4_1_21
#print axioms numeric4_1
end HopfSpec.Round2hTaylor.Arc671
