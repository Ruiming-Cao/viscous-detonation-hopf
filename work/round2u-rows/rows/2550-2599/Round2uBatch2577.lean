import Round2uBatch2577P0
import Round2uBatch2577P1
import Round2uBatch2577P2
import Round2uBatch2577P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2577S0N1536 : Budget r2577Packed 2577 r2577Den 0 1536 96 := @join r2577Packed 2577 r2577Den 0 768 768 48 48 r2577Part0 r2577Part1
private theorem r2577S1536N1172 : Budget r2577Packed 2577 r2577Den 1536 1172 2208 := @join r2577Packed 2577 r2577Den 1536 768 404 48 2160 r2577Part2 r2577Part3
private theorem r2577S0N2708 : Budget r2577Packed 2577 r2577Den 0 2708 2304 := @join r2577Packed 2577 r2577Den 0 1536 1172 96 2208 r2577S0N1536 r2577S1536N1172
theorem r2577 : (∑ j : Row, |coeff 2577 j|) ≤ 8/10^11 :=
  close_row 2577 (p:=r2577Packed) (d:=r2577Den) (b:=2304) r2577Bits r2577Scale (by decide) r2577S0N2708
#print axioms r2577
end HopfSpec.MixedReport.FrozenRows.RowBatch
