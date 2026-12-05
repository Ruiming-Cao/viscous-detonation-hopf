import Round2uBatch2427P0
import Round2uBatch2427P1
import Round2uBatch2427P2
import Round2uBatch2427P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2427S0N1536 : Budget r2427Packed 2427 r2427Den 0 1536 96 := @join r2427Packed 2427 r2427Den 0 768 768 48 48 r2427Part0 r2427Part1
private theorem r2427S1536N1172 : Budget r2427Packed 2427 r2427Den 1536 1172 1023 := @join r2427Packed 2427 r2427Den 1536 768 404 48 975 r2427Part2 r2427Part3
private theorem r2427S0N2708 : Budget r2427Packed 2427 r2427Den 0 2708 1119 := @join r2427Packed 2427 r2427Den 0 1536 1172 96 1023 r2427S0N1536 r2427S1536N1172
theorem r2427 : (∑ j : Row, |coeff 2427 j|) ≤ 8/10^11 :=
  close_row 2427 (p:=r2427Packed) (d:=r2427Den) (b:=1119) r2427Bits r2427Scale (by decide) r2427S0N2708
#print axioms r2427
end HopfSpec.MixedReport.FrozenRows.RowBatch
