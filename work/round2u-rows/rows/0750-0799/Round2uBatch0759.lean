import Round2uBatch0759P0
import Round2uBatch0759P1
import Round2uBatch0759P2
import Round2uBatch0759P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0759S0N1536 : Budget r0759Packed 759 r0759Den 0 1536 846 := @join r0759Packed 759 r0759Den 0 768 768 96 750 r0759Part0 r0759Part1
private theorem r0759S1536N1172 : Budget r0759Packed 759 r0759Den 1536 1172 835 := @join r0759Packed 759 r0759Den 1536 768 404 810 25 r0759Part2 r0759Part3
private theorem r0759S0N2708 : Budget r0759Packed 759 r0759Den 0 2708 1681 := @join r0759Packed 759 r0759Den 0 1536 1172 846 835 r0759S0N1536 r0759S1536N1172
theorem r0759 : (∑ j : Row, |coeff 759 j|) ≤ 8/10^11 :=
  close_row 759 (p:=r0759Packed) (d:=r0759Den) (b:=1681) r0759Bits r0759Scale (by decide) r0759S0N2708
#print axioms r0759
end HopfSpec.MixedReport.FrozenRows.RowBatch
