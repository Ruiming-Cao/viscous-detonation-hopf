import Round2uBatch2142P0
import Round2uBatch2142P1
import Round2uBatch2142P2
import Round2uBatch2142P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2142S0N1536 : Budget r2142Packed 2142 r2142Den 0 1536 96 := @join r2142Packed 2142 r2142Den 0 768 768 48 48 r2142Part0 r2142Part1
private theorem r2142S1536N1172 : Budget r2142Packed 2142 r2142Den 1536 1172 285 := @join r2142Packed 2142 r2142Den 1536 768 404 259 26 r2142Part2 r2142Part3
private theorem r2142S0N2708 : Budget r2142Packed 2142 r2142Den 0 2708 381 := @join r2142Packed 2142 r2142Den 0 1536 1172 96 285 r2142S0N1536 r2142S1536N1172
theorem r2142 : (∑ j : Row, |coeff 2142 j|) ≤ 8/10^11 :=
  close_row 2142 (p:=r2142Packed) (d:=r2142Den) (b:=381) r2142Bits r2142Scale (by decide) r2142S0N2708
#print axioms r2142
end HopfSpec.MixedReport.FrozenRows.RowBatch
