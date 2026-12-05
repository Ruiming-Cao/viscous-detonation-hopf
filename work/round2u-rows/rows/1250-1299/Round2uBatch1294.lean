import Round2uBatch1294P0
import Round2uBatch1294P1
import Round2uBatch1294P2
import Round2uBatch1294P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1294S0N1536 : Budget r1294Packed 1294 r1294Den 0 1536 826 := @join r1294Packed 1294 r1294Den 0 768 768 48 778 r1294Part0 r1294Part1
private theorem r1294S1536N1172 : Budget r1294Packed 1294 r1294Den 1536 1172 2476 := @join r1294Packed 1294 r1294Den 1536 768 404 2451 25 r1294Part2 r1294Part3
private theorem r1294S0N2708 : Budget r1294Packed 1294 r1294Den 0 2708 3302 := @join r1294Packed 1294 r1294Den 0 1536 1172 826 2476 r1294S0N1536 r1294S1536N1172
theorem r1294 : (∑ j : Row, |coeff 1294 j|) ≤ 8/10^11 :=
  close_row 1294 (p:=r1294Packed) (d:=r1294Den) (b:=3302) r1294Bits r1294Scale (by decide) r1294S0N2708
#print axioms r1294
end HopfSpec.MixedReport.FrozenRows.RowBatch
