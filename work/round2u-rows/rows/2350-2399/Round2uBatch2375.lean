import Round2uBatch2375P0
import Round2uBatch2375P1
import Round2uBatch2375P2
import Round2uBatch2375P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2375S0N1536 : Budget r2375Packed 2375 r2375Den 0 1536 96 := @join r2375Packed 2375 r2375Den 0 768 768 48 48 r2375Part0 r2375Part1
private theorem r2375S1536N1172 : Budget r2375Packed 2375 r2375Den 1536 1172 445 := @join r2375Packed 2375 r2375Den 1536 768 404 48 397 r2375Part2 r2375Part3
private theorem r2375S0N2708 : Budget r2375Packed 2375 r2375Den 0 2708 541 := @join r2375Packed 2375 r2375Den 0 1536 1172 96 445 r2375S0N1536 r2375S1536N1172
theorem r2375 : (∑ j : Row, |coeff 2375 j|) ≤ 8/10^11 :=
  close_row 2375 (p:=r2375Packed) (d:=r2375Den) (b:=541) r2375Bits r2375Scale (by decide) r2375S0N2708
#print axioms r2375
end HopfSpec.MixedReport.FrozenRows.RowBatch
