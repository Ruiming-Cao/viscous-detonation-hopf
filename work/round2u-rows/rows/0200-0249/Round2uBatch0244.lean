import Round2uBatch0244P0
import Round2uBatch0244P1
import Round2uBatch0244P2
import Round2uBatch0244P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0244S0N1536 : Budget r0244Packed 244 r0244Den 0 1536 965 := @join r0244Packed 244 r0244Den 0 768 768 390 575 r0244Part0 r0244Part1
private theorem r0244S1536N1172 : Budget r0244Packed 244 r0244Den 1536 1172 627 := @join r0244Packed 244 r0244Den 1536 768 404 602 25 r0244Part2 r0244Part3
private theorem r0244S0N2708 : Budget r0244Packed 244 r0244Den 0 2708 1592 := @join r0244Packed 244 r0244Den 0 1536 1172 965 627 r0244S0N1536 r0244S1536N1172
theorem r0244 : (∑ j : Row, |coeff 244 j|) ≤ 8/10^11 :=
  close_row 244 (p:=r0244Packed) (d:=r0244Den) (b:=1592) r0244Bits r0244Scale (by decide) r0244S0N2708
#print axioms r0244
end HopfSpec.MixedReport.FrozenRows.RowBatch
