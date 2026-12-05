import Round2uBatch0905P0
import Round2uBatch0905P1
import Round2uBatch0905P2
import Round2uBatch0905P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0905S0N1536 : Budget r0905Packed 905 r0905Den 0 1536 1219 := @join r0905Packed 905 r0905Den 0 768 768 48 1171 r0905Part0 r0905Part1
private theorem r0905S1536N1172 : Budget r0905Packed 905 r0905Den 1536 1172 1396 := @join r0905Packed 905 r0905Den 1536 768 404 1371 25 r0905Part2 r0905Part3
private theorem r0905S0N2708 : Budget r0905Packed 905 r0905Den 0 2708 2615 := @join r0905Packed 905 r0905Den 0 1536 1172 1219 1396 r0905S0N1536 r0905S1536N1172
theorem r0905 : (∑ j : Row, |coeff 905 j|) ≤ 8/10^11 :=
  close_row 905 (p:=r0905Packed) (d:=r0905Den) (b:=2615) r0905Bits r0905Scale (by decide) r0905S0N2708
#print axioms r0905
end HopfSpec.MixedReport.FrozenRows.RowBatch
