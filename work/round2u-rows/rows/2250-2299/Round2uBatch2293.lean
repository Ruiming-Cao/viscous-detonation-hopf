import Round2uBatch2293P0
import Round2uBatch2293P1
import Round2uBatch2293P2
import Round2uBatch2293P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2293S0N1536 : Budget r2293Packed 2293 r2293Den 0 1536 96 := @join r2293Packed 2293 r2293Den 0 768 768 48 48 r2293Part0 r2293Part1
private theorem r2293S1536N1172 : Budget r2293Packed 2293 r2293Den 1536 1172 217 := @join r2293Packed 2293 r2293Den 1536 768 404 93 124 r2293Part2 r2293Part3
private theorem r2293S0N2708 : Budget r2293Packed 2293 r2293Den 0 2708 313 := @join r2293Packed 2293 r2293Den 0 1536 1172 96 217 r2293S0N1536 r2293S1536N1172
theorem r2293 : (∑ j : Row, |coeff 2293 j|) ≤ 8/10^11 :=
  close_row 2293 (p:=r2293Packed) (d:=r2293Den) (b:=313) r2293Bits r2293Scale (by decide) r2293S0N2708
#print axioms r2293
end HopfSpec.MixedReport.FrozenRows.RowBatch
