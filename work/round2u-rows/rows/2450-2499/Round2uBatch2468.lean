import Round2uBatch2468P0
import Round2uBatch2468P1
import Round2uBatch2468P2
import Round2uBatch2468P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2468S0N1536 : Budget r2468Packed 2468 r2468Den 0 1536 96 := @join r2468Packed 2468 r2468Den 0 768 768 48 48 r2468Part0 r2468Part1
private theorem r2468S1536N1172 : Budget r2468Packed 2468 r2468Den 1536 1172 1106 := @join r2468Packed 2468 r2468Den 1536 768 404 48 1058 r2468Part2 r2468Part3
private theorem r2468S0N2708 : Budget r2468Packed 2468 r2468Den 0 2708 1202 := @join r2468Packed 2468 r2468Den 0 1536 1172 96 1106 r2468S0N1536 r2468S1536N1172
theorem r2468 : (∑ j : Row, |coeff 2468 j|) ≤ 8/10^11 :=
  close_row 2468 (p:=r2468Packed) (d:=r2468Den) (b:=1202) r2468Bits r2468Scale (by decide) r2468S0N2708
#print axioms r2468
end HopfSpec.MixedReport.FrozenRows.RowBatch
