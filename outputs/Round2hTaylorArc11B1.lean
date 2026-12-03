import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem init11_1 : initialCheck physical (table 11 1) 16 64 = true := by decide +kernel
private theorem order11_1_0 : fastStep 11 1 0 = true := by decide +kernel
private theorem order11_1_1 : fastStep 11 1 1 = true := by decide +kernel
private theorem order11_1_2 : fastStep 11 1 2 = true := by decide +kernel
private theorem order11_1_3 : fastStep 11 1 3 = true := by decide +kernel
private theorem order11_1_4 : fastStep 11 1 4 = true := by decide +kernel
private theorem order11_1_5 : fastStep 11 1 5 = true := by decide +kernel
private theorem order11_1_6 : fastStep 11 1 6 = true := by decide +kernel
private theorem order11_1_7 : fastStep 11 1 7 = true := by decide +kernel
private theorem order11_1_8 : fastStep 11 1 8 = true := by decide +kernel
private theorem order11_1_9 : fastStep 11 1 9 = true := by decide +kernel
private theorem order11_1_10 : fastStep 11 1 10 = true := by decide +kernel
private theorem order11_1_11 : fastStep 11 1 11 = true := by decide +kernel
private theorem order11_1_12 : fastStep 11 1 12 = true := by decide +kernel
private theorem order11_1_13 : fastStep 11 1 13 = true := by decide +kernel
private theorem order11_1_14 : fastStep 11 1 14 = true := by decide +kernel
private theorem order11_1_15 : fastStep 11 1 15 = true := by decide +kernel
private theorem order11_1_16 : fastStep 11 1 16 = true := by decide +kernel
private theorem order11_1_17 : fastStep 11 1 17 = true := by decide +kernel
private theorem order11_1_18 : fastStep 11 1 18 = true := by decide +kernel
private theorem order11_1_19 : fastStep 11 1 19 = true := by decide +kernel
private theorem order11_1_20 : fastStep 11 1 20 = true := by decide +kernel
private theorem order11_1_21 : fastStep 11 1 21 = true := by decide +kernel
theorem numeric11_1 : check physical (table 11 1) (1/128) 16 64 22 = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨init11_1,?_⟩
  intro n
  rw [←fastStep_eq]
  fin_cases n
  · exact order11_1_0
  · exact order11_1_1
  · exact order11_1_2
  · exact order11_1_3
  · exact order11_1_4
  · exact order11_1_5
  · exact order11_1_6
  · exact order11_1_7
  · exact order11_1_8
  · exact order11_1_9
  · exact order11_1_10
  · exact order11_1_11
  · exact order11_1_12
  · exact order11_1_13
  · exact order11_1_14
  · exact order11_1_15
  · exact order11_1_16
  · exact order11_1_17
  · exact order11_1_18
  · exact order11_1_19
  · exact order11_1_20
  · exact order11_1_21
#print axioms numeric11_1
end HopfSpec.Round2hTaylor.Arc671
