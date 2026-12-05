import Round2uBatch0957P0
import Round2uBatch0957P1
import Round2uBatch0957P2
import Round2uBatch0957P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0957S0N1536 : Budget r0957Packed 957 r0957Den 0 1536 1197 := @join r0957Packed 957 r0957Den 0 768 768 48 1149 r0957Part0 r0957Part1
private theorem r0957S1536N1172 : Budget r0957Packed 957 r0957Den 1536 1172 1406 := @join r0957Packed 957 r0957Den 1536 768 404 1381 25 r0957Part2 r0957Part3
private theorem r0957S0N2708 : Budget r0957Packed 957 r0957Den 0 2708 2603 := @join r0957Packed 957 r0957Den 0 1536 1172 1197 1406 r0957S0N1536 r0957S1536N1172
theorem r0957 : (∑ j : Row, |coeff 957 j|) ≤ 8/10^11 :=
  close_row 957 (p:=r0957Packed) (d:=r0957Den) (b:=2603) r0957Bits r0957Scale (by decide) r0957S0N2708
#print axioms r0957
end HopfSpec.MixedReport.FrozenRows.RowBatch
