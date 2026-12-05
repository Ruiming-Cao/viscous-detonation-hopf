import Round2uBatch1543P0
import Round2uBatch1543P1
import Round2uBatch1543P2
import Round2uBatch1543P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1543S0N1536 : Budget r1543Packed 1543 r1543Den 0 1536 108 := @join r1543Packed 1543 r1543Den 0 768 768 48 60 r1543Part0 r1543Part1
private theorem r1543S1536N1172 : Budget r1543Packed 1543 r1543Den 1536 1172 812 := @join r1543Packed 1543 r1543Den 1536 768 404 787 25 r1543Part2 r1543Part3
private theorem r1543S0N2708 : Budget r1543Packed 1543 r1543Den 0 2708 920 := @join r1543Packed 1543 r1543Den 0 1536 1172 108 812 r1543S0N1536 r1543S1536N1172
theorem r1543 : (∑ j : Row, |coeff 1543 j|) ≤ 8/10^11 :=
  close_row 1543 (p:=r1543Packed) (d:=r1543Den) (b:=920) r1543Bits r1543Scale (by decide) r1543S0N2708
#print axioms r1543
end HopfSpec.MixedReport.FrozenRows.RowBatch
