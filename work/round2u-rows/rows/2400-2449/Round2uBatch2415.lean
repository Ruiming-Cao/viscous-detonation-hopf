import Round2uBatch2415P0
import Round2uBatch2415P1
import Round2uBatch2415P2
import Round2uBatch2415P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2415S0N1536 : Budget r2415Packed 2415 r2415Den 0 1536 96 := @join r2415Packed 2415 r2415Den 0 768 768 48 48 r2415Part0 r2415Part1
private theorem r2415S1536N1172 : Budget r2415Packed 2415 r2415Den 1536 1172 871 := @join r2415Packed 2415 r2415Den 1536 768 404 48 823 r2415Part2 r2415Part3
private theorem r2415S0N2708 : Budget r2415Packed 2415 r2415Den 0 2708 967 := @join r2415Packed 2415 r2415Den 0 1536 1172 96 871 r2415S0N1536 r2415S1536N1172
theorem r2415 : (∑ j : Row, |coeff 2415 j|) ≤ 8/10^11 :=
  close_row 2415 (p:=r2415Packed) (d:=r2415Den) (b:=967) r2415Bits r2415Scale (by decide) r2415S0N2708
#print axioms r2415
end HopfSpec.MixedReport.FrozenRows.RowBatch
