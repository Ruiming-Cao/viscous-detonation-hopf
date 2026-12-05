import Round2uBatch1657P0
import Round2uBatch1657P1
import Round2uBatch1657P2
import Round2uBatch1657P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1657S0N1536 : Budget r1657Packed 1657 r1657Den 0 1536 96 := @join r1657Packed 1657 r1657Den 0 768 768 48 48 r1657Part0 r1657Part1
private theorem r1657S1536N1172 : Budget r1657Packed 1657 r1657Den 1536 1172 1099 := @join r1657Packed 1657 r1657Den 1536 768 404 1074 25 r1657Part2 r1657Part3
private theorem r1657S0N2708 : Budget r1657Packed 1657 r1657Den 0 2708 1195 := @join r1657Packed 1657 r1657Den 0 1536 1172 96 1099 r1657S0N1536 r1657S1536N1172
theorem r1657 : (∑ j : Row, |coeff 1657 j|) ≤ 8/10^11 :=
  close_row 1657 (p:=r1657Packed) (d:=r1657Den) (b:=1195) r1657Bits r1657Scale (by decide) r1657S0N2708
#print axioms r1657
end HopfSpec.MixedReport.FrozenRows.RowBatch
