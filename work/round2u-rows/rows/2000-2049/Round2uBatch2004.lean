import Round2uBatch2004P0
import Round2uBatch2004P1
import Round2uBatch2004P2
import Round2uBatch2004P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2004S0N1536 : Budget r2004Packed 2004 r2004Den 0 1536 96 := @join r2004Packed 2004 r2004Den 0 768 768 48 48 r2004Part0 r2004Part1
private theorem r2004S1536N1172 : Budget r2004Packed 2004 r2004Den 1536 1172 235 := @join r2004Packed 2004 r2004Den 1536 768 404 210 25 r2004Part2 r2004Part3
private theorem r2004S0N2708 : Budget r2004Packed 2004 r2004Den 0 2708 331 := @join r2004Packed 2004 r2004Den 0 1536 1172 96 235 r2004S0N1536 r2004S1536N1172
theorem r2004 : (∑ j : Row, |coeff 2004 j|) ≤ 8/10^11 :=
  close_row 2004 (p:=r2004Packed) (d:=r2004Den) (b:=331) r2004Bits r2004Scale (by decide) r2004S0N2708
#print axioms r2004
end HopfSpec.MixedReport.FrozenRows.RowBatch
