import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem init12_1 : initialCheck physical (table 12 1) 16 64 = true := by decide +kernel
private theorem order12_1_0 : fastStep 12 1 0 = true := by decide +kernel
private theorem order12_1_1 : fastStep 12 1 1 = true := by decide +kernel
private theorem order12_1_2 : fastStep 12 1 2 = true := by decide +kernel
private theorem order12_1_3 : fastStep 12 1 3 = true := by decide +kernel
private theorem order12_1_4 : fastStep 12 1 4 = true := by decide +kernel
private theorem order12_1_5 : fastStep 12 1 5 = true := by decide +kernel
private theorem order12_1_6 : fastStep 12 1 6 = true := by decide +kernel
private theorem order12_1_7 : fastStep 12 1 7 = true := by decide +kernel
private theorem order12_1_8 : fastStep 12 1 8 = true := by decide +kernel
private theorem order12_1_9 : fastStep 12 1 9 = true := by decide +kernel
private theorem order12_1_10 : fastStep 12 1 10 = true := by decide +kernel
private theorem order12_1_11 : fastStep 12 1 11 = true := by decide +kernel
private theorem order12_1_12 : fastStep 12 1 12 = true := by decide +kernel
private theorem order12_1_13 : fastStep 12 1 13 = true := by decide +kernel
private theorem order12_1_14 : fastStep 12 1 14 = true := by decide +kernel
private theorem order12_1_15 : fastStep 12 1 15 = true := by decide +kernel
private theorem order12_1_16 : fastStep 12 1 16 = true := by decide +kernel
private theorem order12_1_17 : fastStep 12 1 17 = true := by decide +kernel
private theorem order12_1_18 : fastStep 12 1 18 = true := by decide +kernel
private theorem order12_1_19 : fastStep 12 1 19 = true := by decide +kernel
private theorem order12_1_20 : fastStep 12 1 20 = true := by decide +kernel
private theorem order12_1_21 : fastStep 12 1 21 = true := by decide +kernel
theorem numeric12_1 : check physical (table 12 1) (1/128) 16 64 22 = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨init12_1,?_⟩
  intro n
  rw [←fastStep_eq]
  fin_cases n
  · exact order12_1_0
  · exact order12_1_1
  · exact order12_1_2
  · exact order12_1_3
  · exact order12_1_4
  · exact order12_1_5
  · exact order12_1_6
  · exact order12_1_7
  · exact order12_1_8
  · exact order12_1_9
  · exact order12_1_10
  · exact order12_1_11
  · exact order12_1_12
  · exact order12_1_13
  · exact order12_1_14
  · exact order12_1_15
  · exact order12_1_16
  · exact order12_1_17
  · exact order12_1_18
  · exact order12_1_19
  · exact order12_1_20
  · exact order12_1_21
#print axioms numeric12_1
end HopfSpec.Round2hTaylor.Arc671
