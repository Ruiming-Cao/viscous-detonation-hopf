import Round2uBatch1776P0
import Round2uBatch1776P1
import Round2uBatch1776P2
import Round2uBatch1776P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1776S0N1536 : Budget r1776Packed 1776 r1776Den 0 1536 96 := @join r1776Packed 1776 r1776Den 0 768 768 48 48 r1776Part0 r1776Part1
private theorem r1776S1536N1172 : Budget r1776Packed 1776 r1776Den 1536 1172 405 := @join r1776Packed 1776 r1776Den 1536 768 404 380 25 r1776Part2 r1776Part3
private theorem r1776S0N2708 : Budget r1776Packed 1776 r1776Den 0 2708 501 := @join r1776Packed 1776 r1776Den 0 1536 1172 96 405 r1776S0N1536 r1776S1536N1172
theorem r1776 : (∑ j : Row, |coeff 1776 j|) ≤ 8/10^11 :=
  close_row 1776 (p:=r1776Packed) (d:=r1776Den) (b:=501) r1776Bits r1776Scale (by decide) r1776S0N2708
#print axioms r1776
end HopfSpec.MixedReport.FrozenRows.RowBatch
