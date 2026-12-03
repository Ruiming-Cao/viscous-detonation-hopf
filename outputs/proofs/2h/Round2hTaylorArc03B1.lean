import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem init3_1 : initialCheck physical (table 3 1) 16 64 = true := by decide +kernel
private theorem order3_1_0 : fastStep 3 1 0 = true := by decide +kernel
private theorem order3_1_1 : fastStep 3 1 1 = true := by decide +kernel
private theorem order3_1_2 : fastStep 3 1 2 = true := by decide +kernel
private theorem order3_1_3 : fastStep 3 1 3 = true := by decide +kernel
private theorem order3_1_4 : fastStep 3 1 4 = true := by decide +kernel
private theorem order3_1_5 : fastStep 3 1 5 = true := by decide +kernel
private theorem order3_1_6 : fastStep 3 1 6 = true := by decide +kernel
private theorem order3_1_7 : fastStep 3 1 7 = true := by decide +kernel
private theorem order3_1_8 : fastStep 3 1 8 = true := by decide +kernel
private theorem order3_1_9 : fastStep 3 1 9 = true := by decide +kernel
private theorem order3_1_10 : fastStep 3 1 10 = true := by decide +kernel
private theorem order3_1_11 : fastStep 3 1 11 = true := by decide +kernel
private theorem order3_1_12 : fastStep 3 1 12 = true := by decide +kernel
private theorem order3_1_13 : fastStep 3 1 13 = true := by decide +kernel
private theorem order3_1_14 : fastStep 3 1 14 = true := by decide +kernel
private theorem order3_1_15 : fastStep 3 1 15 = true := by decide +kernel
private theorem order3_1_16 : fastStep 3 1 16 = true := by decide +kernel
private theorem order3_1_17 : fastStep 3 1 17 = true := by decide +kernel
private theorem order3_1_18 : fastStep 3 1 18 = true := by decide +kernel
private theorem order3_1_19 : fastStep 3 1 19 = true := by decide +kernel
private theorem order3_1_20 : fastStep 3 1 20 = true := by decide +kernel
private theorem order3_1_21 : fastStep 3 1 21 = true := by decide +kernel
theorem numeric3_1 : check physical (table 3 1) (1/128) 16 64 22 = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨init3_1,?_⟩
  intro n
  rw [←fastStep_eq]
  fin_cases n
  · exact order3_1_0
  · exact order3_1_1
  · exact order3_1_2
  · exact order3_1_3
  · exact order3_1_4
  · exact order3_1_5
  · exact order3_1_6
  · exact order3_1_7
  · exact order3_1_8
  · exact order3_1_9
  · exact order3_1_10
  · exact order3_1_11
  · exact order3_1_12
  · exact order3_1_13
  · exact order3_1_14
  · exact order3_1_15
  · exact order3_1_16
  · exact order3_1_17
  · exact order3_1_18
  · exact order3_1_19
  · exact order3_1_20
  · exact order3_1_21
#print axioms numeric3_1
end HopfSpec.Round2hTaylor.Arc671
