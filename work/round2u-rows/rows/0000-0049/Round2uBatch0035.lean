import Round2uBatch0035P0
import Round2uBatch0035P1
import Round2uBatch0035P2
import Round2uBatch0035P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0035S0N1536 : Budget r0035Packed 35 r0035Den 0 1536 1507 := @join r0035Packed 35 r0035Den 0 768 768 745 762 r0035Part0 r0035Part1
private theorem r0035S1536N1172 : Budget r0035Packed 35 r0035Den 1536 1172 824 := @join r0035Packed 35 r0035Den 1536 768 404 799 25 r0035Part2 r0035Part3
private theorem r0035S0N2708 : Budget r0035Packed 35 r0035Den 0 2708 2331 := @join r0035Packed 35 r0035Den 0 1536 1172 1507 824 r0035S0N1536 r0035S1536N1172
theorem r0035 : (∑ j : Row, |coeff 35 j|) ≤ 8/10^11 :=
  close_row 35 (p:=r0035Packed) (d:=r0035Den) (b:=2331) r0035Bits r0035Scale (by decide) r0035S0N2708
#print axioms r0035
end HopfSpec.MixedReport.FrozenRows.RowBatch
