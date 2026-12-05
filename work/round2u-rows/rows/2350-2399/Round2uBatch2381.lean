import Round2uBatch2381P0
import Round2uBatch2381P1
import Round2uBatch2381P2
import Round2uBatch2381P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2381S0N1536 : Budget r2381Packed 2381 r2381Den 0 1536 96 := @join r2381Packed 2381 r2381Den 0 768 768 48 48 r2381Part0 r2381Part1
private theorem r2381S1536N1172 : Budget r2381Packed 2381 r2381Den 1536 1172 710 := @join r2381Packed 2381 r2381Den 1536 768 404 48 662 r2381Part2 r2381Part3
private theorem r2381S0N2708 : Budget r2381Packed 2381 r2381Den 0 2708 806 := @join r2381Packed 2381 r2381Den 0 1536 1172 96 710 r2381S0N1536 r2381S1536N1172
theorem r2381 : (∑ j : Row, |coeff 2381 j|) ≤ 8/10^11 :=
  close_row 2381 (p:=r2381Packed) (d:=r2381Den) (b:=806) r2381Bits r2381Scale (by decide) r2381S0N2708
#print axioms r2381
end HopfSpec.MixedReport.FrozenRows.RowBatch
