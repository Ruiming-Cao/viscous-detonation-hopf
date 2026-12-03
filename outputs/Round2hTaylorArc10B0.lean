import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem init10_0 : initialCheck physical (table 10 0) 16 64 = true := by decide +kernel
private theorem order10_0_0 : fastStep 10 0 0 = true := by decide +kernel
private theorem order10_0_1 : fastStep 10 0 1 = true := by decide +kernel
private theorem order10_0_2 : fastStep 10 0 2 = true := by decide +kernel
private theorem order10_0_3 : fastStep 10 0 3 = true := by decide +kernel
private theorem order10_0_4 : fastStep 10 0 4 = true := by decide +kernel
private theorem order10_0_5 : fastStep 10 0 5 = true := by decide +kernel
private theorem order10_0_6 : fastStep 10 0 6 = true := by decide +kernel
private theorem order10_0_7 : fastStep 10 0 7 = true := by decide +kernel
private theorem order10_0_8 : fastStep 10 0 8 = true := by decide +kernel
private theorem order10_0_9 : fastStep 10 0 9 = true := by decide +kernel
private theorem order10_0_10 : fastStep 10 0 10 = true := by decide +kernel
private theorem order10_0_11 : fastStep 10 0 11 = true := by decide +kernel
private theorem order10_0_12 : fastStep 10 0 12 = true := by decide +kernel
private theorem order10_0_13 : fastStep 10 0 13 = true := by decide +kernel
private theorem order10_0_14 : fastStep 10 0 14 = true := by decide +kernel
private theorem order10_0_15 : fastStep 10 0 15 = true := by decide +kernel
private theorem order10_0_16 : fastStep 10 0 16 = true := by decide +kernel
private theorem order10_0_17 : fastStep 10 0 17 = true := by decide +kernel
private theorem order10_0_18 : fastStep 10 0 18 = true := by decide +kernel
private theorem order10_0_19 : fastStep 10 0 19 = true := by decide +kernel
private theorem order10_0_20 : fastStep 10 0 20 = true := by decide +kernel
private theorem order10_0_21 : fastStep 10 0 21 = true := by decide +kernel
theorem numeric10_0 : check physical (table 10 0) (1/128) 16 64 22 = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨init10_0,?_⟩
  intro n
  rw [←fastStep_eq]
  fin_cases n
  · exact order10_0_0
  · exact order10_0_1
  · exact order10_0_2
  · exact order10_0_3
  · exact order10_0_4
  · exact order10_0_5
  · exact order10_0_6
  · exact order10_0_7
  · exact order10_0_8
  · exact order10_0_9
  · exact order10_0_10
  · exact order10_0_11
  · exact order10_0_12
  · exact order10_0_13
  · exact order10_0_14
  · exact order10_0_15
  · exact order10_0_16
  · exact order10_0_17
  · exact order10_0_18
  · exact order10_0_19
  · exact order10_0_20
  · exact order10_0_21
#print axioms numeric10_0
end HopfSpec.Round2hTaylor.Arc671
