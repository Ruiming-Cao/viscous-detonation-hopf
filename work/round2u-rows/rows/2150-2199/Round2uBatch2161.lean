import Round2uBatch2161P0
import Round2uBatch2161P1
import Round2uBatch2161P2
import Round2uBatch2161P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2161S0N1536 : Budget r2161Packed 2161 r2161Den 0 1536 96 := @join r2161Packed 2161 r2161Den 0 768 768 48 48 r2161Part0 r2161Part1
private theorem r2161S1536N1172 : Budget r2161Packed 2161 r2161Den 1536 1172 153 := @join r2161Packed 2161 r2161Den 1536 768 404 128 25 r2161Part2 r2161Part3
private theorem r2161S0N2708 : Budget r2161Packed 2161 r2161Den 0 2708 249 := @join r2161Packed 2161 r2161Den 0 1536 1172 96 153 r2161S0N1536 r2161S1536N1172
theorem r2161 : (∑ j : Row, |coeff 2161 j|) ≤ 8/10^11 :=
  close_row 2161 (p:=r2161Packed) (d:=r2161Den) (b:=249) r2161Bits r2161Scale (by decide) r2161S0N2708
#print axioms r2161
end HopfSpec.MixedReport.FrozenRows.RowBatch
