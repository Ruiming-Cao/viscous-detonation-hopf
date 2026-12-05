import Round2uBatch2198P0
import Round2uBatch2198P1
import Round2uBatch2198P2
import Round2uBatch2198P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2198S0N1536 : Budget r2198Packed 2198 r2198Den 0 1536 96 := @join r2198Packed 2198 r2198Den 0 768 768 48 48 r2198Part0 r2198Part1
private theorem r2198S1536N1172 : Budget r2198Packed 2198 r2198Den 1536 1172 256 := @join r2198Packed 2198 r2198Den 1536 768 404 221 35 r2198Part2 r2198Part3
private theorem r2198S0N2708 : Budget r2198Packed 2198 r2198Den 0 2708 352 := @join r2198Packed 2198 r2198Den 0 1536 1172 96 256 r2198S0N1536 r2198S1536N1172
theorem r2198 : (∑ j : Row, |coeff 2198 j|) ≤ 8/10^11 :=
  close_row 2198 (p:=r2198Packed) (d:=r2198Den) (b:=352) r2198Bits r2198Scale (by decide) r2198S0N2708
#print axioms r2198
end HopfSpec.MixedReport.FrozenRows.RowBatch
