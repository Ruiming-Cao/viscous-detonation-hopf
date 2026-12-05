import Round2uBatch0915P0
import Round2uBatch0915P1
import Round2uBatch0915P2
import Round2uBatch0915P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0915S0N1536 : Budget r0915Packed 915 r0915Den 0 1536 723 := @join r0915Packed 915 r0915Den 0 768 768 48 675 r0915Part0 r0915Part1
private theorem r0915S1536N1172 : Budget r0915Packed 915 r0915Den 1536 1172 771 := @join r0915Packed 915 r0915Den 1536 768 404 746 25 r0915Part2 r0915Part3
private theorem r0915S0N2708 : Budget r0915Packed 915 r0915Den 0 2708 1494 := @join r0915Packed 915 r0915Den 0 1536 1172 723 771 r0915S0N1536 r0915S1536N1172
theorem r0915 : (∑ j : Row, |coeff 915 j|) ≤ 8/10^11 :=
  close_row 915 (p:=r0915Packed) (d:=r0915Den) (b:=1494) r0915Bits r0915Scale (by decide) r0915S0N2708
#print axioms r0915
end HopfSpec.MixedReport.FrozenRows.RowBatch
