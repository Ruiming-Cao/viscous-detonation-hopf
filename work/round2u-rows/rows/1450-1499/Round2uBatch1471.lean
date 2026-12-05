import Round2uBatch1471P0
import Round2uBatch1471P1
import Round2uBatch1471P2
import Round2uBatch1471P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1471S0N1536 : Budget r1471Packed 1471 r1471Den 0 1536 194 := @join r1471Packed 1471 r1471Den 0 768 768 48 146 r1471Part0 r1471Part1
private theorem r1471S1536N1172 : Budget r1471Packed 1471 r1471Den 1536 1172 782 := @join r1471Packed 1471 r1471Den 1536 768 404 757 25 r1471Part2 r1471Part3
private theorem r1471S0N2708 : Budget r1471Packed 1471 r1471Den 0 2708 976 := @join r1471Packed 1471 r1471Den 0 1536 1172 194 782 r1471S0N1536 r1471S1536N1172
theorem r1471 : (∑ j : Row, |coeff 1471 j|) ≤ 8/10^11 :=
  close_row 1471 (p:=r1471Packed) (d:=r1471Den) (b:=976) r1471Bits r1471Scale (by decide) r1471S0N2708
#print axioms r1471
end HopfSpec.MixedReport.FrozenRows.RowBatch
