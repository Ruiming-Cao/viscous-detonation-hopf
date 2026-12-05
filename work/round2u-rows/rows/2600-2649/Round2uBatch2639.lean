import Round2uBatch2639P0
import Round2uBatch2639P1
import Round2uBatch2639P2
import Round2uBatch2639P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2639S0N1536 : Budget r2639Packed 2639 r2639Den 0 1536 96 := @join r2639Packed 2639 r2639Den 0 768 768 48 48 r2639Part0 r2639Part1
private theorem r2639S1536N1172 : Budget r2639Packed 2639 r2639Den 1536 1172 1143 := @join r2639Packed 2639 r2639Den 1536 768 404 48 1095 r2639Part2 r2639Part3
private theorem r2639S0N2708 : Budget r2639Packed 2639 r2639Den 0 2708 1239 := @join r2639Packed 2639 r2639Den 0 1536 1172 96 1143 r2639S0N1536 r2639S1536N1172
theorem r2639 : (∑ j : Row, |coeff 2639 j|) ≤ 8/10^11 :=
  close_row 2639 (p:=r2639Packed) (d:=r2639Den) (b:=1239) r2639Bits r2639Scale (by decide) r2639S0N2708
#print axioms r2639
end HopfSpec.MixedReport.FrozenRows.RowBatch
