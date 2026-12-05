import Round2uBatch2556P0
import Round2uBatch2556P1
import Round2uBatch2556P2
import Round2uBatch2556P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2556S0N1536 : Budget r2556Packed 2556 r2556Den 0 1536 96 := @join r2556Packed 2556 r2556Den 0 768 768 48 48 r2556Part0 r2556Part1
private theorem r2556S1536N1172 : Budget r2556Packed 2556 r2556Den 1536 1172 818 := @join r2556Packed 2556 r2556Den 1536 768 404 48 770 r2556Part2 r2556Part3
private theorem r2556S0N2708 : Budget r2556Packed 2556 r2556Den 0 2708 914 := @join r2556Packed 2556 r2556Den 0 1536 1172 96 818 r2556S0N1536 r2556S1536N1172
theorem r2556 : (∑ j : Row, |coeff 2556 j|) ≤ 8/10^11 :=
  close_row 2556 (p:=r2556Packed) (d:=r2556Den) (b:=914) r2556Bits r2556Scale (by decide) r2556S0N2708
#print axioms r2556
end HopfSpec.MixedReport.FrozenRows.RowBatch
