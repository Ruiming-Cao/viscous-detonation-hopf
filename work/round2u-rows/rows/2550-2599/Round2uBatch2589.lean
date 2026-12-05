import Round2uBatch2589P0
import Round2uBatch2589P1
import Round2uBatch2589P2
import Round2uBatch2589P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2589S0N1536 : Budget r2589Packed 2589 r2589Den 0 1536 96 := @join r2589Packed 2589 r2589Den 0 768 768 48 48 r2589Part0 r2589Part1
private theorem r2589S1536N1172 : Budget r2589Packed 2589 r2589Den 1536 1172 2306 := @join r2589Packed 2589 r2589Den 1536 768 404 48 2258 r2589Part2 r2589Part3
private theorem r2589S0N2708 : Budget r2589Packed 2589 r2589Den 0 2708 2402 := @join r2589Packed 2589 r2589Den 0 1536 1172 96 2306 r2589S0N1536 r2589S1536N1172
theorem r2589 : (∑ j : Row, |coeff 2589 j|) ≤ 8/10^11 :=
  close_row 2589 (p:=r2589Packed) (d:=r2589Den) (b:=2402) r2589Bits r2589Scale (by decide) r2589S0N2708
#print axioms r2589
end HopfSpec.MixedReport.FrozenRows.RowBatch
