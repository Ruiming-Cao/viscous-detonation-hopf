import Round2uBatch2545P0
import Round2uBatch2545P1
import Round2uBatch2545P2
import Round2uBatch2545P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2545S0N1536 : Budget r2545Packed 2545 r2545Den 0 1536 96 := @join r2545Packed 2545 r2545Den 0 768 768 48 48 r2545Part0 r2545Part1
private theorem r2545S1536N1172 : Budget r2545Packed 2545 r2545Den 1536 1172 3118 := @join r2545Packed 2545 r2545Den 1536 768 404 48 3070 r2545Part2 r2545Part3
private theorem r2545S0N2708 : Budget r2545Packed 2545 r2545Den 0 2708 3214 := @join r2545Packed 2545 r2545Den 0 1536 1172 96 3118 r2545S0N1536 r2545S1536N1172
theorem r2545 : (∑ j : Row, |coeff 2545 j|) ≤ 8/10^11 :=
  close_row 2545 (p:=r2545Packed) (d:=r2545Den) (b:=3214) r2545Bits r2545Scale (by decide) r2545S0N2708
#print axioms r2545
end HopfSpec.MixedReport.FrozenRows.RowBatch
