import Round2uBatch2701P0
import Round2uBatch2701P1
import Round2uBatch2701P2
import Round2uBatch2701P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2701S0N1536 : Budget r2701Packed 2701 r2701Den 0 1536 96 := @join r2701Packed 2701 r2701Den 0 768 768 48 48 r2701Part0 r2701Part1
private theorem r2701S1536N1172 : Budget r2701Packed 2701 r2701Den 1536 1172 75 := @join r2701Packed 2701 r2701Den 1536 768 404 48 27 r2701Part2 r2701Part3
private theorem r2701S0N2708 : Budget r2701Packed 2701 r2701Den 0 2708 171 := @join r2701Packed 2701 r2701Den 0 1536 1172 96 75 r2701S0N1536 r2701S1536N1172
theorem r2701 : (∑ j : Row, |coeff 2701 j|) ≤ 8/10^11 :=
  close_row 2701 (p:=r2701Packed) (d:=r2701Den) (b:=171) r2701Bits r2701Scale (by decide) r2701S0N2708
#print axioms r2701
end HopfSpec.MixedReport.FrozenRows.RowBatch
