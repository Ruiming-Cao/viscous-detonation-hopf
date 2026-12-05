import Round2uBatch0984P0
import Round2uBatch0984P1
import Round2uBatch0984P2
import Round2uBatch0984P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0984S0N1536 : Budget r0984Packed 984 r0984Den 0 1536 510 := @join r0984Packed 984 r0984Den 0 768 768 48 462 r0984Part0 r0984Part1
private theorem r0984S1536N1172 : Budget r0984Packed 984 r0984Den 1536 1172 577 := @join r0984Packed 984 r0984Den 1536 768 404 552 25 r0984Part2 r0984Part3
private theorem r0984S0N2708 : Budget r0984Packed 984 r0984Den 0 2708 1087 := @join r0984Packed 984 r0984Den 0 1536 1172 510 577 r0984S0N1536 r0984S1536N1172
theorem r0984 : (∑ j : Row, |coeff 984 j|) ≤ 8/10^11 :=
  close_row 984 (p:=r0984Packed) (d:=r0984Den) (b:=1087) r0984Bits r0984Scale (by decide) r0984S0N2708
#print axioms r0984
end HopfSpec.MixedReport.FrozenRows.RowBatch
