import Round2uBatch2560P0
import Round2uBatch2560P1
import Round2uBatch2560P2
import Round2uBatch2560P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2560S0N1536 : Budget r2560Packed 2560 r2560Den 0 1536 96 := @join r2560Packed 2560 r2560Den 0 768 768 48 48 r2560Part0 r2560Part1
private theorem r2560S1536N1172 : Budget r2560Packed 2560 r2560Den 1536 1172 815 := @join r2560Packed 2560 r2560Den 1536 768 404 48 767 r2560Part2 r2560Part3
private theorem r2560S0N2708 : Budget r2560Packed 2560 r2560Den 0 2708 911 := @join r2560Packed 2560 r2560Den 0 1536 1172 96 815 r2560S0N1536 r2560S1536N1172
theorem r2560 : (∑ j : Row, |coeff 2560 j|) ≤ 8/10^11 :=
  close_row 2560 (p:=r2560Packed) (d:=r2560Den) (b:=911) r2560Bits r2560Scale (by decide) r2560S0N2708
#print axioms r2560
end HopfSpec.MixedReport.FrozenRows.RowBatch
