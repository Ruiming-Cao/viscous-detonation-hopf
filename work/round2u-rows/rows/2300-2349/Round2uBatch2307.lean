import Round2uBatch2307P0
import Round2uBatch2307P1
import Round2uBatch2307P2
import Round2uBatch2307P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2307S0N1536 : Budget r2307Packed 2307 r2307Den 0 1536 96 := @join r2307Packed 2307 r2307Den 0 768 768 48 48 r2307Part0 r2307Part1
private theorem r2307S1536N1172 : Budget r2307Packed 2307 r2307Den 1536 1172 204 := @join r2307Packed 2307 r2307Den 1536 768 404 83 121 r2307Part2 r2307Part3
private theorem r2307S0N2708 : Budget r2307Packed 2307 r2307Den 0 2708 300 := @join r2307Packed 2307 r2307Den 0 1536 1172 96 204 r2307S0N1536 r2307S1536N1172
theorem r2307 : (∑ j : Row, |coeff 2307 j|) ≤ 8/10^11 :=
  close_row 2307 (p:=r2307Packed) (d:=r2307Den) (b:=300) r2307Bits r2307Scale (by decide) r2307S0N2708
#print axioms r2307
end HopfSpec.MixedReport.FrozenRows.RowBatch
