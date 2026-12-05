import Round2uBatch1906P0
import Round2uBatch1906P1
import Round2uBatch1906P2
import Round2uBatch1906P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1906S0N1536 : Budget r1906Packed 1906 r1906Den 0 1536 96 := @join r1906Packed 1906 r1906Den 0 768 768 48 48 r1906Part0 r1906Part1
private theorem r1906S1536N1172 : Budget r1906Packed 1906 r1906Den 1536 1172 1144 := @join r1906Packed 1906 r1906Den 1536 768 404 1119 25 r1906Part2 r1906Part3
private theorem r1906S0N2708 : Budget r1906Packed 1906 r1906Den 0 2708 1240 := @join r1906Packed 1906 r1906Den 0 1536 1172 96 1144 r1906S0N1536 r1906S1536N1172
theorem r1906 : (∑ j : Row, |coeff 1906 j|) ≤ 8/10^11 :=
  close_row 1906 (p:=r1906Packed) (d:=r1906Den) (b:=1240) r1906Bits r1906Scale (by decide) r1906S0N2708
#print axioms r1906
end HopfSpec.MixedReport.FrozenRows.RowBatch
