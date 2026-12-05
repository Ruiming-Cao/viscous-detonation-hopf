import Round2uBatch1341P0
import Round2uBatch1341P1
import Round2uBatch1341P2
import Round2uBatch1341P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1341S0N1536 : Budget r1341Packed 1341 r1341Den 0 1536 514 := @join r1341Packed 1341 r1341Den 0 768 768 48 466 r1341Part0 r1341Part1
private theorem r1341S1536N1172 : Budget r1341Packed 1341 r1341Den 1536 1172 1434 := @join r1341Packed 1341 r1341Den 1536 768 404 1409 25 r1341Part2 r1341Part3
private theorem r1341S0N2708 : Budget r1341Packed 1341 r1341Den 0 2708 1948 := @join r1341Packed 1341 r1341Den 0 1536 1172 514 1434 r1341S0N1536 r1341S1536N1172
theorem r1341 : (∑ j : Row, |coeff 1341 j|) ≤ 8/10^11 :=
  close_row 1341 (p:=r1341Packed) (d:=r1341Den) (b:=1948) r1341Bits r1341Scale (by decide) r1341S0N2708
#print axioms r1341
end HopfSpec.MixedReport.FrozenRows.RowBatch
