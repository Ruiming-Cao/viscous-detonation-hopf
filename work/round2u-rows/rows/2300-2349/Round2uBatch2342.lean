import Round2uBatch2342P0
import Round2uBatch2342P1
import Round2uBatch2342P2
import Round2uBatch2342P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2342S0N1536 : Budget r2342Packed 2342 r2342Den 0 1536 96 := @join r2342Packed 2342 r2342Den 0 768 768 48 48 r2342Part0 r2342Part1
private theorem r2342S1536N1172 : Budget r2342Packed 2342 r2342Den 1536 1172 597 := @join r2342Packed 2342 r2342Den 1536 768 404 48 549 r2342Part2 r2342Part3
private theorem r2342S0N2708 : Budget r2342Packed 2342 r2342Den 0 2708 693 := @join r2342Packed 2342 r2342Den 0 1536 1172 96 597 r2342S0N1536 r2342S1536N1172
theorem r2342 : (∑ j : Row, |coeff 2342 j|) ≤ 8/10^11 :=
  close_row 2342 (p:=r2342Packed) (d:=r2342Den) (b:=693) r2342Bits r2342Scale (by decide) r2342S0N2708
#print axioms r2342
end HopfSpec.MixedReport.FrozenRows.RowBatch
