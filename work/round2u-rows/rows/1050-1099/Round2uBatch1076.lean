import Round2uBatch1076P0
import Round2uBatch1076P1
import Round2uBatch1076P2
import Round2uBatch1076P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1076S0N1536 : Budget r1076Packed 1076 r1076Den 0 1536 407 := @join r1076Packed 1076 r1076Den 0 768 768 48 359 r1076Part0 r1076Part1
private theorem r1076S1536N1172 : Budget r1076Packed 1076 r1076Den 1536 1172 585 := @join r1076Packed 1076 r1076Den 1536 768 404 560 25 r1076Part2 r1076Part3
private theorem r1076S0N2708 : Budget r1076Packed 1076 r1076Den 0 2708 992 := @join r1076Packed 1076 r1076Den 0 1536 1172 407 585 r1076S0N1536 r1076S1536N1172
theorem r1076 : (∑ j : Row, |coeff 1076 j|) ≤ 8/10^11 :=
  close_row 1076 (p:=r1076Packed) (d:=r1076Den) (b:=992) r1076Bits r1076Scale (by decide) r1076S0N2708
#print axioms r1076
end HopfSpec.MixedReport.FrozenRows.RowBatch
