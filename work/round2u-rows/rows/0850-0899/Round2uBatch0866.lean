import Round2uBatch0866P0
import Round2uBatch0866P1
import Round2uBatch0866P2
import Round2uBatch0866P3
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r0866S0N1536 : Budget r0866Packed 866 r0866Den 0 1536 2126 := @join r0866Packed 866 r0866Den 0 768 768 48 2078 r0866Part0 r0866Part1
private theorem r0866S1536N1172 : Budget r0866Packed 866 r0866Den 1536 1172 2432 := @join r0866Packed 866 r0866Den 1536 768 404 2405 27 r0866Part2 r0866Part3
private theorem r0866S0N2708 : Budget r0866Packed 866 r0866Den 0 2708 4558 := @join r0866Packed 866 r0866Den 0 1536 1172 2126 2432 r0866S0N1536 r0866S1536N1172
theorem r0866 : (∑ j : Row, |coeff 866 j|) ≤ 8/10^11 :=
  close_row 866 (p:=r0866Packed) (d:=r0866Den) (b:=4558) r0866Bits r0866Scale (by decide) r0866S0N2708
#print axioms r0866
end HopfSpec.MixedReport.FrozenRows.RowBatch
