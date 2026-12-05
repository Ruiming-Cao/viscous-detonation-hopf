import Round2uBatch2195P0
import Round2uBatch2195P1
import Round2uBatch2195P2
import Round2uBatch2195P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2195S0N1536 : Budget r2195Packed 2195 r2195Den 0 1536 96 := @join r2195Packed 2195 r2195Den 0 768 768 48 48 r2195Part0 r2195Part1
private theorem r2195S1536N1172 : Budget r2195Packed 2195 r2195Den 1536 1172 166 := @join r2195Packed 2195 r2195Den 1536 768 404 141 25 r2195Part2 r2195Part3
private theorem r2195S0N2708 : Budget r2195Packed 2195 r2195Den 0 2708 262 := @join r2195Packed 2195 r2195Den 0 1536 1172 96 166 r2195S0N1536 r2195S1536N1172
theorem r2195 : (∑ j : Row, |coeff 2195 j|) ≤ 8/10^11 :=
  close_row 2195 (p:=r2195Packed) (d:=r2195Den) (b:=262) r2195Bits r2195Scale (by decide) r2195S0N2708
#print axioms r2195
end HopfSpec.MixedReport.FrozenRows.RowBatch
