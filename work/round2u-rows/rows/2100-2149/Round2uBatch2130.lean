import Round2uBatch2130P0
import Round2uBatch2130P1
import Round2uBatch2130P2
import Round2uBatch2130P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2130S0N1536 : Budget r2130Packed 2130 r2130Den 0 1536 96 := @join r2130Packed 2130 r2130Den 0 768 768 48 48 r2130Part0 r2130Part1
private theorem r2130S1536N1172 : Budget r2130Packed 2130 r2130Den 1536 1172 301 := @join r2130Packed 2130 r2130Den 1536 768 404 276 25 r2130Part2 r2130Part3
private theorem r2130S0N2708 : Budget r2130Packed 2130 r2130Den 0 2708 397 := @join r2130Packed 2130 r2130Den 0 1536 1172 96 301 r2130S0N1536 r2130S1536N1172
theorem r2130 : (∑ j : Row, |coeff 2130 j|) ≤ 8/10^11 :=
  close_row 2130 (p:=r2130Packed) (d:=r2130Den) (b:=397) r2130Bits r2130Scale (by decide) r2130S0N2708
#print axioms r2130
end HopfSpec.MixedReport.FrozenRows.RowBatch
