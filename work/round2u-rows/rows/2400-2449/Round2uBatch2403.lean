import Round2uBatch2403P0
import Round2uBatch2403P1
import Round2uBatch2403P2
import Round2uBatch2403P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2403S0N1536 : Budget r2403Packed 2403 r2403Den 0 1536 96 := @join r2403Packed 2403 r2403Den 0 768 768 48 48 r2403Part0 r2403Part1
private theorem r2403S1536N1172 : Budget r2403Packed 2403 r2403Den 1536 1172 736 := @join r2403Packed 2403 r2403Den 1536 768 404 48 688 r2403Part2 r2403Part3
private theorem r2403S0N2708 : Budget r2403Packed 2403 r2403Den 0 2708 832 := @join r2403Packed 2403 r2403Den 0 1536 1172 96 736 r2403S0N1536 r2403S1536N1172
theorem r2403 : (∑ j : Row, |coeff 2403 j|) ≤ 8/10^11 :=
  close_row 2403 (p:=r2403Packed) (d:=r2403Den) (b:=832) r2403Bits r2403Scale (by decide) r2403S0N2708
#print axioms r2403
end HopfSpec.MixedReport.FrozenRows.RowBatch
