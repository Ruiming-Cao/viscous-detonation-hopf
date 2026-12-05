import Round2uBatch1533P0
import Round2uBatch1533P1
import Round2uBatch1533P2
import Round2uBatch1533P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1533S0N1536 : Budget r1533Packed 1533 r1533Den 0 1536 122 := @join r1533Packed 1533 r1533Den 0 768 768 48 74 r1533Part0 r1533Part1
private theorem r1533S1536N1172 : Budget r1533Packed 1533 r1533Den 1536 1172 1423 := @join r1533Packed 1533 r1533Den 1536 768 404 1398 25 r1533Part2 r1533Part3
private theorem r1533S0N2708 : Budget r1533Packed 1533 r1533Den 0 2708 1545 := @join r1533Packed 1533 r1533Den 0 1536 1172 122 1423 r1533S0N1536 r1533S1536N1172
theorem r1533 : (∑ j : Row, |coeff 1533 j|) ≤ 8/10^11 :=
  close_row 1533 (p:=r1533Packed) (d:=r1533Den) (b:=1545) r1533Bits r1533Scale (by decide) r1533S0N2708
#print axioms r1533
end HopfSpec.MixedReport.FrozenRows.RowBatch
