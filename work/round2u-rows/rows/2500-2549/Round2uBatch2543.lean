import Round2uBatch2543P0
import Round2uBatch2543P1
import Round2uBatch2543P2
import Round2uBatch2543P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2543S0N1536 : Budget r2543Packed 2543 r2543Den 0 1536 96 := @join r2543Packed 2543 r2543Den 0 768 768 48 48 r2543Part0 r2543Part1
private theorem r2543S1536N1172 : Budget r2543Packed 2543 r2543Den 1536 1172 906 := @join r2543Packed 2543 r2543Den 1536 768 404 48 858 r2543Part2 r2543Part3
private theorem r2543S0N2708 : Budget r2543Packed 2543 r2543Den 0 2708 1002 := @join r2543Packed 2543 r2543Den 0 1536 1172 96 906 r2543S0N1536 r2543S1536N1172
theorem r2543 : (∑ j : Row, |coeff 2543 j|) ≤ 8/10^11 :=
  close_row 2543 (p:=r2543Packed) (d:=r2543Den) (b:=1002) r2543Bits r2543Scale (by decide) r2543S0N2708
#print axioms r2543
end HopfSpec.MixedReport.FrozenRows.RowBatch
