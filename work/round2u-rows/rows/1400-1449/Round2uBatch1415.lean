import Round2uBatch1415P0
import Round2uBatch1415P1
import Round2uBatch1415P2
import Round2uBatch1415P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1415S0N1536 : Budget r1415Packed 1415 r1415Den 0 1536 253 := @join r1415Packed 1415 r1415Den 0 768 768 48 205 r1415Part0 r1415Part1
private theorem r1415S1536N1172 : Budget r1415Packed 1415 r1415Den 1536 1172 805 := @join r1415Packed 1415 r1415Den 1536 768 404 780 25 r1415Part2 r1415Part3
private theorem r1415S0N2708 : Budget r1415Packed 1415 r1415Den 0 2708 1058 := @join r1415Packed 1415 r1415Den 0 1536 1172 253 805 r1415S0N1536 r1415S1536N1172
theorem r1415 : (∑ j : Row, |coeff 1415 j|) ≤ 8/10^11 :=
  close_row 1415 (p:=r1415Packed) (d:=r1415Den) (b:=1058) r1415Bits r1415Scale (by decide) r1415S0N2708
#print axioms r1415
end HopfSpec.MixedReport.FrozenRows.RowBatch
