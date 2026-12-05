import Round2uBatch1340P0
import Round2uBatch1340P1
import Round2uBatch1340P2
import Round2uBatch1340P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1340S0N1536 : Budget r1340Packed 1340 r1340Den 0 1536 253 := @join r1340Packed 1340 r1340Den 0 768 768 48 205 r1340Part0 r1340Part1
private theorem r1340S1536N1172 : Budget r1340Packed 1340 r1340Den 1536 1172 634 := @join r1340Packed 1340 r1340Den 1536 768 404 609 25 r1340Part2 r1340Part3
private theorem r1340S0N2708 : Budget r1340Packed 1340 r1340Den 0 2708 887 := @join r1340Packed 1340 r1340Den 0 1536 1172 253 634 r1340S0N1536 r1340S1536N1172
theorem r1340 : (∑ j : Row, |coeff 1340 j|) ≤ 8/10^11 :=
  close_row 1340 (p:=r1340Packed) (d:=r1340Den) (b:=887) r1340Bits r1340Scale (by decide) r1340S0N2708
#print axioms r1340
end HopfSpec.MixedReport.FrozenRows.RowBatch
