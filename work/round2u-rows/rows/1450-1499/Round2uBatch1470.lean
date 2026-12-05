import Round2uBatch1470P0
import Round2uBatch1470P1
import Round2uBatch1470P2
import Round2uBatch1470P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1470S0N1536 : Budget r1470Packed 1470 r1470Den 0 1536 333 := @join r1470Packed 1470 r1470Den 0 768 768 48 285 r1470Part0 r1470Part1
private theorem r1470S1536N1172 : Budget r1470Packed 1470 r1470Den 1536 1172 2401 := @join r1470Packed 1470 r1470Den 1536 768 404 2375 26 r1470Part2 r1470Part3
private theorem r1470S0N2708 : Budget r1470Packed 1470 r1470Den 0 2708 2734 := @join r1470Packed 1470 r1470Den 0 1536 1172 333 2401 r1470S0N1536 r1470S1536N1172
theorem r1470 : (∑ j : Row, |coeff 1470 j|) ≤ 8/10^11 :=
  close_row 1470 (p:=r1470Packed) (d:=r1470Den) (b:=2734) r1470Bits r1470Scale (by decide) r1470S0N2708
#print axioms r1470
end HopfSpec.MixedReport.FrozenRows.RowBatch
