import Round2uBatch1905P0
import Round2uBatch1905P1
import Round2uBatch1905P2
import Round2uBatch1905P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1905S0N1536 : Budget r1905Packed 1905 r1905Den 0 1536 96 := @join r1905Packed 1905 r1905Den 0 768 768 48 48 r1905Part0 r1905Part1
private theorem r1905S1536N1172 : Budget r1905Packed 1905 r1905Den 1536 1172 642 := @join r1905Packed 1905 r1905Den 1536 768 404 617 25 r1905Part2 r1905Part3
private theorem r1905S0N2708 : Budget r1905Packed 1905 r1905Den 0 2708 738 := @join r1905Packed 1905 r1905Den 0 1536 1172 96 642 r1905S0N1536 r1905S1536N1172
theorem r1905 : (∑ j : Row, |coeff 1905 j|) ≤ 8/10^11 :=
  close_row 1905 (p:=r1905Packed) (d:=r1905Den) (b:=738) r1905Bits r1905Scale (by decide) r1905S0N2708
#print axioms r1905
end HopfSpec.MixedReport.FrozenRows.RowBatch
