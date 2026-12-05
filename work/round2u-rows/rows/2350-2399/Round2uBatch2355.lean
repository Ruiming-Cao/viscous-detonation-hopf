import Round2uBatch2355P0
import Round2uBatch2355P1
import Round2uBatch2355P2
import Round2uBatch2355P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2355S0N1536 : Budget r2355Packed 2355 r2355Den 0 1536 96 := @join r2355Packed 2355 r2355Den 0 768 768 48 48 r2355Part0 r2355Part1
private theorem r2355S1536N1172 : Budget r2355Packed 2355 r2355Den 1536 1172 335 := @join r2355Packed 2355 r2355Den 1536 768 404 48 287 r2355Part2 r2355Part3
private theorem r2355S0N2708 : Budget r2355Packed 2355 r2355Den 0 2708 431 := @join r2355Packed 2355 r2355Den 0 1536 1172 96 335 r2355S0N1536 r2355S1536N1172
theorem r2355 : (∑ j : Row, |coeff 2355 j|) ≤ 8/10^11 :=
  close_row 2355 (p:=r2355Packed) (d:=r2355Den) (b:=431) r2355Bits r2355Scale (by decide) r2355S0N2708
#print axioms r2355
end HopfSpec.MixedReport.FrozenRows.RowBatch
