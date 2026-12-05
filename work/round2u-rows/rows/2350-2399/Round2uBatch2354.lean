import Round2uBatch2354P0
import Round2uBatch2354P1
import Round2uBatch2354P2
import Round2uBatch2354P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2354S0N1536 : Budget r2354Packed 2354 r2354Den 0 1536 96 := @join r2354Packed 2354 r2354Den 0 768 768 48 48 r2354Part0 r2354Part1
private theorem r2354S1536N1172 : Budget r2354Packed 2354 r2354Den 1536 1172 840 := @join r2354Packed 2354 r2354Den 1536 768 404 48 792 r2354Part2 r2354Part3
private theorem r2354S0N2708 : Budget r2354Packed 2354 r2354Den 0 2708 936 := @join r2354Packed 2354 r2354Den 0 1536 1172 96 840 r2354S0N1536 r2354S1536N1172
theorem r2354 : (∑ j : Row, |coeff 2354 j|) ≤ 8/10^11 :=
  close_row 2354 (p:=r2354Packed) (d:=r2354Den) (b:=936) r2354Bits r2354Scale (by decide) r2354S0N2708
#print axioms r2354
end HopfSpec.MixedReport.FrozenRows.RowBatch
