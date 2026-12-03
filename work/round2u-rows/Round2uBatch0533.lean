import Round2uBatch0533P0
import Round2uBatch0533P1
import Round2uBatch0533P2
import Round2uBatch0533P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0533S0N1536 : Budget r0533Packed 533 r0533Den 0 1536 1807 := @join r0533Packed 533 r0533Den 0 768 768 448 1359 r0533Part0 r0533Part1
private theorem r0533S1536N1172 : Budget r0533Packed 533 r0533Den 1536 1172 1332 := @join r0533Packed 533 r0533Den 1536 768 404 1307 25 r0533Part2 r0533Part3
private theorem r0533S0N2708 : Budget r0533Packed 533 r0533Den 0 2708 3139 := @join r0533Packed 533 r0533Den 0 1536 1172 1807 1332 r0533S0N1536 r0533S1536N1172
theorem r0533 : (∑ j : Row, |coeff 533 j|) ≤ 8/10^11 :=
  close_row 533 (p:=r0533Packed) (d:=r0533Den) (b:=3139) r0533Bits r0533Scale (by decide) r0533S0N2708
#print axioms r0533
end HopfSpec.MixedReport.FrozenRows.RowBatch
