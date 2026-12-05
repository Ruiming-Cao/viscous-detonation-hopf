import Round2uBatch1254P0
import Round2uBatch1254P1
import Round2uBatch1254P2
import Round2uBatch1254P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1254S0N1536 : Budget r1254Packed 1254 r1254Den 0 1536 1012 := @join r1254Packed 1254 r1254Den 0 768 768 48 964 r1254Part0 r1254Part1
private theorem r1254S1536N1172 : Budget r1254Packed 1254 r1254Den 1536 1172 2349 := @join r1254Packed 1254 r1254Den 1536 768 404 2324 25 r1254Part2 r1254Part3
private theorem r1254S0N2708 : Budget r1254Packed 1254 r1254Den 0 2708 3361 := @join r1254Packed 1254 r1254Den 0 1536 1172 1012 2349 r1254S0N1536 r1254S1536N1172
theorem r1254 : (∑ j : Row, |coeff 1254 j|) ≤ 8/10^11 :=
  close_row 1254 (p:=r1254Packed) (d:=r1254Den) (b:=3361) r1254Bits r1254Scale (by decide) r1254S0N2708
#print axioms r1254
end HopfSpec.MixedReport.FrozenRows.RowBatch
