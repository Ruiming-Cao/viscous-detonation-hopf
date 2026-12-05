import Round2uBatch2222P0
import Round2uBatch2222P1
import Round2uBatch2222P2
import Round2uBatch2222P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2222S0N1536 : Budget r2222Packed 2222 r2222Den 0 1536 96 := @join r2222Packed 2222 r2222Den 0 768 768 48 48 r2222Part0 r2222Part1
private theorem r2222S1536N1172 : Budget r2222Packed 2222 r2222Den 1536 1172 256 := @join r2222Packed 2222 r2222Den 1536 768 404 210 46 r2222Part2 r2222Part3
private theorem r2222S0N2708 : Budget r2222Packed 2222 r2222Den 0 2708 352 := @join r2222Packed 2222 r2222Den 0 1536 1172 96 256 r2222S0N1536 r2222S1536N1172
theorem r2222 : (∑ j : Row, |coeff 2222 j|) ≤ 8/10^11 :=
  close_row 2222 (p:=r2222Packed) (d:=r2222Den) (b:=352) r2222Bits r2222Scale (by decide) r2222S0N2708
#print axioms r2222
end HopfSpec.MixedReport.FrozenRows.RowBatch
