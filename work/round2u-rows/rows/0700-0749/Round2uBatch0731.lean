import Round2uBatch0731P0
import Round2uBatch0731P1
import Round2uBatch0731P2
import Round2uBatch0731P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0731S0N1536 : Budget r0731Packed 731 r0731Den 0 1536 903 := @join r0731Packed 731 r0731Den 0 768 768 121 782 r0731Part0 r0731Part1
private theorem r0731S1536N1172 : Budget r0731Packed 731 r0731Den 1536 1172 804 := @join r0731Packed 731 r0731Den 1536 768 404 779 25 r0731Part2 r0731Part3
private theorem r0731S0N2708 : Budget r0731Packed 731 r0731Den 0 2708 1707 := @join r0731Packed 731 r0731Den 0 1536 1172 903 804 r0731S0N1536 r0731S1536N1172
theorem r0731 : (∑ j : Row, |coeff 731 j|) ≤ 8/10^11 :=
  close_row 731 (p:=r0731Packed) (d:=r0731Den) (b:=1707) r0731Bits r0731Scale (by decide) r0731S0N2708
#print axioms r0731
end HopfSpec.MixedReport.FrozenRows.RowBatch
