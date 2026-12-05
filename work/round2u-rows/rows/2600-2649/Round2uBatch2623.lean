import Round2uBatch2623P0
import Round2uBatch2623P1
import Round2uBatch2623P2
import Round2uBatch2623P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2623S0N1536 : Budget r2623Packed 2623 r2623Den 0 1536 96 := @join r2623Packed 2623 r2623Den 0 768 768 48 48 r2623Part0 r2623Part1
private theorem r2623S1536N1172 : Budget r2623Packed 2623 r2623Den 1536 1172 812 := @join r2623Packed 2623 r2623Den 1536 768 404 48 764 r2623Part2 r2623Part3
private theorem r2623S0N2708 : Budget r2623Packed 2623 r2623Den 0 2708 908 := @join r2623Packed 2623 r2623Den 0 1536 1172 96 812 r2623S0N1536 r2623S1536N1172
theorem r2623 : (∑ j : Row, |coeff 2623 j|) ≤ 8/10^11 :=
  close_row 2623 (p:=r2623Packed) (d:=r2623Den) (b:=908) r2623Bits r2623Scale (by decide) r2623S0N2708
#print axioms r2623
end HopfSpec.MixedReport.FrozenRows.RowBatch
