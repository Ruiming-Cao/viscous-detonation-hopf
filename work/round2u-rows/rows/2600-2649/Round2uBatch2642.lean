import Round2uBatch2642P0
import Round2uBatch2642P1
import Round2uBatch2642P2
import Round2uBatch2642P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2642S0N1536 : Budget r2642Packed 2642 r2642Den 0 1536 96 := @join r2642Packed 2642 r2642Den 0 768 768 48 48 r2642Part0 r2642Part1
private theorem r2642S1536N1172 : Budget r2642Packed 2642 r2642Den 1536 1172 3244 := @join r2642Packed 2642 r2642Den 1536 768 404 48 3196 r2642Part2 r2642Part3
private theorem r2642S0N2708 : Budget r2642Packed 2642 r2642Den 0 2708 3340 := @join r2642Packed 2642 r2642Den 0 1536 1172 96 3244 r2642S0N1536 r2642S1536N1172
theorem r2642 : (∑ j : Row, |coeff 2642 j|) ≤ 8/10^11 :=
  close_row 2642 (p:=r2642Packed) (d:=r2642Den) (b:=3340) r2642Bits r2642Scale (by decide) r2642S0N2708
#print axioms r2642
end HopfSpec.MixedReport.FrozenRows.RowBatch
