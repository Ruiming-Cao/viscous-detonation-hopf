import Round2uBatch2311P0
import Round2uBatch2311P1
import Round2uBatch2311P2
import Round2uBatch2311P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2311S0N1536 : Budget r2311Packed 2311 r2311Den 0 1536 96 := @join r2311Packed 2311 r2311Den 0 768 768 48 48 r2311Part0 r2311Part1
private theorem r2311S1536N1172 : Budget r2311Packed 2311 r2311Den 1536 1172 199 := @join r2311Packed 2311 r2311Den 1536 768 404 75 124 r2311Part2 r2311Part3
private theorem r2311S0N2708 : Budget r2311Packed 2311 r2311Den 0 2708 295 := @join r2311Packed 2311 r2311Den 0 1536 1172 96 199 r2311S0N1536 r2311S1536N1172
theorem r2311 : (∑ j : Row, |coeff 2311 j|) ≤ 8/10^11 :=
  close_row 2311 (p:=r2311Packed) (d:=r2311Den) (b:=295) r2311Bits r2311Scale (by decide) r2311S0N2708
#print axioms r2311
end HopfSpec.MixedReport.FrozenRows.RowBatch
