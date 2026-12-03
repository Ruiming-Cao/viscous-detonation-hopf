import Round2uBatch0293P0
import Round2uBatch0293P1
import Round2uBatch0293P2
import Round2uBatch0293P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0293S0N1536 : Budget r0293Packed 293 r0293Den 0 1536 2166 := @join r0293Packed 293 r0293Den 0 768 768 813 1353 r0293Part0 r0293Part1
private theorem r0293S1536N1172 : Budget r0293Packed 293 r0293Den 1536 1172 1367 := @join r0293Packed 293 r0293Den 1536 768 404 1342 25 r0293Part2 r0293Part3
private theorem r0293S0N2708 : Budget r0293Packed 293 r0293Den 0 2708 3533 := @join r0293Packed 293 r0293Den 0 1536 1172 2166 1367 r0293S0N1536 r0293S1536N1172
theorem r0293 : (∑ j : Row, |coeff 293 j|) ≤ 8/10^11 :=
  close_row 293 (p:=r0293Packed) (d:=r0293Den) (b:=3533) r0293Bits r0293Scale (by decide) r0293S0N2708
#print axioms r0293
end HopfSpec.MixedReport.FrozenRows.RowBatch
