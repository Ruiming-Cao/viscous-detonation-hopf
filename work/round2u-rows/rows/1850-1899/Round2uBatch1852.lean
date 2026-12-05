import Round2uBatch1852P0
import Round2uBatch1852P1
import Round2uBatch1852P2
import Round2uBatch1852P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1852S0N1536 : Budget r1852Packed 1852 r1852Den 0 1536 96 := @join r1852Packed 1852 r1852Den 0 768 768 48 48 r1852Part0 r1852Part1
private theorem r1852S1536N1172 : Budget r1852Packed 1852 r1852Den 1536 1172 356 := @join r1852Packed 1852 r1852Den 1536 768 404 331 25 r1852Part2 r1852Part3
private theorem r1852S0N2708 : Budget r1852Packed 1852 r1852Den 0 2708 452 := @join r1852Packed 1852 r1852Den 0 1536 1172 96 356 r1852S0N1536 r1852S1536N1172
theorem r1852 : (∑ j : Row, |coeff 1852 j|) ≤ 8/10^11 :=
  close_row 1852 (p:=r1852Packed) (d:=r1852Den) (b:=452) r1852Bits r1852Scale (by decide) r1852S0N2708
#print axioms r1852
end HopfSpec.MixedReport.FrozenRows.RowBatch
