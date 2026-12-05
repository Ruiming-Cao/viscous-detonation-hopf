import Round2uBatch1731P0
import Round2uBatch1731P1
import Round2uBatch1731P2
import Round2uBatch1731P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1731S0N1536 : Budget r1731Packed 1731 r1731Den 0 1536 96 := @join r1731Packed 1731 r1731Den 0 768 768 48 48 r1731Part0 r1731Part1
private theorem r1731S1536N1172 : Budget r1731Packed 1731 r1731Den 1536 1172 628 := @join r1731Packed 1731 r1731Den 1536 768 404 603 25 r1731Part2 r1731Part3
private theorem r1731S0N2708 : Budget r1731Packed 1731 r1731Den 0 2708 724 := @join r1731Packed 1731 r1731Den 0 1536 1172 96 628 r1731S0N1536 r1731S1536N1172
theorem r1731 : (∑ j : Row, |coeff 1731 j|) ≤ 8/10^11 :=
  close_row 1731 (p:=r1731Packed) (d:=r1731Den) (b:=724) r1731Bits r1731Scale (by decide) r1731S0N2708
#print axioms r1731
end HopfSpec.MixedReport.FrozenRows.RowBatch
