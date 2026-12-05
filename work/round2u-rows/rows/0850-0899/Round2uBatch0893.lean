import Round2uBatch0893P0
import Round2uBatch0893P1
import Round2uBatch0893P2
import Round2uBatch0893P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0893S0N1536 : Budget r0893Packed 893 r0893Den 0 1536 1255 := @join r0893Packed 893 r0893Den 0 768 768 48 1207 r0893Part0 r0893Part1
private theorem r0893S1536N1172 : Budget r0893Packed 893 r0893Den 1536 1172 1416 := @join r0893Packed 893 r0893Den 1536 768 404 1391 25 r0893Part2 r0893Part3
private theorem r0893S0N2708 : Budget r0893Packed 893 r0893Den 0 2708 2671 := @join r0893Packed 893 r0893Den 0 1536 1172 1255 1416 r0893S0N1536 r0893S1536N1172
theorem r0893 : (∑ j : Row, |coeff 893 j|) ≤ 8/10^11 :=
  close_row 893 (p:=r0893Packed) (d:=r0893Den) (b:=2671) r0893Bits r0893Scale (by decide) r0893S0N2708
#print axioms r0893
end HopfSpec.MixedReport.FrozenRows.RowBatch
