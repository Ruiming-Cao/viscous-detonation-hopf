import Round2uBatch2214P0
import Round2uBatch2214P1
import Round2uBatch2214P2
import Round2uBatch2214P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2214S0N1536 : Budget r2214Packed 2214 r2214Den 0 1536 96 := @join r2214Packed 2214 r2214Den 0 768 768 48 48 r2214Part0 r2214Part1
private theorem r2214S1536N1172 : Budget r2214Packed 2214 r2214Den 1536 1172 236 := @join r2214Packed 2214 r2214Den 1536 768 404 201 35 r2214Part2 r2214Part3
private theorem r2214S0N2708 : Budget r2214Packed 2214 r2214Den 0 2708 332 := @join r2214Packed 2214 r2214Den 0 1536 1172 96 236 r2214S0N1536 r2214S1536N1172
theorem r2214 : (∑ j : Row, |coeff 2214 j|) ≤ 8/10^11 :=
  close_row 2214 (p:=r2214Packed) (d:=r2214Den) (b:=332) r2214Bits r2214Scale (by decide) r2214S0N2708
#print axioms r2214
end HopfSpec.MixedReport.FrozenRows.RowBatch
