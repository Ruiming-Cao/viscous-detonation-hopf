import Round2uBatch2673P0
import Round2uBatch2673P1
import Round2uBatch2673P2
import Round2uBatch2673P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2673S0N1536 : Budget r2673Packed 2673 r2673Den 0 1536 96 := @join r2673Packed 2673 r2673Den 0 768 768 48 48 r2673Part0 r2673Part1
private theorem r2673S1536N1172 : Budget r2673Packed 2673 r2673Den 1536 1172 1128 := @join r2673Packed 2673 r2673Den 1536 768 404 48 1080 r2673Part2 r2673Part3
private theorem r2673S0N2708 : Budget r2673Packed 2673 r2673Den 0 2708 1224 := @join r2673Packed 2673 r2673Den 0 1536 1172 96 1128 r2673S0N1536 r2673S1536N1172
theorem r2673 : (∑ j : Row, |coeff 2673 j|) ≤ 8/10^11 :=
  close_row 2673 (p:=r2673Packed) (d:=r2673Den) (b:=1224) r2673Bits r2673Scale (by decide) r2673S0N2708
#print axioms r2673
end HopfSpec.MixedReport.FrozenRows.RowBatch
