import Round2uBatch0981P0
import Round2uBatch0981P1
import Round2uBatch0981P2
import Round2uBatch0981P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0981S0N1536 : Budget r0981Packed 981 r0981Den 0 1536 1112 := @join r0981Packed 981 r0981Den 0 768 768 48 1064 r0981Part0 r0981Part1
private theorem r0981S1536N1172 : Budget r0981Packed 981 r0981Den 1536 1172 1373 := @join r0981Packed 981 r0981Den 1536 768 404 1348 25 r0981Part2 r0981Part3
private theorem r0981S0N2708 : Budget r0981Packed 981 r0981Den 0 2708 2485 := @join r0981Packed 981 r0981Den 0 1536 1172 1112 1373 r0981S0N1536 r0981S1536N1172
theorem r0981 : (∑ j : Row, |coeff 981 j|) ≤ 8/10^11 :=
  close_row 981 (p:=r0981Packed) (d:=r0981Den) (b:=2485) r0981Bits r0981Scale (by decide) r0981S0N2708
#print axioms r0981
end HopfSpec.MixedReport.FrozenRows.RowBatch
