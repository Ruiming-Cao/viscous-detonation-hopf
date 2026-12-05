import Round2uBatch2242P0
import Round2uBatch2242P1
import Round2uBatch2242P2
import Round2uBatch2242P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2242S0N1536 : Budget r2242Packed 2242 r2242Den 0 1536 96 := @join r2242Packed 2242 r2242Den 0 768 768 48 48 r2242Part0 r2242Part1
private theorem r2242S1536N1172 : Budget r2242Packed 2242 r2242Den 1536 1172 265 := @join r2242Packed 2242 r2242Den 1536 768 404 197 68 r2242Part2 r2242Part3
private theorem r2242S0N2708 : Budget r2242Packed 2242 r2242Den 0 2708 361 := @join r2242Packed 2242 r2242Den 0 1536 1172 96 265 r2242S0N1536 r2242S1536N1172
theorem r2242 : (∑ j : Row, |coeff 2242 j|) ≤ 8/10^11 :=
  close_row 2242 (p:=r2242Packed) (d:=r2242Den) (b:=361) r2242Bits r2242Scale (by decide) r2242S0N2708
#print axioms r2242
end HopfSpec.MixedReport.FrozenRows.RowBatch
