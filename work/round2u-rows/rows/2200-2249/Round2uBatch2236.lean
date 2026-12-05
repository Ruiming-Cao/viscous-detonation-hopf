import Round2uBatch2236P0
import Round2uBatch2236P1
import Round2uBatch2236P2
import Round2uBatch2236P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2236S0N1536 : Budget r2236Packed 2236 r2236Den 0 1536 96 := @join r2236Packed 2236 r2236Den 0 768 768 48 48 r2236Part0 r2236Part1
private theorem r2236S1536N1172 : Budget r2236Packed 2236 r2236Den 1536 1172 114 := @join r2236Packed 2236 r2236Den 1536 768 404 84 30 r2236Part2 r2236Part3
private theorem r2236S0N2708 : Budget r2236Packed 2236 r2236Den 0 2708 210 := @join r2236Packed 2236 r2236Den 0 1536 1172 96 114 r2236S0N1536 r2236S1536N1172
theorem r2236 : (∑ j : Row, |coeff 2236 j|) ≤ 8/10^11 :=
  close_row 2236 (p:=r2236Packed) (d:=r2236Den) (b:=210) r2236Bits r2236Scale (by decide) r2236S0N2708
#print axioms r2236
end HopfSpec.MixedReport.FrozenRows.RowBatch
