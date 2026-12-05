import Round2uBatch2379P0
import Round2uBatch2379P1
import Round2uBatch2379P2
import Round2uBatch2379P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2379S0N1536 : Budget r2379Packed 2379 r2379Den 0 1536 96 := @join r2379Packed 2379 r2379Den 0 768 768 48 48 r2379Part0 r2379Part1
private theorem r2379S1536N1172 : Budget r2379Packed 2379 r2379Den 1536 1172 478 := @join r2379Packed 2379 r2379Den 1536 768 404 48 430 r2379Part2 r2379Part3
private theorem r2379S0N2708 : Budget r2379Packed 2379 r2379Den 0 2708 574 := @join r2379Packed 2379 r2379Den 0 1536 1172 96 478 r2379S0N1536 r2379S1536N1172
theorem r2379 : (∑ j : Row, |coeff 2379 j|) ≤ 8/10^11 :=
  close_row 2379 (p:=r2379Packed) (d:=r2379Den) (b:=574) r2379Bits r2379Scale (by decide) r2379S0N2708
#print axioms r2379
end HopfSpec.MixedReport.FrozenRows.RowBatch
