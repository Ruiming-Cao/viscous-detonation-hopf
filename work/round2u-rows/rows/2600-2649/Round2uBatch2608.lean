import Round2uBatch2608P0
import Round2uBatch2608P1
import Round2uBatch2608P2
import Round2uBatch2608P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2608S0N1536 : Budget r2608Packed 2608 r2608Den 0 1536 96 := @join r2608Packed 2608 r2608Den 0 768 768 48 48 r2608Part0 r2608Part1
private theorem r2608S1536N1172 : Budget r2608Packed 2608 r2608Den 1536 1172 526 := @join r2608Packed 2608 r2608Den 1536 768 404 48 478 r2608Part2 r2608Part3
private theorem r2608S0N2708 : Budget r2608Packed 2608 r2608Den 0 2708 622 := @join r2608Packed 2608 r2608Den 0 1536 1172 96 526 r2608S0N1536 r2608S1536N1172
theorem r2608 : (∑ j : Row, |coeff 2608 j|) ≤ 8/10^11 :=
  close_row 2608 (p:=r2608Packed) (d:=r2608Den) (b:=622) r2608Bits r2608Scale (by decide) r2608S0N2708
#print axioms r2608
end HopfSpec.MixedReport.FrozenRows.RowBatch
