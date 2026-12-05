import Round2uBatch2696P0
import Round2uBatch2696P1
import Round2uBatch2696P2
import Round2uBatch2696P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2696S0N1536 : Budget r2696Packed 2696 r2696Den 0 1536 96 := @join r2696Packed 2696 r2696Den 0 768 768 48 48 r2696Part0 r2696Part1
private theorem r2696S1536N1172 : Budget r2696Packed 2696 r2696Den 1536 1172 76 := @join r2696Packed 2696 r2696Den 1536 768 404 48 28 r2696Part2 r2696Part3
private theorem r2696S0N2708 : Budget r2696Packed 2696 r2696Den 0 2708 172 := @join r2696Packed 2696 r2696Den 0 1536 1172 96 76 r2696S0N1536 r2696S1536N1172
theorem r2696 : (∑ j : Row, |coeff 2696 j|) ≤ 8/10^11 :=
  close_row 2696 (p:=r2696Packed) (d:=r2696Den) (b:=172) r2696Bits r2696Scale (by decide) r2696S0N2708
#print axioms r2696
end HopfSpec.MixedReport.FrozenRows.RowBatch
