import Round2uBatch2083P0
import Round2uBatch2083P1
import Round2uBatch2083P2
import Round2uBatch2083P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2083S0N1536 : Budget r2083Packed 2083 r2083Den 0 1536 96 := @join r2083Packed 2083 r2083Den 0 768 768 48 48 r2083Part0 r2083Part1
private theorem r2083S1536N1172 : Budget r2083Packed 2083 r2083Den 1536 1172 247 := @join r2083Packed 2083 r2083Den 1536 768 404 222 25 r2083Part2 r2083Part3
private theorem r2083S0N2708 : Budget r2083Packed 2083 r2083Den 0 2708 343 := @join r2083Packed 2083 r2083Den 0 1536 1172 96 247 r2083S0N1536 r2083S1536N1172
theorem r2083 : (∑ j : Row, |coeff 2083 j|) ≤ 8/10^11 :=
  close_row 2083 (p:=r2083Packed) (d:=r2083Den) (b:=343) r2083Bits r2083Scale (by decide) r2083S0N2708
#print axioms r2083
end HopfSpec.MixedReport.FrozenRows.RowBatch
