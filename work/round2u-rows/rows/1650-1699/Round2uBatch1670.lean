import Round2uBatch1670P0
import Round2uBatch1670P1
import Round2uBatch1670P2
import Round2uBatch1670P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1670S0N1536 : Budget r1670Packed 1670 r1670Den 0 1536 96 := @join r1670Packed 1670 r1670Den 0 768 768 48 48 r1670Part0 r1670Part1
private theorem r1670S1536N1172 : Budget r1670Packed 1670 r1670Den 1536 1172 1800 := @join r1670Packed 1670 r1670Den 1536 768 404 1775 25 r1670Part2 r1670Part3
private theorem r1670S0N2708 : Budget r1670Packed 1670 r1670Den 0 2708 1896 := @join r1670Packed 1670 r1670Den 0 1536 1172 96 1800 r1670S0N1536 r1670S1536N1172
theorem r1670 : (∑ j : Row, |coeff 1670 j|) ≤ 8/10^11 :=
  close_row 1670 (p:=r1670Packed) (d:=r1670Den) (b:=1896) r1670Bits r1670Scale (by decide) r1670S0N2708
#print axioms r1670
end HopfSpec.MixedReport.FrozenRows.RowBatch
