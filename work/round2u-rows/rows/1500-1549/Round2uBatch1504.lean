import Round2uBatch1504P0
import Round2uBatch1504P1
import Round2uBatch1504P2
import Round2uBatch1504P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1504S0N1536 : Budget r1504Packed 1504 r1504Den 0 1536 126 := @join r1504Packed 1504 r1504Den 0 768 768 48 78 r1504Part0 r1504Part1
private theorem r1504S1536N1172 : Budget r1504Packed 1504 r1504Den 1536 1172 599 := @join r1504Packed 1504 r1504Den 1536 768 404 574 25 r1504Part2 r1504Part3
private theorem r1504S0N2708 : Budget r1504Packed 1504 r1504Den 0 2708 725 := @join r1504Packed 1504 r1504Den 0 1536 1172 126 599 r1504S0N1536 r1504S1536N1172
theorem r1504 : (∑ j : Row, |coeff 1504 j|) ≤ 8/10^11 :=
  close_row 1504 (p:=r1504Packed) (d:=r1504Den) (b:=725) r1504Bits r1504Scale (by decide) r1504S0N2708
#print axioms r1504
end HopfSpec.MixedReport.FrozenRows.RowBatch
