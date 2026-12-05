import Round2uBatch2440P0
import Round2uBatch2440P1
import Round2uBatch2440P2
import Round2uBatch2440P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2440S0N1536 : Budget r2440Packed 2440 r2440Den 0 1536 96 := @join r2440Packed 2440 r2440Den 0 768 768 48 48 r2440Part0 r2440Part1
private theorem r2440S1536N1172 : Budget r2440Packed 2440 r2440Den 1536 1172 941 := @join r2440Packed 2440 r2440Den 1536 768 404 48 893 r2440Part2 r2440Part3
private theorem r2440S0N2708 : Budget r2440Packed 2440 r2440Den 0 2708 1037 := @join r2440Packed 2440 r2440Den 0 1536 1172 96 941 r2440S0N1536 r2440S1536N1172
theorem r2440 : (∑ j : Row, |coeff 2440 j|) ≤ 8/10^11 :=
  close_row 2440 (p:=r2440Packed) (d:=r2440Den) (b:=1037) r2440Bits r2440Scale (by decide) r2440S0N2708
#print axioms r2440
end HopfSpec.MixedReport.FrozenRows.RowBatch
