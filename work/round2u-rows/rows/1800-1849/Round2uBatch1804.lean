import Round2uBatch1804P0
import Round2uBatch1804P1
import Round2uBatch1804P2
import Round2uBatch1804P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1804S0N1536 : Budget r1804Packed 1804 r1804Den 0 1536 96 := @join r1804Packed 1804 r1804Den 0 768 768 48 48 r1804Part0 r1804Part1
private theorem r1804S1536N1172 : Budget r1804Packed 1804 r1804Den 1536 1172 422 := @join r1804Packed 1804 r1804Den 1536 768 404 397 25 r1804Part2 r1804Part3
private theorem r1804S0N2708 : Budget r1804Packed 1804 r1804Den 0 2708 518 := @join r1804Packed 1804 r1804Den 0 1536 1172 96 422 r1804S0N1536 r1804S1536N1172
theorem r1804 : (∑ j : Row, |coeff 1804 j|) ≤ 8/10^11 :=
  close_row 1804 (p:=r1804Packed) (d:=r1804Den) (b:=518) r1804Bits r1804Scale (by decide) r1804S0N2708
#print axioms r1804
end HopfSpec.MixedReport.FrozenRows.RowBatch
