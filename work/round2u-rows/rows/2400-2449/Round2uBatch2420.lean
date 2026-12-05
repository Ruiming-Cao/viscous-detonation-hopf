import Round2uBatch2420P0
import Round2uBatch2420P1
import Round2uBatch2420P2
import Round2uBatch2420P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2420S0N1536 : Budget r2420Packed 2420 r2420Den 0 1536 96 := @join r2420Packed 2420 r2420Den 0 768 768 48 48 r2420Part0 r2420Part1
private theorem r2420S1536N1172 : Budget r2420Packed 2420 r2420Den 1536 1172 783 := @join r2420Packed 2420 r2420Den 1536 768 404 48 735 r2420Part2 r2420Part3
private theorem r2420S0N2708 : Budget r2420Packed 2420 r2420Den 0 2708 879 := @join r2420Packed 2420 r2420Den 0 1536 1172 96 783 r2420S0N1536 r2420S1536N1172
theorem r2420 : (∑ j : Row, |coeff 2420 j|) ≤ 8/10^11 :=
  close_row 2420 (p:=r2420Packed) (d:=r2420Den) (b:=879) r2420Bits r2420Scale (by decide) r2420S0N2708
#print axioms r2420
end HopfSpec.MixedReport.FrozenRows.RowBatch
