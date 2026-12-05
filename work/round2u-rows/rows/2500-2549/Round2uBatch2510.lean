import Round2uBatch2510P0
import Round2uBatch2510P1
import Round2uBatch2510P2
import Round2uBatch2510P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2510S0N1536 : Budget r2510Packed 2510 r2510Den 0 1536 96 := @join r2510Packed 2510 r2510Den 0 768 768 48 48 r2510Part0 r2510Part1
private theorem r2510S1536N1172 : Budget r2510Packed 2510 r2510Den 1536 1172 5823 := @join r2510Packed 2510 r2510Den 1536 768 404 48 5775 r2510Part2 r2510Part3
private theorem r2510S0N2708 : Budget r2510Packed 2510 r2510Den 0 2708 5919 := @join r2510Packed 2510 r2510Den 0 1536 1172 96 5823 r2510S0N1536 r2510S1536N1172
theorem r2510 : (∑ j : Row, |coeff 2510 j|) ≤ 8/10^11 :=
  close_row 2510 (p:=r2510Packed) (d:=r2510Den) (b:=5919) r2510Bits r2510Scale (by decide) r2510S0N2708
#print axioms r2510
end HopfSpec.MixedReport.FrozenRows.RowBatch
