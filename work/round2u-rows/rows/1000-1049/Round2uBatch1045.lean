import Round2uBatch1045P0
import Round2uBatch1045P1
import Round2uBatch1045P2
import Round2uBatch1045P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1045S0N1536 : Budget r1045Packed 1045 r1045Den 0 1536 971 := @join r1045Packed 1045 r1045Den 0 768 768 48 923 r1045Part0 r1045Part1
private theorem r1045S1536N1172 : Budget r1045Packed 1045 r1045Den 1536 1172 1363 := @join r1045Packed 1045 r1045Den 1536 768 404 1338 25 r1045Part2 r1045Part3
private theorem r1045S0N2708 : Budget r1045Packed 1045 r1045Den 0 2708 2334 := @join r1045Packed 1045 r1045Den 0 1536 1172 971 1363 r1045S0N1536 r1045S1536N1172
theorem r1045 : (∑ j : Row, |coeff 1045 j|) ≤ 8/10^11 :=
  close_row 1045 (p:=r1045Packed) (d:=r1045Den) (b:=2334) r1045Bits r1045Scale (by decide) r1045S0N2708
#print axioms r1045
end HopfSpec.MixedReport.FrozenRows.RowBatch
