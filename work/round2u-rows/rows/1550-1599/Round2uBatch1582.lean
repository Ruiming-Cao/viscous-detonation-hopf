import Round2uBatch1582P0
import Round2uBatch1582P1
import Round2uBatch1582P2
import Round2uBatch1582P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1582S0N1536 : Budget r1582Packed 1582 r1582Den 0 1536 96 := @join r1582Packed 1582 r1582Den 0 768 768 48 48 r1582Part0 r1582Part1
private theorem r1582S1536N1172 : Budget r1582Packed 1582 r1582Den 1536 1172 2220 := @join r1582Packed 1582 r1582Den 1536 768 404 2194 26 r1582Part2 r1582Part3
private theorem r1582S0N2708 : Budget r1582Packed 1582 r1582Den 0 2708 2316 := @join r1582Packed 1582 r1582Den 0 1536 1172 96 2220 r1582S0N1536 r1582S1536N1172
theorem r1582 : (∑ j : Row, |coeff 1582 j|) ≤ 8/10^11 :=
  close_row 1582 (p:=r1582Packed) (d:=r1582Den) (b:=2316) r1582Bits r1582Scale (by decide) r1582S0N2708
#print axioms r1582
end HopfSpec.MixedReport.FrozenRows.RowBatch
