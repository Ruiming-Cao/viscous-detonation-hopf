import Round2uBatch1427P0
import Round2uBatch1427P1
import Round2uBatch1427P2
import Round2uBatch1427P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1427S0N1536 : Budget r1427Packed 1427 r1427Den 0 1536 259 := @join r1427Packed 1427 r1427Den 0 768 768 48 211 r1427Part0 r1427Part1
private theorem r1427S1536N1172 : Budget r1427Packed 1427 r1427Den 1536 1172 815 := @join r1427Packed 1427 r1427Den 1536 768 404 790 25 r1427Part2 r1427Part3
private theorem r1427S0N2708 : Budget r1427Packed 1427 r1427Den 0 2708 1074 := @join r1427Packed 1427 r1427Den 0 1536 1172 259 815 r1427S0N1536 r1427S1536N1172
theorem r1427 : (∑ j : Row, |coeff 1427 j|) ≤ 8/10^11 :=
  close_row 1427 (p:=r1427Packed) (d:=r1427Den) (b:=1074) r1427Bits r1427Scale (by decide) r1427S0N2708
#print axioms r1427
end HopfSpec.MixedReport.FrozenRows.RowBatch
