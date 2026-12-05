import Round2uBatch2557P0
import Round2uBatch2557P1
import Round2uBatch2557P2
import Round2uBatch2557P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2557S0N1536 : Budget r2557Packed 2557 r2557Den 0 1536 96 := @join r2557Packed 2557 r2557Den 0 768 768 48 48 r2557Part0 r2557Part1
private theorem r2557S1536N1172 : Budget r2557Packed 2557 r2557Den 1536 1172 2712 := @join r2557Packed 2557 r2557Den 1536 768 404 48 2664 r2557Part2 r2557Part3
private theorem r2557S0N2708 : Budget r2557Packed 2557 r2557Den 0 2708 2808 := @join r2557Packed 2557 r2557Den 0 1536 1172 96 2712 r2557S0N1536 r2557S1536N1172
theorem r2557 : (∑ j : Row, |coeff 2557 j|) ≤ 8/10^11 :=
  close_row 2557 (p:=r2557Packed) (d:=r2557Den) (b:=2808) r2557Bits r2557Scale (by decide) r2557S0N2708
#print axioms r2557
end HopfSpec.MixedReport.FrozenRows.RowBatch
