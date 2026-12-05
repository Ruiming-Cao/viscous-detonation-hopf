import Round2uBatch1872P0
import Round2uBatch1872P1
import Round2uBatch1872P2
import Round2uBatch1872P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1872S0N1536 : Budget r1872Packed 1872 r1872Den 0 1536 96 := @join r1872Packed 1872 r1872Den 0 768 768 48 48 r1872Part0 r1872Part1
private theorem r1872S1536N1172 : Budget r1872Packed 1872 r1872Den 1536 1172 337 := @join r1872Packed 1872 r1872Den 1536 768 404 312 25 r1872Part2 r1872Part3
private theorem r1872S0N2708 : Budget r1872Packed 1872 r1872Den 0 2708 433 := @join r1872Packed 1872 r1872Den 0 1536 1172 96 337 r1872S0N1536 r1872S1536N1172
theorem r1872 : (∑ j : Row, |coeff 1872 j|) ≤ 8/10^11 :=
  close_row 1872 (p:=r1872Packed) (d:=r1872Den) (b:=433) r1872Bits r1872Scale (by decide) r1872S0N2708
#print axioms r1872
end HopfSpec.MixedReport.FrozenRows.RowBatch
