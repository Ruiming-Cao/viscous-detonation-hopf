import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem init15_1 : initialCheck physical (table 15 1) 16 64 = true := by decide +kernel
private theorem order15_1_0 : fastStep 15 1 0 = true := by decide +kernel
private theorem order15_1_1 : fastStep 15 1 1 = true := by decide +kernel
private theorem order15_1_2 : fastStep 15 1 2 = true := by decide +kernel
private theorem order15_1_3 : fastStep 15 1 3 = true := by decide +kernel
private theorem order15_1_4 : fastStep 15 1 4 = true := by decide +kernel
private theorem order15_1_5 : fastStep 15 1 5 = true := by decide +kernel
private theorem order15_1_6 : fastStep 15 1 6 = true := by decide +kernel
private theorem order15_1_7 : fastStep 15 1 7 = true := by decide +kernel
private theorem order15_1_8 : fastStep 15 1 8 = true := by decide +kernel
private theorem order15_1_9 : fastStep 15 1 9 = true := by decide +kernel
private theorem order15_1_10 : fastStep 15 1 10 = true := by decide +kernel
private theorem order15_1_11 : fastStep 15 1 11 = true := by decide +kernel
private theorem order15_1_12 : fastStep 15 1 12 = true := by decide +kernel
private theorem order15_1_13 : fastStep 15 1 13 = true := by decide +kernel
private theorem order15_1_14 : fastStep 15 1 14 = true := by decide +kernel
private theorem order15_1_15 : fastStep 15 1 15 = true := by decide +kernel
private theorem order15_1_16 : fastStep 15 1 16 = true := by decide +kernel
private theorem order15_1_17 : fastStep 15 1 17 = true := by decide +kernel
private theorem order15_1_18 : fastStep 15 1 18 = true := by decide +kernel
private theorem order15_1_19 : fastStep 15 1 19 = true := by decide +kernel
private theorem order15_1_20 : fastStep 15 1 20 = true := by decide +kernel
private theorem order15_1_21 : fastStep 15 1 21 = true := by decide +kernel
theorem numeric15_1 : check physical (table 15 1) (1/128) 16 64 22 = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨init15_1,?_⟩
  intro n
  rw [←fastStep_eq]
  fin_cases n
  · exact order15_1_0
  · exact order15_1_1
  · exact order15_1_2
  · exact order15_1_3
  · exact order15_1_4
  · exact order15_1_5
  · exact order15_1_6
  · exact order15_1_7
  · exact order15_1_8
  · exact order15_1_9
  · exact order15_1_10
  · exact order15_1_11
  · exact order15_1_12
  · exact order15_1_13
  · exact order15_1_14
  · exact order15_1_15
  · exact order15_1_16
  · exact order15_1_17
  · exact order15_1_18
  · exact order15_1_19
  · exact order15_1_20
  · exact order15_1_21
#print axioms numeric15_1
end HopfSpec.Round2hTaylor.Arc671
