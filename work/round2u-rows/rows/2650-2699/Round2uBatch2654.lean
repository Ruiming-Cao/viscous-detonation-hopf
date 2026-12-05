import Round2uBatch2654P0
import Round2uBatch2654P1
import Round2uBatch2654P2
import Round2uBatch2654P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2654S0N1536 : Budget r2654Packed 2654 r2654Den 0 1536 96 := @join r2654Packed 2654 r2654Den 0 768 768 48 48 r2654Part0 r2654Part1
private theorem r2654S1536N1172 : Budget r2654Packed 2654 r2654Den 1536 1172 2748 := @join r2654Packed 2654 r2654Den 1536 768 404 48 2700 r2654Part2 r2654Part3
private theorem r2654S0N2708 : Budget r2654Packed 2654 r2654Den 0 2708 2844 := @join r2654Packed 2654 r2654Den 0 1536 1172 96 2748 r2654S0N1536 r2654S1536N1172
theorem r2654 : (∑ j : Row, |coeff 2654 j|) ≤ 8/10^11 :=
  close_row 2654 (p:=r2654Packed) (d:=r2654Den) (b:=2844) r2654Bits r2654Scale (by decide) r2654S0N2708
#print axioms r2654
end HopfSpec.MixedReport.FrozenRows.RowBatch
