import Round2uBatch0446P0
import Round2uBatch0446P1
import Round2uBatch0446P2
import Round2uBatch0446P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0446S0N1536 : Budget r0446Packed 446 r0446Den 0 1536 3429 := @join r0446Packed 446 r0446Den 0 768 768 1020 2409 r0446Part0 r0446Part1
private theorem r0446S1536N1172 : Budget r0446Packed 446 r0446Den 1536 1172 2355 := @join r0446Packed 446 r0446Den 1536 768 404 2329 26 r0446Part2 r0446Part3
private theorem r0446S0N2708 : Budget r0446Packed 446 r0446Den 0 2708 5784 := @join r0446Packed 446 r0446Den 0 1536 1172 3429 2355 r0446S0N1536 r0446S1536N1172
theorem r0446 : (∑ j : Row, |coeff 446 j|) ≤ 8/10^11 :=
  close_row 446 (p:=r0446Packed) (d:=r0446Den) (b:=5784) r0446Bits r0446Scale (by decide) r0446S0N2708
#print axioms r0446
end HopfSpec.MixedReport.FrozenRows.RowBatch
