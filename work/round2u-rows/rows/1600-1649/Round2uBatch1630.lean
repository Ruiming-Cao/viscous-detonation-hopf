import Round2uBatch1630P0
import Round2uBatch1630P1
import Round2uBatch1630P2
import Round2uBatch1630P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1630S0N1536 : Budget r1630Packed 1630 r1630Den 0 1536 96 := @join r1630Packed 1630 r1630Den 0 768 768 48 48 r1630Part0 r1630Part1
private theorem r1630S1536N1172 : Budget r1630Packed 1630 r1630Den 1536 1172 1958 := @join r1630Packed 1630 r1630Den 1536 768 404 1933 25 r1630Part2 r1630Part3
private theorem r1630S0N2708 : Budget r1630Packed 1630 r1630Den 0 2708 2054 := @join r1630Packed 1630 r1630Den 0 1536 1172 96 1958 r1630S0N1536 r1630S1536N1172
theorem r1630 : (∑ j : Row, |coeff 1630 j|) ≤ 8/10^11 :=
  close_row 1630 (p:=r1630Packed) (d:=r1630Den) (b:=2054) r1630Bits r1630Scale (by decide) r1630S0N2708
#print axioms r1630
end HopfSpec.MixedReport.FrozenRows.RowBatch
