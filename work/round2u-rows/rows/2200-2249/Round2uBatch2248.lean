import Round2uBatch2248P0
import Round2uBatch2248P1
import Round2uBatch2248P2
import Round2uBatch2248P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2248S0N1536 : Budget r2248Packed 2248 r2248Den 0 1536 96 := @join r2248Packed 2248 r2248Den 0 768 768 48 48 r2248Part0 r2248Part1
private theorem r2248S1536N1172 : Budget r2248Packed 2248 r2248Den 1536 1172 112 := @join r2248Packed 2248 r2248Den 1536 768 404 80 32 r2248Part2 r2248Part3
private theorem r2248S0N2708 : Budget r2248Packed 2248 r2248Den 0 2708 208 := @join r2248Packed 2248 r2248Den 0 1536 1172 96 112 r2248S0N1536 r2248S1536N1172
theorem r2248 : (∑ j : Row, |coeff 2248 j|) ≤ 8/10^11 :=
  close_row 2248 (p:=r2248Packed) (d:=r2248Den) (b:=208) r2248Bits r2248Scale (by decide) r2248S0N2708
#print axioms r2248
end HopfSpec.MixedReport.FrozenRows.RowBatch
