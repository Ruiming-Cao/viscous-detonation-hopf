import Round2uBatch1175P0
import Round2uBatch1175P1
import Round2uBatch1175P2
import Round2uBatch1175P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1175S0N1536 : Budget r1175Packed 1175 r1175Den 0 1536 485 := @join r1175Packed 1175 r1175Den 0 768 768 48 437 r1175Part0 r1175Part1
private theorem r1175S1536N1172 : Budget r1175Packed 1175 r1175Den 1536 1172 831 := @join r1175Packed 1175 r1175Den 1536 768 404 806 25 r1175Part2 r1175Part3
private theorem r1175S0N2708 : Budget r1175Packed 1175 r1175Den 0 2708 1316 := @join r1175Packed 1175 r1175Den 0 1536 1172 485 831 r1175S0N1536 r1175S1536N1172
theorem r1175 : (∑ j : Row, |coeff 1175 j|) ≤ 8/10^11 :=
  close_row 1175 (p:=r1175Packed) (d:=r1175Den) (b:=1316) r1175Bits r1175Scale (by decide) r1175S0N2708
#print axioms r1175
end HopfSpec.MixedReport.FrozenRows.RowBatch
