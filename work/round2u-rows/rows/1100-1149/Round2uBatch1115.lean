import Round2uBatch1115P0
import Round2uBatch1115P1
import Round2uBatch1115P2
import Round2uBatch1115P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1115S0N1536 : Budget r1115Packed 1115 r1115Den 0 1536 541 := @join r1115Packed 1115 r1115Den 0 768 768 48 493 r1115Part0 r1115Part1
private theorem r1115S1536N1172 : Budget r1115Packed 1115 r1115Den 1536 1172 809 := @join r1115Packed 1115 r1115Den 1536 768 404 784 25 r1115Part2 r1115Part3
private theorem r1115S0N2708 : Budget r1115Packed 1115 r1115Den 0 2708 1350 := @join r1115Packed 1115 r1115Den 0 1536 1172 541 809 r1115S0N1536 r1115S1536N1172
theorem r1115 : (∑ j : Row, |coeff 1115 j|) ≤ 8/10^11 :=
  close_row 1115 (p:=r1115Packed) (d:=r1115Den) (b:=1350) r1115Bits r1115Scale (by decide) r1115S0N2708
#print axioms r1115
end HopfSpec.MixedReport.FrozenRows.RowBatch
