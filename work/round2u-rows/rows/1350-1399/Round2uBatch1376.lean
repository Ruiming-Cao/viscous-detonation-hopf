import Round2uBatch1376P0
import Round2uBatch1376P1
import Round2uBatch1376P2
import Round2uBatch1376P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1376S0N1536 : Budget r1376Packed 1376 r1376Den 0 1536 228 := @join r1376Packed 1376 r1376Den 0 768 768 48 180 r1376Part0 r1376Part1
private theorem r1376S1536N1172 : Budget r1376Packed 1376 r1376Den 1536 1172 584 := @join r1376Packed 1376 r1376Den 1536 768 404 559 25 r1376Part2 r1376Part3
private theorem r1376S0N2708 : Budget r1376Packed 1376 r1376Den 0 2708 812 := @join r1376Packed 1376 r1376Den 0 1536 1172 228 584 r1376S0N1536 r1376S1536N1172
theorem r1376 : (∑ j : Row, |coeff 1376 j|) ≤ 8/10^11 :=
  close_row 1376 (p:=r1376Packed) (d:=r1376Den) (b:=812) r1376Bits r1376Scale (by decide) r1376S0N2708
#print axioms r1376
end HopfSpec.MixedReport.FrozenRows.RowBatch
