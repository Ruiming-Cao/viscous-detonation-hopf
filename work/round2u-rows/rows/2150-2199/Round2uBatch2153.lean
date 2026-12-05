import Round2uBatch2153P0
import Round2uBatch2153P1
import Round2uBatch2153P2
import Round2uBatch2153P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2153S0N1536 : Budget r2153Packed 2153 r2153Den 0 1536 96 := @join r2153Packed 2153 r2153Den 0 768 768 48 48 r2153Part0 r2153Part1
private theorem r2153S1536N1172 : Budget r2153Packed 2153 r2153Den 1536 1172 196 := @join r2153Packed 2153 r2153Den 1536 768 404 171 25 r2153Part2 r2153Part3
private theorem r2153S0N2708 : Budget r2153Packed 2153 r2153Den 0 2708 292 := @join r2153Packed 2153 r2153Den 0 1536 1172 96 196 r2153S0N1536 r2153S1536N1172
theorem r2153 : (∑ j : Row, |coeff 2153 j|) ≤ 8/10^11 :=
  close_row 2153 (p:=r2153Packed) (d:=r2153Den) (b:=292) r2153Bits r2153Scale (by decide) r2153S0N2708
#print axioms r2153
end HopfSpec.MixedReport.FrozenRows.RowBatch
