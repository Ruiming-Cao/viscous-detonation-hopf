import Round2uBatch1590P0
import Round2uBatch1590P1
import Round2uBatch1590P2
import Round2uBatch1590P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1590S0N1536 : Budget r1590Packed 1590 r1590Den 0 1536 96 := @join r1590Packed 1590 r1590Den 0 768 768 48 48 r1590Part0 r1590Part1
private theorem r1590S1536N1172 : Budget r1590Packed 1590 r1590Den 1536 1172 2108 := @join r1590Packed 1590 r1590Den 1536 768 404 2082 26 r1590Part2 r1590Part3
private theorem r1590S0N2708 : Budget r1590Packed 1590 r1590Den 0 2708 2204 := @join r1590Packed 1590 r1590Den 0 1536 1172 96 2108 r1590S0N1536 r1590S1536N1172
theorem r1590 : (∑ j : Row, |coeff 1590 j|) ≤ 8/10^11 :=
  close_row 1590 (p:=r1590Packed) (d:=r1590Den) (b:=2204) r1590Bits r1590Scale (by decide) r1590S0N2708
#print axioms r1590
end HopfSpec.MixedReport.FrozenRows.RowBatch
