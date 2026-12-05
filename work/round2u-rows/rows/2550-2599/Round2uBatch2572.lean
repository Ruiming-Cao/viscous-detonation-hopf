import Round2uBatch2572P0
import Round2uBatch2572P1
import Round2uBatch2572P2
import Round2uBatch2572P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2572S0N1536 : Budget r2572Packed 2572 r2572Den 0 1536 96 := @join r2572Packed 2572 r2572Den 0 768 768 48 48 r2572Part0 r2572Part1
private theorem r2572S1536N1172 : Budget r2572Packed 2572 r2572Den 1536 1172 744 := @join r2572Packed 2572 r2572Den 1536 768 404 48 696 r2572Part2 r2572Part3
private theorem r2572S0N2708 : Budget r2572Packed 2572 r2572Den 0 2708 840 := @join r2572Packed 2572 r2572Den 0 1536 1172 96 744 r2572S0N1536 r2572S1536N1172
theorem r2572 : (∑ j : Row, |coeff 2572 j|) ≤ 8/10^11 :=
  close_row 2572 (p:=r2572Packed) (d:=r2572Den) (b:=840) r2572Bits r2572Scale (by decide) r2572S0N2708
#print axioms r2572
end HopfSpec.MixedReport.FrozenRows.RowBatch
