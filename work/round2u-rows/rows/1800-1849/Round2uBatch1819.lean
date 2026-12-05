import Round2uBatch1819P0
import Round2uBatch1819P1
import Round2uBatch1819P2
import Round2uBatch1819P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1819S0N1536 : Budget r1819Packed 1819 r1819Den 0 1536 96 := @join r1819Packed 1819 r1819Den 0 768 768 48 48 r1819Part0 r1819Part1
private theorem r1819S1536N1172 : Budget r1819Packed 1819 r1819Den 1536 1172 533 := @join r1819Packed 1819 r1819Den 1536 768 404 508 25 r1819Part2 r1819Part3
private theorem r1819S0N2708 : Budget r1819Packed 1819 r1819Den 0 2708 629 := @join r1819Packed 1819 r1819Den 0 1536 1172 96 533 r1819S0N1536 r1819S1536N1172
theorem r1819 : (∑ j : Row, |coeff 1819 j|) ≤ 8/10^11 :=
  close_row 1819 (p:=r1819Packed) (d:=r1819Den) (b:=629) r1819Bits r1819Scale (by decide) r1819S0N2708
#print axioms r1819
end HopfSpec.MixedReport.FrozenRows.RowBatch
