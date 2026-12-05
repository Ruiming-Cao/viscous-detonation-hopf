import Round2uBatch1311P0
import Round2uBatch1311P1
import Round2uBatch1311P2
import Round2uBatch1311P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1311S0N1536 : Budget r1311Packed 1311 r1311Den 0 1536 385 := @join r1311Packed 1311 r1311Den 0 768 768 48 337 r1311Part0 r1311Part1
private theorem r1311S1536N1172 : Budget r1311Packed 1311 r1311Den 1536 1172 787 := @join r1311Packed 1311 r1311Den 1536 768 404 762 25 r1311Part2 r1311Part3
private theorem r1311S0N2708 : Budget r1311Packed 1311 r1311Den 0 2708 1172 := @join r1311Packed 1311 r1311Den 0 1536 1172 385 787 r1311S0N1536 r1311S1536N1172
theorem r1311 : (∑ j : Row, |coeff 1311 j|) ≤ 8/10^11 :=
  close_row 1311 (p:=r1311Packed) (d:=r1311Den) (b:=1172) r1311Bits r1311Scale (by decide) r1311S0N2708
#print axioms r1311
end HopfSpec.MixedReport.FrozenRows.RowBatch
