import Round2uBatch0374P0
import Round2uBatch0374P1
import Round2uBatch0374P2
import Round2uBatch0374P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0374S0N1536 : Budget r0374Packed 374 r0374Den 0 1536 3647 := @join r0374Packed 374 r0374Den 0 768 768 1222 2425 r0374Part0 r0374Part1
private theorem r0374S1536N1172 : Budget r0374Packed 374 r0374Den 1536 1172 2392 := @join r0374Packed 374 r0374Den 1536 768 404 2365 27 r0374Part2 r0374Part3
private theorem r0374S0N2708 : Budget r0374Packed 374 r0374Den 0 2708 6039 := @join r0374Packed 374 r0374Den 0 1536 1172 3647 2392 r0374S0N1536 r0374S1536N1172
theorem r0374 : (∑ j : Row, |coeff 374 j|) ≤ 8/10^11 :=
  close_row 374 (p:=r0374Packed) (d:=r0374Den) (b:=6039) r0374Bits r0374Scale (by decide) r0374S0N2708
#print axioms r0374
end HopfSpec.MixedReport.FrozenRows.RowBatch
