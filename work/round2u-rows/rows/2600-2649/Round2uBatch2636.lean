import Round2uBatch2636P0
import Round2uBatch2636P1
import Round2uBatch2636P2
import Round2uBatch2636P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2636S0N1536 : Budget r2636Packed 2636 r2636Den 0 1536 96 := @join r2636Packed 2636 r2636Den 0 768 768 48 48 r2636Part0 r2636Part1
private theorem r2636S1536N1172 : Budget r2636Packed 2636 r2636Den 1536 1172 398 := @join r2636Packed 2636 r2636Den 1536 768 404 48 350 r2636Part2 r2636Part3
private theorem r2636S0N2708 : Budget r2636Packed 2636 r2636Den 0 2708 494 := @join r2636Packed 2636 r2636Den 0 1536 1172 96 398 r2636S0N1536 r2636S1536N1172
theorem r2636 : (∑ j : Row, |coeff 2636 j|) ≤ 8/10^11 :=
  close_row 2636 (p:=r2636Packed) (d:=r2636Den) (b:=494) r2636Bits r2636Scale (by decide) r2636S0N2708
#print axioms r2636
end HopfSpec.MixedReport.FrozenRows.RowBatch
