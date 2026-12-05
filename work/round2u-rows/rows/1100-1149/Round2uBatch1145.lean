import Round2uBatch1145P0
import Round2uBatch1145P1
import Round2uBatch1145P2
import Round2uBatch1145P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1145S0N1536 : Budget r1145Packed 1145 r1145Den 0 1536 785 := @join r1145Packed 1145 r1145Den 0 768 768 48 737 r1145Part0 r1145Part1
private theorem r1145S1536N1172 : Budget r1145Packed 1145 r1145Den 1536 1172 1477 := @join r1145Packed 1145 r1145Den 1536 768 404 1452 25 r1145Part2 r1145Part3
private theorem r1145S0N2708 : Budget r1145Packed 1145 r1145Den 0 2708 2262 := @join r1145Packed 1145 r1145Den 0 1536 1172 785 1477 r1145S0N1536 r1145S1536N1172
theorem r1145 : (∑ j : Row, |coeff 1145 j|) ≤ 8/10^11 :=
  close_row 1145 (p:=r1145Packed) (d:=r1145Den) (b:=2262) r1145Bits r1145Scale (by decide) r1145S0N2708
#print axioms r1145
end HopfSpec.MixedReport.FrozenRows.RowBatch
