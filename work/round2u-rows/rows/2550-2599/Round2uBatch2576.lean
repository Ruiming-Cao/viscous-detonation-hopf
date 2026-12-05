import Round2uBatch2576P0
import Round2uBatch2576P1
import Round2uBatch2576P2
import Round2uBatch2576P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2576S0N1536 : Budget r2576Packed 2576 r2576Den 0 1536 96 := @join r2576Packed 2576 r2576Den 0 768 768 48 48 r2576Part0 r2576Part1
private theorem r2576S1536N1172 : Budget r2576Packed 2576 r2576Den 1536 1172 705 := @join r2576Packed 2576 r2576Den 1536 768 404 48 657 r2576Part2 r2576Part3
private theorem r2576S0N2708 : Budget r2576Packed 2576 r2576Den 0 2708 801 := @join r2576Packed 2576 r2576Den 0 1536 1172 96 705 r2576S0N1536 r2576S1536N1172
theorem r2576 : (∑ j : Row, |coeff 2576 j|) ≤ 8/10^11 :=
  close_row 2576 (p:=r2576Packed) (d:=r2576Den) (b:=801) r2576Bits r2576Scale (by decide) r2576S0N2708
#print axioms r2576
end HopfSpec.MixedReport.FrozenRows.RowBatch
