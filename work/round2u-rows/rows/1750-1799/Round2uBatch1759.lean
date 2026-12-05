import Round2uBatch1759P0
import Round2uBatch1759P1
import Round2uBatch1759P2
import Round2uBatch1759P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1759S0N1536 : Budget r1759Packed 1759 r1759Den 0 1536 96 := @join r1759Packed 1759 r1759Den 0 768 768 48 48 r1759Part0 r1759Part1
private theorem r1759S1536N1172 : Budget r1759Packed 1759 r1759Den 1536 1172 579 := @join r1759Packed 1759 r1759Den 1536 768 404 554 25 r1759Part2 r1759Part3
private theorem r1759S0N2708 : Budget r1759Packed 1759 r1759Den 0 2708 675 := @join r1759Packed 1759 r1759Den 0 1536 1172 96 579 r1759S0N1536 r1759S1536N1172
theorem r1759 : (∑ j : Row, |coeff 1759 j|) ≤ 8/10^11 :=
  close_row 1759 (p:=r1759Packed) (d:=r1759Den) (b:=675) r1759Bits r1759Scale (by decide) r1759S0N2708
#print axioms r1759
end HopfSpec.MixedReport.FrozenRows.RowBatch
