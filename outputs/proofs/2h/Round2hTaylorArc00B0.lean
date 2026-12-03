import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem init0_0 : initialCheck physical (table 0 0) 16 64 = true := by decide +kernel
private theorem order0 : fastStep 0 0 0 = true := by decide +kernel
private theorem order1 : fastStep 0 0 1 = true := by decide +kernel
private theorem order2 : fastStep 0 0 2 = true := by decide +kernel
private theorem order3 : fastStep 0 0 3 = true := by decide +kernel
private theorem order4 : fastStep 0 0 4 = true := by decide +kernel
private theorem order5 : fastStep 0 0 5 = true := by decide +kernel
private theorem order6 : fastStep 0 0 6 = true := by decide +kernel
private theorem order7 : fastStep 0 0 7 = true := by decide +kernel
private theorem order8 : fastStep 0 0 8 = true := by decide +kernel
private theorem order9 : fastStep 0 0 9 = true := by decide +kernel
private theorem order10 : fastStep 0 0 10 = true := by decide +kernel
private theorem order11 : fastStep 0 0 11 = true := by decide +kernel
private theorem order12 : fastStep 0 0 12 = true := by decide +kernel
private theorem order13 : fastStep 0 0 13 = true := by decide +kernel
private theorem order14 : fastStep 0 0 14 = true := by decide +kernel
private theorem order15 : fastStep 0 0 15 = true := by decide +kernel
private theorem order16 : fastStep 0 0 16 = true := by decide +kernel
private theorem order17 : fastStep 0 0 17 = true := by decide +kernel
private theorem order18 : fastStep 0 0 18 = true := by decide +kernel
private theorem order19 : fastStep 0 0 19 = true := by decide +kernel
private theorem order20 : fastStep 0 0 20 = true := by decide +kernel
private theorem order21 : fastStep 0 0 21 = true := by decide +kernel
theorem numeric0_0 : check physical (table 0 0) (1/128) 16 64 22 = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨init0_0,?_⟩
  intro n
  rw [←fastStep_eq]
  fin_cases n
  · exact order0
  · exact order1
  · exact order2
  · exact order3
  · exact order4
  · exact order5
  · exact order6
  · exact order7
  · exact order8
  · exact order9
  · exact order10
  · exact order11
  · exact order12
  · exact order13
  · exact order14
  · exact order15
  · exact order16
  · exact order17
  · exact order18
  · exact order19
  · exact order20
  · exact order21
#print axioms numeric0_0
end HopfSpec.Round2hTaylor.Arc671
