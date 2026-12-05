import Round2uBatch2338P0
import Round2uBatch2338P1
import Round2uBatch2338P2
import Round2uBatch2338P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2338S0N1536 : Budget r2338Packed 2338 r2338Den 0 1536 96 := @join r2338Packed 2338 r2338Den 0 768 768 48 48 r2338Part0 r2338Part1
private theorem r2338S1536N1172 : Budget r2338Packed 2338 r2338Den 1536 1172 622 := @join r2338Packed 2338 r2338Den 1536 768 404 48 574 r2338Part2 r2338Part3
private theorem r2338S0N2708 : Budget r2338Packed 2338 r2338Den 0 2708 718 := @join r2338Packed 2338 r2338Den 0 1536 1172 96 622 r2338S0N1536 r2338S1536N1172
theorem r2338 : (∑ j : Row, |coeff 2338 j|) ≤ 8/10^11 :=
  close_row 2338 (p:=r2338Packed) (d:=r2338Den) (b:=718) r2338Bits r2338Scale (by decide) r2338S0N2708
#print axioms r2338
end HopfSpec.MixedReport.FrozenRows.RowBatch
