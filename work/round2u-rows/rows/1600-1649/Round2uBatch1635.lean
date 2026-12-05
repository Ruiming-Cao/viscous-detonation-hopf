import Round2uBatch1635P0
import Round2uBatch1635P1
import Round2uBatch1635P2
import Round2uBatch1635P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1635S0N1536 : Budget r1635Packed 1635 r1635Den 0 1536 96 := @join r1635Packed 1635 r1635Den 0 768 768 48 48 r1635Part0 r1635Part1
private theorem r1635S1536N1172 : Budget r1635Packed 1635 r1635Den 1536 1172 735 := @join r1635Packed 1635 r1635Den 1536 768 404 710 25 r1635Part2 r1635Part3
private theorem r1635S0N2708 : Budget r1635Packed 1635 r1635Den 0 2708 831 := @join r1635Packed 1635 r1635Den 0 1536 1172 96 735 r1635S0N1536 r1635S1536N1172
theorem r1635 : (∑ j : Row, |coeff 1635 j|) ≤ 8/10^11 :=
  close_row 1635 (p:=r1635Packed) (d:=r1635Den) (b:=831) r1635Bits r1635Scale (by decide) r1635S0N2708
#print axioms r1635
end HopfSpec.MixedReport.FrozenRows.RowBatch
