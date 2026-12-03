import Round2uBatch0254P0
import Round2uBatch0254P1
import Round2uBatch0254P2
import Round2uBatch0254P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0254S0N1536 : Budget r0254Packed 254 r0254Den 0 1536 3901 := @join r0254Packed 254 r0254Den 0 768 768 1576 2325 r0254Part0 r0254Part1
private theorem r0254S1536N1172 : Budget r0254Packed 254 r0254Den 1536 1172 2252 := @join r0254Packed 254 r0254Den 1536 768 404 2227 25 r0254Part2 r0254Part3
private theorem r0254S0N2708 : Budget r0254Packed 254 r0254Den 0 2708 6153 := @join r0254Packed 254 r0254Den 0 1536 1172 3901 2252 r0254S0N1536 r0254S1536N1172
theorem r0254 : (∑ j : Row, |coeff 254 j|) ≤ 8/10^11 :=
  close_row 254 (p:=r0254Packed) (d:=r0254Den) (b:=6153) r0254Bits r0254Scale (by decide) r0254S0N2708
#print axioms r0254
end HopfSpec.MixedReport.FrozenRows.RowBatch
