import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem init10_1 : initialCheck physical (table 10 1) 16 64 = true := by decide +kernel
private theorem order10_1_0 : fastStep 10 1 0 = true := by decide +kernel
private theorem order10_1_1 : fastStep 10 1 1 = true := by decide +kernel
private theorem order10_1_2 : fastStep 10 1 2 = true := by decide +kernel
private theorem order10_1_3 : fastStep 10 1 3 = true := by decide +kernel
private theorem order10_1_4 : fastStep 10 1 4 = true := by decide +kernel
private theorem order10_1_5 : fastStep 10 1 5 = true := by decide +kernel
private theorem order10_1_6 : fastStep 10 1 6 = true := by decide +kernel
private theorem order10_1_7 : fastStep 10 1 7 = true := by decide +kernel
private theorem order10_1_8 : fastStep 10 1 8 = true := by decide +kernel
private theorem order10_1_9 : fastStep 10 1 9 = true := by decide +kernel
private theorem order10_1_10 : fastStep 10 1 10 = true := by decide +kernel
private theorem order10_1_11 : fastStep 10 1 11 = true := by decide +kernel
private theorem order10_1_12 : fastStep 10 1 12 = true := by decide +kernel
private theorem order10_1_13 : fastStep 10 1 13 = true := by decide +kernel
private theorem order10_1_14 : fastStep 10 1 14 = true := by decide +kernel
private theorem order10_1_15 : fastStep 10 1 15 = true := by decide +kernel
private theorem order10_1_16 : fastStep 10 1 16 = true := by decide +kernel
private theorem order10_1_17 : fastStep 10 1 17 = true := by decide +kernel
private theorem order10_1_18 : fastStep 10 1 18 = true := by decide +kernel
private theorem order10_1_19 : fastStep 10 1 19 = true := by decide +kernel
private theorem order10_1_20 : fastStep 10 1 20 = true := by decide +kernel
private theorem order10_1_21 : fastStep 10 1 21 = true := by decide +kernel
theorem numeric10_1 : check physical (table 10 1) (1/128) 16 64 22 = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨init10_1,?_⟩
  intro n
  rw [←fastStep_eq]
  fin_cases n
  · exact order10_1_0
  · exact order10_1_1
  · exact order10_1_2
  · exact order10_1_3
  · exact order10_1_4
  · exact order10_1_5
  · exact order10_1_6
  · exact order10_1_7
  · exact order10_1_8
  · exact order10_1_9
  · exact order10_1_10
  · exact order10_1_11
  · exact order10_1_12
  · exact order10_1_13
  · exact order10_1_14
  · exact order10_1_15
  · exact order10_1_16
  · exact order10_1_17
  · exact order10_1_18
  · exact order10_1_19
  · exact order10_1_20
  · exact order10_1_21
#print axioms numeric10_1
end HopfSpec.Round2hTaylor.Arc671
