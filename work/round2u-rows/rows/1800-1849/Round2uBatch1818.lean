import Round2uBatch1818P0
import Round2uBatch1818P1
import Round2uBatch1818P2
import Round2uBatch1818P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1818S0N1536 : Budget r1818Packed 1818 r1818Den 0 1536 96 := @join r1818Packed 1818 r1818Den 0 768 768 48 48 r1818Part0 r1818Part1
private theorem r1818S1536N1172 : Budget r1818Packed 1818 r1818Den 1536 1172 1420 := @join r1818Packed 1818 r1818Den 1536 768 404 1394 26 r1818Part2 r1818Part3
private theorem r1818S0N2708 : Budget r1818Packed 1818 r1818Den 0 2708 1516 := @join r1818Packed 1818 r1818Den 0 1536 1172 96 1420 r1818S0N1536 r1818S1536N1172
theorem r1818 : (∑ j : Row, |coeff 1818 j|) ≤ 8/10^11 :=
  close_row 1818 (p:=r1818Packed) (d:=r1818Den) (b:=1516) r1818Bits r1818Scale (by decide) r1818S0N2708
#print axioms r1818
end HopfSpec.MixedReport.FrozenRows.RowBatch
