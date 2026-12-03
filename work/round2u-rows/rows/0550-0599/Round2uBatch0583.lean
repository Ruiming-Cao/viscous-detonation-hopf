import Round2uBatch0583P0
import Round2uBatch0583P1
import Round2uBatch0583P2
import Round2uBatch0583P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0583S0N1536 : Budget r0583Packed 583 r0583Den 0 1536 994 := @join r0583Packed 583 r0583Den 0 768 768 256 738 r0583Part0 r0583Part1
private theorem r0583S1536N1172 : Budget r0583Packed 583 r0583Den 1536 1172 825 := @join r0583Packed 583 r0583Den 1536 768 404 800 25 r0583Part2 r0583Part3
private theorem r0583S0N2708 : Budget r0583Packed 583 r0583Den 0 2708 1819 := @join r0583Packed 583 r0583Den 0 1536 1172 994 825 r0583S0N1536 r0583S1536N1172
theorem r0583 : (∑ j : Row, |coeff 583 j|) ≤ 8/10^11 :=
  close_row 583 (p:=r0583Packed) (d:=r0583Den) (b:=1819) r0583Bits r0583Scale (by decide) r0583S0N2708
#print axioms r0583
end HopfSpec.MixedReport.FrozenRows.RowBatch
