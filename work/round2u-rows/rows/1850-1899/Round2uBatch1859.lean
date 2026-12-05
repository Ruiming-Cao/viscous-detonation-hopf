import Round2uBatch1859P0
import Round2uBatch1859P1
import Round2uBatch1859P2
import Round2uBatch1859P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1859S0N1536 : Budget r1859Packed 1859 r1859Den 0 1536 96 := @join r1859Packed 1859 r1859Den 0 768 768 48 48 r1859Part0 r1859Part1
private theorem r1859S1536N1172 : Budget r1859Packed 1859 r1859Den 1536 1172 444 := @join r1859Packed 1859 r1859Den 1536 768 404 419 25 r1859Part2 r1859Part3
private theorem r1859S0N2708 : Budget r1859Packed 1859 r1859Den 0 2708 540 := @join r1859Packed 1859 r1859Den 0 1536 1172 96 444 r1859S0N1536 r1859S1536N1172
theorem r1859 : (∑ j : Row, |coeff 1859 j|) ≤ 8/10^11 :=
  close_row 1859 (p:=r1859Packed) (d:=r1859Den) (b:=540) r1859Bits r1859Scale (by decide) r1859S0N2708
#print axioms r1859
end HopfSpec.MixedReport.FrozenRows.RowBatch
