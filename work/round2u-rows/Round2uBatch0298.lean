import Round2uBatch0298P0
import Round2uBatch0298P1
import Round2uBatch0298P2
import Round2uBatch0298P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0298S0N1536 : Budget r0298Packed 298 r0298Den 0 1536 3845 := @join r0298Packed 298 r0298Den 0 768 768 1452 2393 r0298Part0 r0298Part1
private theorem r0298S1536N1172 : Budget r0298Packed 298 r0298Den 1536 1172 2438 := @join r0298Packed 298 r0298Den 1536 768 404 2413 25 r0298Part2 r0298Part3
private theorem r0298S0N2708 : Budget r0298Packed 298 r0298Den 0 2708 6283 := @join r0298Packed 298 r0298Den 0 1536 1172 3845 2438 r0298S0N1536 r0298S1536N1172
theorem r0298 : (∑ j : Row, |coeff 298 j|) ≤ 8/10^11 :=
  close_row 298 (p:=r0298Packed) (d:=r0298Den) (b:=6283) r0298Bits r0298Scale (by decide) r0298S0N2708
#print axioms r0298
end HopfSpec.MixedReport.FrozenRows.RowBatch
