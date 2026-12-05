import Round2uBatch2476P0
import Round2uBatch2476P1
import Round2uBatch2476P2
import Round2uBatch2476P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2476S0N1536 : Budget r2476Packed 2476 r2476Den 0 1536 96 := @join r2476Packed 2476 r2476Den 0 768 768 48 48 r2476Part0 r2476Part1
private theorem r2476S1536N1172 : Budget r2476Packed 2476 r2476Den 1536 1172 1278 := @join r2476Packed 2476 r2476Den 1536 768 404 48 1230 r2476Part2 r2476Part3
private theorem r2476S0N2708 : Budget r2476Packed 2476 r2476Den 0 2708 1374 := @join r2476Packed 2476 r2476Den 0 1536 1172 96 1278 r2476S0N1536 r2476S1536N1172
theorem r2476 : (∑ j : Row, |coeff 2476 j|) ≤ 8/10^11 :=
  close_row 2476 (p:=r2476Packed) (d:=r2476Den) (b:=1374) r2476Bits r2476Scale (by decide) r2476S0N2708
#print axioms r2476
end HopfSpec.MixedReport.FrozenRows.RowBatch
