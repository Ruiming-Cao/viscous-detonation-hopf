import Round2uBatch2446P0
import Round2uBatch2446P1
import Round2uBatch2446P2
import Round2uBatch2446P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2446S0N1536 : Budget r2446Packed 2446 r2446Den 0 1536 96 := @join r2446Packed 2446 r2446Den 0 768 768 48 48 r2446Part0 r2446Part1
private theorem r2446S1536N1172 : Budget r2446Packed 2446 r2446Den 1536 1172 4219 := @join r2446Packed 2446 r2446Den 1536 768 404 48 4171 r2446Part2 r2446Part3
private theorem r2446S0N2708 : Budget r2446Packed 2446 r2446Den 0 2708 4315 := @join r2446Packed 2446 r2446Den 0 1536 1172 96 4219 r2446S0N1536 r2446S1536N1172
theorem r2446 : (∑ j : Row, |coeff 2446 j|) ≤ 8/10^11 :=
  close_row 2446 (p:=r2446Packed) (d:=r2446Den) (b:=4315) r2446Bits r2446Scale (by decide) r2446S0N2708
#print axioms r2446
end HopfSpec.MixedReport.FrozenRows.RowBatch
