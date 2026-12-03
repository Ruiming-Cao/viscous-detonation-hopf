import Round2hTaylorArc00B0
import Round2hTaylorArc00B1
import Round2hTaylorArc01B0
import Round2hTaylorArc01B1
import Round2hTaylorArc02B0
import Round2hTaylorArc02B1
import Round2hTaylorArc03B0
import Round2hTaylorArc03B1
import Round2hTaylorArc04B0
import Round2hTaylorArc04B1
import Round2hTaylorArc05B0
import Round2hTaylorArc05B1
import Round2hTaylorArc06B0
import Round2hTaylorArc06B1
import Round2hTaylorArc07B0
import Round2hTaylorArc07B1
import Round2hTaylorArc08B0
import Round2hTaylorArc08B1
import Round2hTaylorArc09B0
import Round2hTaylorArc09B1
import Round2hTaylorArc10B0
import Round2hTaylorArc10B1
import Round2hTaylorArc11B0
import Round2hTaylorArc11B1
import Round2hTaylorArc12B0
import Round2hTaylorArc12B1
import Round2hTaylorArc13B0
import Round2hTaylorArc13B1
import Round2hTaylorArc14B0
import Round2hTaylorArc14B1
import Round2hTaylorArc15B0
import Round2hTaylorArc15B1
import Round2hTaylorArc16B0
import Round2hTaylorArc16B1
import Round2hTaylorArc17B0
import Round2hTaylorArc17B1
import Round2hTaylorArc18B0
import Round2hTaylorArc18B1
import Round2hTaylorArc19B0
import Round2hTaylorArc19B1
import Round2hTaylorArc20B0
import Round2hTaylorArc20B1
import Round2hTaylorArc21B0
import Round2hTaylorArc21B1
import Round2hTaylorArc22B0
import Round2hTaylorArc22B1
import Round2hTaylorArc23B0
import Round2hTaylorArc23B1
import Round2hTaylorArc24B0
import Round2hTaylorArc24B1
import Round2hTaylorArc25B0
import Round2hTaylorArc25B1
import Round2hTaylorArc26B0
import Round2hTaylorArc26B1
import Round2hTaylorArc27B0
import Round2hTaylorArc27B1
import Round2hTaylorArc28B0
import Round2hTaylorArc28B1
import Round2hTaylorArc29B0
import Round2hTaylorArc29B1
import Round2hTaylorArc30B0
import Round2hTaylorArc30B1
import Round2hTaylorArc31B0
import Round2hTaylorArc31B1
import Round2hTaylorBounds0
import Round2hTaylorBounds1
import Round2hTaylorBounds2
import Round2hTaylorBounds3
import Round2hTaylorBounds4
import Round2hTaylorBounds5
import Round2hTaylorBounds6
import Round2hTaylorBounds7
namespace HopfSpec.Round2hTaylor.Arc671
set_option maxRecDepth 32768
theorem checked0 (s : Fin 32) : check physical (table s 0) (1/128) 16 64 22 = true := by
  fin_cases s
  · exact numeric0_0
  · exact numeric1_0
  · exact numeric2_0
  · exact numeric3_0
  · exact numeric4_0
  · exact numeric5_0
  · exact numeric6_0
  · exact numeric7_0
  · exact numeric8_0
  · exact numeric9_0
  · exact numeric10_0
  · exact numeric11_0
  · exact numeric12_0
  · exact numeric13_0
  · exact numeric14_0
  · exact numeric15_0
  · exact numeric16_0
  · exact numeric17_0
  · exact numeric18_0
  · exact numeric19_0
  · exact numeric20_0
  · exact numeric21_0
  · exact numeric22_0
  · exact numeric23_0
  · exact numeric24_0
  · exact numeric25_0
  · exact numeric26_0
  · exact numeric27_0
  · exact numeric28_0
  · exact numeric29_0
  · exact numeric30_0
  · exact numeric31_0
theorem checked1 (s : Fin 32) : check physical (table s 1) (1/128) 16 64 22 = true := by
  fin_cases s
  · exact numeric0_1
  · exact numeric1_1
  · exact numeric2_1
  · exact numeric3_1
  · exact numeric4_1
  · exact numeric5_1
  · exact numeric6_1
  · exact numeric7_1
  · exact numeric8_1
  · exact numeric9_1
  · exact numeric10_1
  · exact numeric11_1
  · exact numeric12_1
  · exact numeric13_1
  · exact numeric14_1
  · exact numeric15_1
  · exact numeric16_1
  · exact numeric17_1
  · exact numeric18_1
  · exact numeric19_1
  · exact numeric20_1
  · exact numeric21_1
  · exact numeric22_1
  · exact numeric23_1
  · exact numeric24_1
  · exact numeric25_1
  · exact numeric26_1
  · exact numeric27_1
  · exact numeric28_1
  · exact numeric29_1
  · exact numeric30_1
  · exact numeric31_1
theorem tubes (s : Fin 32) : tubeCheck physical (table s 0) (table s 1) (1/128)=true := by
  fin_cases s
  · exact tube0
  · exact tube1
  · exact tube2
  · exact tube3
  · exact tube4
  · exact tube5
  · exact tube6
  · exact tube7
  · exact tube8
  · exact tube9
  · exact tube10
  · exact tube11
  · exact tube12
  · exact tube13
  · exact tube14
  · exact tube15
  · exact tube16
  · exact tube17
  · exact tube18
  · exact tube19
  · exact tube20
  · exact tube21
  · exact tube22
  · exact tube23
  · exact tube24
  · exact tube25
  · exact tube26
  · exact tube27
  · exact tube28
  · exact tube29
  · exact tube30
  · exact tube31
theorem ends (s : Fin 32) : endCheck (table s 0) (table s 1) (out s) 21=true := by
  fin_cases s
  · exact end0
  · exact end1
  · exact end2
  · exact end3
  · exact end4
  · exact end5
  · exact end6
  · exact end7
  · exact end8
  · exact end9
  · exact end10
  · exact end11
  · exact end12
  · exact end13
  · exact end14
  · exact end15
  · exact end16
  · exact end17
  · exact end18
  · exact end19
  · exact end20
  · exact end21
  · exact end22
  · exact end23
  · exact end24
  · exact end25
  · exact end26
  · exact end27
  · exact end28
  · exact end29
  · exact end30
  · exact end31
theorem passages (s : Fin 32) : CoarseEuler.passage (1/128) (boxSet (inlet (table s 0))) (boxSet (out s)) := by
  have h := checked0 s
  simp only [check,Bool.and_eq_true,decide_eq_true_eq] at h
  have fit : check physical (table s 0) (1/128) 16 64 21=true := by
    simp only [check,Bool.and_eq_true,decide_eq_true_eq]
    exact ⟨h.1,fun j=>h.2 ⟨j.val,by have := j.isLt; omega⟩⟩
  simpa only [Rat.cast_div,Rat.cast_one,Rat.cast_ofNat] using certified_passage physical_valid (by norm_num) fit (checked1 s) (tubes s) (ends s)
#print axioms checked0
#print axioms checked1
#print axioms passages
end HopfSpec.Round2hTaylor.Arc671
