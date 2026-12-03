import Round2hTaylorFast
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxHeartbeats 0
set_option maxRecDepth 32768
theorem init14_0 : initialCheck physical (table 14 0) 16 64 = true := by decide +kernel
private theorem order14_0_0 : fastStep 14 0 0 = true := by decide +kernel
private theorem order14_0_1 : fastStep 14 0 1 = true := by decide +kernel
private theorem order14_0_2 : fastStep 14 0 2 = true := by decide +kernel
private theorem order14_0_3 : fastStep 14 0 3 = true := by decide +kernel
private theorem order14_0_4 : fastStep 14 0 4 = true := by decide +kernel
private theorem order14_0_5 : fastStep 14 0 5 = true := by decide +kernel
private theorem order14_0_6 : fastStep 14 0 6 = true := by decide +kernel
private theorem order14_0_7 : fastStep 14 0 7 = true := by decide +kernel
private theorem order14_0_8 : fastStep 14 0 8 = true := by decide +kernel
private theorem order14_0_9 : fastStep 14 0 9 = true := by decide +kernel
private theorem order14_0_10 : fastStep 14 0 10 = true := by decide +kernel
private theorem order14_0_11 : fastStep 14 0 11 = true := by decide +kernel
private theorem order14_0_12 : fastStep 14 0 12 = true := by decide +kernel
private theorem order14_0_13 : fastStep 14 0 13 = true := by decide +kernel
private theorem order14_0_14 : fastStep 14 0 14 = true := by decide +kernel
private theorem order14_0_15 : fastStep 14 0 15 = true := by decide +kernel
private theorem order14_0_16 : fastStep 14 0 16 = true := by decide +kernel
private theorem order14_0_17 : fastStep 14 0 17 = true := by decide +kernel
private theorem order14_0_18 : fastStep 14 0 18 = true := by decide +kernel
private theorem order14_0_19 : fastStep 14 0 19 = true := by decide +kernel
private theorem order14_0_20 : fastStep 14 0 20 = true := by decide +kernel
private theorem order14_0_21 : fastStep 14 0 21 = true := by decide +kernel
theorem numeric14_0 : check physical (table 14 0) (1/128) 16 64 22 = true := by
  simp only [check,Bool.and_eq_true,decide_eq_true_eq]
  refine ⟨init14_0,?_⟩
  intro n
  rw [←fastStep_eq]
  fin_cases n
  · exact order14_0_0
  · exact order14_0_1
  · exact order14_0_2
  · exact order14_0_3
  · exact order14_0_4
  · exact order14_0_5
  · exact order14_0_6
  · exact order14_0_7
  · exact order14_0_8
  · exact order14_0_9
  · exact order14_0_10
  · exact order14_0_11
  · exact order14_0_12
  · exact order14_0_13
  · exact order14_0_14
  · exact order14_0_15
  · exact order14_0_16
  · exact order14_0_17
  · exact order14_0_18
  · exact order14_0_19
  · exact order14_0_20
  · exact order14_0_21
#print axioms numeric14_0
end HopfSpec.Round2hTaylor.Arc671
