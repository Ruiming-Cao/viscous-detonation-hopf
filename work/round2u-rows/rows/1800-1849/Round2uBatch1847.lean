import Round2uBatch1847P0
import Round2uBatch1847P1
import Round2uBatch1847P2
import Round2uBatch1847P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1847S0N1536 : Budget r1847Packed 1847 r1847Den 0 1536 96 := @join r1847Packed 1847 r1847Den 0 768 768 48 48 r1847Part0 r1847Part1
private theorem r1847S1536N1172 : Budget r1847Packed 1847 r1847Den 1536 1172 454 := @join r1847Packed 1847 r1847Den 1536 768 404 429 25 r1847Part2 r1847Part3
private theorem r1847S0N2708 : Budget r1847Packed 1847 r1847Den 0 2708 550 := @join r1847Packed 1847 r1847Den 0 1536 1172 96 454 r1847S0N1536 r1847S1536N1172
theorem r1847 : (∑ j : Row, |coeff 1847 j|) ≤ 8/10^11 :=
  close_row 1847 (p:=r1847Packed) (d:=r1847Den) (b:=550) r1847Bits r1847Scale (by decide) r1847S0N2708
#print axioms r1847
end HopfSpec.MixedReport.FrozenRows.RowBatch
