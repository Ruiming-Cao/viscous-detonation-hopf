import Round2uBatch2347P0
import Round2uBatch2347P1
import Round2uBatch2347P2
import Round2uBatch2347P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2347S0N1536 : Budget r2347Packed 2347 r2347Den 0 1536 96 := @join r2347Packed 2347 r2347Den 0 768 768 48 48 r2347Part0 r2347Part1
private theorem r2347S1536N1172 : Budget r2347Packed 2347 r2347Den 1536 1172 272 := @join r2347Packed 2347 r2347Den 1536 768 404 48 224 r2347Part2 r2347Part3
private theorem r2347S0N2708 : Budget r2347Packed 2347 r2347Den 0 2708 368 := @join r2347Packed 2347 r2347Den 0 1536 1172 96 272 r2347S0N1536 r2347S1536N1172
theorem r2347 : (∑ j : Row, |coeff 2347 j|) ≤ 8/10^11 :=
  close_row 2347 (p:=r2347Packed) (d:=r2347Den) (b:=368) r2347Bits r2347Scale (by decide) r2347S0N2708
#print axioms r2347
end HopfSpec.MixedReport.FrozenRows.RowBatch
