import Round2uBatch1446P0
import Round2uBatch1446P1
import Round2uBatch1446P2
import Round2uBatch1446P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1446S0N1536 : Budget r1446Packed 1446 r1446Den 0 1536 408 := @join r1446Packed 1446 r1446Den 0 768 768 48 360 r1446Part0 r1446Part1
private theorem r1446S1536N1172 : Budget r1446Packed 1446 r1446Den 1536 1172 2248 := @join r1446Packed 1446 r1446Den 1536 768 404 2222 26 r1446Part2 r1446Part3
private theorem r1446S0N2708 : Budget r1446Packed 1446 r1446Den 0 2708 2656 := @join r1446Packed 1446 r1446Den 0 1536 1172 408 2248 r1446S0N1536 r1446S1536N1172
theorem r1446 : (∑ j : Row, |coeff 1446 j|) ≤ 8/10^11 :=
  close_row 1446 (p:=r1446Packed) (d:=r1446Den) (b:=2656) r1446Bits r1446Scale (by decide) r1446S0N2708
#print axioms r1446
end HopfSpec.MixedReport.FrozenRows.RowBatch
