import Round2uBatch2052P0
import Round2uBatch2052P1
import Round2uBatch2052P2
import Round2uBatch2052P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2052S0N1536 : Budget r2052Packed 2052 r2052Den 0 1536 96 := @join r2052Packed 2052 r2052Den 0 768 768 48 48 r2052Part0 r2052Part1
private theorem r2052S1536N1172 : Budget r2052Packed 2052 r2052Den 1536 1172 180 := @join r2052Packed 2052 r2052Den 1536 768 404 155 25 r2052Part2 r2052Part3
private theorem r2052S0N2708 : Budget r2052Packed 2052 r2052Den 0 2708 276 := @join r2052Packed 2052 r2052Den 0 1536 1172 96 180 r2052S0N1536 r2052S1536N1172
theorem r2052 : (∑ j : Row, |coeff 2052 j|) ≤ 8/10^11 :=
  close_row 2052 (p:=r2052Packed) (d:=r2052Den) (b:=276) r2052Bits r2052Scale (by decide) r2052S0N2708
#print axioms r2052
end HopfSpec.MixedReport.FrozenRows.RowBatch
