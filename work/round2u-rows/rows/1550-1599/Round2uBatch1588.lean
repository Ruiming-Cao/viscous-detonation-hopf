import Round2uBatch1588P0
import Round2uBatch1588P1
import Round2uBatch1588P2
import Round2uBatch1588P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1588S0N1536 : Budget r1588Packed 1588 r1588Den 0 1536 96 := @join r1588Packed 1588 r1588Den 0 768 768 48 48 r1588Part0 r1588Part1
private theorem r1588S1536N1172 : Budget r1588Packed 1588 r1588Den 1536 1172 521 := @join r1588Packed 1588 r1588Den 1536 768 404 496 25 r1588Part2 r1588Part3
private theorem r1588S0N2708 : Budget r1588Packed 1588 r1588Den 0 2708 617 := @join r1588Packed 1588 r1588Den 0 1536 1172 96 521 r1588S0N1536 r1588S1536N1172
theorem r1588 : (∑ j : Row, |coeff 1588 j|) ≤ 8/10^11 :=
  close_row 1588 (p:=r1588Packed) (d:=r1588Den) (b:=617) r1588Bits r1588Scale (by decide) r1588S0N2708
#print axioms r1588
end HopfSpec.MixedReport.FrozenRows.RowBatch
