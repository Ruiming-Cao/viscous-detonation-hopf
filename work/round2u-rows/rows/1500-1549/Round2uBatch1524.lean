import Round2uBatch1524P0
import Round2uBatch1524P1
import Round2uBatch1524P2
import Round2uBatch1524P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1524S0N1536 : Budget r1524Packed 1524 r1524Den 0 1536 105 := @join r1524Packed 1524 r1524Den 0 768 768 48 57 r1524Part0 r1524Part1
private theorem r1524S1536N1172 : Budget r1524Packed 1524 r1524Den 1536 1172 583 := @join r1524Packed 1524 r1524Den 1536 768 404 558 25 r1524Part2 r1524Part3
private theorem r1524S0N2708 : Budget r1524Packed 1524 r1524Den 0 2708 688 := @join r1524Packed 1524 r1524Den 0 1536 1172 105 583 r1524S0N1536 r1524S1536N1172
theorem r1524 : (∑ j : Row, |coeff 1524 j|) ≤ 8/10^11 :=
  close_row 1524 (p:=r1524Packed) (d:=r1524Den) (b:=688) r1524Bits r1524Scale (by decide) r1524S0N2708
#print axioms r1524
end HopfSpec.MixedReport.FrozenRows.RowBatch
