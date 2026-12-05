import Round2uBatch1572P0
import Round2uBatch1572P1
import Round2uBatch1572P2
import Round2uBatch1572P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1572S0N1536 : Budget r1572Packed 1572 r1572Den 0 1536 96 := @join r1572Packed 1572 r1572Den 0 768 768 48 48 r1572Part0 r1572Part1
private theorem r1572S1536N1172 : Budget r1572Packed 1572 r1572Den 1536 1172 614 := @join r1572Packed 1572 r1572Den 1536 768 404 589 25 r1572Part2 r1572Part3
private theorem r1572S0N2708 : Budget r1572Packed 1572 r1572Den 0 2708 710 := @join r1572Packed 1572 r1572Den 0 1536 1172 96 614 r1572S0N1536 r1572S1536N1172
theorem r1572 : (∑ j : Row, |coeff 1572 j|) ≤ 8/10^11 :=
  close_row 1572 (p:=r1572Packed) (d:=r1572Den) (b:=710) r1572Bits r1572Scale (by decide) r1572S0N2708
#print axioms r1572
end HopfSpec.MixedReport.FrozenRows.RowBatch
