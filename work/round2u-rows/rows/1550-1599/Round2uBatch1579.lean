import Round2uBatch1579P0
import Round2uBatch1579P1
import Round2uBatch1579P2
import Round2uBatch1579P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1579S0N1536 : Budget r1579Packed 1579 r1579Den 0 1536 96 := @join r1579Packed 1579 r1579Den 0 768 768 48 48 r1579Part0 r1579Part1
private theorem r1579S1536N1172 : Budget r1579Packed 1579 r1579Den 1536 1172 755 := @join r1579Packed 1579 r1579Den 1536 768 404 730 25 r1579Part2 r1579Part3
private theorem r1579S0N2708 : Budget r1579Packed 1579 r1579Den 0 2708 851 := @join r1579Packed 1579 r1579Den 0 1536 1172 96 755 r1579S0N1536 r1579S1536N1172
theorem r1579 : (∑ j : Row, |coeff 1579 j|) ≤ 8/10^11 :=
  close_row 1579 (p:=r1579Packed) (d:=r1579Den) (b:=851) r1579Bits r1579Scale (by decide) r1579S0N2708
#print axioms r1579
end HopfSpec.MixedReport.FrozenRows.RowBatch
