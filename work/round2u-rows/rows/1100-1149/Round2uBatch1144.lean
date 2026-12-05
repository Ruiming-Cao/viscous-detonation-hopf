import Round2uBatch1144P0
import Round2uBatch1144P1
import Round2uBatch1144P2
import Round2uBatch1144P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1144S0N1536 : Budget r1144Packed 1144 r1144Den 0 1536 410 := @join r1144Packed 1144 r1144Den 0 768 768 48 362 r1144Part0 r1144Part1
private theorem r1144S1536N1172 : Budget r1144Packed 1144 r1144Den 1536 1172 575 := @join r1144Packed 1144 r1144Den 1536 768 404 550 25 r1144Part2 r1144Part3
private theorem r1144S0N2708 : Budget r1144Packed 1144 r1144Den 0 2708 985 := @join r1144Packed 1144 r1144Den 0 1536 1172 410 575 r1144S0N1536 r1144S1536N1172
theorem r1144 : (∑ j : Row, |coeff 1144 j|) ≤ 8/10^11 :=
  close_row 1144 (p:=r1144Packed) (d:=r1144Den) (b:=985) r1144Bits r1144Scale (by decide) r1144S0N2708
#print axioms r1144
end HopfSpec.MixedReport.FrozenRows.RowBatch
