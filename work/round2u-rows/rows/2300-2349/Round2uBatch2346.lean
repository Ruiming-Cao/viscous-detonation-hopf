import Round2uBatch2346P0
import Round2uBatch2346P1
import Round2uBatch2346P2
import Round2uBatch2346P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2346S0N1536 : Budget r2346Packed 2346 r2346Den 0 1536 96 := @join r2346Packed 2346 r2346Den 0 768 768 48 48 r2346Part0 r2346Part1
private theorem r2346S1536N1172 : Budget r2346Packed 2346 r2346Den 1536 1172 650 := @join r2346Packed 2346 r2346Den 1536 768 404 48 602 r2346Part2 r2346Part3
private theorem r2346S0N2708 : Budget r2346Packed 2346 r2346Den 0 2708 746 := @join r2346Packed 2346 r2346Den 0 1536 1172 96 650 r2346S0N1536 r2346S1536N1172
theorem r2346 : (∑ j : Row, |coeff 2346 j|) ≤ 8/10^11 :=
  close_row 2346 (p:=r2346Packed) (d:=r2346Den) (b:=746) r2346Bits r2346Scale (by decide) r2346S0N2708
#print axioms r2346
end HopfSpec.MixedReport.FrozenRows.RowBatch
