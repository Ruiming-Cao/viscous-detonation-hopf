import Round2uBatch1388P0
import Round2uBatch1388P1
import Round2uBatch1388P2
import Round2uBatch1388P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1388S0N1536 : Budget r1388Packed 1388 r1388Den 0 1536 211 := @join r1388Packed 1388 r1388Den 0 768 768 48 163 r1388Part0 r1388Part1
private theorem r1388S1536N1172 : Budget r1388Packed 1388 r1388Den 1536 1172 611 := @join r1388Packed 1388 r1388Den 1536 768 404 586 25 r1388Part2 r1388Part3
private theorem r1388S0N2708 : Budget r1388Packed 1388 r1388Den 0 2708 822 := @join r1388Packed 1388 r1388Den 0 1536 1172 211 611 r1388S0N1536 r1388S1536N1172
theorem r1388 : (∑ j : Row, |coeff 1388 j|) ≤ 8/10^11 :=
  close_row 1388 (p:=r1388Packed) (d:=r1388Den) (b:=822) r1388Bits r1388Scale (by decide) r1388S0N2708
#print axioms r1388
end HopfSpec.MixedReport.FrozenRows.RowBatch
