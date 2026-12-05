import Round2uBatch1915P0
import Round2uBatch1915P1
import Round2uBatch1915P2
import Round2uBatch1915P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1915S0N1536 : Budget r1915Packed 1915 r1915Den 0 1536 96 := @join r1915Packed 1915 r1915Den 0 768 768 48 48 r1915Part0 r1915Part1
private theorem r1915S1536N1172 : Budget r1915Packed 1915 r1915Den 1536 1172 396 := @join r1915Packed 1915 r1915Den 1536 768 404 371 25 r1915Part2 r1915Part3
private theorem r1915S0N2708 : Budget r1915Packed 1915 r1915Den 0 2708 492 := @join r1915Packed 1915 r1915Den 0 1536 1172 96 396 r1915S0N1536 r1915S1536N1172
theorem r1915 : (∑ j : Row, |coeff 1915 j|) ≤ 8/10^11 :=
  close_row 1915 (p:=r1915Packed) (d:=r1915Den) (b:=492) r1915Bits r1915Scale (by decide) r1915S0N2708
#print axioms r1915
end HopfSpec.MixedReport.FrozenRows.RowBatch
