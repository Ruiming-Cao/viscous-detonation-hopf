import Round2uBatch0145P0
import Round2uBatch0145P1
import Round2uBatch0145P2
import Round2uBatch0145P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0145S0N1536 : Budget r0145Packed 145 r0145Den 0 1536 2287 := @join r0145Packed 145 r0145Den 0 768 768 1051 1236 r0145Part0 r0145Part1
private theorem r0145S1536N1172 : Budget r0145Packed 145 r0145Den 1536 1172 1426 := @join r0145Packed 145 r0145Den 1536 768 404 1401 25 r0145Part2 r0145Part3
private theorem r0145S0N2708 : Budget r0145Packed 145 r0145Den 0 2708 3713 := @join r0145Packed 145 r0145Den 0 1536 1172 2287 1426 r0145S0N1536 r0145S1536N1172
theorem r0145 : (∑ j : Row, |coeff 145 j|) ≤ 8/10^11 :=
  close_row 145 (p:=r0145Packed) (d:=r0145Den) (b:=3713) r0145Bits r0145Scale (by decide) r0145S0N2708
#print axioms r0145
end HopfSpec.MixedReport.FrozenRows.RowBatch
