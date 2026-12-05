import Round2uBatch2650P0
import Round2uBatch2650P1
import Round2uBatch2650P2
import Round2uBatch2650P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2650S0N1536 : Budget r2650Packed 2650 r2650Den 0 1536 96 := @join r2650Packed 2650 r2650Den 0 768 768 48 48 r2650Part0 r2650Part1
private theorem r2650S1536N1172 : Budget r2650Packed 2650 r2650Den 1536 1172 3059 := @join r2650Packed 2650 r2650Den 1536 768 404 48 3011 r2650Part2 r2650Part3
private theorem r2650S0N2708 : Budget r2650Packed 2650 r2650Den 0 2708 3155 := @join r2650Packed 2650 r2650Den 0 1536 1172 96 3059 r2650S0N1536 r2650S1536N1172
theorem r2650 : (∑ j : Row, |coeff 2650 j|) ≤ 8/10^11 :=
  close_row 2650 (p:=r2650Packed) (d:=r2650Den) (b:=3155) r2650Bits r2650Scale (by decide) r2650S0N2708
#print axioms r2650
end HopfSpec.MixedReport.FrozenRows.RowBatch
