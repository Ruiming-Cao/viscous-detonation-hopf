import Round2uBatch0925P0
import Round2uBatch0925P1
import Round2uBatch0925P2
import Round2uBatch0925P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0925S0N1536 : Budget r0925Packed 925 r0925Den 0 1536 1114 := @join r0925Packed 925 r0925Den 0 768 768 48 1066 r0925Part0 r0925Part1
private theorem r0925S1536N1172 : Budget r0925Packed 925 r0925Den 1536 1172 1362 := @join r0925Packed 925 r0925Den 1536 768 404 1337 25 r0925Part2 r0925Part3
private theorem r0925S0N2708 : Budget r0925Packed 925 r0925Den 0 2708 2476 := @join r0925Packed 925 r0925Den 0 1536 1172 1114 1362 r0925S0N1536 r0925S1536N1172
theorem r0925 : (∑ j : Row, |coeff 925 j|) ≤ 8/10^11 :=
  close_row 925 (p:=r0925Packed) (d:=r0925Den) (b:=2476) r0925Bits r0925Scale (by decide) r0925S0N2708
#print axioms r0925
end HopfSpec.MixedReport.FrozenRows.RowBatch
