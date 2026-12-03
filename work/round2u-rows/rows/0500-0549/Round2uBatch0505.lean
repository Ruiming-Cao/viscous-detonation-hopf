import Round2uBatch0505P0
import Round2uBatch0505P1
import Round2uBatch0505P2
import Round2uBatch0505P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0505S0N1536 : Budget r0505Packed 505 r0505Den 0 1536 1864 := @join r0505Packed 505 r0505Den 0 768 768 492 1372 r0505Part0 r0505Part1
private theorem r0505S1536N1172 : Budget r0505Packed 505 r0505Den 1536 1172 1297 := @join r0505Packed 505 r0505Den 1536 768 404 1272 25 r0505Part2 r0505Part3
private theorem r0505S0N2708 : Budget r0505Packed 505 r0505Den 0 2708 3161 := @join r0505Packed 505 r0505Den 0 1536 1172 1864 1297 r0505S0N1536 r0505S1536N1172
theorem r0505 : (∑ j : Row, |coeff 505 j|) ≤ 8/10^11 :=
  close_row 505 (p:=r0505Packed) (d:=r0505Den) (b:=3161) r0505Bits r0505Scale (by decide) r0505S0N2708
#print axioms r0505
end HopfSpec.MixedReport.FrozenRows.RowBatch
