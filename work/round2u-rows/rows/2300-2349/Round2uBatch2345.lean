import Round2uBatch2345P0
import Round2uBatch2345P1
import Round2uBatch2345P2
import Round2uBatch2345P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2345S0N1536 : Budget r2345Packed 2345 r2345Den 0 1536 96 := @join r2345Packed 2345 r2345Den 0 768 768 48 48 r2345Part0 r2345Part1
private theorem r2345S1536N1172 : Budget r2345Packed 2345 r2345Den 1536 1172 417 := @join r2345Packed 2345 r2345Den 1536 768 404 48 369 r2345Part2 r2345Part3
private theorem r2345S0N2708 : Budget r2345Packed 2345 r2345Den 0 2708 513 := @join r2345Packed 2345 r2345Den 0 1536 1172 96 417 r2345S0N1536 r2345S1536N1172
theorem r2345 : (∑ j : Row, |coeff 2345 j|) ≤ 8/10^11 :=
  close_row 2345 (p:=r2345Packed) (d:=r2345Den) (b:=513) r2345Bits r2345Scale (by decide) r2345S0N2708
#print axioms r2345
end HopfSpec.MixedReport.FrozenRows.RowBatch
