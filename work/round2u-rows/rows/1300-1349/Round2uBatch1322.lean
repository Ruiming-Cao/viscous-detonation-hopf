import Round2uBatch1322P0
import Round2uBatch1322P1
import Round2uBatch1322P2
import Round2uBatch1322P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1322S0N1536 : Budget r1322Packed 1322 r1322Den 0 1536 861 := @join r1322Packed 1322 r1322Den 0 768 768 48 813 r1322Part0 r1322Part1
private theorem r1322S1536N1172 : Budget r1322Packed 1322 r1322Den 1536 1172 2511 := @join r1322Packed 1322 r1322Den 1536 768 404 2486 25 r1322Part2 r1322Part3
private theorem r1322S0N2708 : Budget r1322Packed 1322 r1322Den 0 2708 3372 := @join r1322Packed 1322 r1322Den 0 1536 1172 861 2511 r1322S0N1536 r1322S1536N1172
theorem r1322 : (∑ j : Row, |coeff 1322 j|) ≤ 8/10^11 :=
  close_row 1322 (p:=r1322Packed) (d:=r1322Den) (b:=3372) r1322Bits r1322Scale (by decide) r1322S0N2708
#print axioms r1322
end HopfSpec.MixedReport.FrozenRows.RowBatch
