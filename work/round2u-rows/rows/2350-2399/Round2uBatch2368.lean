import Round2uBatch2368P0
import Round2uBatch2368P1
import Round2uBatch2368P2
import Round2uBatch2368P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2368S0N1536 : Budget r2368Packed 2368 r2368Den 0 1536 96 := @join r2368Packed 2368 r2368Den 0 768 768 48 48 r2368Part0 r2368Part1
private theorem r2368S1536N1172 : Budget r2368Packed 2368 r2368Den 1536 1172 278 := @join r2368Packed 2368 r2368Den 1536 768 404 48 230 r2368Part2 r2368Part3
private theorem r2368S0N2708 : Budget r2368Packed 2368 r2368Den 0 2708 374 := @join r2368Packed 2368 r2368Den 0 1536 1172 96 278 r2368S0N1536 r2368S1536N1172
theorem r2368 : (∑ j : Row, |coeff 2368 j|) ≤ 8/10^11 :=
  close_row 2368 (p:=r2368Packed) (d:=r2368Den) (b:=374) r2368Bits r2368Scale (by decide) r2368S0N2708
#print axioms r2368
end HopfSpec.MixedReport.FrozenRows.RowBatch
