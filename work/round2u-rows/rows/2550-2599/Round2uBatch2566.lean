import Round2uBatch2566P0
import Round2uBatch2566P1
import Round2uBatch2566P2
import Round2uBatch2566P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2566S0N1536 : Budget r2566Packed 2566 r2566Den 0 1536 96 := @join r2566Packed 2566 r2566Den 0 768 768 48 48 r2566Part0 r2566Part1
private theorem r2566S1536N1172 : Budget r2566Packed 2566 r2566Den 1536 1172 4858 := @join r2566Packed 2566 r2566Den 1536 768 404 48 4810 r2566Part2 r2566Part3
private theorem r2566S0N2708 : Budget r2566Packed 2566 r2566Den 0 2708 4954 := @join r2566Packed 2566 r2566Den 0 1536 1172 96 4858 r2566S0N1536 r2566S1536N1172
theorem r2566 : (∑ j : Row, |coeff 2566 j|) ≤ 8/10^11 :=
  close_row 2566 (p:=r2566Packed) (d:=r2566Den) (b:=4954) r2566Bits r2566Scale (by decide) r2566S0N2708
#print axioms r2566
end HopfSpec.MixedReport.FrozenRows.RowBatch
