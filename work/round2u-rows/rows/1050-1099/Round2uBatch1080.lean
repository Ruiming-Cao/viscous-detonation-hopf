import Round2uBatch1080P0
import Round2uBatch1080P1
import Round2uBatch1080P2
import Round2uBatch1080P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1080S0N1536 : Budget r1080Packed 1080 r1080Den 0 1536 423 := @join r1080Packed 1080 r1080Den 0 768 768 48 375 r1080Part0 r1080Part1
private theorem r1080S1536N1172 : Budget r1080Packed 1080 r1080Den 1536 1172 617 := @join r1080Packed 1080 r1080Den 1536 768 404 592 25 r1080Part2 r1080Part3
private theorem r1080S0N2708 : Budget r1080Packed 1080 r1080Den 0 2708 1040 := @join r1080Packed 1080 r1080Den 0 1536 1172 423 617 r1080S0N1536 r1080S1536N1172
theorem r1080 : (∑ j : Row, |coeff 1080 j|) ≤ 8/10^11 :=
  close_row 1080 (p:=r1080Packed) (d:=r1080Den) (b:=1040) r1080Bits r1080Scale (by decide) r1080S0N2708
#print axioms r1080
end HopfSpec.MixedReport.FrozenRows.RowBatch
