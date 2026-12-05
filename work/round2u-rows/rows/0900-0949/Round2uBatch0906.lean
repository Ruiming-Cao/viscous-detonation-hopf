import Round2uBatch0906P0
import Round2uBatch0906P1
import Round2uBatch0906P2
import Round2uBatch0906P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0906S0N1536 : Budget r0906Packed 906 r0906Den 0 1536 1974 := @join r0906Packed 906 r0906Den 0 768 768 48 1926 r0906Part0 r0906Part1
private theorem r0906S1536N1172 : Budget r0906Packed 906 r0906Den 1536 1172 2314 := @join r0906Packed 906 r0906Den 1536 768 404 2289 25 r0906Part2 r0906Part3
private theorem r0906S0N2708 : Budget r0906Packed 906 r0906Den 0 2708 4288 := @join r0906Packed 906 r0906Den 0 1536 1172 1974 2314 r0906S0N1536 r0906S1536N1172
theorem r0906 : (∑ j : Row, |coeff 906 j|) ≤ 8/10^11 :=
  close_row 906 (p:=r0906Packed) (d:=r0906Den) (b:=4288) r0906Bits r0906Scale (by decide) r0906S0N2708
#print axioms r0906
end HopfSpec.MixedReport.FrozenRows.RowBatch
