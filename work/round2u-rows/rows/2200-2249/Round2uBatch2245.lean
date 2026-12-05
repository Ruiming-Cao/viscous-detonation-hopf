import Round2uBatch2245P0
import Round2uBatch2245P1
import Round2uBatch2245P2
import Round2uBatch2245P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2245S0N1536 : Budget r2245Packed 2245 r2245Den 0 1536 96 := @join r2245Packed 2245 r2245Den 0 768 768 48 48 r2245Part0 r2245Part1
private theorem r2245S1536N1172 : Budget r2245Packed 2245 r2245Den 1536 1172 189 := @join r2245Packed 2245 r2245Den 1536 768 404 141 48 r2245Part2 r2245Part3
private theorem r2245S0N2708 : Budget r2245Packed 2245 r2245Den 0 2708 285 := @join r2245Packed 2245 r2245Den 0 1536 1172 96 189 r2245S0N1536 r2245S1536N1172
theorem r2245 : (∑ j : Row, |coeff 2245 j|) ≤ 8/10^11 :=
  close_row 2245 (p:=r2245Packed) (d:=r2245Den) (b:=285) r2245Bits r2245Scale (by decide) r2245S0N2708
#print axioms r2245
end HopfSpec.MixedReport.FrozenRows.RowBatch
