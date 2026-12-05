import Round2uBatch1913P0
import Round2uBatch1913P1
import Round2uBatch1913P2
import Round2uBatch1913P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1913S0N1536 : Budget r1913Packed 1913 r1913Den 0 1536 96 := @join r1913Packed 1913 r1913Den 0 768 768 48 48 r1913Part0 r1913Part1
private theorem r1913S1536N1172 : Budget r1913Packed 1913 r1913Den 1536 1172 631 := @join r1913Packed 1913 r1913Den 1536 768 404 606 25 r1913Part2 r1913Part3
private theorem r1913S0N2708 : Budget r1913Packed 1913 r1913Den 0 2708 727 := @join r1913Packed 1913 r1913Den 0 1536 1172 96 631 r1913S0N1536 r1913S1536N1172
theorem r1913 : (∑ j : Row, |coeff 1913 j|) ≤ 8/10^11 :=
  close_row 1913 (p:=r1913Packed) (d:=r1913Den) (b:=727) r1913Bits r1913Scale (by decide) r1913S0N2708
#print axioms r1913
end HopfSpec.MixedReport.FrozenRows.RowBatch
