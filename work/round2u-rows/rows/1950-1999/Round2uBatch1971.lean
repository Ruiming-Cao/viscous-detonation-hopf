import Round2uBatch1971P0
import Round2uBatch1971P1
import Round2uBatch1971P2
import Round2uBatch1971P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1971S0N1536 : Budget r1971Packed 1971 r1971Den 0 1536 96 := @join r1971Packed 1971 r1971Den 0 768 768 48 48 r1971Part0 r1971Part1
private theorem r1971S1536N1172 : Budget r1971Packed 1971 r1971Den 1536 1172 361 := @join r1971Packed 1971 r1971Den 1536 768 404 336 25 r1971Part2 r1971Part3
private theorem r1971S0N2708 : Budget r1971Packed 1971 r1971Den 0 2708 457 := @join r1971Packed 1971 r1971Den 0 1536 1172 96 361 r1971S0N1536 r1971S1536N1172
theorem r1971 : (∑ j : Row, |coeff 1971 j|) ≤ 8/10^11 :=
  close_row 1971 (p:=r1971Packed) (d:=r1971Den) (b:=457) r1971Bits r1971Scale (by decide) r1971S0N2708
#print axioms r1971
end HopfSpec.MixedReport.FrozenRows.RowBatch
