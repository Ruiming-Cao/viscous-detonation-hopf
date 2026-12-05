import Round2uBatch0962P0
import Round2uBatch0962P1
import Round2uBatch0962P2
import Round2uBatch0962P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0962S0N1536 : Budget r0962Packed 962 r0962Den 0 1536 1766 := @join r0962Packed 962 r0962Den 0 768 768 48 1718 r0962Part0 r0962Part1
private theorem r0962S1536N1172 : Budget r0962Packed 962 r0962Den 1536 1172 2346 := @join r0962Packed 962 r0962Den 1536 768 404 2320 26 r0962Part2 r0962Part3
private theorem r0962S0N2708 : Budget r0962Packed 962 r0962Den 0 2708 4112 := @join r0962Packed 962 r0962Den 0 1536 1172 1766 2346 r0962S0N1536 r0962S1536N1172
theorem r0962 : (∑ j : Row, |coeff 962 j|) ≤ 8/10^11 :=
  close_row 962 (p:=r0962Packed) (d:=r0962Den) (b:=4112) r0962Bits r0962Scale (by decide) r0962S0N2708
#print axioms r0962
end HopfSpec.MixedReport.FrozenRows.RowBatch
