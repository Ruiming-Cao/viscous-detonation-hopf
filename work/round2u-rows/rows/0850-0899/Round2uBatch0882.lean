import Round2uBatch0882P0
import Round2uBatch0882P1
import Round2uBatch0882P2
import Round2uBatch0882P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0882S0N1536 : Budget r0882Packed 882 r0882Den 0 1536 1984 := @join r0882Packed 882 r0882Den 0 768 768 48 1936 r0882Part0 r0882Part1
private theorem r0882S1536N1172 : Budget r0882Packed 882 r0882Den 1536 1172 2287 := @join r0882Packed 882 r0882Den 1536 768 404 2262 25 r0882Part2 r0882Part3
private theorem r0882S0N2708 : Budget r0882Packed 882 r0882Den 0 2708 4271 := @join r0882Packed 882 r0882Den 0 1536 1172 1984 2287 r0882S0N1536 r0882S1536N1172
theorem r0882 : (∑ j : Row, |coeff 882 j|) ≤ 8/10^11 :=
  close_row 882 (p:=r0882Packed) (d:=r0882Den) (b:=4271) r0882Bits r0882Scale (by decide) r0882S0N2708
#print axioms r0882
end HopfSpec.MixedReport.FrozenRows.RowBatch
