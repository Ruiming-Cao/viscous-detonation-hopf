import Round2uBatch2681P0
import Round2uBatch2681P1
import Round2uBatch2681P2
import Round2uBatch2681P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2681S0N1536 : Budget r2681Packed 2681 r2681Den 0 1536 96 := @join r2681Packed 2681 r2681Den 0 768 768 48 48 r2681Part0 r2681Part1
private theorem r2681S1536N1172 : Budget r2681Packed 2681 r2681Den 1536 1172 977 := @join r2681Packed 2681 r2681Den 1536 768 404 48 929 r2681Part2 r2681Part3
private theorem r2681S0N2708 : Budget r2681Packed 2681 r2681Den 0 2708 1073 := @join r2681Packed 2681 r2681Den 0 1536 1172 96 977 r2681S0N1536 r2681S1536N1172
theorem r2681 : (∑ j : Row, |coeff 2681 j|) ≤ 8/10^11 :=
  close_row 2681 (p:=r2681Packed) (d:=r2681Den) (b:=1073) r2681Bits r2681Scale (by decide) r2681S0N2708
#print axioms r2681
end HopfSpec.MixedReport.FrozenRows.RowBatch
