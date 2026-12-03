import Round2uBatch0206P0
import Round2uBatch0206P1
import Round2uBatch0206P2
import Round2uBatch0206P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0206S0N1536 : Budget r0206Packed 206 r0206Den 0 1536 4037 := @join r0206Packed 206 r0206Den 0 768 768 1754 2283 r0206Part0 r0206Part1
private theorem r0206S1536N1172 : Budget r0206Packed 206 r0206Den 1536 1172 2255 := @join r0206Packed 206 r0206Den 1536 768 404 2230 25 r0206Part2 r0206Part3
private theorem r0206S0N2708 : Budget r0206Packed 206 r0206Den 0 2708 6292 := @join r0206Packed 206 r0206Den 0 1536 1172 4037 2255 r0206S0N1536 r0206S1536N1172
theorem r0206 : (∑ j : Row, |coeff 206 j|) ≤ 8/10^11 :=
  close_row 206 (p:=r0206Packed) (d:=r0206Den) (b:=6292) r0206Bits r0206Scale (by decide) r0206S0N2708
#print axioms r0206
end HopfSpec.MixedReport.FrozenRows.RowBatch
