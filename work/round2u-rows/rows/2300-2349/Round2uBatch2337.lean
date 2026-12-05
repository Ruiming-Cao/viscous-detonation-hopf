import Round2uBatch2337P0
import Round2uBatch2337P1
import Round2uBatch2337P2
import Round2uBatch2337P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2337S0N1536 : Budget r2337Packed 2337 r2337Den 0 1536 96 := @join r2337Packed 2337 r2337Den 0 768 768 48 48 r2337Part0 r2337Part1
private theorem r2337S1536N1172 : Budget r2337Packed 2337 r2337Den 1536 1172 407 := @join r2337Packed 2337 r2337Den 1536 768 404 48 359 r2337Part2 r2337Part3
private theorem r2337S0N2708 : Budget r2337Packed 2337 r2337Den 0 2708 503 := @join r2337Packed 2337 r2337Den 0 1536 1172 96 407 r2337S0N1536 r2337S1536N1172
theorem r2337 : (∑ j : Row, |coeff 2337 j|) ≤ 8/10^11 :=
  close_row 2337 (p:=r2337Packed) (d:=r2337Den) (b:=503) r2337Bits r2337Scale (by decide) r2337S0N2708
#print axioms r2337
end HopfSpec.MixedReport.FrozenRows.RowBatch
