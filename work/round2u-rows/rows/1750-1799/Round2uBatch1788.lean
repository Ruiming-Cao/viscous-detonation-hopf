import Round2uBatch1788P0
import Round2uBatch1788P1
import Round2uBatch1788P2
import Round2uBatch1788P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1788S0N1536 : Budget r1788Packed 1788 r1788Den 0 1536 96 := @join r1788Packed 1788 r1788Den 0 768 768 48 48 r1788Part0 r1788Part1
private theorem r1788S1536N1172 : Budget r1788Packed 1788 r1788Den 1536 1172 411 := @join r1788Packed 1788 r1788Den 1536 768 404 386 25 r1788Part2 r1788Part3
private theorem r1788S0N2708 : Budget r1788Packed 1788 r1788Den 0 2708 507 := @join r1788Packed 1788 r1788Den 0 1536 1172 96 411 r1788S0N1536 r1788S1536N1172
theorem r1788 : (∑ j : Row, |coeff 1788 j|) ≤ 8/10^11 :=
  close_row 1788 (p:=r1788Packed) (d:=r1788Den) (b:=507) r1788Bits r1788Scale (by decide) r1788S0N2708
#print axioms r1788
end HopfSpec.MixedReport.FrozenRows.RowBatch
