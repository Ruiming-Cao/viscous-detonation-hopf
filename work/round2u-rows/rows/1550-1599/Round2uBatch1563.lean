import Round2uBatch1563P0
import Round2uBatch1563P1
import Round2uBatch1563P2
import Round2uBatch1563P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1563S0N1536 : Budget r1563Packed 1563 r1563Den 0 1536 98 := @join r1563Packed 1563 r1563Den 0 768 768 48 50 r1563Part0 r1563Part1
private theorem r1563S1536N1172 : Budget r1563Packed 1563 r1563Den 1536 1172 776 := @join r1563Packed 1563 r1563Den 1536 768 404 751 25 r1563Part2 r1563Part3
private theorem r1563S0N2708 : Budget r1563Packed 1563 r1563Den 0 2708 874 := @join r1563Packed 1563 r1563Den 0 1536 1172 98 776 r1563S0N1536 r1563S1536N1172
theorem r1563 : (∑ j : Row, |coeff 1563 j|) ≤ 8/10^11 :=
  close_row 1563 (p:=r1563Packed) (d:=r1563Den) (b:=874) r1563Bits r1563Scale (by decide) r1563S0N2708
#print axioms r1563
end HopfSpec.MixedReport.FrozenRows.RowBatch
