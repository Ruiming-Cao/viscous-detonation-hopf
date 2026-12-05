import Round2uBatch2254P0
import Round2uBatch2254P1
import Round2uBatch2254P2
import Round2uBatch2254P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2254S0N1536 : Budget r2254Packed 2254 r2254Den 0 1536 96 := @join r2254Packed 2254 r2254Den 0 768 768 48 48 r2254Part0 r2254Part1
private theorem r2254S1536N1172 : Budget r2254Packed 2254 r2254Den 1536 1172 248 := @join r2254Packed 2254 r2254Den 1536 768 404 163 85 r2254Part2 r2254Part3
private theorem r2254S0N2708 : Budget r2254Packed 2254 r2254Den 0 2708 344 := @join r2254Packed 2254 r2254Den 0 1536 1172 96 248 r2254S0N1536 r2254S1536N1172
theorem r2254 : (∑ j : Row, |coeff 2254 j|) ≤ 8/10^11 :=
  close_row 2254 (p:=r2254Packed) (d:=r2254Den) (b:=344) r2254Bits r2254Scale (by decide) r2254S0N2708
#print axioms r2254
end HopfSpec.MixedReport.FrozenRows.RowBatch
