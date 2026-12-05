import Round2uBatch1371P0
import Round2uBatch1371P1
import Round2uBatch1371P2
import Round2uBatch1371P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1371S0N1536 : Budget r1371Packed 1371 r1371Den 0 1536 308 := @join r1371Packed 1371 r1371Den 0 768 768 48 260 r1371Part0 r1371Part1
private theorem r1371S1536N1172 : Budget r1371Packed 1371 r1371Den 1536 1172 826 := @join r1371Packed 1371 r1371Den 1536 768 404 801 25 r1371Part2 r1371Part3
private theorem r1371S0N2708 : Budget r1371Packed 1371 r1371Den 0 2708 1134 := @join r1371Packed 1371 r1371Den 0 1536 1172 308 826 r1371S0N1536 r1371S1536N1172
theorem r1371 : (∑ j : Row, |coeff 1371 j|) ≤ 8/10^11 :=
  close_row 1371 (p:=r1371Packed) (d:=r1371Den) (b:=1134) r1371Bits r1371Scale (by decide) r1371S0N2708
#print axioms r1371
end HopfSpec.MixedReport.FrozenRows.RowBatch
