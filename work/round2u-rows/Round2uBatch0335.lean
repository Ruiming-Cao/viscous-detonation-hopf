import Round2uBatch0335P0
import Round2uBatch0335P1
import Round2uBatch0335P2
import Round2uBatch0335P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0335S0N1536 : Budget r0335Packed 335 r0335Den 0 1536 1241 := @join r0335Packed 335 r0335Den 0 768 768 478 763 r0335Part0 r0335Part1
private theorem r0335S1536N1172 : Budget r0335Packed 335 r0335Den 1536 1172 863 := @join r0335Packed 335 r0335Den 1536 768 404 838 25 r0335Part2 r0335Part3
private theorem r0335S0N2708 : Budget r0335Packed 335 r0335Den 0 2708 2104 := @join r0335Packed 335 r0335Den 0 1536 1172 1241 863 r0335S0N1536 r0335S1536N1172
theorem r0335 : (∑ j : Row, |coeff 335 j|) ≤ 8/10^11 :=
  close_row 335 (p:=r0335Packed) (d:=r0335Den) (b:=2104) r0335Bits r0335Scale (by decide) r0335S0N2708
#print axioms r0335
end HopfSpec.MixedReport.FrozenRows.RowBatch
